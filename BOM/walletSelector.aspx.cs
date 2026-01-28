using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_walletSelector : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btSend_Click(object sender, EventArgs e)
    {
        if (re.SelectedIndex == -1)
        {
            lblerror.InnerHtml = "Select wallet type";
            lblerror.Attributes.Add("class", "alert alert-error");
            return;
        }
        else {
            if (re.SelectedIndex == 0)
            {
                Response.Redirect("RequestPayout.aspx");
            }
            if (re.SelectedIndex == 1)
            {
                Response.Redirect("RequestToken.aspx");
            }
        }
    }
}