using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Class1
/// </summary>

[Serializable]
public class Member_Details
{
	public Member_Details()
	{
		//
		// TODO: Add constructor logic here
		//
	}
        public string Username { get; set; }
        public string Name { get; set; }
        public string Designation { get; set; }
        public string Doj { get; set; }
        public string Spousername { get; set; }
        public string Sponame { get; set; }
        public string package { get; set; }
        public string CurrentBalance { get; set; }
        public string regno { get; set; }
        public string active { get; set; }
}


[Serializable]
public class View_MemberProfile
{
    public string nomneename { get; set; }
    public string nomneerelation { get; set; }
    public string confpayno { get; set; }
    public string loginid { get; set; }
    public string title { get; set; }
    public string fname { get; set; }
    public string lname { get; set; }
    public string dob { get; set; }
    public string Gender { get; set; }
    public string mobile { get; set; }
    public string emailID { get; set; }
    public string sid { get; set; }
    public string oState { get; set; }
    public string Ctid { get; set; }
    public string oCity { get; set; }
    public string pincode { get; set; }
    public string address { get; set; }
    public string LandMark { get; set; }
    public string firstS_Qid { get; set; }
    public string firstS_ANS { get; set; }
    public string coreBank { get; set; }
    public string branchCode { get; set; }
    public string IFSCCode { get; set; }
    public string accountNo { get; set; }
    public string ResultStatus { get; set; }
	 public string DOC { get; set; }
    public string cid { get; set; }
    public string countryname { get; set; }
    public string fat_husName { get; set; }
    public string pancard { get; set; }
    public string pancheck { get; set; }
    public string bankcheck { get; set; }
    public string paymentrelease { get; set; }
    public string regno { get; set; }

    public string TIN { get; set; }
    public string SSS { get; set; }
    public string mName { get; set; }
    public string PlaceOfBirth { get; set; }
    public string motherName { get; set; }
    public string Nationality { get; set; }
}



[Serializable]
public class BankDetails
{

    public string Bankname { get; set; }
    public string Branchcode { get; set; }
    public string Branchname { get; set; }
    public string ifsccode { get; set; }
    public string accountno { get; set; }
    public string accountholdername { get; set; }
    public string accountType { get; set; }
    public string BankAddress { get; set; }
    public string Regno { get; set; }

}

