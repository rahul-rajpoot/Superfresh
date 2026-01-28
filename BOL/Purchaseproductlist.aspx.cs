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
          // query = "select v.vid,v.vname,po.poid, po.ponumber,po.remark,po.podate,po.poamount,pod.Qty,pod.status from purchase_order_details pod, purchase_order po, vendor_master v where po.poid=pod.poid and po.vid=v.vid order by po.poid";
            query = "select v.vid,v.vname,po.poid, po.ponumber,po.remark,po.podate,Amount=isnull(po.poamount,0),Quantity=isnull(po.Qty,0),po.Postatus from purchase_order po, vendor_master v where po.vid=v.vid order by po.poid";
            this.ViewState["ps"] = 50;
            this.ViewState["_CurrentPage"] = 1;
            ViewState["query"] = query;

           FillGrid(query, ViewState["ps"].ToString(), ViewState["_CurrentPage"].ToString());
            Vend();

            txtfromdate.Text =String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());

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
        string str = "select v.vid,v.vname,po.poid, po.ponumber,po.remark,po.podate,Amount=isnull(po.poamount,0),Quantity=isnull(po.Qty,0),po.Postatus from purchase_order po, vendor_master v where po.vid=v.vid";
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

            str = str + " " + "and po.podate between '" + fromdate + "' and  '" + todate + "'";

        }

        if (ddvendor.SelectedIndex != 0)
        {
            str = str + " " + " and v.vid = '" + ddvendor.SelectedValue + "'";

        }
        if (txtPON.Text != "")
        {
            str = str + " " + " and v.vid = " + txtPON.Text + "";
        }
        if (rdblist.SelectedIndex != -1)
        {
            str = str + " " + " and po.POstatus = '" + rdblist.SelectedValue + "'";

        }
        str = str + " " + " order by po.poid";

        FillGrid(str, ViewState["ps"].ToString(), ViewState["_CurrentPage"].ToString());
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
            ddvendor.Items.Insert(0, "-- Select --");
        }
    }

    protected void FillGrid(string q, string ps, string pnc)
    {

        DataTable ds = objDUT.GetDataTable(q);

        //-----------------------------------
        // Populate the repeater control with the Items DataSet
        PagedDataSource objPds = new PagedDataSource();
        objPds.DataSource = SortDataTable(ds, true);
        // objPds.DataSource = sor


        // Indicate that the data should be paged
        objPds.AllowPaging = true;


        // Set the number of items you wish to display per page

        objPds.PageSize = Convert.ToInt32(ps);


        // Set the PagedDataSource's current page
        objPds.CurrentPageIndex = Convert.ToInt32(pnc) - 1;

        //------Enable ------------

        //-----------------------


        if (objPds.Count > 0)
        {
            // TABLE1.Visible = true;
            repeter1.DataSource = objPds;
            repeter1.DataBind();

            gridview.DataSource = objPds;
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
            string filename = "Purchaseproductlist.xls";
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
        txtPON.Text = "";
        rdblist.SelectedIndex = -1;
        repeter1.Visible=true;
        lblMsg.Text = "";

    }


}