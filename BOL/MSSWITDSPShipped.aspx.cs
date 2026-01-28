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
public partial class DSP_DSPWITOMSPShipped : System.Web.UI.Page
{
    string sendingmailid, sendingmailpass, sendinghost;
    DataUtility objdut = new DataUtility();
    TOPOManagement OBJTOPO = new TOPOManagement();
    IndianTime IndiaT = new IndianTime();
    int i = 0, iD = 0, stid = 0, noofproduct = 0;
    int noofcheck = 0;
    DataTable dtsdr;
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    decimal totalmrp = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    int vendorid = 0;
    int warehouse = 0;
    int REDEID = 0;
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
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
            // txtdispatchdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtdispatchdate.Text = IndianTime.GetIndianTime().ToString("dd/MM/yyy");
            Session.Remove("Data");
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            if (Request.QueryString.Count > 0)
            {
                REDEID = Convert.ToInt32(Request.QueryString[0].ToString());
                ViewState["REDEID"] = Request.QueryString[0].ToString();
                ViewState["purchaseid"] = objdut.GetScalar("select poid from re_de_note where re_de_id=" + REDEID + "").ToString();
                bindstatus();
                DataTable PODT = objdut.GetDataTable("select podate,cform,FForm, POnumber,transferfrom,transferTO,POStatus from Purchase_order where POID=" + ViewState["purchaseid"].ToString() + "");
                if (PODT.Rows.Count > 0)
                {
                    bindwarehouse(Convert.ToInt32(PODT.Rows[0]["transferfrom"]));
                    bindBranch(Convert.ToInt32(PODT.Rows[0]["transferTO"]));
                    txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", PODT.Rows[0]["podate"]);
                    txtOrderno.Text = PODT.Rows[0]["POnumber"].ToString();
                    if (Convert.ToInt32(PODT.Rows[0]["POStatus"]) != 0)
                    {
                        ddlFromID.Enabled = false;
                        ddTware.Enabled = false;
                        ddbranch.Enabled = false;
                        txtrequiredby.Enabled = false;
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
                        FForm.Checked = true;
                    }
                    else
                    {
                        FForm.Checked = false;
                    }
                    bindgridview(REDEID);
                }
            }
            int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from Re_de_Note RE, Re_de_Note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + ""));
            int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from re_de_note RE, re_de_note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + "  and RE.Note_type='TRN' and RE.Status>0"));
            if (q1 == q2)
            {
                btnsubmit.Enabled = false;
            }
            int sourseSID = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
            int ToSID = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + ddbranch.SelectedValue + "").ToString());
            if (sourseSID != ToSID)
            {
                lblstatetsnmessage.Visible = true;
                lblstatetsnmessage.Text = "(Inter State Transfer)";
            }
            else
            {
                lblstatetsnmessage.Visible = false;
            }
            showDetails();
        }
    }
    private void bindBranch(int brid)
    {
        string wareHs = "select brid,brname1=brname+'('+brcode+')' from branch_master where BrActive=1 and franchisee=(select Franchisee from branch_master where brid=" + brid + ")";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddbranch.DataSource = dtware;
            ddbranch.DataTextField = "brname1";
            ddbranch.DataValueField = "brid";
            ddbranch.DataBind();
            ddbranch.Items.Insert(0, new ListItem("- Select  -", "0"));
        }
        ddbranch.SelectedValue = brid.ToString();
        if (ddbranch.SelectedIndex > 0)
        {
            string query = "select b.franchisee, brname1=b.brname+'( '+b.brcode+')' ,b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and b.brid=(select transferto from Purchase_Order where POID=" + ViewState["purchaseid"].ToString() + ")";
            DataTable dtPDP = objdut.GetDataTable(query);
            if (dtPDP.Rows.Count > 0)
            {
                if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 1)
                {
                    lblpdptype.Text = "Franchisee";
                    bindAmountofPDP(brid);
                }
                if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 3)
                {
                    lblpdptype.Text = "C & F";
                    bindAmountofPDP(brid);
                }
                if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 4)
                {
                    lblpdptype.Text = "Stock Point";
                    bindAmountofPDP(brid);
                }
                if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 0)
                {
                    lblpdptype.Text = "Franch";
                    bindAmountofPDP(brid);
                }
                ddbranch.DataSource = dtPDP;
                ddbranch.DataTextField = "brname1";
                ddbranch.DataValueField = "brid";
                ddbranch.DataBind();
                ddbranch.Items.Insert(0, "- select -");
                ddbranch.SelectedValue = brid.ToString();
                lblbaranchc.Text = dtPDP.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dtPDP.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dtPDP.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dtPDP.Rows[0]["Address"].ToString();
            }
            int RecieveStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddbranch.SelectedValue + "").ToString());
            int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
            if (RecieveStateId != TransferStateId)
            {
                lblstatetsnmessage.Text = " (Inter State)";
            }
            else
            {
                lblstatetsnmessage.Text = "";
            }
        }
    }
    protected void bindAmountofPDP(int brid)
    {
        try
        {
            decimal CreditValues = Convert.ToDecimal(objdut.GetScalar("select dbo.UDF_getCreditStatus(" + Convert.ToInt64(ddbranch.SelectedValue) + ")"));
            lblbalance.Text = string.Format("{0:f}", CreditValues);
        }
        catch
        { }
    }
    private void bindwarehouse(int warehouse)
    {
        string wareHs = "select brid,brname1=brname+'('+brcode+')' from branch_master where BrActive=1 and franchisee=(select Franchisee from branch_master where brid=" + warehouse + ")";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddTware.DataSource = dtware;
            ddTware.DataTextField = "brname1";
            ddTware.DataValueField = "brid";
            ddTware.DataBind();
            ddTware.Items.Insert(0, "- Select  -");
        }
        ddTware.SelectedValue = warehouse.ToString();
        if (ddTware.SelectedIndex > 0)
        {
            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.franchisee,w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,city c where w.distid=c.CTID and  w.brid=" + ddTware.SelectedValue + " and w.SID=s.SID");
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblwarenameT.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblwaremobileT.Text = dtwarehouseInfo.Rows[0]["mobileno"].ToString();
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["statename"].ToString() + "," + dtwarehouseInfo.Rows[0]["Cityname"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString() + "," + dtwarehouseInfo.Rows[0]["brAddress"].ToString();
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                ddlFromID.SelectedValue = dtwarehouseInfo.Rows[0]["franchisee"].ToString();
                txtbillingaddress.Text = lblwareHaddressT.Text;
            }
        }
        else
        {
            lblwarenameT.Text = "N/A";
            lblwaremobileT.Text = "N/A";
            lblwareHaddressT.Text = "N/A";
            lblwareemailT.Text = "N/A";
        }
    }
    //Bind the Status(dropdown menu on upper right hand side) Who has the authrazition to do which thing
    private void bindstatus()
    {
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
                //  string Username =objdut.GetScalar("select BRNAME from BRANCH_MASTER where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                //string Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                string Username = "";
                int iCount = Convert.ToInt32(objdut.GetScalar("select Count(Username) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                if (iCount > 0)
                    Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                else
                    Username = objdut.GetScalar("select Brname from Branch_master where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                if (dr["ocaption"].ToString() == "approved")
                {
                    Genearatedby = "Approved by: " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ")";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "dispatch")
                {
                    Genearatedby = "Dispatched by: " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                    if (countdispatch == 0)
                    {
                        ViewState["dipatchold"] = Toltips.Text;
                    }
                    else
                    {
                        Genearatedby = "* Dispatched by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + "), " + dr["Remarks"].ToString() + " ";
                        Toltips.Text = Genearatedby + "\n";
                        ViewState["dipatch"] = ViewState["dipatch"].ToString() + Toltips.Text;
                    }
                    countdispatch = countdispatch + 1;
                }
                if (dr["ocaption"].ToString() == "partiallyshipped")
                {
                    Genearatedby = "Partiallyshipped by: " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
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
                    Genearatedby = "Shipped by: " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "partiallyreceived")
                {
                    Genearatedby = "Partiallyrecieved by: " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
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
                        Genearatedby = "* Partiallyrecieved by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + "), " + dr["Remarks"].ToString() + " ";
                        Toltips.Text = Genearatedby + "\n";
                        ViewState["partialrecieved"] = ViewState["partialrecieved"].ToString() + Toltips.Text;
                    }
                    countReceive = countReceive + 1;
                }
                if (dr["ocaption"].ToString() == "received")
                {
                    Genearatedby = "Received by: " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                //End
                string ocaption = "";
                HFlastStatus.Value = dr["statusID"].ToString();
                ststus += "," + dr["statusID"].ToString();
                //    lblMsg1.Text = dr["ocaption"].ToString();
                if (dr["ocaption"].ToString() == "approved")
                {
                    lblApprove.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    angrApprove.Attributes["bubbletooltip"] = Toltips.Text;
                    Orderstatusgame = "approved";
                    //sendMail.Visible = true;
                    //sendSMS.Visible = true;
                    //Orderstatusgame = "send";
                }
                if (dr["ocaption"].ToString() == "reject")
                {
                    btnsubmit.Enabled = false;
                }
                if (dr["ocaption"].ToString() == "dispatch")
                {
                    HyperLink1.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    // HyperLink1.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    // angerSend.Attributes["bubbletooltip"] = Toltips.Text;
                    //sendMail.Visible = true;
                    //sendSMS.Visible = true;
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
                    //angerShip.Attributes["bubbletooltip"] = Toltips.Text;
                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    HyperLink2.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    // HyperLink2.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    angerShip.Attributes["bubbletooltip"] = ViewState["partial"].ToString() + Toltips.Text;
                    // hyp1.Visible = true;
                }
                if (dr["ocaption"].ToString() == "shipmentdelayed")
                {
                    HyperLink2.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    HyperLink2.ToolTip = "Remark :" + dr["Remarks"].ToString();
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
        //if (Orderstatusgame == "approved")
        //{
        //    querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('dispatch'))";
        //}
        //else if (Orderstatusgame == "dispatch")
        //{
        querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('shipped'))";
        // }
        DataTable catdt = objdut.GetDataTable(querycat);
        if (catdt.Rows.Count > 0)
        {
            ddlstatus.DataSource = catdt;
            ddlstatus.DataTextField = "sstatus";
            ddlstatus.DataValueField = "id";
            ddlstatus.DataBind();
            ddlstatus.Items.Insert(0, "--- Select Status --- ");
            //if (ststus!="0")
            //ddlstatus.Items.Insert(1, new ListItem("New Order", "0"));
        }
    }
    protected void ddlFromID_SelectedIndexChanged(object sender, EventArgs e)
    {
        StateGrid.DataSource = null;
        StateGrid.DataBind();
        if (ddlFromID.SelectedIndex > 0)
        {
        }
    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("Default.aspx");
    }
    private void bindgridview(int redeid)
    {
        //string productquery = "select TaxAmount=pod.UnitPrice*pod.TaxRate/100,TaxHead=pod.Taxname+' '+cast(pod.TaxRate as varchar)+ '%',U.U_code,pod.UID,po.poid,p.barcode,p.ptcid,p.commodity_id, DP=POD.SubPrice ,FP=pod.UnitPrice, totalmrp=(pod.UnitPrice+(pod.UnitPrice*pod.TaxRate/100))*pod.qty,p.pcode,MRP=POD.MRP,P.pid,P.pname,pod.QTy,po.transferto,po.transferfrom,po.VID,po.podate, po.cform,po.postatus,po.ponumber from purchase_order_details pod,purchase_order po,product_master p,Unit_master U  where pod.UID=U.Uid and pod.pid=p.pid and po.poid=pod.poid   and po.transferfrom>0  and po.poid=" + poid + " ";
        string productquery = @"select TaxAmount=red.UnitPrice*red.taxrate/100,Taxhead=red.Taxhead,TaxRate=red.TaxRate ,TaxHeadSHOW=red.Taxhead+' '+cast(red.TaxRate as varchar)+' %',U.U_code,U.UID ,
        RED.TAXHead,RED.TaxRate,p.ptcid,p.commodity_id,DP=isnull(RED.VendorCost,0) ,FP=red.UnitPrice, totalmrp=(red.UnitPrice+(red.UnitPrice*red.taxrate/100))*RED.qty,RED.MRP,p.pcode,P.pid,P.pname,Red.QTy,RE.Notedate,Re.status,RE.Notecode,RED.BARCODE,RED.Re_DE_DID,RED.ExpiryDate from  
        product_master p,Unit_master U,Re_de_note RE ,re_de_note_details red where red.UID=U.Uid and red.Re_de_Id=Re.Re_de_Id and red.pid=p.pid   and RE.Note_type='TDN' and RE.RE_DE_ID=" + redeid + " ";
        productquery += " order by p.pname";
        DataTable productresult = objdut.GetDataTable(productquery);
        if (productresult.Rows.Count > 0)
        {
            StateGrid.DataSource = productresult;
            StateGrid.DataBind();
            //showDetails();
            StateGrid.Visible = true;
            tblStateGrid.Visible = true;
            dt.Dispose();
        }
        else
        {
            StateGrid.DataSource = null;
            StateGrid.DataBind();
            FIELDSET1.Visible = false;
            Label1.Text = "No Record Found !!";
        }
    }
    protected void showDetails()
    {
        totalmrp = 0;
        totalhandling = 0;
        taxrate = 0;
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtreceiveQty");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfb = (Label)ri.FindControl("lblfp");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lbltotalAmount = (Label)ri.FindControl("lbltotalAmount");
            Label lblTaxAmount = (Label)ri.FindControl("lblTaxAmount");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            taxrate = taxrate + (Convert.ToDecimal(txtQTY.Text) * Convert.ToDecimal(lblTaxAmount.Text));
            totalmrp = totalmrp + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lblfb.Text)));
            totaltaxamount = taxrate;
        }
        
        lblTax.Text = String.Format("{0:f}", totaltaxamount);
        lblSubT.Text = string.Format("{0:f}", totalmrp);
        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text)).ToString();
        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
        lblGT.Text = String.Format("{0:f}", gtotal);
    }
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        btnsubmit.Enabled = false;
        if (ddshippingmode.SelectedIndex == 0)
        {
            btnsubmit.Enabled = true;
            Label2.Text = "Select Shipping Mode !";
            ddshippingmode.Focus();
            return;
        }
        if (ddcouriername.SelectedIndex == 0)
        {
            btnsubmit.Enabled = true;
            Label2.Text = "Select courier Name !";
            ddcouriername.Focus();
            return;
        }
        if (txtdispatchdate.Text == "")
        {
            btnsubmit.Enabled = true;
            Label2.Text = "Enter shipping Date!";
            txtdispatchdate.Focus();
            return;
        }
        if (txtawbno.Text == "")
        {
            btnsubmit.Enabled = true;
            Label2.Text = "Enter tracking no./AWB no.!";
            txtawbno.Focus();
            return;
        }
        if (txtnoofbox.Text == "")
        {
            btnsubmit.Enabled = true;
            Label2.Text = "Enter Valid no. of Packet/Box(es) !";
            txtnoofbox.Focus();
            return;
        }
        else
        {
            if (Convert.ToInt32(txtnoofbox.Text) == 0)
            {
                btnsubmit.Enabled = true;
                Label2.Text = "Enter Valid no. of Packet/Box(es) !";
                txtnoofbox.Focus();
                return;
            }
        }
        if (StateGrid.Items.Count < 0)
        {
            btnsubmit.Enabled = true;
            Label2.Text = "Enter atleast one product !";
            return;
        }
        if (ddlstatus.SelectedIndex == 0)
        {
            btnsubmit.Enabled = true;
            Label2.Text = "Select TO Status !!";
            ddlstatus.Focus();
            return;
        }
        if (ddlstatus.SelectedIndex == 0)
        {
            btnsubmit.Enabled = true;
            Label2.Text = "Select TO Status !!";
            ddlstatus.Focus();
            return;
        }
        if (txtcomment.Text == "")
        {
            btnsubmit.Enabled = true;
            Label2.Text = "Enter Remarks!!";
            txtcomment.Focus();
            return;
        }
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            int qty = 0;
            Label lblpid = (Label)ri.FindControl("lblpid");
            TextBox lblQTY = (TextBox)ri.FindControl("txtreceiveQty");
            int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from Re_de_Note RE, Re_de_Note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + " and RED.pid=" + lblpid.Text + " and RE.Note_Type='TDN' and RE.Status=0"));
            int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from re_de_note RE, re_de_note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + " and RED.pid=" + lblpid.Text + " and RE.Note_Type='TDN' and RE.Status>0"));
            // qty = q1 - (q2 + Convert.ToInt32(lblQTY.Text));
            // string Pname = objdut.GetScalar("select Pname from product_master where pid=" + lblpid .Text+ "").ToString();
            qty = q1 - q2;
            if (lblQTY.Text == "")
            {
                btnsubmit.Enabled = true;
                lblQTY.Focus();
                Label1.Text = "Enter No. of qty you want to shipp.";
                return;
            }
            if (qty != 0)
            {
                if (Convert.ToInt32(lblQTY.Text) > qty)
                {
                    btnsubmit.Enabled = true;
                    lblQTY.Focus();
                    Label1.Text = "Quantity can't be greater than as dispatched quqntity !";
                    return;
                }
            }
        }
        if (Convert.ToDecimal(lblGT.Text) > Convert.ToDecimal(lblbalance.Text))
        {
            //Label1.Text = "Credit value exist. </br> Available credit value is Rs. " + lblbalance.Text + ",you can't exceed this value.!";
            Label1.Text = " Available credit value is Rs. " + lblbalance.Text + ",you can't exceed this value.!";
            return;
        }
        savedetails();
        btnsubmit.Enabled = false;
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void savedetails()
    {
        //prepareMail("0");
        int quantity = 0;
        if (!checkval())
            return;
        else
        {
            string xmldocument = xmlBuild();
            try
            {
                if (xmldocument != "")
                {
                    string spName = "";
                    if (lblpdptype.Text == "Franchisee")
                        spName = "Usp_rechargeBranch_Franchisee";
                    else
                        spName = "Usp_rechargeBranch_STP";
                    SqlParameter[] parram = new SqlParameter[22];
                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "UPDATESHIPP";
                    parram[1] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddbranch.SelectedValue);
                    parram[2] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[2].Value = Convert.ToInt32(quantity);
                    parram[3] = new SqlParameter("@WHID", SqlDbType.BigInt);
                    parram[3].Value = Convert.ToInt64(ddTware.SelectedValue);
                    parram[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[4].Direction = ParameterDirection.Output;
                    parram[5] = new SqlParameter("@ProductXML", SqlDbType.NVarChar, 800000);
                    parram[5].Value = xmldocument;
                    parram[6] = new SqlParameter("@generatedBy", SqlDbType.BigInt);
                    parram[6].Value = Convert.ToInt64(Session["LOGID"].ToString());
                    parram[7] = new SqlParameter("@poStatus", SqlDbType.Int);
                    parram[7].Value = Convert.ToInt32(ddlstatus.SelectedValue);
                    parram[8] = new SqlParameter("@POID", SqlDbType.BigInt);
                    parram[8].Value = Convert.ToInt64(ViewState["purchaseid"].ToString());
                    parram[9] = new SqlParameter("@emailID", SqlDbType.VarChar, 100);
                    parram[9].Value = lblwareemailT.Text;
                    parram[10] = new SqlParameter("@emailMatter", SqlDbType.NVarChar, 50000);
                    parram[10].Value = Literal1.Text;
                    parram[11] = new SqlParameter("@courierID", SqlDbType.Int);
                    parram[11].Value = 0;
                    parram[12] = new SqlParameter("@trackingNo", SqlDbType.VarChar, 8000);
                    parram[12].Value = txtawbno.Text;
                    parram[13] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
                    parram[13].Value = Request.UserHostAddress;
                    parram[14] = new SqlParameter("@mailSent", SqlDbType.Int);
                    if (ddlstatus.Text.Contains("email"))
                        parram[14].Value = 1;
                    else
                        parram[14].Value = 0;
                    parram[15] = new SqlParameter("@RE_DE_ID", SqlDbType.BigInt);
                    parram[15].Value = Convert.ToInt64(ViewState["REDEID"].ToString());
                    parram[16] = new SqlParameter("@DispatchMode", SqlDbType.VarChar, 100);
                    parram[16].Value = ddshippingmode.SelectedItem.Text;
                    parram[17] = new SqlParameter("@CourierName", SqlDbType.VarChar, 100);
                    parram[17].Value = ddcouriername.SelectedItem.Text;
                    parram[18] = new SqlParameter("@TrackingNoShipped", SqlDbType.VarChar, 100);
                    parram[18].Value = txtawbno.Text.Trim();
                    parram[19] = new SqlParameter("@DispatchDate", SqlDbType.DateTime);
                    parram[19].Value = dateformat(txtdispatchdate.Text);
                    parram[20] = new SqlParameter("@NoOFbox", SqlDbType.Int);
                    parram[20].Value = Convert.ToInt32(txtnoofbox.Text.Trim());
                    parram[21] = new SqlParameter("@HandlingCharge", SqlDbType.Money);
                    parram[21].Value = Convert.ToDecimal(lblhandling.Text);
                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        if (Result == 7)
                        {
                            lblMsg1.Text = "Please wait 2 minutes !!";
                            btnsubmit.Enabled = true;
                        }
                        else
                        {
                            Response.Redirect("MSSWITDSPRecevedNote.aspx?id=" + ViewState["REDEID"].ToString());
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg1.Text = ex.Message;
            }
        }
    }
    private bool checkval()
    {
        btnsubmit.Enabled = false;
        if (ddTware.SelectedIndex == 0)
        {
            btnsubmit.Enabled = true;
            lblMsg1.Text = "Sorry !!! Before Proceeding you have to select Warehouse.";
            return false;
        }
        lblMsg1.ForeColor = System.Drawing.Color.Red;
        int count = 0;
        foreach (RepeaterItem re in StateGrid.Items)
        {
            TextBox lblQTY = (TextBox)re.FindControl("txtreceiveQty");
            int qty = Convert.ToInt32(lblQTY.Text);
            count = count + 1;
            //if (qty <= 0)
            //{
            //    lblQTY.Focus();
            //    Label1.Text = "Enter quantity !";
            //    return false;
            //}
            Label PID = (Label)re.FindControl("lblpid");
            //Label lblqtyinstock = (Label)re.FindControl("lblqtyinstock");
            string Pname = objdut.GetScalar("select Pname from product_master where pid=" + PID.Text + "").ToString();
            Label lblavailable = (Label)re.FindControl("lblavailable");
            //DataTable dtPcount = objdut.GetDataTable("select QuantityInHand=isnull(QuantityInStock,0) from BR_Inventory_master where pid=" + PID.Text + " and BRID=" + ddTware.SelectedValue + "");
            int avaible = getSellerData.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(PID.Text), "QuantityInStock");
            if (avaible > 0)
            {
                if (qty > avaible)
                {
                    btnsubmit.Enabled = true;
                    lblMsg1.Text = "Sorry!!! " + Pname + " has Only " + avaible + " quantity is available in Stock";
                    lblMsg1.Text = "Sorry!!! " + Pname + " has Only " + avaible + " quantity is available in Stock";
                    lblQTY.Focus();
                    // return false;
                }
            }
        }
        if (count == 0)
        {
            btnsubmit.Enabled = true;
            lblMsg1.Text = "No Items is selected !";
            lblMsg1.Text = "No Items is selected !";
            return false;
        }
        if (ddbranch.SelectedIndex == 0)
        {
            btnsubmit.Enabled = true;
            lblMsg1.Text = "Select Branch !";
            lblMsg1.Text = "Select Branch !";
            ddbranch.Focus();
            return false;
        }
        lblMsg1.ForeColor = System.Drawing.Color.Green;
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
            TextBox txtreceiveQty = (TextBox)ri.FindControl("txtreceiveQty");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
            if (txtreceiveQty.Text != "" && txtreceiveQty.Text != "0")
            {
                noofproduct = noofproduct + noofproduct;
                Label lblptcid = (Label)ri.FindControl("lblptcidR");
                Label lblcomoid = (Label)ri.FindControl("lblcomoidR");
                Label lblfp = (Label)ri.FindControl("lblfp");
                Label lblMRP = (Label)ri.FindControl("lblMRP");
                Label lblQTY = (Label)ri.FindControl("lblquantity");
                Label lblpid = (Label)ri.FindControl("lblpid");
                Label lblproductname = (Label)ri.FindControl("lblproductname");
                Label lblunitid = (Label)ri.FindControl("lblUID");
                Label lblbarcode = (Label)ri.FindControl("lblbarcode");
                Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
                Label lbltaxRate = (Label)ri.FindControl("lbltaxrate");
                productstatus = 1;
                XmlElement childNode = xmldoc.CreateElement("Branch");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UID", lblunitid.Text);
                childNode.SetAttribute("Qty", txtreceiveQty.Text);
                childNode.SetAttribute("BARCODE", lblbarcode.Text.ToUpper().Trim());
                childNode.SetAttribute("BATCHNO", "");
                childNode.SetAttribute("ExpiryDate", "01-01-1900");
                childNode.SetAttribute("pstatus", productstatus.ToString());
                childNode.SetAttribute("pstatus", productstatus.ToString());
                childNode.SetAttribute("MRP", lblMRP.Text);
                childNode.SetAttribute("FP", lblfp.Text);
                childNode.SetAttribute("TaxRate", lbltaxRate.Text);
                childNode.SetAttribute("TaxHead", lbltaxhead.Text);
                RootNode.AppendChild(childNode);
            }
        }
        XMLD = xmldoc.OuterXml;
        return XMLD;
    }
    protected void txtbx_TextChanged(object sender, EventArgs e)
    {
        TextBox txtqty = (TextBox)sender as TextBox;
        if (txtqty.Text != "")
        {
            int qty = Convert.ToInt32(txtqty.Text);
            RepeaterItem index = txtqty.NamingContainer as RepeaterItem;
            int no = index.ItemIndex;
            Label PID = (Label)StateGrid.Items[no].FindControl("lblpid");
            Label lbldispatchqty = (Label)StateGrid.Items[no].FindControl("lbldispatchqty");
            int q1 = Convert.ToInt32(lbldispatchqty.Text);
            if (qty > q1)
            {
                lblMsg1.Text = "Sorry!!! shipp quantity can't greater than dispatched quantity !!";
                txtqty.Focus();
                return;
            }
        }
        showDetails();
    }
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            CheckBox chk = (CheckBox)StateGrid.Items[i].FindControl("chkbxstatus");
            chk.Checked = false;
        }
        if (e.CommandName == "recalculate")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            CheckBox chk = (CheckBox)StateGrid.Items[i].FindControl("chkbxstatus");
            chk.Checked = true;
        }
    }
    protected void ddbranch_SelectedIndexChanged(object sender, EventArgs e)
    {
        string query = "select b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId, Address=s.statename+' '+c.Cityname +'-'+b.pincode from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and b.brid=" + ddbranch.SelectedValue + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            lblbaranchc.Text = dt.Rows[0]["contactPerson"].ToString();
            lblbranchEmail.Text = dt.Rows[0]["EmailId"].ToString();
            lblbranchmobile.Text = dt.Rows[0]["MobileNo"].ToString();
            lblbranchAddress.Text = dt.Rows[0]["Address"].ToString();
        }
    }
    protected void ddTware_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddTware.SelectedIndex > 0)
        {
            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.statename,c.Cityname from branch_master w,state s,city c where w.distid=c.CTID and w.SID=s.SID and w.brid=" + ddTware.SelectedValue + "");
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblwarenameT.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblwaremobileT.Text = dtwarehouseInfo.Rows[0]["mobileno"].ToString();
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["statename"].ToString() + "," + dtwarehouseInfo.Rows[0]["Cityname"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString() + "," + dtwarehouseInfo.Rows[0]["brAddress"].ToString();
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                bindgridview(Convert.ToInt32(ViewState["poid"].ToString()));
            }
        }
        else
        {
            //StateGrid.DataSource = null;
            //StateGrid.DataBind();
            lblwarenameT.Text = "N/A";
            lblwaremobileT.Text = "N/A";
            lblwareHaddressT.Text = "N/A";
            lblwareemailT.Text = "N/A";
        }
    }
    protected void lblhandling_TextChanged(object sender, EventArgs e)
    {
    }
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        int show = 0;
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType==ListItemType.AlternatingItem)
        {
            Label lblFP = (Label)e.Item.FindControl("lblFP");
            Label lblTaxAmount = (Label)e.Item.FindControl("lblTaxAmount");
            Label lblrowMRP = (Label)e.Item.FindControl("lblrowMRP");            
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            TextBox lblQTY = (TextBox)e.Item.FindControl("txtreceiveQty");

            HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
            int iscombo=Convert.ToInt16(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid="+lblpid.Text+""));
            if(iscombo==1)
            {
                string uu = "";
                int TOSID = OBJTOPO.GetSID(Convert.ToInt32(ddbranch.SelectedValue), "BRANCH");
                int FromSID = OBJTOPO.GetSID(Convert.ToInt32(ddTware.SelectedValue), "BRANCH");
                ComboTax = 0;
                ComboTax = 0; ComboFPSum = 0;
                ComboTotalFPSum = 0;
                ComboTotalMargin = 0;
                if (TOSID == FromSID && cform.Checked != true)
                {
                    //uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";                    
                    //uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                else
                {
                    if (cform.Checked == true)
                    {
                        uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    }
                    else
                    {
                        uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";

                    }

                }

                GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                dt = objdut.GetDataTable(uu);
                GridView2.DataSource = dt;
                GridView2.DataBind();

                lblFP.Text = string.Format("{0:f}", ComboFPSum);
                lblTaxAmount.Text = string.Format("{0:f}", ComboTax);
                lblrowMRP.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(lblQTY.Text));
            }
            


            int qty = 0;
            int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from Re_de_Note RE, Re_de_Note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + " and RED.PID=" + lblpid.Text + ""));
            int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from re_de_note RE, re_de_note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + " and RED.PID=" + lblpid.Text + " and RE.Note_type='TDN' and RE.Status>0"));
            qty = q1 - q2;
            if (qty == 0)
            {
                lblQTY.Enabled = false;
                e.Item.Visible = false;
            }
            else
            {
                show = show + 1;
                lblQTY.Text = qty.ToString();
            }
        }
    }

    protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblTEWP = (Label)e.Row.FindControl("lblTEWP");
            Label lbltaxAmountG = (Label)e.Row.FindControl("lbltaxAmountG");
            Label lblquantityG = (Label)e.Row.FindControl("lblquantityG");
            Label NetAmount = (Label)e.Row.FindControl("NetAmount");

            ComboTax = ComboTax + Convert.ToDecimal(lbltaxAmountG.Text) * Convert.ToDecimal(lblquantityG.Text);
            ComboFPSum = ComboFPSum + (Convert.ToDecimal(lblTEWP.Text) * Convert.ToDecimal(lblquantityG.Text));
            NetAmount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblTEWP.Text) + Convert.ToDecimal(lbltaxAmountG.Text)) * Convert.ToDecimal(lblquantityG.Text));
            ComboTotalFPSum = ComboTotalFPSum + (Convert.ToDecimal(NetAmount.Text));

        }
    }
    protected void ddshippingmode_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddshippingmode.SelectedIndex > 0)
        {
            string courierString = "Select Name,ID from Courier_master where Active=1 and id<>8 order by Name";
            if (ddshippingmode.SelectedValue == "ByHand")
                courierString = "Select Name,ID from Courier_master where Active=1 and id=8 order by Name";
            DataTable dataCourier = objdut.GetDataTable(courierString);
            if (dataCourier.Rows.Count > 0)
            {
                ddcouriername.Items.Clear();
                ddcouriername.DataSource = dataCourier;
                ddcouriername.DataTextField = "Name";
                ddcouriername.DataValueField = "ID";
                ddcouriername.DataBind();
                ddcouriername.Items.Insert(0, new ListItem("-- Select Courier--"));
            }
        }
    }
}