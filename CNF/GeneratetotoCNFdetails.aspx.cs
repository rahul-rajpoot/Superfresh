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


public partial class CNF_GeneratetotoCNFdetails : System.Web.UI.Page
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
            ddTware.Items.Insert(0, new ListItem("---- Select ----", "0"));

            ddbranch.Items.Insert(0, new ListItem("---- C&F ----", "0"));

            bindCompanydetails();

            txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
            if (Request.QueryString.Count > 0)
            {
                ViewState["poid"] = Request.QueryString[0].ToString();
                ViewState["purchaseid"] = Request.QueryString[0].ToString();
                bindstatus();
                DataTable PODT = objdut.GetDataTable("select podate,cform,FForm, POnumber,transferfrom,transferTO,POStatus from Purchase_order where POID=" + ViewState["purchaseid"].ToString() + "");
                if (PODT.Rows.Count > 0)
                {
                    if (Convert.ToBoolean(PODT.Rows[0]["cform"].ToString()) == true)
                    {
                        cform.Checked = true;
                        cform.Enabled = false;
                        FForm.Visible = false;
                    }
                    else
                    {
                        cform.Checked = false;
                    }
                    if (Convert.ToInt32(PODT.Rows[0]["FForm"].ToString()) == 1)
                    {
                        FForm.Checked = true;
                        cform.Enabled = false;
                    }
                    else
                    {
                        FForm.Checked = false;
                    }
                    bindwarehouse(Convert.ToInt32(PODT.Rows[0]["transferfrom"]));
                    bindBranch(Convert.ToInt32(PODT.Rows[0]["transferTO"]));
                    bindgrid(Convert.ToInt64(ViewState["purchaseid"].ToString()));                    
                    txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", PODT.Rows[0]["podate"]);
                    txtOrderno.Text = PODT.Rows[0]["POnumber"].ToString();
                    if (Convert.ToInt32(PODT.Rows[0]["POStatus"]) != 0)
                    {
                        ddlFromID.Enabled = false;
                        ddTware.Enabled = false;
                        ddbranch.Enabled = false;
                        txtrequiredby.Enabled = false;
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
                int TOTALRQq1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(POD.Qty),0) from Purchase_Order PO, Purchase_Order_Details POD where POD.POID=PO.POID and PO.poid=" + poid + ""));
                int TOTALDq2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(Qty),0) from re_de_note PD, re_de_note_Details PDN where PDN.RE_DE_ID=PD.RE_DE_ID and PD.poid=" + poid + "  and PD.note_Type='TDN' "));

                int qty = TOTALRQq1 - TOTALDq2;
                if (TOTALRQq1 == TOTALDq2)
                {
                    HpDispatch.Visible = false;
                    HpDispatch.NavigateUrl = "DispatchNoteCNFSide.aspx?id=" + poid;
                }
                else
                {
                    HpDispatch.Visible = true;
                    HpDispatch.NavigateUrl = "DispatchNoteCNFSide.aspx?id=" + poid;
                }
            }            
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
            ddbranch.Items.Insert(0, new ListItem("--- Ware House ---", "0"));
        }

        ddbranch.SelectedValue = brid.ToString();
        if (ddbranch.SelectedIndex > 0)
        {

            string query = "select b.franchisee, brname1=b.brname+'( '+b.brcode+')' ,b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and isnull(franchisee,0)<>2 and b.brid=" + ddbranch.SelectedValue + "";
            DataTable dtPDP = objdut.GetDataTable(query);
            if (dtPDP.Rows.Count > 0)
            {
                ViewState["PDPTYPE"] = "PFP";
                ViewState["Franchisee"] = dtPDP.Rows[0]["franchisee"].ToString();
                if (Convert.ToInt32(dtPDP.Rows[0]["franchisee"].ToString()) == 3)
                {
                    lblpdptype.Text = "C&F";
                    ViewState["PDPTYPE"] = "PDPF";

                }
                ddbranch.DataSource = dtPDP;
                ddbranch.DataTextField = "brname1";
                ddbranch.DataValueField = "brid";
                ddbranch.DataBind();
                ddbranch.Items.Insert(0, new ListItem("---- C&F ----", "0"));
                ddbranch.SelectedValue = brid.ToString();
                lblbaranchc.Text = dtPDP.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dtPDP.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dtPDP.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dtPDP.Rows[0]["Address"].ToString();
                txtbillingaddress.Text = lblwareHaddressT.Text;
            }
            dtPDP.Dispose();
            ddbranch.Dispose();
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
            lblwarenameT.Text = "N/A";
            lblwaremobileT.Text = "N/A";
            lblwareHaddressT.Text = "N/A";
            lblwareemailT.Text = "N/A";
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
                    ViewState["notchange"] = "Statusisapproved";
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

                if (dr["ocaption"].ToString() == "approved")
                {
                    lblApprove.ForeColor = System.Drawing.Color.FromName("#389Bc5");

                    angrApprove.Attributes["bubbletooltip"] = Toltips.Text;
                    Orderstatusgame = "approved";
                    HpDispatch.NavigateUrl = "DispatchNoteCNFSide.aspx?id=" + ViewState["purchaseid"].ToString();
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
                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    HyperLink2.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    angerShip.Attributes["bubbletooltip"] = ViewState["partial"].ToString() + Toltips.Text;
                    HyperLink2.Text = "Shipped";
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

        }
        else if (Orderstatusgame == "dispatch")
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('shipped')) and id not in (" + ststus + ")";

            ddlstatus.Enabled = false;
        }
        else
        {
            querycat = "select id,sstatus from orderstatus_master where WHActive=1 and id  in ( select id from orderstatus_master where WHactive=1 and Ocaption in ('approved','reject')) and id not in (" + ststus + ")";
            ddlstatus.Enabled = false;
        }
        DataTable catdt = objdut.GetDataTable(querycat);
        if (catdt.Rows.Count > 0)
        {
            ddlstatus.DataSource = catdt;
            ddlstatus.DataTextField = "sstatus";
            ddlstatus.DataValueField = "id";
            ddlstatus.DataBind();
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
        }
       
    }
      //dt.Columns.Add("CGST", typeof(string));
      //      dt.Columns.Add("CGSTRate", typeof(decimal));
      //      dt.Columns.Add("SGST", typeof(string));
      //      dt.Columns.Add("SGSTRate", typeof(decimal));
      //      dt.Columns.Add("IGST", typeof(string));
      //      dt.Columns.Add("IGSTRate", typeof(decimal));
    // Bind Company Details **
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
        Response.Redirect("Default.aspx");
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

        savedetails("Update");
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
            try
            {
                if (xmldocument != "")
                {
                    string spName = "usp_generateTO_CNF";
                    SqlParameter[] parram = new SqlParameter[19];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = QueryType;

                    parram[1] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddbranch.SelectedValue);

                    parram[2] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[2].Value = noofproduct;

                    parram[3] = new SqlParameter("@WHID", SqlDbType.BigInt);
                    parram[3].Value = Convert.ToInt64(ddTware.SelectedValue);

                    parram[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[4].Direction = ParameterDirection.Output;

                    parram[5] = new SqlParameter("@ProductXML", SqlDbType.NVarChar, 800000);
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

                    parram[14] = new SqlParameter("@trackingNo", SqlDbType.VarChar, 8000);
                    parram[14].Value = txtAWB.Text;

                    parram[15] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
                    parram[15].Value = Request.UserHostAddress;

                    parram[16] = new SqlParameter("@mailSent", SqlDbType.Int);
                    if (ddlstatus.Text.Contains("email"))
                        parram[16].Value = 1;
                    else
                        parram[16].Value = 0;
                    parram[17] = new SqlParameter("@MoreRemarkatsent", SqlDbType.VarChar, 500);
                    string MoreRemark = "";
                    string ddsentitem = objdut.GetScalar("select ocaption from orderstatus_master where id=" + ddlstatus.SelectedValue + "").ToString();
                    if (ddsentitem == "send")
                    {
                        MoreRemark = "Sent by :" + Session["username"].ToString() + "', Sent date :'" + IndianTime.GetIndianTime() + "'";
                        parram[17].Value = MoreRemark;
                    }
                    else
                    {
                        parram[17].Value = MoreRemark;

                    }
                    parram[18] = new SqlParameter("@HandlingCharge", SqlDbType.Money);
                    parram[18].Value = Convert.ToDecimal(lblshipcharge.Text);
                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Successfully Updated TO Status !!";

                        btnsubmit.Enabled = false;
                        bindstatus();
                    }
                }
            }
            catch (Exception ex)
            {

            }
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
                    Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
                    Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
                    Label lblIGSTRate = (Label)ri.FindControl("lblIGSTRate");

                    Label lblCGSTRate = (Label)ri.FindControl("lblCGSTRate");
                    Label lblSGSTRate = (Label)ri.FindControl("lblSGSTRate");
                    productstatus = 1;
                    XmlElement childNode = xmldoc.CreateElement("Branch");
                    childNode.SetAttribute("PID", lblpid.Text.Trim());
                    childNode.SetAttribute("ProductName", lblproductname.Text);
                    childNode.SetAttribute("Qty", txtQTY.Text);
                    childNode.SetAttribute("UID", "1");
                    childNode.SetAttribute("pstatus", productstatus.ToString());
                    childNode.SetAttribute("TaxHead", lbltaxhead.Text);
                    childNode.SetAttribute("TaxRate", lbltaxrate.Text);
                    childNode.SetAttribute("TEWP", lblfp.Text);
                    childNode.SetAttribute("IGSTRate", lblIGSTRate.Text);
                    childNode.SetAttribute("SGSTRate", lblSGSTRate.Text);
                    childNode.SetAttribute("CGSTRate", lblCGSTRate.Text);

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
            if (Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where poid=" + ViewState["poid"].ToString() + "").ToString()) == 0)
            {
                int i = int.Parse(e.CommandArgument.ToString());
                Label lbpid = (Label)StateGrid.Items[i].FindControl("lblpid");
                int jdelete = objdut.ExecuteSql("delete purchase_order_details where pid=" + lbpid.Text + " and poid=" + ViewState["poid"].ToString() + "");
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
                }
                if (StateGrid.Items.Count < 1)
                {
                    ViewState.Remove("pDATA");
                }
            }
        }
        if (e.CommandName == "recalculate")
        {
            int i = int.Parse(e.CommandArgument.ToString());
        }
        showDetails();
    }

    protected void showDetails()
    {

        totalhandling = 0;

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            Label lbldp = (Label)ri.FindControl("lbldp");
            TextBox txtQTY = (TextBox)ri.FindControl("txtQTY");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfb = (Label)ri.FindControl("lblfp");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblptcid = (Label)ri.FindControl("lblptcid");
            Label lblcomoid = (Label)ri.FindControl("lblcomoid");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label showTaxType = (Label)ri.FindControl("showTaxType");
            Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lblTaxAmount = (Label)ri.FindControl("lblTaxAmount");
            //Label cnfprice = (Label)ri.FindControl("cnfprice");
            //Label lblmargin = (Label)ri.FindControl("lblmargin");

            taxrate = taxrate + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lblTaxAmount.Text)));
            //cnfprice.Text = (Convert.ToDecimal(lbldp.Text) - Convert.ToDecimal(lblmargin.Text)).ToString();
            totalmrp = totalmrp+(Convert.ToDecimal(lblfb.Text) * Convert.ToDecimal(lblquantity.Text));
        }

        totaltaxamount = taxrate;
       
        lbltax1.Text = string.Format("{0:f}", totaltaxamount);
        lblSubT.Text = string.Format("{0:f}", totalmrp);
        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lbltax1.Text)).ToString();


        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
        lblGT.Text = String.Format("{0:f}", gtotal);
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
                    
                    cform.Enabled = false;
                    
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
        else
        {
            lblwarenameT.Text = "N/A";
            lblwaremobileT.Text = "N/A";
            lblwareHaddressT.Text = "N/A";
            lblwareemailT.Text = "N/A";
        }
    }

    private void bindgrid(Int64 poid)
    {
        dt = objdut.GetDataTable("select  ROW_NUMBER() OVER(ORDER BY POD.PODID ) AS 'SNO',showTaxType='CGST '+cast(pod.CGST as varchar)+ '% | '+' SGST '+cast(pod.SGST as varchar)+ '% | '+' IGST '+cast(pod.IGST as varchar)+ '%',HandlingAmount=isnull(po.HandlingAmount,0),TaxAmount=(POD.UnitPrice*POD.taxrate/100),TaxrateShow=pod.Taxname, pod.Igst ,pod.cgst,pod.sgst,TaxRate=pod.TaxRate,TaxHead=pod.Taxname,p.ptcid, p.comodity_id,p.Dmargin,DP=POD.SubPrice ,FP=pod.UnitPrice,totalMRP=(POD.UnitPrice+ POD.UnitPrice*POD.taxrate/100)*POD.QTY,POD.QTY,POD.PID,p.Pname,MRP=POD.MRP,UID=1,UnitType=case when POD.QTY>1 then 'Pieces' else 'Piece' end  from product_master p, purchase_order_details POD,Purchase_order PO where po.poid=pod.poid and POD.PID=P.pid and POD.POID=" + poid + "");
        if (dt.Rows.Count > 0)
        {
            TABFOOTER.Visible = true;
            lblhandling.Text = string.Format("{0:f}", dt.Rows[0]["HandlingAmount"]);
            lblshipcharge.Text = lblhandling.Text;
            StateGrid.DataSource = dt;
            StateGrid.DataBind();
            showDetails();
            ViewState["pDATA"] = dt;
        }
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
            ImageButton DE1 = (ImageButton)e.Item.FindControl("DE1");
            Label lbldis = (Label)e.Item.FindControl("lbldis");            
            Label lbldp = (Label)e.Item.FindControl("lbldp");
            TextBox txtQTY = (TextBox)e.Item.FindControl("txtQTY");
            Label lblquantity = (Label)e.Item.FindControl("lblquantity");
            Label lblMRP = (Label)e.Item.FindControl("lblMRP");
            Label lblfb = (Label)e.Item.FindControl("lblfp");
            Label lblrowMRP = (Label)e.Item.FindControl("lblrowMRP");
            Label lblptcid = (Label)e.Item.FindControl("lblptcid");
            Label lblcomoid = (Label)e.Item.FindControl("lblcomoid");
            CheckBox checkrow = (CheckBox)e.Item.FindControl("checkrow");
            Label lblproductname = (Label)e.Item.FindControl("lblproductname");
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label showTaxType = (Label)e.Item.FindControl("showTaxType");
            Label lbltaxhead = (Label)e.Item.FindControl("lbltaxhead");
            Label lbltaxrate = (Label)e.Item.FindControl("lbltaxrate");
            Label lblTaxAmount = (Label)e.Item.FindControl("lblTaxAmount");
            Label cnfprice = (Label)e.Item.FindControl("cnfprice");
            Label lblmargin = (Label)e.Item.FindControl("lblmargin");

            int iscombo = Convert.ToInt32(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid='" + lblpid.Text + "'"));
            if (iscombo == 1)
            {
                ComboTax = 0;
                lbltaxrate.Text = "0.00";
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                ComboFPSum = 0;
                ComboTotalFPSum = 0;
                ComboTotalMargin = 0;
                string uu = "";

                int FromSID = OBJTOPO.GetSID(Convert.ToInt64(ddTware.SelectedValue), "BRANCH");
                int ToSID = OBJTOPO.GetSID(Convert.ToInt64(ddbranch.SelectedValue), "BRANCH");
                if (ToSID == FromSID)
                {
                    //uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=Cd.DP-Cd.DA,CDP=Cd.Quantity*(Cd.DP-Cd.DA),TEWPSP=cd.Quantity*((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))), TaxAmount=cd.Quantity*((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)),TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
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

                DataTable Dtcombo = objdut.GetDataTable(uu);
                GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                if (Dtcombo.Rows.Count > 0)
                {
                    GridView2.DataSource = Dtcombo;
                    GridView2.DataBind();
                    GridView2.Visible = true;
                    trcombo.Visible = true;
                }
                lblfb.Text = string.Format("{0:f}", ComboFPSum);
                lblTaxAmount.Text = string.Format("{0:f}", ComboTax);
                lblrowMRP.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(txtQTY.Text));
                //lblmargin.Text = string.Format("{0:f}", ComboTotalMargin);
            }        
            int DisQTY = 0;
            int ROQTY = 0;

            if (ViewState["notchange"].ToString() == "Statusisapproved")
            {
                txtQTY.Enabled = false;
                DE1.Enabled = false;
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
            Label lblGmargin = (Label)e.Row.FindControl("lblGmargin");
            Label lblquantityG = (Label)e.Row.FindControl("lblquantityG");
            Label lbltaxrateG = (Label)e.Row.FindControl("lbltaxrateG");
            Label lblcnfmarginG = (Label)e.Row.FindControl("lblcnfmarginG");
            Label lbldp = (Label)e.Row.FindControl("lbldp");

            if (cform.Checked == true)
            {
                ComboTax = ComboTax + Convert.ToDecimal(lblGtaxAmount.Text) * Convert.ToDecimal(lblquantityG.Text);
                ComboFPSum = ComboFPSum + (Convert.ToDecimal(lblTEWP.Text) * Convert.ToDecimal(lblquantityG.Text));
                ComboTotalMargin = ComboTotalMargin + Convert.ToDecimal(lblGmargin.Text) * Convert.ToDecimal(lblquantityG.Text);
                lblcnfmarginG.Text = string.Format("{0:f}", Convert.ToDecimal(lbldp.Text) - Convert.ToDecimal(lblGmargin.Text));
                Netamount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblTEWP.Text) + Convert.ToDecimal(lblGtaxAmount.Text)) * Convert.ToDecimal(lblquantityG.Text));
                ComboTotalFPSum = ComboTotalFPSum + (Convert.ToDecimal(Netamount.Text));

            }
            else
            {
                ComboTax = ComboTax + Convert.ToDecimal(lblGtaxAmount.Text) * Convert.ToDecimal(lblquantityG.Text);
                ComboFPSum = ComboFPSum + (Convert.ToDecimal(lblTEWP.Text) * Convert.ToDecimal(lblquantityG.Text));
                ComboTotalMargin = ComboTotalMargin + Convert.ToDecimal(lblGmargin.Text) * Convert.ToDecimal(lblquantityG.Text);
                lblcnfmarginG.Text = string.Format("{0:f}", Convert.ToDecimal(lbldp.Text) - Convert.ToDecimal(lblGmargin.Text));
                Netamount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblTEWP.Text) + Convert.ToDecimal(lblGtaxAmount.Text)) * Convert.ToDecimal(lblquantityG.Text));
                ComboTotalFPSum = ComboTotalFPSum + (Convert.ToDecimal(Netamount.Text));
            }
        }
    }
    protected void txtdiscount_TextChanged(object sender, EventArgs e)
    {       
        showDetails();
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
                angrHypership.Attributes["href"] = "ShippedCNFDispatched.aspx?id=" + lblredeid.Text;
                angrHyperdispatch.Attributes["href"] = "#";
                angrHypership.Attributes["bubbletooltip1"] = "Pending shipp, click to shipp";
                lblstatus.Text = "Pending Shipp";
                HpyLinkofReceiving.Text = "NO";
                lblship.Text = "Click";
            }
            if (restatus == 1)
            {

                angrHyperdispatch.Attributes["href"] = "TransferDeliveryNote.aspx?id=" + lblredeid.Text;
                angrHypership.Attributes["href"] = "#";
                angrHyperrev.Attributes["href"] = "RecevedNoteCNFSide.aspx?id=" + lblredeid.Text;
                lblstatus.Text = "Pending Receive";
                lblship.Text = "Shipped";
                angrHypership.Attributes.Clear();
            }
            if (restatus == 2)
            {
                angrHyperdispatch.Attributes["href"] = "TransferDeliveryNote.aspx?id=" + lblredeid.Text;
                angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + lblredeid.Text;
                HpyLinkofReceiving.Text = "Generated";
                lblstatus.Text = "Received";
                angrHypership.InnerText = "Shipped";

            }

            DataTable shpdata = objdut.GetDataTable("select re.Re_de_ID,re.NoteCode,re.InvoiceNo,itemQTy=(select count(*) from re_de_note_details red where red.re_de_id=re.re_de_id),noOfQTy=(select sum(red.qty) from re_de_note_details red where red.re_de_id=re.re_de_id) from re_de_note re where  re.poid=" + ViewState["purchaseid"].ToString() + "  and re.Note_Type in ('TSN', 'TIN') AND RE.RE_DE_ID_TDN=" + lblredeid.Text + "  ");
            if (shpdata.Rows.Count > 0)
            {
                if (ViewState["Franchisee"].ToString() == "3")
                {

                    grdAnchorInvoice.Attributes["href"] = "PrintCNFInvoice.aspx?id=" + shpdata.Rows[0]["Re_de_ID"].ToString();
                    angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + shpdata.Rows[0]["Re_de_ID"].ToString();
                    lblinvoice.Text = shpdata.Rows[0]["InvoiceNo"].ToString();
                }
                else
                {
                    angrHypership.Attributes["href"] = "ReceivedNoteDetailsB.aspx?id=" + shpdata.Rows[0]["Re_de_ID"].ToString();
                    grdAnchorInvoice.Attributes.Clear();
                    lblinvoice.Text = "N/A";
                }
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
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        Genearatedby = "Dispatch Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHyperdispatch.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";
                        ViewState["dis"] = Genearatedby + Genearatedremark + "\n";
                    }
                    if (dr["ocaption"].ToString() == "shipped")
                    {
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        Genearatedby = "Shipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHypership.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";

                    }
                    if (dr["ocaption"].ToString() == "partiallyshipped")
                    {
                        Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        Genearatedby = "Partially shipped by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHypership.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";
                    }
                    if (dr["ocaption"].ToString() == "received")
                    {
                        int cnt = 0;

                         cnt = Convert.ToInt32(objdut.GetScalar("select count(Username) from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString());
                        if(cnt >0)
                        {
                            Username = objdut.GetScalar("select Username  from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                        }
                        else
                        {
                            Username = objdut.GetScalar("select brcode  from branch_master where brid=" + dr["Updatedby"].ToString() + "").ToString();
                        }
                        Genearatedby = "Received Note generated by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                        Genearatedremark = "\n" + dr["Remarks"].ToString() + "";
                        angrHyperrev.Attributes["bubbletooltip1"] = Genearatedby + Genearatedremark + "\n";
                    }
                }
            }
            else
            {
            }
        }
    }
    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {

    }
}