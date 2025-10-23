using Demo1.Data;
using System;
using System.Linq;

namespace Demo1.Services
{
    public static class CalculationService
    {
        public static int CalculateRequiredMaterialAmount(
            int productTypeId,
            int materialTypeId,
            int productQuantity,
            double param1,
            double param2,
            double stockQuantity)
        {
            try
            {
                if (productQuantity <= 0 || param1 <= 0 || param2 <= 0 || stockQuantity < 0)
                {
                    return -1; 
                }

                var productType = App.DbContext.ProductTypes.FirstOrDefault(pt => pt.Id == productTypeId);
                var materialType = App.DbContext.MaterialTypes.FirstOrDefault(mt => mt.Id == materialTypeId);

                if (productType == null || materialType == null)
                {
                    return -1;
                }

                double materialPerUnit = param1 * param2 * (double)productType.Coefficient;
                double totalMaterialNeeded = materialPerUnit * productQuantity;
                double totalWithWaste = totalMaterialNeeded * (1 + materialType.LossPercentage);
                double amountToPurchase = totalWithWaste - stockQuantity;

                if (amountToPurchase <= 0)
                {
                    return 0;
                }
                return (int)Math.Ceiling(amountToPurchase);
            }
            catch (Exception)
            {
                return -1;
            }
        }
    }
}