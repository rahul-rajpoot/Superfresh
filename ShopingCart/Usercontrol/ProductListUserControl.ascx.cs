using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ShopingCart_UserControl_Index_ProductListUserControl : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    public string GetQueryString()
    {
        string s;
        s =  Page.RouteData.Values["Categoryid"].ToString();
        return s;
    }
}