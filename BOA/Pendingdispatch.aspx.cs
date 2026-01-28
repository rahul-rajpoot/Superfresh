using System;
using System.Activities.Expressions;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Globalization;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_PendingDispatch : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack) {
            //************ Point Caption
            string pointCaption = objDUT.GetScalar("select PointCaption from subscription_master where subid=1").ToString();
            lblPointCap.Text = pointCaption;

        }
    }
    
}