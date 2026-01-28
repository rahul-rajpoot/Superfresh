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

public partial class BO_RequestOrderPDP : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    int i = 0, iD = 0, stid = 0, noofproduct = 0;
    int noofcheck = 0;
    DataTable dtsdr;
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    decimal totalmrp = 0, totalMargin = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    int vendorid = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["FRID"] != null)
        {
        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            Session.Remove("Data");
            Session.Remove("ROData");
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";



            // txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
            string query ="select distinct po.PONumber,po.poGenerateddate,po.poid,b.brname as 'BranchName',po.postatus, warehousename='N/A',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid) as 'ItemQty' ,(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New Request' else o.sstatus end  from branch_master b, purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=" + Session["FRID"] + " and isnull(po.requisitioner,0)>0 ";
            if (txtfromdate.Text != "" && txttodate.Text != "")
            {
                DateTime fromdate = dateformat(txtfromdate.Text.Trim());
                DateTime todate = dateformat(txttodate.Text.Trim());

                

                todate = todate.AddDays(1);

                query = query + " " + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

            }
            query = query + " order by poid desc";
            ViewState["query"] = query;
            FillGrid(query);
        }


    }

    # region Execl
    protected void FillGrid(string q)
    {
        string query = "";
        if (radioRequestTYpe.SelectedValue == "3")
        {
            query = "select distinct EditPOID=case when po.postatus=0 then 'Reject' else '' end, GenerateText=case when po.postatus=0 then 'Generate TO'  when po.postatus=20 then 'Next Generate TO' else 'N/A' end, URL=case when po.postatus=0 then 'GenarateTOfromRO.aspx?id='+cast(po.POID as varchar) else '' end, po.PONumber,po.poGenerateddate,po.poid,b.brname as 'BranchName',po.postatus, warehousename=brF.brname,podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid) as 'ItemQty' ,(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New Request' else o.sstatus end  from branch_master b,branch_master brF, purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferfrom=brF.brid and po.transferto=b.brid and po.vid=0 and  po.transferfrom=" + Session["FRID"].ToString() + " and isnull(po.requisitioner,0)>0  ";
        }
        else
        {
            query = "select distinct EditPOID=case when po.postatus=0 then 'Reject' else '' end, GenerateText=case when po.postatus=0 then 'Generate TO'  when po.postatus=20 then 'Next Generate TO' else 'N/A' end, URL=case when po.postatus=0 then 'GenarateTOfromRO.aspx?id='+cast(po.POID as varchar) else '' end, po.PONumber,po.poGenerateddate,po.poid,b.brname as 'BranchName',po.postatus, warehousename=brf.brname,podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid) as 'ItemQty' ,(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New Request' else o.sstatus end  from branch_master b, branch_master brF,purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferfrom=brF.brid and po.transferto=b.brid and po.vid=0 and  po.transferfrom=" + Session["FRID"].ToString() + "   and po.transferto in (select BRID from branch_master where franchisee=" + radioRequestTYpe.SelectedValue + ") and isnull(po.requisitioner,0)>0 ";
        }

        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            DateTime fromdate = dateformat(txtfromdate.Text.Trim());
            DateTime todate = dateformat(txttodate.Text.Trim());



            todate = todate.AddDays(1);

            query = query + " " + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

        }
        query = query + " order by poid desc";
        ViewState["query"] = query;
        DataTable dt = objdut.GetDataTable(query);

        if (dt.Rows.Count > 0)
        {

            repeter1.DataSource = dt;
            repeter1.DataBind();

            gridview.DataSource = dt;
            gridview.DataBind();
            repeter1.Visible = true;
            imageexcel.Enabled = true;
        }
        else
        {
            lblMsg.Text = "No records found !";
            gridview.DataSource = null;
            repeter1.Visible = false;
            gridview.DataBind();
            imageexcel.Enabled = false;
            gridview.Visible = false;

        }
        dt.Dispose();
    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        if (gridview.Rows.Count > 0)
        {
            string filename = "RequestOrderlist.xls";
            GridViewExportUtil.Export(filename, gridview);
        }
        else
        {


        }

    }
    #endregion





    // Perform Approval for saving details

    protected void tbcreate_Click(object sender, ImageClickEventArgs e)
    {

        tbcreate.Visible = false;
        Table2.Visible = false;

    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

  
    protected void repeter1_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
          int POID = Convert.ToInt32(e.CommandArgument);
        
        if (e.CommandName == "Reject")
        {
            int result = objdut.ExecuteSql("Update Purchase_order set POStatus=10 where poid=" + POID + "");
        }
        FillGrid("sucess");
    }
    protected void searchbt_Click(object sender, ImageClickEventArgs e)
    {
        FillGrid("dd");
    }
    protected void repeter1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        int count = 0;
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            LinkButton Ed1 = (LinkButton)e.Item.FindControl("Ed1");
            HyperLink hyp = (HyperLink)e.Item.FindControl("hyp");
            Label lblpoid = (Label)e.Item.FindControl("lblpoid");
           

            int DisQTY = 0;
            int ROQTY = 0;
            if (Convert.ToInt32(objdut.GetScalar("select count(*) from Purchase_Order where ReqID=" + lblpoid.Text + " ").ToString()) > 0)
            {
                DisQTY = Convert.ToInt32(objdut.GetScalar("select isnull(sum(QTY),0) from Purchase_order_details where POid in (select poid from Purchase_Order where ReqID=" + lblpoid.Text + " )").ToString());
            }
            ROQTY = Convert.ToInt32(objdut.GetScalar("select isnull(sum(QTY),0) from Purchase_order_details where POid =" + lblpoid.Text + "").ToString());
            if (DisQTY == ROQTY)
            {
                hyp.NavigateUrl = "#";
            }
            else
            {
                hyp.NavigateUrl = "GenarateTOfromRO.aspx?id=" + lblpoid.Text;
            }
            
           
        }

    }
}