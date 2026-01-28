using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_trPassword : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    String queryStrValue = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                if (Session["MaxReg"] != null)
                {
                    queryStrValue = Request.QueryString[0];
                    if (queryStrValue == "EB")
                    {
                        lblSrHead.Text = "Transaction Password";
                        lblTrHead.Text = "Transaction Password";
                    }
                    else if (queryStrValue == "ER")
                    {
                        lblSrHead.Text = "Transaction Password";
                        lblTrHead.Text = "Transaction Password";
                    }
                    else if (queryStrValue == "CW")
                    {
                        lblSrHead.Text = "Transaction Password";
                        lblTrHead.Text = "Transaction Password";
                    }
                    else {
                        Response.Redirect("Default.aspx");
                    }

                }
                else
                {
                    Response.Redirect("Login.aspx");
                }
            }
            else
            {
                Response.Redirect("Default.aspx");
            }

        }
    }
    protected void cc_Click(object o, EventArgs e)
    {
        Response.Write("ssssssss");
    }
}