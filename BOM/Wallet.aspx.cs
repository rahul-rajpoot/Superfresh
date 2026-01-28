using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_Default3 : System.Web.UI.Page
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
            Response.Redirect("login.aspx");
        }

       
    }
    protected void ddltitle_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (txtPass.Text == "")
        {
            errordiv.Attributes.Add("class", "alert alert-warning");
            lblerror.Text = "Enter Security Pin";
            return;
        }

        string p = objDUT.GetScalar("select epassword from member_login where regno='" + Session["MaxReg"].ToString() + "'").ToString();
        if (p != txtPass.Text.Trim())
        {
            errordiv.Attributes.Add("class", "alert alert-warning");
            lblerror.Text = "Enter Valid Security Pin";
            return;
        }

        if (Request.QueryString.Count > 0)
        {
            if (Request.QueryString[0] == "Summary")
            {        
                    Response.Redirect("Wallet1.aspx");        
            }
            else if (Request.QueryString[0] == "Statement")
            {
                Response.Redirect("Statement.aspx?id=0");
            }
            else if (Request.QueryString[0] == "cWallet")
            {
                Response.Redirect("cWallet.aspx?id=0");
            }

        }
    }
}