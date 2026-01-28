using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_deleteaccount : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btS_Click(object sender, EventArgs e)
    {
        error_div.Visible = true;
        if (!ck1.Checked)
        {
            error_div.InnerText = "select request";
            return;
        }
        else
        {
            error_div.InnerText = "Request submited, kindly wait for approval";
        }
    }
}