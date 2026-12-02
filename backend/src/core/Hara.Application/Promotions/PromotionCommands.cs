using FluentValidation;
using Hara.Application.Common.Exceptions;
using Hara.Application.Common.Interfaces;
using Hara.Application.Statistics;
using Hara.Application.Venue;
using Hara.Domain.Payments;
using Hara.Domain.Restaurants;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using ValidationException = Hara.Application.Common.Exceptions.ValidationException;

namespace Hara.Application.Promotions;

public sealed record PromotionPackageDto(Guid Id, int Days, decimal Price, bool IsActive, int SortOrder);

public sealed record PromotionPaymentDto(Guid Id, int Days, decimal Amount, string Status, DateTimeOffset CreatedAt, DateTimeOffset? CompletedAt, DateOnly? FeaturedFrom, DateOnly? FeaturedUntil);

/// <summary>What the owner sees on the "promote" screen.</summary>
/// <param name="PaymentsAvailable">False until a payment provider is set up on the server.</param>
public sealed record VenuePromotionDto(
    bool PaymentsAvailable,
    bool IsFeatured,
    DateOnly? FeaturedFrom,
    DateOnly? FeaturedUntil,
    IReadOnlyList<PromotionPackageDto> Packages,
    IReadOnlyList<PromotionPaymentDto> Payments);

public sealed record AdminPaymentDto(Guid Id, Guid RestaurantId, string RestaurantName, int Days, decimal Amount, string Status, string? ProviderTransactionId, string? Note, DateTimeOffset CreatedAt, DateTimeOffset? CompletedAt);

internal static class PromotionMapping
{
    public static PromotionPackageDto ToDto(this PromotionPackage p) => new(p.Id, p.Days, p.Price, p.IsActive, p.SortOrder);

    public static PromotionPaymentDto ToDto(this PromotionPayment p) =>
        new(p.Id, p.Days, p.Amount, p.Status.ToString().ToLowerInvariant(), p.CreatedAt, p.CompletedAt, p.FeaturedFrom, p.FeaturedUntil);

    /// <summary>The order number the provider knows a payment by.</summary>
    public static string OrderId(Guid paymentId) => paymentId.ToString("N");
}

/// <summary>The owner's promote screen: the current featured days, the packages on offer and their latest payments.</summary>
public sealed record GetVenuePromotionQuery : IRequest<VenuePromotionDto>;

public class GetVenuePromotionQueryHandler(IUnitOfWork unitOfWork, VenueAccess access, IPaymentProvider provider) : IRequestHandler<GetVenuePromotionQuery, VenuePromotionDto>
{
    public async Task<VenuePromotionDto> Handle(GetVenuePromotionQuery request, CancellationToken cancellationToken)
    {
        var member = await access.RequireApprovedOwnerAsync(cancellationToken);
        var restaurant = member.Restaurant!;

        var packages = await unitOfWork.Repository<PromotionPackage>().Query()
            .Where(p => p.IsActive)
            .OrderBy(p => p.SortOrder).ThenBy(p => p.Days)
            .ToListAsync(cancellationToken);

        var payments = await unitOfWork.Repository<PromotionPayment>().Query()
            .Where(p => p.RestaurantId == restaurant.Id)
            .OrderByDescending(p => p.CreatedAt)
            .Take(10)
            .ToListAsync(cancellationToken);

        var today = BakuTime.DayOf(DateTimeOffset.UtcNow);
        return new VenuePromotionDto(
            provider.IsAvailable,
            restaurant.IsFeaturedOn(today),
            restaurant.FeaturedFrom,
            restaurant.FeaturedUntil,
            packages.Select(p => p.ToDto()).ToList(),
            payments.Select(p => p.ToDto()).ToList());
    }
}

public sealed record StartedPaymentDto(Guid PaymentId, string Url);

/// <summary>The owner chooses a package; the answer is the address of the payment page where they enter the card.</summary>
public sealed record StartPromotionPaymentCommand(Guid PackageId, string? Language) : IRequest<StartedPaymentDto>;

public class StartPromotionPaymentCommandHandler(IUnitOfWork unitOfWork, VenueAccess access, IPaymentProvider provider, ICurrentUserService currentUser)
    : IRequestHandler<StartPromotionPaymentCommand, StartedPaymentDto>
{
    public async Task<StartedPaymentDto> Handle(StartPromotionPaymentCommand request, CancellationToken cancellationToken)
    {
        var member = await access.RequireApprovedOwnerAsync(cancellationToken);

        if (!provider.IsAvailable)
        {
            throw new ValidationException("payment", "Online payment is not available yet.");
        }

        var package = await unitOfWork.Repository<PromotionPackage>().GetByIdAsync(request.PackageId, cancellationToken);
        if (package is null || !package.IsActive)
        {
            throw new NotFoundException(nameof(PromotionPackage), request.PackageId);
        }

        var restaurant = member.Restaurant!;
        var payment = new PromotionPayment
        {
            RestaurantId = restaurant.Id,
            PackageId = package.Id,
            Days = package.Days,
            Amount = package.Price,
            StartedByUserId = currentUser.UserId ?? member.UserId
        };

        var payments = unitOfWork.Repository<PromotionPayment>();
        await payments.AddAsync(payment, cancellationToken);
        await unitOfWork.SaveChangesAsync(cancellationToken);

        string url;
        try
        {
            url = await provider.CreateCheckoutAsync(
                new CheckoutRequest(PromotionMapping.OrderId(payment.Id), payment.Amount, $"HARA: {restaurant.Name}, {package.Days}", request.Language ?? "az"),
                cancellationToken);
        }
        catch (Exception)
        {
            payment.Status = PaymentStatus.Failed;
            payment.Note = "The payment page could not be opened.";
            payment.CompletedAt = DateTimeOffset.UtcNow;
            payments.Update(payment);
            await unitOfWork.SaveChangesAsync(cancellationToken);
            throw new ValidationException("payment", "The payment page could not be opened. Please try again.");
        }

        return new StartedPaymentDto(payment.Id, url);
    }
}

/// <summary>The owner asks how one of their payments ended (the app asks after they come back from the payment page).</summary>
public sealed record GetVenuePaymentQuery(Guid PaymentId) : IRequest<PromotionPaymentDto>;

public class GetVenuePaymentQueryHandler(IUnitOfWork unitOfWork, VenueAccess access) : IRequestHandler<GetVenuePaymentQuery, PromotionPaymentDto>
{
    public async Task<PromotionPaymentDto> Handle(GetVenuePaymentQuery request, CancellationToken cancellationToken)
    {
        var member = await access.RequireApprovedOwnerAsync(cancellationToken);

        var payment = await unitOfWork.Repository<PromotionPayment>().Query()
            .FirstOrDefaultAsync(p => p.Id == request.PaymentId && p.RestaurantId == member.Restaurant!.Id, cancellationToken)
            ?? throw new NotFoundException(nameof(PromotionPayment), request.PaymentId);

        return payment.ToDto();
    }
}

/// <summary>
/// The provider's signed notice that a payment ended. Applying it twice is harmless: only a payment still waiting is changed, and
/// two notices at the same moment cannot both add days (the second save is refused).
/// </summary>
public sealed record ApplyPaymentNoticeCommand(string Data, string Signature) : IRequest<Unit>;

public class ApplyPaymentNoticeCommandHandler(IUnitOfWork unitOfWork, IPaymentProvider provider, ILogger<ApplyPaymentNoticeCommandHandler> logger)
    : IRequestHandler<ApplyPaymentNoticeCommand, Unit>
{
    public async Task<Unit> Handle(ApplyPaymentNoticeCommand request, CancellationToken cancellationToken)
    {
        var outcome = provider.ReadNotice(request.Data, request.Signature);
        if (outcome is null)
        {
            logger.LogWarning("A payment notice with a wrong signature or unreadable content was refused.");
            throw new ForbiddenException("The notice could not be verified.");
        }

        await PromotionPayments.ApplyAsync(unitOfWork, outcome, logger, cancellationToken);
        return Unit.Value;
    }
}

/// <summary>Records how a payment ended and, when it was paid, adds the days to the restaurant.</summary>
public static class PromotionPayments
{
    public static async Task ApplyAsync(IUnitOfWork unitOfWork, PaymentOutcome outcome, ILogger logger, CancellationToken cancellationToken)
    {
        if (!Guid.TryParse(outcome.OrderId, out var paymentId))
        {
            logger.LogWarning("A payment notice named an unknown order {OrderId}.", outcome.OrderId);
            return;
        }

        var payments = unitOfWork.Repository<PromotionPayment>();
        var payment = await payments.GetByIdAsync(paymentId, cancellationToken);
        if (payment is null || payment.Status != PaymentStatus.Pending)
        {
            return;
        }

        var now = DateTimeOffset.UtcNow;
        payment.ProviderTransactionId = outcome.TransactionId;
        payment.CompletedAt = now;

        if (!outcome.Success)
        {
            payment.Status = PaymentStatus.Failed;
        }
        else if (outcome.Amount is { } paid && paid != payment.Amount)
        {
            // Money arrived but not the amount we asked for: no days are given; the admin sees the note and decides.
            payment.Status = PaymentStatus.Failed;
            payment.Note = $"Amount mismatch: asked {payment.Amount}, provider says {paid}.";
            logger.LogWarning("Payment {PaymentId}: amount mismatch ({Asked} asked, {Paid} paid).", payment.Id, payment.Amount, paid);
        }
        else
        {
            var restaurant = await unitOfWork.Repository<Restaurant>().GetByIdAsync(payment.RestaurantId, cancellationToken);
            if (restaurant is null)
            {
                payment.Status = PaymentStatus.Failed;
                payment.Note = "The restaurant no longer exists.";
            }
            else
            {
                payment.Status = PaymentStatus.Paid;
                ExtendFeatured(restaurant, payment, BakuTime.DayOf(now));
                unitOfWork.Repository<Restaurant>().Update(restaurant);
            }
        }

        payments.Update(payment);

        try
        {
            await unitOfWork.SaveChangesAsync(cancellationToken);
        }
        catch (DbUpdateConcurrencyException)
        {
            // The same notice arrived twice at the same moment and the other one won; nothing more to do.
        }
    }

    /// <summary>
    /// A restaurant that is featured now gets the days after its current last day; any other starts today. Both dates are inclusive,
    /// so 7 days starting today end on today + 6.
    /// </summary>
    private static void ExtendFeatured(Restaurant restaurant, PromotionPayment payment, DateOnly today)
    {
        DateOnly from;
        DateOnly until;

        if (restaurant.FeaturedFrom is { } currentFrom && restaurant.FeaturedUntil is { } currentUntil && currentUntil >= today)
        {
            from = currentFrom;
            until = currentUntil.AddDays(payment.Days);
        }
        else
        {
            from = today;
            until = today.AddDays(payment.Days - 1);
        }

        restaurant.FeaturedFrom = from;
        restaurant.FeaturedUntil = until;
        payment.FeaturedFrom = from;
        payment.FeaturedUntil = until;
    }
}

/// <summary>Test payments only: ends a payment the way the test provider's page says (no money moves).</summary>
public sealed record CompleteSandboxPaymentCommand(string OrderId, bool Success) : IRequest<Unit>;

public class CompleteSandboxPaymentCommandHandler(IUnitOfWork unitOfWork, ILogger<CompleteSandboxPaymentCommandHandler> logger) : IRequestHandler<CompleteSandboxPaymentCommand, Unit>
{
    public async Task<Unit> Handle(CompleteSandboxPaymentCommand request, CancellationToken cancellationToken)
    {
        await PromotionPayments.ApplyAsync(unitOfWork, new PaymentOutcome(request.OrderId, request.Success, null, "sandbox"), logger, cancellationToken);
        return Unit.Value;
    }
}

// ---- Admin: the packages and the payments ----

public sealed record GetPromotionPackagesQuery : IRequest<IReadOnlyList<PromotionPackageDto>>;

public class GetPromotionPackagesQueryHandler(IUnitOfWork unitOfWork) : IRequestHandler<GetPromotionPackagesQuery, IReadOnlyList<PromotionPackageDto>>
{
    public async Task<IReadOnlyList<PromotionPackageDto>> Handle(GetPromotionPackagesQuery request, CancellationToken cancellationToken) =>
        (await unitOfWork.Repository<PromotionPackage>().Query().OrderBy(p => p.SortOrder).ThenBy(p => p.Days).ToListAsync(cancellationToken))
        .Select(p => p.ToDto()).ToList();
}

public sealed record SavePromotionPackageCommand(Guid? Id, int Days, decimal Price, bool IsActive, int SortOrder) : IRequest<PromotionPackageDto>;

public class SavePromotionPackageCommandValidator : AbstractValidator<SavePromotionPackageCommand>
{
    public SavePromotionPackageCommandValidator()
    {
        RuleFor(c => c.Days).InclusiveBetween(1, PromotionPackage.MaxDays);
        RuleFor(c => c.Price).InclusiveBetween(0.01m, 10000m).PrecisionScale(10, 2, false);
    }
}

public class SavePromotionPackageCommandHandler(IUnitOfWork unitOfWork) : IRequestHandler<SavePromotionPackageCommand, PromotionPackageDto>
{
    public async Task<PromotionPackageDto> Handle(SavePromotionPackageCommand request, CancellationToken cancellationToken)
    {
        var packages = unitOfWork.Repository<PromotionPackage>();
        PromotionPackage package;

        if (request.Id is { } id)
        {
            package = await packages.GetByIdAsync(id, cancellationToken) ?? throw new NotFoundException(nameof(PromotionPackage), id);
            package.Days = request.Days;
            package.Price = request.Price;
            package.IsActive = request.IsActive;
            package.SortOrder = request.SortOrder;
            packages.Update(package);
        }
        else
        {
            package = new PromotionPackage { Days = request.Days, Price = request.Price, IsActive = request.IsActive, SortOrder = request.SortOrder };
            await packages.AddAsync(package, cancellationToken);
        }

        await unitOfWork.SaveChangesAsync(cancellationToken);
        return package.ToDto();
    }
}

public sealed record DeletePromotionPackageCommand(Guid Id) : IRequest<Unit>;

public class DeletePromotionPackageCommandHandler(IUnitOfWork unitOfWork) : IRequestHandler<DeletePromotionPackageCommand, Unit>
{
    public async Task<Unit> Handle(DeletePromotionPackageCommand request, CancellationToken cancellationToken)
    {
        var packages = unitOfWork.Repository<PromotionPackage>();
        var package = await packages.GetByIdAsync(request.Id, cancellationToken) ?? throw new NotFoundException(nameof(PromotionPackage), request.Id);
        packages.Remove(package);
        await unitOfWork.SaveChangesAsync(cancellationToken);
        return Unit.Value;
    }
}

/// <summary>Admin: the newest payments, with the restaurant and how each ended.</summary>
public sealed record GetAdminPaymentsQuery(int Take = 200) : IRequest<IReadOnlyList<AdminPaymentDto>>;

public class GetAdminPaymentsQueryHandler(IUnitOfWork unitOfWork) : IRequestHandler<GetAdminPaymentsQuery, IReadOnlyList<AdminPaymentDto>>
{
    public async Task<IReadOnlyList<AdminPaymentDto>> Handle(GetAdminPaymentsQuery request, CancellationToken cancellationToken) =>
        await unitOfWork.Repository<PromotionPayment>().Query()
            .OrderByDescending(p => p.CreatedAt)
            .Take(Math.Clamp(request.Take, 1, 500))
            .Select(p => new AdminPaymentDto(p.Id, p.RestaurantId, p.Restaurant!.Name, p.Days, p.Amount, p.Status.ToString().ToLowerInvariant(), p.ProviderTransactionId, p.Note, p.CreatedAt, p.CompletedAt))
            .ToListAsync(cancellationToken);
}
