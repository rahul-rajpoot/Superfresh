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
using System.Net;
using System.Text;
using System.Net.Mail;

public partial class BOA_mss : System.Web.UI.Page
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
        ddlmss.Items.Clear();
        ddlwarehouse.Items.Clear();
        //string query = "select brname=brname+'('+brcode+')' , Brid from brnach_master where BrActive=1 and  Franchisee='2' and  brid=" + Session["LOGID"] + "  order by brname";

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

        //string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where  brid in (select brid from branch_master where parentID=" + Session["BFID"] + ") and franchisee=4 and bractive = 1 order by brname";
        DataTable dttax1 = getSellerData.GetStoreData(0, 3, 0);
        if (dttax1.Rows.Count > 0)
        {
            ddlmss.DataSource = dttax1;
            ddlmss.DataTextField = "brname";
            ddlmss.DataValueField = "brid";
            ddlmss.DataBind();
        }
        ddlmss.Items.Insert(0, new ListItem("--- C & F ---", "0"));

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
       
            string Query = "select distinct po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',isnull((select sum(red.qty) from purchase_order_details red where red.poid=po.poid),0) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.VID=0 and po.transferto in (select brid from branch_master where franchisee=3)";
           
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
            if (ddlwarehouse.SelectedIndex>0)
            {
                Query = Query + " " + " and b1.brid = '" + ddlwarehouse.SelectedValue + "'";
            }
            if (ddlmss.SelectedIndex>0)
            {
                Query = Query + " " + " and b.brid = '" + ddlmss.SelectedValue + "'";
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
        Response.Redirect("CreateMDSSWI.aspx");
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