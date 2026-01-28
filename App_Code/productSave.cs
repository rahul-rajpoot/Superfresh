using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Xml;

/// <summary>
/// Summary description for productSave
/// </summary>
namespace Shopping
{
    public class productSave
    {
        public productSave()
        {
            //
            // TODO: Add constructor logic here
            //
        }
        public int SaveProductInformation(List<Product> ListProduct, Int64 mRegNo, Decimal totalAmount, Decimal totalDP, string payMode, string refNo, string bankName, int orderStatus, int paymentStatus, string IPAddress, decimal totalbv, int totalquantity1, Decimal shipAmount, int brid, string ostate, string ocity, string address, string phone, string BranchName, string BranchCode, string AccountNo, string IFSCCode, string BankAddress, string cardType, string cardNo, string NameonCard, string ValidTo, string cvvNo, string receiveIP, int Comboid, string districtname, string Spincode, string Semail, DateTime paydate,decimal cashback,decimal lrp,decimal vatrate,decimal vatamt,int slid)
        {
            int returnValue = 0;
            try
            {
                productManagement objProductSave = new productManagement();
                returnValue = objProductSave.SaveProductInformation(BuildRightXml(ListProduct), mRegNo, totalAmount, totalDP, payMode, refNo, bankName, orderStatus, paymentStatus, IPAddress, totalbv, totalquantity1, shipAmount, brid, ostate, ocity, address, phone, BranchName, BranchCode, AccountNo, IFSCCode, BankAddress, cardType, cardNo, NameonCard, ValidTo, cvvNo, receiveIP, Comboid, districtname, Spincode, Semail, paydate, cashback, lrp,vatrate,vatamt,slid);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return returnValue;
        }

        public int SaveProductInformation_Branch(List<Product> ListProduct, Int64 mRegNo, Decimal totalAmount, Decimal totalDP, string payMode, string refNo, string bankName, int orderStatus, int paymentStatus, string IPAddress, decimal totalbv, int totalquantity1, Decimal shipAmount, int brid, string ostate, string ocity, string address, string phone, string BranchName, string BranchCode, string AccountNo, string IFSCCode, string BankAddress, string cardType, string cardNo, string NameonCard, string ValidTo, string cvvNo, string receiveIP, int Comboid, string districtname, string Spincode, string Semail, DateTime paydate, decimal cashback, decimal lrp, decimal vatrate, decimal vatamt, int slid, Int64 mpoid, string gstNo)
        {
            int returnValue = 0;
            //try
            //{
                productManagement objProductSave = new productManagement();
                returnValue = objProductSave.SaveProductInformation_Branch(BuildRightXml(ListProduct), mRegNo, totalAmount, totalDP, payMode, refNo, bankName, orderStatus, paymentStatus, IPAddress, totalbv, totalquantity1, shipAmount, brid, ostate, ocity, address, phone, BranchName, BranchCode, AccountNo, IFSCCode, BankAddress, cardType, cardNo, NameonCard, ValidTo, cvvNo, receiveIP, Comboid, districtname, Spincode, Semail, paydate, cashback, lrp, vatrate, vatamt, slid, mpoid, gstNo);
            //}
            //catch (Exception ex)
            //{
            //    throw ex;
            //}

            return returnValue;
        }
       
        private string BuildRightXml(List<Product> ProductList)
        {
            if (ProductList == null)
                return "";
            XmlDocument objectXmlDocument = new XmlDocument();
            XmlElement ProductElement = objectXmlDocument.CreateElement("Product");
            for (int i = 0; i < ProductList.Count; i++)
            {
                try
                {
                    ProductElement.AppendChild(BuildRightHeadXml((Product)ProductList[i], objectXmlDocument));
                }
                catch (Exception objectException)
                {
                    throw objectException;
                }
            }
            objectXmlDocument.AppendChild(ProductElement);
            return objectXmlDocument.OuterXml;
        }

        private static XmlElement BuildRightHeadXml(Product objProduct, XmlDocument objectXmlDocument)
        {
            XmlElement ProductElement = objectXmlDocument.CreateElement("Product");
            ProductElement.SetAttribute("Categoryid", Convert.ToString(objProduct.categoryid));
            ProductElement.SetAttribute("productid", Convert.ToString(objProduct.productid));
            ProductElement.SetAttribute("Quantity", Convert.ToString(objProduct.Quantity));
            ProductElement.SetAttribute("MRP", Convert.ToString(objProduct.MRP));
            ProductElement.SetAttribute("DP", Convert.ToString(objProduct.DP));
            ProductElement.SetAttribute("Amount", Convert.ToString(objProduct.Amount));
            ProductElement.SetAttribute("BV", Convert.ToString(objProduct.BV));
            ProductElement.SetAttribute("sc", Convert.ToString(objProduct.sc));
            return ProductElement;
        }
 
    }
}