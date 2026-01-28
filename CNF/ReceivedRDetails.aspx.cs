using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Xml;
using System.Configuration;
using System.Web.UI.HtmlControls;


public partial class MDSS_ReceivedRDetails : System.Web.UI.Page
{
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    TOPOManagement OBJTOPO = new TOPOManagement();
    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    decimal totalmrp = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0, GR=0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["CNF"] == null)
        {
            Response.Redirect("~/Store/Login.aspx");
        }
        if (!IsPostBack)
        {
            lblcontactFP.Text = "N/A";
            lblmobileF.Text = "N/A";
            lblFAddress.Text = "N/A";
            lblcontactCP.Text = "N/A";
            lblmobileT.Text = "N/A";
            lblCAddress.Text = "N/A";


            if (Request.QueryString.Count > 0)
            {

                ViewState["purchaseid"] = Request.QueryString[0].ToString();
                bindOrderStatus();
                DataTable PODT = objdut.GetDataTable("select podate,cform,FForm, POnumber,transferfrom,transferTO,POStatus from Purchase_order where POID=" + ViewState["purchaseid"].ToString() + "");
                if (Convert.ToInt32(PODT.Rows[0]["POStatus"]) == 2)
                {
                    btnsubmit.Enabled = false;
                }
                if (Convert.ToBoolean(PODT.Rows[0]["cform"].ToString()) == true)
                {
                    cform.Checked = true;
                }
                else
                {
                    cform.Checked = false;
                }
                if (Convert.ToInt32(PODT.Rows[0]["FForm"].ToString()) == 1)
                {
                    //FForm.Checked = true;
                }
                else
                {
                    // FForm.Checked = false;
                }
                bindgrid(Request.QueryString[0].ToString());
                int sourseSID = OBJTOPO.GetSID(Convert.ToInt64(ddTware.SelectedValue), "BRANCH");
                int ToSID = OBJTOPO.GetSID(Convert.ToInt64(ddlMSP.SelectedValue), "BRANCH");
                if (sourseSID != ToSID)
                {
                    lblstatetsnmessage.Text = " (Inter State)";
                }
                else
                {
                    lblstatetsnmessage.Text = "";
                }
                bindReceivedDispatch(Convert.ToInt64(Request.QueryString[0].ToString()));
            }
        }
    }
    private void bindReceivedDispatch(Int64 poid)
    {

        int POstatusCheck = Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where Poid=" + ViewState["purchaseid"].ToString() + ""));
        if (POstatusCheck != 0)
        {

            foreach (RepeaterItem ri in StateGrid.Items)
            {
                Label lblpid = (Label)ri.FindControl("lblpid");

                //int TOTALRQq1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(POD.Qty),0) from Purchase_Order PO, Purchase_Order_Details POD where POD.POID=PO.POID and PO.poid=" + poid + " and POD.PID=" + lblpid.Text + ""));

                //int TOTALDq2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(Qty),0) from re_de_note PD, re_de_note_Details PDN where PDN.RE_DE_ID=PD.RE_DE_ID and PD.poid=" + poid + "  and PD.note_Type='TDN' and PDN.PID=" + lblpid.Text + ""));
                int TOTALRQq1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(POD.Qty),0) from Purchase_Order PO, Purchase_Order_Details POD where POD.POID=PO.POID and PO.poid=" + poid + ""));

                int TOTALDq2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(Qty),0) from re_de_note PD, re_de_note_Details PDN where PDN.RE_DE_ID=PD.RE_DE_ID and PD.poid=" + poid + "  and PD.note_Type='TDN' "));

                int qty = TOTALRQq1 - TOTALDq2;
                if (TOTALRQq1 == TOTALDq2)
                {
                    HpDispatch.Visible = false;
                    HpDispatch.NavigateUrl = "DispatchNoteFranchisee.aspx?id=" + poid;
                }
                else
                {
                    HpDispatch.Visible = true;
                    HpDispatch.NavigateUrl = "DispatchNoteFranchisee.aspx?id=" + poid;
                }
            }
            //}
        }
        else
        {
            HpDispatch.Visible = false;
        }
        // Bind Grid Notes
        DataTable dtRec = objdut.GetDataTable("select * from RE_de_Note where Note_type='TDN' and POID=" + poid + " order by RE_de_ID");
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
            string Genearatedby = "";
            string Genearatedremark = "";
            string Username = "";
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
                angrHypership.Attributes["href"] = "ShippedFranchDispatched.aspx?id=" + lblredeid.Text;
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
                angrHyperrev.Attributes["href"] = "RecevedNoteFranchSide.aspx?id=" + lblredeid.Text;
                lblstatus.Text = "Pending Receive";
                lblship.Text = "Shipped";
                angrHypership.Attributes.Clear();
                //angrHypership.Attributes["color"] = "#389Bc5";

            }
            if (restatus == 2)
            {
                //angrHyperdispatch.Attributes["href"] = "TransferDeliveryNote.aspx?id=" + lblredeid.Text;
                // angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + lblredeid.Text;
                HpyLinkofReceiving.Text = "Generated";
                lblstatus.Text = "Received";
                angrHypership.InnerText = "Shipped";

            }

            DataTable shpdata = objdut.GetDataTable("select re.Re_de_ID,re.NoteCode,re.InvoiceNo,itemQTy=(select count(*) from re_de_note_details red where red.re_de_id=re.re_de_id),noOfQTy=(select sum(red.qty) from re_de_note_details red where red.re_de_id=re.re_de_id) from re_de_note re where  re.poid=" + ViewState["purchaseid"].ToString() + "  and re.Note_Type in ('TIN','TSN') AND RE.RE_DE_ID_TDN=" + lblredeid.Text + "  ");
            if (shpdata.Rows.Count > 0)
            {
                //if (ViewState["Franchisee"].ToString() == "1")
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
            }
            else
            {
                grdAnchorInvoice.Attributes.Clear();
                lblinvoice.Text = "N/A";
            }
            DataTable dtStatus = objdut.GetDataTable("Select * from Order_Status_history where  poid=" + ViewState["purchaseid"].ToString() + " and RE_DE_Id=" + lblredeid.Text + " and ocaption in ('shipped','partiallyshipped','dispatch','received') order by OSHID");
            if (dtStatus.Rows.Count > 0)
            {
                foreach (DataRow dr in dtStatus.Rows)
                {
                    if (dr["ocaption"].ToString() == "dispatch")
                    {
                        GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                        if (GR > 0)
                            Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        else
                            Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                        Genearatedby = "Dispatch Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHyperdispatch.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";
                        //angrHyperdispatch.Attributes["background"] = "#67ADFC";
                        ViewState["dis"] = Genearatedby + Genearatedremark + "\n";
                    }
                    if (dr["ocaption"].ToString() == "shipped")
                    {
                        GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                        if (GR > 0)
                            Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        else
                            Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                        Genearatedby = "Shipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHypership.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";

                    }
                    if (dr["ocaption"].ToString() == "partiallyshipped")
                    {
                        GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                        if (GR > 0)
                            Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        else
                            Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                        Genearatedby = "Partially shipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHypership.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";
                        //angrHyperdispatch.Attributes["bubbletooltip"] = ViewState["dis"].ToString();
                    }
                    if (dr["ocaption"].ToString() == "received")
                    {
                        GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                        if (GR > 0)
                            Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        else
                            Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                        Genearatedby = "Received Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHyperrev.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";
                        // angrHyperdispatch.Attributes["bubbletooltip"] = ViewState["dis"].ToString();
                    }
                }
            }
            else
            {
                // angrHyperdispatch.Attributes["bubbletooltip"] = "Dispatch is pending !";
            }



        }
    }
    protected void bindOrderStatus()
    {

        ViewState["notchange"] = "";
        ViewState["partial"] = "";
        ViewState["partialR"] = "";
        ViewState["partialrecievedOLD"] = "";
        ViewState["partialrecieved"] = "";
        ViewState["dipatchold"] = "";
        ViewState["dipatch"] = "";
        int countdispatch = 0, countship = 0, countReceive = 0;
        string Orderstatusgame = "";
        HFlastStatus.Value = "0";
        //_____________________________________________
        string ststus = "0";

        DataTable dtStatus = objdut.GetDataTable("Select * from Order_Status_history where  poid=" + ViewState["purchaseid"].ToString() + " order by OSHID");
        if (dtStatus.Rows.Count >= 1)
        {

            foreach (DataRow dr in dtStatus.Rows)
            {
                // Set Of Tooltips

                string Genearatedby = "";

                string Genearatedremark = "";
                //string Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                string Username = "";
                GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                if (GR > 0)
                    Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                else
                    Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                if (dr["ocaption"].ToString() == "approved")
                {
                    ViewState["enabletextQty"] = "yes";
                    ViewState["notchange"] = "Statusisapproved";
                    Genearatedby = "Approved by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ")";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "dispatch")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    Genearatedby = "Dispatched Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                    if (countdispatch == 0)
                    {
                        ViewState["dipatchold"] = Toltips.Text;
                    }
                    else
                    {
                        Genearatedby = "* Dispatched Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + "), " + dr["Remarks"].ToString() + " ";

                        Toltips.Text = Genearatedby + "\n";
                        ViewState["dipatch"] = ViewState["dipatch"].ToString() + Toltips.Text;
                    }
                    countdispatch = countdispatch + 1;
                }
                if (dr["ocaption"].ToString() == "partiallyshipped")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    Genearatedby = "Partiallyshipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                    HyperLink2.Text = "Partially Shipped";
                    if (countship == 0)
                    {
                        ViewState["partial"] = Toltips.Text;
                    }
                    else
                    {
                        Genearatedby = "* Partiallyshipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + "), " + dr["Remarks"].ToString() + " ";

                        Toltips.Text = Genearatedby + "\n";
                        ViewState["partial"] = ViewState["partial"].ToString() + Toltips.Text;
                    }
                    countship = countship + 1;

                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    Genearatedby = "Shipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                    HyperLink2.Text = "Shipped";

                }
                if (dr["ocaption"].ToString() == "partiallyreceived")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    Genearatedby = "Partiallyreceived Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                    HyperLink3.Text = "Partially Received";

                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                    if (countReceive == 0)
                    {
                        ViewState["partialrecievedOLD"] = Toltips.Text;
                    }
                    else
                    {
                        Genearatedby = "* Partiallyrecieved Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + "), " + dr["Remarks"].ToString() + " ";

                        Toltips.Text = Genearatedby + "\n";
                        ViewState["partialrecieved"] = ViewState["partialrecieved"].ToString() + Toltips.Text;
                    }
                    countReceive = countReceive + 1;

                }
                if (dr["ocaption"].ToString() == "received")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    Genearatedby = "Received Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                //End
                string ocaption = "";
                HFlastStatus.Value = dr["statusID"].ToString();

                ststus += "," + dr["statusID"].ToString();

                if (dr["ocaption"].ToString() == "approved")
                {
                    lblApprove.ForeColor = System.Drawing.Color.FromName("#389Bc5");

                    angrApprove.Attributes["bubbletooltip"] = Toltips.Text;
                    Orderstatusgame = "approved";
                    HpDispatch.NavigateUrl = "DispatchNoteBranchSide.aspx?id=" + ViewState["purchaseid"].ToString();
                    divfordispatch.Visible = true;
                    HpDispatch.Visible = true;
                    HpDispatch.Enabled = true;


                }
                if (dr["ocaption"].ToString() == "reject")
                {
                    btnsubmit.Enabled = false;
                }
                if (dr["ocaption"].ToString() == "dispatch")
                {
                    HyperLink1.ForeColor = System.Drawing.Color.FromName("#389Bc5");

                    Orderstatusgame = "dispatch";
                    if (countdispatch > 0)
                    {
                        angerSend.Attributes["bubbletooltip"] = ViewState["dipatchold"].ToString() + ViewState["dipatch"].ToString();
                    }
                    else
                    {
                        angerSend.Attributes["bubbletooltip"] = Toltips.Text;

                    }
                }
                if (dr["ocaption"].ToString() == "partiallyshipped")
                {
                    HyperLink2.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    if (countship > 0)
                    {
                        angerShip.Attributes["bubbletooltip"] = ViewState["partialR"].ToString() + ViewState["partial"].ToString();
                    }
                    else
                    {
                        angerShip.Attributes["bubbletooltip"] = Toltips.Text;

                    }
                    HyperLink2.Text = "Partiallyshipped";
                    //angerShip.Attributes["bubbletooltip"] = Toltips.Text;
                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    HyperLink2.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    // HyperLink2.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    angerShip.Attributes["bubbletooltip"] = ViewState["partial"].ToString() + Toltips.Text;
                    HyperLink2.Text = "Shipped";
                    // hyp1.Visible = true;
                }
                if (dr["ocaption"].ToString() == "shipmentdelayed")
                {
                    HyperLink2.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    HyperLink2.ToolTip = "" + dr["Remarks"].ToString();

                }
                if (dr["ocaption"].ToString() == "partiallyreceived")
                {
                    HyperLink3.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    ViewState["partialrecheived"] = Toltips.Text;
                    if (countReceive > 0)
                    {
                        angerrecved.Attributes["bubbletooltip"] = ViewState["partialrecievedOLD"].ToString() + ViewState["partialrecieved"].ToString();
                    }
                    else
                    {
                        angerrecved.Attributes["bubbletooltip"] = Toltips.Text;

                    }

                }
                if (dr["ocaption"].ToString() == "received")
                {
                    HyperLink3.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    HyperLink3.Text = "Received";
                    //LinkButton4.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    angerrecved.Attributes["bubbletooltip"] = ViewState["partialrecievedOLD"].ToString() + ViewState["partialrecieved"].ToString() + Toltips.Text;

                }
            }
        }
        int s = Convert.ToInt32(objdut.GetScalar("select poStatus from Purchase_Order where poid=" + ViewState["purchaseid"].ToString() + ""));
        string querycat = "";
        if (Orderstatusgame == "approved")
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('dispatch')) and id not in (" + ststus + ")";
            ddlOrderStatus.Enabled = false;

        }
        else if (Orderstatusgame == "dispatch")
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('shipped')) and id not in (" + ststus + ")";

            ddlOrderStatus.Enabled = false;
        }
        else
        {
            int FID = Convert.ToInt32(objdut.GetScalar("select transferFrom from Purchase_Order where poid=" + ViewState["purchaseid"].ToString() + ""));
            if (FID.ToString() == Session["CNF"].ToString())
            {
                ddlOrderStatus.Enabled = false;

            }
            else
            {

                ddlOrderStatus.Enabled = true;
            }
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('approved','reject')) and id not in (" + ststus + ")";
            //ddlOrderStatus.Enabled = true;
        }
        //string querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('approved','reject','send')) ";

        DataTable catdt = objdut.GetDataTable(querycat);
        if (catdt.Rows.Count > 0)
        {
            ddlOrderStatus.DataSource = catdt;
            ddlOrderStatus.DataTextField = "sstatus";
            ddlOrderStatus.DataValueField = "id";
            ddlOrderStatus.DataBind();

            //if (ststus!="0")
            //ddlstatus.Items.Insert(1, new ListItem("New Order", "0"));
        }
        ddlOrderStatus.Items.Insert(0, "--- Select Status --- ");
        int POstatusCheck = Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where Poid=" + ViewState["purchaseid"].ToString() + ""));
        if (POstatusCheck != 0)
        {

            ddTware.Enabled = false;
            ddlMSP.Enabled = false;
            cform.Enabled = false;


            // tableaddproduct.Visible = false;

        }
        if (POstatusCheck == 0)
        {
            //tableaddproduct.Visible = false;
        }
    }
    protected void bindBranch(int Parentid)
    {

        DataTable dtWare = getSellerData.GetStoreData(0, 1, 0);
        if (dtWare.Rows.Count > 0)
        {
            ddTware.DataSource = dtWare;
            ddTware.DataTextField = "BrName";
            ddTware.DataValueField = "BRID";
            ddTware.DataBind();
        }
        ddTware.Items.Insert(0, "-- DSP --");
        dtWare.Dispose();
        DataTable dtTSS = getSellerData.GetStoreData(0, 4, Parentid);
        if (dtTSS.Rows.Count > 0)
        {
            ddlMSP.DataSource = dtTSS;
            ddlMSP.DataTextField = "BrName";
            ddlMSP.DataValueField = "BRID";
            ddlMSP.DataBind();
        }
        ddlMSP.Items.Insert(0, "-- MSS/DSS  --");
        ddlMSP.Dispose();
    }
    protected void ddTware_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddTware.SelectedIndex > 0)
        {
            DataTable dtwarehouseInfo = getSellerData.GetStoreData(Convert.ToInt32(ddTware.SelectedValue), 2, 0);
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblcontactFP.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblmobileF.Text = dtwarehouseInfo.Rows[0]["MobileNo"].ToString();
                lblFAddress.Text = dtwarehouseInfo.Rows[0]["StateName"].ToString() + "," + dtwarehouseInfo.Rows[0]["CityName"].ToString() + "-" + dtwarehouseInfo.Rows[0]["PinCode"].ToString() + "," + dtwarehouseInfo.Rows[0]["BRAddress"].ToString();
                // lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();

                ViewState["FSID"] = dtwarehouseInfo.Rows[0]["sid"].ToString();
            }
            dtwarehouseInfo.Dispose();
        }
        else
        {
            lblcontactFP.Text = "N/A";
            lblmobileF.Text = "N/A";
            lblFAddress.Text = "N/A";
            // lblwareemailT.Text = "N/A";
        }
    }

    protected void ddlMSP_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlMSP.SelectedIndex > 0)
        {
            DataTable dtTdata = getSellerData.GetStoreData(Convert.ToInt32(ddlMSP.SelectedValue), 3, 0);
            if (dtTdata.Rows.Count > 0)
            {
                lblcontactCP.Text = dtTdata.Rows[0]["ContactPerson"].ToString();
                lblmobileT.Text = dtTdata.Rows[0]["mobileno"].ToString();
                lblCAddress.Text = dtTdata.Rows[0]["statename"].ToString() + "," + dtTdata.Rows[0]["Cityname"].ToString() + "-" + dtTdata.Rows[0]["Pincode"].ToString() + "," + dtTdata.Rows[0]["brAddress"].ToString();
                // lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();

                ViewState["TSID"] = dtTdata.Rows[0]["sid"].ToString();
            }
            dtTdata.Dispose();
            //if (ViewState["TSID"].ToString() != ViewState["FSID"].ToString())
            //{
            //    cform.Checked = true;
            //    lblstatetsnmessage.Text = " (Inter State)";
            //}
            showDetails();
        }
        else
        {

            lblcontactCP.Text = "N/A";
            lblmobileT.Text = "N/A";
            lblCAddress.Text = "N/A";
            // lblwareemailT.Text = "N/A";
        }
    }
   
    protected void txtPaidTax_TextChanged(object sender, EventArgs e)
    {
        if (txtPaidTax.Text != "")
        {
            showDetails();
            lbltaxPaid.Text = string.Format("{0:f}", Convert.ToDecimal(txtPaidTax.Text));
        }
        else
        {
            lbltaxPaid.Text = string.Format("{0:f}", 0.0);

        }
    }
    protected void txthandling_TextChanged(object sender, EventArgs e)
    {
        if (txthandling.Text != "")
        {
            showDetails();
            lblhandling.Text = string.Format("{0:f}", Convert.ToDecimal(txthandling.Text));
        }
        else
        {
            lblhandling.Text = string.Format("{0:f}", 0.0);
        }
    }
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        btnsubmit.Enabled = false;

        if (ddlOrderStatus.SelectedIndex == 0)
        {
            ddlOrderStatus.Focus();
            lblMsg.Text = "Select Order Status !";
            btnsubmit.Enabled = true;
            return;
        }

        if (ddTware.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Consignor Id !";
            btnsubmit.Enabled = true;
            return;
        }
        if (ddlMSP.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Consignee Id !";
            btnsubmit.Enabled = true;
            return;
        }

        if (StateGrid.Items.Count <= 0)
        {
            lblMsg.Text = "Enter atleast one product!";
            btnsubmit.Enabled = true;
            return;
        }
        /*decimal CreditValues = Convert.ToDecimal(objdut.GetScalar("select dbo.UDF_getCreditStatus(" + Convert.ToInt64(ddlMSP.SelectedValue) + ")"));

        if (Convert.ToDecimal(lblGT.Text) > CreditValues)
        {
            lblMsg.Text = "Available credit value is Rs. " + CreditValues + ",you can't exceed this value.!";
            return;
        }*/

        savedetails();
        bindReceivedDispatch(Convert.ToInt64(Request.QueryString[0].ToString()));
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void savedetails()
    {
        if (!checkval())
            return;
        else
        {
            string xmldocument = xmlBuild();
            try
            {
                if (xmldocument != "")
                {
                    string spName = "usp_generateTO";
                    SqlParameter[] parram = new SqlParameter[17];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "Update";

                    parram[1] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddlMSP.SelectedValue);

                    parram[2] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[2].Value = Convert.ToInt32(0);

                    parram[3] = new SqlParameter("@WHID", SqlDbType.BigInt);
                    parram[3].Value = Convert.ToInt64(ddTware.SelectedValue);

                    parram[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[4].Direction = ParameterDirection.Output;

                    parram[5] = new SqlParameter("@ProductXML", SqlDbType.NVarChar, 800000);
                    parram[5].Value = xmldocument;

                    parram[6] = new SqlParameter("@generatedBy", SqlDbType.BigInt);
                    parram[6].Value = Convert.ToInt64(Session["UserID"]);

                    parram[7] = new SqlParameter("@poStatus", SqlDbType.Int);
                    parram[7].Value = Convert.ToInt32(ddlOrderStatus.SelectedValue);

                    parram[8] = new SqlParameter("@POID", SqlDbType.BigInt);
                    parram[8].Value = Convert.ToInt64(ViewState["purchaseid"].ToString());
                    parram[9] = new SqlParameter("@emailID", SqlDbType.VarChar, 100);
                    parram[9].Value = "";

                    parram[10] = new SqlParameter("@emailMatter", SqlDbType.NVarChar, 50000);
                    parram[10].Value = "";

                    parram[11] = new SqlParameter("@courierID", SqlDbType.Int);
                    parram[11].Value = 0;

                    parram[12] = new SqlParameter("@trackingNo", SqlDbType.VarChar, 8000);
                    parram[12].Value = "";


                    parram[13] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
                    parram[13].Value = Request.UserHostAddress;

                    parram[14] = new SqlParameter("@mailSent", SqlDbType.Int);
                    if (ddlOrderStatus.Text.Contains("email"))
                        parram[14].Value = 1;
                    else
                        parram[14].Value = 0;
                    parram[15] = new SqlParameter("@MoreRemarkatsent", SqlDbType.VarChar, 500);
                    string MoreRemark = "";
                    string ddsentitem = objdut.GetScalar("select ocaption from orderstatus_master where id=" + ddlOrderStatus.SelectedValue + "").ToString();
                    if (ddsentitem == "send")
                    {
                        MoreRemark = "Sent by :" + Session["username"].ToString() + "', Sent date :'" + IndianTime.GetIndianTime() + "'";

                        parram[15].Value = MoreRemark;
                    }
                    else
                    {
                        parram[15].Value = MoreRemark;

                    }

                    parram[16] = new SqlParameter("@handlingCharge", SqlDbType.Money);
                    parram[16].Value = Convert.ToDecimal(lblhandling.Text);
                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Successfully Updated Order Status !!";

                        btnsubmit.Enabled = false;
                        bindstatus();
                        divfordispatch.Visible = true;
                        HpDispatch.Visible = true;
                    }
                    if (Result < 0)
                    {
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                        lblMsg.Text = "Please try after 2 minutes..!!";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = ex.Message;
            }
        }
    }
    private void bindstatus()
    {
        ViewState["notchange"] = "";
        ViewState["partial"] = "";
        ViewState["partialR"] = "";
        ViewState["partialrecievedOLD"] = "";
        ViewState["partialrecieved"] = "";
        ViewState["dipatchold"] = "";
        ViewState["dipatch"] = "";
        int countdispatch = 0, countship = 0, countReceive = 0;
        string Orderstatusgame = "";

        //_____________________________________________
        string ststus = "0";

        DataTable dtStatus = objdut.GetDataTable("Select * from Order_Status_history where  poid=" + ViewState["purchaseid"].ToString() + " order by OSHID");
        if (dtStatus.Rows.Count >= 1)
        {

            foreach (DataRow dr in dtStatus.Rows)
            {
                // Set Of Tooltips

                string Genearatedby = "";

                string Genearatedremark = "";
                //  string Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                string Username = "";
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                if (GR > 0)
                    Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                else
                    Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                if (dr["ocaption"].ToString() == "approved")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    ViewState["notchange"] = "Statusisapproved";
                    Genearatedby = "Approved by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ")";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";

                }
                if (dr["ocaption"].ToString() == "dispatch")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    Genearatedby = "Dispatched Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";

                    if (countdispatch == 0)
                    {

                    }
                    else
                    {
                        Genearatedby = "* Dispatched Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + "), " + dr["Remarks"].ToString() + " ";


                    }
                    countdispatch = countdispatch + 1;
                }
                if (dr["ocaption"].ToString() == "partiallyshipped")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    Genearatedby = "Partiallyshipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";

                    countship = countship + 1;

                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    Genearatedby = "Shipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " ";


                }
                if (dr["ocaption"].ToString() == "partiallyreceived")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    Genearatedby = "Partiallyreceived Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";



                    countReceive = countReceive + 1;

                }
                if (dr["ocaption"].ToString() == "received")
                {
                    GR = Convert.ToInt32(objdut.GetScalar("select count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                    if (GR > 0)
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                    else
                        Username = objdut.GetScalar("select BRname from BRANCH_MAster where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                    Genearatedby = "Received Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";

                }
                //End
                string ocaption = "";


                ststus += "," + dr["statusID"].ToString();

                if (dr["ocaption"].ToString() == "approved")
                {



                    Orderstatusgame = "approved";


                }
                if (dr["ocaption"].ToString() == "reject")
                {
                    btnsubmit.Enabled = false;
                }
                if (dr["ocaption"].ToString() == "dispatch")
                {


                    Orderstatusgame = "dispatch";
                    if (countdispatch > 0)
                    {

                    }
                    else
                    {


                    }
                }
                if (dr["ocaption"].ToString() == "partiallyshipped")
                {

                    if (countship > 0)
                    {

                    }
                    else
                    {


                    }

                    //angerShip.Attributes["bubbletooltip"] = Toltips.Text;
                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    // hyp1.Visible = true;
                }
                if (dr["ocaption"].ToString() == "shipmentdelayed")
                {


                }
                if (dr["ocaption"].ToString() == "partiallyreceived")
                {


                }

            }
        }
        int s = Convert.ToInt32(objdut.GetScalar("select poStatus from Purchase_Order where poid=" + ViewState["purchaseid"].ToString() + ""));
        string querycat = "";
        if (Orderstatusgame == "approved")
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('dispatch')) and id not in (" + ststus + ")";
            ddlOrderStatus.Enabled = false;

        }
        else if (Orderstatusgame == "dispatch")
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('shipped')) and id not in (" + ststus + ")";

            ddlOrderStatus.Enabled = false;
        }
        else
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('approved','reject')) and id not in (" + ststus + ")";
            ddlOrderStatus.Enabled = true;
        }
        //string querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('approved','reject','send')) ";

        DataTable catdt = objdut.GetDataTable(querycat);
        if (catdt.Rows.Count > 0)
        {
            ddlOrderStatus.DataSource = catdt;
            ddlOrderStatus.DataTextField = "sstatus";
            ddlOrderStatus.DataValueField = "id";
            ddlOrderStatus.DataBind();

            //if (ststus!="0")
            //ddlstatus.Items.Insert(1, new ListItem("New Order", "0"));
        }
        ddlOrderStatus.Items.Insert(0, "--- Select Status --- ");
        int POstatusCheck = Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where Poid=" + ViewState["purchaseid"].ToString() + ""));
        if (POstatusCheck != 0)
        {

            ddTware.Enabled = false;

            cform.Enabled = false;


            // tableaddproduct.Visible = false;

        }
        if (POstatusCheck == 0)
        {
            //tableaddproduct.Visible = false;
        }
    }
    private bool checkval()
    {

        return true;

    }
    private string xmlBuild()
    {
        int productstatus = 0;
        string XMLD = "";
        XmlDocument xmldoc = new XmlDocument();
        XmlElement RootNode = xmldoc.CreateElement("Product");
        xmldoc.AppendChild(RootNode);

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtquantity");

            if (txtQTY.Text != "" && txtQTY.Text != "0")
            {

                Label lblptcid = (Label)ri.FindControl("lblptcid");
                Label lblcomoid = (Label)ri.FindControl("lblcomoid");
                Label lblfp = (Label)ri.FindControl("lblPrice");

                Label lblQTY = (Label)ri.FindControl("lblquantity");
                Label lblpid = (Label)ri.FindControl("lblpid");
                Label lblproductname = (Label)ri.FindControl("lblproductname");
                Label lblunitid = (Label)ri.FindControl("lblunitid");
                Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
                Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
                productstatus = 1;
                XmlElement childNode = xmldoc.CreateElement("Branch");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UID", "1");
                childNode.SetAttribute("UnitPrice", lblfp.Text);

                childNode.SetAttribute("Qty", txtQTY.Text);
                childNode.SetAttribute("pstatus", productstatus.ToString());
                childNode.SetAttribute("TaxHead", lbltaxhead.Text);
                childNode.SetAttribute("TaxRate", lbltaxrate.Text.ToString());

                RootNode.AppendChild(childNode);

            }

        }
        XMLD = xmldoc.OuterXml;
        return XMLD;

    }
    protected void btncancel1_Click(object sender, EventArgs e)
    {
        Response.Redirect("Default.aspx");
    }
    protected void showDetails()
    {
        totalmrp = 0;
        totalhandling = 0;
        taxrate = 0;
       
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtquantity");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfb = (Label)ri.FindControl("lbldp");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblptcid = (Label)ri.FindControl("lblptcid");
            Label lblcomoid = (Label)ri.FindControl("lblcomoid");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");

            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lbltotalAmount = (Label)ri.FindControl("lbltotalAmount");
            Label lblTaxAmount = (Label)ri.FindControl("lbltaxAmount");
            Label showTaxType = (Label)ri.FindControl("showTaxType");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
            Label lblPrice = (Label)ri.FindControl("lblPrice");

            taxrate = taxrate + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lblTaxAmount.Text)));
            totalmrp += Convert.ToDecimal(lblPrice.Text.Trim()) * Convert.ToDecimal(txtQTY.Text.Trim());
            
            totaltaxamount = taxrate;
        }
        lblTax.Text = String.Format("{0:f}", totaltaxamount);
        lblSubT.Text = Convert.ToString(String.Format("{0:f}", totalmrp));


        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text)).ToString();
        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
        lblGT.Text = String.Format("{0:f}", gtotal);

    }
    private void bindgrid(string POID)
    {
        string Query = "select distinct PO.Remark,po.Terms,PO.handlingAmount,po.transferto,po.transferfrom,po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'warehousename',po.postatus,b1.brname+'('+b1.brcode+')' as 'BranchName',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',isnull((select sum(red.qty) from purchase_order_details red where red.poid=po.poid),0) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferFrom=b.brid  and  po.transferto=b1.brid  AND po.VID=0 and po.poid=" + POID + "";
        DataTable dtPOdetails = objdut.GetDataTable(Query);
        if (dtPOdetails.Rows.Count > 0)
        {
            //bindBranch(Convert.ToInt32(dtPOdetails.Rows[0]["transferfrom"].ToString()));
            int FromFtype = Convert.ToInt32(objdut.GetScalar("select franchisee from branch_master where brid=" + dtPOdetails.Rows[0]["transferfrom"].ToString() + ""));
            if (FromFtype == 1)
            {
                ConsignorType.Text = "Franchisee";
            }
            else if (FromFtype == 4)
            {
                ConsignorType.Text = "Stock Point";
            }
            else if (FromFtype == 3)
            {
                ConsignorType.Text = "C & F";
            }
            else
            {
                ConsignorType.Text = "Warehouse";
            }
            txtremark.Text = dtPOdetails.Rows[0]["Remark"].ToString();
            txtTerms.Text = dtPOdetails.Rows[0]["Terms"].ToString();
            txthandling.Text = string.Format("{0:f}", dtPOdetails.Rows[0]["handlingAmount"]);
            lblhandling.Text = string.Format("{0:f}", dtPOdetails.Rows[0]["handlingAmount"]);
            DataTable dtWare = getSellerData.GetStoreData(Convert.ToInt32(dtPOdetails.Rows[0]["transferfrom"]), FromFtype, 0);
            if (dtWare.Rows.Count > 0)
            {
                ddTware.DataSource = dtWare;
                ddTware.DataTextField = "BrName";
                ddTware.DataValueField = "BRID";
                ddTware.DataBind();
            }
            ddTware.Items.Insert(0, ConsignorType.Text);
            dtWare.Dispose();
            DataTable dtwarehouseInfo = getSellerData.GetStoreData(Convert.ToInt32(dtPOdetails.Rows[0]["transferfrom"]), FromFtype, 0);
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblcontactFP.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblmobileF.Text = dtwarehouseInfo.Rows[0]["MobileNo"].ToString();
                lblFAddress.Text = dtwarehouseInfo.Rows[0]["StateName"].ToString() + "," + dtwarehouseInfo.Rows[0]["CityName"].ToString() + "-" + dtwarehouseInfo.Rows[0]["PinCode"].ToString() + "," + dtwarehouseInfo.Rows[0]["BRAddress"].ToString();
                // lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                ddTware.SelectedValue = dtPOdetails.Rows[0]["transferfrom"].ToString();
                ViewState["FSID"] = dtwarehouseInfo.Rows[0]["sid"].ToString();
            }
            else
            {
                lblcontactFP.Text = "N/A";
                lblmobileF.Text = "N/A";
                lblFAddress.Text = "N/A";
                // lblwareemailT.Text = "N/A";
            }
            ddTware.Enabled = false;
            dtwarehouseInfo.Dispose();
            ////
            int ToFtype = Convert.ToInt32(objdut.GetScalar("select franchisee from branch_master where brid=" + dtPOdetails.Rows[0]["transferto"].ToString() + ""));
            if (ToFtype == 1)
            {
                ConsigneeType.Text = "Franchisee";
            }
            else if (ToFtype == 4)
            {
                ConsigneeType.Text = "Stock Point";
            }
            else if (ToFtype == 3)
            {
                ConsigneeType.Text = "C & F";
            }
            else
            {
                ConsigneeType.Text = "Warehouse";
            }
            DataTable dtto = getSellerData.GetStoreData(Convert.ToInt32(dtPOdetails.Rows[0]["transferto"]), ToFtype, 0);
            if (dtto.Rows.Count > 0)
            {
                ddlMSP.DataSource = dtto;
                ddlMSP.DataTextField = "BrName";
                ddlMSP.DataValueField = "BRID";
                ddlMSP.DataBind();
            }
            ddlMSP.Items.Insert(0, ConsigneeType.Text);
            dtto.Dispose();
            DataTable dtTdata = getSellerData.GetStoreData(Convert.ToInt32(dtPOdetails.Rows[0]["transferto"]), ToFtype, 0);
            if (dtTdata.Rows.Count > 0)
            {
                lblcontactCP.Text = dtTdata.Rows[0]["ContactPerson"].ToString();
                lblmobileT.Text = dtTdata.Rows[0]["mobileno"].ToString();
                lblCAddress.Text = dtTdata.Rows[0]["statename"].ToString() + "," + dtTdata.Rows[0]["Cityname"].ToString() + "-" + dtTdata.Rows[0]["Pincode"].ToString() + "," + dtTdata.Rows[0]["brAddress"].ToString();
                // lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                ddlMSP.SelectedValue = dtPOdetails.Rows[0]["transferto"].ToString();
                ViewState["TSID"] = dtTdata.Rows[0]["sid"].ToString();
            }
            else
            {

                lblcontactCP.Text = "N/A";
                lblmobileT.Text = "N/A";
                lblCAddress.Text = "N/A";
                // lblwareemailT.Text = "N/A";
            }
            //ddlMSP.Enabled = false;
            dtTdata.Dispose();
            if (ViewState["TSID"].ToString() != ViewState["FSID"].ToString())
            {
                cform.Checked = true;
                lblstatetsnmessage.Text = " (Inter State)";
            }


            
        }

        DataTable dtpdetails = objdut.GetDataTable("select po.cform, p.ptcid,TaxAmount=pod.UnitPrice*pod.TaxRate/100,TaxrateShow=pod.Taxname+' '+cast(pod.TaxRate as varchar)+ '%',TaxRate=pod.TaxRate,TaxHead=pod.Taxname ,u.U_code,pod.UID,po.poid,p.barcode,p.ptcid,p.comodity_id, DP=POD.SubPrice ,FP=pod.UnitPrice, totalmrp=POD.QTY*(POD.UnitPrice+(POD.UnitPrice*POD.TaxRate/100)),p.pcode,MRP=POD.MRP,P.pid,P.pname,pod.QTy,po.transferto,po.transferfrom,po.VID,po.podate, po.cform,po.postatus,po.ponumber from purchase_order_details pod,purchase_order po,product_master p,Unit_master U  where pod.UID=U.Uid and pod.pid=p.pid and po.poid=pod.poid   and po.transferfrom>0  and po.poid=" + POID + " and p.pActive=1 order by P.pname");
        if (dtpdetails.Rows.Count > 0)
        {

            StateGrid.DataSource = dtpdetails;
            StateGrid.DataBind();

        }
        showDetails();
        dtpdetails = (DataTable)ViewState["pDATA"];
        // dtpdetails.Dispose();
       
    }
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            DataTable dt = (DataTable)ViewState["pDATA"];
            dt.Rows[i].Delete();
            dt.AcceptChanges();
            ViewState["pDATA"] = dt;
            if (dt.Rows.Count > 0)
            {
                StateGrid.DataSource = dt;
                StateGrid.DataBind();

            }
            else
            {
                StateGrid.Visible = false;
                tblStateGrid.Visible = false;
            }
            if (StateGrid.Items.Count < 1)
            {
                ViewState.Remove("pDATA");
            }

        }
        if (e.CommandName == "recalculate")
        {
            int i = int.Parse(e.CommandArgument.ToString());

        }
        showDetails();
    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("Default.aspx");
    }
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if(e.Item.ItemType==ListItemType.Item||e.Item.ItemType==ListItemType.AlternatingItem)
        {
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label lblPrice = (Label)e.Item.FindControl("lblPrice");
            Label showTaxType = (Label)e.Item.FindControl("showTaxType");
            Label lblTaxAmount = (Label)e.Item.FindControl("lblTaxAmount");
            Label lbltaxhead = (Label)e.Item.FindControl("lbltaxhead");
            Label lbltaxrate = (Label)e.Item.FindControl("lbltaxrate");
            Label lbltotalAmount = (Label)e.Item.FindControl("lbltotalAmount");
            TextBox txtquantity = (TextBox)e.Item.FindControl("txtquantity");

            int iscombo = Convert.ToInt32(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid='" + lblpid.Text + "'"));
            if (iscombo == 1)
            {
                lbltaxhead.Text = "N/A";
                lbltaxrate.Text = "0";
                showTaxType.Text = "N/A";

                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                ComboTax = 0; amountdiscount = 0; ComboTax = 0; ComboFPSum = 0; ComboTotalFPSum = 0; ComboTotalMargin = 0;
                string uu = "";
                int FromSID = OBJTOPO.GetSID(Convert.ToInt32(ddTware.SelectedValue), "BRANCH");
                int ToSID = OBJTOPO.GetSID(Convert.ToInt32(ddlMSP.SelectedValue), "BRANCH");

                if (ToSID == FromSID && cform.Checked!=true)
                {
                    //uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=Cd.DP-Cd.DA,CDP=Cd.Quantity*(Cd.DP-Cd.DA),TEWPSP=cd.Quantity*((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))), TaxAmount=cd.Quantity*((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)),TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,Taxhead=ptc.class,CMRP=Cd.MRP,DP=case when cd.DP=0 then 0 else cd.DP end,SMagin=case when cd.DP=0 then 0 else Cd.DA end,CMargin=case when cd.DP=0 then 0 else Cd.DA end ,SDP=Cd.DP-Cd.DA,CDP=case when cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.DP=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100))end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                else
                {
                    if (cform.Checked == true)
                    {
                        uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    }
                    else
                    {
                        uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,Taxhead=ptc.class,CMRP=Cd.MRP,DP=case when cd.DP=0 then 0 else cd.DP end,SMagin=case when cd.DP=0 then 0 else Cd.DA end,CMargin=case when cd.DP=0 then 0 else Cd.DA end ,SDP=Cd.DP-Cd.DA,CDP=case when cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.DP=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100))end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    }
                }

                DataTable DtCombo = objdut.GetDataTable(uu);
                GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                if (DtCombo.Rows.Count > 0)
                {
                    GridView2.DataSource = DtCombo;
                    GridView2.DataBind();
                    GridView2.Visible = true;
                    trcombo.Visible = true;
                }
                lblPrice.Text = string.Format("{0:f}", ComboFPSum);
                lblTaxAmount.Text = string.Format("{0:f}", ComboTax);
                lbltotalAmount.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(txtquantity.Text));
            }
            else
            {

            }
        }
    }

    protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblGtaxAmount = (Label)e.Row.FindControl("lblGtaxAmount");
            Label lblTEWP = (Label)e.Row.FindControl("lblTEWP");
            Label Netamount = (Label)e.Row.FindControl("Netamount");
            Label lblquantityG = (Label)e.Row.FindControl("lblquantityG");
            Label lbltaxrateG = (Label)e.Row.FindControl("lbltaxrateG");
            Label lblcnfmarginG = (Label)e.Row.FindControl("lblcnfmarginG");
            Label lbldp = (Label)e.Row.FindControl("lbldp");

            ComboTax = ComboTax + Convert.ToDecimal(lblGtaxAmount.Text) * Convert.ToDecimal(lblquantityG.Text);
            ComboFPSum = ComboFPSum + (Convert.ToDecimal(lblTEWP.Text) * Convert.ToDecimal(lblquantityG.Text));
            Netamount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblTEWP.Text) + Convert.ToDecimal(lblGtaxAmount.Text)) * Convert.ToDecimal(lblquantityG.Text));
            ComboTotalFPSum = ComboTotalFPSum + (Convert.ToDecimal(Netamount.Text));

        }
    }
}