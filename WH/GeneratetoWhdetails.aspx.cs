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


public partial class HO_GeneratetoWHdetailss : System.Web.UI.Page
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
        if (Session["WH"] != null)
        {
        }
        else
        {
            Response.Redirect("~/store/Login.aspx");
        }
        if (!IsPostBack)
        {
            ddTware.Items.Insert(0, new ListItem("- Select -", "0"));

            ddbranch.Items.Insert(0, new ListItem("-- PDP/PDP(F) --", "0"));
           
            bindCompanydetails();
           
            txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
            ddrop();
           
            if (Request.QueryString.Count > 0)
            {
                ViewState["poid"] = Request.QueryString[0].ToString();
                ViewState["purchaseid"] = Request.QueryString[0].ToString();
                bindstatus();
                bindgrid(Convert.ToInt64(Request.QueryString[0].ToString()));
                bindReceivedDispatch(Convert.ToInt64(Request.QueryString[0].ToString()));
                warehouse = Convert.ToInt32(objdut.GetScalar("SELECT transferfrom FROM PURCHASE_ORDER WHERE POID=" + ViewState["poid"].ToString() + "").ToString());
                bindwarehouse(warehouse);
                bindBranch(Convert.ToInt32(objdut.GetScalar("SELECT transferTO FROM PURCHASE_ORDER WHERE POID=" + ViewState["poid"].ToString() + "").ToString()));
                // Condition for Intra State Transfer
                if (ddTware.SelectedIndex > 0 && ddbranch.SelectedIndex > 0)
                {
                   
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
                    HpDispatch.NavigateUrl = "DispatchNoteWHSide.aspx?id=" + poid;
                }
                else
                {
                    HpDispatch.Visible = true;
                    HpDispatch.NavigateUrl = "DispatchNoteWHSide.aspx?id=" + poid;
                }
            }
            //}
        }
        else
        {
            HpDispatch.Visible = false;
        }
        // Bind Grid Notes
        DataTable dtRec = objdut.GetDataTable("select * from RE_de_Note where Note_type='TDN' and POID=" + poid + "");
        if (dtRec.Rows.Count > 0)
        {
            GridView1.DataSource = dtRec;
            GridView1.DataBind();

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

            string query = "select b.franchisee, brname1=b.brname+'( '+b.brcode+')' ,b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and isnull(franchisee,0)=2 and b.brid=(select transferto from Purchase_Order where POID=" + ViewState["poid"].ToString() + ")";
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
            }
            showDetails();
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
                    Genearatedby = "Approved by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ")";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "dispatch")
                {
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
                    Genearatedby = "Shipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                    HyperLink2.Text = "Shipped";

                }
                if (dr["ocaption"].ToString() == "partiallyreceived")
                {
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
                    Genearatedby = "Received Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";

                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                //End
                string ocaption = "";
                HFlastStatus.Value = dr["statusID"].ToString();

                ststus += "," + dr["statusID"].ToString();
                //    lblMsg.Text = dr["ocaption"].ToString();
                if (dr["ocaption"].ToString() == "approved")
                {
                    lblApprove.ForeColor = System.Drawing.Color.FromName("#389Bc5");

                    angrApprove.Attributes["bubbletooltip"] = Toltips.Text;
                    Orderstatusgame = "approved";
                    //sendMail.Visible = true;
                    //sendSMS.Visible = true;
                    divfordispatch.Visible = true;
                    HpDispatch.Visible = true;
                    HpDispatch.Enabled = true;
                    HpDispatch.NavigateUrl = "DispatchNoteWHSide.aspx?id=" + ViewState["poid"].ToString();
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
            ddlstatus.Enabled = false;
            //querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('send')) and id not in (" + ststus + ")";
        }
        else if (Orderstatusgame == "dispatch")
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('shipped')) and id not in (" + ststus + ")";

            ddlstatus.Enabled = false;
        }
        else
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('approved','reject')) and id not in (" + ststus + ")";
            ddlstatus.Enabled = true;
        }
        //string querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('approved','reject','send')) ";

        DataTable catdt = objdut.GetDataTable(querycat);
        if (catdt.Rows.Count > 0)
        {
            ddlstatus.DataSource = catdt;
            ddlstatus.DataTextField = "sstatus";
            ddlstatus.DataValueField = "id";
            ddlstatus.DataBind();

            //if (ststus!="0")
            //ddlstatus.Items.Insert(1, new ListItem("New Order", "0"));
        }
        ddlstatus.Items.Insert(0, "--- Select Status --- ");
        int POstatusCheck = Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where Poid=" + ViewState["purchaseid"].ToString() + ""));
        if (POstatusCheck != 0)
        {
            ddlFromID.Enabled = false;
            ddTware.Enabled = false;
            ddbranch.Enabled = false;
            cform.Enabled = false;
            txtrequiredby.Enabled = false;
           
           // tableaddproduct.Visible = false;

        }
        if (POstatusCheck == 0)
        {
            //tableaddproduct.Visible = false;
        }
    }


    // Bind Form Id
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

   

    // Bind Company Details **
    protected void bindCompanydetails()
    {
        string comdts = " select * from company_setting";
        DataTable dtcom = objdut.GetDataTable(comdts);
        if (dtcom.Rows.Count > 0)
        {
            conpanylogo.ImageUrl = dtcom.Rows[0]["com_logo"].ToString();
            lblcompanyaddress.Text = dtcom.Rows[0]["com_name"].ToString() + "<br/> " + dtcom.Rows[0]["com_address"].ToString() + "<br/>GSTIN: " + dtcom.Rows[0]["com_tinno"].ToString(); ;
            txtbillingaddress.Text = dtcom.Rows[0]["com_name"].ToString() + "<br/> " + dtcom.Rows[0]["com_address"].ToString() + "<br/>GSTIN: " + dtcom.Rows[0]["com_tinno"].ToString(); ;
        }
    }




    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("GenerateTOtoB.aspx");
    }

    // Bind 1st Gridview how much product are there in perticular warehouse

    // Perform Approval for saving details
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {

        if (ddTware.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Consignor Id !";
            return;
        }
        if (ddbranch.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Consignee Id !";
            return;
        }
      
        if (StateGrid.Items.Count <= 0)
        {
            lblMsg.Text = "Enter atleast one product!";
            return;
        }
        else
        {

        }
        //if (ViewState["PDPTYPE"].ToString() == "PDPF")
        //{
        //    savedetailsF();
        //}
        //else
        //{
            savedetails("Update");
       // }

    }
    protected void tbcreate_Click(object sender, ImageClickEventArgs e)
    {

        Table1.Visible = true;

        FIELDSET1.Visible = true;
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void savedetails(string QueryType)
    {
       
        int quantity = 0;
        if (!checkval())
            return;
        else
        {
            foreach (RepeaterItem ri in StateGrid.Items)
            {
                TextBox lblQTY = (TextBox)ri.FindControl("txtQTY");
                quantity = Convert.ToInt32(lblQTY.Text);
            }

            string xmldocument = xmlBuild();
            //try
            //{
                if (xmldocument != "")
                {
                    string spName = "usp_generateTO";
                    SqlParameter[] parram = new SqlParameter[16];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = QueryType;

                    parram[1] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddbranch.SelectedValue);

                    parram[2] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[2].Value = Convert.ToInt32(quantity);

                    parram[3] = new SqlParameter("@WHID", SqlDbType.BigInt);
                    parram[3].Value = Convert.ToInt64(ddTware.SelectedValue);

                    parram[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[4].Direction = ParameterDirection.Output;

                    parram[5] = new SqlParameter("@ProductXML", SqlDbType.NVarChar, 80000);
                    parram[5].Value = xmldocument;

                    parram[6] = new SqlParameter("@generatedBy", SqlDbType.BigInt);
                    parram[6].Value = Convert.ToInt64(Session["WH"].ToString());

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
                    parram[12].Value = txtAWB.Text;


                    parram[13] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
                    parram[13].Value = Request.UserHostAddress;

                    parram[14] = new SqlParameter("@mailSent", SqlDbType.Int);
                    if (ddlstatus.Text.Contains("email"))
                        parram[14].Value = 1;
                    else
                        parram[14].Value = 0;
                    parram[15] = new SqlParameter("@MoreRemarkatsent", SqlDbType.VarChar, 500);
                    string MoreRemark = "";
                    string ddsentitem = objdut.GetScalar("select ocaption from orderstatus_master where id=" + ddlstatus.SelectedValue + "").ToString();
                    if (ddsentitem == "send")
                    {
                        MoreRemark = "Sent by :" + Session["username"].ToString() + "', Sent date :'" + IndianTime.GetIndianTime() + "'";

                        parram[15].Value = MoreRemark;
                    }
                    else
                    {
                        parram[15].Value = MoreRemark;

                    }
                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {  
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Successfully Updated TO Status !!";
                       
                        btnsubmit.Enabled = false;
                        bindstatus();
                    }
                }
            //}
            //catch (Exception ex)
            //{
            //    lblMsg.Text = ex.Message;
            //}
        }
    }
 
    private bool checkval()
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;
        foreach (RepeaterItem re in StateGrid.Items)
        {
            Label lblQTY = (Label)re.FindControl("lblquantity");
            Label lblpid = (Label)re.FindControl("lblpid");
            Label lblproductname = (Label)re.FindControl("lblproductname");
            Label lblunitid = (Label)re.FindControl("lblunitid");
            int qty = Convert.ToInt32(lblQTY.Text);
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(lblpid.Text), "QuantityInStock");
            if (avaible > 0)
            {

            }
        }
        lblMsg.ForeColor = System.Drawing.Color.Green;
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
            TextBox txtQTY = (TextBox)ri.FindControl("txtQTY");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
            if (checkrow.Checked == true)
            {
                if (txtQTY.Text != "" && txtQTY.Text != "0")
                {
                    noofproduct = noofproduct + noofproduct;
                    Label lblptcid = (Label)ri.FindControl("lblptcid");
                    Label lblcomoid = (Label)ri.FindControl("lblcomoid");
                    Label lblfp = (Label)ri.FindControl("lblfp");

                    Label lblQTY = (Label)ri.FindControl("lblquantity");
                    Label lblpid = (Label)ri.FindControl("lblpid");
                    Label lblproductname = (Label)ri.FindControl("lblproductname");
                    Label lblunitid = (Label)ri.FindControl("lblunitid");
                    productstatus = 1;
                    XmlElement childNode = xmldoc.CreateElement("Branch");
                    childNode.SetAttribute("PID", lblpid.Text.Trim());
                    childNode.SetAttribute("ProductName", lblproductname.Text);
                    childNode.SetAttribute("UID", lblunitid.Text);
                    childNode.SetAttribute("UnitPrice", lblfp.Text);

                    childNode.SetAttribute("Qty", txtQTY.Text);
                    childNode.SetAttribute("pstatus", productstatus.ToString());
                    if (ddtax.SelectedValue == "1")
                    {
                        childNode.SetAttribute("TaxHead", ddtax.SelectedItem.Text);


                        int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
                        int count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid=" + TransferStateId + " and ptcid=" + lblptcid.Text + " and comoid=" + lblcomoid.Text + " and isActive=1 ").ToString());
                        if (count > 0)
                        {
                            taxrate = Convert.ToDecimal(objdut.GetScalar("select rate from taxrate where stateid=" + TransferStateId + " and ptcid=" + lblptcid.Text + " and comoid=" + lblcomoid.Text + " and isActive=1 ").ToString());
                            childNode.SetAttribute("TaxRate", taxrate.ToString());
                        }
                        else
                        {
                            taxrate = taxrate + 0;
                        }
                    }
                    else
                    {
                        childNode.SetAttribute("TaxHead", ddtax.SelectedItem.Text);


                        int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
                        int count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid=" + TransferStateId + " and ptcid=" + ddtax.SelectedValue + "  and isActive=1 ").ToString());
                        if (count > 0)
                        {
                            taxrate = Convert.ToDecimal(objdut.GetScalar("select rate from taxrate where stateid=" + TransferStateId + " and ptcid=" + ddtax.SelectedValue + "   and isActive=1 ").ToString());
                            childNode.SetAttribute("TaxRate", taxrate.ToString());
                        }
                        else
                        {
                            taxrate = 2;
                        }

                    }
                    RootNode.AppendChild(childNode);
                }
            }

        }
        XMLD = xmldoc.OuterXml;
        return XMLD;

    }
    protected void txtquantity_TextChanged(object sender, EventArgs e)
    {
        TextBox txtquantity = (TextBox)sender as TextBox;
        if (txtquantity.Text != "")
        {
            int qty = Convert.ToInt32(txtquantity.Text);
            RepeaterItem index = txtquantity.NamingContainer as RepeaterItem;
            int no = index.ItemIndex;
            Label PID = (Label)StateGrid.Items[no].FindControl("lblpid");
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(PID.Text), "QuantityInStock");
            if (avaible > 0)
            {

                if (qty > avaible)
                {
                    lblMsg.Text = "Sorry !!! Only " + avaible.ToString() + " quantity is available in stock";
                    txtquantity.Focus();
                    return;
                }
            }
        }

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

    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            DropDownList ddunit = (DropDownList)e.Item.FindControl("ddunit");
            string unitst = "select uid,U_code,U_contains,Show=U_code+'('+U_contains+' Pieces'+')' from unit_master where u_active=1 order by uid";
            DataTable dtunit = objdut.GetDataTable(unitst);
            if (dtunit.Rows.Count > 0)
            {
                ddunit.DataSource = dtunit;
                ddunit.DataTextField = "U_code";
                ddunit.DataValueField = "uid";
                ddunit.DataBind();
                ddunit.Items.Insert(0, "- Select Unit -");
            }
            Label PID = (Label)e.Item.FindControl("lblpid");
            TextBox lblQTY = (TextBox)e.Item.FindControl("lblQTY");
            CheckBox chkbxstatus = (CheckBox)e.Item.FindControl("chkbxstatus");
        }

    }

    protected void ddTware_SelectedIndexChanged(object sender, EventArgs e)
    {


        if (ddTware.SelectedIndex > 0)
        {

            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,city c where w.distid=c.CTID and  w.brid=" + ddTware.SelectedValue + " and w.SID=s.SID");
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblwarenameT.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblwaremobileT.Text = dtwarehouseInfo.Rows[0]["mobileno"].ToString();
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["statename"].ToString() + "," + dtwarehouseInfo.Rows[0]["Cityname"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString() + "," + dtwarehouseInfo.Rows[0]["brAddress"].ToString();
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();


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
                }
                showDetails();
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



    protected void showDetails()
    {
        totaltaxamount = 0;
        totalmrp = 0;
        totalhandling = 0;
        ddtax.SelectedValue = "1004";
        //if (cform.Checked == true)
        //{
        //    if (ddTware.SelectedIndex > 0)
        //    {
        //        int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
        //        if (ddtax.SelectedIndex > 0)
        //        {
        //            int count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid=" + TransferStateId + "   and isActive=1 and ptcid=" + ddtax.SelectedValue + "").ToString());
        //            if (count > 0)
        //            {
        //                taxrate = taxrate + (Convert.ToDecimal(lblSubT.Text) * Convert.ToDecimal(objdut.GetScalar("select top 1 rate from taxrate where stateid=" + TransferStateId + "   and isActive=1 and ptcid=" + ddtax.SelectedValue + " order by rate desc").ToString()) / 100);
        //            }
        //        }
        //        else
        //        {
        //            taxrate = 2;
        //        }
        //       lblTax.Text = String.Format("{0:f}", totaltaxamount);
        //        totaltaxamount = taxrate;

        //    }
        //}
        //else
        //{
        //    ddtax.SelectedValue = "1004";
        //    ddtax.Enabled = false;
        //}

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtQTY");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfb = (Label)ri.FindControl("lblfp");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblTaxI = (Label)ri.FindControl("lblTax");
            Label lblptcid = (Label)ri.FindControl("lblptcid");
            Label lblcomoid = (Label)ri.FindControl("lblcomoid");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
            totalmrp = totalmrp + (Convert.ToDecimal(lblfb.Text) * Convert.ToDecimal(txtQTY.Text));
            taxrate = Convert.ToDecimal(lblTaxI.Text);
            totaltaxamount = totaltaxamount + taxrate;            
        }

        lblSubT.Text = totalmrp.ToString();

        decimal adjustamount = Convert.ToDecimal(lbladjust.Text);
        decimal diamount = (Convert.ToDecimal(lblSubT.Text) * Convert.ToDecimal(txtdiscount.Text)) / 100;
        lblDiscount.Text = diamount.ToString();
        lblTax.Text = String.Format("{0:f}", totaltaxamount);
        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) - Convert.ToDecimal(lblDiscount.Text)).ToString();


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

    private void bindgrid(Int64 poid)
    {
        //(((pod.MRP-(pod.MRP*p.directDiscount/100))-((pod.MRP-(pod.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))))-
        //(((pod.MRP - (pod.MRP * p.directDiscount / 100)) - ((pod.MRP - (pod.MRP * p.directDiscount / 100)) * (p.CompanyDiscount / 100))) * p.dmargin / 100)

        //((((pod.MRP-(pod.MRP*p.directDiscount/100)-((pod.MRP-(pod.MRP*p.directDiscount/100))*(p.CompanyDiscount*50/100))/100)))-(((pod.MRP-(pod.MRP*p.directDiscount/100)-((pod.MRP-(pod.MRP*p.directDiscount/100))*(p.CompanyDiscount/100)))))*(p.Dmargin/100))


        //dt = objdut.GetDataTable("select  ROW_NUMBER() OVER(ORDER BY POD.PODID ) AS 'SNO',p.ptcid, p.commodity_id,p.Dmargin,DP=((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))) ,FP=(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))))-(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100)))*p.dmargin/100),POD.QTY,POD.PID,p.Pname,P.MRP,UID=1,UnitType=case when POD.QTY>1 then 'Pieces' else 'Piece' end,totalMRP=POD.QTY*((((p.MRP-(p.MRP*p.directDiscount/100)-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount*50/100))/100)))-(((p.MRP-(p.MRP*p.directDiscount/100)-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount*50/100))/100)))*(p.Dmargin/100)) from product_master p, purchase_order_details POD where POD.PID=P.pid and POD.POID=" + poid + "");
       
        dt = objdut.GetDataTable(@"select  ROW_NUMBER() OVER(ORDER BY POD.PODID ) AS 'SNO', p.ptcid, p.comodity_id, p.Dmargin, 
        DP=((pod.MRP-(pod.MRP*p.directDiscount/100))-((pod.MRP-(pod.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))),
        FP=UnitPrice,
        POD.QTY, POD.PID, p.Pname, MRP=pod.MRP, UID=1,UnitType=case when POD.QTY>1 then 'Pieces' else 'Piece' end,
        totalMRP=((POD.QTY*POD.UnitPrice)+taxAmount), POD.taxAmount, POD.taxRate 
        from product_master p, purchase_order_details POD where POD.PID=P.pid and POD.POID=" + poid + "");
       
        TABFOOTER.Visible = true;
        tblStateGrid.Visible = true;
        StateGrid.DataSource = dt;
        StateGrid.DataBind();
        showDetails();
        ViewState["pDATA"] = dt;
      
       

    }
    protected void ddlFromID_SelectedIndexChanged(object sender, EventArgs e)
    {
        lblwarenameT.Text = "N/A";
        lblwaremobileT.Text = "N/A";
        lblwareemailT.Text = "N/A";
        lblwareHaddressT.Text = "N/A";


        if (ddlFromID.SelectedIndex > 0)
        {
           // bindwarehouse(ddlFromID.SelectedValue.ToString());
        }

    }

    protected void StateGrid_ItemDataBound1(object sender, RepeaterItemEventArgs e)
    {
        int count = 0;
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label lblquantity = (Label)e.Item.FindControl("lblquantity");
            Label lbldis = (Label)e.Item.FindControl("lbldis");
            TextBox txtQTY = (TextBox)e.Item.FindControl("txtQTY");
            CheckBox checkrow = (CheckBox)e.Item.FindControl("checkrow");
            int DisQTY = 0;
            int ROQTY = 0;
           // DisQTY = Convert.ToInt32(objdut.GetScalar("select isnull(sum(QTY),0) from Purchase_order_details where POid in (select poid from Purchase_Order where ReqID=" + ViewState["ROID"].ToString() + " and PoStatus<>0) and pid=" + lblpid.Text.Trim() + " ").ToString());
           // lbldis.Text = DisQTY.ToString();
           // ROQTY = Convert.ToInt32(lblquantity.Text.Trim());
            //txtQTY.Text = (ROQTY - DisQTY).ToString();
            //if (DisQTY == ROQTY)
            //{
            //    checkrow.Enabled = false;
            //    txtQTY.Enabled = false;

            //}
            //if (DisQTY > 0)
            //{
            //    count = count + 1;
            //}

        }

        //if (e.Item.ItemType == ListItemType.Header)
        //{
        //    count = Convert.ToInt32(objdut.GetScalar("select isnull(sum(QTY),0) from Purchase_order_details where POid in (select poid from Purchase_Order where ReqID=" + ViewState["purchaseid"].ToString() + " and PoStatus<>0)  ").ToString());
        //    CheckBox chkAll = (CheckBox)e.Item.FindControl("chkAll");
        //    if (count > 0)
        //    {
        //        chkAll.Enabled = false;
        //        chkAll.Text = "All";
        //    }
        //}

    }
    protected void txtdiscount_TextChanged(object sender, EventArgs e)
    {
        //if (txtdiscount.Text != "0" && txtdiscount.Text != "")
        //{
        showDetails();
        //}
    }
    protected void ddtax_SelectedIndexChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void lblhandling_TextChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void txtpriceadjust_TextChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void ddPM_SelectedIndexChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void txtQTY_TextChanged(object sender, EventArgs e)
    {
        TextBox txtQTY = (TextBox)sender;
        RepeaterItem indexItem = ((RepeaterItem)((TextBox)sender).NamingContainer);
        int index = indexItem.ItemIndex;
        Label lblfp = (Label)StateGrid.Items[index].FindControl("lblfp");
        Label lblrowMRP = (Label)StateGrid.Items[index].FindControl("lblrowMRP");
        CheckBox checkrow = (CheckBox)StateGrid.Items[index].FindControl("checkrow");
        if (txtQTY.Text != "" && txtQTY.Text != "0")
        {
            checkrow.Checked = true;
            lblrowMRP.Text = (Convert.ToInt32(txtQTY.Text) * Convert.ToDecimal(lblfp.Text)).ToString();
            showDetails();
        }
        else
        {
            if (txtQTY.Text == "")
                txtQTY.Text = "0";
            checkrow.Checked = false;
            showDetails();
            lblMsg.Text = "Enter valid quantity !";
        }

    }
    protected void checkrow_CheckedChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void cform_CheckedChanged(object sender, EventArgs e)
    {
        //ddtax.SelectedIndex = 0;
        //ddtax.Enabled = true;
        showDetails();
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
            Label lblstatus = (Label)e.Row.FindControl("lblstatus");
            int restatus = Convert.ToInt32(lblstatus.Text);
            if (restatus == 0)
            {
                angrHypership.Attributes["href"] = "ShippedDispatchedWH.aspx?id=" + lblredeid.Text;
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
                angrHyperrev.Attributes["href"] = "RecevedNoteWHSide.aspx?id=" + lblredeid.Text;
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
            DataTable dtStatus = objdut.GetDataTable("Select * from Order_Status_history where  poid=" + ViewState["purchaseid"].ToString() + " and RE_DE_Id=" + lblredeid.Text + " and ocaption in ('shipped','partiallyshipped','dispatch','received') order by OSHID");
            if (dtStatus.Rows.Count > 0)
            {
                foreach (DataRow dr in dtStatus.Rows)
                {
                    if (dr["ocaption"].ToString() == "dispatch")
                    {
                        if (Convert.ToInt32(objdut.GetScalar("select Count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString()) > 0)
                        {
                            Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        }
                        else
                        {
                            Username = objdut.GetScalar("select contactPerson from branch_master where brid=" + dr["Updatedby"].ToString() + "").ToString();
                        }
                        Genearatedby = "Dispatch Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHyperdispatch.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";
                        //angrHyperdispatch.Attributes["background"] = "#67ADFC";
                        ViewState["dis"] = Genearatedby + Genearatedremark + "\n";
                    }
                    if (dr["ocaption"].ToString() == "shipped")
                    {
                        if (Convert.ToInt32(objdut.GetScalar("select Count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString()) > 0)
                        {
                            Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        }
                        else
                        {
                            Username = objdut.GetScalar("select contactPerson from branch_master where brid=" + dr["Updatedby"].ToString() + "").ToString();
                        }
                        Genearatedby = "Shipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHypership.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";

                    }
                    if (dr["ocaption"].ToString() == "partiallyshipped")
                    {
                        if (Convert.ToInt32(objdut.GetScalar("select Count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString()) > 0)
                        {
                            Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        }
                        else
                        {
                            Username = objdut.GetScalar("select contactPerson from branch_master where brid=" + dr["Updatedby"].ToString() + "").ToString();
                        }
                        Genearatedby = "Partially shipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHypership.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";
                        //angrHyperdispatch.Attributes["bubbletooltip"] = ViewState["dis"].ToString();
                    }
                    if (dr["ocaption"].ToString() == "received")
                    {
                        if (Convert.ToInt32(objdut.GetScalar("select Count(*) from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString()) > 0)
                        {
                            Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        }
                        else
                        {
                            Username = objdut.GetScalar("select contactPerson from branch_master where brid=" + dr["Updatedby"].ToString() + "").ToString();
                        }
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
    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {

    }
}