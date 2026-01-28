using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Invoice
/// </summary>
public class Invoice
{
	public Invoice()
	{
		//
		// TODO: Add constructor logic here
		//
	}

}
public class EpinTransaction_Invoice
{
    public string S_Name { get; set; }
    public string S_Address { get; set; }
    public string S_City { get; set; }
    public string S_State { get; set; }
    public string S_Mobile { get; set; }
    public string P_Name { get; set; }
    public string P_Address { get; set; }
    public string P_Landmark { get; set; }
    public string P_State { get; set; }
    public string P_City { get; set; }
    public string P_District { get; set; }
    public string P_Pincode { get; set; }
    public string P_Mobile { get; set; }
    public string InvoiceNo { get; set; }
    public string Date { get; set; }
    public string DuaDate { get; set; }
    public string TotalAmount { get; set; }
    public string kitcode { get; set; }
    public string epinnumber { get; set; }
    public string epincode { get; set; }
    public string kitprice { get; set; }
    public string Qty { get; set; }
    
}

