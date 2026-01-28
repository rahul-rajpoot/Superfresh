using AjaxControlToolkit.HTMLEditor.ToolbarButton;
using System;
using System.Activities.Expressions;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_LoginA : System.Web.UI.Page
{
    string u=string.Empty, p=string.Empty;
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
        if (Session["autoLogin"] != null)
        {
    
            u = Session["autoLoginU"].ToString();
            p = Session["autoLoginP"].ToString();

            Check_login(u, p);
        }
        else
        {
            Response.Redirect("Login.aspx");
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
                    
                    //-------- Get Company details
                    int res = objDUT.ExecuteSql(str);
                    string redirectUrl = Request.QueryString["redirectUrl"];
                    Response.Redirect("~/BOM/Default.aspx", false);

                }
                else
                {
                    Response.Redirect("Login.aspx");
                }
            }
            else
            {
                Response.Redirect("Login.aspx");
            }

        }
        catch (Exception ex)
        {
            Response.Redirect("Login.aspx");
        }

    }
}