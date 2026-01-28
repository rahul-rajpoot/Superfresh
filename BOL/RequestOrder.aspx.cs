using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class LOC_RequestOrder : System.Web.UI.Page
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
        if (Session["LOGID"] != null)
        {
        }
        else
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            Session.Remove("Data");
            Session.Remove("ROData");
            FillGrid("");
        }


    }

    # region Execl
    protected void FillGrid(string q)
    {
        string query = "";
        if (radioRequestTYpe.SelectedValue == "3")
        {
            query = "select distinct EditPOID=case when po.postatus=0 then 'Rejected' else '' end, GenerateText=case when po.postatus=0 then 'Generate Order'  when po.postatus=20 then 'Next Generate TO' else 'N/A' end, URL=case when po.postatus=0 then 'GenarateTOfromRO.aspx?id='+cast(po.POID as varchar) else '' end, po.PONumber,po.poGenerateddate,po.poid,b.brname as 'BranchName',po.postatus, warehousename='N/A',podate=Convert(varchar,po.podate,103),po.Qty AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New Request' else o.sstatus end  from branch_master b, purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=0 and po.Requisitioner=0 and in (select BRID from branch_master where  and ParentID in (1,0)) ";
        }
        else
        {
            query = "select distinct EditPOID=case when po.postatus=0 then 'Rejected' else '' end, GenerateText=case when po.postatus=0 then 'Generate Order'  when po.postatus=20 then 'Next Generate TO' else 'N/A' end, URL=case when po.postatus=0 then 'GenarateTOfromRO.aspx?id='+cast(po.POID as varchar) else '' end, po.PONumber,po.poGenerateddate,po.poid,b.brname as 'BranchName',po.postatus, warehousename='N/A',podate=Convert(varchar,po.podate,103),po.Qty AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New Request' else o.sstatus end  from branch_master b, purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=0 and po.Requisitioner=0 and po.transferto in (select BRID from branch_master where franchisee=" + radioRequestTYpe.SelectedValue + " and ParentID in (1,0))  ";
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