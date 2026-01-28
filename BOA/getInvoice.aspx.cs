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
public partial class HO_getInvoice : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            { 
                ViewState["purchaseid"] = Request.QueryString[0].ToString();
                ViewState["Franchisee"] = objdut.GetScalar("SELECT b.franchisee  FROM PURCHASE_ORDER po,branch_master b WHERE b.brid=po.transferTO and po.POID=" + ViewState["purchaseid"].ToString() + "").ToString();

                bindReceivedDispatch(Convert.ToInt64(Request.QueryString[0].ToString()));
            }
        }

    }

    private void bindReceivedDispatch(Int64 poid)
    {

        
        // Bind Grid Notes
        DataTable dtRec = objdut.GetDataTable("select * from RE_de_Note where Note_type='TDN' and POID=" + poid + "");
        if (dtRec.Rows.Count > 0)
        {
            GridView1.DataSource = dtRec;
            GridView1.DataBind();

        }
        
    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            ViewState["dis"] = "";
         
            Label HpyLinkofReceiving = (Label)e.Row.FindControl("HpyLinkofReceiving");
            HtmlAnchor angrHyperdispatch = (HtmlAnchor)e.Row.FindControl("angrHyperdispatch");
            HtmlAnchor angrHypership = (HtmlAnchor)e.Row.FindControl("angrHypership");
            HtmlAnchor angrHyperrev = (HtmlAnchor)e.Row.FindControl("angrHyperrev");
            Label lblredeid = (Label)e.Row.FindControl("lblredeid");
            Label lblship = (Label)e.Row.FindControl("lblship");
            Label lblNoteCode = (Label)e.Row.FindControl("lblNoteCode");
            Label lblstatus = (Label)e.Row.FindControl("lblstatus");
            Label lblinvoice = (Label)e.Row.FindControl("lblinvoice");
            HtmlAnchor grdAnchorInvoice = (HtmlAnchor)e.Row.FindControl("grdAnchorInvoice");
            int restatus = Convert.ToInt32(lblstatus.Text);
            if (restatus == 0)
            {
                grdAnchorInvoice.Attributes.Clear();
                lblinvoice.Text = "N/A";
                //angrHypership.Attributes["href"] = "ShippedDispatched.aspx?id=" + lblredeid.Text;
                angrHyperdispatch.Attributes["href"] = "#";
                angrHypership.Attributes["bubbletooltip1"] = "Pending shipp, click to shipp";
                lblstatus.Text = "Pending Shipp";
                HpyLinkofReceiving.Text = "NO";
                lblship.Text = "Click";
                //angrHyperdispatch.Attributes["bubbletooltip"] = ViewState["dis"].ToString();
            }
            if (restatus == 1)
            {

                //angrHyperdispatch.Attributes["href"] = "TransferDeliveryNote.aspx?id=" + lblredeid.Text;
                //angrHyperdispatch.Attributes["bubbletooltip"] = ViewState["dis"].ToString();
                angrHypership.Attributes["href"] = "#";
               // angrHyperrev.Attributes["href"] = "RecevedNoteBranchSide.aspx?id=" + lblredeid.Text;
                lblstatus.Text = "Pending Receive";
                lblship.Text = "Shipped";
                angrHypership.Attributes.Clear();
                //angrHypership.Attributes["color"] = "#389Bc5";

            }
            if (restatus == 2)
            {
               // angrHyperdispatch.Attributes["href"] = "TransferDeliveryNote.aspx?id=" + lblredeid.Text;
               // angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + lblredeid.Text;
                HpyLinkofReceiving.Text = "Generated";
                lblstatus.Text = "Received";
                angrHypership.InnerText = "Shipped";

            }

            DataTable shpdata = objdut.GetDataTable("select re.Re_de_ID,re.NoteCode,re.InvoiceNo,itemQTy=(select count(*) from re_de_note_details red where red.re_de_id=re.re_de_id),noOfQTy=(select sum(red.qty) from re_de_note_details red where red.re_de_id=re.re_de_id) from re_de_note re where  re.poid=" + ViewState["purchaseid"].ToString() + "  and re.Note_Type in ('TIN') AND RE.RE_DE_ID_TDN=" + lblredeid.Text + "  ");
            if (shpdata.Rows.Count > 0)
            {
                if (ViewState["Franchisee"].ToString() == "1")
                {

                    grdAnchorInvoice.Attributes["href"] = "PrintFranchiseeInvoice.aspx?id=" +  shpdata.Rows[0]["Re_de_ID"].ToString();
                   // angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" +   shpdata.Rows[0]["Re_de_ID"].ToString();
                    lblinvoice.Text = shpdata.Rows[0]["InvoiceNo"].ToString();
                }
                else if (ViewState["Franchisee"].ToString() == "4")
                {

                    grdAnchorInvoice.Attributes["href"] = "PrintFranchiseeInvoice.aspx?id=" + shpdata.Rows[0]["Re_de_ID"].ToString();
                    // angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" +   shpdata.Rows[0]["Re_de_ID"].ToString();
                    lblinvoice.Text = shpdata.Rows[0]["InvoiceNo"].ToString();
                }
                else
                {
                    angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + shpdata.Rows[0]["Re_de_ID"].ToString();
                    grdAnchorInvoice.Attributes.Clear();
                    lblinvoice.Text = "N/A";
                }

                //if (ViewState["Franchisee"].ToString() == "1")
                //{

                //    grdAnchorInvoice.Attributes["href"] = "PrintFranchiseeInvoice.aspx?id=" + lblredeid.Text;// shpdata.Rows[0]["Re_de_ID"].ToString();
                //    angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + lblredeid.Text;// shpdata.Rows[0]["Re_de_ID"].ToString();
                //    lblinvoice.Text = shpdata.Rows[0]["InvoiceNo"].ToString();
                //}
                //else
                //{
                //    angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + lblredeid.Text;// shpdata.Rows[0]["Re_de_ID"].ToString();
                //    grdAnchorInvoice.Attributes.Clear();
                //    lblinvoice.Text = "N/A";
                //}
            }
            else
            {
                grdAnchorInvoice.Attributes.Clear();
                lblinvoice.Text = "N/A";
            }
            

        }
    }
}