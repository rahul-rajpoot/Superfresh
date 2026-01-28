using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using AjaxControlToolkit;
using System.Data;
using System.Collections.Specialized;

public partial class BOA_ActivateM : System.Web.UI.Page
{
    DataUtility objDUT=new DataUtility();
    int confPay = 0, reqID=0;
    protected void Page_Load(object sender, EventArgs e)
    {
        //---------------------
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        confPay = Convert.ToInt32(objDUT.GetScalar("select confpayno from member_master where regno=" + Session["MaxReg"].ToString() + ""));
        if (confPay > 0)
        {
            //---------------------
            Response.Redirect("ActivationDetails.aspx");
        }
        else
        {
            reqID = Convert.ToInt32(objDUT.GetScalar("select count(*) from epin_request where regno=" + Session["MaxReg"] + " and kid>1"));
            if (reqID > 0)
            {
                Response.Redirect("ActivationDetails1.aspx");
            }
        }
    }
    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlcountryServices(string knownCategoryValues, string category)
    {
        DataUtility objDut = new DataUtility();
        DataTable countrydt = new DataTable();
        string strcountry = "select * from country Where cactive=1";
        countrydt = objDut.GetDataTable(strcountry);
        List<CascadingDropDownNameValue> country = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in countrydt.Rows)
        {
            string CountryID = dr["cid"].ToString();
            string CountryName = dr["CountryName"].ToString();
            country.Add(new CascadingDropDownNameValue(CountryName, CountryID));
        }
        return country.ToArray();
    }
    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlState2(string knownCategoryValues, string category)
    {
        int countryid;
        DataUtility objDut = new DataUtility();
        DataTable Statedt = new DataTable();

        StringDictionary countrydetails = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues);
        countryid = Convert.ToInt32(countrydetails["Country"]);
        string strSqlState = "select * from State where cid='" + countryid + "' and sActive=1 order by statename";
        Statedt = objDut.GetDataTable(strSqlState);
        List<CascadingDropDownNameValue> state = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in Statedt.Rows)
        {
            string StateID = dr["Sid"].ToString();
            string StateName = dr["Statename"].ToString();
            state.Add(new CascadingDropDownNameValue(StateName, StateID));
        }
        return state.ToArray();
    }

    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlCity2(string knownCategoryValues, string category)
    {
        int stateid;
        StringDictionary statedetails = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues);
        stateid = Convert.ToInt32(statedetails["State"]);
        DataUtility objDut = new DataUtility();
        DataTable Citydt = new DataTable();
        Citydt = objDut.GetDataTable("select ctid,cityname from city where cityname<>'Others' and sid=" + stateid + " order by cityname");
        List<CascadingDropDownNameValue> city = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in Citydt.Rows)
        {
            string Cityid = dr["CTID"].ToString();
            string Cityname = dr["Cityname"].ToString();
            city.Add(new CascadingDropDownNameValue(Cityname, Cityid));
        }
        return city.ToArray();

    }


}
