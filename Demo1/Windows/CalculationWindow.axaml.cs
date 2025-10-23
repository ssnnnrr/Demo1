using Avalonia.Controls;
using Avalonia.Interactivity;
using Demo1.Data;
using Demo1.Services; 
using System;
using System.Linq;

namespace Demo1.Windows
{
    public partial class CalculationWindow : Window
    {
        public CalculationWindow()
        {
            InitializeComponent();
            LoadComboBoxes();
        }

        private void LoadComboBoxes()
        {
            ProductTypeComboBox.ItemsSource = App.DbContext.ProductTypes.ToList();
            MaterialTypeComboBox.ItemsSource = App.DbContext.MaterialTypes.ToList();
        }

        private async void CalculateButton_Click(object? sender, RoutedEventArgs e)
        {
            ErrorTextBlock.Text = "";
            ResultBorder.IsVisible = false;

            if (ProductTypeComboBox.SelectedItem is not ProductType selectedProductType)
            {
                ErrorTextBlock.Text = "Ошибка: тип продукции не выбран."; return;
            }
            if (MaterialTypeComboBox.SelectedItem is not MaterialType selectedMaterialType)
            {
                ErrorTextBlock.Text = "Ошибка: тип материала не выбран."; return;
            }
            if (!int.TryParse(ProductQuantityTextBox.Text, out var productQuantity))
            {
                ErrorTextBlock.Text = "Ошибка: количество продукции должно быть целым числом."; return;
            }
            if (!double.TryParse(Param1TextBox.Text, out var param1))
            {
                ErrorTextBlock.Text = "Ошибка: параметр 1 должен быть числом."; return;
            }
            if (!double.TryParse(Param2TextBox.Text, out var param2))
            {
                ErrorTextBlock.Text = "Ошибка: параметр 2 должен быть числом."; return;
            }
            if (!double.TryParse(StockQuantityTextBox.Text, out var stockQuantity))
            {
                ErrorTextBlock.Text = "Ошибка: наличие на складе должно быть числом."; return;
            }

            int result = CalculationService.CalculateRequiredMaterialAmount(
                selectedProductType.Id,
                selectedMaterialType.Id,
                productQuantity,
                param1,
                param2,
                stockQuantity
            );

        
            if (result == -1)
            {
                await MessageBox.Show(this, "Не удалось выполнить расчет. Проверьте корректность введенных данных (все числовые параметры должны быть положительными) или убедитесь, что выбранные типы существуют в базе данных.", "Ошибка расчета");
            }
            else
            {
                ResultTextBlock.Text = $"Нужно закупить: {result} ед. материала";
                ResultBorder.IsVisible = true;
            }
        }

        private void BackButton_Click(object? sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}