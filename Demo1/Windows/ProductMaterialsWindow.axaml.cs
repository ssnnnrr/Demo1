using Avalonia.Controls;
using Avalonia.Interactivity;
using Demo1.Data;
using Microsoft.EntityFrameworkCore;
using System.Linq;

namespace Demo1.Windows
{
    public partial class ProductMaterialsWindow : Window
    {
        private readonly int _productId;

        public ProductMaterialsWindow(int productId)
        {
            InitializeComponent();
            _productId = productId;
            LoadData();
        }

        private void LoadData()
        {
            var product = App.DbContext.Products.FirstOrDefault(p => p.Id == _productId);
            if (product != null)
            {
                WindowTitle.Text = $"Состав для: {product.Name}";
            }

            var materials = App.DbContext.ProductMaterials
                               .Include(pm => pm.Material) 
                               .Where(pm => pm.ProductId == _productId)
                               .ToList();

            MaterialsDataGrid.ItemsSource = materials;
        }

        private void BackButton_Click(object? sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}