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

public partial class BOA_generateMSSDetils : System.Web.UI.Page
{
    NumberToEnglish ne = new NumberToEnglish();
    double totalbv = 0, footersubtotal = 0, totaldiscount = 0, totalPoits = 0, totaloffer = 0;
    double totabam = 0, totalMRP = 0;
    decimal shipingcharge = 0;
    string n1;
    IndianTime IndiaT = new IndianTime();
    DataTable dt = new DataTable();
    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["ADID"] != null)
        {
        }
        else
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                n1 = Request.QueryString[0].ToString();
                bindwarehosue();
                bindmss();
                bindgrid();
                bindReceivedDispatch(Convert.ToInt64(Request.QueryString[0].ToString()));
            }
         
        }
    }

    protected void bindwarehosue()
    {
        int warehouse = 4;
        string wareHs = "select brid,brname1=brname+'('+brcode+')' from branch_master where BrActive=1 and franchisee=2";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddTware.DataSource = dtware;
            ddTware.DataTextField = "brname1";
            ddTware.DataValueField = "brid";
            ddTware.DataBind();
            ddTware.Items.Insert(0, "- Select Warehouse -");
        }
        ddTware.Enabled = false;
        //ddTware.Items.FindByValue(warehouse.ToString()).Selected=true;
        ddTware.SelectedValue = objdut.GetScalar("select transferfrom from purchase_order where poid=" + n1 + "").ToString();

        DataTable dt_s = objdut.GetDataTable("select w.franchisee,w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,city c where w.distid=c.CTID and w.franchisee=2 and w.brid=" + ddTware.SelectedValue + " and w.SID=s.SID");
        if (dt_s.Rows.Count > 0)
        {
            lblwarenameT.Text = dt_s.Rows[0]["ContactPerson"].ToString();
            lblwaremobileT.Text = dt_s.Rows[0]["mobileno"].ToString();
            lblwareemailT.Text = dt_s.Rows[0]["Emailid"].ToString();
            lblwareHaddressT.Text = dt_s.Rows[0]["brAddress"].ToString();
        }
    }

    protected void bindmss()
    {
        //string mss = Request.QueryString[0];
      string query = "select brid,brname1=brname+'('+brcode+')' from branch_master where BrActive=1  and franchisee=3";
        DataTable ms = objdut.GetDataTable(query);
        if (ms.Rows.Count > 0)
        {
            ddbranch.DataSource = ms;
            ddbranch.DataTextField = "brname1";
            ddbranch.DataValueField = "brid";
            ddbranch.DataBind();
            ddbranch.Items.Insert(0, "- Select MSS -");
        }
        // ddTware.SelectedIndex = warehouse;
       // ddbranch.Items.FindByValue(ddbranch.ToString()).Selected = true;
        ddbranch.Enabled = false;
        ddbranch.SelectedValue = objdut.GetScalar("select transferTo from purchase_order where poid=" + n1 + "").ToString();
        if (ddbranch.SelectedIndex > 0)
        {
            DataTable dt_mss = objdut.GetDataTable("select b.franchisee, brname1=b.brname+'( '+b.brcode+')' ,b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID  and b.brid="+ddbranch.SelectedValue+"");

            if(dt_mss.Rows.Count>0)
            {
                lblbaranchc.Text = dt_mss.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dt_mss.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dt_mss.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dt_mss.Rows[0]["Address"].ToString();
            }
        }
    }

    protected void bindgrid()
    {
        n1 = Request.QueryString[0].ToString();
       // string queryd = @"select p.pid,p.pcode,p.Pname,MRPT=red.MRP*red.qty,MRP=red.MRP,p.ptcid,Piece=case when red.QTY>1 then 'Pieces' else 'Piece' end,Dmargin=RED.PurPrice-RED.VendorCost,DP=RED.PurPrice,RED.QTY ,FP=red.VendorCost,FPT=red.VendorCost*red.QTY,TaxRate=Red.taxrate,red.taxHead from product_master p, re_de_note_details red where red.pid=p.pid and red.re_de_id=" + n1 + "";
        string queryd = @"select p.pid,p.pcode,p.Pname,MRPT=red.MRP*red.qty,MRP=red.MRP,p.ptcid,Piece=case when red.QTY>1 then 'Pieces' else 'Piece' end,Dmargin= RED.Unitprice,DP=RED.Unitprice,RED.QTY ,FP=red.Unitprice,FPT=red.Unitprice*red.QTY,TaxRate=Red.taxrate,taxHead=red.taxname from product_master p, Purchase_order_details red where red.pid=p.pid and red.Poid=" + n1 + "";
       
        DataTable table = objdut.GetDataTable(queryd);
        if (table.Rows.Count > 0)
        {
            GridView1.DataSource = table;
            GridView1.DataBind();
        }
    }
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        //totaloffer = 0;
        //totaldiscount = 0;
        //totabam = 0;
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {

           // Label lblshipqty = (Label)e.Item.FindControl("lblqty");
            TextBox lblshipqty = (TextBox)e.Item.FindControl("lblqty");
            Label lblMRP = (Label)e.Item.FindControl("lblMRP");
            Label lblDP = (Label)e.Item.FindControl("lblDP");
            Label lblDmargin = (Label)e.Item.FindControl("lblDmargin");
            Label lbltax = (Label)e.Item.FindControl("lbltax");
            Label lblFP = (Label)e.Item.FindControl("lblFP");
            Label lblsubtotalFp = (Label)e.Item.FindControl("lblsubtotalFp");
            Label lbltotalmrp = (Label)e.Item.FindControl("lbltotalmrp");
          totalMRP = totalMRP + Convert.ToDouble(lbltotalmrp.Text);
          totaloffer = totaloffer + (Convert.ToDouble(lblshipqty.Text) * Convert.ToDouble(lblDP.Text));

           footersubtotal = footersubtotal + (Convert.ToInt32(lblshipqty.Text) * Convert.ToDouble(lblFP.Text));
          totaldiscount = totaldiscount + (Convert.ToDouble(lblshipqty.Text) * (Convert.ToDouble(lblDP.Text) - Convert.ToDouble(lblFP.Text)));
          totabam = totabam + (Convert.ToDouble(lblsubtotalFp.Text));
         //totalPoits = totalPoits + Convert.ToDouble(lbltotalpoints.Text);
            HiddenField Pid = (HiddenField)e.Item.FindControl("Pid");
        //    totalBillItems = Convert.ToInt32(objdut.GetScalar("select sum(Quantity) from product_order_details where mpoid").ToString());
            int iscombo = Convert.ToInt32(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + Pid.Value + ""));
          if (iscombo == 1)
          {
                lbltax.Text = "N/A";
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                string uu = "select Gpoints=0,GMRP=cd.MRP,Gdiscount=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=isnull(cd.dp,cd.MRP),GtaxAmount=isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + ViewState["PDPSID"].ToString() + ",isnull(cd.dp,cd.mrp)),0), GTRP=0,GTAmount=cd.dp*(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid=" + Pid.Value + " order by cd.dp desc";
                DataTable dtCOM = objdut.GetDataTable(@"select Gpoints=cd.DA,GMRP=cd.quantity*cd.MRP,Gdiscount=(cd.quantity*cd.dp)-cd.DA,Gdiscount1=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=cd.quantity*cd.dp,GtaxAmount=isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + ViewState["PDPSID"].ToString() + ",isnull(cd.dp,cd.mrp)),0), GTRP=0,GTAmount=((cd.quantity*cd.dp)-cd.DA)*" + Convert.ToInt32(lblshipqty.Text) + ",GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid=" + Pid.Value + " order by cd.dp desc");
                GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                if (dtCOM.Rows.Count > 0)
                {
                    GridView2.DataSource = dtCOM;
                    GridView2.DataBind();
                    GridView2.Visible = true;
                    trcombo.Visible = true;
                }


            }
        }
        if (e.Item.ItemType == ListItemType.Footer)
        {

          //  lbldiscount.Text = string.Format("{0:f}", totalMRP - totabam);
           // /lbltaxicludsubtotal.Text = string.Format("{0:f}", footersubtotal);

            Label footerlbltotalRP = (Label)e.Item.FindControl("footerlbltotalRP");

           //lblSubTotal.Text = string.Format("{0:f}", totalMRP);

            footerlbltotalRP.Text = string.Format("{0:f}", footersubtotal);
            lblSubT.Text = string.Format("{0:f}", footersubtotal);
            lbltotalnet.Text = string.Format("{0:f}", footersubtotal);
            double subtotl=Convert.ToDouble( string.Format("{0:f}", footersubtotal));
            double nettotal = Convert.ToDouble(string.Format("{0:f}", footersubtotal));
            lblDiscount.Text =Convert.ToString(nettotal - subtotl);

            lblGT.Text = string.Format("{0:f}", nettotal + 0);
        //    lbltaxincludtotal.Text = string.Format("{0:f}", footersubtotal);
             //  lbAmtWords.Text = ne.changeCurrencyToWords(string.Format("{0:f}", footersubtotal));
        }
    }

    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {

    }


    private void bindReceivedDispatch(Int64 poid)
    {


        // Bind Grid Notes
        DataTable dtRec = objdut.GetDataTable("select * from RE_de_Note where Note_type='TDN' and POID=" + poid + "");
        if (dtRec.Rows.Count > 0)
        {
            GridView3.DataSource = dtRec;
            GridView3.DataBind();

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
                angrHypership.Attributes["href"] = "ShippedDispatched.aspx?id=" + lblredeid.Text;
                angrHyperdispatch.Attributes["href"] = "#";
                angrHypership.Attributes["bubbletooltip1"] = "Pending shipp, click to shipp";
                lblstatus.Text = "Pending Shipp";
                HpyLinkofReceiving.Text = "NO";
                lblship.Text = "Click";
                //angrHyperdispatch.Attributes["bubbletooltip"] = ViewState["dis"].ToString();
            }
            if (restatus == 1)
            {

                angrHyperdispatch.Attributes["href"] = "TransferDeliveryNote.aspx?id=" + lblredeid.Text;
                //angrHyperdispatch.Attributes["bubbletooltip"] = ViewState["dis"].ToString();
                angrHypership.Attributes["href"] = "#";
                angrHyperrev.Attributes["href"] = "RecevedNoteBranchSide.aspx?id=" + lblredeid.Text;
                lblstatus.Text = "Pending Receive";
                lblship.Text = "Shipped";
                angrHypership.Attributes.Clear();
                //angrHypership.Attributes["color"] = "#389Bc5";

            }
            if (restatus == 2)
            {
                angrHyperdispatch.Attributes["href"] = "TransferDeliveryNote.aspx?id=" + lblredeid.Text;
                angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + lblredeid.Text;
                HpyLinkofReceiving.Text = "Generated";
                lblstatus.Text = "Received";
                angrHypership.InnerText = "Shipped";

            }

            DataTable shpdata = objdut.GetDataTable("select re.Re_de_ID,re.NoteCode,re.InvoiceNo,itemQTy=(select count(*) from re_de_note_details red where red.re_de_id=re.re_de_id),noOfQTy=(select sum(red.qty) from re_de_note_details red where red.re_de_id=re.re_de_id) from re_de_note re where  re.poid=" + n1 + "  and re.Note_Type in ('TIN') AND RE.RE_DE_ID_TDN=" + lblredeid.Text + "  ");
            if (shpdata.Rows.Count > 0)
            {
                //if (franchisee == 1)
                //{

                    grdAnchorInvoice.Attributes["href"] = "PrintFranchiseeInvoice.aspx?id=" + shpdata.Rows[0]["Re_de_ID"].ToString();
                    angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + shpdata.Rows[0]["Re_de_ID"].ToString();
                    lblinvoice.Text = shpdata.Rows[0]["InvoiceNo"].ToString();
                //}
                //else
                //{
                //    angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + shpdata.Rows[0]["Re_de_ID"].ToString();
                //    grdAnchorInvoice.Attributes.Clear();
                //    lblinvoice.Text = "N/A";
                //}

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

    protected void txtQTY_TextChanged(object sender, EventArgs e)
    {
        TextBox txtQTY = (TextBox)sender;
        RepeaterItem indexItem = ((RepeaterItem)((TextBox)sender).NamingContainer);
        int index = indexItem.ItemIndex;
        //  Label lblfp = (Label)GridView1.Items[index].FindControl("lblfp");

        Label lblMRP = (Label)GridView1.Items[index].FindControl("lblMRP");
        TextBox lblshipqty = (TextBox)GridView1.Items[index].FindControl("lblqty");
        Label lblFP = (Label)GridView1.Items[index].FindControl("lblFP");
        Label lblDP = (Label)GridView1.Items[index].FindControl("lblDP");
        Label lblsubtotalFp = (Label)GridView1.Items[index].FindControl("lblsubtotalFp");
       // CheckBox checkrow = (CheckBox)GridView1.Items[index].FindControl("checkrow");
        if (lblshipqty.Text != "" && lblshipqty.Text != "0")
        {
           // checkrow.Checked = true;
            totaloffer = totaloffer + (Convert.ToDouble(lblshipqty.Text) * Convert.ToDouble(lblDP.Text));
            showDetails();
        }
        else
        {
            if (txtQTY.Text == "")
                txtQTY.Text = "0";
           // checkrow.Checked = false;
           showDetails();
            lblMsg.Text = "Enter valid quantity !";
        }

    }

    protected void showDetails()
    {
        totaloffer = 0;
        
        foreach (RepeaterItem ri in GridView1.Items)
        {

            Label lblMRP = (Label)ri.FindControl("lblMRP");
            TextBox lblshipqty = (TextBox)ri.FindControl("lblqty");
            Label lblFP = (Label)ri.FindControl("lblFP");
            Label lblDP = (Label)ri.FindControl("lblDP");
            Label lblsubtotalFp = (Label)ri.FindControl("lblsubtotalFp");
            TextBox txtqty = (TextBox)ri.FindControl("txtqty");
            txtqty.Text = lblshipqty.Text;
            lblsubtotalFp.Text = Convert.ToString((Convert.ToDouble(lblshipqty.Text) * Convert.ToDouble(lblFP.Text)));

            totaloffer = totaloffer + (Convert.ToDouble(lblshipqty.Text) * Convert.ToDouble(lblFP.Text));
        }
        lblSubT.Text = string.Format("{0:f}", totaloffer).ToString();
        lbltotalnet.Text = string.Format("{0:f}", totaloffer).ToString();
        lblDiscount.Text =string.Format("{0:f}", (Convert.ToDecimal(totaloffer) - Convert.ToDecimal(totaloffer))).ToString();
        lblGT.Text = (Convert.ToDecimal(totaloffer) + Convert.ToDecimal( lblhandling.Text.Trim())).ToString();
    }
    protected void text_handlingcharge(object sender, EventArgs e)
    {
        lblGT.Text = (Convert.ToDecimal(lblGT.Text) + Convert.ToDecimal(lblhandling.Text.Trim())).ToString();
    }
    protected void cform_CheckedChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void ddTware_SelectedIndexChanged(object sender, EventArgs e)
    {
        DataTable dt_s = objdut.GetDataTable("select w.franchisee,w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,city c where w.distid=c.CTID and w.franchisee=3 and w.brid=" + n1 + " and w.SID=s.SID");
        if (dt_s.Rows.Count > 0)
        {
            lblwarenameT.Text = dt_s.Rows[0]["ContactPerson"].ToString();
            lblwaremobileT.Text = dt_s.Rows[0]["mobileno"].ToString();
            lblwareemailT.Text = dt_s.Rows[0]["Emailid"].ToString();
            lblwareHaddressT.Text = dt_s.Rows[0]["brAddress"].ToString();

        }
    }
}