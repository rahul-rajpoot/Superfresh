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


public partial class HO_BranchInventry : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    DataTable dt = new DataTable();
    int i = 0, iD = 0, stid = 0;


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["BFID"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (Session["BFID"].ToString() != "0")
            {

                this.ViewState["ps"] = 20;
                this.ViewState["_CurrentPage"] = 1;
                this.ViewState["_asc"] = " ASC";
                this.ViewState["psD"] = 20;
                this.ViewState["_CurrentPageD"] = 1;
                this.ViewState["_ascD"] = " ASC";
                txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
                txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
                tblStateGrid.Visible = false;
                //string query = "select tu.username,v.vid,v.vname,po.poGeneratedDate,po.poid, po.ponumber,po.remark,po.podate,Amount=isnull(po.GrantAmount,0), Quantity=isnull(po.Qty,0),sstatus=case when POstatus=0 then 'New Order' else osm.sstatus end,(wh.brname+'  ('+ wh.brcode +') ') as 'brname', osm.colorCode from  purchase_order po left outer join orderstatus_master osm on po.postatus=osm.id, vendor_master v,tbluser tu, branch_master wh where po.vid=v.vid and tu.userid=po.Generatedby and wh.brid=po.transferto and isnull(po.reqid,0)=0 and po.transferfrom=0 order by po.poid desc";
                //ViewState["query"] = query;
                bindcategory();
                ddrop();
              //  showDetails();
                imageexcel.Visible = true;
                //bindgrid1();
            }
        }
    }




    //****************************************ProductList**************************************************************//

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

   protected void ddrop()
    {

        ddlbranch.Items.Clear();
        string vendor = "select brid, brname=brname+ '('+brcode+')' from branch_master where bractive=1 and isnull(franchisee,0)<>2 order by brname";


        DataTable dt = objdut.GetDataTable(vendor);
        if (dt.Rows.Count > 0)
        {
            ddlbranch.DataSource = dt;
            ddlbranch.DataTextField = "brname";
            ddlbranch.DataValueField = "brid";
            ddlbranch.DataBind();
        }

        ddlbranch.Items.Insert(0, new ListItem("-- Branch --", "0"));
        ddlbranch.SelectedValue = Session["BFID"].ToString();
        ddlbranch.Enabled = false;

    }
   protected DateTime dateformat(string str)
   {
       string[] str1;
       str1 = str.Split('-', '/');
       return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
   }

    protected void bindcategory()
    {
        ddlcategory1.Items.Clear();
        string strp = "select categoryid,categoryname from category where active=1 order by categoryName";
        DataTable dttp = objdut.GetDataTable(strp);
        if (dttp.Rows.Count > 0)
        {

            ddlcategory1.DataSource = dttp;
            ddlcategory1.DataValueField = "categoryid";
            ddlcategory1.DataTextField = "categoryname";
            ddlcategory1.DataBind();
            txtproductname1.Text = "";
        }

        ddlcategory1.Items.Insert(0, new ListItem("--- Category ---", "-1"));

    }


    # region Execl


    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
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

    #endregion


    protected void btnSearch_Click(object sender, ImageClickEventArgs e)
    {
        if (ddlbranch.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Branch !";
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
            Response.Redirect("BranchStatement.aspx");
        }
        else
        {
            bindproductgrid();
        }
    }

    protected void showDetails()
    {

        //foreach (GridViewRow ri in GridView2.Rows)
        //{
        //    Label lblwarehouse = (Label)ri.FindControl("lblwarehouse");
        //    Label Label3 = (Label)ri.FindControl("Label3");
        //    Label Label4 = (Label)ri.FindControl("Label4");
        //    Label Lbladdress = (Label)ri.FindControl("Lbladdress");
        //    Label lbloffer = (Label)ri.FindControl("lbloffer");
        //    Label lblpid = (Label)ri.FindControl("lblpid");
        //    Label lblVCost = (Label)ri.FindControl("lblVCost");
        //    Label Label1 = (Label)ri.FindControl("Label1");
        //    Label Label2 = (Label)ri.FindControl("Label2");
        //    Label lblCommision = (Label)ri.FindControl("lblCommision");

        //}

    }


    protected void Button1_onclick(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("MyInventry.aspx");
    }
    protected void RadioButtonList1_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (RadioButtonList1.SelectedValue == "2")
        {
            trdate.Visible = true;
            spanstaratcategory.Visible = true;

        }
        else
        {
            trdate.Visible = false;
            spanstaratcategory.Visible = false;

        }
    }

   
    static DataTable ConvertListToDataTable(List<string[]> list)
    {
        // New table.
        DataTable table = new DataTable();

        // Get max columns.
        int columns = 0;
        foreach (var array in list)
        {
            if (array.Length > columns)
            {
                columns = array.Length;
            }
        }

        // Add columns.
        for (int i = 0; i < columns; i++)
        {
            table.Columns.Add();
        }

        // Add rows.
        foreach (var array in list)
        {
            table.Rows.Add(array);
        }

        return table;
    }


    int j;
    protected string Getno()
    {
        ++j;
        return j.ToString();
    }
    protected void GridView2_PageIndexChanged(object sender, EventArgs e)
    {

    }
    //protected void GridView2_PageIndexChanging(object sender, GridViewPageEventArgs e)
    //{
    //    GridView2.PageIndex = e.NewPageIndex;
    //    bindproductgrid();
    //}
    protected void bindproductgrid()
    {
         
        Int64 pid = 0;

        DataTable dt2 = new DataTable();
        if (ddlbranch.SelectedIndex > 0 && ddlcategory1.SelectedIndex > 0 && txtproductname1.Text.Trim() != "")
        {
            string[] str1;
            str1 = txtproductname1.Text.Split('|');
            pid = Convert.ToInt64(objdut.GetScalar("select pid from product_master where pactive = 1 and pname = '" + str1[0].ToString().Trim() + "'").ToString());



            dt2 = getSellerData.GetInventoryDT(str1[0].ToString(), txtfromdate.Text, txttodate.Text, ddlbranch.SelectedValue); //getSellerData.GetInventory(Convert.ToInt64(ddlbranch.SelectedValue), pid, Convert.ToInt32(ddlcategory1.SelectedValue), dateformat(txtfromdate.Text.Trim()), dateformat(txttodate.Text.Trim()));
        }
        else if (ddlbranch.SelectedIndex > 0 && ddlcategory1.SelectedIndex == 0 && txtproductname1.Text.Trim() != "")
        {
            string[] str1;
            str1 = txtproductname1.Text.Split('|');
            pid = Convert.ToInt64(objdut.GetScalar("select pid from product_master where pactive = 1 and pname = '" + str1[0].ToString().Trim() + "'").ToString());
            dt2 = getSellerData.GetInventoryDT(str1[0].ToString(),txtfromdate.Text, txttodate.Text, ddlbranch.SelectedValue);
        }
        else if (ddlbranch.SelectedIndex > 0 && ddlcategory1.SelectedIndex == 0 && txtproductname1.Text.Trim() == "")
        {
            string[] str1;
            str1 = txtproductname1.Text.Split('|');

            dt2 = getSellerData.GetInventoryDT(str1[0].ToString(), txtfromdate.Text, txttodate.Text, ddlbranch.SelectedValue);
        }
        if (dt2.Rows.Count > 0)
        {
            tblStateGrid.Visible = true;

            StateGrid.DataSource = dt2;
            StateGrid.DataBind();
            StateGrid.Visible = true;
            tblStateGrid.Visible = true;
            bindHead();
            gridview.DataSource = dt2;
            gridview.DataBind();



        }

        else
        {
            lblMsg.Text = "No Record Found !!";
           lblMsg.ForeColor = System.Drawing.Color.Red;
            StateGrid.Visible = false;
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

   
  
    protected void gridview_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    protected void gridview_RowDataBound(object sender, GridViewRowEventArgs e)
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