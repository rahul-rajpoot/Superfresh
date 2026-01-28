using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using System.Data.SqlClient;

public partial class BOA_ActivationRequest : System.Web.UI.Page
{
    DataUtility objutility = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        int joiningstop = Convert.ToInt32(objutility.GetScalar("select limits from settings where caption='UnderMaintenance' and sid=5"));
        if (joiningstop > 0)
        {
            Response.Redirect("../Stopwesite.htm");
        }
        
    }
    protected void GetDistributorRegNo(object sender, EventArgs e)
    {
        //string txtSearch2 = Request.Form["txtSearch"];
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        string loginid = txtUserName.Value;
        string loginids = "select regno from member_master where loginid='" + loginid + "'";
        DataTable dt = objutility.GetDataTable(loginids);
        if (dt.Rows.Count > 0)
        {
            Session["MaxReg"] = dt.Rows[0]["regno"].ToString();
            int joiningstop = Convert.ToInt32(objutility.GetScalar("select limits from settings where caption='UnderMaintenance' and sid=5"));
            if (joiningstop == 0)
            {
                if (Convert.ToInt32(objutility.GetScalar("select confpayno from member_master where loginid='" + loginid + "'").ToString()) > 0)
                {
                    Session["loginid"] = loginid;

                    Response.Redirect("ActivationDetails.aspx?Usename=" + loginid);
                }
                else
                {

                    if (Convert.ToInt32(objutility.GetScalar("select count(*) from epin_request where requestType=1 and reqstatus=0 and regno=(select regno from member_master where loginid='" + loginid + "')").ToString()) > 0)
                    {
                        Session["loginid"] = loginid;
                        Response.Redirect("ActivationDetails1.aspx?Username=" + loginid);
                    }
                    else
                    {
                        Session["loginid"] = loginid;
                        Response.Redirect("ActivateM.aspx?Username=" + loginid);
                    }


                }
            }
            else
            {
                Response.Redirect("../Stopwesite.htm");
            }
        }
        else
        {
 
        }
       
    }
}