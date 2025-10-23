using System;
using System.Collections.Generic;

namespace Demo1.Data;

public partial class Product
{
    public int Id { get; set; }

    public string ArticleNumber { get; set; } = null!;

    public string Name { get; set; } = null!;

    public int ProductTypeId { get; set; }

    public decimal? MinPriceForAgent { get; set; }

    public decimal? RollWidth { get; set; }
    public virtual ProductType ProductType { get; set; } = null!;
    public virtual ICollection<ProductMaterial> ProductMaterials { get; set; } = new List<ProductMaterial>();
}
