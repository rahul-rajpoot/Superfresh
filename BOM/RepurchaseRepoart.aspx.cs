using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_RepurchaseRepoart : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    public string getpayid()
    {
        string payid = "0";
        if (Request.QueryString.Count > 0)
        {
            payid = Request.QueryString[0].ToString();
        }
        return payid;
    }
}