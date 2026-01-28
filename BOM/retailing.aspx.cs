using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_retailing : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string reg ="r="+Session["MaxReg"].ToString();
        SecureUrl s = new SecureUrl("http://www.todayscart.com/landing.aspx", reg);
        Response.Redirect(s.ToString());
    }
}