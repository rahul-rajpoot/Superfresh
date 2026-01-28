using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.UI.HtmlControls;

public partial class DatewiseSellBF : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objut = new Utility();
    DataUtility_Service objDUT_grahak = new DataUtility_Service();
    protected void Page_Load(object sender, EventArgs e)
    {
        string url = Request.Url.ToString();
        if (Session["FRID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            if (Session["FromDate"] != null)
            {
                txtfromdate.Text = Session["FromDate"].ToString();
                txttodate.Text = Session["ToDate"].ToString();
            }
            BindStore();
            bindorder();
        }
    }
    protected void BindStore()
    {
        DataTable dt = objDUT.GetDataTable("Select BRID, BRName=Brname+' ('+brCode+')' from Branch_Master where ParentID="+Session["FRID"]+" order by BrName");
        if (dt.Rows.Count > 0)
        {
            ddlstore.DataSource = dt;
            ddlstore.DataTextField = "BRNAME";
            ddlstore.DataValueField = "BRID";
            ddlstore.DataBind();
            ddlstore.Items.Insert(0,"-- Store --");
        }
    }
    string query;
    protected void bindorder()
    {
        string searchitems = "";
       
        if (txttodate.Text == "" && txtfromdate.Text == "")
        {
            
            txtfromdate.Focus();
            return;
        }
        DateTime loantodate = new DateTime();
        if (txttodate.Text != "" && txtfromdate.Text != "")
        {
            loantodate = dateformat(txttodate.Text.Trim()).AddDays(1);

        }
        query = "select DIDCID='',FranchiseeCommission=(select sum(p.DCommission*pod.Quantity) from Product_master p, Product_order_details pod where pod.ProductID=p.pid and pod.mpoid=po.mpoid),Url=case when po.RMPOID=0 then 'PrintProductinvoice.aspx?id='+cast(po.MPOID as varchar) else 'PrintProductRinvoice.aspx?id='+cast(po.MPOID as varchar) end , po.orderno,po.orderdate,po.Saddress,Smail=po.Semail,(po.SName)as Sname,Sphone=po.SPhone,SPincode=po.spincode,cm.subid,cm.custid,po.brid,po.regno,po.mpoid,pdpmall=b.brcode,cm.custname,cm.custloginid, cm.custemail,cm.custmobile,points=po.totalbv,offerprice=po.totaldp,po.discount as TotalDiscount,taxvalue=isnull(po.TaxAmt,0),po.totalquantity,case when po.status=1 then po.invNo when po.status=0 then 'Pending' when po.status=2 then 'Rejected' else 'Dispatched' end as Invoice,case when isnull(convert(varchar(30),po.invdate,103),'')='' then 'N/A' else convert(varchar(30),po.invdate,103) end as InvoiceDate,po.status ,Address='Store Name: '+b.brname,Address2=b.braddress,Address1=(c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode)  from product_order po ,customer_master cm,branch_master b,state s,city c ,district d where s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid=po.brid  and cm.custid=po.custid and po.status=1";
        //query = "Select S.StateName, StoreType=Case when Br.Franchisee=4 then 'Stock-Point' when br.Franchisee=1 then 'Franchisee' when Br.Franchisee=3 then 'C&F' else 'Store' end ,FranchiseeCommission=dbo.UDF_CommissionAmount(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "'),BR.Commission,StockPointCommission=(dbo.UDF_CommissionAmount(PO.BRID,'" + dateformat(txtfromdate.Text.Trim()) + "','" + loantodate + "')*BR.Commission/100),Fromdate='" + txtfromdate.Text + "', Todate='" + txttodate.Text + "',UnderName=(select BRName+' ('+Brcode+')' from Branch_master where BRID=(select ParentID from Branch_master where BRID=po.BRID)),BRName=BR.Brname+' ('+BR.Brcode+')',PO.BRID, NOOFOrder=count(PO.OrderNo),TotalAmount=Sum(PO.TotalDP),TotalBV=Sum(PO.TotalBV) from Product_order PO, Branch_master BR ,State S where BR.SID=S.SID and PO.BRID=BR.BRID";

        if (txttodate.Text != "" && txtfromdate.Text != "")
        {
            query = query + " and po.orderdate>'" + dateformat(txtfromdate.Text.Trim()) + "' and po.orderdate<'" + loantodate + "'";

        }
        if (ddlstore.SelectedIndex > 0)
        {
            query = query + " and po.BRID='" + ddlstore.SelectedValue + "'";
        }
        else if (Request.QueryString.Count > 0 && Session["FromDate"] != null)
         {
             query = query + "and po.BRID in (" + Request.QueryString[0].ToString() + ")";
         }

        else
        {
            query = query + " and po.BRID  in (select brid from Branch_master where Parentid='" + Convert.ToInt64(Session["FRID"]) + "' union all select BRID from Branch_master where BRID=" + Convert.ToInt64(Session["FRID"]) + ")";
        }
        query = query + " order by po.mpoid desc";
        DataTable dt = objDUT.GetDataTable(query);
        DataView dvDatewise = new DataView(dt);
        if (dt.Rows.Count > 0)
        {
            

            dvDatewise.RowFilter = searchitems;
            GridView2.DataSource = dvDatewise;
            GridView2.DataBind();
            Repeater1.DataSource = dvDatewise;
            Repeater1.DataBind();
        }
        else
        {
            GridView2.DataSource = null;
            GridView2.DataBind();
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
            //LinkButton LinkButton3 = (LinkButton)e.Item.FindControl("LinkButton3");
            Label lblcidDid = (Label)e.Item.FindControl("lblcidDid");
            HiddenField hf_regno = (HiddenField)e.Item.FindControl("hf_regno");
            HiddenField Hiddencustid = (HiddenField)e.Item.FindControl("Hiddencustid");
            HiddenField hf_Sname = (HiddenField)e.Item.FindControl("hf_Sname");
            HiddenField hf_Smail = (HiddenField)e.Item.FindControl("hf_Smail");
            HiddenField hf_Saddress = (HiddenField)e.Item.FindControl("hf_Saddress");
            HiddenField hidnsubid = (HiddenField)e.Item.FindControl("hidnsubid");
            HtmlAnchor anchorDIDCID = (HtmlAnchor)e.Item.FindControl("anchorDIDCID") as HtmlAnchor;
            // HtmlAnchor anchorPDPMALL = (HtmlAnchor)e.Item.FindControl("anchorPDPMALL") as HtmlAnchor;
            Label lblpdpdetails1 = (Label)e.Item.FindControl("lblpdpdetails1") as Label;
            Label lblpdpdetails2 = (Label)e.Item.FindControl("lblpdpdetails2") as Label;
            if (Convert.ToInt32(hidnsubid.Value) == 2)
            {
                lblcidDid.Text = objut.GetLoginId_grahak(Convert.ToInt64(hf_regno.Value)).ToString();
            }
            else if (Convert.ToInt32(hidnsubid.Value) == 1)
            {
                lblcidDid.Text = Hiddencustid.Value;
            }
            else
            {
                lblcidDid.Text = "N/A";
            }
            /*   if (LinkButton3.Text.Trim() == "Pending")
              {
                  LinkButton3.ForeColor = System.Drawing.Color.Gray;
                  LinkButton3.PostBackUrl = "../common/confirmpayment.aspx?id=" + LinkButton3.CommandArgument.ToString();
              }
              else if (LinkButton3.Text.Trim() == "Rejected")
              {
                  LinkButton3.ForeColor = System.Drawing.Color.Red;
                  LinkButton3.Enabled = false;
              }
              else
              {
                  LinkButton3.ForeColor = System.Drawing.Color.Green;
                  LinkButton3.Enabled = false;
              }*/
            //anchorPDPMALL.Attributes["bubbletooltip"] = lblpdpdetails1.Text + "\n" + lblpdpdetails2.Text;
            anchorDIDCID.Attributes["bubbletooltip"] = "Name: " + hf_Sname.Value + "\n" + "Email: " + hf_Smail.Value + "\n" + "Address: " + hf_Saddress.Value; ;
        }
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        txtfromdate.Text = "";
        txttodate.Text = "";
    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        try
        {

            GridViewExportUtil.Export("DatewiseSellReport_List.xls", GridView2);
        }
        catch (Exception ex)
        {
            //lbl.Text = ex.Message;
        }
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        Session.Remove("FromDate");
        Session.Remove("ToDate");
        bindorder();
    }
    protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {

            Label lblcidDid = (Label)e.Row.FindControl("lblcidDidffff");
            Label hf_regno = (Label)e.Row.FindControl("hf_regno");
            Label Hiddencustid = (Label)e.Row.FindControl("Hiddencustid");
            Label hidnsubid = (Label)e.Row.FindControl("hidnsubid");
            if (Convert.ToInt32(hidnsubid.Text) == 1)
            {
                lblcidDid.Text = objut.GetLoginId_grahak(Convert.ToInt64(hf_regno.Text)).ToString();
            }
            else if (Convert.ToInt32(hidnsubid.Text) == 2)
            {
                lblcidDid.Text = Hiddencustid.Text;
            }
            else
            {
                lblcidDid.Text = "N/A";
            }


        }
    }
}