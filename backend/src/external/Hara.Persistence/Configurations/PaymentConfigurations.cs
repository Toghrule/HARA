using Hara.Domain.Payments;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Hara.Persistence.Configurations;

public class PromotionPackageConfiguration : IEntityTypeConfiguration<PromotionPackage>
{
    public void Configure(EntityTypeBuilder<PromotionPackage> builder)
    {
        builder.Property(p => p.Price).HasPrecision(10, 2);
        builder.ToTable(table => table.HasCheckConstraint("CK_PromotionPackages_Days", "\"Days\" BETWEEN 1 AND 365"));
    }
}

public class PromotionPaymentConfiguration : IEntityTypeConfiguration<PromotionPayment>
{
    public void Configure(EntityTypeBuilder<PromotionPayment> builder)
    {
        builder.Property(p => p.Amount).HasPrecision(10, 2);
        builder.Property(p => p.Status).HasConversion<int>().IsConcurrencyToken();
        builder.Property(p => p.ProviderTransactionId).HasMaxLength(200);
        builder.Property(p => p.Note).HasMaxLength(500);

        // Status is checked when saving: two notices for one payment at the same moment cannot both be saved (so days are never added twice).

        builder.HasOne(p => p.Restaurant)
            .WithMany()
            .HasForeignKey(p => p.RestaurantId)
            .OnDelete(DeleteBehavior.Cascade);

        // Deleting a package keeps the payments that were made for it.
        builder.HasOne<PromotionPackage>()
            .WithMany()
            .HasForeignKey(p => p.PackageId)
            .OnDelete(DeleteBehavior.SetNull);

        builder.HasIndex(p => new { p.RestaurantId, p.CreatedAt });
    }
}
