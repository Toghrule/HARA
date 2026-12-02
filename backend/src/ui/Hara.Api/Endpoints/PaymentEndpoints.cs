using System.Text.Json;
using Hara.Api.RateLimiting;
using Hara.Application.Promotions;
using MediatR;

namespace Hara.Api.Endpoints;

/// <summary>
/// Paying to be featured: the owner's side (packages, start a payment, how it ended), the admin's side (packages and payments), the payment
/// provider's notice, and the small web pages the owner lands on after the provider's page. The card is typed on the provider's own page.
/// </summary>
public static class PaymentEndpoints
{
    public static IEndpointRouteBuilder MapPaymentEndpoints(this IEndpointRouteBuilder app)
    {
        var venue = app.MapGroup("/api/venue/promotion")
            .WithTags("Venue.Promotion")
            .RequireAuthorization("VenueMember")
            .RequireRateLimiting(RateLimitPolicies.Payments);

        venue.MapGet("/", async (ISender sender, CancellationToken cancellationToken) =>
                Results.Ok(await sender.Send(new GetVenuePromotionQuery(), cancellationToken)))
            .WithName("GetVenuePromotion");

        venue.MapPost("/checkout", async (CheckoutBody body, ISender sender, CancellationToken cancellationToken) =>
                Results.Ok(await sender.Send(new StartPromotionPaymentCommand(body.PackageId, body.Language), cancellationToken)))
            .WithName("StartPromotionPayment");

        venue.MapGet("/payments/{id:guid}", async (Guid id, ISender sender, CancellationToken cancellationToken) =>
                Results.Ok(await sender.Send(new GetVenuePaymentQuery(id), cancellationToken)))
            .WithName("GetVenuePayment");

        var admin = app.MapGroup("/api/admin")
            .WithTags("Admin.Promotion")
            .RequireAuthorization("Admin");

        admin.MapGet("/promotion-packages", async (ISender sender, CancellationToken cancellationToken) =>
                Results.Ok(await sender.Send(new GetPromotionPackagesQuery(), cancellationToken)))
            .WithName("AdminGetPromotionPackages");

        admin.MapPost("/promotion-packages", async (PackageBody body, ISender sender, CancellationToken cancellationToken) =>
            {
                var result = await sender.Send(new SavePromotionPackageCommand(null, body.Days, body.Price, body.IsActive, body.SortOrder), cancellationToken);
                return Results.Created((string?)null, result);
            })
            .WithName("AdminCreatePromotionPackage");

        admin.MapPut("/promotion-packages/{id:guid}", async (Guid id, PackageBody body, ISender sender, CancellationToken cancellationToken) =>
                Results.Ok(await sender.Send(new SavePromotionPackageCommand(id, body.Days, body.Price, body.IsActive, body.SortOrder), cancellationToken)))
            .WithName("AdminUpdatePromotionPackage");

        admin.MapDelete("/promotion-packages/{id:guid}", async (Guid id, ISender sender, CancellationToken cancellationToken) =>
            {
                await sender.Send(new DeletePromotionPackageCommand(id), cancellationToken);
                return Results.NoContent();
            })
            .WithName("AdminDeletePromotionPackage");

        admin.MapGet("/payments", async (ISender sender, CancellationToken cancellationToken) =>
                Results.Ok(await sender.Send(new GetAdminPaymentsQuery(), cancellationToken)))
            .WithName("AdminGetPayments");

        // The provider's notice that a payment ended. Anyone can call this address, so nothing is believed without the signature.
        app.MapPost("/api/payments/epoint/notice", async (HttpContext context, ISender sender, CancellationToken cancellationToken) =>
            {
                string? data = null;
                string? signature = null;

                if (context.Request.HasFormContentType)
                {
                    var form = await context.Request.ReadFormAsync(cancellationToken);
                    data = form["data"];
                    signature = form["signature"];
                }
                else
                {
                    try
                    {
                        using var json = await JsonDocument.ParseAsync(context.Request.Body, cancellationToken: cancellationToken);
                        data = json.RootElement.TryGetProperty("data", out var d) ? d.GetString() : null;
                        signature = json.RootElement.TryGetProperty("signature", out var s) ? s.GetString() : null;
                    }
                    catch (JsonException)
                    {
                        return Results.BadRequest();
                    }
                }

                await sender.Send(new ApplyPaymentNoticeCommand(data ?? string.Empty, signature ?? string.Empty), cancellationToken);
                return Results.Ok();
            })
            .WithTags("Payments")
            .WithName("EpointPaymentNotice")
            .RequireRateLimiting(RateLimitPolicies.ReservationStatusChecks)
            .AllowAnonymous()
            .ExcludeFromDescription();

        // Where the owner lands after the provider's page. Only words: the answer to the app comes from the notice, not from here.
        app.MapGet("/pay/done", () => Results.Content(Page("Ödəniş qəbul edildi", "Təşəkkür edirik. HARA tətbiqinə qayıdın: restoranınız bir neçə saniyəyə önə çıxarılacaq."), "text/html; charset=utf-8"))
            .ExcludeFromDescription().AllowAnonymous();

        app.MapGet("/pay/failed", () => Results.Content(Page("Ödəniş alınmadı", "Ödəniş tamamlanmadı, kartınızdan vəsait çıxmayıb. HARA tətbiqinə qayıdıb yenidən cəhd edə bilərsiniz."), "text/html; charset=utf-8"))
            .ExcludeFromDescription().AllowAnonymous();

        // The test payment page (no money). Only exists while Payments:Provider is "Sandbox".
        if (string.Equals(app.ServiceProvider.GetRequiredService<IConfiguration>()["Payments:Provider"], "sandbox", StringComparison.OrdinalIgnoreCase))
        {
            app.MapGet("/pay/sandbox/{orderId}", (string orderId, string? amount) =>
                {
                    if (!Guid.TryParseExact(orderId, "N", out _))
                    {
                        return Results.NotFound();
                    }

                    var safeAmount = decimal.TryParse(amount, System.Globalization.NumberStyles.Number, System.Globalization.CultureInfo.InvariantCulture, out var a)
                        ? a.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture)
                        : "?";
                    var body = $"""
                        <p>Bu <b>test</b> ödəniş səhifəsidir, real pul çıxmır.</p>
                        <p>Məbləğ: <b>{safeAmount} ₼</b></p>
                        <form method="post" action="/pay/sandbox/{orderId}">
                          <button name="outcome" value="success" style="padding:14px 20px;font-size:16px;margin:6px">Ödənişi təsdiqlə</button>
                          <button name="outcome" value="failed" style="padding:14px 20px;font-size:16px;margin:6px">Ləğv et</button>
                        </form>
                        """;
                    return Results.Content(Page("Test ödənişi", body, raw: true), "text/html; charset=utf-8");
                })
                .ExcludeFromDescription().AllowAnonymous();

            app.MapPost("/pay/sandbox/{orderId}", async (string orderId, HttpContext context, ISender sender, CancellationToken cancellationToken) =>
                {
                    if (!Guid.TryParseExact(orderId, "N", out _))
                    {
                        return Results.NotFound();
                    }

                    var form = await context.Request.ReadFormAsync(cancellationToken);
                    var success = form["outcome"] == "success";
                    await sender.Send(new CompleteSandboxPaymentCommand(orderId, success), cancellationToken);
                    return Results.Redirect(success ? "/pay/done" : "/pay/failed");
                })
                .ExcludeFromDescription().AllowAnonymous();
        }

        return app;
    }

    private static string Page(string title, string text, bool raw = false) => $$"""
        <!doctype html><html lang="az"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
        <title>{{System.Net.WebUtility.HtmlEncode(title)}}</title></head>
        <body style="font-family:sans-serif;max-width:420px;margin:40px auto;padding:0 16px;text-align:center">
        <h2>{{System.Net.WebUtility.HtmlEncode(title)}}</h2>{{(raw ? text : "<p>" + System.Net.WebUtility.HtmlEncode(text) + "</p>")}}
        </body></html>
        """;

    private sealed record CheckoutBody(Guid PackageId, string? Language);

    private sealed record PackageBody(int Days, decimal Price, bool IsActive, int SortOrder);
}
