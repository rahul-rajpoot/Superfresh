using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.UI.HtmlControls;

public partial class DatewisesellReportCNF : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objut = new Utility();
    DataUtility_Service objDUT_grahak = new DataUtility_Service();
    decimal TotalpointsFooter = 0, TotalDiscountFooter = 0, TotaltaxFooter = 0, TotalofferFooter = 0, TotalMEFooter = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        string url = Request.Url.ToString();
        if (Session["CNF"] == null)
        {
            Response.Redirect("~/Store");
        }
        if (!IsPostBack)
        {
            txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-2));
            Bind_Mall();
            BindsGrid();
        }
    }
    protected void Bind_Mall()
    {
        ddlpdpmall.Items.Clear();
        DataTable dt_mall = objDUT.GetDataTable("select brid, brname=brname+'('+brcode+')' from branch_master where bractive=1 and franchisee in(1,4) and isdeleted=0 and parentid='" + Session["CNF"].ToString() + "' order by brname");
        if (dt_mall.Rows.Count > 0)
        {
            ddlpdpmall.DataSource = dt_mall;
            ddlpdpmall.DataTextField = "brname";
            ddlpdpmall.DataValueField = "brid";
            ddlpdpmall.DataBind();
        }
        ddlpdpmall.Items.Insert(0, new ListItem("--- Store ---", "0"));
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }


    protected void ImgBtnSubmit_Click(object sender, ImageClickEventArgs e)
    {
        BindsGrid();
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {

    }

    protected void BindsGrid()
    {
        string query = "";
        query = "select M.Loginid, StoreType=case when b.Franchisee=1 then 'Franchisee' when b.Franchisee=3 then 'C&F' when b.Franchisee=4 then 'Stock Point' else 'Branch' end, UnderName=(select BRName from Branch_master where BRID=(select ParentID from Branch_master where BRID=po.BRID)), DIDCID='', " +
            "Url=case when po.RMPOID=0 then 'PrintProductinvoice.aspx?id='+cast(po.MPOID as varchar) else 'PrintProductRinvoice.aspx?id='+cast(po.MPOID as varchar) end, po.totalBV, po.orderno, po.orderdate, po.Saddress, Smail=po.Semail, (po.SName)as Sname," +
            " Sphone=po.SPhone, SPincode=po.spincode, po.brid, po.regno, po.mpoid, pdpmall=b.brcode, po.semail, po.Sname, po.SPhone, " +
            "points=po.totalbv, offerprice=po.totaldp, (select sum(discount) from product_order_details where mpoid=po.mpoid) as TotalDiscount, " +
            "taxvalue=isnull(po.TaxAmt,0), po.totalquantity, case when po.status=1 then po.invNo when po.status=0 then 'Pending' when po.status=2 then 'Rejected' when po.status=4 then 'Patially Return' else 'Dispatched' end as Invoice, " +
            "case when isnull(convert(varchar(30),po.invdate,103),'')='' then 'N/A' else convert(varchar(30),po.invdate,103) end as InvoiceDate, po.status , Address='PDP (B) Name: '+b.brname, Address2=b.braddress, " +
            "Address1=(B.OCity +', '+s.statename+'-'+b.pincode) from product_order po join member_master M on po.regno=M.regno join branch_master b on b.brid=po.brid join state s on s.sid=b.sid  where po.status=1 ";

        if (txttodate.Text != "" && txtfromdate.Text != "")
        {
            DateTime loantodate = dateformat(txttodate.Text.Trim()).AddDays(1);
            dateformat(txtfromdate.Text.Trim()).AddDays(-1);

            query = query + " and  po.orderdate>'" + dateformat(txtfromdate.Text.Trim()) + "' and po.orderdate<='" + loantodate.AddDays(1) + "'";

        }
        if (ddlpdpmall.SelectedIndex > 0)
        {

            query = query + " and po.BRID =" + ddlpdpmall.SelectedValue + "";
        }
        else {
            query = query + " and po.BRID in (select BRID from Branch_master where ParentID = " + Session["CNF"] + ")";
        }


        query = query + " order by po.brid asc";
        DataTable dt = objDUT.GetDataTable(query);
        DataView dvDatewise = new DataView(dt);
        if (dt.Rows.Count > 0)
        {
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
            gv1.DataSource = dt;
            gv1.DataBind();

            Session["FromDate"] = null;
            Session["ToDate"] = null;
        }
        else
        {
            Repeater1.DataSource = null;
            Repeater1.DataBind();
        }
        dt.Dispose();
        //DateTime loantodate = new DateTime();
        //DateTime fromdate = new DateTime();
        //if (txttodate.Text != "" && txtfromdate.Text != "")
        //{
        //    loantodate = dateformat(txttodate.Text.Trim()).AddDays(1);
        //    fromdate = dateformat(txtfromdate.Text.Trim()).AddDays(-1);

        //}
        //string query = "select distinct po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',(select sum(red.qty) from purchase_order_details red where red.poid=po.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom='"+ Session["CNF"].ToString() +"' and po.transferto in (select brid from branch_master where franchisee=1)";
        //if (txtfromdate.Text.Trim() != "")
        //{
        //    query += query + " and po.podate>'" + loantodate + "' and po.podate<'" + dateformat(txttodate.Text.Trim()) + "'";
        //}
        //if (ddlpdpmall.SelectedIndex > 0)
        //{
        //    query += query + " and b.brid='" + ddlpdpmall.SelectedValue + "'";
        //}
        //DataTable dt = objDUT.GetDataTable(query);
        //if (dt.Rows.Count > 0)
        //{
        //    repeter1.DataSource = dt;
        //    repeter1.DataBind();
        //}
    }
    //protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    //{

    //}

    protected void repeter1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpoid = (Label)e.Item.FindControl("lblpoid");
            Label lblinvoice = (Label)e.Item.FindControl("lblinvoice");
            Label lblItemQty = (Label)e.Item.FindControl("lblItemQty");
            Label lblQTY = (Label)e.Item.FindControl("lblQTY");
            Label lblstatus = (Label)e.Item.FindControl("lblstatus");

            HtmlAnchor grdAnchor = (HtmlAnchor)e.Item.FindControl("grdAnchor");
            int checkShippment = Convert.ToInt32(objDUT.GetScalar("select count(*) from re_de_note where poid=" + lblpoid.Text + "  and Note_Type='TIN'").ToString());
            if (checkShippment > 0)
            {
                DataTable shpdata = objDUT.GetDataTable("select re.Re_de_ID,re.NoteCode,re.InvoiceNo,itemQTy=(select count(*) from re_de_note_details red where red.re_de_id=re.re_de_id),noOfQTy=(select sum(red.qty) from re_de_note_details red where red.re_de_id=re.re_de_id) from re_de_note re where  re.poid=" + lblpoid.Text + "  and re.Note_Type='TIN' ");
                if (shpdata.Rows.Count > 0)
                {
                    lblinvoice.Text = "GET INVOICES";
                    grdAnchor.Attributes["href"] = "getInvoice.aspx?id=" + lblpoid.Text;
                }
            }
            else
            {
                lblinvoice.Text = "N/A";
                grdAnchor.Attributes.Clear();
            }
        }
    }
}