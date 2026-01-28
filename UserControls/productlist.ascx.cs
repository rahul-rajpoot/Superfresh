using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.Security;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class UserControls_productlist : System.Web.UI.UserControl
{
    SqlCommand cmd = new SqlCommand();

    DataUtility objdut = new DataUtility();
    TreeNode tn = new TreeNode();

    string str;
    int i;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillcategory();
           

        }
    }
    protected void main_search_button_Click(object sender, ImageClickEventArgs e)
    {
        Session["search"] = txtSearch.Text.ToString();
        Session["category"] = ddlcategory.SelectedValue;
        Response.Redirect("SearchResult.aspx?catl=0&catid=0&scatid=0");
    }

    protected void fillcategory()
    {
        string str = "select  categoryid,categoryname,* from category where active=1";
        DataTable dt = objdut.GetDataTable(str);
        if (dt.Rows.Count > 0)
        {
            ddlcategory.DataTextField = "categoryname";
            ddlcategory.DataValueField = "categoryid";
            ddlcategory.DataSource = dt;
            ddlcategory.DataBind();
            ListItem li = new ListItem("--Select Category--", "0");
            ddlcategory.Items.Insert(0, li);


        }
    }

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> getproductlist(string prefixText)
    {
        DataUtility objdut1 = new DataUtility();
        List<string> productname = new List<string>();
        SqlDataReader dr = objdut1.GetDataReader("select pname from product_master where pname like '%" + prefixText + "%'");
        if (dr.HasRows)
        {

            while (dr.Read())
            {
                productname.Add(dr["pname"].ToString());
            }
        }
        else
        {
            productname.Add("Selected product is not exist");
        }
        return productname;
    }
}