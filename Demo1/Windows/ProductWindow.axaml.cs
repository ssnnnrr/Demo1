using Avalonia.Controls;
using Avalonia.Interactivity;
using Demo1.Data;
using Microsoft.EntityFrameworkCore;
using System;
using System.Linq;
using System.Threading.Tasks;

namespace Demo1.Windows
{
    public partial class ProductWindow : Window
    {
        private readonly Product _product;

        public ProductWindow(Product product)
        {
            InitializeComponent();
            _product = product;
            LoadComboBoxData();
            FillFormFields();
            RefreshMaterialsGrid();
        }

        private void LoadComboBoxData()
        {
            ProductTypeComboBox.ItemsSource = App.DbContext.ProductTypes.ToList();
            NewMaterialComboBox.ItemsSource = App.DbContext.Materials.OrderBy(m => m.Name).ToList();
        }

        private void FillFormFields()
        {
            if (_product.Id != 0)
            {
                Title = "Редактирование продукции";
                ArticleTextBox.Text = _product.ArticleNumber;
                NameTextBox.Text = _product.Name;
                MinPriceTextBox.Text = _product.MinPriceForAgent?.ToString("F2");
                RollWidthTextBox.Text = _product.RollWidth?.ToString("F2");

                ProductTypeComboBox.SelectedItem = App.DbContext.ProductTypes
                    .FirstOrDefault(pt => pt.Id == _product.ProductTypeId);
            }
            else
            {
                Title = "Добавление продукции";
            }
        }

        private void RefreshMaterialsGrid()
        {
            MaterialsDataGrid.ItemsSource = App.DbContext.ProductMaterials
                                               .Include(pm => pm.Material)
                                               .AsNoTracking()
                                               .Where(pm => pm.ProductId == _product.Id)
                                               .ToList();
        }

        private async void AddMaterial_Click(object? sender, RoutedEventArgs e)
        {
            ErrorTextBlock.Text = ""; 

            if (NewMaterialComboBox.SelectedItem is not Material selectedMaterial)
            {
                ErrorTextBlock.Text = "Нужно выбрать материал для добавления."; return;
            }
            if (!double.TryParse(NewMaterialQuantityTextBox.Text, out var quantity) || quantity <= 0)
            {
                ErrorTextBlock.Text = "Количество материала должно быть положительным числом."; return;
            }
            if (App.DbContext.ProductMaterials.Any(pm => pm.ProductId == _product.Id && pm.MaterialId == selectedMaterial.Id))
            {
                ErrorTextBlock.Text = "Этот материал уже есть в составе продукта."; return;
            }

            var newProductMaterial = new ProductMaterial
            {
                ProductId = _product.Id,
                MaterialId = selectedMaterial.Id,
                Quantity = (float)quantity
            };

            try
            {
                App.DbContext.ProductMaterials.Add(newProductMaterial);
                await App.DbContext.SaveChangesAsync();
                NewMaterialQuantityTextBox.Clear();
                RefreshMaterialsGrid();
            }
            catch (Exception ex)
            {
                ErrorTextBlock.Text = $"Ошибка добавления материала: {ex.Message}";
            }
        }

        private async void DeleteMaterial_Click(object? sender, RoutedEventArgs e)
        {
            if ((sender as Button)?.Tag is ProductMaterial selectedMaterial)
            {
                try
                {
                    App.DbContext.ProductMaterials.Remove(selectedMaterial);
                    await App.DbContext.SaveChangesAsync();
                    RefreshMaterialsGrid();
                }
                catch (Exception ex)
                {
                    ErrorTextBlock.Text = $"Ошибка удаления материала: {ex.Message}";
                }
            }
        }

        private async void SaveButton_Click(object? sender, RoutedEventArgs e)
        {
            ErrorTextBlock.Text = "";

            if (string.IsNullOrWhiteSpace(ArticleTextBox.Text) || string.IsNullOrWhiteSpace(NameTextBox.Text))
            {
                ErrorTextBlock.Text = "Артикул и Наименование не могут быть пустыми."; return;
            }
            if (ProductTypeComboBox.SelectedItem is not ProductType selectedType)
            {
                ErrorTextBlock.Text = "Необходимо выбрать тип продукции."; return;
            }
            if (!decimal.TryParse(MinPriceTextBox.Text, out var minPrice) || minPrice < 0)
            {
                ErrorTextBlock.Text = "Стоимость должна быть корректным положительным числом."; return;
            }
            if (!decimal.TryParse(RollWidthTextBox.Text, out var rollWidth) || rollWidth < 0)
            {
                ErrorTextBlock.Text = "Ширина рулона должна быть корректным положительным числом."; return;
            }

            _product.ArticleNumber = ArticleTextBox.Text;
            _product.Name = NameTextBox.Text;
            _product.ProductTypeId = selectedType.Id;
            _product.MinPriceForAgent = minPrice;
            _product.RollWidth = rollWidth;

            try
            {
                App.DbContext.Products.Update(_product);
                await App.DbContext.SaveChangesAsync();
                await MessageBox.Show(this, "Данные о продукте успешно сохранены!", "Успех");
                Close();
            }
            catch (Exception ex)
            {
                await MessageBox.Show(this, $"Ошибка при сохранении данных: {ex.Message}", "Ошибка БД");
            }
        }


        private async void BackButton_Click(object? sender, RoutedEventArgs e)
        {
            
            bool isModified = _product.Name != NameTextBox.Text || _product.ArticleNumber != ArticleTextBox.Text;

            if (!isModified)
            {
                Close();
                return;
            }

            var confirmDialog = new ConfirmDialog("Есть несохраненные изменения. Все равно выйти?");
            var confirmResult = await confirmDialog.ShowDialog<bool>(this);

            if (confirmResult)
            {
                Close();
            }
        }
    }
}