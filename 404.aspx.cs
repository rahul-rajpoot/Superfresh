using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class _404 : System.Web.UI.Page
{
    string[] s;
    string userName = string.Empty;
    Utility objUT = new Utility();
    Int64 intRegNo = 0;
    int startPos = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            string url = HttpContext.Current.Request.Url.AbsoluteUri;
            s = url.Split(';');
            userName = s[1].ToString();
            startPos = userName.LastIndexOf("/");
            
			

            startPos = startPos + 1;
            
            userName = userName.Substring(startPos, userName.Length- startPos);
            
            Response.Write(userName);
            //return;
            intRegNo = objUT.GetRegistrationNo(userName);
            if (intRegNo > 1)
            {
                Response.Write(objUT.GetLoginId(intRegNo).ToString());
                Session["SPRegNo"] = intRegNo.ToString();
                Response.Redirect("JoinMember.aspx", false);
            }
            else
            {

                Response.Redirect("Index.aspx?id="+ intRegNo, true);
            }
        }
    }
    protected void bt1_Click(object sender, EventArgs e)
    {
        Response.Redirect("joinMember.aspx",true);
    }
    protected void Button1_Click(object sender, EventArgs e)
    {

    }
}