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

public partial class HO_ShippedDispatchedWHH : System.Web.UI.Page
{
    string sendingmailid, sendingmailpass, sendinghost;
    DataUtility objdut = new DataUtility();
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
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["ADID"] != null)
        {
        }
        else
        {
            Response.Redirect("~/BOL/Login.aspx");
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
            ddrop();
            if (Request.QueryString.Count > 0)
            {
                int REDEID = Convert.ToInt32(Request.QueryString[0].ToString());
                ViewState["REDEID"] = Request.QueryString[0].ToString();
                ViewState["purchaseid"] = objdut.GetScalar("select poid from re_de_note where re_de_id=" + REDEID + "").ToString();
                bindstatus();
                bindgridview(REDEID);
                //  bindReceivedDispatch(poidq);
                warehouse = Convert.ToInt32(objdut.GetScalar("SELECT transferfrom FROM PURCHASE_ORDER WHERE POID=" + ViewState["purchaseid"].ToString() + "").ToString());
                int brid = Convert.ToInt32(objdut.GetScalar("SELECT transferTO FROM PURCHASE_ORDER WHERE POID=" + ViewState["purchaseid"].ToString() + "").ToString());
                bindwarehouse(warehouse);
                bindBranch(Convert.ToInt32(objdut.GetScalar("SELECT transferTO FROM PURCHASE_ORDER WHERE POID=" + ViewState["purchaseid"].ToString() + "").ToString()));

                if (Convert.ToBoolean(objdut.GetScalar("SELECT cform FROM PURCHASE_ORDER WHERE POID=" + ViewState["purchaseid"].ToString() + "").ToString()) == true)
                {
                    cform.Checked = true;
                }
                else
                {
                    cform.Checked = false;
                }


                txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", objdut.GetScalar("SELECT podate FROM PURCHASE_ORDER WHERE POID=" + ViewState["purchaseid"].ToString() + ""));
                txtOrderno.Text = objdut.GetScalar("SELECT POnumber FROM PURCHASE_ORDER WHERE POID=" + ViewState["purchaseid"].ToString() + "").ToString();
            }
            int POstatusCheck = Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where Poid=" + ViewState["purchaseid"].ToString() + ""));
            if (POstatusCheck != 0)
            {
                ddlFromID.Enabled = false;
                ddTware.Enabled = false;
                ddbranch.Enabled = false;
                cform.Enabled = false;
                txtrequiredby.Enabled = false;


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
    protected void ddrop()
    {

        //string sttax = "select taxid,TC_Name,show=TC_Name+'('+convert(varchar,TC_rate)+'%)' from TAX_CATEGORY where active=1 order by TC_Name";
        string vendor = "select ptcid,class from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type in ('TO','Product sell')) order by class";

        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddtax.DataSource = dttax;
            ddtax.DataTextField = "class";
            ddtax.DataValueField = "ptcid";
            ddtax.DataBind();
            ddtax.Items.Insert(0, "- Tax Head -");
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

            string query = "select b.franchisee, brname1=b.brname+'( '+b.brcode+')' ,b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and isnull(franchisee,0)=1 and b.brid=(select transferto from Purchase_Order where POID=" + ViewState["purchaseid"].ToString() + ")";
            DataTable dtPDP = objdut.GetDataTable(query);
            if (dtPDP.Rows.Count > 0)
            {
                ViewState["PDPTYPE"] = "PFP";
                if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 1)
                {
                    lblpdptype.Text = "PDP(F)";
                    ViewState["PDPTYPE"] = "PDPF";
                }
                ddbranch.DataSource = dtPDP;
                ddbranch.DataTextField = "brname1";
                ddbranch.DataValueField = "brid";
                ddbranch.DataBind();
                ddbranch.Items.Insert(0, "- PDP/PDP(F) -");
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
                cform.Checked = true;
                ddtax.Enabled = true;

                cform.Enabled = true;
                ddtax.SelectedIndex = 0;
            }
            else
            {
                lblstatetsnmessage.Text = "";
                cform.Checked = false;
                cform.Enabled = false;
                ddtax.Enabled = false;
                ddtax.SelectedValue = "1";
            }
            //  showDetails();
        }

        else
        {
            //StateGrid.DataSource = null;
            //StateGrid.DataBind();
            //lblwarenameT.Text = "N/A";
            //lblwaremobileT.Text = "N/A";
            //lblwareHaddressT.Text = "N/A";
            //lblwareemailT.Text = "N/A";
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

            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.franchisee,w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,city c where w.distid=c.CTID and  w.brid=" + ddTware.SelectedValue + " and w.SID=s.SID");
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblwarenameT.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblwaremobileT.Text = dtwarehouseInfo.Rows[0]["mobileno"].ToString();
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["statename"].ToString() + "," + dtwarehouseInfo.Rows[0]["Cityname"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString() + "," + dtwarehouseInfo.Rows[0]["brAddress"].ToString();
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                ddlFromID.SelectedValue = dtwarehouseInfo.Rows[0]["franchisee"].ToString();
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
                string Username = "";
                if (Convert.ToInt32(objdut.GetScalar("select Count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString()) > 0)
                {
                    Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                }
                else
                {
                    Username = objdut.GetScalar("select contactPerson from branch_master where brid=" + dr["Updatedby"].ToString() + "").ToString();
                }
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
            lblcompanyaddress.Text = dtcom.Rows[0]["com_name"].ToString() + ", " + dtcom.Rows[0]["com_address"].ToString();
            txtbillingaddress.Text = dtcom.Rows[0]["com_name"].ToString() + ", " + dtcom.Rows[0]["com_address"].ToString();
        }
    }


    protected void bindp(int scate)
    {

    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("GeneratetotoB.aspx");
    }

    private void bindgridview(int redeid)
    {

        //string productquery = "select U.U_code,U.UID ,p.ptcid,p.commodity_id,DP=((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))) ,FP=(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))))-(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100)))*p.dmargin/100), totalmrp=((((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))))-(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100)))*p.dmargin/100))*RED.qty,RED.MRP,p.pcode,P.pid,P.pname,Red.QTy,RE.Notedate,Re.status,RE.Notecode,RED.BARCODE,RED.Re_DE_DID,RED.ExpiryDate from   product_master p,Unit_master U,Re_de_note RE ,re_de_note_details red where red.UID=U.Uid and red.Re_de_Id=Re.Re_de_Id and red.pid=p.pid   and RE.Note_type='TDN' and RE.RE_DE_ID=" + redeid + " ";
        string productquery = "select U.U_code,U.UID ,p.ptcid,p.comodity_id,DP=((RED.MRP-(RED.MRP*p.directDiscount/100))-((RED.MRP-(RED.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))) ,FP=red.UnitPrice, totalmrp=((red.UnitPrice*RED.qty)+RED.TaxAmount),RED.MRP,p.pcode,P.pid,P.pname,Red.QTy,RE.Notedate,Re.status,RE.Notecode,RED.BARCODE,RED.Re_DE_DID,RED.ExpiryDate, red.taxrate, red.taxAmount from   product_master p,Unit_master U,Re_de_note RE ,re_de_note_details red where red.UID=U.Uid and red.Re_de_Id=Re.Re_de_Id and red.pid=p.pid   and RE.Note_type='TDN' and RE.RE_DE_ID=" + redeid + " ";


        productquery += " order by p.pname";
//        txtAWB.Text = productquery;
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
            Label1.Text = "No Record Found !!";
        }

    }
    protected void showDetails()
    {
        ddtax.SelectedValue = "1004";
        totalmrp = 0;
        totalhandling = 0;
        totaltaxamount = 0;
        if (cform.Checked == true)
        {
            if (ddTware.SelectedIndex > 0)
            {
                int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
                if (ddtax.SelectedIndex > 0)
                {
                    int count = 0;
                    count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid=" + TransferStateId + "   and isActive=1 and ptcid=" + ddtax.SelectedValue + "").ToString());
                    if (count > 0)
                    {
                        taxrate = taxrate + (Convert.ToDecimal(lblSubT.Text) * Convert.ToDecimal(objdut.GetScalar("select top 1 rate from taxrate where stateid=" + TransferStateId + "   and isActive=1 and ptcid=" + ddtax.SelectedValue + " order by rate desc").ToString()) / 100);
                    }
                }
                else
                {
                    taxrate = 2;
                }
              //  lblTax.Text = String.Format("{0:f}", totaltaxamount);
                totaltaxamount = taxrate;

            }
        }
        else
        {
            ddtax.SelectedValue = "1";
            ddtax.Enabled = false;
        }


        if (cform.Checked == true)
        {
            if (ddTware.SelectedIndex > 0)
            {
                int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
                if (ddtax.SelectedIndex > 0)
                {
                    int count = 0;
                    count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid=" + TransferStateId + "   and isActive=1 and ptcid=" + ddtax.SelectedValue + "").ToString());
                    if (count > 0)
                    {
                        taxrate = taxrate + (Convert.ToDecimal(lblSubT.Text) * Convert.ToDecimal(objdut.GetScalar("select top 1 rate from taxrate where stateid=" + TransferStateId + "   and isActive=1 and ptcid=" + ddtax.SelectedValue + " order by rate desc").ToString()) / 100);
                    }
                }
                else
                {
                    taxrate = 2;
                }
                //lblTax.Text = String.Format("{0:f}", totaltaxamount);
                totaltaxamount = taxrate;

            }
        }
        else
        {
            ddtax.SelectedValue = "1";
            ddtax.Enabled = false;
        }

        totaltaxamount = 0;
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtreceiveQty");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfb = (Label)ri.FindControl("lblfp");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblTaxR = (Label)ri.FindControl("lblTaxR");
            Label lblTaxA = (Label)ri.FindControl("lblTaxA");


            Label lblptcid = (Label)ri.FindControl("lblptcidR");
            Label lblcomoid = (Label)ri.FindControl("lblcomoidR");

            totalmrp = totalmrp + (Convert.ToDecimal(lblfb.Text) * Convert.ToDecimal(txtQTY.Text));
            totaltaxamount = totaltaxamount + (Convert.ToDecimal(lblTaxA.Text));
            //if (ddtax.SelectedIndex > 0)
            //{
            //    if (ddTware.SelectedIndex > 0)
            //    {
            //        int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
            //        int count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid=" + TransferStateId + " and ptcid=" + lblptcid.Text + " and comoid=" + lblcomoid.Text + " and isActive=1 ").ToString());
            //        if (count > 0)
            //        {
            //            taxrate = taxrate + Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lblfb.Text) * Convert.ToDecimal(objdut.GetScalar("select rate from taxrate where stateid=" + TransferStateId + " and ptcid=" + lblptcid.Text + " and comoid=" + lblcomoid.Text + " and isActive=1 ").ToString()) / 100);
            //        }
            //        else
            //        {
            //            taxrate = taxrate + 0;
            //        }
            //    }
            //    lblTax.Text = String.Format("{0:f}", totaltaxamount);
            //    totaltaxamount = taxrate;

            //}
        }
        lblSubT.Text = totalmrp.ToString();


        decimal adjustamount = Convert.ToDecimal(lbladjust.Text);

        decimal diamount = (Convert.ToDecimal(lblSubT.Text) * Convert.ToDecimal(txtdiscount.Text)) / 100;
        lblDiscount.Text = diamount.ToString();

        //totaltaxamount = 0;

        lblTax.Text = String.Format("{0:f}", totaltaxamount);
        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) - Convert.ToDecimal(lblDiscount.Text)).ToString();


        //if (ViewState["adjustTp"] != null)
        //{

        //    if (ViewState["adjustTp"].ToString() != "P")
        //    {
        //        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
        //        gtotal = (gtotal + adjustamount);
        //        if (gtotal <= 0)
        //        {
        //            lblGT.Text = String.Format("{0:f}", 0);
        //        }
        //        else
        //        {
        //            lblGT.Text = String.Format("{0:f}", gtotal);
        //        }
        //    }
        //    else
        //    {

        //        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
        //        gtotal = (gtotal - adjustamount);
        //        if (gtotal <= 0)
        //        {
        //            lblGT.Text = String.Format("{0:f}", 0);
        //        }
        //        else
        //        {
        //            lblGT.Text = String.Format("{0:f}", gtotal);
        //        }
        //    }




            //lblTax.Text = String.Format("{0:f}", totaltaxamount);
            //lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) - Convert.ToDecimal(lblDiscount.Text)).ToString();


            if (ViewState["adjustTp"] != null)
            {

                if (ViewState["adjustTp"].ToString() == "P")
                {
                    gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
                    gtotal = (gtotal + adjustamount);
                    if (gtotal <= 0)
                    {
                        lblGT.Text = String.Format("{0:f}", 0);
                    }
                    else
                    {
                        lblGT.Text = String.Format("{0:f}", gtotal);
                    }
                }
                else
                {

                    gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
                    gtotal = (gtotal - adjustamount);
                    if (gtotal <= 0)
                    {
                        lblGT.Text = String.Format("{0:f}", 0);
                    }
                    else
                    {
                        lblGT.Text = String.Format("{0:f}", gtotal);
                    }
                }
            }
            else
            {
                gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
                lblGT.Text = String.Format("{0:f}", gtotal);
            }

        }
    
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        btnsubmit.Enabled = false;
        if (StateGrid.Items.Count < 0)
        {
            btnsubmit.Enabled = true;
            
            Label1.Text = "Enter atleast one product !";
            return;
        }
        if (ddshippingmode.SelectedIndex == 0)
        {
            btnsubmit.Enabled = true;
           
            Label1.Text = "Select shipping mode !!";
            ddshippingmode.Focus();
            return;
        }
        if (ddcouriername.SelectedIndex == 0)
        {
            btnsubmit.Enabled = true;
           
            Label1.Text = "Select courier !!";
            ddcouriername.Focus();
            return;
        }
        if (txtawbno.Text == "")
        {
            btnsubmit.Enabled = true;
           
            Label1.Text = "Enter AWB No!!";
            txtawbno.Focus();
            return;
        }
        if (txtdispatchdate.Text == "")
        {
            btnsubmit.Enabled = true;

            Label1.Text = "Enter Dispatch Date!!";
            txtdispatchdate.Focus();
            return;
        }
        if (txtnoofbox.Text == "")
        {
            btnsubmit.Enabled = true;

            Label1.Text = "Enter No of Box!!";
            txtnoofbox.Focus();
            return;
        }
        if (txtcomment.Text == "")
        {
            btnsubmit.Enabled = true;

            Label1.Text = "Enter Remark!!";
            txtcomment.Focus();
            return;
        }
        if (ddlstatus.SelectedIndex==0)
        {
            btnsubmit.Enabled = true;

            Label1.Text = "Select status";
            ddlstatus.Focus();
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
                    string spName = "Usp_rechargeBranch";
                    SqlParameter[] parram = new SqlParameter[20];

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
                    parram[6].Value = Convert.ToInt64(Session["ADID"].ToString());

                    parram[7] = new SqlParameter("@poStatus", SqlDbType.Int);
                    parram[7].Value = Convert.ToInt32(ddlstatus.SelectedValue);

                    parram[8] = new SqlParameter("@POID", SqlDbType.BigInt);
                    parram[8].Value = Convert.ToInt64(ViewState["purchaseid"].ToString());

                    parram[9] = new SqlParameter("@emailID", SqlDbType.VarChar, 100);
                    parram[9].Value = lblwareemailT.Text;

                    parram[10] = new SqlParameter("@emailMatter", SqlDbType.NVarChar, 50000);
                    parram[10].Value = Literal1.Text;

                    parram[11] = new SqlParameter("@courierID", SqlDbType.Int);
                    parram[11].Value = ddcouriername.SelectedValue;

                    parram[12] = new SqlParameter("@TrackingNoShipped", SqlDbType.VarChar, 50);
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

                    parram[16] = new SqlParameter("@DispatchMode", SqlDbType.VarChar,50);
                    parram[16].Value = ddshippingmode.SelectedValue;

                    parram[17] = new SqlParameter("@CourierName", SqlDbType.VarChar, 50);
                    parram[17].Value = ddcouriername.SelectedItem.Text;

                    parram[18] = new SqlParameter("@DispatchDate", SqlDbType.VarChar, 50);
                    parram[18].Value = dateformat(txtdispatchdate.Text.Trim());

                    parram[19] = new SqlParameter("@NoOFbox", SqlDbType.Int);
                    parram[19].Value = Convert.ToInt32(txtnoofbox.Text);



                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {

                       
                        lblMsg1.ForeColor = System.Drawing.Color.Green;
                        lblMsg1.Text = "Successfully Generated Shippment Note !!";
                        btnsubmit.Enabled = false;
                        bindstatus();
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
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(PID.Text), "QuantityInStock");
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
                    Label lblTaxR = (Label)ri.FindControl("lblTaxR");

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
                    if (ddtax.SelectedValue == "1")
                    {
                        childNode.SetAttribute("TaxHead", ddtax.SelectedItem.Text);


                        int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
                        int count = 0;
                        count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid=" + TransferStateId + " and ptcid=" + lblptcid.Text + " and comoid=" + lblcomoid.Text + " and isActive=1 ").ToString());
                        if (count > 0)
                        {
                            taxrate = Convert.ToDecimal(objdut.GetScalar("select rate from taxrate where stateid=" + TransferStateId + " and ptcid=" + lblptcid.Text + " and comoid=" + lblcomoid.Text + " and isActive=1 ").ToString());
                            childNode.SetAttribute("TaxRate", taxrate.ToString());
                        }
                        else
                        {
                            taxrate = taxrate + 0;
                            childNode.SetAttribute("TaxRate", "0");
                        }
                    }
                    else
                    {
                        childNode.SetAttribute("TaxHead", ddtax.SelectedItem.Text);


                        //int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
                        //int count = 0;
                        //count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid=" + TransferStateId + " and ptcid=" + ddtax.SelectedValue + "  and isActive=1 ").ToString());
                        //if (count > 0)
                        //{
                        //    taxrate = Convert.ToDecimal(objdut.GetScalar("select rate from taxrate where stateid=" + TransferStateId + " and ptcid=" + ddtax.SelectedValue + "   and isActive=1 ").ToString());
                        //    childNode.SetAttribute("TaxRate", taxrate.ToString());

                        //}
                        //else
                        //{
                            taxrate = Convert.ToDecimal(lblTaxR.Text);
                            childNode.SetAttribute("TaxRate", lblTaxR.Text);
                        //}

                    }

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
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            TextBox lblQTY = (TextBox)e.Item.FindControl("txtreceiveQty");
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
        //if (show == 0)
        //{
        //    FIELDSET1.Visible = false;
        //}
        //else
        //    FIELDSET1.Visible = true;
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