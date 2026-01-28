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
        Session["A_CurrencySymbol"] = "R";// AdminCurrencySettings.GetSymbol(currency_masID);
            Session["A_CurrencyCode"] = "R";// AdminCurrencySettings.GetCurrencyCode(currency_masID);
        Session["A_CurrencyRate"] = "1.00";// AdminCurrencySettings.GetRate(CountryID);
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
            User user = new User();
            UserManager objUserManager = new UserManager();
            user = objUserManager.GetUserDetails(U, P);
            Session["User"] = user;

            if (user != null)
            {
                CompanySettings s = Session["CompanySettings"] as CompanySettings;
                Session["CountryID"] = s.Default_Currency_CountryID;

                // Save Values in Cookie 
                CookiesCreate();
                //-------- Get Company details
                Company company = new Company();
                int comid = Convert.ToInt32(objDUT.GetScalar(" Select Companyid from tbluser where username='" + U + "'"));
                company = objUserManager.GetCompanyDetails("myCom", comid);
                Session["Company"] = company;

                Session["RoleID"] = user.RoleID.ToString();
                if (user.RoleID.ToString() == "5")
                {
                    Session["ADID"] = "3";
                }
                else
                {
                    Session["ADID"] = user.UserID.ToString();
                }
                Session["username"] = user.UserName;
                Session["Admin"] = "1";
                Session["CurrencyType"] = "$";
                
                string redirectUrl = Request.QueryString["redirectUrl"];
				
    		     SqlParameter[] arrParam = new SqlParameter[6];

                arrParam[0] = new SqlParameter("@RegNo", SqlDbType.Int);
                arrParam[0].Value = Convert.ToInt32(Session["ADID"]);
                arrParam[1] = new SqlParameter("@keyword", SqlDbType.NVarChar, 100);
                arrParam[1].Value = "BackOffice.login";
                arrParam[2] = new SqlParameter("@usertype", SqlDbType.NVarChar, 100);
                arrParam[2].Value = "BackOffice";
                arrParam[3] = new SqlParameter("@Deviceid", SqlDbType.NVarChar, 200);
                arrParam[3].Value = GetIpValue();
                arrParam[4] = new SqlParameter("@Comment", SqlDbType.NVarChar, 500);
                arrParam[4].Value = Session["username"].ToString()+" Login with IP "+ GetIpValue()+" at " + System.DateTime.Now.ToString();
                arrParam[5] = new SqlParameter("@intResult", SqlDbType.Int);
                arrParam[5].Direction = ParameterDirection.Output;

                int intResult = objDUT.ExecuteSqlSP(arrParam, "Log_Activity");


				
				
                if (string.IsNullOrEmpty(redirectUrl))
                {
                    FormsAuthentication.SetAuthCookie(U, false);
                    Response.Redirect("~/BOA/Default.aspx", false);
                }
                else
                {
                    
                    Response.Redirect(redirectUrl, false);

                }
            }
            else
            {
                errorDiv.Style.Add("display", "");
                lblErrorText.Text = "<Strong>* Sorry </strong>,  " + MSG.Show(MsgType.Login_failed);
            }

        }
        catch(Exception ex)
        {
            errorDiv.Style.Add("display", "");
            lblErrorText.Text = ex.Message;
        }
    
    }
	
	public string GetIpValue()
    {
        string ipAdd = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
        if (string.IsNullOrEmpty(ipAdd))
        {
            ipAdd = Request.ServerVariables["REMOTE_ADDR"];
        }
        return ipAdd;
    }
protected void btn_ServerClick(object sender, EventArgs e)
{
   
    try
    {
        string pass = "";
        if (Request.Cookies.Count > 2)
        {
            if (Request.Cookies["UserName"].Value == "" )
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
            lblErrorText.Text = "<Strong> * </strong> Please Enter Username. !!";
            return;
        }
        /*if (pass.Trim().Length <= 0)
        {
            errorDiv.Style.Add("display", "");
            lblErrorText.Text = "<Strong> * </strong>Please Enter Password. !!";
            return;
        }
        */
        Check_login(username.Value, password.Value);
    }
    catch (Exception excep) 
    {
	Check_login(username.Value,password.Value);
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