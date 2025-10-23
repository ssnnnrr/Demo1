using Avalonia.Controls;
using Avalonia.Interactivity;
using System.Threading.Tasks;

namespace Demo1.Windows
{
    public partial class MessageBox : Window
    {
        public MessageBox()
        {
            InitializeComponent();
        }

        public static async Task Show(Window parent, string message, string title = "Информация")
        {
            var msgbox = new MessageBox
            {
                Title = title,
                MessageText = { Text = message }
            };
            await msgbox.ShowDialog(parent);
        }

        private void OkButton_Click(object? sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}