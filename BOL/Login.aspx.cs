using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Web.Security;
using System.Web.UI.HtmlControls;
using AdminCurrency;

public partial class Login : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;
    string userN, pass;
     
    protected void Page_Load(object sender, EventArgs e)
    {
        
       // try
       // {
            string currency_masID = Convert.ToInt32(objDUT.GetScalar("Select Default_Value from Company_settings where comid=32")).ToString();
            string CountryID = Convert.ToInt32(objDUT.GetScalar("Select Default_Value from Company_settings where comid=31")).ToString();
            Session["A_CurrencySymbol"] = AdminCurrencySettings.GetSymbol(currency_masID);
            Session["A_CurrencyCode"] = AdminCurrencySettings.GetCurrencyCode(currency_masID);
            Session["A_CurrencyRate"] = AdminCurrencySettings.GetRate(CountryID);
            HttpContext.Current.Session.Add("A_CurrencySymbol_Context", Session["A_CurrencySymbol"]);
            HttpContext.Current.Session.Add("A_CurrencyRate_Context", Session["A_CurrencyRate"]);

            Response.Cookies["UserName"].Expires = DateTime.Now.AddDays(-1);
            Response.Cookies["Password"].Expires = DateTime.Now.AddDays(-1);

            HtmlInputCheckBox chkRememberMe2 = loginform.FindControl("chkRememberMe") as HtmlInputCheckBox;
            if (!Page.IsPostBack)
            {
                password.Attributes.Add("onKeyPress", "doClick('" + login_btn.ClientID + "',event)");
                if (Request.Cookies["UserName"] != null)
                {
                    chkRememberMe2.Checked = true;
                    username.Value = Request.Cookies["UserName"].Value;
                    password.Attributes["placeholder"] = "*******";
                    //     Check_login(Request.Cookies["UserName"].Value, Request.Cookies["UserName"].Value);
                }
                else
                {
                    password.Attributes["value"] = "";
                    password.Attributes["placeholder"] = "Password";
                }

            }
       // }
        //catch (Exception ex)
        //{
        //    Response.Write("<h1>"+ex.Message+"</h1>");
        //}
    }
    protected void Check_login(string U, string P)
    {
        try
        {
            DataTable dtUser = objDUT.GetDataTable("select userid,associatedtoid,roleid,username,Password from tbluser where username='" + U + "' and password='" + P + "' and IsActive=1");

            if (dtUser.Rows.Count>0)
            {
                // Save Values in Cookie 
                //CookiesCreate();
                //-------- Get Company details
                Company company = new Company();
                //int comid = Convert.ToInt32(objDUT.GetScalar(" Select Companyid from tbluser where username='" + U + "'"));


                Session["RoleID"] = dtUser.Rows[0]["roleid"].ToString();
                Session["LOGID"] = dtUser.Rows[0]["userid"].ToString();
                Session["ADID"] = dtUser.Rows[0]["userid"].ToString();
                Session["UserID"] = dtUser.Rows[0]["userid"].ToString();
                Session["username"] = dtUser.Rows[0]["username"].ToString();
                Session["AssTO"] = dtUser.Rows[0]["associatedtoid"].ToString();
                //Session["Admin"] = "1";
                Session["CurrencyType"] = "INR";
              // Session["BFID"] = dtUser.Rows[0]["BRID"].ToString();
                //string str = "update tblUser set LastLogOn = '" + IndianTime.GetIndianTime() + "' where userID='" + user.UserID + "'";
                //int res = objDUT.ExecuteSql(str);

                string redirectUrl = Request.QueryString["redirectUrl"];
                if (string.IsNullOrEmpty(redirectUrl))
                {
                    FormsAuthentication.SetAuthCookie(U, false);
                    Response.Redirect("Default.aspx", false);
                }
                else
                {
                    Response.Redirect(redirectUrl, false);
                }
            }
            else
            {
                errorDiv.Style.Add("display", "");
                lblErrorText.Text = "<Strong>* Sorry </strong> ,  ";
            }

        }
        catch (Exception ex)
        {
            errorDiv.Style.Add("display", "");
            lblErrorText.Text = ex.Message;
        }

    }
   
    protected void btn_ServerClick(object sender, EventArgs e)
    {

        try
        {
            string pass = "";
            if (Request.Cookies.Count > 2)
            {
                if (Request.Cookies["UserName"].Value == "")
                {
                    pass = password.Value;
                }
                else
                {
                    pass = Request.Cookies["UserName"].Value;
                }
            }
            else
            {
                pass = password.Value;
            }
            if (username.Value.Trim().Length <= 0)
            {
                errorDiv.Style.Add("display", "");
                lblErrorText.Text = "<Strong> * </strong> Plesase Enter Username. !!";
                return;
            }
            if (pass.Trim().Length <= 0)
            {
                errorDiv.Style.Add("display", "");
                lblErrorText.Text = "<Strong> * </strong>Plesase Enter Password. !!";
                return;
            }
            Check_login(username.Value, pass);
        }
        catch (Exception excep)
        {
            Check_login(username.Value, password.Value);
        }
    }

private void CookiesCreate()
{
    HtmlInputCheckBox chkRememberMe2 = loginform.FindControl("chkRememberMe") as HtmlInputCheckBox;
    if (chkRememberMe2.Checked)
    {
        Response.Cookies["UserName"].Value = username.Value.Trim();
        Response.Cookies["Password"].Value = pass = password.Value.Trim();
        Response.Cookies["UserName"].Expires = DateTime.Now.AddDays(30);
        Response.Cookies["Password"].Expires = DateTime.Now.AddDays(30);

    }
    else
    {
         Response.Cookies["UserName"].Expires = DateTime.Now.AddDays(-1);
         Response.Cookies["Password"].Expires = DateTime.Now.AddDays(-1);

    }
   
}
}