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

public partial class FRANCHISEE_DispatchNoteFranchisee : System.Web.UI.Page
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

            bindCompanydetails();
            if (Request.QueryString.Count > 0)
            {
                int poidq = Convert.ToInt32(Request.QueryString[0].ToString());
                ViewState["purchaseid"] = Request.QueryString[0].ToString();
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
                        FForm.Checked = true;
                    }
                    else
                    {
                        FForm.Checked = false;
                    }
                    int sourseSID = OBJTOPO.GetSID(Convert.ToInt64(ddTware.SelectedValue), "BRANCH");
                    int ToSID = OBJTOPO.GetSID(Convert.ToInt64(ddbranch.SelectedValue), "BRANCH");
                    if (sourseSID != ToSID)
                    {
                        lblstatetsnmessage.Text = " (Inter State)";
                    }
                    else
                    {
                        lblstatetsnmessage.Text = "";
                    }
                }
                bindgridview(poidq);
            }
            else
            {
                bindwarehouse(0);
                //  bindBranch();      for franchaisee-------
            }
        }
        int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(POD.Qty),0) from Purchase_Order PO, Purchase_Order_Details POD where POD.POID=PO.POID and PO.poid=" + ViewState["purchaseid"].ToString() + " "));
        int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from re_de_note RE, re_de_note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.poid=" + ViewState["purchaseid"].ToString() + "and RE.Note_type='TDN' "));

        if (q1 == q2)
        {
            btnsubmit.Enabled = false;
        }
        if (Session["Data"] != null)
        {
            DataTable dt = (DataTable)Session["Data"];
            grdNewRECEIVED.DataSource = dt;
            grdNewRECEIVED.DataBind();
        }
    }
   
    protected void bindallready()
    {
        ViewState["allreadyReceived"] = "AllreadyRecieved";
        int rowcount = 0;
        if (Session["Data"] == null)
        {
            dt2.Columns.Add("SNo", typeof(Int32));
            dt2.Columns.Add("PCODE", typeof(string));
            dt2.Columns.Add("pname", typeof(string));
            dt2.Columns.Add("MRP", typeof(decimal));
            dt2.Columns.Add("UnitRate", typeof(decimal));
            dt2.Columns.Add("ExpiryDate", typeof(string));
            dt2.Columns.Add("Qty", typeof(Int32));
            dt2.Columns.Add("UID", typeof(Int32));
            dt2.Columns.Add("UnitType", typeof(string));
            dt2.Columns.Add("BATCHNO", typeof(string));
            dt2.Columns.Add("BARCODE", typeof(string));
            dt2.Columns.Add("pid", typeof(Int64));
            dt2.Columns.Add("ENABLEPRINTBAR", typeof(string));
            dt2.Columns.Add("RE_DE_DID", typeof(Int64));
            dt2.Columns.Add("BARCODEImageURL", typeof(string));
            Session["Data"] = dt2;
        }

        DataTable dtREDENOTE = objdut.GetDataTable("select p.pcode,p.pname,RED.* from re_de_note_details RED, re_de_Note RE,Product_master p where RED.PID=p.pid and RE.RE_DE_ID=RED.RE_DE_ID and RE.POID =" + ViewState["purchaseid"].ToString() + " and RE.Note_Type='TDN'");
        if (dtREDENOTE.Rows.Count > 0)
        {
            foreach (DataRow dtrow in dtREDENOTE.Rows)
            {
                DataRow newrow = dt2.NewRow();
                rowcount = rowcount + 1;
                newrow[0] = rowcount;
                newrow["PCODE"] = dtrow["pcode"].ToString();
                newrow["pname"] = dtrow["pname"].ToString();
                newrow["MRP"] = dtrow["MRP"].ToString();
                newrow["ExpiryDate"] = string.Format("{0:dd/MM/yyyy}", dtrow["ExpiryDate"]);
                newrow["Qty"] = dtrow["QTY"].ToString();
                newrow["UID"] = Convert.ToInt32(dtrow["UID"].ToString());
                newrow["UnitType"] = objdut.GetScalar("select U_CODE from Unit_MAster where UID=" + dtrow["UID"].ToString() + "").ToString();
                newrow["BATCHNO"] = dtrow["LOTID"].ToString();
                newrow["BARCODE"] = dtrow["BARCODE"].ToString();
                newrow["pid"] = dtrow["PID"].ToString();
                newrow["ENABLEPRINTBAR"] = "Enable";
                newrow["RE_DE_DID"] = dtrow["RE_DE_DID"].ToString();
                newrow["BARCODEImageURL"] = dtrow["BARCODE_Image_URL"].ToString();
                dt2.Rows.Add(newrow);
                dt2.AcceptChanges();

                Session["Data"] = dt2;
                grdNewRECEIVED.DataSource = dt2;
                grdNewRECEIVED.DataBind();
            }
        }
    }


    //Bind the Status(dropdown menu on upper right hand side) Who has the authrazition to do which thing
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

                HFlastStatus.Value = dr["statusID"].ToString();
                ststus += "," + dr["statusID"].ToString();
                if (dr["ocaption"].ToString() == "approved")
                {
                    lblApprove.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    angrApprove.Attributes["bubbletooltip"] = Toltips.Text;
                    Orderstatusgame = "approved";
                    ViewState["notchange"] = "Statusisapproved";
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
        if (Orderstatusgame == "approved")
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('dispatch'))";
        }
        else if (Orderstatusgame == "dispatch")
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('dispatch'))";
        }
        DataTable catdt = objdut.GetDataTable(querycat);
        if (catdt.Rows.Count > 0)
        {
            ddlstatus.DataSource = catdt;
            ddlstatus.DataTextField = "sstatus";
            ddlstatus.DataValueField = "id";
            ddlstatus.DataBind();
            ddlstatus.Items.Insert(0, new ListItem("--- Select Status --- ", "0"));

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

    private void bindBranch(int brid)
    {
        ddbranch.Items.Clear();
        string wareHs;
        if (brid > 0)
        {
            wareHs = "select brid,brname1=brname+'('+brcode+')' from branch_master where BrActive=1 and franchisee=(select Franchisee from branch_master where brid=" + brid + ")";
        }
        else
        {
            wareHs = "select brid,brname1=brname+'('+brcode+')' from branch_master where BrActive=1 and franchisee=0 order by brname";
        }
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddbranch.DataSource = dtware;
            ddbranch.DataTextField = "brname1";
            ddbranch.DataValueField = "brid";
            ddbranch.DataBind();
        }
        ddbranch.Items.Insert(0, new ListItem("- Select Ware House -", "0"));
        ddbranch.SelectedValue = brid.ToString();

        if (brid > 0)
        {

            string query = "select b.franchisee, brname1=b.brname+'( '+b.brcode+')' ,b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and isnull(franchisee,0)<>0 and b.brid=(select transferto from Purchase_Order where POID=" + ViewState["purchaseid"].ToString() + ")";
            DataTable dtPDP = objdut.GetDataTable(query);
            if (dtPDP.Rows.Count > 0)
            {
                ViewState["PDPTYPE"] = "PFP";
                if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 1)
                {
                    lblpdptype.Text = "Franchisee";
                    ViewState["PDPTYPE"] = "PDPF";
                  
                }
                else if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 3)
                {
                    lblpdptype.Text = "C & F";
                }
                else if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 2)
                {
                    lblpdptype.Text = "Warehouse";
                }
                else if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 4)
                {
                    lblpdptype.Text = "Stock Point";
                }
                ddbranch.DataSource = dtPDP;
                ddbranch.DataTextField = "brname1";
                ddbranch.DataValueField = "brid";
                ddbranch.DataBind();
                ddbranch.Items.Insert(0, new ListItem("- Franchisee -", "0"));

                ddbranch.SelectedValue = brid.ToString();
                lblbaranchc.Text = dtPDP.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dtPDP.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dtPDP.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dtPDP.Rows[0]["Address"].ToString();
                txtbillingaddress.Text = lblwareHaddressT.Text;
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
        }
    }

    private void bindwarehouse(int warehouse)
    {
        string wareHs;
        ddTware.Items.Clear();
        if (warehouse == 0)
        {
            wareHs = "select brid,brname1=brname+'('+brcode+')' from branch_master where BrActive=1 and franchisee=2";
        }
        else
        {
            wareHs = "select brid,brname1=brname+'('+brcode+')' from branch_master where BrActive=1 and franchisee=(select Franchisee from branch_master where brid=" + warehouse + ")";
        }
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddTware.DataSource = dtware;
            ddTware.DataTextField = "brname1";
            ddTware.DataValueField = "brid";
            ddTware.DataBind();
        }
        ddTware.Items.Insert(0, new ListItem("- Select Ware House -", "0"));
        ddTware.SelectedValue = warehouse.ToString();

        if (warehouse > 0)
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
            lblwarenameT.Text = "N/A";
            lblwaremobileT.Text = "N/A";
            lblwareHaddressT.Text = "N/A";
            lblwareemailT.Text = "N/A";
        }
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

    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("GeneratetotoB.aspx");
    }

    private void bindgridview(int poid)
    {
        string productquery = "select isnull(pod.igst,0) as igst ,isnull(pod.cgst,0) as cgst,isnull(pod.sgst,0) as sgst, showTaxType='CGST '+cast(pod.CGST as varchar)+ '% | '+' SGST '+cast(pod.SGST as varchar)+ '% | '+' IGST '+cast(pod.IGST as varchar)+ '%', U.U_code,pod.UID,po.poid,p.barcode,p.ptcid,p.comodity_id,taxAmount=POD.UnitPrice*pod.taxrate/100 ,DP=POD.SubPrice ,FP=pod.UnitPrice,Taxhead=pod.taxname,taxrate=pod.taxrate,totalMRP=POD.QTY*(POD.UnitPrice+(POD.UnitPrice*POD.TaxRate/100)),p.pcode,MRP=POD.MRP,P.pid,P.pname,pod.QTy,po.transferto,po.transferfrom,po.VID,po.podate, po.cform,po.postatus,po.ponumber from purchase_order_details pod,purchase_order po,product_master p,Unit_master U  where pod.UID=U.Uid and pod.pid=p.pid and po.poid=pod.poid   and po.transferfrom>0  and po.poid=" + poid + " ";

        productquery += " order by p.pname";

        DataTable productresult = objdut.GetDataTable(productquery);
        if (productresult.Rows.Count > 0)
        {
            string query = "select b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId, Address=s.statename+' ' +b.pincode from branch_master b,state s  where s.sid=b.sid    and   b.brid=" + productresult.Rows[0]["transferto"].ToString() + "";
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                lblbaranchc.Text = dt.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dt.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dt.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dt.Rows[0]["Address"].ToString();
                ddbranch.SelectedValue = productresult.Rows[0]["transferto"].ToString();
            }
            if (Convert.ToBoolean(productresult.Rows[0]["cform"].ToString()) == true)
            {
                cform.Checked = true;
            }
            else
            {
                cform.Checked = false;
            }

            ddlstatus.SelectedValue = productresult.Rows[0]["POstatus"].ToString();
            txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", productresult.Rows[0]["POdate"]);
            txtOrderno.Text = productresult.Rows[0]["POnumber"].ToString();
            StateGrid.DataSource = productresult;
            StateGrid.DataBind();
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
        totalmrp = 0;
        totalhandling = 0;
        totaltaxamount = 0;
        taxrate = 0;

        foreach (GridViewRow ri in grdNewRECEIVED.Rows)
        {
            Label lblreceivedqty = (Label)ri.FindControl("lblreceivedqty");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblFPG = (Label)ri.FindControl("lblFPG");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblPTCIDG = (Label)ri.FindControl("lblPTCIDG");
            Label lblCOMOIDG = (Label)ri.FindControl("lblCOMOIDG");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lbltaxHead = (Label)ri.FindControl("lbltaxHead");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lbltaxAmountG = (Label)ri.FindControl("lbltaxAmountG");

            totalmrp = totalmrp + (Convert.ToDecimal(lblFPG.Text) * Convert.ToDecimal(lblreceivedqty.Text));
            taxrate = taxrate + (Convert.ToDecimal(lblreceivedqty.Text)* Convert.ToDecimal(lbltaxAmountG.Text));

        }

        //totaltaxamount = taxrate;
        lblTax.Text = String.Format("{0:f}", taxrate);
        lblSubT.Text = string.Format("{0:f}", totalmrp);

        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text)).ToString();
        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
        lblGT.Text = String.Format("{0:f}", gtotal);
    }
            
            
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        btnsubmit.Enabled = false;
        if (StateGrid.Items.Count < 0)
        {
            lblMsg.Text = "Enter atleast one product !";
            Label1.Text = "Enter atleast one product !";
            return;
        }
        if (ddlstatus.SelectedIndex == 0)
        {
            lblMsg.Text = "Select TO Status !!";
            Label1.Text = "Select TO Status !!";
            ddlstatus.Focus();
            return;
        }
        if (ddlstatus.SelectedIndex == 0)
        {
            lblMsg.Text = "Select TO Status !!";
            Label1.Text = "Select TO Status !!";
            ddlstatus.Focus();
            return;
        }
        if (txtAWB.Text == "")
        {
            lblMsg.Text = "Enter Remarks!!";
            Label1.Text = "Enter Remarks!!";
            txtAWB.Focus();
            return;
        }
        int SourceID = Convert.ToInt32(objdut.GetScalar("select parentid from branch_master where brid='" + ddTware.SelectedValue + "'"));
        int DestID = Convert.ToInt32(ddbranch.SelectedValue);

        if (SourceID == DestID)
        {
            lblbalance.Text = "0.00";

        }
        else
        {
            if (lblpdptype.Text != "Warehouse")
            {
                lblbalance.Text = objdut.GetScalar("select dbo.UDF_getCreditStatus(" + ddbranch.SelectedValue + ")").ToString();
                if (Convert.ToDecimal(lblGT.Text) > Convert.ToDecimal(lblbalance.Text))
                {
                    lblMsg.Text = "Credit value exist. </br> Available credit value is Rs. " + lblbalance.Text + ",you can't exceed this value.!";
                    return;
                }
            }
           

        }

        savedetails();
    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void savedetails()
    {
        int quantity = 0;
        if (!checkval())
            return;
        else
        {
            foreach (GridViewRow ri in grdNewRECEIVED.Rows)
            {
                quantity = grdNewRECEIVED.Rows.Count;
            }

            string xmldocument = xmlBuildGRID();//xmlBuild();
            try
            {
                if (xmldocument != "")
                {
                    string spName = "Usp_rechargeBranch_Franchisee";
                    SqlParameter[] parram = new SqlParameter[17];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "DISPATCH";// After approval of new TO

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
                    parram[6].Value = Convert.ToInt64(Session["UserID"]);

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

                    parram[14] = new SqlParameter("@trackingNo", SqlDbType.VarChar, 8000);
                    parram[14].Value = txtAWB.Text;


                    parram[15] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
                    parram[15].Value = Request.UserHostAddress;

                    parram[16] = new SqlParameter("@mailSent", SqlDbType.Int);
                    if (ddlstatus.Text.Contains("email"))
                        parram[16].Value = 1;
                    else
                        parram[16].Value = 0;

                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        if (Result == 7)
                        {
                            lblMsg.Text = "Please wait 2 minutes !!";
                            lblMsg1.Text = "Please wait 2 minutes !!";
                            btnsubmit.Enabled = false;
                        }
                        else
                        {
                            Int64 dispatID = Convert.ToInt64(objdut.GetScalar("select top 1  re_de_ID from re_de_note where note_type='TDN' and poid=" + ViewState["purchaseid"].ToString() + " order by re_de_id desc").ToString());
                            Response.Redirect("ShippedFranchDispatched.aspx?id=" + dispatID);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = ex.Message;
            }
        }
    }
    private bool checkval()
    {
        if (ddTware.SelectedIndex == 0)
        {
            lblMsg.Text = "Sorry !!! Before Proceeding you have to select Warehouse.";
            return false;
        }
        lblMsg.ForeColor = System.Drawing.Color.Red;
        int count = 0;
        foreach (GridViewRow re in grdNewRECEIVED.Rows)
        {
            Label lblreceivedqty = (Label)re.FindControl("lblreceivedqty");
            int qty = Convert.ToInt32(lblreceivedqty.Text);
            count = count + 1;

            Label PID = (Label)re.FindControl("lblpid");
            Label lblavailable = (Label)re.FindControl("lblavailable");
            Label lblBARCODE = (Label)re.FindControl("lblBARCODE");
            Label lblenablebarcode = (Label)re.FindControl("lblenablebarcode");
            if (lblenablebarcode.Text == "Nonenable")
            {
                string Pname = objdut.GetScalar("select Pname from product_master where pid=" + PID.Text + "").ToString();
                int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(PID.Text), "QuantityInStock");
                if (qty > avaible)
                {
                    lblMsg1.Text = "Sorry " + Pname + " has only " + avaible.ToString() + " Quantity is available in Stock";
                    lblMsg.Text = "Sorry " + Pname + " has only " + avaible.ToString() + " Quantity is available in Stock";
                    btnsubmit.Enabled = true;
                    return false;
                }
            }

        }
        if (count == 0)
        {
            lblMsg.Text = "No Items is selected !";
            btnsubmit.Enabled = true;
            return false;
        }
        if (ddbranch.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Branch !";
            ddbranch.Focus();
            btnsubmit.Enabled = true;
            return false;
        }

        lblMsg.ForeColor = System.Drawing.Color.Green;
        return true;
    }

    private string xmlBuildGRID()
    {
        int productstatus = 0;
        string XMLD = "";
        XmlDocument xmldoc = new XmlDocument();
        XmlElement RootNode = xmldoc.CreateElement("Product");
        xmldoc.AppendChild(RootNode);

        foreach (GridViewRow ri in grdNewRECEIVED.Rows)
        {
            Label lblenablebarcode = (Label)ri.FindControl("lblenablebarcode");
            if (lblenablebarcode.Text == "Nonenable")
            {
                noofproduct = noofproduct + 1;
                Label lblQTY = (Label)ri.FindControl("lblreceivedqty");
                Label lblpid = (Label)ri.FindControl("lblpid");
                Label lblMRP = (Label)ri.FindControl("lblMRP");
                Label lblFPG = (Label)ri.FindControl("lblFPG");

                Label lblproductname = (Label)ri.FindControl("lblpname");
                Label lblUID = (Label)ri.FindControl("lblUID");
                Label lblBARCODE = (Label)ri.FindControl("lblBARCODE");
                Label lblExpiryDate = (Label)ri.FindControl("lblExpiryDate");
                Label lblBATCHNO = (Label)ri.FindControl("lblBATCHNO");
                Label lblreceivedqty = (Label)ri.FindControl("lblreceivedqty");
                Label lblPTCIDG = (Label)ri.FindControl("lblPTCIDG");
                Label lblCOMOIDG = (Label)ri.FindControl("lblCOMOIDG");
                Label lbltaxHeadG = (Label)ri.FindControl("lbltaxHeadG");
                Label lblTaxRateG = (Label)ri.FindControl("lblTaxRateG");
                Label lblIGSTRate = (Label)ri.FindControl("GlblIGSTRate");
                Label lblCGSTRate = (Label)ri.FindControl("GlblCGSTRate");
                Label lblSGSTRate = (Label)ri.FindControl("GlblSGSTRate");

                if (lblQTY.Enabled == true)
                {
                    productstatus = 1;

                    XmlElement childNode = xmldoc.CreateElement("Branch");
                    childNode.SetAttribute("PID", lblpid.Text.Trim());
                    childNode.SetAttribute("ProductName", lblproductname.Text);
                    childNode.SetAttribute("UID", lblUID.Text);
                    childNode.SetAttribute("Qty", lblQTY.Text);
                    childNode.SetAttribute("BARCODE", lblBARCODE.Text.ToUpper().Trim());
                    childNode.SetAttribute("BATCHNO", lblBATCHNO.Text.ToUpper().Trim());
                   
                    if (lblExpiryDate.Text == "N/A")
                    {
                        childNode.SetAttribute("ExpiryDate", "01-01-1900");
                    }
                    else
                    {
                        if (lblExpiryDate.Text != "")
                        {
                            childNode.SetAttribute("ExpiryDate", dateformat(lblExpiryDate.Text).ToString());
                        }
                        else
                        {
                            childNode.SetAttribute("ExpiryDate", "01-01-1900");
                        }
                    }
                    childNode.SetAttribute("pstatus", productstatus.ToString());
                    childNode.SetAttribute("MRP", lblMRP.Text);
                    childNode.SetAttribute("FP", lblFPG.Text);
                    childNode.SetAttribute("TaxHead", lbltaxHeadG.Text);
                    childNode.SetAttribute("TaxRate", lblTaxRateG.Text);
                    childNode.SetAttribute("IGST", lblIGSTRate.Text);
                    childNode.SetAttribute("SGST", lblSGSTRate.Text);
                    childNode.SetAttribute("CGST", lblCGSTRate.Text);
                    RootNode.AppendChild(childNode);
                }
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
            Label lblrowMRP = (Label)StateGrid.Items[no].FindControl("lblrowMRP");
            Label lblMRP = (Label)StateGrid.Items[no].FindControl("lblMRP");
            lblrowMRP.Text = (qty * Convert.ToDecimal(lblMRP.Text)).ToString();
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(PID.Text), "QuantityInStock");
            if (avaible > 0)
            {
                if (qty > avaible)
                {
                    lblMsg.Text = "Sorry!!! This much Quantity is not available in Stock right Now";
                    txtqty.Focus();
                    return;
                }
            }
        }

    }

    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int i = int.Parse(e.CommandArgument.ToString());
        ImageButton imageUpdate = (ImageButton)StateGrid.Items[i].FindControl("imageUpdate");
        RepeaterItem item = imageUpdate.NamingContainer as RepeaterItem;
        int index = item.ItemIndex;

        Label lblpid = (Label)StateGrid.Items[i].FindControl("lblpid");
        Label lblpcode = (Label)StateGrid.Items[i].FindControl("lblpcode");
        Label lblproductname = (Label)StateGrid.Items[i].FindControl("lblproductname");
        Label lblmrp = (Label)StateGrid.Items[i].FindControl("lblMRP");
        Label lblFP = (Label)StateGrid.Items[i].FindControl("lblFP");      
        Label lblunitid = (Label)StateGrid.Items[i].FindControl("lblUID");
        Label lblU_Code = (Label)StateGrid.Items[i].FindControl("lblToUnit");
        TextBox lblREQTY = (TextBox)StateGrid.Items[i].FindControl("txtreceiveQty");
        TextBox txtPOqty = (TextBox)StateGrid.Items[i].FindControl("lblQTY");
        TextBox txtpanelsameQty = (TextBox)StateGrid.Items[i].FindControl("txtpanelsameQty");
        TextBox txtbarcode = (TextBox)StateGrid.Items[i].FindControl("txtbarcode");
        Label lblpanelmessage = (Label)StateGrid.Items[i].FindControl("lblpanelmessage");
        Label lblrequested = (Label)StateGrid.Items[i].FindControl("lblrequested");
        Label lblrowMRP = (Label)StateGrid.Items[i].FindControl("lblrowMRP");

        int avaible2 = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(lblpid.Text), "QuantityInStock");

        if (e.CommandName == "Dispatch")
        {
            if (Session["Data"] == null)
            {
                dt.Columns.Add("SNo", typeof(Int32));
                dt.Columns.Add("PCODE", typeof(string));
                dt.Columns.Add("BARCODE", typeof(string));
                dt.Columns.Add("pname", typeof(string));
                dt.Columns.Add("MRP", typeof(decimal));
                dt.Columns.Add("FP", typeof(decimal));
                dt.Columns.Add("ExpiryDate", typeof(string));
                dt.Columns.Add("Qty", typeof(Int32));
                dt.Columns.Add("UID", typeof(Int32));
                dt.Columns.Add("UnitType", typeof(string));
                dt.Columns.Add("BATCHNO", typeof(string));
                dt.Columns.Add("pid", typeof(Int64));
                dt.Columns.Add("ENABLEPRINTBAR", typeof(string));
                dt.Columns.Add("RE_DE_DID", typeof(Int64));
                dt.Columns.Add("BARCODEImageURL", typeof(string));
                dt.Columns.Add("CGST", typeof(string));

                dt.Columns.Add("SGST", typeof(string));

                dt.Columns.Add("IGST", typeof(string));

                //dt.Columns.Add("totalMRP", typeof(decimal));
                Session["Data"] = dt;
            }

            dt = (DataTable)Session["Data"];
            int countpCout = 0;
            int rowcount = dt.Rows.Count;

            if (rowcount > 0)
            {
                if (ViewState["allreadyReceived"] == null)
                {
                    for (int j = 0; j < dt.Rows.Count; j++)
                    {
                        if (Convert.ToInt32(dt.Rows[j]["pid"].ToString()) == Convert.ToInt32(lblpid.Text) && Convert.ToDouble(dt.Rows[j]["MRP"].ToString()) == Convert.ToDouble(txtpanelMRP.Text.Trim()))
                        {
                            countpCout = 1;
                        }

                        if (countpCout == 0)
                        { }
                        else
                        {
                            grdNewRECEIVED.Visible = true;
                            lblpanelmessage.Text = "Product already added!!";
                            return;
                        }

                    }
                }
            }

            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(lblpid.Text), "QuantityInStock");

            if (avaible > 0)
            {
                if (Convert.ToInt32(lblrequested.Text) <= (Convert.ToInt32(txtPOqty.Text) - Convert.ToInt32(lblREQTY.Text)))
                {
                    if (Convert.ToInt32(txtpanelsameQty.Text) > Convert.ToInt32(lblrequested.Text))
                    {
                        lblpanelmessage.Text = "Sorry!!! This much Quantity is not available in Stock right Now!";
                        txtpanelsameQty.Focus();
                        return;
                    }
                }
                else
                {
                    lblpanelmessage.Text = "Dispatch quantity can't greater than PO quantity!";
                    txtpanelsameQty.Focus();
                    return;
                }
            }

            DataRow newrow = dt.NewRow();
            rowcount = rowcount + 1;
            newrow[0] = rowcount;
            if (txtbarcode.Text.ToUpper().Trim() != "")
            {
                newrow["PCODE"] = txtbarcode.Text.ToUpper().Trim();
                newrow["BARCODE"] = txtbarcode.Text.ToUpper().Trim();
            }
            else
            {
                newrow["PCODE"] = lblpcode.Text;
                newrow["BARCODE"] = objdut.GetScalar("select barcode from product_master where pcode='" + lblpanrlpcode.Text.Trim() + "'").ToString(); ;
            }
            newrow["pname"] = lblproductname.Text;
            newrow["MRP"] = txtpanelMRP.Text;
            if (ViewState["Expirydate"] == null)
            {
                ViewState["Expirydate"] = "N/A";
            }
            newrow["ExpiryDate"] = ViewState["Expirydate"].ToString();
            newrow["Qty"] = txtpanelsameQty.Text;
            newrow["UID"] = lblpanelunitUID.Text;
            //newrow["totalMRP"] = lbltotalnet.Text;
            newrow["UnitType"] = lblpanelUnitpieces.Text;
            if (ViewState["txtbatchno"] == null)
            {
                ViewState["txtbatchno"] = "0";
            }
            newrow["BATCHNO"] = "";// ViewState["txtbatchno"].ToString();
            newrow["pid"] = lblpid.Text;
            newrow["ENABLEPRINTBAR"] = "Nonenable";
            newrow["RE_DE_DID"] = "0";
            if (ViewState["BarcodeImagePath"] == null)
            {
                ViewState["BarcodeImagePath"] = "N/A";
            }
            newrow["BARCODEImageURL"] = ViewState["BarcodeImagePath"].ToString();
            dt.Rows.Add(newrow);
            dt.AcceptChanges();

            Session["Data"] = dt;
            grdNewRECEIVED.DataSource = dt;
            grdNewRECEIVED.DataBind();
            if (ViewState["ReIndexItem"] != null)
            {
                int indexITEM = Convert.ToInt32(ViewState["ReIndexItem"].ToString());
                HtmlTableRow newRow = StateGrid.Items[indexITEM].FindControl("row") as HtmlTableRow;
                if (newRow != null)
                {
                    newRow.BgColor = "#CCCCCC";
                }
            }
            if (grdNewRECEIVED.Rows.Count > 0)
            {
                grdNewRECEIVED.Visible = true;
            }

        }
    }
    protected void bindUnderlabel(double vendorrate, double mrp, string pname, string pcode, int pid, int RQTY, int POQTY, string U_Code, int UID, int indexITEM)
    {
        ViewState["RTY"] = RQTY.ToString();
        ViewState["PID"] = pid.ToString();
        ViewState["POQTY"] = POQTY.ToString();
        ViewState["PID"] = pid.ToString();
        int AvailableQty = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(ViewState["PID"].ToString()), "QuantityInStock");
        ViewState["ReIndexItem"] = indexITEM.ToString();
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
            lblwarenameT.Text = "N/A";
            lblwaremobileT.Text = "N/A";
            lblwareHaddressT.Text = "N/A";
            lblwareemailT.Text = "N/A";
        }
    }
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpcode = (Label)e.Item.FindControl("lblpcode");
            Label lblproductname = (Label)e.Item.FindControl("lblproductname");
            Label lblmrp = (Label)e.Item.FindControl("lblMRP");
            Label lblunitid = (Label)e.Item.FindControl("lblUID");
            Label lblU_Code = (Label)e.Item.FindControl("lblToUnit");
            TextBox lblREQTY = (TextBox)e.Item.FindControl("txtreceiveQty");
            TextBox txtPOqty = (TextBox)e.Item.FindControl("lblQTY");
            int qty = 0;
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            ImageButton imageUpdate = (ImageButton)e.Item.FindControl("imageUpdate");

            ImageButton ImageButton4 = (ImageButton)e.Item.FindControl("ImageButton4");

            int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(POD.Qty),0) from Purchase_Order PO, Purchase_Order_Details POD where POD.POID=PO.POID and PO.poid=" + ViewState["purchaseid"].ToString() + " and POD.PID=" + lblpid.Text + ""));
            int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(RED.Qty),0) from re_de_note RE, re_de_note_Details RED where RE.RE_DE_ID=RED.RE_DE_ID and RE.poid=" + ViewState["purchaseid"].ToString() + " and RED.PID=" + lblpid.Text + " and RE.Note_type='TDN' "));
            qty = q1 - q2;

            TextBox txtreceiveQty = (TextBox)e.Item.FindControl("txtreceiveQty");
            TextBox lblQTY = (TextBox)e.Item.FindControl("lblQTY");
            if (qty <= 0)
            {
                imageUpdate.Enabled = false;
                imageUpdate.ImageUrl = "~/images/ALRdisp.png";
            }
            else
            {
                imageUpdate.ImageUrl = "~/images/Dispatched.png";
            }
            txtreceiveQty.Text = q2.ToString();

            TextBox txtAvailableQty = (TextBox)e.Item.FindControl("txtAvailableQty");
            TextBox txtpanelsameQty = (TextBox)e.Item.FindControl("txtpanelsameQty");
            Label lblrequested = (Label)e.Item.FindControl("lblrequested");
            int avaible2 = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(lblpid.Text), "QuantityInStock");
        }
    }

    private void bindgridview()
    {
        if (Session["Data"] == null)
        {
            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("PCODE", typeof(string));
            dt.Columns.Add("BARCODE", typeof(string));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("MRP", typeof(decimal));
            dt.Columns.Add("FP", typeof(decimal));
            dt.Columns.Add("Taxrate", typeof(decimal));
            dt.Columns.Add("TaxHead", typeof(string));
            dt.Columns.Add("taxAmount", typeof(decimal));
           
            dt.Columns.Add("ExpiryDate", typeof(string));
            dt.Columns.Add("Qty", typeof(Int32));
            dt.Columns.Add("UID", typeof(Int32));
            dt.Columns.Add("UnitType", typeof(string));
            dt.Columns.Add("BATCHNO", typeof(string));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("ENABLEPRINTBAR", typeof(string));
            dt.Columns.Add("RE_DE_DID", typeof(Int64));
            dt.Columns.Add("BARCODEImageURL", typeof(string));
            dt.Columns.Add("totalMRP", typeof(decimal));
            dt.Columns.Add("igst", typeof(decimal));
            dt.Columns.Add("cgst", typeof(decimal));
            dt.Columns.Add("sgst", typeof(decimal));
            Session["Data"] = dt;
        }

        dt = (DataTable)Session["Data"];
        int countpCout = 0;
        int rowcount = dt.Rows.Count;

        if (rowcount > 0)
        {
            if (ViewState["allreadyReceived"] == null)
            {
                for (int j = 0; j < dt.Rows.Count; j++)
                {
                    if (Convert.ToInt32(dt.Rows[j]["pid"].ToString()) == Convert.ToInt32(ViewState["pid"].ToString()) && Convert.ToDouble(dt.Rows[j]["MRP"].ToString()) == Convert.ToDouble(txtpanelMRP.Text.Trim()))
                    {
                        countpCout = 1;
                    }

                    if (countpCout > 0)
                    {
                        grdNewRECEIVED.Visible = true;
                        Label1.Text = "Product already added!!";
                        return;
                    }

                }
            }
        }

        DataRow newrow = dt.NewRow();
        rowcount = rowcount + 1;
        newrow[0] = rowcount;
        if (txtbarcode.Text.ToUpper().Trim() != "")
        {
            newrow["PCODE"] = txtbarcode.Text.ToUpper().Trim();
            newrow["BARCODE"] = txtbarcode.Text.ToUpper().Trim();
        }
        else
        {
            newrow["PCODE"] = lblpanrlpcode.Text;
            newrow["BARCODE"] = lblpanrlpcode.Text.ToUpper().Trim();
        }
        newrow["pname"] = lblpanelpname.Text;
        newrow["MRP"] = txtpanelMRP.Text;
        newrow["FP"] = lblFPrice.Text;
        newrow["Taxrate"] = txtrate.Text;
        newrow["TaxHead"] = txttaxhead.Text;
        newrow["taxAmount"] = txtAmount.Text;
        newrow["totalMRP"] = lblnetAmount.Text;
        
        newrow["igst"] = lbligstrate1.Text;
        newrow["cgst"] = lblcgstrate1.Text;
        newrow["sgst"] = lblsgstrate1.Text;
        if (ViewState["Expirydate"] == null)
        {
            ViewState["Expirydate"] = "N/A";
        }

        newrow["ExpiryDate"] = ViewState["Expirydate"].ToString();
        newrow["Qty"] = txtpanelsameQty.Text;
        newrow["UID"] = lblpanelunitUID.Text;
        newrow["UnitType"] = lblpanelUnitpieces.Text;
        if (ViewState["txtbatchno"] == null)
        {
            ViewState["txtbatchno"] = "0";
        }
        newrow["BATCHNO"] = ""; ViewState["txtbatchno"].ToString();


        newrow["pid"] = ViewState["pid"].ToString();
        newrow["ENABLEPRINTBAR"] = "Nonenable";
        newrow["RE_DE_DID"] = "0";
        if (ViewState["BarcodeImagePath"] == null)
        {
            ViewState["BarcodeImagePath"] = "N/A";
        }
        newrow["BARCODEImageURL"] = ViewState["BarcodeImagePath"].ToString();
        dt.Rows.Add(newrow);
        dt.AcceptChanges();

        Session["Data"] = dt;
        grdNewRECEIVED.DataSource = dt;
        grdNewRECEIVED.DataBind();
        if (ViewState["ReIndexItem"] != null)
        {
            int indexITEM = Convert.ToInt32(ViewState["ReIndexItem"].ToString());
            HtmlTableRow newRow = StateGrid.Items[indexITEM].FindControl("row") as HtmlTableRow;
            if (newRow != null)
            {
                newRow.BgColor = "#CCCCCC";
            }
        }
        if (grdNewRECEIVED.Rows.Count > 0)
        {
            showDetails();
            grdNewRECEIVED.Visible = true;
            Table2.Visible = true;
        }

    }

    protected void grdNewRECEIVED_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblenablebarcode = (Label)e.Row.FindControl("lblenablebarcode");
            Label lblRE_DE_DID = (Label)e.Row.FindControl("lblRE_DE_DID");
            Label lblreceivedqty = (Label)e.Row.FindControl("lblreceivedqty");
            Label lblExpiryDate = (Label)e.Row.FindControl("lblExpiryDate");
            Label lblnaexpiry = (Label)e.Row.FindControl("lblnaexpiry");
            Label lblpid = (Label)e.Row.FindControl("lblpid");
            Label lbltaxAmountG = (Label)e.Row.FindControl("lbltaxAmountG");
            Label lbltotalAmount = (Label)e.Row.FindControl("lbltotalAmount");
            Label lblmargin = (Label)e.Row.FindControl("lblmargin");
            Label lblFPG = (Label)e.Row.FindControl("lblFPG");
            Label lblTaxRateG = (Label)e.Row.FindControl("lblTaxRateG");

            if (lblExpiryDate.Text == "01/01/1900" || lblExpiryDate.Text == "")
            {
                lblExpiryDate.Visible = false;
                lblnaexpiry.Visible = true;
            }
            int iscombo = Convert.ToInt16(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid='" + lblpid.Text + "'"));
            if (iscombo == 1)
            {
                GridView GridView2 = (GridView)e.Row.FindControl("GridView2");
                ComboTax = 0;
                ComboFPSum = 0;
                ComboTotalFPSum = 0;
                ComboTotalMargin = 0;

                string uu = "";
                int TOSID = OBJTOPO.GetSID(Convert.ToInt32(ddbranch.SelectedValue), "BRANCH");
                int FromSID = OBJTOPO.GetSID(Convert.ToInt32(ddTware.SelectedValue), "BRANCH");

                if (TOSID == FromSID && cform.Checked==true)
                {
                    //uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";                    
                    uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                else
                {
                    if(TOSID!=FromSID && cform.Checked==true)
                    {
                        uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    }
                    else
                    uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";                    
                }

                DataTable dtCombo = objdut.GetDataTable(uu);
                if (dtCombo.Rows.Count > 0)
                {
                    GridView2.DataSource = dtCombo;
                    GridView2.DataBind();
                    GridView2.Visible = true;
                }
                if (cform.Checked == true)
                {
                    //lblmargin.Text = string.Format("{0:f}", ComboTotalMargin);
                    lblFPG.Text = string.Format("{0:f}", ComboFPSum);
                    lbltaxAmountG.Text = string.Format("{0:f}", ComboTax);
                    lbltotalAmount.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(lblreceivedqty.Text));
                }
                else
                {
                    //lblmargin.Text = string.Format("{0:f}", 0);
                    lblFPG.Text = string.Format("{0:f}", ComboFPSum);
                    lbltaxAmountG.Text = string.Format("{0:f}", ComboTax);
                    lbltotalAmount.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(lblreceivedqty.Text));
                }

            }
        }
    }
    protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblGtaxAmount = (Label)e.Row.FindControl("lblGtaxAmount");
            //Label lblsKuno = (Label)e.Row.FindControl("lblsKuno");
            Label lblTEWP = (Label)e.Row.FindControl("lblTEWP");
            Label Netamount = (Label)e.Row.FindControl("Netamount");
            Label lblGmargin = (Label)e.Row.FindControl("lblGmargin");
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

    protected void imageUpdate_Click(object sender, ImageClickEventArgs e)
    {
        trmodalpopup.Visible = true;
        ImageButton btndetails = sender as ImageButton;
        RepeaterItem rIndex = (RepeaterItem)btndetails.NamingContainer;
        btndetails.Enabled = false;
        int indexITEM = rIndex.ItemIndex;
        HtmlTableRow newRow = StateGrid.Items[indexITEM].FindControl("row") as HtmlTableRow;
        if (newRow != null)
        {
            newRow.BgColor = "red";
        }

        Label lblMRP = (Label)rIndex.FindControl("lbldp");
        Label lblpid = (Label)rIndex.FindControl("lblpid");
        int avaible2 = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(lblpid.Text), "QuantityInStock");
        TextBox txtqty = (TextBox)rIndex.FindControl("lblQTY");
        TextBox txtreceiveQty = (TextBox)rIndex.FindControl("txtreceiveQty");
        Label lblproductname = (Label)rIndex.FindControl("lblproductname");
        Label lblpcode = (Label)rIndex.FindControl("lblpcode");
        Label lblToUnit = (Label)rIndex.FindControl("lblToUnit");
        Label lblUID = (Label)rIndex.FindControl("lblUID");
        Label lblFP = (Label)rIndex.FindControl("lblFP");
      
        Label lblbarcode = (Label)rIndex.FindControl("lblbarcode");
        Label lbltaxHead = (Label)rIndex.FindControl("lblshowtax");
        Label lbltaxrate = (Label)rIndex.FindControl("lbltaxrate");
        Label lbltaxAmount = (Label)rIndex.FindControl("lbltaxAmount");
        Label lblrowMRP = (Label)rIndex.FindControl("lblrowMRP");
        Label lblIGSTRate = (Label)rIndex.FindControl("lblIGSTRate");
        Label lblCGSTRate = (Label)rIndex.FindControl("lblCGSTRate");
        Label lblSGSTRate = (Label)rIndex.FindControl("lblSGSTRate");
        txtrate.Text = lbltaxrate.Text;
        txttaxhead.Text = lbltaxHead.Text;
        txtAmount.Text = lbltaxAmount.Text;

       
       
        lbligstrate1.Text = lblIGSTRate.Text;
        lblcgstrate1.Text = lblCGSTRate.Text;
        lblsgstrate1.Text = lblSGSTRate.Text;
       
        lblFPrice.Text = lblFP.Text;
        lblnetAmount.Text = lblrowMRP.Text;
        lblpanelpname.Text = lblproductname.Text.Trim();
        lblpanrlpcode.Text = lblpcode.Text.Trim();
        txtbarcode.Text = lblbarcode.Text;
        txtpanelMRP.Text = lblMRP.Text.Trim();
        txtAvailableQty.Text = avaible2.ToString();
        txtpanelsameQty.Text = Convert.ToString(Convert.ToInt32(txtqty.Text) - Convert.ToInt32(txtreceiveQty.Text));
        lblrequested.Text = (Convert.ToInt32(txtqty.Text) - Convert.ToInt32(txtreceiveQty.Text)).ToString();
        lblpanelUnitpieces.Text = lblToUnit.Text.Trim();
        lblpanelunitUID.Text = lblUID.Text.Trim();
        ViewState["pid"] = lblpid.Text;

        txtbarcode.Focus();
        txtpanelsameQty.Focus();
        this.ModalPopupExtender1.Show();
    }    
    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {

        string str = Request.Form[hf_pid.UniqueID];

        int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(ViewState["pid"].ToString()), "QuantityInStock");
        if (avaible <= 0)
        {
            lblpanelmessage.Text = "This quantity is not available in stock right now!";
            txtpanelsameQty.Focus();
            this.ModalPopupExtender1.Show();
            return;
        }
        if (txtpanelsameQty.Text == "")
        {
            lblpanelmessage.Text = "Enter atleast 1 quantity";
            txtpanelsameQty.Focus();
            this.ModalPopupExtender1.Show();
            return;
        }
        if (Convert.ToInt32(txtpanelsameQty.Text) <= 0)
        {
            lblpanelmessage.Text = "Enter atleast 1 quantity";
            txtpanelsameQty.Focus();
            this.ModalPopupExtender1.Show();
            return;
        }
        if (avaible > 0)
        {
            if (Convert.ToInt32(txtpanelsameQty.Text) > avaible)
            {
                lblpanelmessage.Text = "Your available quantity " + avaible + " in stock right now!";
                txtpanelsameQty.Focus();
                this.ModalPopupExtender1.Show();
                return;
            }
            else
            {
                bindgridview();
                trmodalpopup.Visible = false;
            }
        }
        
        else
        {
            lblpanelmessage.Text = "This quantity is not available in stock right now!";
            txtpanelsameQty.Focus();
            this.ModalPopupExtender1.Show();
            return;

        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        GridViewRow gvRow = (GridViewRow)(sender as ImageButton).Parent.Parent;
        int index = gvRow.RowIndex;
        DataTable dt = (DataTable)Session["Data"];
        Label lblpcodeGrid = (Label)grdNewRECEIVED.Rows[index].FindControl("lblpcode");
        dt.Rows[index].Delete();
        dt.AcceptChanges();
        Session["Data"] = dt;
        grdNewRECEIVED.DataSource = (DataTable)Session["Data"];
        grdNewRECEIVED.DataBind();
        if (grdNewRECEIVED.Rows.Count > 0)
        {
            grdNewRECEIVED.Visible = true;
        }
        else
        {
            Session.Remove("Data");
            grdNewRECEIVED.Visible = false;
        }
    }
    protected void OnRowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        DataTable dt = (DataTable)Session["Data"];
        Label lblpcodeGrid = (Label)grdNewRECEIVED.Rows[e.RowIndex].FindControl("lblpcode");
        dt.Rows[e.RowIndex].Delete();
        dt.AcceptChanges();
        Session["Data"] = dt;
        grdNewRECEIVED.DataSource = (DataTable)Session["Data"];
        grdNewRECEIVED.DataBind();
        showDetails();
    }      
    protected void lblhandling_TextChanged(object sender, EventArgs e)
    {
        lblshipcharge.Text = lblhandling.Text;
        showDetails();
    }
   
}