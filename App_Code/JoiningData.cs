using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for JoiningData
/// </summary>
public class JoiningData
{
	public JoiningData()
	{
		//
		// TODO: Add constructor logic here
		//
	}
}

public class JoinStep1
{
    public string SponsorUsername { get; set; }
    public string Sponsorname { get; set; }
    public int PlacementOn { get; set; }
    public string EpinNo { get; set; }
    public string EpinCode { get; set; }
    public Int64 SopnRegno { get; set; }
    public Int32 brid { get; set; }
    public Int64 parentRegNo { get; set; }
    public int parentSide { get; set; }
    public string parentName { get; set; }
    public string parentLogin { get; set; }
}

public class JoinStep2
{



    /*
   * Personal Details Added
   * Validation
   */
    public string joinas { get; set; }
    public string package { get; set; }
    public int packageid { get; set; }
    public string tilte { get; set; }
    public string First_name { get; set; }
    public string Middle_name { get; set; }
    public string last_name { get; set; }
    public int gender { get; set; }
    public string fatherHusband { get; set; }
    public DateTime dateofbirth { get; set; }
    public string country_Code_mobile { get; set; }
    public string mobile_no { get; set; }
    public string email_id { get; set; }
    public string Panno { get; set; }


        /*
       * Address Details Added
       * Validation
       */



    public int countryid { get; set; }
    public int stateid { get; set; }
    public int districtid { get; set; }
    public int cityid { get; set; }
    public string countryname { get; set; }
    public string statename { get; set; }
    public string districtname { get; set; }
    public string cityname { get; set; }
    public string address { get; set; }
    public string landmark { get; set; }
    public string pincode { get; set; }
    public string NomnieeName { get; set; }
    public string NomnieeRelations { get; set; }


    /*
    * Login Details Added
    * Validation
    */

    public string username { get; set; }
    public string password { get; set; }
    public string transactioncode { get; set; }
    public int Question { get; set; }
    public string QuestionName { get; set; }
    public string Answer { get; set; }


        /*
        * Bank Details Added
        * Validation
        */



    public string Bankname { get; set; }
    public string Branchcode { get; set; }
    public string ifsccode { get; set; }
    public string accountnumber { get; set; }
    public string bankaddress { get; set; }
    public string cardno { get; set; }
    public string cardname { get; set; }
    public string CardValidTo { get; set; }
    public string cvvno { get; set; }
    public string NameonAccount { get; set; }


}