using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for OrderDetail
/// </summary>
[Serializable]
public class OrderDetail
{
    public string OrderNo { get; set; }
    public string OrderDate { get; set; }
    
    public string scustname { get; set; }
    public string sname { get; set; }
    public string saddress { get; set; }
    public string scity { get; set; }
    public string sState { get; set; }
    public string spincode { get; set; }
    public string sMobile { get; set; }
    public string sEmail { get; set; }

    public string bcustname { get; set; }
    public string bname { get; set; }
    public string baddress { get; set; }
    public string bcity { get; set; }
    public string bState { get; set; }
    public string bpincode { get; set; }
    public string bMobile { get; set; }
    public string bEmail { get; set; }

    public string TotalAmount { get; set; }
    public string Shipping { get; set; }
    public string CoupanDiscount { get; set; }
    public string GTotal { get; set; }

    public string ModeOfPayment { get; set; }
    public string Refrence { get; set; }
    public string BankName { get; set; }
    public string PaymentDate { get; set; }
    public string PaymentStatus { get; set; }
    public string OrderStatus { get; set; }
    public string OStatus { get; set; }
    public string PaymentStatusClass { get; set; }
    public string OrderStatusClass { get; set; }


    //-----------GetAmountForTable
    public string pname { get; set; }
    public string mrp { get; set; }
    public string DP { get; set; }
    public string Quantity { get; set; }
    public string TotalRepamount { get; set; }
    public string size { get; set; }
  
}

[Serializable]
public class AddressDetail
{
   
}