using System.Globalization;
using System.Net.Http.Json;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Hara.Application.Common.Interfaces;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;

namespace Hara.Infrastructure.Payments;

public class PaymentOptions
{
    public const string SectionName = "Payments";

    /// <summary>"None" (no payment yet), "Sandbox" (a test page, no money) or "Epoint".</summary>
    public string Provider { get; set; } = "None";

    /// <summary>The public address of this API (for example https://api.hara.rest); the provider sends the owner and its notice back here.</summary>
    public string PublicBaseUrl { get; set; } = string.Empty;

    public EpointOptions Epoint { get; set; } = new();
}

public class EpointOptions
{
    /// <summary>Epoint's address for starting a payment.</summary>
    public string ApiUrl { get; set; } = "https://epoint.az/api/1/request";

    /// <summary>The merchant's public key (it is not a secret) and private key (a secret; never in the repository).</summary>
    public string PublicKey { get; set; } = string.Empty;

    public string PrivateKey { get; set; } = string.Empty;
}

/// <summary>
/// Epoint (epoint.az): the request and the notice are a base64 JSON "data" with a "signature" = base64(SHA-1(private key + data + private key)).
/// The owner types the card on Epoint's own page; HARA never sees it.
/// </summary>
public class EpointPaymentProvider(HttpClient http, IOptions<PaymentOptions> options, ILogger<EpointPaymentProvider> logger) : IPaymentProvider
{
    private readonly PaymentOptions _options = options.Value;

    public bool IsAvailable =>
        !string.IsNullOrWhiteSpace(_options.Epoint.PublicKey) && !string.IsNullOrWhiteSpace(_options.Epoint.PrivateKey) && !string.IsNullOrWhiteSpace(_options.PublicBaseUrl);

    public async Task<string> CreateCheckoutAsync(CheckoutRequest request, CancellationToken cancellationToken)
    {
        var baseUrl = _options.PublicBaseUrl.TrimEnd('/');
        var payload = new Dictionary<string, object>
        {
            ["public_key"] = _options.Epoint.PublicKey,
            ["amount"] = request.Amount,
            ["currency"] = "AZN",
            ["language"] = request.Language is "ru" or "en" ? request.Language : "az",
            ["order_id"] = request.OrderId,
            ["description"] = request.Description,
            ["success_redirect_url"] = $"{baseUrl}/pay/done?order={request.OrderId}",
            ["error_redirect_url"] = $"{baseUrl}/pay/failed?order={request.OrderId}",
            ["result_url"] = $"{baseUrl}/api/payments/epoint/notice"
        };

        var data = Convert.ToBase64String(JsonSerializer.SerializeToUtf8Bytes(payload));
        using var content = new FormUrlEncodedContent(new Dictionary<string, string> { ["data"] = data, ["signature"] = Sign(data) });

        using var response = await http.PostAsync(_options.Epoint.ApiUrl, content, cancellationToken);
        var body = await response.Content.ReadAsStringAsync(cancellationToken);
        if (!response.IsSuccessStatusCode)
        {
            logger.LogWarning("Epoint refused to start a payment: HTTP {Status}.", (int)response.StatusCode);
            throw new InvalidOperationException("The payment service refused the request.");
        }

        using var json = JsonDocument.Parse(body);
        if (json.RootElement.TryGetProperty("redirect_url", out var url) && url.GetString() is { Length: > 0 } redirect
            && Uri.TryCreate(redirect, UriKind.Absolute, out var uri) && uri.Scheme == Uri.UriSchemeHttps)
        {
            return redirect;
        }

        logger.LogWarning("Epoint did not return a payment page address.");
        throw new InvalidOperationException("The payment service gave no payment page.");
    }

    public PaymentOutcome? ReadNotice(string data, string signature)
    {
        if (!IsAvailable || string.IsNullOrEmpty(data) || string.IsNullOrEmpty(signature))
        {
            return null;
        }

        // Compared in constant time, so the signature cannot be guessed byte by byte.
        var expected = Encoding.UTF8.GetBytes(Sign(data));
        if (!CryptographicOperations.FixedTimeEquals(expected, Encoding.UTF8.GetBytes(signature)))
        {
            return null;
        }

        try
        {
            using var json = JsonDocument.Parse(Convert.FromBase64String(data));
            var root = json.RootElement;

            var orderId = root.GetProperty("order_id").GetString();
            if (string.IsNullOrEmpty(orderId))
            {
                return null;
            }

            var success = root.TryGetProperty("status", out var status) && status.GetString() == "success";
            decimal? amount = null;
            if (root.TryGetProperty("amount", out var amountElement))
            {
                amount = amountElement.ValueKind == JsonValueKind.Number
                    ? amountElement.GetDecimal()
                    : decimal.TryParse(amountElement.GetString(), NumberStyles.Number, CultureInfo.InvariantCulture, out var parsed) ? parsed : null;
            }

            var transaction = root.TryGetProperty("transaction", out var t) ? t.ToString() : null;
            return new PaymentOutcome(orderId, success, amount, transaction);
        }
        catch (Exception ex) when (ex is FormatException or JsonException or KeyNotFoundException or InvalidOperationException)
        {
            return null;
        }
    }

    private string Sign(string data)
    {
        var bytes = Encoding.UTF8.GetBytes(_options.Epoint.PrivateKey + data + _options.Epoint.PrivateKey);
        return Convert.ToBase64String(SHA1.HashData(bytes));
    }
}

/// <summary>A test payment page on our own server: nothing is charged. Only used when Payments:Provider is "Sandbox".</summary>
public class SandboxPaymentProvider(IOptions<PaymentOptions> options) : IPaymentProvider
{
    public bool IsAvailable => true;

    public Task<string> CreateCheckoutAsync(CheckoutRequest request, CancellationToken cancellationToken) =>
        Task.FromResult($"{options.Value.PublicBaseUrl.TrimEnd('/')}/pay/sandbox/{request.OrderId}?amount={request.Amount.ToString(CultureInfo.InvariantCulture)}");

    // The sandbox page ends payments itself; there is no outside notice to believe.
    public PaymentOutcome? ReadNotice(string data, string signature) => null;
}

/// <summary>Used while no provider is set up: owners are told payment is not available yet.</summary>
public class NoPaymentProvider : IPaymentProvider
{
    public bool IsAvailable => false;

    public Task<string> CreateCheckoutAsync(CheckoutRequest request, CancellationToken cancellationToken) =>
        throw new InvalidOperationException("Payment is not set up.");

    public PaymentOutcome? ReadNotice(string data, string signature) => null;
}
