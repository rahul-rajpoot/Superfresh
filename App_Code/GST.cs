using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for GST
/// </summary>
public class GST
{
    public string mpoid { get; set; }
    public string Inv_Date { get; set; }
    public string Inv_No { get; set; }
    public string LoginID { get; set; }
    public string Name { get; set; }

    public string CustID { get; set; }
    public string CustName { get; set; }
    public string spID { get; set; }
    public string spName { get; set; }
    public string Branch { get; set; }
    public string SaleType { get; set; }
    public string OrderNo { get; set; }
    public string OrderDate { get; set; }
    public string GrossTotal { get; set; }
    public string Discount { get; set; }
    public string TaxableAmt { get; set; }
    public string SalesGST12 { get; set; }
    public string CGST12 { get; set; }
    public string SGST12 { get; set; }
    public string IGST12 { get; set; }
    public string setDiscount12 { get; set; }
    public string SalesGST18 { get; set; }
    public string CGST18 { get; set; }
    public string SGST18 { get; set; }
    public string IGST18 { get; set; }
    public string setDiscount18 { get; set; }
    public string SalesIGST12 { get; set; }
    public string SalesIGST18 { get; set; }
    public string RoundOff { get; set; }
    public string totalValue { get; set; }
    public string CustGSTNo { get; set; }

}