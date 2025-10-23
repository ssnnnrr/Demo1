using System;
using System.Collections.Generic;

namespace Demo1.Data;

public partial class Supplier
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public int SupplierTypeId { get; set; }

    public string Inn { get; set; } = null!;

    public int? Rating { get; set; }

    public DateOnly? StartDate { get; set; }

    public virtual SupplierType SupplierType { get; set; } = null!;

    public virtual ICollection<Material> Materials { get; set; } = new List<Material>();
}
