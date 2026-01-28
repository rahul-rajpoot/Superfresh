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
            Session.RemoveAll();
            Session.Abandon();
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
            DataTable dtUser = objDUT.GetDataTable("select brid,franchisee,brcode,password,EmailID,commission from branch_master where brcode='"+U+"' and password='"+P+"' and brActive=1");

            if (dtUser.Rows.Count>0)
            {
                // Save Values in Cookie 
                //CookiesCreate();
                //-------- Get Company details
                Company company = new Company();
                //int comid = Convert.ToInt32(objDUT.GetScalar(" Select Companyid from tbluser where username='" + U + "'"));


                Session["RoleID"] = "101";
                Session["ADID"] = dtUser.Rows[0]["BRID"].ToString();
                Session["UserID"] = dtUser.Rows[0]["BRID"].ToString();
                Session["username"] = dtUser.Rows[0]["brcode"].ToString();
                
                Session["Admin"] = "1";
                Session["CurrencyType"] = "INR";
               

                //string str = "update tblUser set LastLogOn = '" + IndianTime.GetIndianTime() + "' where userID='" + user.UserID + "'";
                //int res = objDUT.ExecuteSql(str);

                int Franchisee = Convert.ToInt32(objDUT.GetScalar("select Franchisee from branch_master where brid= " + Session["UserID"] + "").ToString());

                string redirectUrl = Request.QueryString["redirectUrl"];
                if (string.IsNullOrEmpty(redirectUrl))
                {
                    FormsAuthentication.SetAuthCookie(U, false);
                    if (Franchisee == 0 || Franchisee == 4)
                    {
                        Session["BFID"] = dtUser.Rows[0]["BRID"].ToString();
                        Session["AssTO"] = "101";
                        Response.Redirect("~/SP/Default.aspx", false);
                    }
                    if (Franchisee == 1)
                    {
                        Session["FRID"] = dtUser.Rows[0]["BRID"].ToString();
                        Session["AssTO"] = "105";
                        Response.Redirect("~/DSP/Default.aspx", false);
                    }
                    if (Franchisee == 2)
                    {
                        Session["WH"] = dtUser.Rows[0]["BRID"].ToString();
                        Session["AssTO"] = "102";
                        Response.Redirect("~/WH/Default.aspx", false);
                    }
                    if (Franchisee ==3)
                    {
                        Session["CNF"] = dtUser.Rows[0]["BRID"].ToString();
                        Session["AssTO"] = "104";
                        Response.Redirect("~/CNF/Default.aspx", false);
                    }
                }
                else
                {
                    Response.Redirect(redirectUrl, false);
                }
            }
            else
            {
                errorDiv.Style.Add("display", "");
                lblErrorText.Text = "<Strong>* Sorry </strong> ,  " + MSG.Show(MsgType.Login_failed);
            }

        }
        catch (Exception ex)
        {
            errorDiv.Style.Add("display", "");
            lblErrorText.Text = ex.Message;
        }

    }
    protected void Check_login12(string U, string P)
    {
        try
        {
            User user = new User();
            UserManager objUserManager = new UserManager();
            user = objUserManager.GetUserDetails(U, P);
            Session["User"] = user;

            if (user != null)
            {
                // Save Values in Cookie 
                CookiesCreate();
                //-------- Get Company details
                Company company = new Company();
                int comid = Convert.ToInt32(objDUT.GetScalar(" Select Companyid from tbluser where username='" + U + "'"));
                company = objUserManager.GetCompanyDetails("myCom", comid);
                Session["Company"] = company;

                Session["RoleID"] = user.RoleID.ToString();
                Session["ADID"] = user.UserID.ToString();
                Session["UserID"] = user.UserID.ToString();
                Session["username"] = user.UserName;
                Session["AssTO"] = user.AssociatedToID.ToString();
                Session["Admin"] = "1";
                Session["CurrencyType"] = "$";
                string str = "update tblUser set LastLogOn = '" + IndianTime.GetIndianTime() + "' where userID='" + user.UserID + "'";
               int res = objDUT.ExecuteSql(str);

                string redirectUrl = Request.QueryString["redirectUrl"];
                if (string.IsNullOrEmpty(redirectUrl))
                {
                   
                    FormsAuthentication.SetAuthCookie(U, false);
                    Response.Redirect("~/SP/Default.aspx", false);

                }
                else
                {
                    
                 Response.Redirect(redirectUrl, false);

                }
            }
            else
            {
                errorDiv.Style.Add("display", "");
                lblErrorText.Text = "<Strong>* Sorry </strong> ,  " + MSG.Show(MsgType.Login_failed);
            }

        }
        catch(Exception ex)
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