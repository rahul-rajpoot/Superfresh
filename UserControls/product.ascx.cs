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

public partial class UserControls_product : System.Web.UI.UserControl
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
            str = "select top 6 pm.pid, pm.pname, pm.pcode,pm.mrp, pm.dp,pm.pdesc, isnull(pf.imgurl,'N/A') as imgurl from product_master pm left outer join productimage_master pf on pm.pid = pf.pid where pm.pid>0 and pf.defaultimg=1 and pm.companyapproved = 1 order by pm.pid desc";

            DataTable dtt = objdut.GetDataTable(str);
            if (dtt.Rows.Count > 0)
            {

                DataList1.DataSource = dtt;
                DataList1.DataBind();

                //DataList2.DataSource = dtt;
                //DataList2.DataBind();
            }
        }
    }

    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {
        if (e.CommandName == "detail")
        {
            int pid = Convert.ToInt32(e.CommandArgument);
            Response.Redirect("productdetail.aspx?id=" + pid);

        }

        else
        {
            HiddenField hfpid = (HiddenField)e.Item.FindControl("hfpid");

            Response.Redirect("cart.aspx?id=" + hfpid.Value + "");

        }
    }

    protected void DataList1_ItemDataBound1(object sender, DataListItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            //Label lblcurrency = e.Item.FindControl("lblcurrency") as Label;
            Label lblcurrency1 = e.Item.FindControl("lbcurrency1") as Label;
            Label lblpname = e.Item.FindControl("lblpname") as Label;
            HiddenField hfpid = e.Item.FindControl("hfpid") as HiddenField;
            ViewState["hfpid"] = hfpid.Value;
            AjaxControlToolkit.Rating rtng = (AjaxControlToolkit.Rating)e.Item.FindControl("ratingControl");
            DataTable dtt = objdut.GetDataTable("select * from product_master where pid = " + hfpid.Value + "");

            if (dtt.Rows.Count > 0)
            {

                lblpname.Text = dtt.Rows[0]["pname"].ToString();
            }
            if (Session["currency"] != null)
            {
                //lblcurrency.Text = Session["currency"].ToString();
                lblcurrency1.Text = Session["currency"].ToString();
            }
            else
            {
                Session["currency"] = objdut.GetScalar("select currency from company_setting").ToString();
                //lblcurrency.Text = Session["currency"].ToString();
                lblcurrency1.Text = Session["currency"].ToString();

            }
        }
    }

    protected void imgaddtocart_Click1(object sender, EventArgs e)
    {
        Response.Redirect("cart.aspx?id=" + ViewState["hfpid"].ToString() + "");
    }
}