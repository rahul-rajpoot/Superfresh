using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for StoreAccess
/// </summary>
public class StoreAccess
{
	public StoreAccess()
	{
		//
		// TODO: Add constructor logic here
		//
	}
}

public class Storepoint
{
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
    public string countryname { get; set; }
    public string statename { get; set; }
    public string distname { get; set; }
    public string cityname { get; set; }
    public string status { get; set; }
    public int franchiseetype { get; set; }
    public string franchiseetypee { get; set; }
    public string Password { get; set; }
    public int ParentID { get; set; }
    public int SecondParentID { get; set; }

    public string categoryname { get; set; }
    public string scatname { get; set; }
    public int catid { get; set; }
    public int scatid { get; set; }
    public string pname { get; set; }
    public int pid { get; set; }
    public string vendorcost { get; set; }
    public string commission { get; set; }
    public string handlingcharge { get; set; }
    public string remark { get; set; }
    public string unitname { get; set; }
    public string U_Code { get; set; }
    public int uid { get; set; }

    public string TIN { get; set; }
    public double Credential { get; set; }

}

public abstract class ProductDetails 
{    public int pActive { get; set; }
    public string pName { get; set; }
    public string Pdesc { get; set; }
    public string Pcode { get; set; }
    public string pBarcode { get; set; }
    public double MRP { get; set; }
    public double DP { get; set; }
    public double SP { get; set; }
    public double ME { get; set; }
    public double BV { get; set; }
    public double TotalMRP { get; set; }
    public double TotalDP { get; set; }
    public double TotalSP { get; set; }
    public double TotalME { get; set; }
    public double TotalBV { get; set; }
    public double CompanyDiscount { get; set; }
    public double DirectDiscount { get; set; }
    public int PTCID { get; set; }
    public string TaxHead { get; set; }
    public double TaxRate { get; set; }
    public double TaxRateAmount { get; set; }
    public int COMODITY { get; set; }
    public string CommodityName { get; set; }
    public int Unit { get; set; }
    public int QTY { get; set; }
    public string UnitName { get; set; }
    public Int64 PID { get; set; }
    public double Dmargin { get; set; }
    public double HandlingCost { get; set; }
    public double DCommission { get; set; }
    public double TotalDmargin { get; set; }
    public double TotalHandlingCost { get; set; }
    public double TotalDCommission { get; set; }
    public int CatID { get; set; }
    public string CategoryName { get; set; }
    
    public double VendorPrice { get; set; }
    public double TotalVendorPrice { get; set; }

}

public class POTOOrderDetails : ProductDetails
{
    public Int64 POID { get; set; }
    public int REDEID { get; set; }
    public string POTOorderNo { get; set; }
    public string POTOReceiveNO { get; set; }
    public string POTONoteNo { get; set; }
    public DateTime Orderdate { get; set; }
    public DateTime RequireDate { get; set; }
    public string FromName { get; set; }
    public int FromID { get; set; }
    public int FromSID { get; set;}
    public string TOName { get; set; }
    public int ToID { get; set; }
    public int ToSID { get; set; }
    public string OrderStatusName { get; set; }
    public int OstatusID { get; set; }
    public int cForm { get; set; }
    public string Remark { get; set; }
    public string Terms { get; set; }   
    public string VendorIVN { get; set; }
    public DateTime VendorIVNDate { get; set; }

}

#region //*storepaoint_param *//
public class Storepoint_param
{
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



    public string categoryname { get; set; }
    public string scatname { get; set; }
    public string distname { get; set; }
    public int catid { get; set; }
    public int scatid { get; set; }
    public string pname { get; set; }
    public int pid { get; set; }
    public string vendorcost { get; set; }
    public string commission { get; set; }
    public string handlingcharge { get; set; }
    public string remark { get; set; }
    public string unitname { get; set; }
    public string U_Code { get; set; }
    public int uid { get; set; }
}
#endregion

#region currency
public class ManageCurrency
{

    private string _cmid;
    public string cmid
    {
        get
        ;
        set
        ;
    }
    private string _flag;
    public string flag
    {
        get
        ;
        set
       ;
    }
    private string _CountryName;
    public string CountryName
    {
        get
        ;
        set
        ;
    }
    private string _cCode;
    public string cCode
    {
        get
        ;
        set
        ;
    }
    private string _CID;
    public string CID
    {
        get
        ;
        set
        ;
    }
    private string _currency;
    public string currency
    {
        get
        ;
        set
        ;
    }
    private string _currencyAlphaCode;
    public string currencyAlphaCode
    {
        get
        ;
        set
        ;
    }
    private string _currencyRate;
    public string currencyRate
    {
        get
        ;
        set
        ;
    }

    private string _defaultcurrency;
    public string defaultcurrency
    {
        get
        ;
        set
        ;
    }



}
#endregion

#region currency
public class currency_manager
{
    private string _Querytype;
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
    private string _cmid;
    public string cmid
    {
        get
        {
            return _cmid;
        }
        set
        {
            _cmid = value;
        }
    }
    private string _CountryName;
    public string CountryName
    {
        get
        {
            return _CountryName;
        }
        set
        {
            _CountryName = value;
        }
    }

    private string _flag;
    public string flag
    {
        get
        {
            return _flag;
        }
        set
        {
            _flag = value;
        }
    }
    private string _cCode;
    public string cCode
    {
        get
        {
            return _cCode;
        }
        set
        {
            _cCode = value;
        }
    }
    private string _CID;
    public string CID
    {
        get
        {
            return _CID;
        }
        set
        {
            _CID = value;
        }
    }

    private string _currency;
    public string currency
    {

        get
        {
            return _currency;
        }
        set
        {
            _currency = value;
        }
    }
    private string _currencyAlphaCode;
    public string currencyAlphaCode
    {
        get
        {
            return _currencyAlphaCode;
        }
        set
        {
            _currencyAlphaCode = value;
        }
    }

    private string _currencyRate;
    public string currencyRate
    {
        get
        {
            return _currencyRate;
        }
        set
        {
            _currencyRate = value;
        }
    }
    private string _defaultcurrency;
    public string defaultcurrency
    {
        get
        {
            return _defaultcurrency;
        }
        set
        {
            _defaultcurrency = value;
        }
    }


}
#endregion


#region country
public class country
{
    private int _countryid;
    public int countryid
    {
        get
        {
            return _countryid;
        }
        set
        {
            _countryid = value;
        }
    }
    private string __countryname;
    public string countryname
    {
        get
        {
            return __countryname;
        }
        set
        {
            __countryname = value;
        }
    }
}
#endregion

#region State
public class state
{
    private int _stateid;
    public int stateid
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
    private string _statename;
    public string statename
    {
        get
        {
            return _statename;
        }
        set
        {
            _statename = value;
        }
    }

}
#endregion

#region district
public class district
{
    private int _districtid;
    public int districtid
    {
        get
        {
            return _districtid;
        }
        set
        {
            _districtid = value;
        }
    }
    private string _distname;
    public string distname
    {
        get
        {
            return _distname;
        }
        set
        {
            _distname = value;
        }
    }
    private int _stateid;
    public int stateid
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
}
#endregion

#region city
public class city
{
    private int _cityid;
    public int cityid
    {
        get
        {
            return _cityid;
        }
        set
        {
            _cityid = value;
        }
    }
    private string _cityname;
    public string cityname
    {
        get
        {
            return _cityname;
        }
        set
        {
            _cityname = value;
        }
    }
    private int _districtid;
    public int districtid
    {
        get
        {
            return _districtid;
        }
        set
        {
            _districtid = value;
        }
    }
}
#endregion
 