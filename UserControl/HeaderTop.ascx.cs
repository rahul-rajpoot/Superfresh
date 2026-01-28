using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class UserControl_HeaderTop : System.Web.UI.UserControl
{
    public string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRoot1"];
    public string webLocalRoot = System.Configuration.ConfigurationManager.AppSettings["webLocalRoot"];

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btn_ServerClick(object sender, EventArgs e)
    {

        try
        {
           
            //Check_login(username.Value, password.Value);
        }
        catch(Exception excep)
        {
            //Check_login(username.Value, password.Value);
        }
    }

    //protected void Check_login(string U, string P)
    //{
    //    try
    //    {
    //        Query = "Select L.Regno , L.Password, L.loginid ,L.memcode, L.RandomID ,L.ePassword ,L.lastlogin ,L.Rlevel  From member_Login L, Member_master M  where M.regno=L.regno and (L.loginid=@loginid or M.randomid=@loginid) and L.Password=@password and M.active=1 and isnull(isblocked,0)=1 ";
    //        cmd = new SqlCommand();
    //        cmd.Connection = con;
    //        cmd.CommandText = Query;
    //        cmd.Parameters.AddWithValue("@loginid", U);
    //        cmd.Parameters.AddWithValue("@password", P);
    //        con.Open();
    //        sdr = cmd.ExecuteReader();
    //        if(sdr.HasRows)
    //        {
    //            while(sdr.Read())
    //            {
    //                MemberUser member = new MemberUser();
    //                Session["RLevel"] = sdr["Rlevel"].ToString();
    //                Session["MaxReg"] = sdr["Regno"].ToString();
    //                Session["Mloginid"] = sdr["loginid"].ToString();
    //                Session["lastlogin"] = sdr["lastlogin"].ToString();
    //                cPass = sdr["Password"].ToString();

    //                member.lastLogin = sdr["lastlogin"].ToString();
    //                member.RandomID = sdr["randomID"].ToString();
    //                member.MemCode = sdr["memcode"].ToString();
    //                member.Regno = Convert.ToInt64(Session["MaxReg"].ToString());
    //                member.UserName = Session["Mloginid"].ToString();

    //                Session["member"] = member;
    //                HttpContext.Current.Session["sa"] = Session["MaxReg"];

    //                //(Session["member"] as MemberUser).[accessMember];

    //            }

    //            if(cPass == P)
    //            {
    //                string str = "update member_login set lastlogin = '" + IndianTime.GetIndianTime() + "' where regno='" + Session["MaxReg"].ToString() + "'";
    //                // Save Values in Cookie 
    //                CookiesCreate();
    //                //-------- Get Company details
    //                int res = objDUT.ExecuteSql(str);
    //                string redirectUrl = Request.QueryString["redirectUrl"];
    //                if(string.IsNullOrEmpty(redirectUrl))
    //                {
    //                    /*SqlConnection sqlConnection1 = new SqlConnection(@"Server=216.245.211.114,1232;database=alps_bpay;uid=alps_bpay;pwd=Bpay0987%$#;");
    //                    SqlCommand cmd1 = new SqlCommand();
    //                    Int32 rowsAffected;
    //                    cmd1.CommandText = "usp_autoPayout";
    //                    cmd1.CommandType = CommandType.StoredProcedure;
    //                    cmd1.Connection = sqlConnection1;
    //                    sqlConnection1.Open();
    //                    rowsAffected = cmd1.ExecuteNonQuery();
    //                    sqlConnection1.Close();*/
    //                    FormsAuthentication.SetAuthCookie(U, false);
    //                    Response.Redirect("~/BOM/Default.aspx", false);
    //                }
    //                else
    //                {

    //                    Response.Redirect(redirectUrl, false);

    //                }
    //            }
    //            else
    //            {
    //                errorDiv.Style.Add("display", "");
    //                lblErrorText.Text = "<Strong>* Sorry </strong> , Wrong User Name or Password !!";
    //            }
    //        }
    //        else
    //        {
    //            errorDiv.Style.Add("display", "");
    //            lblErrorText.Text = "<Strong>* Sorry </strong> , Wrong User Name or Password !!";
    //        }

    //    }
    //    catch(Exception ex)
    //    {
    //        errorDiv.Style.Add("display", "");
    //        lblErrorText.Text = ex.Message;
    //    }

    //}
}