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

public partial class BOM_newProfileEdit : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataTable dt;
    protected void Page_Load(object sender, EventArgs e)
    {
        if(Session["MaxReg"]==null)
        {
            Response.Redirect("Login.aspx");
        }

        if(!Page.IsPostBack)
        {
            //try
            //{
                DataUtility objDut = new DataUtility();
                DataTable countrydt = new DataTable();
                string strcountry = "select cid,CountryName,('+'+ISDCode) as ISDCODE1, ISDCode  from country Where cactive=1 and isdCode<>'' order by countryName";
                countrydt = objDut.GetDataTable(strcountry);
                txtmobilecode.DataTextField = "ISDCODE1";
                txtmobilecode.DataValueField = "ISDCODE1";
                txtmobilecode.DataSource = countrydt;
                txtmobilecode.DataBind();


            dt = objDUT.GetDataTable("Select cid,sid ,district,ctid,ocity,ostate,distname from Member_Master  where regno='" + Session["MaxReg"] + "'");
            Bind_Country();
            ddlcountry.SelectedValue = dt.Rows[0]["cid"].ToString();
			//Response.Write(dt.Rows[0]["cid"].ToString());
			Bind_State(ddlcountry.SelectedValue.ToString());
             
			 
			ddlstate.SelectedValue = dt.Rows[0]["sid"].ToString();
			 
			 
            //  Bind_District(ddlstate.SelectedValue);
            //  ddlDsistrict.Text = dt.Rows[0]["distname"].ToString();
            Bind_City(dt.Rows[0]["sid"].ToString());
			
			
            ddlcity.Text= dt.Rows[0]["oCity"].ToString();
            
			//ddlstate.Text = dt.Rows[0]["ostate"].ToString();
            
            txtmobilecode.SelectedValue = Convert.ToString(objDUT.GetScalar("select '+'+MobileCode from member_master m where m.regno=" + Session["MaxReg"] + ""));
            //}
            //catch
            //{
            //}
        }
        
    }
    protected void Page_PreRender(object sender, EventArgs e)
    {
        //	ddlDsistrict.SelectedValue = Convert.ToInt32(objDUT.GetScalar("Select district from Member_Master  where regno='" + Session["MaxReg"] + "'")).ToString();

        //  CascadingDropDown2.SelectedValue = Convert.ToInt32(objDUT.GetScalar("Select ctid from Member_Master  where regno='" + Session["MaxReg"] + "'")).ToString();
    }
    //[WebMethod]
    //[System.Web.Script.Services.ScriptMethod]
    //public static CascadingDropDownNameValue[] ddlcountryServices(string knownCategoryValues, string category)
    //{
    //    DataUtility objDut = new DataUtility();
    //    DataTable countrydt = new DataTable();
    //    string strcountry = "select * from country Where cactive=1";
    //    countrydt = objDut.GetDataTable(strcountry);
    //    List<CascadingDropDownNameValue> country = new List<CascadingDropDownNameValue>();
    //    foreach (DataRow dr in countrydt.Rows)
    //    {
    //        string CountryID = dr["cid"].ToString();
    //        string CountryName = dr["CountryName"].ToString();
    //        country.Add(new CascadingDropDownNameValue(CountryName, CountryID));
    //    }
    //    return country.ToArray();
    //}


    //[WebMethod]
    //[System.Web.Script.Services.ScriptMethod]
    //public static CascadingDropDownNameValue[] ddlState2(string knownCategoryValues, string category)
    //{
    //    int countryid;
    //    DataUtility objDut = new DataUtility();
    //    DataTable Statedt = new DataTable();

    //    StringDictionary countrydetails = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues);
    //    countryid = Convert.ToInt32(countrydetails["Country"]);
    //    string strSqlState = "select * from State where cid='" + countryid + "' and sActive=1 order by statename";
    //    Statedt = objDut.GetDataTable(strSqlState);
    //    List<CascadingDropDownNameValue> state = new List<CascadingDropDownNameValue>();
    //    foreach (DataRow dr in Statedt.Rows)
    //    {
    //        string StateID = dr["Sid"].ToString();
    //        string StateName = dr["Statename"].ToString();
    //        state.Add(new CascadingDropDownNameValue(StateName, StateID));
    //    }
    //    return state.ToArray();
    //}

    //[WebMethod]
    //[System.Web.Script.Services.ScriptMethod]
    //public static CascadingDropDownNameValue[] ddlDistrict(string knownCategoryValues, string category)
    //{
    //    int stateid;
    //    StringDictionary statedetails = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues);
    //    stateid = Convert.ToInt32(statedetails["State"]);
    //    DataUtility objDut = new DataUtility();
    //    DataTable Citydt = new DataTable();
    //    Citydt = objDut.GetDataTable(" select Distid,Distname from District where Distname<>'Others' and sid=" + stateid + " and Active=1 order by Distname");
    //    List<CascadingDropDownNameValue> city = new List<CascadingDropDownNameValue>();
    //    foreach (DataRow dr in Citydt.Rows)
    //    {
    //        string Cityid = dr["Distid"].ToString();
    //        string Cityname = dr["Distname"].ToString();
    //        city.Add(new CascadingDropDownNameValue(Cityname, Cityid));
    //    }
    //    return city.ToArray();

    //}


    //[WebMethod]
    //[System.Web.Script.Services.ScriptMethod]
    //public static CascadingDropDownNameValue[] ddlCity2(string knownCategoryValues, string category)
    //{
    //    int stateid;
    //    StringDictionary citydetails = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues);
    //    stateid = Convert.ToInt32(citydetails["District"]);
    //    DataUtility objDut = new DataUtility();
    //    DataTable Citydt = new DataTable();
    //    Citydt = objDut.GetDataTable("select ctid,cityname from city where cityname<>'Others' and DISTID=" + stateid + " and Active=1 order by cityname");
    //    List<CascadingDropDownNameValue> city = new List<CascadingDropDownNameValue>();
    //    foreach (DataRow dr in Citydt.Rows)
    //    {
    //        string Cityid = dr["CTID"].ToString();
    //        string Cityname = dr["Cityname"].ToString();
    //        city.Add(new CascadingDropDownNameValue(Cityname, Cityid));
    //    }
    //    return city.ToArray();

    //}

    //[WebMethod]
    //[System.Web.Script.Services.ScriptMethod]
    //public static CascadingDropDownNameValue[] ddlquestionServices(string knownCategoryValues, string category)
    //{
    //    DataUtility objDut = new DataUtility();
    //    DataTable Questiondt = new DataTable();
    //    string strQuestion = "Select * from Security_Question Where Qactive=1";
    //    Questiondt = objDut.GetDataTable(strQuestion);
    //    List<CascadingDropDownNameValue> question = new List<CascadingDropDownNameValue>();
    //    foreach (DataRow dr in Questiondt.Rows)
    //    {
    //        string QuestionID = dr["Qid"].ToString();
    //        string QuestionValues = dr["Question"].ToString();
    //        question.Add(new CascadingDropDownNameValue(QuestionValues, QuestionID));
    //    }
    //    return question.ToArray();
    //}

    DataTable _datatable = null;
    public void Bind_Country()
    {
        _datatable = objDUT.GetDataTable("select cid, Countryname  from country Where cactive=1 order by CountryName asc");
        ddlcountry.DataSource = _datatable;
        ddlcountry.DataTextField = "Countryname";
        ddlcountry.DataValueField = "CID";
        ddlcountry.DataBind();
        ddlcountry.Items.Insert(0, new ListItem("--Select Country--", "0"));
        
    }
    public void Bind_State(string countryid)
    {
        _datatable = objDUT.GetDataTable("Select  SID , CID , StateName  from State  where sActive=1 and  Cid='" + countryid + "' order by Statename asc");
        
		ddlstate.DataSource = _datatable;
        ddlstate.DataTextField = "StateName";
        ddlstate.DataValueField = "SID";
        ddlstate.DataBind();
		ddlstate.Items.Insert(0, new ListItem("--Select State--", "0"));
        ////ddlDsistrict.Items.Clear();
        //ddlDsistrict.Items.Insert(0, new ListItem("--Select District--", "0"));
       //ddlcity.Items.Clear();
         //ddlcity.Items.Insert(0, new ListItem("--Select City--", "0"));
    }

    public void Bind_District(string Stateid)
    {
        //_datatable = objDUT.GetDataTable("Select Distid , DistName , Cid , Sid from District  where  Active=1 and sid='" + Stateid + "' order by DistName asc");
        //ddlDsistrict.DataSource = _datatable;
        //ddlDsistrict.DataTextField = "DistName";
        //ddlDsistrict.DataValueField = "Distid";
        //ddlDsistrict.DataBind();
        //ddlDsistrict.Items.Insert(0, new ListItem("--Select District--", "0"));
        //ddlcity.Items.Clear();
        //
    }

    public void Bind_City(string Sid)
    {
        //_datatable = objDUT.GetDataTable("Select distinct Ctid , Cid , sid , Distid, Cityname , pincode from City where  SID='" + Sid + "' and Active=1 order by CityName asc");
        //ddlcity.DataSource = _datatable;
        //ddlcity.DataTextField = "Cityname";
        //ddlcity.DataValueField = "Ctid";
        //ddlcity.DataBind();
        //ddlcity.Items.Insert(0, "-Select city");

    }

    protected void Country_DropDownList(object sender, EventArgs e)
    {
        if (ddlcountry.SelectedValue == "0")
        {

        }
        else
        {
            Bind_State(ddlcountry.SelectedValue.ToString());
        }
    }
    protected void District_DropDownList(object sender, EventArgs e)
    {
        //if (ddlDsistrict.SelectedValue == "0")
        //{
        //    ddlcity.Items.Clear();
        //    ddlcity.Items.Insert(0, new ListItem("--Select City--", "0"));
        //}
        //else
        //{
        //    Bind_City(ddlDsistrict.SelectedValue.ToString());
        //}
    }
    protected void State_DropDownList(object sender, EventArgs e)
    {
        //if (ddlstate.SelectedValue == "0")
        //{
        //    ddlcity.Items.Clear();
        //    ddlcity.Items.Insert(0, new ListItem("-Select City -", "0"));
        //}
        //else
        //{

        //   Bind_City(ddlstate.SelectedValue.ToString());
        //}
    }



}