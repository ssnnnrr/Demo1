using System;
using System.Collections.Generic;

namespace Demo1.Data;

public partial class MaterialType
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public float LossPercentage { get; set; }

    public virtual ICollection<Material> Materials { get; set; } = new List<Material>();
}
