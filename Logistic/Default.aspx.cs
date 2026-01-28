using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Security;
using System.Globalization;

public partial class Admin_Default : System.Web.UI.Page
{
    DataUtility objut = new DataUtility();
    SqlCommand cmd = new SqlCommand();
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlDataReader sdr;
    string Query;
    string userid, pass, lType;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FailureText.Text = "";
            Session.Clear();
            Session.Abandon();
            UserName.Focus();
        }
    }
    private void LoginCheck(string uid, string pas, string lType1)
    {
        User user = new User();
        UserManager objUserManager = new UserManager();
        user = objUserManager.GetUserDetails(uid, pas);
        Session["User"] = user;

        if (user != null)
        {

            RemoveSessions();
            CultureInfo info = new CultureInfo("en-US");
            if (ddStoreType.Value.Trim() != user.AssociatedToID.ToString())
            {
                FailureText.Text = "Invalid username or password !";
                return;
              
            }
    
            Session["RoleID"] = user.RoleID.ToString();
            Session["AssTO"] = user.AssociatedToID.ToString();
            Session["username"] = user.UserName;
            Session["Admin"] = "1";
            Session["Currency"] = info.ToString();
            Session["UserID"] = user.UserID.ToString();
            string str = "update tblUser set LastLogOn = '" + IndianTime.GetIndianTime() + "' where userID='" + user.EID + "'";
            int res = objut.ExecuteSql(str);

            string redirectUrl = Request.QueryString["redirectUrl"];

            if (string.IsNullOrEmpty(redirectUrl))
            {
                FormsAuthentication.SetAuthCookie(uid, false);
                if (Session["AssTO"].ToString() == "103")
                {
                    Session["LOGID"] = user.UserID.ToString();//Use for Ware house
                    Session["type"] = 0;
                    Response.Redirect("~/BOL/Default.aspx", false);
                }
                 
               else
               {
                   RemoveSessions();
                   FailureText.Text = "Invalid username or password !";
               }
            }
            else
            {
               
                Response.Redirect(redirectUrl, false);
            }
        }
        else
        {
            FailureText.Text = "Invalid username or password !";
        }
    }

    protected void RemoveSessions()
    {
        Session.Remove("RLevel");
        Session.Remove("MaxReg");
        Session.Remove("kid");
        Session.Remove("loginid");
        Session.Remove("regDate");
        Session.Remove("LLogin");
        Session.Remove("lastIP");
        Session.Remove("username");
        Session.Remove("ADID");
        Session.Remove("RootNode");
        Session.Remove("Currency");
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        if (ddStoreType.Value == "-1")
        {
            ddStoreType.Focus();
            FailureText.Text = "Store Type !";
            return;
        }
        UserName.Focus();
        LoginCheck(UserName.Value.Trim(), Password.Value.Trim(), lType);
    }
}