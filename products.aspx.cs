using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class services : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    string a = "1";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                a = Request.QueryString[0];
            }
            else
            {
                a = "0";
            }
            if (Session["checkid"] == null)
            {
                Session["checkid"] = objDUT.GetScalar("select (isnull(max(checkmanid),1)+1) from Pcartdetail");
            }
            DataTable dt = objDUT.GetDataTable("select Categoryid, categoryname from category where active=1 order by Categoryid desc");
            repMenu.DataSource = dt;
            repMenu.DataBind();
            if (a == "0")
            {
                lblCatName.Text = "All";
            }
            else
            {

                lblCatName.Text = objDUT.GetScalar("select categoryname from category where Categoryid='" + a + "' order by Categoryid desc").ToString();
            }
        }
    }

    public string GetQueryString1()
    {
        string s;
        try
        {
            if (Request.QueryString.Count > 1)
                s = Request.QueryString["Filter"].ToString();
            else
                s = "None";
        }
        catch
        {
            s = "None";
        }
        return s;
    }

    public string GetQueryString()
    {
        string s;
        if (Request.QueryString.Count > 0)
            s = Request.QueryString[0].ToString();
        else
            s = "0";
        return s;
    }
}