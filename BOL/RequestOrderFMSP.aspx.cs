using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class LOC_RequestOrderFMSP : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["LOGID"] != null)
        {
        }
        else
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            BindDSP();
            FillGrid();
        }
    }
    protected void BindDSP()
    {
        DataTable DtDSP = getSellerData.GetStoreData(0, 4, 1);
        if (DtDSP.Rows.Count > 0)
        {
            ddlDSP.DataSource = DtDSP;
            ddlDSP.DataTextField = "BRNAME";
            ddlDSP.DataValueField = "BRID";
            ddlDSP.DataBind();
        }
        ddlDSP.Items.Insert(0, "-- Stock Point --");
    }
    protected void FillGrid()
    {

        Int64 DSPID = 0;
        getSellerData objgetS = new getSellerData();
        if (ddlDSP.SelectedIndex > 0)
        {
            DSPID = Convert.ToInt64(ddlDSP.SelectedValue);
        }
        DataTable DTROLIST = objgetS.GetROList(1, DSPID, "MSPROLIST", 0, dateformat(txtfromdate.Text), dateformat(txttodate.Text).AddDays(1));
        if (DTROLIST.Rows.Count > 0)
        {
            repeter1.DataSource = DTROLIST;
            repeter1.DataBind();
        }
        else
        {
            repeter1.DataSource = null;
            repeter1.DataBind();
        }

    }
    protected void searchbt_Click(object sender, ImageClickEventArgs e)
    {
        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            FillGrid();
        }
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void Button1_onclick(object sender, ImageClickEventArgs e)
    {
        ddlDSP.SelectedIndex = 0;
        txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
        txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {

    }
}