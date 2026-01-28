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

public partial class CNF_RecevedNoteFranchSide : System.Web.UI.Page
{

    string sendingmailid, sendingmailpass, sendinghost;
    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    TOPOManagement OBJTOPO = new TOPOManagement();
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
    int REDEID;
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["CNF"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
       
        if (!IsPostBack)
        {
            Session.Remove("Data");
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
           
            bindCompanydetails();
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
                    //bindgridview(REDEID);
                }
            }
            bindgridview(int.Parse(ViewState["REDEID"].ToString()));
            int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from Re_de_Note RE, Re_de_Note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + " and  RE.Note_type='TDN' and RE.Status=1"));
            int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from re_de_note RE, re_de_note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + " and  RE.Note_type='TRN' "));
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
            ddbranch.Items.Insert(0, "- Select Ware House -");
        }

        ddbranch.SelectedValue = brid.ToString();
        if (ddbranch.SelectedIndex > 0)
        {

            string query = "select B.TIN, b.franchisee, brname1=b.brname+'( '+b.brcode+')' ,b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=(b.brAddress+', '+s.statename +'-'+b.pincode)  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and isnull(franchisee,0)<>0 and b.brid=(select transferto from Purchase_Order where POID=" + ViewState["purchaseid"].ToString() + ")";
            DataTable dtPDP = objdut.GetDataTable(query);
            if (dtPDP.Rows.Count > 0)
            {
                ViewState["PDPTYPE"] = "PFP";
                if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 1)
                {
                    lblpdptype.Text = "Franchisee";
                    ViewState["PDPTYPE"] = "PDPF";
                }
                else if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 2)
                {
                    lblpdptype.Text = "Warehouse";
                }
                else if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 3)
                {
                    lblpdptype.Text = "C & F";
                }
                else if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 4)
                {
                    lblpdptype.Text = "Stock Point";
                }
                ddbranch.DataSource = dtPDP;
                ddbranch.DataTextField = "brname1";
                ddbranch.DataValueField = "brid";
                ddbranch.DataBind();
                ddbranch.Items.Insert(0, "- PDP/PDP(F) -");
                ddbranch.SelectedValue = brid.ToString();
                lblbaranchc.Text = dtPDP.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dtPDP.Rows[0]["EmailId"].ToString();
                lblGST1.Text = dtPDP.Rows[0]["TIN"].ToString();
                lblbranchmobile.Text = dtPDP.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dtPDP.Rows[0]["Address"].ToString();
                txtbillingaddress.Text = dtPDP.Rows[0]["Address"].ToString();
                Label8.Text="GSTIN: "+ dtPDP.Rows[0]["TIN"].ToString();
            }
            int RecieveStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddbranch.SelectedValue + "").ToString());
            int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
            if (RecieveStateId != TransferStateId)
            {
                lblstatetsnmessage.Text = " (Inter State)";
                cform.Checked = true;

                cform.Enabled = true;

            }
            else
            {
                lblstatetsnmessage.Text = "";
                cform.Checked = false;
                cform.Enabled = false;
            }
              showDetails();
        }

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
            ddTware.Items.Insert(0, "- Select Ware House -");
        }

        ddTware.SelectedValue = warehouse.ToString();
        if (ddTware.SelectedIndex > 0)
        {

            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.TIN, w.franchisee,w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,city c where w.distid=c.CTID and  w.brid=" + ddTware.SelectedValue + " and w.SID=s.SID");
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblwarenameT.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblwaremobileT.Text = dtwarehouseInfo.Rows[0]["mobileno"].ToString();
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["brAddress"].ToString() + ", " + dtwarehouseInfo.Rows[0]["statename"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString();
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                lblGST.Text = dtwarehouseInfo.Rows[0]["TIN"].ToString();
                ddlFromID.SelectedValue = dtwarehouseInfo.Rows[0]["franchisee"].ToString();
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
                string Username = "";
                string Genearatedremark = "";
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
                    HyperLink2.Text = "Partiallyshipped";

                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    Genearatedby = "Shipped by: " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                    HyperLink2.Text = "Shipped";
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
                if (dr["ocaption"].ToString() == "approved")
                {
                    lblApprove.ForeColor = System.Drawing.Color.FromName("#389Bc5");

                    angrApprove.Attributes["bubbletooltip"] = Toltips.Text;
                    Orderstatusgame = "approved";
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

                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    HyperLink2.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    angerShip.Attributes["bubbletooltip"] = ViewState["partial"].ToString() + Toltips.Text;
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
                    angerrecved.Attributes["bubbletooltip"] = ViewState["partialrecievedOLD"].ToString() + ViewState["partialrecieved"].ToString() + Toltips.Text;

                }
            }
        }
        int s = Convert.ToInt32(objdut.GetScalar("select poStatus from Purchase_Order where poid=" + ViewState["purchaseid"].ToString() + ""));
        string querycat = "";
        querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('received'))";
        DataTable catdt = objdut.GetDataTable(querycat);
        if (catdt.Rows.Count > 0)
        {
            ddlstatus.DataSource = catdt;
            ddlstatus.DataTextField = "sstatus";
            ddlstatus.DataValueField = "id";
            ddlstatus.DataBind();
            ddlstatus.Items.Insert(0, "--- Select Status --- ");
        }

    }
   
    private void bindcategory(int poid)
    {

    }
    protected void bindCompanydetails()
    {
        string comdts = " select * from company_setting";
        DataTable dtcom = objdut.GetDataTable(comdts);
        if (dtcom.Rows.Count > 0)
        {
            conpanylogo.ImageUrl = dtcom.Rows[0]["com_logo"].ToString();
            lblcompanyaddress.Text = dtcom.Rows[0]["com_name"].ToString() + "<br/> " + dtcom.Rows[0]["com_address"].ToString() + "<br/><br/>GSTIN: " + dtcom.Rows[0]["com_tinNo"].ToString();
            txtbillingaddress.Text = dtcom.Rows[0]["com_name"].ToString() + ", " + dtcom.Rows[0]["com_address"].ToString();
            Label3.Text = dtcom.Rows[0]["com_name"].ToString();
            Label4.Text = "GSTIN: " + dtcom.Rows[0]["com_tinNo"].ToString();
            Label7.Text= dtcom.Rows[0]["com_name"].ToString();
        }
    }


    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("Default.aspx");
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {

    }
    private void bindgridview(int redeid)
    {
        string productquery = "select U.U_code,U.UID ,p.pcode,red.IGST,RED.SGST,RED.CGST,RED.TAXHead,RED.TaxRate,MRP=red.MRP,p.ptcid,p.comodity_id,DP=RED.PurPrice,taxAmount=red.UnitPrice*red.taxrate/100, FP=red.UnitPrice, totalMRP=red.QTY*(red.UnitPrice+(red.UnitPrice*red.TaxRate/100)), RED.BARCODE,RED.RE_DE_DID,RED.ExpiryDate,U.U_code,U.UID,P.pid,P.pname,Red.QTy,RE.Notedate,Re.status,RE.Notecode from   product_master p,Unit_master U,Re_de_note RE ,re_de_note_details red where red.UID=U.Uid and red.Re_de_Id=Re.Re_de_Id and red.pid=p.pid   and RE.Note_type='TDN'   and RE.RE_DE_ID=" + redeid + " ";
        productquery += " order by p.pname";

        DataTable productresult = objdut.GetDataTable(productquery);
        if (productresult.Rows.Count > 0)
        {
            StateGrid.DataSource = productresult;
            StateGrid.DataBind();
            showDetails();
            StateGrid.Visible = true;
            tblStateGrid.Visible = true;
        }
        else
        {

            StateGrid.DataSource = null;
            StateGrid.DataBind();
            FIELDSET1.Visible = false;
            lblMsg1.Text = "No Record Found !!";
        }

    }
    protected void showDetails()
    {
        totalmrp = 0;
        totalhandling = 0;
        decimal taxrate=0;


        foreach (RepeaterItem ri in StateGrid.Items)
        {
            Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
            Label lbltaxRate = (Label)ri.FindControl("lbltaxRate");
            TextBox txtQTY = (TextBox)ri.FindControl("txtreceiveQty");
            Label lblFP = (Label)ri.FindControl("lblFP");
            Label lbldp = (Label)ri.FindControl("lbldp");
            Label lbltaxAmount = (Label)ri.FindControl("lbltaxAmount");

            totalmrp = totalmrp + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lblFP.Text)));
            taxrate=taxrate+(Convert.ToDecimal(txtQTY.Text)*Convert.ToDecimal(lbltaxAmount.Text));

        }
            lblSubT.Text = string.Format("{0:f}", totalmrp);
            lblTax.Text = string.Format("{0:f}",taxrate);
            lbltotalnet.Text = string.Format("{0:f}", (Convert.ToDecimal(lblTax.Text) + Convert.ToDecimal(lblSubT.Text)));

            gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
            lblGT.Text = String.Format("{0:f}", gtotal);
    }
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        btnsubmit.Enabled = false;
        if (StateGrid.Items.Count < 0)
        {
            lblMsg1.Text = "Enter atleast one product !";
            lblMsg1.Text = "Enter atleast one product !";
            bindstatus();
            return;
        }
        if (ddlstatus.SelectedIndex == 0)
        {
            lblMsg1.Text = "Select TO Status !!";
            lblMsg1.Text = "Select TO Status !!";
            ddlstatus.Focus();
            bindstatus();
            return;
        }

        if (txtAWB.Text == "")
        {
            lblMsg1.Text = "Enter Remarks!!";
            lblMsg1.Text = "Enter Remarks!!";
            txtAWB.Focus();
            bindstatus();
            return;
        }

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            int qty = 0;
            Label lblpid = (Label)ri.FindControl("lblpid");
            TextBox lblQTY = (TextBox)ri.FindControl("txtreceiveQty");
            int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from Re_de_Note RE, Re_de_Note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + " and RED.pid=" + lblpid.Text + " and RE.Note_Type='TDN' and RE.Status=1"));
            int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from re_de_note RE, re_de_note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + " and RED.pid=" + lblpid.Text + " and RE.Note_Type='TRN' and RE.Status>0"));            
            qty = q1 - q2;
            if (lblQTY.Text == "")
            {
                lblQTY.Focus();
                lblMsg1.Text = "Enter No. of qty you want to receive.";
                lblMsg1.Text = "Enter No. of qty you want to receive.";
                bindstatus();
                return;
            }
            if (qty != 0)
            {
                if (Convert.ToInt32(lblQTY.Text) > qty)
                {
                    lblQTY.Focus();
                    lblMsg1.Text = "Quantity can't be greater than as dispatched quantity !";
                    lblMsg1.Text = "Quantity can't be greater than as dispatched quantity !";
                    bindstatus();
                    return;
                }
            }
        }
        savedetails();
        bindstatus();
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

            quantity = StateGrid.Items.Count;


            string xmldocument = xmlBuild();
            try
            {
                if (xmldocument != "")
                {
                    string spName = "Usp_rechargeBranch_Franchisee";
                    SqlParameter[] parram = new SqlParameter[19];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "UPDATERECV";

                    parram[1] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddbranch.SelectedValue);

                    parram[2] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[2].Value = noofproduct;

                    parram[3] = new SqlParameter("@WHID", SqlDbType.BigInt);
                    parram[3].Value = Convert.ToInt64(ddTware.SelectedValue);

                    parram[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[4].Direction = ParameterDirection.Output;

                    parram[5] = new SqlParameter("@ProductXML", SqlDbType.VarChar, 800000);
                    parram[5].Value = xmldocument;

                    parram[6] = new SqlParameter("@generatedBy", SqlDbType.BigInt);
                    parram[6].Value = Convert.ToInt64(Session["UserID"].ToString());

                    parram[7] = new SqlParameter("@poStatus", SqlDbType.Int);
                    parram[7].Value = Convert.ToInt32(ddlstatus.SelectedValue);

                    parram[8] = new SqlParameter("@cForm", SqlDbType.Int);
                    if (cform.Checked == true)
                    {
                        parram[8].Value = 1;
                    }
                    else
                    {
                        parram[8].Value = 0;
                    }

                    parram[9] = new SqlParameter("@fForm", SqlDbType.Int);
                    if (FForm.Checked == true)
                    {
                        parram[9].Value = 1;
                    }
                    else
                    {
                        parram[9].Value = 0;
                    }

                    parram[10] = new SqlParameter("@POID", SqlDbType.BigInt);
                    parram[10].Value = Convert.ToInt64(ViewState["purchaseid"].ToString());
                    parram[11] = new SqlParameter("@emailID", SqlDbType.VarChar, 100);
                    parram[11].Value = lblwareemailT.Text;

                    parram[12] = new SqlParameter("@emailMatter", SqlDbType.NVarChar, 50000);
                    parram[12].Value = Literal1.Text;

                    parram[13] = new SqlParameter("@courierID", SqlDbType.Int);
                    parram[13].Value = 0;

                    parram[14] = new SqlParameter("@trackingNo", SqlDbType.VarChar, 30);
                    parram[14].Value = txtAWB.Text;


                    parram[15] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
                    parram[15].Value = Request.UserHostAddress;

                    parram[16] = new SqlParameter("@mailSent", SqlDbType.Int);
                    if (ddlstatus.Text.Contains("email"))
                        parram[16].Value = 1;
                    else
                        parram[16].Value = 0;
                    parram[17] = new SqlParameter("@RE_DE_ID", SqlDbType.BigInt);
                    parram[17].Value = Convert.ToInt64(ViewState["REDEID"].ToString());
                    parram[18] = new SqlParameter("@Handlingcharge", SqlDbType.Money);
                    parram[18].Value = Convert.ToDecimal(lblhandling.Text);
                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        lblMsg1.ForeColor = System.Drawing.Color.Green;
                        lblMsg1.Text = "Successfully Generated TO Received Note !!";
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
        if (ddTware.SelectedIndex == 0)
        {
            lblMsg1.Text = "Sorry !!! Before Proceeding you have to select Warehouse.";
            return false;
        }
        lblMsg1.ForeColor = System.Drawing.Color.Red;
        int count = 0;

        if (ddbranch.SelectedIndex == 0)
        {
            lblMsg1.Text = "Select Branch !";
            ddbranch.Focus();
            btnsubmit.Enabled = true;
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
            TextBox txtQTY = (TextBox)ri.FindControl("txtreceiveQty");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");

            if (txtQTY.Text != "" && txtQTY.Text != "0")
            {
                noofproduct = noofproduct + noofproduct;
                Label lblptcid = (Label)ri.FindControl("lblptcidR");
                Label lblcomoid = (Label)ri.FindControl("lblcomoidR");
                Label lblFP = (Label)ri.FindControl("lblFP");
                Label lblbarcode = (Label)ri.FindControl("lblbarcode");
                Label lblQTY = (Label)ri.FindControl("lblquantity");
                Label lblpid = (Label)ri.FindControl("lblpid");
                Label lblproductname = (Label)ri.FindControl("lblproductname");
                Label lblunitid = (Label)ri.FindControl("lblUID");
                Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
                Label lbltaxRate = (Label)ri.FindControl("lbltaxRate");
                Label lblIGST = (Label)ri.FindControl("lblIGST");
                Label lblCGST = (Label)ri.FindControl("lblCGST");
                Label lblSGST = (Label)ri.FindControl("lblSGST");
                productstatus = 1;
                XmlElement childNode = xmldoc.CreateElement("Branch");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UID", lblunitid.Text);
                childNode.SetAttribute("Qty", txtQTY.Text);
                childNode.SetAttribute("BARCODE", lblbarcode.Text.ToUpper().Trim());
                childNode.SetAttribute("BATCHNO", "");
                childNode.SetAttribute("ExpiryDate", "01-01-1900");
                childNode.SetAttribute("pstatus", productstatus.ToString());
                childNode.SetAttribute("FP", lblFP.Text);
                childNode.SetAttribute("TaxRate", lbltaxRate.Text);
                childNode.SetAttribute("TaxHead", lbltaxhead.Text);
                childNode.SetAttribute("IGST", lblIGST.Text);
                childNode.SetAttribute("CGST", lblCGST.Text);
                childNode.SetAttribute("SGST", lblSGST.Text);

                RootNode.AppendChild(childNode);
            }
        }
        XMLD = xmldoc.OuterXml;
        return XMLD;

    }
    protected void txtbx_TextChanged(object sender, EventArgs e)
    {
        bindstatus();        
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
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["brAddress"].ToString()+", "+ dtwarehouseInfo.Rows[0]["statename"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString();
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();

                bindgridview(Convert.ToInt32(ViewState["poid"].ToString()));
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


    protected void lblhandling_TextChanged(object sender, EventArgs e)
    {
        lblcharge.Text = lblhandling.Text;
    }
    protected void ddproduct_SelectedIndexChanged(object sender, EventArgs e)
    {
    }
    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {


    }

    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
           Label lbltaxAmount = (Label)e.Item.FindControl("lbltaxAmount");
            Label lblFP = (Label)e.Item.FindControl("lblFP");
            Label lbltaxRate = (Label)e.Item.FindControl("lblTax_Rate");
            Label lblrowMRP = (Label)e.Item.FindControl("lblrowMRP");
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            TextBox lblQTY = (TextBox)e.Item.FindControl("txtreceiveQty");

            int iscombo = (Convert.ToInt32(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid='" + lblpid.Text + "'")));
            if (iscombo == 1)
            {
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                ComboTax = 0;
                ComboFPSum = 0;
                ComboTotalFPSum = 0;
                ComboTotalMargin = 0;
                string uu = "";
                int ToSID = 0;
                int FromSID = 0;
                ToSID = OBJTOPO.GetSID(Convert.ToInt32(ddbranch.SelectedValue), "BRANCH");
                FromSID = OBJTOPO.GetSID(Convert.ToInt32(ddTware.SelectedValue), "BRANCH");
                if (ToSID == FromSID && cform.Checked == true)
                {
                    //uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";                    
                    uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                else
                {
                    if (ToSID != FromSID && cform.Checked == true)
                    {
                        uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    }
                    else
                        uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                DataTable Dtcombo = objdut.GetDataTable(uu);
                GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                if (Dtcombo.Rows.Count > 0)
                {
                    GridView2.DataSource = Dtcombo;
                    GridView2.DataBind();
                }
                if (FForm.Checked != true)
                {

                    lblFP.Text = string.Format("{0:f}", ComboFPSum);
                    lbltaxAmount.Text = string.Format("{0:f}", ComboTax);
                    lblrowMRP.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(lblQTY.Text));
                }
                else
                {
                    lblrowMRP.Text = string.Format("{0:f}", Convert.ToDecimal(lblFP.Text) * Convert.ToDecimal(lblQTY.Text));
                }
            }
            int qty = 0;

            int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from Re_de_Note RE, Re_de_Note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + " and RED.PID=" + lblpid.Text + "  and RE.Note_type='TDN' and RE.Status=1"));

            int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from re_de_note RE, re_de_note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.RE_DE_ID=" + ViewState["REDEID"].ToString() + " and RED.PID=" + lblpid.Text + " and RE.Note_type='TRN' "));

            qty = q1 - q2;
            if (qty == 0)
            {
                e.Item.Visible = false;

            }
            else
            {
                lblQTY.Text = qty.ToString();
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

            ComboTax = ComboTax + Convert.ToDecimal(lblGtaxAmount.Text) * Convert.ToDecimal(lblquantityG.Text);
            ComboFPSum = ComboFPSum + (Convert.ToDecimal(lblTEWP.Text) * Convert.ToDecimal(lblquantityG.Text));
            Netamount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblTEWP.Text) + Convert.ToDecimal(lblGtaxAmount.Text)) * Convert.ToDecimal(lblquantityG.Text));
            ComboTotalFPSum = ComboTotalFPSum + (Convert.ToDecimal(Netamount.Text));
        }
    }
    protected void ddlFromID_SelectedIndexChanged(object sender, EventArgs e)
    {
        StateGrid.DataSource = null;
        StateGrid.DataBind();
        if (ddlFromID.SelectedIndex > 0)
        {
            bindwarehouse(Convert.ToInt32(ddlFromID.SelectedValue.ToString()));
        }
    }
}