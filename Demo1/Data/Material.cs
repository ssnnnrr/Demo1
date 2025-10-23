// Файл: Data/Material.cs
using System.Collections.Generic; // Убедись, что этот using есть

namespace Demo1.Data
{
    public partial class Material
    {
        public Material()
        {
            // Инициализируем коллекции в конструкторе
            ProductMaterials = new HashSet<ProductMaterial>();
            Suppliers = new HashSet<Supplier>();
        }

        // --- Основные свойства из твоей БД ---
        public int Id { get; set; }
        public string Name { get; set; } = null!;
        public int MaterialTypeId { get; set; }
        public decimal Price { get; set; }
        public double StockQuantity { get; set; }
        public double MinStockQuantity { get; set; }
        public double? PackageQuantity { get; set; }
        public int UnitId { get; set; }

        // --- Свойства навигации ---
        public virtual MaterialType MaterialType { get; set; } = null!;
        public virtual Unit Unit { get; set; } = null!;

        // === ВОТ НЕДОСТАЮЩЕЕ СВОЙСТВО ===
        // Это свойство связывает один материал со многими записями в таблице "состава продукции"
        public virtual ICollection<ProductMaterial> ProductMaterials { get; set; }

        // Это свойство для связи "многие-ко-многим" с поставщиками
        public virtual ICollection<Supplier> Suppliers { get; set; }
    }
}