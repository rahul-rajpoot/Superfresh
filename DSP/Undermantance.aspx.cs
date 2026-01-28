using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class FRANCHISEE_Undermantance : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["FRID"] == null)
        {
            Response.Redirect("~/logout.aspx");
        }
    }
}