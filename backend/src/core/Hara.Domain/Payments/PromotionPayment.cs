using Hara.Domain.Common;
using Hara.Domain.Restaurants;

namespace Hara.Domain.Payments;

public enum PaymentStatus
{
    /// <summary>The owner was sent to the payment page; no answer yet.</summary>
    Pending = 0,

    /// <summary>Paid; the restaurant's featured days were added.</summary>
    Paid = 1,

    /// <summary>Declined, cancelled or not matching; nothing was added.</summary>
    Failed = 2
}

/// <summary>
/// One attempt of an owner to pay for featuring a restaurant. The package is copied here (days and price), so changing or removing
/// the package later never changes what this payment was for. The card itself is never seen by HARA: it is typed on the payment
/// provider's page.
/// </summary>
public class PromotionPayment : BaseAuditableEntity
{
    public Guid RestaurantId { get; set; }

    public Restaurant? Restaurant { get; set; }

    /// <summary>The package that was chosen; <c>null</c> once the admin has deleted it.</summary>
    public Guid? PackageId { get; set; }

    public int Days { get; set; }

    /// <summary>The amount in manat (AZN) that was asked for.</summary>
    public decimal Amount { get; set; }

    public PaymentStatus Status { get; set; } = PaymentStatus.Pending;

    /// <summary>The provider's own number for the payment, once it tells us.</summary>
    public string? ProviderTransactionId { get; set; }

    /// <summary>When it was paid (or failed).</summary>
    public DateTimeOffset? CompletedAt { get; set; }

    /// <summary>A short note for the admin when something was off (for example the amount did not match).</summary>
    public string? Note { get; set; }

    /// <summary>The first and last featured day (inclusive) this payment gave, once paid.</summary>
    public DateOnly? FeaturedFrom { get; set; }

    public DateOnly? FeaturedUntil { get; set; }

    /// <summary>Who started it (the owner's account), for the record.</summary>
    public Guid StartedByUserId { get; set; }
}
