using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Drawing;


public partial class HO_Purchaseproductlist : System.Web.UI.Page
{
    string couid;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    int count = 0;
    double BVinRs = 0, PUCinP = 0;
    int roleID;
    string query;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["WH"] == null)
            {
                Response.Redirect("~/Login.aspx");
            }

            txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());

            this.ViewState["ps"] = 50;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            query = "select tu.username,v.vid,v.vname,po.poGeneratedDate,po.poid, po.ponumber,po.remark,po.podate,Amount=isnull(po.poamount,0),(select sum(red.qty) from purchase_order_details red where red.poid=po.poid) as Quantity,sstatus=case when POstatus=0 then 'New Order' else osm.sstatus end,wh.brname, osm.colorCode from purchase_order po left outer join orderstatus_master osm on po.postatus=osm.id, vendor_master v,tbluser tu, branch_master wh where po.vid=v.vid and tu.userid=po.Generatedby and wh.brid=po.transferto and po.transferto>0 and wh.franchisee=2 and TransferTo="+ Session["WH"].ToString() +"";

            if (Request.QueryString.Count > 0)
            {
                query = query + " and po.vid=" + Request.QueryString[0].ToString() + " order by poid desc";
            }
            
            if (txtfromdate.Text != "" && txttodate.Text != "")
            {
                DateTime fromdate = dateformat(txtfromdate.Text.Trim());
                DateTime todate = dateformat(txttodate.Text.Trim());

                if (fromdate > todate)
                {
                    lblMsg.Text = "From date cannot be greater than todate";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    imageexcel.Visible = false;
                    return;
                }

                todate = todate.AddDays(1);

                query = query + " " + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

            }
            
                query = query + " order by poid desc";
            

            ViewState["query"] = query;

          
            FillGrid(query);
            Vend();
            dstatus();
           
        }

    }

    protected void dstatus()
    {
        string qer = "select * from orderstatus_master where isActive=1 order by sstatus";
        DataTable ddlt = objDUT.GetDataTable(qer);
        if (ddlt.Rows.Count > 0)
        {
            ddlStatus.DataSource = ddlt;
            ddlStatus.DataValueField = "id";
            ddlStatus.DataTextField = "sstatus";
            ddlStatus.DataBind();
            ddlStatus.Items.Insert(0, new ListItem("--- All ---", "-1"));
            ddlStatus.Items.Insert(1, new ListItem("New Order", "0"));
        }
    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('/', '-');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void btnSearch_Click1(object sender, ImageClickEventArgs e)
    {
        string str = "select tu.username,v.vid,v.vname,po.pogeneratedDate,po.poid, po.ponumber,po.remark,po.podate,Amount=isnull(po.poamount,0),Quantity=isnull(po.Qty,0),sstatus=case when POstatus=0 then 'New Order' else osm.sstatus end,wh.brname, osm.colorCode from purchase_order po, vendor_master v,tbluser tu,branch_master wh,orderstatus_master osm where po.vid=v.vid and tu.userid=po.Generatedby and wh.brid=po.transferto and po.postatus=osm.id and wh.franchisee=2";
        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            DateTime fromdate =dateformat(txtfromdate.Text.Trim());
            DateTime todate = dateformat(txttodate.Text.Trim());

            if (fromdate > todate)
            {
                lblMsg.Text = "From date cannot be greater than todate";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                imageexcel.Visible = false;
                return;
            }

            todate = todate.AddDays(1);

            str = str + " " + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

        }

        if (ddvendor.SelectedIndex != 0)
        {
            str = str + " " + " and v.vid = '" + ddvendor.SelectedValue + "'";

        }
        if (txtPON.Text != "")
        {
            str = str + " " + " and po.ponumber = '" + txtPON.Text.Trim() + "'";
        }
        if (ddlStatus.SelectedIndex != 0)
        {
            str = str + " " + " and po.POstatus = '" + ddlStatus.SelectedValue + "'";

        }
        str = str + " " + " order by po.poid";

        FillGrid(str);
       // repeter1.Visible = true;
    }

    protected void Vend()
    {
        string vendor = "select Vid, vname from vendor_master where isactive=1 order by vname";
        DataTable dt = objDUT.GetDataTable(vendor);
        if (dt.Rows.Count > 0)
        {
            ddvendor.DataSource = dt;
            ddvendor.DataTextField = "Vname";
            ddvendor.DataValueField = "VID";
            ddvendor.DataBind();
            ddvendor.Items.Insert(0, "-- Vendor --");
        }
    }

    protected void FillGrid(string q)
    {
        DataTable dt = objDUT.GetDataTable(q);


       // DataTable ds = objDUT.GetDataTable(q);

        ////-----------------------------------
        //// Populate the repeater control with the Items DataSet
        //PagedDataSource objPds = new PagedDataSource();
        //objPds.DataSource = SortDataTable(ds, true);
        //// objPds.DataSource = sor


        //// Indicate that the data should be paged
        //objPds.AllowPaging = true;


        //// Set the number of items you wish to display per page

        //objPds.PageSize = Convert.ToInt32(ps);


        //// Set the PagedDataSource's current page
        //objPds.CurrentPageIndex = Convert.ToInt32(pnc) - 1;

        ////------Enable ------------

        ////-----------------------


        if (dt.Rows.Count > 0)
        {
            // TABLE1.Visible = true;
            repeter1.DataSource = dt;
            repeter1.DataBind();

            gridview.DataSource = dt;
            gridview.DataBind();
            repeter1.Visible = true;
            // TABLE3.Visible = false;
            //lblMsg.Text += " " + objPds.Count.ToString();
        }
        else
        {
            // TABLE1.Visible = false;
            //  TABLE3.Visible = true;
            lblMsg.Text = "No Records Found For Selected Parameter";
            lblMsg.ForeColor = Color.Red;
            repeter1.Visible = false;
            imageexcel.Visible = false;

        }
    }
    protected DataView SortDataTable(DataTable dataTable, bool isPageIndexChanging)
    {

        if (dataTable != null)
        {

            DataView dataView = new DataView(dataTable);

            if (GridViewSortExpression != string.Empty)
            {
                if (isPageIndexChanging)
                {
                    dataView.Sort = string.Format("{0} {1}", GridViewSortExpression, GridViewSortDirection);
                }

                else
                {
                    dataView.Sort = string.Format("{0} {1}", GridViewSortExpression, GetSortDirection());
                }
            }

            return dataView;
        }

        else
        {
            return new DataView();
        }

    }
    private string GridViewSortExpression
    {

        get { return ViewState["SortExpression"] as string ?? string.Empty; }

        set { ViewState["SortExpression"] = value; }

    }


    private string GridViewSortDirection
    {

        get { return ViewState["SortDirection"] as string ?? "ASC"; }

        set { ViewState["SortDirection"] = value; }

    }

    private string GetSortDirection()
    {

        switch (GridViewSortDirection)
        {

            case "ASC":

                GridViewSortDirection = "DESC";

                break;



            case "DESC":

                GridViewSortDirection = "ASC";

                break;
        }

        return GridViewSortDirection;
    }

    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        if (gridview.Rows.Count > 0)
        {
            string filename = "Purchaseorderlist.xls";
            GridViewExportUtil.Export(filename, gridview);
        }
        else
        {
            lblMsg.Text = "No Record found To Export";

        }

    }
    protected void btnReset_Click(object sender, ImageClickEventArgs e)
    {
        txtfromdate.Text = "";
        txttodate.Text = "";
        ddvendor.SelectedIndex = 0;
        txtPON.Text = "";
        ddlStatus.SelectedIndex = 0;
        repeter1.Visible=true;
        lblMsg.Text = "";

    }


    protected void repeter1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblstatus = (Label)e.Item.FindControl("lblstatus");
            lblstatus.ForeColor = System.Drawing.Color.FromName(lblstatus.ToolTip);
            lblstatus.ToolTip = "";
        }
    }
}