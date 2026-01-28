using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.Security;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_VendorList : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    private int roleID;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["RoleID"] != null)
        {
            roleID = int.Parse(Session["RoleID"].ToString());
        }
        else
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            bindstate(96);
        }
    }

    private void bindstate(int cid)
    {
        string query = "select sid,statename from state where cid=" + cid + " order by statename";
        DataTable dtstate = objDUT.GetDataTable(query);
        if (dtstate.Rows.Count > 0)
        {
            ddlState.DataSource = dtstate;
            ddlState.DataTextField = "statename";
            ddlState.DataValueField = "sid";
            ddlState.DataBind();
            ddlState.Items.Insert(0, new ListItem("--State--"));
        }
    }

    private void bindCity(int sid)
    {
        string query = "Select ctid,cityname from city where distid=" + sid + " order by cityname ";
        DataTable dtcity = objDUT.GetDataTable(query);
        if (dtcity.Rows.Count > 0)
        {
            //ddlcity.DataSource = dtcity;
            //ddlcity.DataTextField = "cityname";
            //ddlcity.DataValueField = "ctid";
            //ddlcity.DataBind();
            //ddlcity.Items.Insert(0, new ListItem("--City--"));
        }
    }

    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

    }

    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {

    }

    protected void btCreate_Click(object sender, EventArgs e)
    {

    }
}