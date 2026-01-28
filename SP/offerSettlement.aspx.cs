using System;
using System.Data;
public partial class SP_offerSettlement : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["BFID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
    }

    protected void btFetch_Click(object sender, EventArgs e)
    {
        DataTable dt = objDUT.GetDataTable("select Loginid, fname, lname, mobile from member_master where loginid='" + txtUsername.Text.Trim() + "'");
        if (dt.Rows.Count > 0)
        {
            lblName.Text = dt.Rows[0]["fname"].ToString() + " " + dt.Rows[0]["lname"].ToString();
            lblMobile.Text = dt.Rows[0]["Mobile"].ToString();
        }
        else {
            lblMsg.Text = "Invalid Username";
        }
    }
}