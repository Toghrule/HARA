using Hara.Domain.Common;

namespace Hara.Domain.Payments;

/// <summary>What a restaurant can buy to be one of the picks at the top of the app: a number of days for a price. Set by the admin.</summary>
public class PromotionPackage : BaseAuditableEntity
{
    public const int MaxDays = 365;

    /// <summary>How many days the restaurant is featured.</summary>
    public int Days { get; set; }

    /// <summary>The price in manat (AZN).</summary>
    public decimal Price { get; set; }

    /// <summary>Only active packages are offered to owners.</summary>
    public bool IsActive { get; set; } = true;

    public int SortOrder { get; set; }
}
