using AjaxControlToolkit;
using System;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;

public partial class BOA_ManageCity : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    long regno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            topRow();
        }
    }
    protected void topRow()
    {



        //------------- Board Counting
        //_____ Live Board

        //  lblTotalLiveBoardM.Text = "XX";
        //_____ Mature Board

        lblTotalAmount.Text = string.Format("{0:f}", objDUT.GetScalar("select isnull(sum(TotalAmount),0) from product_order where status=1 "));
        lblTotalAmount.Text = lblTotalAmount._ConvertCurrency();


        lblAmountDistributed.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(Sum(Credit),0) from Member_Account where trStatus=1")));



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
}