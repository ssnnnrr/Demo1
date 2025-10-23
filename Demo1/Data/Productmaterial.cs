using System;
using System.Collections.Generic;

namespace Demo1.Data;

public partial class ProductMaterial
{
    public int ProductId { get; set; }

    public int MaterialId { get; set; }

    public float Quantity { get; set; }

    public virtual Material Material { get; set; } = null!;

    public virtual Product Product { get; set; } = null!;
}
