using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using AdminCurrency;

public partial class Login : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;
    string userN, pass;
    SqlCommand cmd = new SqlCommand();
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlDataReader sdr;
    string Query, cPass = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        string logo_img = (String)objDUT.GetScalar("select com_logo from company_setting where compid=1");
        logo.ImageUrl = logo_img;
        Image1.ImageUrl = logo_img;
        string currency_masID = Convert.ToInt32(objDUT.GetScalar("Select Default_Value from Company_settings where comid=32")).ToString();
        string CountryID = Convert.ToInt32(objDUT.GetScalar("Select Default_Value from Company_settings where comid=31")).ToString();
        Session["CurrencySymbol"] ="R"; // AdminCurrencySettings.GetSymbol(currency_masID);
        Session["CurrencyCode"] = "R";//AdminCurrencySettings.GetCurrencyCode(currency_masID);
        Session["CurrencyRate"] = "1.00";//AdminCurrencySettings.GetRate(CountryID);
        HttpContext.Current.Session.Add("CurrencySymbol_Context", Session["CurrencySymbol"]);
        HttpContext.Current.Session.Add("CurrencyRate_Context", Session["CurrencyRate"]);
        try
        {
            string ss = Request.Cookies["Userregnocook"].Value;
            //if (Request.Cookies["Userregnocook"].Value == null || Request.Cookies["Userregnocook"].Value == "" || Request.Cookies["Userregnocook"].Value.Trim().Length <= 0 || Request.Cookies["Userregnocook"].Value == "")
            //{

            //}
            //else
            //{
            //    Server.Transfer("Logged.aspx");
            //}

            if (Request.QueryString.Count > 0)
            {
                if (Request.QueryString.GetKey(0).ToLower() == "pid")
                {
                    Session["PID"] = Request.QueryString[0];
                }
            }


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
        }
        catch (Exception exc)
        {

        }

    }
    protected void Check_login(string U, string P)
    {
        try
        {
            Query = "Select L.Regno , L.Password, L.loginid ,L.memcode, L.RandomID ,L.ePassword ,L.lastlogin ,L.Rlevel  From member_Login L, Member_master M  where M.regno=L.regno and (L.loginid=@loginid or M.randomid=@loginid) and L.Password=@password and M.active=1 and isnull(isblocked,0)=1 ";
            cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = Query;
            cmd.Parameters.AddWithValue("@loginid", U);
            cmd.Parameters.AddWithValue("@password", P);
            con.Open();
            sdr = cmd.ExecuteReader();
            if (sdr.HasRows)
            {
                while (sdr.Read())
                {
                    MemberUser member = new MemberUser();
                    Session["RLevel"] = sdr["Rlevel"].ToString();
                    Session["MaxReg"] = sdr["Regno"].ToString();
                    Session["Mloginid"] = sdr["loginid"].ToString();
                    Session["lastlogin"] = sdr["lastlogin"].ToString();
                    cPass = sdr["Password"].ToString();

                    member.lastLogin = sdr["lastlogin"].ToString();
                    member.RandomID = sdr["randomID"].ToString();
                    member.MemCode = sdr["memcode"].ToString();
                    member.Regno = Convert.ToInt64(Session["MaxReg"].ToString());
                    member.UserName = Session["Mloginid"].ToString();

                    Session["member"] = member;
                    HttpContext.Current.Session["sa"] = Session["MaxReg"];

                    //(Session["member"] as MemberUser).[accessMember];

                }

                if (cPass == P)
                {
                    string str = "update member_login set lastlogin = getdate() where regno='" + Session["MaxReg"].ToString() + "'";
                    // Save Values in Cookie 
                    CookiesCreate();
                    //-------- Get Company details
                    int res = objDUT.ExecuteSql(str);
                    string redirectUrl = Request.QueryString["redirectUrl"];
                    if (string.IsNullOrEmpty(redirectUrl))
                    {
                        /*SqlConnection sqlConnection1 = new SqlConnection(@"Server=216.245.211.114,1232;database=alps_bpay;uid=alps_bpay;pwd=Bpay0987%$#;");
                        SqlCommand cmd1 = new SqlCommand();
                        Int32 rowsAffected;
                        cmd1.CommandText = "usp_autoPayout";
                        cmd1.CommandType = CommandType.StoredProcedure;
                        cmd1.Connection = sqlConnection1;
                        sqlConnection1.Open();
                        rowsAffected = cmd1.ExecuteNonQuery();
                        sqlConnection1.Close();*/
                        FormsAuthentication.SetAuthCookie(U, false);
                        if (Session["PID"] == null)
                            Response.Redirect("~/BOM/Default.aspx", false);
                        else
                        {
                            string cid = objDUT.GetScalar("select categoryid from product_master where PID='" + Session["PID"].ToString() + "'").ToString();
                            string p = "cid=" + cid + "&id=" + Session["PID"].ToString() + "";
                            Response.Redirect("~/BOM/ProductSell.aspx?" + p);
                        }

                    }
                    else
                    {
                        if (Session["PID"] == null)
                            Response.Redirect(redirectUrl, false);
                        else
                        {
                            string cid = objDUT.GetScalar("select categoryid from product_master where PID='" + Session["PID"].ToString() + "'").ToString();
                            string p = "cid=" + cid + "&id=" + Session["PID"].ToString() + "";
                            Response.Redirect("~/BOM/ProductSell.aspx?" + p);
                        }
                        

                    }
                }
                else
                {
                    errorDiv.Style.Add("display", "");
                    lblErrorText.Text = "<Strong>* Sorry </strong> , Wrong User Name or Password !!";
                }
            }
            else
            {
                errorDiv.Style.Add("display", "");
                lblErrorText.Text = "<Strong>* Sorry </strong> , Wrong User Name or Password !!";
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
            //string pass = "";
            //if (Request.Cookies.Count > 2)
            //{
            //    if (Request.Cookies["UserName"].Value == "" )
            //    {
            //        pass = password.Value;
            //    }
            //    else
            //    {
            //        pass = Request.Cookies["UserName"].Value;
            //    }
            //}
            //else
            //{
            //    pass = password.Value;
            //}
            //if (username.Value.Trim().Length <= 0)
            //{
            //    errorDiv.Style.Add("display", "");
            //    lblErrorText.Text = "<Strong> * </strong> Plesase Enter Username. !!";
            //    return;
            //}
            //if (pass.Trim().Length <= 0)
            //{
            //    errorDiv.Style.Add("display", "");
            //    lblErrorText.Text = "<Strong> * </strong>Plesase Enter Password. !!";
            //    return;
            //}
            //Check_login(username.Value, pass);
            Check_login(username.Value, password.Value);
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
            Response.Cookies["Password"].Value = password.Value.Trim();
            Response.Cookies["UserName"].Expires = DateTime.Now.AddDays(30);
            Response.Cookies["Password"].Expires = DateTime.Now.AddDays(30);

        }
        else
        {
            Response.Cookies["UserName"].Expires = DateTime.Now.AddDays(-1);
            Response.Cookies["Password"].Expires = DateTime.Now.AddDays(-1);

        }

    }
    protected void register_ServerClick(object sender, EventArgs e)
    {
        Response.Redirect("~/JoinMember.aspx");
    }
}