using System;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_Payoutsummerymis : System.Web.UI.Page
{
     
    string Query = string.Empty;
    DataTable dt;
    string url = string.Empty, pageName = string.Empty, query = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["User"] == null)
        {
            Response.Redirect("~/BOA/Login.aspx?redirectUrl=" + url);
        }
    }

    protected void fill_MisPayment()
    {
       
    }

   
}