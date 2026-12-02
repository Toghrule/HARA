using System.Globalization;
using System.Threading.RateLimiting;
using Microsoft.AspNetCore.RateLimiting;

namespace Hara.Api.RateLimiting;

/// <summary>Names of the rate-limit policies applied to anonymous endpoints.</summary>
public static class RateLimitPolicies
{
    public const string Reservations = "Reservations";
    public const string Submissions = "Submissions";
    public const string ReservationCancels = "ReservationCancels";
    public const string Registrations = "Registrations";
    public const string ReservationStatusChecks = "ReservationStatusChecks";
    public const string Login = "Login";
    public const string Devices = "Devices";
    public const string PasswordResetRequests = "PasswordResetRequests";
    public const string PasswordResetChecks = "PasswordResetChecks";
    public const string DiscountCodes = "DiscountCodes";
    public const string RestaurantEvents = "RestaurantEvents";
    public const string Reviews = "Reviews";
    public const string Payments = "Payments";
}

public sealed class RateLimitPolicyOptions
{
    public int PermitLimit { get; set; }

    public int WindowMinutes { get; set; }
}

public static class RateLimitingExtensions
{
    /// <summary>
    /// Limits how often one client IP can call the anonymous endpoints that create data or check
    /// credentials, so a script can't flood the venues' reservations or the admin's submission queue,
    /// guess reservation codes, or guess the admin password. Limits come from the
    /// <c>RateLimiting:{Policy}</c> configuration section (permits per window, in minutes).
    /// </summary>
    /// <remarks>
    /// The partition key is the connection's remote IP. Behind a reverse proxy every request would
    /// share the proxy's IP, so forwarded-headers handling must be configured at deployment time.
    /// </remarks>
    public static IServiceCollection AddHaraRateLimiting(this IServiceCollection services, IConfiguration configuration)
    {
        services.AddRateLimiter(options =>
        {
            options.RejectionStatusCode = StatusCodes.Status429TooManyRequests;
            options.OnRejected = WriteTooManyRequestsAsync;

            AddPerIpPolicy(options, configuration, RateLimitPolicies.Reservations, defaultPermitLimit: 5);
            AddPerIpPolicy(options, configuration, RateLimitPolicies.ReservationCancels, defaultPermitLimit: 10);
            AddPerIpPolicy(options, configuration, RateLimitPolicies.Registrations, defaultPermitLimit: 5);
            AddPerIpPolicy(options, configuration, RateLimitPolicies.ReservationStatusChecks, defaultPermitLimit: 600);
            AddPerIpPolicy(options, configuration, RateLimitPolicies.Submissions, defaultPermitLimit: 3);
            AddPerIpPolicy(options, configuration, RateLimitPolicies.Login, defaultPermitLimit: 10, defaultWindowMinutes: 10);
            AddPerIpPolicy(options, configuration, RateLimitPolicies.Devices, defaultPermitLimit: 60);
            AddPerIpPolicy(options, configuration, RateLimitPolicies.PasswordResetRequests, defaultPermitLimit: 5);
            // The app asks every few seconds while the owner waits for HARA's answer.
            AddPerIpPolicy(options, configuration, RateLimitPolicies.PasswordResetChecks, defaultPermitLimit: 600);
            // A code per tap; many customers of one cafe can share its wifi, so the limit is roomy.
            AddPerIpPolicy(options, configuration, RateLimitPolicies.DiscountCodes, defaultPermitLimit: 60);
            // Taps on restaurants: every page open and every tap on the map counts.
            AddPerIpPolicy(options, configuration, RateLimitPolicies.RestaurantEvents, defaultPermitLimit: 600);
            // Writing or changing a review.
            AddPerIpPolicy(options, configuration, RateLimitPolicies.Reviews, defaultPermitLimit: 60);
            // Starting a payment and asking how it ended (the app asks a few times after the owner comes back).
            AddPerIpPolicy(options, configuration, RateLimitPolicies.Payments, defaultPermitLimit: 120);
        });

        return services;
    }

    private static void AddPerIpPolicy(RateLimiterOptions options, IConfiguration configuration, string policyName, int defaultPermitLimit, int defaultWindowMinutes = 60)
    {
        var settings = new RateLimitPolicyOptions { PermitLimit = defaultPermitLimit, WindowMinutes = defaultWindowMinutes };
        configuration.GetSection($"RateLimiting:{policyName}").Bind(settings);

        options.AddPolicy(policyName, httpContext => RateLimitPartition.GetFixedWindowLimiter(
            httpContext.Connection.RemoteIpAddress?.ToString() ?? "unknown",
            _ => new FixedWindowRateLimiterOptions
            {
                PermitLimit = settings.PermitLimit,
                Window = TimeSpan.FromMinutes(settings.WindowMinutes),
                QueueLimit = 0,
            }));
    }

    private static async ValueTask WriteTooManyRequestsAsync(OnRejectedContext context, CancellationToken cancellationToken)
    {
        var response = context.HttpContext.Response;
        response.StatusCode = StatusCodes.Status429TooManyRequests;

        if (context.Lease.TryGetMetadata(MetadataName.RetryAfter, out var retryAfter))
        {
            response.Headers.RetryAfter = ((int)Math.Ceiling(retryAfter.TotalSeconds)).ToString(CultureInfo.InvariantCulture);
        }

        // Same shape as the error responses ExceptionHandlingMiddleware writes.
        response.ContentType = "application/problem+json";
        await response.WriteAsJsonAsync(
            new { title = "Too many attempts. Please try again later.", status = StatusCodes.Status429TooManyRequests },
            cancellationToken);
    }
}
