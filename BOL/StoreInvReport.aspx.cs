using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class LOC_StoreInvReport : System.Web.UI.Page
{
    DataUtility objDT = new DataUtility();
    DataTable Dt = new DataTable();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LOGID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        if(!IsPostBack)
        {
            txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            BindAllDDL();
        }

    }
    protected void BindAllDDL()
    {
       
        Dt = getSellerData.GetStoreData(0, 2, 0);
        if (Dt.Rows.Count > 0)
        {
            ddlwarehouse.DataSource = Dt;
            ddlwarehouse.DataTextField = "BRname";
            ddlwarehouse.DataValueField = "BRID";
            ddlwarehouse.DataBind();
        }
        ddlwarehouse.Items.Insert(0, "-- Warehouse --");
        Dt.Dispose();
        Dt = getSellerData.GetStoreData(0, 3, 0);
        {
            ddlmss.DataSource = Dt;
            ddlmss.DataTextField = "BRname";
            ddlmss.DataValueField = "BRID";
            ddlmss.DataBind();
        }
        ddlmss.Items.Insert(0, "-- MSS/DSS --");
        Dt.Dispose();
        Dt = getSellerData.GetStoreData(0, 1, 0);
        if (Dt.Rows.Count > 0)
        {
            ddlDSP.DataSource = Dt;
            ddlDSP.DataTextField = "BRname";
            ddlDSP.DataValueField = "BRID";
            ddlDSP.DataBind();
        }
        ddlDSP.Items.Insert(0, "-- DSP --");
        Dt.Dispose();
        Dt = getSellerData.GetStoreData(0, 4, 0);
        {
            ddlmsp.DataSource = Dt;
            ddlmsp.DataTextField = "BRname";
            ddlmsp.DataValueField = "BRID";
            ddlmsp.DataBind();
        }
        ddlmsp.Items.Insert(0, "-- MSP --");
        Dt.Dispose();

    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void ddlmss_SelectedIndexChanged(object sender, EventArgs e)
    {
        if(ddlmss.SelectedIndex>0)
        {
            ddlDSP.Items.Clear();
            Dt = getSellerData.GetStoreData(0, 1, Convert.ToInt32(ddlmss.SelectedValue));
            if (Dt.Rows.Count > 0)
            {
                ddlDSP.DataSource = Dt;
                ddlDSP.DataTextField = "BRname";
                ddlDSP.DataValueField = "BRID";
                ddlDSP.DataBind();
            }
            ddlDSP.Items.Insert(0, "-- DSP --");
        }
    }
    protected void ddlDSP_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlDSP.SelectedIndex > 0)
        {
            ddlmsp.Items.Clear();
            Dt = getSellerData.GetStoreData(0, 4, Convert.ToInt32(ddlDSP.SelectedValue));
            {
                ddlmsp.DataSource = Dt;
                ddlmsp.DataTextField = "BRname";
                ddlmsp.DataValueField = "BRID";
                ddlmsp.DataBind();
            }
            ddlmsp.Items.Insert(0, "-- MSP --");
            Dt.Dispose();
        }
    }
    protected void btnSearch_Click(object sender, ImageClickEventArgs e)
    {
        int LastBRID = 0;
        if (ddlwarehouse.SelectedIndex == 0 && ddlmss.SelectedIndex == 0 && ddlDSP.SelectedIndex == 0 && ddlmsp.SelectedIndex == 0)
        {
            lblmsg.Text = "Select of the Stockiest Type !";
            return;
        }
        if (ddlwarehouse.SelectedIndex > 0)
        {
            LastBRID = Convert.ToInt32(ddlwarehouse.SelectedValue);
        }
        if (ddlmss.SelectedIndex > 0)
        {
            LastBRID = Convert.ToInt32(ddlmss.SelectedValue);
        }
        if (ddlDSP.SelectedIndex > 0)
        {
            LastBRID = Convert.ToInt32(ddlDSP.SelectedValue);
        }
        if (ddlmsp.SelectedIndex > 0)
        {
            LastBRID = Convert.ToInt32(ddlmsp.SelectedValue);
        }
        DataTable dt2 = getSellerData.GetInventoryDT("", txtfromdate.Text, txttodate.Text, LastBRID.ToString());
        if (dt2.Rows.Count > 0)
        {
            StateGrid.DataSource = dt2;
            StateGrid.DataBind();
        }

    }
    protected void btnReset_Click(object sender, ImageClickEventArgs e)
    {

    }
}