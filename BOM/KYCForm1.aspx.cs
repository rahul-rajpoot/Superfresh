using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections.Specialized;
using System.Web.Services;
using AjaxControlToolkit;

public partial class BOM_newgenKycEpin : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        GetDetails();
        if (IsPostBack)
        {

        }
    }
    public void GetDetails()
    {
        string regno = string.Empty;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = Session["Mloginid"].ToString();
        DataTable sdr = objDUT.GetDataTableSP(param, "Sp_NewMemberDetails");
        Member_Details mdetails = new Member_Details();
        int counting = Convert.ToInt32(objDUT.GetScalar("select limits from settings where caption='CompanyID'"));
        string check = "";
        try
        {
            check = objDUT.GetScalar("select DesigName from member_master mm , slabrates slr  where mm.lvlid=slr.levels and loginid='" + Session["Mloginid"].ToString() + "'").ToString();
        }
        catch (Exception ex)
        {
            check = "N/A";
        }
        string rank = string.Format("{0:0}", objDUT.GetScalar("select slab from member_master mm , slabrates slr  where mm.lvlid=slr.levels and loginid='" + Session["Mloginid"].ToString() + "'"));
        string randomid = objDUT.GetScalar("select randomid from member_master where loginid='" + Session["Mloginid"].ToString() + "'").ToString();
        //Label1.Text = check + " (" + rank + "%)";
        if (sdr.Rows.Count > 0)
        {
            string image_name = sdr.Rows[0]["profileImage"].ToString();
            imgc_d.Src = "../" + image_name + "";
            lbl_userid.Text = sdr.Rows[0]["Username"].ToString();
            lbl_usrename.Text = sdr.Rows[0]["Name"].ToString();
            //lbl_package.Text = sdr.Rows[0]["PACKAGE"].ToString();
            lbl_doj.Text = sdr.Rows[0]["DOJ"].ToString();
            lbl_designation.Text = objDUT.GetScalar("select CONVERT(VARCHAR,DOC,106) from member_master  where regno=" + Session["MaxReg"] + "   ").ToString();
            if (lbl_designation.Text == "")
            {
                lbl_designation.Text = "N/A";
            }

            Session["MaxRegn"] = sdr.Rows[0]["regno"].ToString();
            lbldirectred.Text = Convert.ToString(objDUT.GetScalar("select count(*) from member_master where introregno=" + Session["MaxRegn"] + "  and confpayno>0"));
            lblgreen.Text = Convert.ToString(objDUT.GetScalar("select count(*) from member_master where introregno=" + Session["MaxRegn"] + ""));


            if (Convert.ToInt32(sdr.Rows[0]["regno"].ToString()) > counting)
            {
                lbl_suserid.Text = sdr.Rows[0]["SpoUsername"].ToString();
                //lbl_susername.Text = sdr.Rows[0]["Sponsorname"].ToString();
            }
            else
            {
                lbl_suserid.Text = "N/A";
                //lbl_susername.Text = "N/A";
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