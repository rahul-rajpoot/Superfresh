using Microsoft.SqlServer.Management.Sdk.Sfc;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_LoginAuto : System.Web.UI.Page
{
    long regno = 0;
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                regno = Convert.ToInt64(Request.QueryString[0].ToString());
                Session["autoLoginU"] = objDUT.GetScalar("Select Loginid from member_login where regno='" + regno + "'").ToString();
                Session["autoLogin"] = "true";
                Session["autoLoginP"] = objDUT.GetScalar("Select Password from member_login where regno='" + regno + "'").ToString();
                Response.Redirect("../BOM/LoginA.aspx");
            }
        }   
    }
}