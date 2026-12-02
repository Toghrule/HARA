using Hara.Application.Common.Interfaces;
using Hara.Application.Notifications;
using Hara.Infrastructure.Email;
using Hara.Infrastructure.Files;
using Hara.Infrastructure.Notifications;
using Hara.Infrastructure.Payments;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;

namespace Hara.Infrastructure;

public static class DependencyInjection
{
    public static IServiceCollection AddInfrastructure(this IServiceCollection services, IConfiguration configuration)
    {
        services.Configure<FileStorageOptions>(configuration.GetSection(FileStorageOptions.SectionName));
        services.AddScoped<IFileStorageService, LocalFileStorageService>();

        services.Configure<FirebaseOptions>(configuration.GetSection(FirebaseOptions.SectionName));
        services.AddSingleton<IPushSender, FirebasePushSender>();
        services.AddSingleton<IGoogleTokenVerifier, GoogleTokenVerifier>();

        // Email: through an SMTP service when one is set up; in development the messages go to the log; otherwise sending fails.
        services.Configure<EmailOptions>(configuration.GetSection(EmailOptions.SectionName));
        var email = configuration.GetSection(EmailOptions.SectionName).Get<EmailOptions>() ?? new EmailOptions();
        if (!string.IsNullOrWhiteSpace(email.Host))
        {
            services.AddSingleton<IEmailSender, SmtpEmailSender>();
        }
        else if (email.LogInstead)
        {
            services.AddSingleton<IEmailSender, LoggingEmailSender>();
        }
        else
        {
            services.AddSingleton<IEmailSender, UnconfiguredEmailSender>();
        }

        // Online payment: Epoint, a test page of our own (Sandbox), or none yet.
        services.Configure<PaymentOptions>(configuration.GetSection(PaymentOptions.SectionName));
        var payments = configuration.GetSection(PaymentOptions.SectionName).Get<PaymentOptions>() ?? new PaymentOptions();
        switch (payments.Provider.ToLowerInvariant())
        {
            case "epoint":
                services.AddHttpClient<IPaymentProvider, EpointPaymentProvider>(client => client.Timeout = TimeSpan.FromSeconds(20));
                break;
            case "sandbox":
                services.AddSingleton<IPaymentProvider, SandboxPaymentProvider>();
                break;
            default:
                services.AddSingleton<IPaymentProvider, NoPaymentProvider>();
                break;
        }

        return services;
    }
}
