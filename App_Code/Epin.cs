using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Epin
/// </summary>
[Serializable()]
public class Epin
{
    public long epinID { get; set; }
    public string epinNumber { get; set; }
    public string epinCode { get; set; }
    public string gDate { get; set; }
    public long SePinID { get; set; }
    public long RegNo { get; set; }
    public int kid { get; set; }
}
[Serializable()]
public class ListEpin
{

    public string epinNumber { get; set; }
    public string epinCode { get; set; }
    public string gDate { get; set; }
    public string kitCode { get; set; }
    public string kitPrice { get; set; }
    public string kitPrefix { get; set; }
    public string SUserName { get; set; }
    public string SName { get; set; }
    public string SDate { get; set; }
    public string JUserName { get; set; }
    public string JName { get; set; }
    public string JDate { get; set; }
}
[Serializable]
public class ListVoucher
{
    public string epinNumber { get; set; }
    public string epincode { get; set; }
    public string kitType { get; set; }
    public string SoldTo { get; set; }
    public string gDate { get; set; }
    public string SName { get; set; }
    public string SDate { get; set; }
    public string kitCode { get; set; }
    public string activationdate { get; set; }
    public string LinkTo { get; set; }
    public string regdate { get; set; }
    public string epintype { get; set; }
}

[Serializable]
public class transEvoucher
{
    public string Id { get; set; }
    public string Date { get; set; }
    public string Quantity { get; set; }
    public string kittype { get; set; }
    public string kitprice { get; set; }
    public string Amount { get; set; }
    public string loginid { get; set; }
    public string Name { get; set; }
    public string Address { get; set; }
    public string Paymentmode { get; set; }
    public string frommtype { get; set; }
    public string discount { get; set; }

}
[Serializable]
public class RequestedVoucher
{
    public string RequestedCode { get; set; }
    public string Username { get; set; }
    public string Name { get; set; }
    public string Noofevoucher { get; set; }
    public string Kittype { get; set; }
    public string Date { get; set; }
    public string Paymode { get; set; }
    public string RefNo { get; set; }
    public string Bank { get; set; }
    public string RequestedID { get; set; }
    public string status { get; set; }
    public string class_sp { get; set; }
}

[Serializable]
public class Req_MemberDetail
{
    public string username { get; set; }
    public string name { get; set; }
    public string sponsorusername { get; set; }
    public string sponsorname { get; set; }
    public string designation { get; set; }
    public string doj { get; set; }
    public string kit { get; set; }
    public string amount { get; set; }
    public string price { get; set; }
    public string noepin { get; set; }
    public string paymentmode { get; set; }
    public string paydate { get; set; }
    public string reference { get; set; }
    public string bankdetail { get; set; }
    public string address { get; set; }
    public string city { get; set; }
    public string vatrate { get; set; }
    public string vatamt { get; set; }
    public string shipcharge { get; set; }
    public string shipamt { get; set; }
    public string linkto { get; set; }
    public string disc { get; set; }

}

[Serializable]
public class EvoucherStatus
{
    public string EvoucherNo { get; set; }
    public string EvoucherCode { get; set; }
    public string GeneratedDate { get; set; }
    public string Status { get; set; }
    public string Sold_UserID { get; set; }
    public string Sold_Username { get; set; }
    public string Sold_date { get; set; }
    public string Join_UsreID { get; set; }
    public string Join_Username { get; set; }
    public string Join_Date { get; set; }
}

[Serializable]
public class CountEpin
{
    public string TotalGenerated { get; set; }
    public string Free { get; set; }
    public string Sold { get; set; }
    public string linked { get; set; }
    public string directactivated { get; set; }

}
[Serializable]
public class EvoucherBank
{
    public string RequestNo { get; set; }
    public string KitCode { get; set; }
    public string KitType { get; set; }
    public string EpinNumber { get; set; }
    public string EpinCode { get; set; }
    public string Registredby { get; set; }
    public string RegistredDate { get; set; }
    public string InvoiceNo { get; set; }
    public string InvoiceDate { get; set; }
}
[Serializable]
public class kitlist
{
    public string kid { get; set; }
    public string kitcode { get; set; }
    public string kittype { get; set; }
    public string kitdesc { get; set; }
    public string kitpv { get; set; }
    public string kitbv { get; set; }
    public string kitprice { get; set; }
    public string kitDirectIncome { get; set; }
    public string kitInDirectIncome { get; set; }
    public string kitBinaryIncome { get; set; }
    public string kitLeadershipIncome { get; set; }
    public string kitRewardIncome { get; set; }
    public string kitMaxPair { get; set; }
    public string kitPairRate { get; set; }
    public string kitProductMaintenance { get; set; }
    public string kitPairCapping { get; set; }
    public string qty { get; set; }

    public string product { get; set; }

    public string option { get; set; }
}
[Serializable]
public class VoucherSell
{
    public long imid { get; set; }
    public int catalogid { get; set; }
    public int categoryid { get; set; }
    public string companyname { get; set; }
    public string categoryname { get; set; }
    public string dinomination { get; set; }
    public string customersell { get; set; }
    public string Resseler { get; set; }
    public string TotalBal { get; set; }
}
[Serializable]
public class MasterSettings
{
    public int Msid { get; set; }
    public string Caption { get; set; }
    public string clubContd { get; set; }
    public string MinValue { get; set; }
    public string MaxValue { get; set; }
    public string clubDesc { get; set; }
    public decimal Limits { get; set; }
    public int Active { get; set; }
    public int Editable { get; set; }
}


[Serializable]
public class LastPurchasing
{
    public string randomid { get; set; }
    public string gbp { get; set; }
    public string totalbv { get; set; }
    public string lrp { get; set; }
}