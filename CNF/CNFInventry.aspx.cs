using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.UI.HtmlControls;

public partial class HO_CNFInventry : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        string url = Request.Url.ToString();
        if (Session["CNF"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            BindCNFList();
            bindcategory();
            //BindsInventoryGrid();

        }
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void bindHead()
    {
        lblStoreName.Text = ddlcnf.SelectedItem.ToString();
        lblfromdate.Text = txtfromdate.Text;
        lbltodate.Text = txttodate.Text;
    }
    protected void BindCNFList()
    {
        ddlcnf.Items.Clear();
        DataTable dt_mall = objDUT.GetDataTable("select brid,brname=brname+'('+brcode+')' from branch_master where bractive=1 and brid="+Session["CNF"]+"");
        if (dt_mall.Rows.Count > 0)
        {
            ddlcnf.DataSource = dt_mall;
            ddlcnf.DataTextField = "brname";
            ddlcnf.DataValueField = "brid";
            ddlcnf.DataBind();
        }
        ddlcnf.Items.Insert(0, new ListItem("---- C&F ----", "0"));
        ddlcnf.SelectedValue = Session["CNF"].ToString();
        dt_mall.Dispose();
    }
    protected void bindcategory()
    {
        ddcategory.Items.Clear();
        string category = "";
        if (ddlcnf.SelectedIndex > 0)
        {
            category = "select distinct c.categoryid, c.categoryname from category c, product_master p, Store_Inventory_master sim,category_product cp where sim.pid=p.pid and cp.pid=p.pid and cp.categoryid=c.categoryid and sim.brid=" + ddlcnf.SelectedValue + "  order by c.categoryname";
        }
        else
        {
            category = "select categoryid, categoryname from category where active=1 and parentid>0  order by categoryname";
        }

        DataTable dtc = objDUT.GetDataTable(category);
        if (dtc.Rows.Count > 0)
        {
            ddcategory.DataSource = dtc;
            ddcategory.DataTextField = "categoryname";
            ddcategory.DataValueField = "categoryid";
            ddcategory.DataBind();

        }
        ddcategory.Items.Insert(0, new ListItem("--- Category ---", "-1"));
    }

    protected void BindsInventoryGrid()
    {
        DateTime FromDate, Todate ;
        if (txtfromdate.Text != "")
            FromDate = dateformat(txtfromdate.Text);
        else
            FromDate = dateformat("01-01-1990");
        if (txttodate.Text != "")
            Todate = dateformat(txttodate.Text);
        else
            Todate = dateformat("01-01-1990");
        Int64 pid = 0;

        DataTable dt2 = new DataTable();
        if (ddlcnf.SelectedIndex > 0 && ddcategory.SelectedIndex > 0 && txtproductname.Text.Trim() != "")
        {
            string[] str1;
            str1 = txtproductname.Text.Split('|');
            pid = Convert.ToInt64(objDUT.GetScalar("select pid from product_master where pactive = 1 and pname = '" + str1[0].ToString().Trim() + "'").ToString());
            dt2 = CurrentInventory.getInventory_DateBetween(Convert.ToInt32(ddlcnf.SelectedValue), pid,Convert.ToInt32(ddcategory.SelectedValue), FromDate, Todate);
        }
        else if (ddlcnf.SelectedIndex > 0 && ddcategory.SelectedIndex == 0 && txtproductname.Text.Trim() != "")
        {
            string[] str1;
            str1 = txtproductname.Text.Split('|');
            pid = Convert.ToInt64(objDUT.GetScalar("select pid from product_master where pactive = 1 and pname = '" + str1[0].ToString().Trim() + "'").ToString());
            dt2 = CurrentInventory.getInventory_DateBetween(Convert.ToInt32(ddlcnf.SelectedValue), pid, 0, FromDate, Todate);
        }
        else if (ddlcnf.SelectedIndex > 0 && ddcategory.SelectedIndex == 0 && txtproductname.Text.Trim() == "")
        {
            string[] str1;
            str1 = txtproductname.Text.Split('|');

            dt2 = CurrentInventory.getInventory_DateBetween(Convert.ToInt32(ddlcnf.SelectedValue), 0, 0, FromDate, Todate);
        }
        if (dt2.Rows.Count > 0)
        {
            

            StateGrid.DataSource = dt2;
            StateGrid.DataBind();
            StateGrid.Visible = true;
            GV1.DataSource = dt2;
            GV1.DataBind();

        }

        else
        {
            lblresult.Text = "No Record Found !!";
            lblresult.ForeColor = System.Drawing.Color.Red;
            StateGrid.Visible = false;
            
            // save.Visible = false;
        }
        dt2.Dispose();
    }
    protected void btnSearch_Click(object sender, ImageClickEventArgs e)
    {
        BindsInventoryGrid();
    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        if (GV1.Rows.Count > 0)
        {
            string filename = ddlcnf.SelectedItem.Text + "_Inventry.xls";
            GridViewExportUtil.Export(filename, GV1);
        }
        else
        {
         //   lblMsg.Text = "No Record found To Export";

        }

    }
    protected void RadioButtonList1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}