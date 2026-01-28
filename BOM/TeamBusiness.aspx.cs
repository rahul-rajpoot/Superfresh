using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Data.SqlClient;
using System.Data;

public partial class BOM_TeamBusiness : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    
    string error_text = "<div class='alert alert-info'><button data-dismiss='alert' class='close'>×</button> <STRONG>Warning</STRONG>,This Hello member hasn't existed in your downline.</div>";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("login.aspx");
        }
        if (!IsPostBack)
        {
            Binds_Filetr();
        }
      
    }
   
    private void Binds_Filetr()
    {
        ddlcaption.Items.Insert(0, new ListItem("Voucher", "0"));
        ddlcaption.Items.Insert(1, new ListItem("Carcd", "1"));
    }
  
    
    protected void btnSearch_ServerClick(object sender, EventArgs e)
    {
        /*
        RootRegno = Convert.ToInt64(Session["MaxReg"].ToString());
        string TeamMembers = "";
        string DirectLine = "";
        string Payout = "";
        TeamMembers = ddlcaption.SelectedValue.ToString();
      
        if (ddlcaption.SelectedIndex == 0 && Convert.ToInt64(DirectLine) <= 0 && Convert.ToInt64(Payout) > 0)
        {
            Response.Redirect("Downline.aspx?type=DOWNLINE&ID=" + (RootRegno * 786).ToString());
        }
        if (ddlcaption.SelectedIndex == 0 && Convert.ToInt64(DirectLine) > 0 && Convert.ToInt64(Payout) > 0)
        {
            Response.Redirect("Downline.aspx?type=DOWNLINE&ID=" + (Convert.ToInt64(DirectLine) * 786).ToString());
        }
        if (ddlcaption.SelectedIndex > 0 && Convert.ToInt64(DirectLine) == 0 && Convert.ToInt64(Payout) > 0)
        {
            Response.Redirect("Downline.aspx?type=" + TeamMembers + "&ID=" + (RootRegno * 786).ToString());
        }
        if (ddlcaption.SelectedIndex > 0 && Convert.ToInt64(DirectLine) > 0 && Convert.ToInt64(Payout) > 0)
        {
            Response.Redirect("Downline.aspx?type=" + TeamMembers + "&ID=" + (Convert.ToInt64(DirectLine) * 786).ToString());
        }
        Query_String();
        */
    }  
}
 
 