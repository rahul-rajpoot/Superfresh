using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Member
/// </summary>
public class Member
{
    public long regNo { get;set;}
    public string memCode { get; set; }
    public string randomID { get; set; }
    public string Loginid { get; set; }
    public string fullName{ get;set;}
    public string regDate { get; set; }
    public string address { get; set; }
    public string oCountry { get; set; }
    public string oState { get; set; }
    public string oCity { get; set; }
    public string pinCode { get; set; }
    public string mobileNo { get; set; }
    public string emailID { get; set; }   
    public string password { get; set; }
    public string transPass { get; set; }
    public string confpayno { get; set; }
    public bool active { get; set; }
    public int ugid { get; set; }
    public string userGroup { get; set; }  
     
}
public class Get_Customer_list
{
    public string CustregNo { get; set; }
    public string CustcardNo { get; set; }
    public string CustName { get; set; }
    public string CustDOJ { get; set; }
    public string CustDOA { get; set; }
    public string SponsorID { get; set; }
    public string NoOfCust { get; set; }
    public string TBusines { get; set; }
    public string MBusines { get; set; }
}
public class SponsorList
{
    public string regNo { get; set; }
    public string Loginid { get; set; }
    public string fullName { get; set; }
    public string regDate { get; set; }
    public string mobileNo { get; set; }
    public string kitcode { get; set; }
    public string emailid { get; set; }
    public string PV { get; set; }
    public string Mobile { get; set; }
    public string BoardName { get; set; }
    public string SponsorCount { get; set; }
    public string kitpv { get; set; }
    public string statusconf { get; set; }
    public string colorclass { get; set; }
} 
public class Search_mem
{
    public string loginid { get; set; }
    public string randomid { get; set; }
    public string name { get; set; }
    public string regdate { get; set; }
    public string mobile { get; set; }
    public string package { get; set; }
    public string address { get; set; }
    public string directMember { get; set; }
    public string kid { get; set; }
    public string sloginid { get; set; }
    public string sname { get; set; }
    public string regno { get; set; }
    public string emailid { get; set; }
    public string corebank { get; set; }
    public string mempan { get; set; }
    public string accountno { get; set; }
    public string ifsccode { get; set; }
    public string Password { get; set; }
    public string trPassword { get; set; }
    public string confdate { get; set; }
	public string PS { get; set; }
    public string TGS { get; set; }
    public string PGS { get; set; }
    public string CGS { get; set; }
	public string country { get; set; }
    public string state { get; set; }
    public string city { get; set; }
    public string district { get; set; }
    public string pincode { get; set; }
    public string Status { get; set; }
    public string statusClass { get; set; }
    public string wallet1 { get; set; }
    public string wallet2 { get; set; }
    public string wallet3 { get; set; }
    public string wallet4 { get; set; }
    public string wallet5 { get; set; }

    public string totalAmount { get; set; }
    public string fromWallet { get; set; }

    public string NoOfAccount { get; set; }


}

public class AchieverList
{
    public string regNo { get; set; }
    public string Loginid { get; set; }
    public string fullName { get; set; }
    public string BoardName { get; set; }
    public string MatureDate { get; set; }
    public string BoardIncome { get; set; }
}

public class Board
{
    public string regNo { get; set; }
    public string userid { get; set; }
    public string username { get; set; }
    public string BoardNo { get; set; }
    public string Boardtype { get; set; }
    public string PostionInBoard { get; set; }
    public string firstPoint { get; set; }
    public string Secpoint { get; set; }
}