using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_NewregistredMember : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
       
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count < 0)
            {
                Response.Redirect("Default.aspx");
            }
           
            Notification.GetNotificationDetails("Update", Convert.ToInt32(Request.QueryString[0].ToString()));
        }
    }
    
    
}