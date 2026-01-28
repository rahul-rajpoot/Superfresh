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

public partial class HO_SLogistics : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    Utility objUT = new Utility();
    string StrQuery;
    long regNo;
    int count = 0, srno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["RoleID"] != null)
        {
            //if (int.Parse(Session["RoleID"].ToString()) > 5)
            //{
            //    Response.Redirect("Login.aspx");
            //}

        }
        else
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            bindPDPMALL();

           // bindorder();
        }
    }


    /*************************************************************************productlist*********************************************************************************************/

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
                string cmdText = "select top 20 pm.pid,pm.pcode,(pm.Pname+' |(MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp',pm.pname from product_master pm, store_inventory_master sm where pm.pid=sm.pid and  pm.pActive=1 and pm.pname like + '%'  + @SearchText + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                //if (contextKey != "0" && contextKey != null && contextKey != "-1")
                //{
                //    cmdText += "and sm.brid=@categoryid";
                //    cmd.Parameters.AddWithValue("@categoryid", contextKey);
                //}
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
    private void bindPDPMALL()
    {
        string query = "select brid,name=brname+'('+brcode+')' from branch_master where franchisee=3 and bractive=1 and brid='"+Session["CNF"]+"' order by brname";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddlpdpsell.DataSource = dt;
            ddlpdpsell.DataTextField = "name";
            ddlpdpsell.DataValueField = "brid";
            ddlpdpsell.DataBind();
            ddlpdpsell.Items.Insert(0, new ListItem("--C&F--"));
            ddlFanchisee.Items.Insert(0, new ListItem("--Franchisee--"));
            ddlStockPoint.Items.Insert(0, new ListItem("--Stock Point--"));

        }
    }

    string query = "";
    protected void bindorder()
    {
        if (txttodate.Text == "" && txtfromdate.Text == "")
        {
            lblMsg.Text = "Enter Date ";
            lblMsg.Visible = true;
            txtfromdate.Focus();
            return;
        }
        DateTime loantodate = new DateTime();
        if (txttodate.Text != "" && txtfromdate.Text != "")
        {
            loantodate = dateformat(txttodate.Text.Trim()).AddDays(1);

        }
        query = "Select S.StateName, StoreType=Case when Br.Franchisee=4 then 'Stock-Point' when br.Franchisee=1 then 'Franchisee' when Br.Franchisee=3 then 'C&F' else 'Store' end ,FranchiseeCommission=dbo.UDF_CommissionAmount(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "'),BR.Commission,StockPointCommission=(dbo.UDF_CommissionAmount(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "')*BR.Commission/100),Fromdate='" + txtfromdate.Text + "', Todate='" + txttodate.Text + "',UnderName=(select BRName+' ('+Brcode+')' from Branch_master where BRID=(select ParentID from Branch_master where BRID=po.BRID)),BRName=BR.Brname+' ('+BR.Brcode+')',PO.BRID, NOOFOrder=dbo.UDF_NOOFOrder(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "','COUNT'),TotalAmount=dbo.UDF_NOOFOrder(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "','tOTALdp'),TotalBV=dbo.UDF_NOOFOrder(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "','tOTALbv') from Product_order PO,product_master p, Branch_master BR ,State S where BR.SID=S.SID and PO.BRID=BR.BRID";


        string[] sr22;
        sr22 = txtproductname1.Text.Trim().Split('|');
        string pname = sr22[0].ToString();
        if (txtproductname1.Text != "")
        {
            query = query + " and p.pname ='" + pname + "'";
        }

        if (txttodate.Text != "" && txtfromdate.Text != "")
        {

            query = query + " and  po.orderdate>'" + dateformat(txtfromdate.Text.Trim()) + "' and po.orderdate<'" + loantodate + "'";
            Session["FromDate"] = txtfromdate.Text.Trim();
            Session["ToDate"] = txttodate.Text.Trim();
        }
        if (ddlpdpsell.SelectedIndex > 0 && ddlFanchisee.SelectedIndex == 0 && ddlStockPoint.SelectedIndex == 0)
        {
            query = query + "and po.BRID in (select BRID from Branch_master where brid in (select BRID from Branch_master where Parentid=" + ddlpdpsell.SelectedValue + "))";
        }
        else if (ddlpdpsell.SelectedIndex > 0 && ddlFanchisee.SelectedIndex > 0 && ddlStockPoint.SelectedIndex == 0)
        {
            query = "";
            query = "Select S.StateName, StoreType=Case when Br.Franchisee=4 then 'Stock-Point' when br.Franchisee=1 then 'Franchisee' when Br.Franchisee=3 then 'C&F' else 'Store' end ,FranchiseeCommission=dbo.UDF_CommissionAmount(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "'),BR.Commission,StockPointCommission=(dbo.UDF_CommissionAmount(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "')*BR.Commission/100),Fromdate='" + txtfromdate.Text + "', Todate='" + txttodate.Text + "',UnderName=(select BRName+' ('+Brcode+')' from Branch_master where BRID=(select ParentID from Branch_master where BRID=po.BRID)),BRName=BR.Brname+' ('+BR.Brcode+')',PO.BRID, NOOFOrder=dbo.UDF_NOOFOrder1(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "','COUNT'),TotalAmount=dbo.UDF_NOOFOrder1(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "','tOTALdp'),TotalBV=dbo.UDF_NOOFOrder1(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "','tOTALbv') from Product_order PO,product_master p, Branch_master BR ,State S where BR.SID=S.SID and PO.BRID=BR.BRID";
            if (txttodate.Text != "" && txtfromdate.Text != "")
            {

                query = query + " and  po.orderdate>'" + dateformat(txtfromdate.Text.Trim()) + "' and po.orderdate<'" + loantodate + "'";
                Session["FromDate"] = txtfromdate.Text.Trim();
                Session["ToDate"] = txttodate.Text.Trim();
            }
            query = query + "and po.BRID in (select " + ddlFanchisee.SelectedValue + " union all (select BRID from Branch_master where ParentID=" + ddlFanchisee.SelectedValue + "))";
        }
        else if (ddlpdpsell.SelectedIndex > 0 && ddlFanchisee.SelectedIndex > 0 && ddlStockPoint.SelectedIndex > 0)
        {
            query = query + "and po.BRID in (" + ddlStockPoint.SelectedValue + ")";
        }

        query = query + "  group by PO.BRID,BR.Brname,BR.Brcode,BR.Commission, br.Franchisee,S.StateName order by S.StateName,BR.BRName";
        ViewState["Asc"] = "desc";
        ViewState["export"] = query;
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
            GridView2.DataSource = dt;
            GridView2.DataBind();
            Repeater1.Visible = true;

        }
        else
        {
            lblMsg.Text = "No Record Available";
            lblMsg.Visible = true;

            Repeater1.DataSource = null;
            Repeater1.DataBind();
        }
    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

    protected void Repeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {

            Label lblcidDid = (Label)e.Item.FindControl("lblcidDid");
            HiddenField hf_regno = (HiddenField)e.Item.FindControl("hf_regno");
            HiddenField Hiddencustid = (HiddenField)e.Item.FindControl("Hiddencustid");
            HiddenField hf_Sname = (HiddenField)e.Item.FindControl("hf_Sname");
            HiddenField hf_Smail = (HiddenField)e.Item.FindControl("hf_Smail");
            HiddenField hf_Saddress = (HiddenField)e.Item.FindControl("hf_Saddress");
            HiddenField hidnsubid = (HiddenField)e.Item.FindControl("hidnsubid");
            HtmlAnchor anchorDIDCID = (HtmlAnchor)e.Item.FindControl("anchorDIDCID") as HtmlAnchor;
            HtmlAnchor anchorPDPMALL = (HtmlAnchor)e.Item.FindControl("anchorPDPMALL") as HtmlAnchor;
            Label lblpdpdetails1 = (Label)e.Item.FindControl("lblpdpdetails1") as Label;
            Label lblpdpdetails2 = (Label)e.Item.FindControl("lblpdpdetails2") as Label;
            //if (Convert.ToInt32(hidnsubid.Value) == 2)
            //{
            //    lblcidDid.Text = objUT.GetLoginId_grahak(Convert.ToInt64(hf_regno.Value)).ToString();
            //}
            //else if (Convert.ToInt32(hidnsubid.Value) == 1)
            //{
            //    lblcidDid.Text = Hiddencustid.Value;
            //}
            //else
            //{
            //    lblcidDid.Text = "N/A";
            //}

            //anchorPDPMALL.Attributes["bubbletooltip"] = lblpdpdetails1.Text + "\n" + lblpdpdetails2.Text;
            //anchorDIDCID.Attributes["bubbletooltip"] = "Name: " + hf_Sname.Value + "\n" + "Email: " + hf_Smail.Value + "\n" + "Address: " + hf_Saddress.Value; ;
        }
    }

    private void createQuery(string vTemp)
    {
        StrQuery = StrQuery + vTemp;

    }

    protected bool checkdate(string date1)
    {
        DateTime ddd;
        bool flag;
        try
        {
            ddd = Convert.ToDateTime(date1);
            flag = false;
        }
        catch
        {
            flag = true;
        }
        return flag;

    }

    private void fillResult(string q, string cpi, string sOrder)
    {
        lblMsg.Text = "";
        Repeater1.DataSource = null;
        ViewState["query"] = q;
        DataSet dst = new DataSet();
        dst = objdut.GetDataSet(q + " Order by " + sOrder + " " + ViewState["Asc"].ToString());
        ViewState["export"] = (q + " Order by " + sOrder + " " + ViewState["Asc"].ToString());

        Repeater1.DataSource = dst;
        Repeater1.DataBind();
        if (dst.Tables[0].Rows.Count <= 0)
        {
            lblMsg.Text = "No Result Found for These Parameters.";

        }
        int a = int.Parse(cpi);
        a = a + 1;

    }

    protected void ImageButton4_Click(object sender, ImageClickEventArgs e)
    {
        try
        {
            if (ViewState["export"].ToString() != "")
            {
                FillGrid(ViewState["export"].ToString());
                GridViewExportUtil.Export("StoreWiseSell_List.xls", GridView2);

            }
        }
        catch (Exception ex)
        {
            lblMsg.Text = ex.Message;
        }
    }

    private void FillGrid(string strquery)
    {
        DataTable dt = objdut.GetDataTable(strquery);
        if (dt.Rows.Count > 0)
        {
            GridView2.DataSource = dt;
            GridView2.DataBind();
        }
    }



    protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            //Label lblcidDid = (Label)e.Row.FindControl("lblcidDidffff");
            //Label hf_regno = (Label)e.Row.FindControl("hf_regno");
            //Label Hiddencustid = (Label)e.Row.FindControl("Hiddencustid");
            //Label hidnsubid = (Label)e.Row.FindControl("hidnsubid");
            //if (Convert.ToInt32(hidnsubid.Text) == 1)
            //{
            //    lblcidDid.Text = objUT.GetLoginId_grahak(Convert.ToInt64(hf_regno.Text)).ToString();
            //}
            //else if (Convert.ToInt32(hidnsubid.Text) == 2)
            //{
            //    lblcidDid.Text = Hiddencustid.Text;
            //}
            //else
            //{
            //    lblcidDid.Text = "N/A";
            //}
        }
    }
    protected void ddlpdpsell_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlpdpsell.SelectedIndex > 0)
        {
            ddlFanchisee.Items.Clear();
            DataTable dt_mallF = objdut.GetDataTable("select brid,brname=brname+'('+brcode+')' from branch_master where bractive=1 and franchisee=1 and Parentid=" + ddlpdpsell.SelectedValue + " and isdeleted=0 order by brname");
            if (dt_mallF.Rows.Count > 0)
            {
                ddlFanchisee.DataSource = dt_mallF;
                ddlFanchisee.DataTextField = "brname";
                ddlFanchisee.DataValueField = "brid";
                ddlFanchisee.DataBind();
            }
            ddlFanchisee.Items.Insert(0, new ListItem("---- Franchisee ----", "0"));

        }
    }
    protected void ddlFanchisee_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlFanchisee.SelectedIndex > 0)
        {
            ddlStockPoint.Items.Clear();
            DataTable dt_mallST = objdut.GetDataTable("select brid,brname=brname+'('+brcode+')' from branch_master where bractive=1 and franchisee=4 and Parentid=" + ddlFanchisee.SelectedValue + " and isdeleted=0 order by brname");
            if (dt_mallST.Rows.Count > 0)
            {
                ddlStockPoint.DataSource = dt_mallST;
                ddlStockPoint.DataTextField = "brname";
                ddlStockPoint.DataValueField = "brid";
                ddlStockPoint.DataBind();
            }
            ddlStockPoint.Items.Insert(0, new ListItem("---- Stock Point ----", "0"));
        }
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        bindorder();
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {

        Response.Redirect("StorewiseSReport.aspx");
    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        try
        {

            GridViewExportUtil.Export("StoreWiseSales_List.xls", GridView2);
        }
        catch (Exception ex)
        {
            //lbl.Text = ex.Message;
        }
    }
}