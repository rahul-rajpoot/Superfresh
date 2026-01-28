using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Net;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_newSell2 : System.Web.UI.Page
{
    long lngRegNo;
    int payid, result1 = 0;
    DataUtility objDUT = new DataUtility();
    Utility oobj = new Utility();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null) { Response.Redirect("Login.aspx"); }
       // checkstatusofpendingorder();
    }
    public void checkstatusofpendingorder()
    {
        int a = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where regno='" + Session["MaxReg"].ToString() + "' and confpayno>0").ToString());
        if (a <= 0)
        {
            error_div.Attributes.Add("Class", "col-md-12 alert alert-warning");
            error_div.InnerHtml = "Your account not activated, kindly activate your account";
            error_div.Visible = true;
            PD.Visible = false;


        }

    }
}