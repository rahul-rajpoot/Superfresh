using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ShoppingCart : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["checkid"] == null)
            {
                Session["checkid"] = objdut.GetScalar("select (isnull(max(checkmanid),1)+1) from Pcartdetail");
            }
        }

    }
    public string GetProductID()
    {
        string completeRouteUrlData = "";
        if (Request.QueryString.Count > 0)
        {
            completeRouteUrlData = Request.QueryString[0].ToString();
        }
        return completeRouteUrlData;
    }
}