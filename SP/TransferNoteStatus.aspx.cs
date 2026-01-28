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

public partial class BO_TransferNoteStatus : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    int i = 0, iD = 0, stid = 0, noofproduct = 0;
    int noofcheck = 0;
    DataTable dtsdr;
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    decimal totalvendorcost = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    int vendorid = 0;
    string query = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["BFID"] != null)
        {
        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            Session.Remove("Data");
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text=string.Format("{0:dd/MM/yyyy}",IndianTime.GetIndianTime());

            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            query = "select distinct po.ponumber,po.poGenerateddate,po.poid,b.brname as 'BranchName',po.postatus,b1.brname as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details podd where po.poid=podd.poid) AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto=" + Session["BFID"].ToString() +"";

            DateTime Fromdate = dateformat(txtfromdate.Text.Trim());
            DateTime Todate = dateformat(txttodate.Text.Trim());

            Todate = Todate.AddDays(1);
            query = query +"" +" and po.poGenerateddate between '" + Fromdate + "' and '" + Todate + "'";
            query = query + "order by poid desc";
            ViewState["query"] = query;
            FillGrid(query);
        }
    }
    # region Execl
    protected void FillGrid(string q)
    {
        DataTable dt = objdut.GetDataTable(q);

        if (dt.Rows.Count > 0)
        {

            repeter1.DataSource = dt;
            repeter1.DataBind();

            gridview.DataSource = dt;
            gridview.DataBind();
            repeter1.Visible = true;

        }
        else
        {

            lblMsg.Text = "No Records Found For Selected Parameter";
            lblMsg.ForeColor = Color.Red;
            repeter1.Visible = false;
            imageexcel.Visible = false;

        }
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
    #endregion

    // Bind Form Id

  
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
  
    protected void repeter1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpoid = (Label)e.Item.FindControl("lblpoid");
            Label status = (Label)e.Item.FindControl("lblpostatus");
            Label dispatchdate = (Label)e.Item.FindControl("lblconfirmdate");
            //if (status.Text == "3" || status.Text == "7" || status.Text == "12")
            //{
            //    string query = "select dispatch_date=case when note_type='TDN' then convert(varchar,notedate,103)else 'N/A' end from re_de_note where note_type='TDN' and  poid=" + lblpoid.Text + "";
            //    string date = objdut.GetScalar(query).ToString();
            //    if (date != " ")
            //    {
            //        dispatchdate.Text = date;
            //    }
            //}
            //else
            //{
            //    dispatchdate.Text = "N/A";
            //}
        }
    }


    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        query = "select distinct po.ponumber,po.poGenerateddate,po.poid,b.brname as 'BranchName',po.postatus,b1.brname as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details podd where po.poid=podd.poid) AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto=" + Session["BFID"].ToString() + "";
        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            DateTime Fromdate = dateformat(txtfromdate.Text.Trim());
            DateTime Todate = dateformat(txttodate.Text.Trim());

            query = query + "" + " and po.poGenerateddate between '" + Fromdate + "' and '" + Todate + "'";
        }
        query = query + "order by poid desc";
        FillGrid(query);
    }
}