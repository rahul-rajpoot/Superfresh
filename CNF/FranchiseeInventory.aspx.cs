using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Drawing;
using System.Security;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls.WebParts;
using System.Text.RegularExpressions;
using System.Xml;
using System.Configuration;
public partial class HO_FranchiseeInventory : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    int i = 0, iD = 0, stid = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["CNF"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            imageexcel.Visible = false;
            txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));

            ddrop();
            Bindcategory();

            tblStateGrid.Visible = false;

        }
    }

    //**********************************************************productList******************************************************************//
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]

    public static List<string> getproductList(string prefixText, int count, string contextKey)
    {
        List<string> productnames = new List<string>();
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select top 20 pm.pid,pm.pcode,(pm.Pname+' |(MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp',pm.pname from product_master pm left outer join  category_product sm on pm.pid = sm.pid where    pm.pActive=1 and pm.pname like + '%'  + @SearchText + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0" && contextKey != null && contextKey != "-1")
                {
                    cmdText += "and sm.categoryid=@categoryid";
                    cmd.Parameters.AddWithValue("@categoryid", contextKey);
                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.mrp order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();

                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        //    productnames.Add(sdr["pcode"].ToString());
                        productnames.Add(AjaxControlToolkit.AutoCompleteExtender.CreateAutoCompleteItem(sdr["pnamemrp"].ToString(), sdr["pid"].ToString()));
                    }
                }
                conn.Close();
                return productnames;
            }
        }

    }

    protected void fetchfilter()
    {
        txttodate.Text = Session["todate"].ToString();
        txtfromdate.Text = Session["fromdate"].ToString();
        ddlbranch.SelectedValue = Session["BRID"].ToString();
        ddcategory.SelectedValue = Session["category"].ToString();

    }

    protected void ddrop()
    {
        ddlbranch.Items.Clear();
        string vendor = "select brid, brname= brname+'('+brcode+')' from branch_master where bractive=1 and isnull(franchisee,0)=1 and parentid='" + Session["CNF"].ToString() + "' order by brname";
        DataTable dt = objdut.GetDataTable(vendor);
        if (dt.Rows.Count > 0)
        {
            ddlbranch.DataSource = dt;
            ddlbranch.DataTextField = "brname";
            ddlbranch.DataValueField = "brid";
            ddlbranch.DataBind();
        }
        ddlbranch.Items.Insert(0, new ListItem("--- Franchisee ---", "0"));
    }
    protected void Bindcategory()
    {
        ddcategory.Items.Clear();
        string category = "select categoryid, categoryname from category where active=1 order by categoryname";
        DataTable dtc = objdut.GetDataTable(category);
        if (dtc.Rows.Count > 0)
        {
            ddcategory.DataSource = dtc;
            ddcategory.DataTextField = "categoryname";
            ddcategory.DataValueField = "categoryid";
            ddcategory.DataBind();
        }
        ddcategory.Items.Insert(0, new ListItem("-- Category --", "-1"));
    }
    protected string Getno()
    {
        ++i;
        return i.ToString();

    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    # region Execl



    #endregion

    protected void bindproductgrid()
    {

        Int64 pid = 0;
        DateTime todate = dateformat(txttodate.Text.Trim());
        todate = todate.AddDays(1);

        DataTable dt2 = new DataTable();
        if (ddlbranch.SelectedIndex > 0 && ddcategory.SelectedIndex > 0 && txtproductname1.Text.Trim() != "")
        {
            string[] str1;
            str1 = txtproductname1.Text.Split('|');
            pid = Convert.ToInt64(objdut.GetScalar("select pid from product_master where pactive = 1 and pname = '" + str1[0].ToString().Trim() + "'").ToString());
            dt2 = CurrentInventory.getInventory_databetween(Convert.ToInt64(ddlbranch.SelectedValue), pid, Convert.ToInt32(ddcategory.SelectedValue), dateformat(txtfromdate.Text.Trim()), todate);
        }
        else if (ddlbranch.SelectedIndex > 0 && ddcategory.SelectedIndex == 0 && txtproductname1.Text.Trim() != "")
        {
            string[] str1;
            str1 = txtproductname1.Text.Split('|');
            pid = Convert.ToInt64(objdut.GetScalar("select pid from product_master where pactive = 1 and pname = '" + str1[0].ToString().Trim() + "'").ToString());
            dt2 = CurrentInventory.getInventory_databetween(Convert.ToInt64(ddlbranch.SelectedValue), pid, 0, dateformat(txtfromdate.Text.Trim()), todate);
        }
        else if (ddlbranch.SelectedIndex > 0 && ddcategory.SelectedIndex == 0 && txtproductname1.Text.Trim() == "")
        {
            string[] str1;
            str1 = txtproductname1.Text.Split('|');

            dt2 = CurrentInventory.getInventory_databetween(Convert.ToInt64(ddlbranch.SelectedValue), 0, 0, dateformat(txtfromdate.Text.Trim()), todate);
        }
        if (dt2.Rows.Count > 0)
        {
            tblStateGrid.Visible = true;

            StateGrid.DataSource = dt2;
            StateGrid.DataBind();
            StateGrid.Visible = true;
            tblStateGrid.Visible = true;
            bindHead();
            imageexcel.Visible = true;
            gridview.DataSource = dt2;
            gridview.DataBind();


        }

        else
        {
            lblMsg.Text = "No Record Found !!";
            lblMsg.ForeColor = System.Drawing.Color.Red;
            StateGrid.Visible = false;
            imageexcel.Visible = false;
            gridview.DataSource = null;
            gridview.DataBind();
            tblStateGrid.Visible = false;
            // save.Visible = false;
        }
    }

    protected void bindHead()
    {
        lblStoreName.Text = ddlbranch.SelectedItem.ToString();
        lblfromdate.Text = txtfromdate.Text;
        lbltodate.Text = txttodate.Text;

    }

    protected void btnSearch_Click(object sender, ImageClickEventArgs e)
    {
        if (ddlbranch.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Franchisee !";
            ddlbranch.Focus();
            return;
        }
        else
        {
            Session["BRID"] = ddlbranch.SelectedValue;
        }
        if (RadioButtonList1.SelectedValue == "2")
        {
            if (txtfromdate.Text == "" || txttodate.Text == "")
            {
                lblMsg.Text = "Enter Date !";
                if (txtfromdate.Text == "")
                {
                    txtfromdate.Focus();
                }

                if (txttodate.Text == "")
                {
                    txttodate.Focus();
                }

                return;
            }
            else
            {

                Session["fromdate"] = txtfromdate.Text;
                Session["todate"] = txttodate.Text;

            }
            if (txtproductname1.Text.Trim() == "")
            {
                lblMsg.Text = "Select Product !";
                txtproductname1.Focus();
                return;
            }
            else
            {
                Session["Pname"] = txtproductname1.Text;
            }
            Session["Statementdata"] = "statement";
            Response.Redirect("FranchiseeStatement.aspx");
        }
        else
        {
            bindproductgrid();
        }

    }

    protected void Button1_onclick(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("franchiseeInventry.aspx");
    }
    protected void RadioButtonList1_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (RadioButtonList1.SelectedValue == "2")
        {
            trdate.Visible = true;
            spanstaratcategory.Visible = true;
            spanstaratproduct.Visible = true;
        }
        else
        {
            trdate.Visible = true;
            spanstaratcategory.Visible = true;
            spanstaratproduct.Visible = true;
        }
    }
    protected void imageexcel_Click1(object sender, ImageClickEventArgs e)
    {
        if (gridview.Rows.Count > 0)
        {
            string filename = ddlbranch.SelectedItem.Text + "_Inventry.xls";
            GridViewExportUtil.Export(filename, gridview);
        }
        else
        {
            lblMsg.Text = "No Record found To Export";

        }
    }


    protected void gridview_RowDataBound1(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {
            Label lblStoreNameG = (Label)e.Row.FindControl("lblStoreNameG");
            Label lblfromdateG = (Label)e.Row.FindControl("lblfromdateG");
            Label lbltodateG = (Label)e.Row.FindControl("lbltodateG");
            lblStoreNameG.Text = lblStoreName.Text;
            lblfromdateG.Text = lblfromdate.Text;
            lbltodateG.Text = lbltodate.Text;

        }

    }
}