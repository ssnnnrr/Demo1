// Файл: Data/AppDbContext.cs
using Microsoft.EntityFrameworkCore;
namespace Demo1.Data;

public partial class AppDbContext : DbContext
{
    public AppDbContext() { }
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

    public virtual DbSet<Material> Materials { get; set; }
    public virtual DbSet<MaterialType> MaterialTypes { get; set; }
    public virtual DbSet<Product> Products { get; set; }
    public virtual DbSet<ProductMaterial> ProductMaterials { get; set; }
    public virtual DbSet<ProductType> ProductTypes { get; set; }
    public virtual DbSet<Supplier> Suppliers { get; set; }
    public virtual DbSet<SupplierType> SupplierTypes { get; set; }
    public virtual DbSet<Unit> Units { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        => optionsBuilder.UseNpgsql("Host=localhost;Port=5432;Database=Demo2025Primer;Username=postgres;Password=12345");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        // === Конфигурация для Product ===
        modelBuilder.Entity<Product>(entity =>
        {
            // Указываем реальное имя таблицы в БД
            entity.ToTable("products");

            // Явно указываем, какому столбцу в БД соответствует каждое свойство C#
            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.ArticleNumber).HasColumnName("article_number");
            entity.Property(e => e.Name).HasColumnName("name");
            entity.Property(e => e.ProductTypeId).HasColumnName("product_type_id"); // <-- КЛЮЧЕВОЕ ИСПРАВЛЕНИЕ
            entity.Property(e => e.MinPriceForAgent).HasColumnName("min_price_for_agent");
            entity.Property(e => e.RollWidth).HasColumnName("roll_width");

            // Настраиваем связь
            entity.HasOne(d => d.ProductType).WithMany(p => p.Products).HasForeignKey(d => d.ProductTypeId);
        });

        // === Конфигурация для ProductType ===
        modelBuilder.Entity<ProductType>(entity =>
        {
            entity.ToTable("producttypes"); // Имя из твоего скриншота
            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Name).HasColumnName("name");
            entity.Property(e => e.Coefficient).HasColumnName("coefficient");
        });

        // === Конфигурация для ProductMaterial ===
        modelBuilder.Entity<ProductMaterial>(entity =>
        {
            entity.ToTable("productmaterials"); // Имя из твоего скриншота
            entity.HasKey(e => new { e.ProductId, e.MaterialId });
            entity.Property(e => e.ProductId).HasColumnName("product_id");
            entity.Property(e => e.MaterialId).HasColumnName("material_id");
            entity.Property(e => e.Quantity).HasColumnName("quantity");
            entity.HasOne(d => d.Product).WithMany(p => p.ProductMaterials).HasForeignKey(d => d.ProductId);
            entity.HasOne(d => d.Material).WithMany(p => p.ProductMaterials).HasForeignKey(d => d.MaterialId);
        });

        modelBuilder.Entity<Material>(entity =>
        {
            // Указываем реальное имя таблицы в БД
            entity.ToTable("materials");

            // Явно указываем, какому столбцу в БД соответствует каждое свойство C#
            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Name).HasColumnName("name");
            entity.Property(e => e.MaterialTypeId).HasColumnName("material_type_id");
            entity.Property(e => e.Price).HasColumnName("price");
            entity.Property(e => e.StockQuantity).HasColumnName("stock_quantity");

            // === ВОТ КЛЮЧЕВОЕ ИСПРАВЛЕНИЕ ===
            entity.Property(e => e.MinStockQuantity).HasColumnName("min_stock_quantity");

            entity.Property(e => e.PackageQuantity).HasColumnName("package_quantity");
            entity.Property(e => e.UnitId).HasColumnName("unit_id");

            // Настраиваем связи
            entity.HasOne(d => d.MaterialType).WithMany(p => p.Materials).HasForeignKey(d => d.MaterialTypeId);
            entity.HasOne(d => d.Unit).WithMany(p => p.Materials).HasForeignKey(d => d.UnitId);
        });

        // Добавь аналогичные блоки для MaterialType, Supplier, SupplierType, Unit, если с ними возникнут ошибки
        // Пример:
        modelBuilder.Entity<MaterialType>(entity =>
        {
            entity.ToTable("materialtypes");

            // --- ВОТ ИСПРАВЛЕНИЕ ---
            entity.Property(e => e.Id).HasColumnName("id");

            entity.Property(e => e.Name).HasColumnName("name");
            entity.Property(e => e.LossPercentage).HasColumnName("loss_percentage");
        });
        modelBuilder.Entity<Supplier>(entity => { entity.ToTable("suppliers"); });
        modelBuilder.Entity<SupplierType>(entity => { entity.ToTable("suppliertypes"); });
        modelBuilder.Entity<Unit>(entity => { entity.ToTable("units"); });


        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}