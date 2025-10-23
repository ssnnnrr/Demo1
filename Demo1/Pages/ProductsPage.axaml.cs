using Avalonia.Controls;
using Avalonia.Interactivity;
using Microsoft.EntityFrameworkCore;
using Demo1.Data;
using Demo1.Windows;
using System;
using System.Linq;
using System.Threading.Tasks;

namespace Demo1.Pages
{
    public class ProductDisplayItem
    {
        public string ArticleNumber { get; set; }
        public string Name { get; set; }
        public string ProductTypeName { get; set; }
        public decimal Cost { get; set; }
        public decimal MinPriceForAgent { get; set; }
        public decimal RollWidth { get; set; }
        public Product OriginalProduct { get; set; }
    }

    public partial class ProductsPage : UserControl
    {
        public ProductsPage() { InitializeComponent(); }

        protected override void OnLoaded(RoutedEventArgs e)
        {
            base.OnLoaded(e);
            LoadProductsData();
        }

        private void LoadProductsData()
        {
            var productsFromDb = App.DbContext.Products
                                  .Include(p => p.ProductType)
                                  .Include(p => p.ProductMaterials)
                                  .ThenInclude(pm => pm.Material)
                                  .ToList();

            var displayItems = productsFromDb.Select(p => new ProductDisplayItem
            {
                ArticleNumber = p.ArticleNumber,
                Name = p.Name,
                ProductTypeName = p.ProductType?.Name ?? "Не указан",
                MinPriceForAgent = p.MinPriceForAgent ?? 0,
                RollWidth = p.RollWidth ?? 0,
                Cost = (p.ProductMaterials != null && p.ProductMaterials.Any())
                       ? p.ProductMaterials.Sum(pm => (decimal)pm.Quantity * pm.Material.Price)
                       : 0,
                OriginalProduct = p
            }).ToList();

            ProductsListBox.ItemsSource = displayItems;
        }

        private void ProductsListBox_SelectionChanged(object? sender, SelectionChangedEventArgs e)
        {
            bool isItemSelected = ProductsListBox.SelectedItem != null;
            EditButton.IsEnabled = isItemSelected;
            DeleteButton.IsEnabled = isItemSelected;
        }

        private async void AddButton_Click(object? sender, RoutedEventArgs e)
        {
            var newProduct = new Product();
            try
            {
                App.DbContext.Products.Add(newProduct);
                await App.DbContext.SaveChangesAsync();
            }
            catch (Exception ex)
            {
                await MessageBox.Show((Window)this.VisualRoot!, $"Не удалось создать пустой продукт: {ex.Message}", "Критическая ошибка");
                return;
            }

            var window = new ProductWindow(newProduct);
            await window.ShowDialog((Window)this.VisualRoot!);
            LoadProductsData();
        }

        private async void EditButton_Click(object? sender, RoutedEventArgs e)
        {
            if (ProductsListBox.SelectedItem is ProductDisplayItem selectedItem)
            {
                var window = new ProductWindow(selectedItem.OriginalProduct);
                await window.ShowDialog((Window)this.VisualRoot!);
                LoadProductsData();
            }
        }

        private async void DeleteButton_Click(object? sender, RoutedEventArgs e)
        {
            if (ProductsListBox.SelectedItem is ProductDisplayItem selectedItem)
            {
                var confirmWindow = new ConfirmDialog($"Вы уверены, что хотите удалить '{selectedItem.Name}'?");
                var result = await confirmWindow.ShowDialog<bool>((Window)this.VisualRoot!);

                if (result)
                {
                    try
                    {
                        App.DbContext.Products.Remove(selectedItem.OriginalProduct);
                        await App.DbContext.SaveChangesAsync();
                        await MessageBox.Show((Window)this.VisualRoot!, "Продукт успешно удален.", "Успех");
                        LoadProductsData();
                    }
                    catch (Exception ex)
                    {
                        await MessageBox.Show((Window)this.VisualRoot!, $"Ошибка при удалении: {ex.Message}", "Ошибка БД");
                    }
                }
            }
        }

        private async void OpenCalculatorButton_Click(object? sender, RoutedEventArgs e)
        {
            var calculatorWindow = new CalculationWindow();
            await calculatorWindow.ShowDialog((Window)this.VisualRoot!);
        }
    }
}