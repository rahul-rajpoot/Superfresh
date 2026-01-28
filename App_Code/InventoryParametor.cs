using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for InventoryParametor
/// </summary>
public class InventoryParametor
{
	public InventoryParametor()
	{
		//
		// TODO: Add constructor logic here
		//
	}
    public string Pname { get; set; }
    public string SKUNO { get; set; }
    public string StoreName { get; set; }
    public string FromDate { get; set; }
    public string FromTO { get; set; }
    public int pid { get; set; }
    public int OpenQTY { get; set; }
    public int InQTY { get; set; }
    public int OUTQTY { get; set; }
    public int OnOrder { get; set; }
    public int StockQTY { get; set; }

    public int ParentID { get; set; }

    /// <summary>
    /// ---Used for branch create
    /// </summary>
    public int bractive { get; set; }
    public string Name { get; set; }
    public string storepointcode { get; set; }
    public string mobile { get; set; }
    public string ophone { get; set; }
    public string emailid { get; set; }
    public string Querytype { get; set; }
    public string faxno { get; set; }
    public int storeid { get; set; }
    public string pincode { get; set; }
    public int CID { get; set; }
    public int SID { get; set; }
    public int DISTID { get; set; }
    public int CTID { get; set; }
    public string oaddress { get; set; }
    public string ConctactP { get; set; }
    public string Cmobile { get; set; }
    public string Cphone { get; set; }
    public int intResult { get; set; }
    public string CAddress { get; set; }
    public string Cpincode { get; set; }
    public int CCID { get; set; }
    public int CSID { get; set; }
    public int CCTID { get; set; }
    public int Active { get; set; }
    public int franchiseetype { get; set; }
    public string franchiseetypee { get; set; }
    public string Password { get; set; }


    public string categoryname { get; set; }
    public string scatname { get; set; }
    public string distname { get; set; }
    public int catid { get; set; }
    public int scatid { get; set; }
    public string pname { get; set; }
    
    public string vendorcost { get; set; }
    public string commission { get; set; }
    public string handlingcharge { get; set; }
    public string remark { get; set; }
    public string unitname { get; set; }
    public string U_Code { get; set; }
    public int uid { get; set; }

    public string TIN { get; set; }
    public double Credential { get; set; }
    public double BillingValues { get; set; }
  
}



#region Tax Manage
public class Manage_commoditylist
{
    public string comid { get; set; }
    public string comname { get; set; }
    public string comdesc { get; set; }
    public string comactive { get; set; }

    public string Activeclass { get; set; }
    public string statusIcon { get; set; }
    public string statusText { get; set; }


    public string slabrate { get; set; }

    public string CGST { get; set; }

    public string SGST { get; set; }

    public string description { get; set; }
}

public class texforbill
{
    public string sid { get; set; }
    public string comid { get; set; }
    public string ptcid { get; set; }
    public string trid { get; set; }
    public string taxname { get; set; }
    public string taxtype { get; set; }
    public string texdesc { get; set; }
    public string comactive { get; set; }
    public string rate { get; set; }
   

    public string Activeclass { get; set; }
    public string statusIcon { get; set; }
    public string statusText { get; set; }

}


public class taxforbill_Param
{
    private string _rate = string.Empty;
    public string rate
    {
        get
        {
            return _rate;
        }
        set
        {
            _rate = value;
        }
    }
    private string _stateid = string.Empty;
    public string stateid
    {
        get
        {
            return _stateid;
        }
        set
        {
            _stateid = value;
        }
    }
    private string _comid = string.Empty;
    public string comid
    {
        get
        {
            return _comid;
        }
        set
        {
            _comid = value;
        }
    }

    private string _trid = string.Empty;
    public string trid
    {
        get
        {
            return _trid;
        }
        set
        {
            _trid = value;
        }
    }
    private string _ptcid = string.Empty;
    public string ptcid
    {
        get
        {
            return _ptcid;
        }
        set
        {
            _ptcid = value;
        }
    }
    private string _taxname = string.Empty;
    public string taxname
    {
        get
        {
            return _taxname;
        }
        set
        {
            _taxname = value;
        }
    }
    private string _taxtype = string.Empty;
    public string taxtype
    {
        get
        {
            return _taxtype;
        }
        set
        {
            _taxtype = value;
        }
    }
    private string _taxdesc = string.Empty;
    public string taxdesc
    {
        get
        {
            return _taxdesc;
        }
        set
        {
            _taxdesc = value;
        }
    }
    private string _Active = string.Empty;
    public string Active
    {
        get
        {
            return _Active;
        }
        set
        {
            _Active = value;
        }
    }

    private string _Querytype = string.Empty;
    public string Querytype
    {
        get
        {
            return _Querytype;
        }
        set
        {
            _Querytype = value;
        }
    }

    private string _intResult = string.Empty;
    public string intResult
    {
        get
        {
            return _intResult;
        }
        set
        {
            _intResult = value;
        }
    }



}

public class tax_rate_param
{
    public int taxid { get; set; }
    public string taxrate { get; set; }
    public string taxname { get; set; }
}

public class Denomination
{
    public int kID { get; set; }
    public int kitType { get; set; }
    public string kitCode { get; set; }
    public string kitDesc { get; set; }
    public decimal kitPrice { get; set; }
    public decimal kitPV { get; set; }
    public decimal boardBV { get; set; }
    public decimal Denomamount { get; set; }
    public decimal DenomDescount { get; set; }
}

#endregion

#region
public class commodity_Param
{
    private string _comid = string.Empty;
    public string comid
    {
        get
        {
            return _comid;
        }
        set
        {
            _comid = value;
        }
    }
    private string _comname = string.Empty;
    public string comname
    {
        get
        {
            return _comname;
        }
        set
        {
            _comname = value;
        }
    }
    private string _comdesc = string.Empty;
    public string comdesc
    {
        get
        {
            return _comdesc;
        }
        set
        {
            _comdesc = value;
        }
    }
    private string _Active = string.Empty;
    public string Active
    {
        get
        {
            return _Active;
        }
        set
        {
            _Active = value;
        }
    }

    private string _Querytype = string.Empty;
    public string Querytype
    {
        get
        {
            return _Querytype;
        }
        set
        {
            _Querytype = value;
        }
    }

    private string _intResult = string.Empty;
    public string intResult
    {
        get
        {
            return _intResult;
        }
        set
        {
            _intResult = value;
        }
    }



}
#endregion
