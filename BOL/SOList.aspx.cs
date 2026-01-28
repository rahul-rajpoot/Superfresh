using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;


public partial class LOC_SOList : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            txtfromdate.Text = IndianTime.GetIndianTime().AddDays(-7).ToString("dd/MM/yyy");


            txttodate.Text = IndianTime.GetIndianTime().ToString("dd/MM/yyy");
            ddrop();
            bindorder();
        }
    }

    protected void ddrop()
    {
        ddvendor.Items.Clear();
        ddlwarehouse.Items.Clear();
        DataTable dttax = getSellerData.GetStoreData(0, 2, 0); ;
        if (dttax.Rows.Count > 0)
        {
            ddlwarehouse.DataSource = dttax;
            ddlwarehouse.DataTextField = "brname";
            ddlwarehouse.DataValueField = "brid";
            ddlwarehouse.DataBind();
        }
        ddlwarehouse.Items.Insert(0, new ListItem("---- Warehouse ----", "0"));
        //
        dttax.Dispose();


        DataTable dttax1 = objdut.GetDataTable("select Vid,Vname from Vendor_master ");
        if (dttax1.Rows.Count > 0)
        {
            ddvendor.DataSource = dttax1;
            ddvendor.DataTextField = "Vname";
            ddvendor.DataValueField = "VID";
            ddvendor.DataBind();
        }
        ddvendor.Items.Insert(0, new ListItem("--- Vendor ---", "0"));

        dttax1.Dispose();
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void bindorder()
    {

        string Query = "select Distinct po.POnumber,po.poGenerateddate,po.poid,v.vname as 'FromName',po.POstatus,b.brname+'('+b.brcode+')' as 'ToName',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',isnull((select sum(red.qty) from purchase_order_details red where red.poid=po.poid),0) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end from Vendor_master V , Purchase_order po left outer join OrderStatus_master o on po.POstatus=o.id, Branch_master b  where po.VID=V.vid and po.TransferTo=b.brid  and po.vid>0";

        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            DateTime fromdate = dateformat(txtfromdate.Text.Trim());
            DateTime todate = dateformat(txttodate.Text.Trim());

            if (fromdate > todate)
            {
                lblmsg.Text = "From date cannot be greater than todate";
                lblmsg.ForeColor = System.Drawing.Color.Red;

                return;
            }

            todate = todate.AddDays(1);

            Query = Query + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";


        }
        if (ddlwarehouse.SelectedIndex > 0)
        {
            Query = Query + " " + " and b.brid = '" + ddlwarehouse.SelectedValue + "'";
        }
        if (ddvendor.SelectedIndex > 0)
        {
            Query = Query + " " + " and V.vid = '" + ddvendor.SelectedValue + "'";
        }
        Query = Query + " " + "  order by po.poid desc";
        DataTable dt = objdut.GetDataTable(Query);
        if (dt.Rows.Count > 0)
        {
            StateGrid.DataSource = dt;
            StateGrid.DataBind();
        }
        else
        {
            dt.Dispose();
            StateGrid.DataSource = null;
            StateGrid.DataBind();

        }
    }

    protected void tbcreate_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("CreateSO.aspx");
    }
    protected void btnReset_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void btnSearch_Click(object sender, ImageClickEventArgs e)
    {
        bindorder();
    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {

    }
}