using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class BOA_SaleVoucher : System.Web.UI.Page
{
    DataUtility objDut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        BindCompany();
        BindsCategory();
    }
    protected void BindCompany()
    {
        ddlcompany.Items.Clear();
        DataTable dt_Catlog = objDut.GetDataTable("select catalogid,catalogname from catalog where active=1 order by catalogname");
        if (dt_Catlog.Rows.Count > 0)
        {
            ddlcompany.DataSource = dt_Catlog;
            ddlcompany.DataTextField = "catalogname";
            ddlcompany.DataValueField = "catalogid";
            ddlcompany.DataBind();
        }
        ddlcompany.Items.Insert(0, new ListItem("---- Company ----", "0"));
    }
    protected void BindsCategory()
    {
        ddlcategory.Items.Clear();
        DataTable dt_Cat = objDut.GetDataTable("select categoryid,categoryname from category where active=1 order by categoryname");
        if (dt_Cat.Rows.Count > 0)
        {
            ddlcategory.DataSource = dt_Cat;
            ddlcategory.DataTextField = "categoryname";
            ddlcategory.DataValueField = "categoryid";
            ddlcategory.DataBind();
        }
        ddlcategory.Items.Insert(0, new ListItem("---- Category ----", "0"));
    }
}