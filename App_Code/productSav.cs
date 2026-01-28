using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Xml;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

/// <summary>
/// Summary description for productSave
/// </summary>
namespace ShoppingCart
{
    public class productSav
    {
        DataUtility objDUT = new DataUtility();
        public productSav()
        {
            //
            // TODO: Add constructor logic here
            //
        }
        public int SaveProductInformation(List<Productdata> ListProduct, Int64 mRegNo, Decimal totalAmount, Decimal totalDP, Decimal shipAmount, decimal companydiscount, decimal discount, string payMode, string refNo, string bankName, int orderStatus, int paymentStatus, string IPAddress, decimal totalbv, int totalquantity1, int brid, int ssid, int sctid, int sdistid, int bsid, int bctid, int bdistid, string saddress, string baddress, string spincode, string bpincode, string bphone, string sphone, string InvoType, string EpinNo, int kid, int MType, Int64 slid, Int64 custid, string sEmail, string bemailid, string sName, string bName, string currency, Decimal totalme, Decimal discountRate, int associatedSUBID)
        {
            int returnValue = 0;
            try
            {
                productManagemen objProductSave = new productManagemen();
                returnValue = objProductSave.SaveProductInformation(BuildRightXml(ListProduct), mRegNo, totalAmount, totalDP, shipAmount, companydiscount, discount, payMode, refNo, bankName, orderStatus, paymentStatus, IPAddress, totalbv, totalquantity1, brid, ssid, sctid, sdistid, bsid, bctid, bdistid, saddress, baddress, spincode, bpincode, sphone, bphone, InvoType, EpinNo, kid, MType, slid, custid, sEmail, bemailid, sName, bName, currency, totalme, discountRate);

            }

            catch (Exception ex)
            {
                throw ex;
            }

            return returnValue;
        }


        private string BuildRightXml(List<Productdata> ProductList)
        {
            if (ProductList == null)
                return "";
            XmlDocument objectXmlDocument = new XmlDocument();
            XmlElement ProductElement = objectXmlDocument.CreateElement("Product");
            for (int i = 0; i < ProductList.Count; i++)
            {
                try
                {
                    ProductElement.AppendChild(BuildRightHeadXml(ProductList[i], objectXmlDocument));
                }
                catch (Exception objectException)
                {
                    throw objectException;
                }
            }
            objectXmlDocument.AppendChild(ProductElement);
            return objectXmlDocument.OuterXml;
        }

        private static XmlElement BuildRightHeadXml(Productdata objProduct, XmlDocument objectXmlDocument)
        {
            XmlElement ProductElement = objectXmlDocument.CreateElement("Product");
            ProductElement.SetAttribute("productid", Convert.ToString(objProduct.ProductID));
            ProductElement.SetAttribute("Quantity", Convert.ToString(objProduct.Quantity));
            ProductElement.SetAttribute("slid", Convert.ToString(objProduct.slid));
            ProductElement.SetAttribute("Discount", Convert.ToString(0.00));
            ProductElement.SetAttribute("taxamount", Convert.ToString(0));
            ProductElement.SetAttribute("Size", Convert.ToString(objProduct.Size));
            ProductElement.SetAttribute("taxrate", Convert.ToString(0));
            ProductElement.SetAttribute("MRP", Convert.ToString(objProduct.MRP));
            ProductElement.SetAttribute("DP", Convert.ToString(objProduct.DP));
            ProductElement.SetAttribute("Amount", Convert.ToString(objProduct.Amount));
            ProductElement.SetAttribute("BV", Convert.ToString(objProduct.BV));
            ProductElement.SetAttribute("sc", Convert.ToString(objProduct.sc));
            ProductElement.SetAttribute("Categoryid", Convert.ToString(objProduct.categoryid));

            //XmlElement ProductElement = objectXmlDocument.CreateElement("Product");
            //ProductElement.SetAttribute("Categoryid", Convert.ToString(objProduct.categoryid));
            //ProductElement.SetAttribute("productid", Convert.ToString(objProduct.productid));
            //ProductElement.SetAttribute("Quantity", Convert.ToString(objProduct.Quantity));
            //ProductElement.SetAttribute("MRP", Convert.ToString(objProduct.MRP));
            //ProductElement.SetAttribute("DP", Convert.ToString(objProduct.DP));
            //ProductElement.SetAttribute("Amount", Convert.ToString(objProduct.Amount));
            //ProductElement.SetAttribute("BV", Convert.ToString(objProduct.BV));
            //ProductElement.SetAttribute("sc", Convert.ToString(objProduct.sc));
            //return ProductElement;
            //ProductElement.SetAttribute("Color", Convert.ToString(objProduct.Color));
            //ProductElement.SetAttribute("Kid", Convert.ToString(objProduct.Kid));
            return ProductElement;
        }




    }
}