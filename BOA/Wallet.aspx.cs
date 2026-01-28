using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_Wallet : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;
    long team_size = 0;
    DataTable dtt;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("GetDistID.aspx?id=EW");
        }
    }

    protected void ddltitle_SelectedIndexChanged(object sender, EventArgs e)
    {
        //if(ddlwallet.SelectedValue=="null")
        //{
        //    errordiv.Visible = true;
        //    lblerror.Text = "Please Select Correct Wallet Type";
        //}

        if (ddlwallet.SelectedValue == "0")
        {
            Response.Redirect("Wallet1.aspx");
        }
        if (ddlwallet.SelectedValue == "1")
        {
            Response.Redirect("Wallet2.aspx");
        }
        if (ddlwallet.SelectedValue == "2")
        {
            Response.Redirect("Wallet3.aspx");

        }
        if (ddlwallet.SelectedValue == "3")
        {
            Response.Redirect("Wallet4.aspx");
        }
        if (ddlwallet.SelectedValue == "4")
        {
            Response.Redirect("Wallet5.aspx");
        }
    }
}