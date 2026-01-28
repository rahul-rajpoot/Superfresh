using AjaxControlToolkit;
using System;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;
public partial class BOA_CompanyProfileEdit : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility ObjUT = new Utility();
    Company cm = null;
    string query = string.Empty;

    string Prpasswd = string.Empty;
    string npasswd = string.Empty;
    string Conpasswd = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["ADID"] == null)
        {
            Response.Redirect("~/BOA/Login.aspx");
        }
        if (!IsPostBack)
        {
           
            // CascadingDropDown1.SelectedValue = "New Delhi";
            //CascadingDropDown2.SelectedValue = "Delhi";
           // Bind_Country();
            Binddata();
            topRow();
        }
    }

    protected void topRow()
    {
        double income = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(TotalAmount),0) from product_order where status=1 ").ToString());
        income = income+ Convert.ToDouble(objDUT.GetScalar("select isnull(sum(SEAmount),0) from SoldEpin").ToString());
        lblTotalAmount.Text = string.Format("{0:f}", income);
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


    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlCity2(string knownCategoryValues, string category)
    {
        int stateid;
        DataUtility objDut = new DataUtility();
        DataTable Citydt = new DataTable();
        StringDictionary statedetails = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues);
        stateid = Convert.ToInt32(statedetails["State"]);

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
    DataTable _datatable = null;
    public void Bind_Country()
    {
        _datatable = objDUT.GetDataTable("select cid, Countryname  from country Where cactive=1 order by CountryName asc");
        ddlcountry.DataSource = _datatable;
        ddlcountry.DataTextField = "CID";
        ddlcountry.DataValueField = "Countryname";
        ddlcountry.DataBind();
        ddlcountry.SelectedValue = "India";
    }
    public void Binddata()
    {



        query = @"select  tu.eid,tr.rid,cm.Companyid,tu.UserId,tu.UserName,te.Name,tr.RoleName , cm.ComName,
cm.ComCountry,cm.ComCity,cm.ComState, cm.ProfileImage,cm.comCode,cm.ComPhone,cm.ComMobile,cm.ComEmail,
cm.ComAddress ,cm.comSenderEmail,cm.comSenderEmailPass,cm.comEmailHost  from tblUser tu 
inner join  tblemployee te on tu.EID=te.EID join  tblRole tr on tu.RoleID=tr.RoleID 
join Company_Master cm on tu.companyid=cm.CompanyID  
where tu.IsActive=1 AND tu.IsDeleted=0 and tu.UserId=" + Session["ADID"] + " ";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {

            ViewState["eid"] = dt.Rows[0]["eid"].ToString();
            ViewState["rid"] = dt.Rows[0]["rid"].ToString();

            ViewState["Companyid"] = dt.Rows[0]["Companyid"].ToString();
            TextBox3.Text = dt.Rows[0]["UserName"].ToString();
            txtlname.Text = dt.Rows[0]["RoleName"].ToString();
            TextBox2.Text = dt.Rows[0]["Name"].ToString();
            txthostemail.Text = dt.Rows[0]["comEmailHost"].ToString();
            txtcomname.Text = dt.Rows[0]["ComName"].ToString();
            txtmobile.Text = dt.Rows[0]["ComMobile"].ToString();
            txtcomemail.Text = dt.Rows[0]["ComEmail"].ToString();
            txtphone.Text = dt.Rows[0]["ComPhone"].ToString();
            TextBox7.Text = dt.Rows[0]["ComAddress"].ToString();
            txtsendemail.Text = dt.Rows[0]["comSenderEmail"].ToString();
            txtcomcode.Text = dt.Rows[0]["comCode"].ToString();
            txtsendpass1.Text = dt.Rows[0]["comSenderEmailPass"].ToString();
            ddlcountry.SelectedValue = objDUT.GetScalar("select CID from country where countryname='"+ dt.Rows[0]["ComCountry"].ToString()+"'").ToString();
            ddlcountry.SelectedValue = "India";
            CascadingDropDown4.SelectedValue = "India";
        }

    }







    protected void btSubmit_Click(object sender, EventArgs e)
    {

        string strsqlupdateprofile = "sp_updateComprofile";
        SqlParameter[] sqlparameter = new SqlParameter[20];
        sqlparameter[0] = new SqlParameter("@UserID ", SqlDbType.Int, 4);
        sqlparameter[0].Value = Convert.ToInt32(Session["ADID"]);
        sqlparameter[1] = new SqlParameter("@rid", SqlDbType.Int, 4);
        sqlparameter[1].Value = Convert.ToInt32(ViewState["rid"]);
        sqlparameter[2] = new SqlParameter("@EID ", SqlDbType.BigInt, 8);
        sqlparameter[2].Value = Convert.ToInt32(ViewState["eid"]);
        sqlparameter[3] = new SqlParameter("@comEmailHost ", SqlDbType.VarChar, 50);
        sqlparameter[3].Value = txthostemail.Text.Trim();
        sqlparameter[4] = new SqlParameter("@ComName ", SqlDbType.VarChar, 50);
        sqlparameter[4].Value = txtcomname.Text.Trim();
        sqlparameter[5] = new SqlParameter("@ComMobile ", SqlDbType.VarChar, 60);
        sqlparameter[5].Value = txtmobile.Text.Trim();
        sqlparameter[6] = new SqlParameter("@ComPhone", SqlDbType.VarChar, 50);
        sqlparameter[6].Value = txtphone.Text.Trim();
        sqlparameter[7] = new SqlParameter("@ComAddress ", SqlDbType.VarChar, 150);
        sqlparameter[7].Value = TextBox7.Text.Trim();
        sqlparameter[8] = new SqlParameter("@comSenderEmail ", SqlDbType.VarChar, 50);
        sqlparameter[8].Value = txtsendemail.Text.Trim();
        sqlparameter[9] = new SqlParameter("@comCode ", SqlDbType.VarChar, 50);
        sqlparameter[9].Value = txtcomcode.Text.Trim();
        sqlparameter[10] = new SqlParameter("@ComEmail ", SqlDbType.VarChar, 50);
        sqlparameter[10].Value = txtcomemail.Text.Trim();
        sqlparameter[11] = new SqlParameter("@ComCountry ", SqlDbType.VarChar, 50);
        sqlparameter[11].Value = ddlcountry.SelectedItem.Text;
        sqlparameter[12] = new SqlParameter("@ComState ", SqlDbType.VarChar, 50);
        sqlparameter[12].Value = ddlstate.SelectedItem.Text;
        sqlparameter[13] = new SqlParameter("@ComCity ", SqlDbType.VarChar, 50);
        sqlparameter[13].Value = ddlcity.SelectedItem.Text;
        sqlparameter[14] = new SqlParameter("@UserName ", SqlDbType.VarChar, 100);
        sqlparameter[14].Value = TextBox3.Text;
        sqlparameter[15] = new SqlParameter("@Name ", SqlDbType.VarChar, 100);
        sqlparameter[15].Value = TextBox2.Text;
        sqlparameter[16] = new SqlParameter("@RoleName ", SqlDbType.VarChar, 50);
        sqlparameter[16].Value = txtlname.Text;
        sqlparameter[17] = new SqlParameter("@CompanyID ", SqlDbType.Int, 4);
        sqlparameter[17].Value = Convert.ToInt32(ViewState["Companyid"]);
        sqlparameter[18] = new SqlParameter("@comSenderEmailPass ", SqlDbType.VarChar, 50);
        sqlparameter[18].Value = txtsendpass1.Text;
        sqlparameter[19] = new SqlParameter("@intResult", SqlDbType.Int, 4);
        sqlparameter[19].Direction = ParameterDirection.Output;


        try
        {
            int intResult = objDUT.ExecuteSqlSP(sqlparameter, strsqlupdateprofile);
            if (intResult > 0)
            {
                errorT.Visible = true;
                lblshow.Visible = true;
                errorT.Attributes.Add("Class", "alert alert-success");
                lblshow.Text = "<Strong>*  </strong> ,  " + MSG.Show(MsgType.Valid_UpdateProfile); ;

            }
            else
            {
                errorT.Visible = true;
                lblshow.Visible = true;
                errorT.Attributes.Add("Class", "alert alert-error");
                lblshow.Text = "Record not sucessfully Updated";
            }
        }
        catch (Exception ex)
        {
            lblshow.Visible = true;
            lblshow.Text = ex.Message;
        }





    }


    protected void btnsubpass_Click(object sender, EventArgs e)
    {

        SqlParameter[] arrParam = new SqlParameter[2];

        arrParam[0] = new SqlParameter("@UserId", SqlDbType.Int);
        arrParam[0].Value = Convert.ToInt64(Session["ADID"]);

        arrParam[1] = new SqlParameter("@password", SqlDbType.VarChar, 100);
        arrParam[1].Value = txt_p_new1.Text.Trim();
        int intResult = objDUT.ExecuteSql(arrParam, "Update tbluser Set Password=@password where UserId='" + Session["ADID"] + "'");
        if (intResult > 0)
        {
            Label4.Text = "Update Profile Successfully. Close the popup. ";
            if (txt_p_old1.Text.Trim() == string.Empty)
            {
                errorT.Visible = true;
                lblshow.Visible = true;
                errorT.Attributes.Add("Class", "alert alert-success");
                lblshow.Text = "<Strong>*  </strong> ,  " + MSG.Show(MsgType.Fill_Password); ;
            }
            if (txt_p_new1.Text.Trim() == string.Empty)
            {
                errorT.Visible = true;
                lblshow.Visible = true;
                errorT.Attributes.Add("Class", "alert alert-success");
                lblshow.Text = "<Strong>*  </strong> ,  " + MSG.Show(MsgType.Fill_Repassword); ;
            }
            if (txt_p_re1.Text.Trim() == string.Empty)
            {
                errorT.Visible = true;
                lblshow.Visible = true;
                errorT.Attributes.Add("Class", "alert alert-success");
                lblshow.Text = "<Strong>*  </strong> ,  " + MSG.Show(MsgType.Fill_Repassword); ;
            }

        }

    }
}