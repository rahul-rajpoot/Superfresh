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
using System.Diagnostics;
using System.Security;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls.WebParts;
using System.Text.RegularExpressions;
using System.Xml;
using System.Configuration;
using System.Net.Mail;
using System.Text;
public partial class HO_receiveVendorPO : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    TOPOManagement OBJTOPO = new TOPOManagement();
    int i = 0, iD = 0, stid = 0, noofproduct = 0;
    int noofcheck = 0;
    DataTable dtsdr;
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    decimal totalvendorcost = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal adamountp1 = 0, adamountm1 = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    int vendorid = 0;
    int ReceivedQTY = 0;
    string sendingmailid, sendingmailpass, sendinghost, com_email;
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["LOGID"] != null)
        {
            int purchaseid = Convert.ToInt32(Request.QueryString[0].ToString());
            ViewState["purchaseid"] = purchaseid.ToString();
        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            Session.Remove("Data");
            datepickerED.Value = IndianTime.GetIndianTime().AddYears(2).ToString("dd/MM/yyy");
            datepickerMD.Value = IndianTime.GetIndianTime().ToString("dd/MM/yyy");
            // Session.Remove("Data");
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            bindvendor();
            bindwarehouse();
            bindstatus();
            if (ViewState["purchaseid"] != null)
            {
                DataTable dtPO = objdut.GetDataTable("select * from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "");
                txtOrderno.Text = dtPO.Rows[0]["PONumber"].ToString();
                if (dtPO.Rows[0]["adjustType"].ToString() == "")
                {
                    ViewState["adjustTp"] = "";
                }
                else
                {
                    ViewState["adjustTp"] = dtPO.Rows[0]["adjustType"].ToString();
                }
                txtrequiredby.Text = objdut.GetScalar("select podate=convert(varchar(20),podate,103) from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "").ToString();
                vendorid = Convert.ToInt32(objdut.GetScalar("SELECT VID FROM PURCHASE_ORDER WHERE POID=" + ViewState["purchaseid"].ToString() + "").ToString());
                bindvendorinfo(vendorid);
                bindwarehouseinfo();
                bindreapeater();
            }
            bindCompanydetails();
            int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(POD.Qty),0) from Purchase_Order PO, Purchase_Order_Details POD where POD.POID=PO.POID and PO.poid=" + ViewState["purchaseid"] + " "));
            int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(Qty),0) from re_de_note PD, re_de_note_Details PDN where PDN.RE_DE_ID=PD.RE_DE_ID and PD.poid=" + ViewState["purchaseid"] + " "));
            if (q1 == q2)
            {
                btnsubmit.Enabled = false;
            }
            if (grdNewRECEIVED.Rows.Count == 0)
            {
                FIELDSET1.Visible = false;
            }
        }
    }
    // Bind data Warehouse
    private void bindwarehouse()
    {
        string wareHs = "select brid, brname from branch_master where franchisee=2 and bractive=1 order by brname";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddwarehouse.DataSource = dtware;
            ddwarehouse.DataTextField = "brname";
            ddwarehouse.DataValueField = "brid";
            ddwarehouse.DataBind();
            ddwarehouse.Items.Insert(0, "- Select Warehouse -");
        }
    }
    //Bind how much tax will be deducted according to state
    //Bind the Status(dropdown menu on upper right hand side) Who has the authrazition to do which thing
    private void bindstatus()
    {
        ViewState["partial"] = "";
        ViewState["send"] = "";
        ViewState["sendOld"] = "";
        ViewState["partialR"] = "";
        string Orderstatusgame = "";
        int countsend = 0;
        //_____________________________________________
        string ststus = "0";
        DataTable dtStatus = objdut.GetDataTable("Select * from Order_Status_history where poid=" + ViewState["purchaseid"].ToString() + " order by OSHID");
        if (dtStatus.Rows.Count > 1)
        {
            ststus = "0";
            foreach (DataRow dr in dtStatus.Rows)
            {
                HFlastStatus.Value = dr["statusID"].ToString();
                ststus += "," + dr["statusID"].ToString();
                string Genearatedby = "";
                string Genearateddate = "";
                string Genearatedremark = "";
                // string Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                string Username = "";
                int iCount = Convert.ToInt32(objdut.GetScalar("select Count(Username) from tbluser where UserID=" + dr["Updatedby"].ToString() + ""));
                if (iCount > 0)
                    Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
                else
                    Username = objdut.GetScalar("select Brname from Branch_master where BRID=" + dr["Updatedby"].ToString() + "").ToString();
                if (dr["ocaption"].ToString() == "approved")
                {
                    Genearatedby = "Approved by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + "\n ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "send")
                {
                    Genearatedby = "* Sent by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearatedremark = "\n  " + dr["Remarks"].ToString() + "";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                    if (countsend == 0)
                    {
                        ViewState["sendOld"] = Toltips.Text;
                    }
                    else if (countsend > 0)
                    {
                        Genearatedby = "* Email sent by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + "), " + dr["Remarks"].ToString() + " ";
                        Toltips.Text = Genearatedby + "\n";
                        ViewState["send"] = ViewState["send"].ToString() + Toltips.Text;
                    }
                    countsend = countsend + 1;
                }
                if (dr["ocaption"].ToString() == "partiallyshipped")
                {
                    Genearatedby = "Partiallyshipped by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ")";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " \n  ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    Genearatedby = "Shipped By : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearateddate = " Shipped Date : " + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + "    ";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " \n  ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "partiallyreceived")
                {
                    Genearatedby = "Partiallyreceived by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ")";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " \n  ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "received")
                {
                    Genearatedby = "Received by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ")";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " \n ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                //End
                HFlastStatus.Value = dr["statusID"].ToString();
                ststus += "," + dr["statusID"].ToString();
                //    lblMsg.Text = dr["ocaption"].ToString();
                if (dr["ocaption"].ToString() == "approved")
                {
                    lblApprove.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    //lblApprove.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    angrApprove.Attributes["bubbletooltip"] = Toltips.Text;
                    Orderstatusgame = "approved";
                }
                if (dr["ocaption"].ToString() == "reject")
                {
                    btnsubmit.Enabled = false;
                }
                if (dr["ocaption"].ToString() == "send")
                {
                    HyperLink1.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    if (countsend > 0)
                    {
                        angerSend.Attributes["bubbletooltip"] = ViewState["sendOld"].ToString() + ViewState["send"].ToString();
                    }
                    else
                    {
                        angerSend.Attributes["bubbletooltip"] = Toltips.Text;
                    }
                    // angerSend.Attributes["bubbletooltip"] = Toltips.Text;
                    Orderstatusgame = "send";
                }
                if (dr["ocaption"].ToString() == "partiallyshipped")
                {
                    //HyperLink3.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    //HyperLink3.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    ViewState["partial"] = Toltips.Text;
                    //HyperLink3.ToolTip = HyperLink3.ToolTip + Toltips.Text;
                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    HyperLink2.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    // HyperLink2.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    angerShip.Attributes["bubbletooltip"] = ViewState["partial"].ToString() + Toltips.Text;
                    //HyperLink3.ForeColor = System.Drawing.Color.FromName("Gray");
                    // hyp1.Visible = true;
                }
                if (dr["ocaption"].ToString() == "shipmentdelayed")
                {
                    HyperLink2.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    HyperLink2.ToolTip = "Remark :" + dr["Remarks"].ToString();
                }
                if (dr["ocaption"].ToString() == "partiallyreceived")
                {
                    //angerpartiallyShip.Attributes["bubbletooltip"] = Toltips.Text;
                    HyperLink3.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    //LinkButton4.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    ViewState["partialR"] = Toltips.Text;
                    angerpartiallyShip.Attributes["bubbletooltip"] = Toltips.Text;
                    //HyperLink3.ForeColor = System.Drawing.Color.FromName("Gray");
                }
                if (dr["ocaption"].ToString() == "received")
                {
                    LinkButton4.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    //LinkButton4.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    angerrecved.Attributes["bubbletooltip"] = ViewState["partialR"].ToString() + Toltips.Text;
                    angerpartiallyShip.Attributes["bubbletooltip"] = "";
                    angerpartiallyShip.Attributes.Clear();
                    HyperLink3.ForeColor = System.Drawing.Color.FromName("Gray");
                }
            }
        }
        string querycat = "select id,sstatus from orderstatus_master where isactive=1 and ocaption in('partiallyreceived','received')";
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
    // Bind Repeater with all product details 
    private void bindreapeater()
    {
        //string query = "select pod.*,vpm.*,p.pname,cat.categoryname,sub.scatname,u.u_code  from product_master p,category c,subcategory sc,vendor_product_master vpm,Unit_master U,purchase_order po,purchase_order_details pod,product_master pr,category cat,subcategory sub where vpm.UID=U.UID and vpm.pid=p.pid and p.pcat=c.categoryid and p.scid=sc.scid and p.pactive=1  and vpm.pid=pod.pid and pod.poid=po.poid and pod.pid=pr.pid and vpm.catid=cat.categoryid and vpm.scid=sub.scid and pod.uid=u.uid and vpm.vid=po.vid and po.poid=" + ViewState["purchaseid"].ToString() + " and pod.status>=4";
        string query = "select p.Barcode,p.DP,p.MRP,p.pcode,p.pid,p.pname,u.u_code,Expirybased=isnull(p.Expirybased,0),POD.QTY,POD.UnitPrice,ShowTax=POD.TaxName+' '+Cast(POD.Taxrate as varchar)+' %' ,TaxHead=POD.TaxName,POD.Taxrate,TaxAmount=POD.UnitPrice*POD.taxRate/100  from product_master p,vendor_product_master vpm,Unit_master U,purchase_order po,purchase_order_details pod,product_master pr where   vpm.pid=p.pid and p.pactive=1  and vpm.pid=pod.pid and pod.poid=po.poid and pod.pid=pr.pid   and pod.uid=u.uid and vpm.vid=po.vid and po.poid=" + ViewState["purchaseid"].ToString() + " ";
        dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            StateGrid.Visible = true;
            StateGrid.DataSource = dt;
            StateGrid.DataBind();
            // Session["Data"] = dt;
        }
    }
    // Bind All warehouse information and show in ship to 
    private void bindwarehouseinfo()
    {
        int warehouseid = Convert.ToInt32(objdut.GetScalar("select TransferTo from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "").ToString());
        if (warehouseid > 0)
        {
            string queryhouse = @"select w.brid,w.brname,w.contactperson,address=w.braddress+', '+ci.cityname+', '+s.statename+', '+w.pincode,
                                  ci.cityname,s.statename,w.emailid,w.mobileno from branch_master w inner join city ci on w.distid=ci.ctid inner join
                                  state s on w.sid=s.sid where brid=" + warehouseid + " and w.franchisee=2 ";
            DataTable dt = objdut.GetDataTable(queryhouse);
            if (dt.Rows.Count > 0)
            {
                ddwarehouse.SelectedValue = dt.Rows[0]["brid"].ToString();
                lblwareHaddress.Text = dt.Rows[0]["address"].ToString();
                lblwareemail.Text = dt.Rows[0]["emailid"].ToString();
                lblwarename.Text = dt.Rows[0]["contactperson"].ToString();
                lblwaremobile.Text = dt.Rows[0]["mobileno"].ToString();
            }
        }
    }
    // Bind Vendor 
    private void bindvendor()
    {
        string query = "select  vid,vname from vendor_master order by vname";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddvendor.DataSource = dt;
            ddvendor.DataTextField = "vname";
            ddvendor.DataValueField = "vid";
            ddvendor.DataBind();
            ddvendor.Items.Insert(0, "-- Select Vendor --");
        }
    }
    //Bind vendor Information
    private void bindvendorinfo(int vid)
    {
        string query = @"select v.vid,v.vname,v.contactperson,address=v.oaddress+', '+ci.cityname+', '+s.statename+', '+v.opincode,ci.cityname,s.statename,v.oemail,v.omobile from vendor_master v inner join city ci on v.octid=ci.ctid inner join state s on v.osid=s.sid
                         where v.vid=" + vid + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddvendor.SelectedValue = dt.Rows[0]["vid"].ToString();
            ddvendor.Enabled = false;
            string cformquery = "select cform from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "";
            bool a = Convert.ToBoolean(objdut.GetScalar("select cform from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "").ToString());
            if (a == true)
            {
                cform.Checked = true;
            }
            else
            {
                cform.Checked = false;
            }
            lblVCperson.Text = dt.Rows[0]["contactperson"].ToString();
            lblCmobile.Text = dt.Rows[0]["omobile"].ToString();
            lblvendoremail.Text = dt.Rows[0]["oemail"].ToString();
            lblVaddress.Text = dt.Rows[0]["address"].ToString();
        }
    }
    // Bind Company Details 
    protected void bindCompanydetails()
    {
        //string comdts = " select * from company_setting";
        //DataTable dtcom = objdut.GetDataTable(comdts);
        //if (dtcom.Rows.Count > 0)
        //{
        //    conpanylogo.ImageUrl = dtcom.Rows[0]["com_logo"].ToString();
        //    lblcompanyaddress.Text = dtcom.Rows[0]["com_name"].ToString() + ", " + dtcom.Rows[0]["com_address"].ToString();
        //    txtbillingaddress.Text = dtcom.Rows[0]["com_name"].ToString() + ", " + dtcom.Rows[0]["com_address"].ToString();
        //}
    }
    protected void tickall_CheckedChanged(object sender, EventArgs e)
    {
        CheckBox chk = (CheckBox)sender;
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            CheckBox check = (CheckBox)ri.FindControl("check");
            if (chk.Checked == true)
                check.Checked = true;
            else
                check.Checked = false;
        }
    }
    protected string Getno()
    {
        ++i;
        return i.ToString();
    }
    protected void txtsameQty_TextChanged(object sender, EventArgs e)
    {
        TextBox txtQTY = (TextBox)sender;
    }
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        btnsubmit.Enabled = false;
        if (grdNewRECEIVED.Rows.Count <= 0)
        {
            lblMsg.Text = "Select atleast one product for receive!";
            lblMsg1.Text = "Select atleast one product for receive!";
            btnsubmit.Enabled = true;
            return;
        }
        if (ddlstatus.SelectedIndex == 0)
        {
            lblMsg.Text = "Select PO Status !!";
            lblMsg1.Text = "Select PO Status !!";
            btnsubmit.Enabled = true;
            ddlstatus.Focus();
            return;
        }
        if (txtAWB.Text == "")
        {
            lblMsg.Text = "Enter Remarks!!";
            lblMsg1.Text = "Enter Remarks!!";
            btnsubmit.Enabled = true;
            txtAWB.Focus();
            return;
        }
        if (txtvendorinvoiceno.Text == "")
        {
            lblMsg.Text = "Enter PO Receipt No.!!";
            lblMsg1.Text = "Enter PO Receipt No.!!";
            btnsubmit.Enabled = true;
            txtvendorinvoiceno.Focus();
            return;
        }
        savedetails();
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    private string xmlBuildGRID()
    {
        string XMLD = "";
        XmlDocument xmldoc = new XmlDocument();
        XmlElement RootNode = xmldoc.CreateElement("Purchase");
        xmldoc.AppendChild(RootNode);
        foreach (GridViewRow ri in grdNewRECEIVED.Rows)
        {
            Label lblreceivedqty = (Label)ri.FindControl("lblreceivedqty");
            if (Convert.ToInt32(lblreceivedqty.Text) > 0)
            {
                noofproduct = noofproduct + 1;
                Label lblpid = (Label)ri.FindControl("lblpid");
                Label lblvendorcost = (Label)ri.FindControl("lblUnitRate");
                Label lblUID = (Label)ri.FindControl("lblUID");
                Label lblUnitType = (Label)ri.FindControl("lblUnitType");
                Label lblBATCHNO = (Label)ri.FindControl("lblBATCHNO");
                Label lblEXPCost = (Label)ri.FindControl("lblEXPCost");
                Label lblExpiryDate = (Label)ri.FindControl("lblExpiryDate");
                Label lblManufacturerDate = (Label)ri.FindControl("lblManufacturerDate");
                Label lblBARCODE = (Label)ri.FindControl("lblBARCODE");
           
                Label lblpname = (Label)ri.FindControl("lblpname");
                Label lblMRP = (Label)ri.FindControl("lblMRP");
                Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
                Label lbltaxHead = (Label)ri.FindControl("lbltaxHead");
                XmlElement childNode = xmldoc.CreateElement("Order");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblpname.Text);
                childNode.SetAttribute("UnitPrice", lblvendorcost.Text);
                childNode.SetAttribute("ExpendCost", "0");
                childNode.SetAttribute("BARCODE", lblBARCODE.Text);
                childNode.SetAttribute("BARCODE_Image_URL","");
                if (lblExpiryDate.Text == "N/A")
                {
                    childNode.SetAttribute("ExpiryDate", "01-01-1900");
                    childNode.SetAttribute("ManufacturerDate", "01-01-1900");
                }
                else
                {
                    childNode.SetAttribute("ExpiryDate", dateformat(lblExpiryDate.Text).ToString());
                    childNode.SetAttribute("ManufacturerDate", dateformat(lblManufacturerDate.Text).ToString());
                }
                // childNode.SetAttribute("ExpiryDate", dateformat(lblExpiryDate.Text).ToString());
                childNode.SetAttribute("LotID", lblBATCHNO.Text);
                childNode.SetAttribute("MRP", lblMRP.Text);
                childNode.SetAttribute("UID", "1");
                childNode.SetAttribute("UnitType", "Piece");
                childNode.SetAttribute("Qty", lblreceivedqty.Text);
                childNode.SetAttribute("pStatus", "1");
                childNode.SetAttribute("TaxHead", lbltaxHead.Text);
                childNode.SetAttribute("TaxRate", String.Format("{0:f}", lbltaxrate.Text));
                RootNode.AppendChild(childNode);
            }
        }
        XMLD = xmldoc.OuterXml;
        return XMLD;
    }
   
    protected void savedetails()
    {
        if (!checkval())
            return;
        else
        {
            string xmldocument = xmlBuildGRID();
            try
            {
                if (xmldocument != "")
                {
                    string spName = "Usp_RemainingProductOrderdetails";
                    SqlParameter[] parram = new SqlParameter[26];
                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "INSERT";
                    parram[1] = new SqlParameter("@VID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddvendor.SelectedValue);
                    parram[2] = new SqlParameter("@Remark", SqlDbType.VarChar, 4000);
                    parram[2].Value = txtremark.Text;
                    parram[3] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[3].Value = noofproduct;
                    parram[4] = new SqlParameter("@Terms", SqlDbType.VarChar, 4000);
                    parram[4].Value = txtTerms.Text;
                    parram[5] = new SqlParameter("@requisitioner", SqlDbType.VarChar, 500);
                    parram[5].Value = "";
                    parram[6] = new SqlParameter("@cForm", SqlDbType.Int);
                    if (cform.Checked == true)
                    {
                        parram[6].Value = 1;
                    }
                    else
                    {
                        parram[6].Value = 0;
                    }                    
                    parram[7] = new SqlParameter("@FOB", SqlDbType.Int);
                    parram[7].Value = 1;
                    parram[8] = new SqlParameter("@POName", SqlDbType.VarChar, 500);
                    parram[8].Value = "";
                    parram[9] = new SqlParameter("@Orderno", SqlDbType.VarChar, 100);
                    parram[9].Value = txtOrderno.Text;
                    parram[10] = new SqlParameter("@PODate", SqlDbType.DateTime);
                    if (txtrequiredby.Text == "")
                    {
                        parram[10].Value = "01/01/1990";
                    }
                    else
                    {
                        parram[10].Value = dateformat(txtrequiredby.Text);
                    }
                    parram[11] = new SqlParameter("@TransferTo", SqlDbType.BigInt);
                    parram[11].Value = Convert.ToInt64(ddwarehouse.SelectedValue);
                    parram[12] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[12].Direction = ParameterDirection.Output;
                    parram[13] = new SqlParameter("@ProductXML", SqlDbType.NVarChar, 80000);
                    parram[13].Value = xmldocument;
                    parram[14] = new SqlParameter("@generatedby", SqlDbType.BigInt);
                    parram[14].Value = Convert.ToInt64(Session["UserID"].ToString());
                    parram[15] = new SqlParameter("@POAmount", SqlDbType.Money);
                    parram[15].Value = Convert.ToDouble(lblSubT.Text);
                    parram[16] = new SqlParameter("@TaxID", SqlDbType.Int);
                    parram[16].Value = 0;
                   
                    parram[17] = new SqlParameter("@TotalNet", SqlDbType.Money);
                    parram[17].Value = Convert.ToDouble(lbltotalnet.Text);
                    parram[18] = new SqlParameter("@HandlingAmount", SqlDbType.Money);
                    parram[18].Value = Convert.ToDouble(lblhandling.Text);                   

                    parram[19] = new SqlParameter("@GrantAmount", SqlDbType.Money);
                    parram[19].Value = Convert.ToDouble(lblGT.Text);
                    parram[20] = new SqlParameter("@poid", SqlDbType.BigInt);
                    parram[20].Value = Convert.ToInt64(ViewState["purchaseid"].ToString());
                    parram[21] = new SqlParameter("@postatus", SqlDbType.Int);
                    parram[21].Value = Convert.ToInt32(ddlstatus.SelectedValue);
                    parram[22] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 50);
                    parram[22].Value = Request.UserHostAddress.ToString();
                    parram[23] = new SqlParameter("@remarks", SqlDbType.VarChar, 4000);
                    parram[23].Value = txtAWB.Text;
                    parram[24] = new SqlParameter("@handlingCharge", SqlDbType.Money);
                    parram[24].Value = Convert.ToDecimal(lblhandling.Text);
                    parram[25] = new SqlParameter("@VendorInvoiceNo", SqlDbType.VarChar, 100);
                    parram[25].Value = txtvendorinvoiceno.Text;
                    int Result =  objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg1.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Successfully Generated PO Receiving Note !!";
                        lblMsg1.Text = "Successfully Generated PO Receiving Note !!";
                        bindstatus();
                    }
                }
            }
            catch (Exception ex)
            {
                btnsubmit.Enabled = true;
                lblMsg.Text = ex.Message;
            }
        }
    }
    private bool checkval()
    {
        btnsubmit.Enabled = true;
        lblMsg.ForeColor = System.Drawing.Color.Red;
        if (txtOrderno.Text == "")
        {
            lblMsg.Text = "Enter Order No. !";
            Label1.Text = "Enter Order No. !";
            txtOrderno.Focus();
            return false;
        }
        if (ddvendor.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Vendor !";
            ddvendor.Focus();
            return false;
        }
        if (ddwarehouse.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Warehouse !";
            Label1.Text = "Select Warehouse !";
            ddwarehouse.Focus();
            return false;
        }
        lblMsg.ForeColor = System.Drawing.Color.Green;
        btnsubmit.Enabled = false;
        return true;
    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("CreateSO.aspx");
    }
    private void bindgridview()
    {
        if (Session["Data"] == null)
        {
            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("PCODE", typeof(string));
            dt.Columns.Add("BATCHNO", typeof(string));
            dt.Columns.Add("BARCODE", typeof(string));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("MRP", typeof(decimal));
            dt.Columns.Add("FP", typeof(decimal));
            dt.Columns.Add("ExpiryDate", typeof(string));
            dt.Columns.Add("ManufacturerDate", typeof(string));
            dt.Columns.Add("Qty", typeof(Int32));
            dt.Columns.Add("TaxRate", typeof(decimal));
            dt.Columns.Add("TaxHead", typeof(string));
            dt.Columns.Add("TaxAmount", typeof(decimal));
            dt.Columns.Add("NetAmount", typeof(decimal));
            dt.Columns.Add("pid", typeof(Int64));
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
                    if (Convert.ToInt32(dt.Rows[j]["pid"].ToString()) == Convert.ToInt32(ViewState["pid"].ToString()))
                    {
                        countpCout = 1;
                    }
                    if (countpCout == 0)
                    { }
                    else
                    {
                        grdNewRECEIVED.Visible = true;
                        Label1.Text = "Product already added!!";
                        return;
                    }
                }
            }
        }
        // Calculation For Expe. Rate 
        int countp = 0;
        DataRow newrow = dt.NewRow();
        rowcount = rowcount + 1;
        newrow[0] = rowcount;
        if (txtbarcode.Text.ToUpper().Trim() != "")
        {
            newrow["PCODE"] = lblpanrlpcode.Text.ToUpper().Trim();
            newrow["BARCODE"] = txtbarcode.Text.ToUpper().Trim();
        }
        else
        {
            newrow["PCODE"] = lblpanrlpcode.Text;
            newrow["BARCODE"] = lblpanrlpcode.Text.ToUpper().Trim();
        }
        newrow["pname"] = lblpanelpname.Text;
        newrow["MRP"] = mrp.Text;
        newrow["FP"] = POPSpCost.Text;
        newrow["ExpiryDate"] = datepickerED.Value;
        newrow["ManufacturerDate"] = datepickerMD.Value;
        newrow["TaxRate"] = taxrt.Text;
        newrow["TaxHead"] = taxhead.Text;
        newrow["TaxAmount"] = taxamt.Text;
        newrow["NetAmount"] = POPSpCost.Text;
        newrow["Qty"] = txtAvailableQty.Text;
        newrow["BATCHNO"] = txbatchno.Text;
        newrow["pid"] = ViewState["pid"].ToString();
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
                newRow.BgColor = "#CCCCCC";
        }
        if (grdNewRECEIVED.Rows.Count > 0)
        {
            FIELDSET1.Visible = true;
            showDetails();
            grdNewRECEIVED.Visible = true;
            Table2.Visible = true;
        }
    }
    protected void ddvendor_SelectedIndexChanged(object sender, EventArgs e)
    {
        adamountm = 0; adamountp = 0; amountdiscount = 0; amounttax = 0;
        tblStateGrid.Visible = false;
        if (ddvendor.SelectedIndex > 0)
        {
            // Session.Remove("Data");
            DataTable dtvendorInfo = objdut.GetDataTable("select v.contactPerson,v.oAddress,v.cMobile,v.oEmail,v.oPincode,s.statename,c.Cityname from vendor_master v,state s,city c where v.oCTID=c.CTID and v.oSID=s.SID and v.vid=" + ddvendor.SelectedValue + "");
            if (dtvendorInfo.Rows.Count > 0)
            {
                lblVCperson.Text = dtvendorInfo.Rows[0]["contactPerson"].ToString();
                lblCmobile.Text = dtvendorInfo.Rows[0]["cMobile"].ToString();
                lblVaddress.Text = dtvendorInfo.Rows[0]["statename"].ToString() + "," + dtvendorInfo.Rows[0]["Cityname"].ToString() + "-" + dtvendorInfo.Rows[0]["oPincode"].ToString() + "," + dtvendorInfo.Rows[0]["oAddress"].ToString();
                lblvendoremail.Text = dtvendorInfo.Rows[0]["oEmail"].ToString();
            }
            StateGrid.DataSource = null;
            StateGrid.DataBind();
            //bindgridview();
        }
        else
        {
            lblVCperson.Text = "N/A";
            lblCmobile.Text = "N/A";
            lblVaddress.Text = "N/A";
            lblvendoremail.Text = "N/A";
        }
    }
    protected void ddwarehouse_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddwarehouse.SelectedIndex > 0)
        {
            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.storeName,w.ContactPerson,w.Address,w.Email,w.mobile,w.pincode,s.statename,c.Cityname from WareHouse_Master w,state s,city c where w.CTID=c.CTID and w.SID=s.SID and w.WHID=" + ddwarehouse.SelectedValue + "");
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblwarename.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblwaremobile.Text = dtwarehouseInfo.Rows[0]["mobile"].ToString();
                lblwareHaddress.Text = dtwarehouseInfo.Rows[0]["statename"].ToString() + "," + dtwarehouseInfo.Rows[0]["Cityname"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString() + "," + dtwarehouseInfo.Rows[0]["Address"].ToString();
                lblwareemail.Text = dtwarehouseInfo.Rows[0]["Email"].ToString();
            }
        }
        else
        {
            lblwarename.Text = "N/A";
            lblwaremobile.Text = "N/A";
            lblwareHaddress.Text = "N/A";
            lblwareemail.Text = "N/A";
        }
    }
    protected void imageUpdate_Click(object sender, ImageClickEventArgs e)
    {
        trmodalpopup.Visible = true;
        ImageButton btndetails = sender as ImageButton;
        RepeaterItem rIndex = (RepeaterItem)btndetails.NamingContainer;
        btndetails.Enabled = false;
        int indexITEM = rIndex.ItemIndex;
        //HtmlTableRow newRow = StateGrid.Items[indexITEM].FindControl("row") as HtmlTableRow;
        //if (newRow != null)
        //    newRow.BgColor = "red";
        Label lblproductname = (Label)rIndex.FindControl("lblproductname");
        Label lblpcode = (Label)rIndex.FindControl("lblpcode");
        Label lblbarcode = (Label)rIndex.FindControl("lblbarcode");
        Label lblMRP = (Label)rIndex.FindControl("lblMRP");
        Label lblpid = (Label)rIndex.FindControl("lblpid");
        Label lblFP = (Label)rIndex.FindControl("lblVCost");
        Label lbltaxhead = (Label)rIndex.FindControl("lbltaxHead");
        Label lbltaxrate = (Label)rIndex.FindControl("lbltaxrate");
        Label lbltaxamount = (Label)rIndex.FindControl("lblTaxAmount");
        TextBox txtPOqty = (TextBox)rIndex.FindControl("txtPOqty");
        TextBox lblreceivedQTY = (TextBox)rIndex.FindControl("lblREQTY");
        LBLPOqty.Text = (Convert.ToInt32(txtPOqty.Text) - Convert.ToInt32(lblreceivedQTY.Text)).ToString();
        mrp.Text = lblMRP.Text;
        txtAvailableQty.Text = LBLPOqty.Text;
        taxhead.Text = lbltaxhead.Text.Trim();
        taxamt.Text = lbltaxamount.Text;
        taxrt.Text = lbltaxrate.Text;
        lblpanelpname.Text = lblproductname.Text.Trim();
        lblpanrlpcode.Text = lblpcode.Text.Trim();
        txtbarcode.Text = lblbarcode.Text;
        POPSpCost.Text = lblFP.Text.Trim();
        ViewState["pid"] = lblpid.Text;
        txtbarcode.Focus();
        txtAvailableQty.Focus();
        trmodalpopup.Visible = true;
        this.ModalPopupExtender1.Show();
    }
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
    }
    int totalpoqty = 0;
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            int qty = 0;
            HtmlAnchor anchadd = (HtmlAnchor)e.Item.FindControl("anchadd");
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            //CheckBox chkbxstatus = (CheckBox)e.Item.FindControl("chkbxstatus");
            ImageButton imageUpdate = (ImageButton)e.Item.FindControl("imageUpdate");
            int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(POD.Qty),0) from Purchase_Order PO, Purchase_Order_Details POD where POD.POID=PO.POID and PO.poid=" + ViewState["purchaseid"] + " and POD.pid=" + lblpid.Text + ""));
            int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(Qty),0) from re_de_note PD, re_de_note_Details PDN where PDN.RE_DE_ID=PD.RE_DE_ID and PD.poid=" + ViewState["purchaseid"] + " and PDN.pid=" + lblpid.Text + ""));
            qty = q1 - q2;
            if (qty <= 0)
            {
                imageUpdate.Enabled = false;
                imageUpdate.ImageUrl = "~/images/ALRdisp.png";
            }
            else
            {
                imageUpdate.ImageUrl = "~/images/Dispatched.png";
            }
            TextBox lblREQTY = (TextBox)e.Item.FindControl("lblREQTY");
            TextBox txtPOqty = (TextBox)e.Item.FindControl("txtPOqty");
            lblREQTY.Text = q2.ToString();
            Label lbltotaovencost = (Label)e.Item.FindControl("lbltotaovencost");
            Label lblVCost = (Label)e.Item.FindControl("lblVCost");
            decimal totalvendorcost = Convert.ToDecimal(lblVCost.Text) * Convert.ToDecimal(txtPOqty.Text);
            lbltotaovencost.Text = string.Format("{0:f}", totalvendorcost);
            totalpoqty = totalpoqty + Convert.ToInt32(txtPOqty.Text);
            ViewState["totalqty"] = totalpoqty.ToString();
        }
    }
    protected void txtdiscount_TextChanged(object sender, EventArgs e)
    {
        showtable();
    }
    protected void showtable()
    {
        string query = "select p.* from purchase_order p where  p.poid=" + ViewState["purchaseid"].ToString() + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            txtremark.Text = dt.Rows[0]["Remark"].ToString();
            txtTerms.Text = dt.Rows[0]["Terms"].ToString();
            int stateIDforVendor = Convert.ToInt32(objdut.GetScalar("select oSID from vendor_master where vid=" + ddvendor.SelectedValue + "").ToString());
            int stateIDforWare = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + ddwarehouse.SelectedValue + "").ToString());
            ddvendor.Enabled = false;
            ddwarehouse.Enabled = false;
        }
        Decimal totalmrp = 0;
        totalhandling = 0;
        totaltaxamount = 0;
        foreach (GridViewRow ri in grdNewRECEIVED.Rows)
        {
            Label lblreceivedqty = (Label)ri.FindControl("lblreceivedqty");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblUnitRate = (Label)ri.FindControl("lblUnitRate");
            Label lblPTCIDG = (Label)ri.FindControl("lblPTCIDG");
            Label lblCOMOIDG = (Label)ri.FindControl("lblCOMOIDG");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            //if(lbltaxrate.Text=
            totalmrp = totalmrp + (Convert.ToDecimal(lblUnitRate.Text) * Convert.ToDecimal(lblreceivedqty.Text));
            totaltaxamount = totaltaxamount + ((Convert.ToDecimal(lblUnitRate.Text) * Convert.ToDecimal(lblreceivedqty.Text)) * (Convert.ToDecimal(lbltaxrate.Text) / 100));
        }
        lblSubT.Text = totalmrp.ToString();

        lblTax.Text = String.Format("{0:f}", totaltaxamount);
        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) ).ToString();
        lblGT.Text = String.Format("{0:f}", (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) + Convert.ToDecimal(lblhandling.Text) ));
    }
    protected void lblhandling_TextChanged(object sender, EventArgs e)
    {
        if (lblhandling.Text == "")
        {
            lblhandling.Text = "0";
        }
        double d;
        if (!double.TryParse(lblhandling.Text, out d))
        {
            lblhandling.Text = "0";
            lblMsg.Text = "Enter numeric value for shipping & other charges";
            return;
        }
        showtable();
    }
    protected void UpdateUExpCost(int TotaoReceivedQTY)
    {
        foreach (GridViewRow ro in grdNewRECEIVED.Rows)
        {
            Label lblEXPCost = (Label)ro.FindControl("lblEXPCost");
            if (Convert.ToDouble(lblhandling.Text.Trim()) > 0)
            {
                lblEXPCost.Text = string.Format("{0:f}", (Convert.ToDouble(lblhandling.Text.Trim()) / TotaoReceivedQTY));
            }
        }
    }
    protected void grdNewRECEIVED_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            DataTable dt = (DataTable)Session["Data"];
            string SNo = e.CommandArgument.ToString();
            GridViewRow gvr = (GridViewRow)(((Button)e.CommandSource).NamingContainer);
            int RowIndex = gvr.RowIndex;
            Label lblpcodeGrid = (Label)grdNewRECEIVED.Rows[RowIndex].FindControl("lblpcode");
            foreach (RepeaterItem ri in StateGrid.Items)
            {
                Label lblpcode = (Label)ri.FindControl("lblpcode");
                if (lblpcode.Text.Trim() == lblpcodeGrid.Text.Trim())
                {
                    HtmlTableRow newRow = ri.FindControl("row") as HtmlTableRow;
                    if (newRow != null)
                        newRow.BgColor = "#FFFFFF";
                }
            }
            dt.Rows[i].Delete();
            dt.AcceptChanges();
            grdNewRECEIVED.DataSource = Session["Data"];
            grdNewRECEIVED.DataBind();
            if (grdNewRECEIVED.Rows.Count > 0)
            {
                grdNewRECEIVED.Visible = true;
            }
            else
            {
                //Session.Remove("Data");
                grdNewRECEIVED.Visible = false;
            }
            bindreapeater();
            bindgridview();
        }
    }
    protected void grdNewRECEIVED_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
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
            Label lblUnitRate = (Label)e.Row.FindControl("lblUnitRate");
            Label lbltaxAmountG = (Label)e.Row.FindControl("lbltaxAmountG");
            Label lbltotalAmount = (Label)e.Row.FindControl("lbltotalAmount");
            ImageButton imgbtn = (ImageButton)e.Row.FindControl("imgbtn");
            if (lblExpiryDate.Text == "01/01/1900")
            {
                lblExpiryDate.Visible = false;
                lblnaexpiry.Visible = true;
            }
            ReceivedQTY = ReceivedQTY + (Convert.ToInt32(lblreceivedqty.Text));
            int iscombo = Convert.ToInt16(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid='" + lblpid.Text + "'"));
            if (iscombo == 1)
            {
                GridView GridView2 = (GridView)e.Row.FindControl("GridView2");
                ComboTax = 0;
                ComboFPSum = 0;
                ComboTotalFPSum = 0;
                ComboTotalMargin = 0;

                string uu = "";
                int TOSID = OBJTOPO.GetSID(Convert.ToInt32(ddvendor.SelectedValue), "BRANCH");
                int FromSID = OBJTOPO.GetSID(Convert.ToInt32(ddwarehouse.SelectedValue), "BRANCH");
                if (TOSID == FromSID && cform.Checked == false)
                {
                    uu = "Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                else
                {
                    uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                DataTable dtCombo = objdut.GetDataTable(uu);
                if (dtCombo.Rows.Count > 0)
                {
                    GridView2.DataSource = dtCombo;
                    GridView2.DataBind();
                    GridView2.Visible = true;
                }
                lbltaxAmountG.Text = string.Format("{0:f}", ComboTax);
                lbltotalAmount.Text = string.Format("{0:f}", ComboFPSum);
                lbltotalAmount.Text = string.Format("{0:f}", Convert.ToDecimal(lblUnitRate.Text) * Convert.ToDecimal(lblreceivedqty.Text));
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
    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {
        if (POPSpCost.Text != "" && txtAvailableQty.Text != "")
        {
            if (Convert.ToInt32(txtAvailableQty.Text) <= 0)
            {
                trmodalpopup.Visible = true;
                this.ModalPopupExtender1.Show();
                txtAvailableQty.Focus();
                lblpanelmessage.Text = "Enter receive quantity !";
                return;
            }
            if (Convert.ToInt32(LBLPOqty.Text) < Convert.ToInt32(txtAvailableQty.Text))
            {
                trmodalpopup.Visible = true;
                this.ModalPopupExtender1.Show();
                txtAvailableQty.Focus();
                lblpanelmessage.Text = "Receive quantity can't greater than SO quantity !";
                return;
            }
            else
            {
                bindgridview();
            }
        }
    }
    protected void showDetails()
    {
        decimal totalmrp = 0;
        totalhandling = 0;
        totaltaxamount = 0;
        taxrate = 0;
        foreach (GridViewRow ri in grdNewRECEIVED.Rows)
        {
            Label lblreceivedqty = (Label)ri.FindControl("lblreceivedqty");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblFPG = (Label)ri.FindControl("lblUnitRate");
            Label showTaxType = (Label)ri.FindControl("showTaxType");
            Label lblTaxAmount = (Label)ri.FindControl("lbltaxAmountG");
            Label lbltotalAmount = (Label)ri.FindControl("lbltotalAmount");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lbltaxhead = (Label)ri.FindControl("lbltaxHead");
            Label lblpid = (Label)ri.FindControl("lblpid");
            lbltotalAmount.Text = string.Format("{0:f}", ((Convert.ToDecimal(lblTaxAmount.Text) + Convert.ToDecimal(lblFPG.Text)) * Convert.ToDecimal(lblreceivedqty.Text)));
            taxrate = taxrate + Convert.ToDecimal(lblreceivedqty.Text) * (Convert.ToDecimal(lblTaxAmount.Text));
            totalmrp = totalmrp + (Convert.ToDecimal(lblFPG.Text) * Convert.ToDecimal(lblreceivedqty.Text));
            // showTaxType.Text = lbltaxhead.Text.Trim() + " " + String.Format("{0:f}", Convert.ToDouble(lbltaxrate.Text)) + " %";
        }
        totaltaxamount = taxrate;
        lblTax.Text = String.Format("{0:f}", totaltaxamount);
        lblSubT.Text = string.Format("{0:f}", totalmrp);
        
        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) ).ToString();
        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
        lblGT.Text = String.Format("{0:f}", gtotal);
    }
 
    protected void txthandling_TextChanged(object sender, EventArgs e)
    {
    }
}