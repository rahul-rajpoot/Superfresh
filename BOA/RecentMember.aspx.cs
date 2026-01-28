using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_recentMember : System.Web.UI.Page
{
    getdata Gdata = new getdata();
    protected void Page_Load(object sender, EventArgs e)
    {
        Notification.GetNotificationDetails("Update", Convert.ToInt32(4));
    }
}