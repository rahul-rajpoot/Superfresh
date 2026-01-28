using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class newTermCondition : System.Web.UI.Page
{
    Settings values = new Settings();
    DataUtility obj = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString.Count > 0)
        {
            Session["epinNumber"] = Request.QueryString[0].ToString();
        }
        else
        {
            Session.Remove("epinNumber");
        }
        string comname = obj.GetScalar("select default_value from Company_Settings  where comid=1 ").ToString();
        lblcompany.InnerText = "2. Upon purchase he / she may refer other interested buyers who may in turn become members. Members are not paid employees of " + comname + "";
        lblcomname.InnerText = "3. Members agree to properly represent the company, its product and services under the incentives program. Membership can be assigned or transferred to an individual or legal entity, who can qualify as a member, provided a duly notarized written consent and a copy valid identification card are presented to " + comname+"";
    }
    protected void Submit_Click(object sender, EventArgs e)
    {

        //int joiningstop = values.CheckUnderMaintanance();
        //if (joiningstop == 0)
        //{
        Session["tmcondation"] = 1;
        Response.Redirect("joinMember.aspx");

        //}
        //else
        //{
        //    Response.Redirect("Stopwesite.htm");sssssssss
        //}
    }
    protected void b2_Click(object sender, EventArgs e)
    {
        Response.Redirect("index.aspx");
    }
}