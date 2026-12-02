namespace Hara.Application.Common.Interfaces;

/// <summary>What the payment provider needs to start a payment.</summary>
/// <param name="OrderId">Our number for the payment; the provider sends it back.</param>
/// <param name="Amount">In manat (AZN).</param>
public sealed record CheckoutRequest(string OrderId, decimal Amount, string Description, string Language);

/// <summary>The provider's answer about a payment.</summary>
public sealed record PaymentOutcome(string OrderId, bool Success, decimal? Amount, string? TransactionId);

/// <summary>
/// The online payment service (Epoint, or the test one). The owner types the card on the provider's own page, so HARA never
/// receives card data; it only receives the provider's signed answer.
/// </summary>
public interface IPaymentProvider
{
    /// <summary>Is payment set up on this server? When not, owners are told it is not available yet.</summary>
    bool IsAvailable { get; }

    /// <summary>Starts a payment; returns the address of the provider's page where the owner enters the card.</summary>
    Task<string> CreateCheckoutAsync(CheckoutRequest request, CancellationToken cancellationToken);

    /// <summary>Reads the provider's notice (data and signature); <c>null</c> when the signature is wrong or the notice is unreadable.</summary>
    PaymentOutcome? ReadNotice(string data, string signature);
}
