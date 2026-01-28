using System;
using System.Collections.Generic;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class visitor : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
		//Response.Redirect("bom/Login.aspx");
		
        if (!Page.IsPostBack)
        {
            //if (Session["MaxReg"] == null)
            //{
            //    ALog.Visible = true;
            //    AAcc.Visible = false;
            //}
            //else
            //{
            //    ALog.Visible = false;
            //    AAcc.Visible = true;
            //}
        }
    }




}
