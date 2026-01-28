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
public partial class HO_BranchStatement : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    int i = 0, iD = 0, stid = 0;
    int footcd = 0, footerd = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["BFID"] == null)
            {
                Response.Redirect("~/Store");
            }
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
          
            // FIELDSET1.Visible = false;
            //  bindproductgrid();
            ddrop();

            //ddlbranch.SelectedValue = Session["BFID"].ToString();
            //  bindp(scate);
            tblStateGrid.Visible = true;
            if (Session["Statementdata"] != null)
            {
              
                Bindcategory();
                fetchfilter();
                bindproductgrid1();
            }
            else
            {
                txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
                txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
                
            }
        }
    }


//*********************************************************************************ProductList************************************************************************************//
    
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
                string cmdText = "select top 20 pm.pid,pm.pcode,(pm.Pname+' |(MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp',pm.pname from product_master pm,Store_inventory_master SB where  SB.PID=pm.pid and  pm.pActive=1 and pm.pname like + '%'  + @SearchText + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0" && contextKey != null && contextKey != "-1")
                {
                    cmdText += "and SB.BRID=@BRID";
                    cmd.Parameters.AddWithValue("@BRID", contextKey);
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
        if (Session["category"] != null)
            ddcategory.SelectedValue = Session["category"].ToString();
        txtproductname1.Text = Session["Pname"].ToString();

    }
    protected void ddrop()
    {
        string vendor = "select brid, brname=brname+ '('+brcode+')' from branch_master where bractive=1 and BRID="+Session["BFID"].ToString()+" order by brname";
        DataTable dt = objdut.GetDataTable(vendor);
        if (dt.Rows.Count > 0)
        {
            ddlbranch.DataSource = dt;
            ddlbranch.DataTextField = "brname";
            ddlbranch.DataValueField = "brid";
            ddlbranch.DataBind();
            ddlbranch.Items.Insert(0, "-- Store --");
            ddlbranch.SelectedValue = Session["BFID"].ToString();
        }
    }
    protected void Bindcategory()
    {

        string category = "select categoryid, categoryname from category where active=1 order by categoryname";
        DataTable dtc = objdut.GetDataTable(category);
        if (dtc.Rows.Count > 0)
        {
            ddcategory.DataSource = dtc;
            ddcategory.DataTextField = "categoryname";
            ddcategory.DataValueField = "categoryid";
            ddcategory.DataBind();
            ddcategory.Items.Insert(0, new ListItem("-- Category --", "-1"));
        }

    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

    protected void bindproductgrid1()
    {

        Int64 pid = 0;

        DataTable dt2 = new DataTable();
        if (ddlbranch.SelectedIndex > 0 && ddcategory.SelectedIndex > 0 && txtproductname1.Text.Trim() != "")
        {
            string[] str1;
            str1 = txtproductname1.Text.Split('|');
            pid = Convert.ToInt64(objdut.GetScalar("select pid from product_master where pactive = 1 and pname = '" + str1[0].ToString().Trim() + "'").ToString());
            dt2 = CurrentInventory.getInventory_databetweenStatement(Convert.ToInt64(ddlbranch.SelectedValue), pid, 0, dateformat(txtfromdate.Text.Trim()), dateformat(txttodate.Text.Trim()));
        }
        else if (ddlbranch.SelectedIndex > 0   && txtproductname1.Text.Trim() != "")
        {
            string[] str1;
            str1 = txtproductname1.Text.Split('|');
            pid = Convert.ToInt64(objdut.GetScalar("select pid from product_master where pactive = 1 and pname = '" + str1[0].ToString().Trim() + "'").ToString());
            dt2 = CurrentInventory.getInventory_databetweenStatement(Convert.ToInt64(ddlbranch.SelectedValue), pid, 0, dateformat(txtfromdate.Text.Trim()), dateformat(txttodate.Text.Trim()));
        }
        else if (ddlbranch.SelectedIndex > 0 && ddcategory.SelectedIndex == 0 && txtproductname1.Text.Trim() == "")
        {
            string[] str1;
            str1 = txtproductname1.Text.Split('|');

            dt2 = CurrentInventory.getInventory_databetweenStatement(Convert.ToInt64(ddlbranch.SelectedValue), 0, 0, dateformat(txtfromdate.Text.Trim()), dateformat(txttodate.Text.Trim()));
        }
        if (dt2.Rows.Count > 0)
        {
            tblStateGrid.Visible = true;
            lblquantityQS.Text = Convert.ToString(CurrentInventory.getInventory_DateFromDateQ(Convert.ToInt32(ddlbranch.SelectedValue), Convert.ToInt32(pid), "QuantityInStock", dateformat(txtfromdate.Text.Trim()), Convert.ToDateTime("1900-01-01")));
            lblquantityQH.Text = Convert.ToString(CurrentInventory.getInventory_DateFromDateQ(Convert.ToInt32(ddlbranch.SelectedValue), Convert.ToInt32(pid), "QuantityInHand", dateformat(txtfromdate.Text.Trim()), Convert.ToDateTime("1900-01-01")));

            StateGrid.DataSource = dt2;
            StateGrid.DataBind();
            StateGrid.Visible = true;
            tblStateGrid.Visible = true;
            bindHead();
            // lblbalance.Text = (Convert.ToInt32(lblquantityQH.Text) - footerd).ToString();
            //imageexcel.Visible = true;
            bindFooter();
            gridview.DataSource = dt2;
            gridview.DataBind();

        }
        else
        {
            lblMsg.Text = "No Record Found !!";
            lblMsg.ForeColor = System.Drawing.Color.Red;
            StateGrid.Visible = false;
            //imageexcel_Click.Visible = false;
            gridview.DataSource = null;
            gridview.DataBind();
            tblStateGrid.Visible = false;
        }
    }

    protected void bindHead()
    {
        lblStoreName.Text = ddlbranch.SelectedItem.ToString();
        lblfromdate.Text = txtfromdate.Text;
        lbltodate.Text = txttodate.Text;
        string[] sr22;
        sr22 = txtproductname1.Text.Trim().Split('|');
        string pname = sr22[0].ToString();
        string query = "select pid from product_master where pname = '" + pname + "'";
        DataTable dt = objdut.GetDataTable(query);

        int pid = 0;
        if (dt.Rows.Count > 0)
        {
            pid = Convert.ToInt32(dt.Rows[0]["pid"].ToString());

        }

    }
    protected string Getno()
    {
        ++i;
        return i.ToString();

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
       

        if (txtfromdate.Text == "" || txttodate.Text == "")
        {
            lblMsg.Text = "Enter Date !";
            if (txtfromdate.Text == "")
            {
                txtfromdate.Focus();
                return;
            }

            if (txttodate.Text == "")
            {
                txttodate.Focus();
                return;
            }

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

        bindproductgrid1();
    }



    protected void bindFooter()
    {
        if (ViewState["footcd"] == null)
        {
            ViewState["footcd"] = "0";

        }

        if (ViewState["footerd"] == null)
        {
            ViewState["footerd"] = "0";
        }

        footertotalcreditPlushQH.Text = (Convert.ToInt32(ViewState["footcd"].ToString()) + Convert.ToInt32(lblquantityQH.Text)).ToString();
        footertotaldebitplushout.Text = ViewState["footerd"].ToString();
        lblbalanceINminudOUT.Text = (Convert.ToInt32(footertotalcreditPlushQH.Text) - Convert.ToInt32(footertotaldebitplushout.Text)).ToString();
    }
    protected void Button1_onclick(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("BranchInventry.aspx");
    }

    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {

        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblcredit = e.Item.FindControl("lblcredit") as Label;
            Label lbldebit = e.Item.FindControl("lbldebit") as Label;
            footcd = footcd + Convert.ToInt32(lblcredit.Text);
            footerd = footerd + Convert.ToInt32(lbldebit.Text);
            ViewState["footcd"] = footcd.ToString();
            ViewState["footerd"] = footerd.ToString();
            lblbalanceINminudOUT.Text = (Convert.ToInt32(lblquantityQH.Text) - footerd).ToString();
        }

    }
    protected void gridview_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.Header)
        {
            Label lblStoreNameG = (Label)e.Row.FindControl("lblStoreNameG");
            Label lblfromdateG = (Label)e.Row.FindControl("lblfromdateG");
            Label lbltodateG = (Label)e.Row.FindControl("lbltodateG");
            Label lblSKUNoG = (Label)e.Row.FindControl("lblSKUNoG");
            Label lblquantityQSG = (Label)e.Row.FindControl("lblquantityQSG");
            Label lblquantityQHG = (Label)e.Row.FindControl("lblquantityQHG");
            lblStoreNameG.Text = lblStoreName.Text;
            lblfromdateG.Text = lblfromdate.Text;
            lbltodateG.Text = lbltodate.Text;

        }
        if (e.Row.RowType == DataControlRowType.Footer)
        {
            Label footertotalcreditPlushQHG = (Label)e.Row.FindControl("footertotalcreditPlushQHG");
            Label footertotaldebitplushoutG = (Label)e.Row.FindControl("footertotaldebitplushoutG");
            Label lblbalanceINminudOUTG = (Label)e.Row.FindControl("lblbalanceINminudOUTG");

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
}