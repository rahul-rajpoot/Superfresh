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
using System.Data.SqlClient;

public partial class RO_ChangePass : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    
    SqlCommand cmd;
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    string oldpass = string.Empty, newpass = string.Empty, url=string.Empty;
   
    protected void Page_Load(object sender, EventArgs e)
    {
       // this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        
        url = Request.Url.ToString();
        if (Session["BFID"] == null)
        {
            Response.Redirect("~/login.aspx?redirectUrl=" + url);
        }

       
    }
    protected void OkButton_Click(object sender, EventArgs e)
    {
        //Session["pwd"] = TextBox2.Text.ToString();
        //String oldpass = objDUT.GetScalar("Select count(Password) From member_Login where loginid='" + Session["Loginid"].ToString() + "' and Password='" + Session["pwd"].ToString() + "'").ToString();
        //int count = Convert.ToInt16(objDUT.GetScalar("Select count(Password) From tblUser where username='" + Session["username"].ToString() + "' and Password='" + txtoldpass.Text.Trim() + "'").ToString());
        int count = Convert.ToInt16(objDUT.GetScalar("Select count(Password) From branch_master where BRCODE='" + Session["username"].ToString() + "' and Password='" + txtoldpass.Text.Trim() + "'").ToString());
       
        if (count > 0)
        {
            cmd = new SqlCommand();
            cmd.CommandText = "Update branch_master Set Password='" + txtnewpass.Text.Trim() + "' where BRCODE='" + Session["username"].ToString() + "'";
            try
            {
                cmd.Connection = con;
                con.Open();
                newpass = cmd.ExecuteNonQuery().ToString();
            }
            catch (Exception ex)
            {
                Response.Redirect(@"~/errorpage.aspx?.err=" + Server.UrlEncode(ex.Message) + "&.src=" + Server.UrlEncode(ex.Source));
            }
            finally
            {
                con.Close();
            }
            if (newpass == "1")
            {
                //Label2.Text = "";
                Label1.Text = "Password Changed Successfuly";

            }
        }
        else
        {
            //Label2.Visible = true;
            Label1.Text = "Old Password Is Not Correct";
            Label1.ForeColor = System.Drawing.Color.Red;

        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
       // Response.Redirect("default.aspx");
    }
   
}
