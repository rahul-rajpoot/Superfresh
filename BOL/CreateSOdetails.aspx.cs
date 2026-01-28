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

public partial class LOC_CreateSOdetails : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    int i = 0, noofproduct = 0;
    TOPOManagement OBJTOPO = new TOPOManagement();
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    decimal totalvendorcost = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0, amountdiscount = 0, amounttax = 0;
    int vendorid = 0;
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    string sendingmailid, sendingmailpass, sendinghost;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["LOGID"] != null)
        {
            int purchaseid = Convert.ToInt32(Request.QueryString[0].ToString());
            ViewState["purchaseid"] = purchaseid;
        }
        else
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {

            Session.Remove("Data");
            Session.Remove("Data2");

            bindvendor();
            bindwarehouse();
            if (ViewState["purchaseid"] != null)
            {
              //  txtOrderno.Text = objdut.GetScalar("select ponumber from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "").ToString();
                //txtrequiredby.Text = objdut.GetScalar("select podate=convert(varchar(20),podate,103) from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "").ToString();
                vendorid = Convert.ToInt32(objdut.GetScalar("SELECT VID FROM PURCHASE_ORDER WHERE POID=" + ViewState["purchaseid"].ToString() + "").ToString());

                bindvendorinfo(vendorid);

                bindwarehouseinfo();
                bindstatus();
                bindreapeater(ViewState["purchaseid"].ToString());
                
                bindReceivedDispatch(Convert.ToInt32(ViewState["purchaseid"].ToString()));
                //CheckOrderStatus(Convert.ToInt32(ViewState["purchaseid"].ToString()));
            }
            
            if (int.Parse(HFlastStatus.Value) >= 4)
            {
                //  lk1.Visible = true;

                cform.Enabled = false;


            }
            int s = Convert.ToInt32(objdut.GetScalar("select poStatus from Purchase_Order where poid=" + ViewState["purchaseid"].ToString() + ""));
            if (s == 0)
            {
                hypC1.Visible = false;
                
            }
            else
            { bttr.Visible = false; }
        }
    }
    /// Bind The Dispatched Or Reveived list And Visible 
    private void bindReceivedDispatch(int poid)
    {

        int qty = 0;

        int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(POD.Qty),0) from Purchase_Order PO, Purchase_Order_Details POD where POD.POID=PO.POID and PO.poid=" + poid + ""));

        int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(Qty),0) from re_de_note PD, re_de_note_Details PDN where PDN.RE_DE_ID=PD.RE_DE_ID and PD.poid=" + poid + ""));

        qty = q1 - q2;
        //Response.Write(qty.ToString());
        if (qty > 0)
        {

            hypC1.Visible = true;
         
            hypC1.NavigateUrl = "receiveVendorPO.aspx?id=" + poid;
        }
        else
        {

            hypC1.Visible = false;
        }

        // Bind Received Notes
        DataTable dtRec = objdut.GetDataTable("select RE_DE_ID from RE_de_Note where Note_type='PRN' and status=1 and  POID=" + poid + " order by re_de_id");
        if (dtRec.Rows.Count > 0)
        {
            datalistreceived.DataSource = dtRec;
            datalistreceived.DataBind();
        }
        else
        {
            datalistreceived.Visible = false;
        }
        

    }
    private void bindreapeater(string POID)
    {
        DataTable dtpdetails = objdut.GetDataTable("select po.cform, p.ptcid,TaxAmount=pod.UnitPrice*pod.TaxRate/100,TaxrateShow=pod.Taxname+' '+cast(pod.TaxRate as varchar)+ '%',TaxRate=pod.TaxRate,TaxHead=pod.Taxname ,u.U_code,pod.UID,po.poid,p.barcode,p.ptcid,p.commodity_id, DP=P.DP ,FP=pod.UnitPrice, totalmrp=(pod.UnitPrice+(pod.UnitPrice*pod.TaxRate/100))*pod.qty,p.pcode,MRP=POD.MRP,P.pid,P.pname,pod.QTy,po.transferto,po.transferfrom,po.VID,po.podate, po.cform,po.postatus,po.ponumber from purchase_order_details pod,purchase_order po,product_master p,Unit_master U  where pod.UID=U.Uid and pod.pid=p.pid and po.poid=pod.poid   and po.vid>0  and po.poid=" + POID + " and p.pActive=1 order by P.pname");
        if (dtpdetails.Rows.Count > 0)
        {

            StateGrid.DataSource = dtpdetails;
            StateGrid.DataBind();

        }
        dtpdetails = (DataTable)ViewState["pDATA"];
        // dtpdetails.Dispose();
        string Query = "select distinct PO.Remark,po.Terms,PO.handlingAmount,po.transferto,po.transferfrom,po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',isnull((select sum(red.qty) from purchase_order_details red where red.poid=po.poid),0) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid>0 and  po.transferfrom=b1.brid  AND po.VID=0 and po.poid=" + POID + "";
        DataTable dtPOdetails = objdut.GetDataTable(Query);
        if (dtPOdetails.Rows.Count > 0)
        {
            txtremark.Text = dtPOdetails.Rows[0]["Remark"].ToString();
            txtTerms.Text = dtPOdetails.Rows[0]["Terms"].ToString();
            txthandling.Text = string.Format("{0:f}", dtPOdetails.Rows[0]["handlingAmount"]);
            lblhandling.Text = string.Format("{0:f}", dtPOdetails.Rows[0]["handlingAmount"]);
            
            ddlMSP.SelectedValue = dtPOdetails.Rows[0]["transferto"].ToString();
            if (ddlMSP.SelectedIndex > 0)
            {
                DataTable dtTdata = getSellerData.GetStoreData(Convert.ToInt32(ddlMSP.SelectedValue), 3, 0);
                if (dtTdata.Rows.Count > 0)
                {
                    lblcontactCP.Text = dtTdata.Rows[0]["ContactPerson"].ToString();
                    lblmobileT.Text = dtTdata.Rows[0]["mobileno"].ToString();
                    lblCAddress.Text = dtTdata.Rows[0]["statename"].ToString() + "," + dtTdata.Rows[0]["Cityname"].ToString() + "-" + dtTdata.Rows[0]["Pincode"].ToString() + "," + dtTdata.Rows[0]["brAddress"].ToString();
                    
                }
                ddlMSP.Enabled = false;
                dtTdata.Dispose();
                
                
            }
            else
            {

                lblcontactCP.Text = "N/A";
                lblmobileT.Text = "N/A";
                lblCAddress.Text = "N/A";
                // lblwareemailT.Text = "N/A";
            }
           
        }
        showDetails();
    }
    protected void showDetails()
    {
        decimal totalmrp = 0;
        totalhandling = 0;
        int TransferStateId = 0;
        int TransToStateID = 0;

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

            decimal taxrate1 = 0;
            taxrate = taxrate + (Convert.ToDecimal(lblTaxAmount.Text) * Convert.ToDecimal(txtQTY.Text));
            totalmrp = totalmrp + (Convert.ToDecimal(lblPrice.Text) * Convert.ToDecimal(txtQTY.Text));
        }


        //}
        totaltaxamount = taxrate;
        lblSubT.Text = string.Format("{0:f}", totalmrp);
        lblTax.Text = String.Format("{0:f}", totaltaxamount);
        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text)).ToString();
        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
        lblGT.Text=string.Format("{0:f}", gtotal);
    }
    //Bind the Status(dropdown menu on upper right hand side) Who has the authrazition to do which thing
    private void bindstatus()
    {
        ViewState["partial"] = "";
        ViewState["send"] = "";
        ViewState["sendOld"] = "";
        ViewState["partialR"] = "";
        string Orderstatusgame = "";
        int countsend = 0;
        HFlastStatus.Value = "0";
        //_____________________________________________
        string ststus = "0";
        # region
        DataTable dtStatus = objdut.GetDataTable("Select * from Order_Status_history where poid=" + ViewState["purchaseid"].ToString() + " order by OSHID");
        if (dtStatus.Rows.Count >= 1)
        {
            ststus = "0";
            string ocaption = "";

            foreach (DataRow dr in dtStatus.Rows)
            {
                // Set Of Tooltips

                string Genearatedby = "";
                string Genearatedremark = "";
                //string Username = objdut.GetScalar("select Username from tbluser where UserID=" + dr["Updatedby"].ToString() + "").ToString();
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
                    lk1.Visible = true;
                }
                if (dr["ocaption"].ToString() == "partiallyshipped")
                {
                    Genearatedby = "Partiallyshipped by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " \n  ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    Genearatedby = "Shipped by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ")";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " \n  ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "partiallyreceived")
                {
                    Genearatedby = "Partiallyreceived by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " \n  ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "received")
                {
                    Genearatedby = "Received by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " \n ";
                    Toltips.Text = Genearatedby + Genearatedremark + "\n";
                    ddlOrderStatus.Enabled = false;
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
                    //  HyperLink1.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    if (countsend > 0)
                    {
                        angerSend.Attributes["bubbletooltip"] = ViewState["sendOld"].ToString() + ViewState["send"].ToString();
                    }
                    else
                    {
                        angerSend.Attributes["bubbletooltip"] = Toltips.Text;

                    }
                   
                    Orderstatusgame = "send";
                }
                if (dr["ocaption"].ToString() == "partiallyshipped")
                {
                    ViewState["partial"] = Toltips.Text;
                    // angerpartiallyShip.Attributes["bubbletooltip"] = ViewState["partial"].ToString() + Toltips.Text;
                    //HyperLink3.ToolTip = HyperLink3.ToolTip + Toltips.Text;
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
                    
                    ViewState["partialR"] = Toltips.Text;
                    //HyperLink3.ToolTip = HyperLink3.ToolTip + Toltips.Text;
                }
                if (dr["ocaption"].ToString() == "received")
                {
                    
                    //LinkButton4.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    angerrecved.Attributes["bubbletooltip"] = ViewState["partialR"].ToString() + Toltips.Text;
                    HyperLink3.ForeColor = System.Drawing.Color.FromName("Gray");
                  
                }
            }

        }
        # endregion

        dtStatus.Dispose();

     
        string querycat = "";
        //Orderstatusgame = objdut.GetScalar("select sstatus from orderStatus_master where id="+s+"").ToString();
        if (Orderstatusgame == "approved")
        {
          

            querycat = "select id,sstatus from orderstatus_master where isactive=1 and  Ocaption in ('send') and id not in (" + ststus + ")";
        }
        else if (Orderstatusgame == "send")
        {
            querycat = "select id,sstatus from orderstatus_master where isactive=1 and id  in ( select id from orderstatus_master where isactive=1 and Ocaption in ('shipped','shipmentdelayed')) and id not in (" + ststus + ")";
        }
        else
        {
            querycat = "select id,sstatus from orderstatus_master where isactive=1 and id  in ( select id from orderstatus_master where isactive=1 and Ocaption in ('approved','reject')) and id not in (" + ststus + ")";
        }

        //  string querycat = "select id,sstatus from orderstatus_master where isactive=1 and id not in (" + ststus + ") and id<>" + s + "";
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
        else
        {
            btnsubmit.Visible = false;
            ddlOrderStatus.Enabled = false;
        }
        catdt.Dispose();

        //int postatetushh = Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "").ToString());
        //if (postatetushh == 0)
        //{
        //    // ddlstatus.Items.Insert(0, "--- Select Status --- ");
        //    ddlOrderStatus.Items.Insert(1, "Edit");
        //}

        ddlOrderStatus.Items.Insert(0, "--- Select Status --- ");

        int POstatusCheck = Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where Poid=" + ViewState["purchaseid"].ToString() + ""));
        if (POstatusCheck != 0)
        {
            ddlOrderStatus.Enabled = false;
            cform.Enabled = false;
            // txtTerms.Enabled = false;
           
            //  ImageButton1.Enabled = false;
        }

        //===============================================



        string query = "select p.* from purchase_order p where  p.poid=" + ViewState["purchaseid"].ToString() + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
           

            lblhandling.Text = string.Format("{0:f}", dt.Rows[0]["HandlingAmount"]);

           
            txtremark.Text = dt.Rows[0]["Remark"].ToString();

            double subtotal = Convert.ToDouble(lblSubT.Text);
           
            totaltaxamount = (((Convert.ToDecimal(lblSubT.Text) ) * taxrate) / 100);
            lblTax.Text = String.Format("{0:f}", totaltaxamount);
            lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) ).ToString();



            txtTerms.Text = dt.Rows[0]["Terms"].ToString();
            
            
            if (Convert.ToBoolean(dt.Rows[0]["cForm"].ToString()) == true)
            {
                cform.Checked = true;
            }
            
        }
        dt.Dispose();


    }
    private void bindwarehouse()
    {
        string wareHs = "select brid, brname1=brname+'('+brcode+')' from branch_master where franchisee=2 and bractive=1 order by brname";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddlMSP.DataSource = dtware;
            ddlMSP.DataTextField = "brname1";
            ddlMSP.DataValueField = "brid";
            ddlMSP.DataBind();
            ddlMSP.Items.Insert(0, "-Ship To-");
        }
        ddlMSP.Dispose();
    }
         // Bind Vendor 
    private void bindvendor()
    {
        string query = "select  vid,vname from vendor_master where isActive=1 order by vname";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddTware.DataSource = dt;
            ddTware.DataTextField = "vname";
            ddTware.DataValueField = "vid";
            ddTware.DataBind();
            ddTware.Items.Insert(0, "-- Select Vendor --");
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
                                  state s on w.sid=s.sid where w.brid=" + warehouseid + " and w.franchisee=2 ";
            DataTable dt = objdut.GetDataTable(queryhouse);
            if (dt.Rows.Count > 0)
            {
                ddlMSP.SelectedValue = dt.Rows[0]["brid"].ToString();

                lblCAddress.Text = dt.Rows[0]["address"].ToString();
                //lbl.Text = dt.Rows[0]["emailid"].ToString();
                lblcontactCP.Text = dt.Rows[0]["contactperson"].ToString();
                lblmobileT.Text = dt.Rows[0]["mobileno"].ToString();
            }
        }
    }
    private void bindvendorinfo(int vid)
    {
        string query = @"select v.vid,v.vname,v.contactperson,address=v.oaddress+', '+ci.cityname+', '+s.statename+', '+v.opincode,ci.cityname,s.statename,v.oemail,v.omobile from vendor_master v inner join city ci on v.octid=ci.ctid inner join state s on v.osid=s.sid
        where v.vid=" + vid + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddTware.SelectedValue = dt.Rows[0]["vid"].ToString();
            ddTware.Enabled = false;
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
            lblCAddress.Text = dt.Rows[0]["address"].ToString();
            //lbl.Text = dt.Rows[0]["emailid"].ToString();
            lblcontactCP.Text = dt.Rows[0]["vname"].ToString();
           // lblmobileT.Text = dt.Rows[0]["omobile"].ToString();
            lblcontactFP.Text = dt.Rows[0]["contactperson"].ToString();
           // lblCmobile.Text = dt.Rows[0]["omobile"].ToString();
            lblmobileF.Text = dt.Rows[0]["omobile"].ToString();
            lblFAddress.Text = dt.Rows[0]["statename"].ToString();
        }
    }
    // Bind Company Details 

    protected void ddTware_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    protected void ddlMSP_SelectedIndexChanged(object sender, EventArgs e)
    {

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
    private string xmlBuild()
    {
        string XMLD = "";
        XmlDocument xmldoc = new XmlDocument();
        XmlElement RootNode = xmldoc.CreateElement("Purchase");
        xmldoc.AppendChild(RootNode);

        int stateIDforVendor = Convert.ToInt32(objdut.GetScalar("select oSID from vendor_master where vid=" + ddTware.SelectedValue + "").ToString());
        int stateIDforWare = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + ddlMSP.SelectedValue + "").ToString());


        foreach (RepeaterItem ri in StateGrid.Items)
        {


            TextBox lblQTY = (TextBox)ri.FindControl("txtquantity");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblunitid = (Label)ri.FindControl("lblunitid");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblPrice = (Label)ri.FindControl("lblPrice");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
            if (lblQTY.Text != "" && lblQTY.Text != "0")
            {
                XmlElement childNode = xmldoc.CreateElement("Order");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UnitPrice", lblPrice.Text);

                childNode.SetAttribute("Qty", lblQTY.Text);
                childNode.SetAttribute("UID", "1");
                childNode.SetAttribute("HC", "0");
                childNode.SetAttribute("TaxName", lbltaxhead.Text);
                childNode.SetAttribute("Taxrate", lbltaxrate.Text);
                RootNode.AppendChild(childNode);
            }
        }


        XMLD = xmldoc.OuterXml;
        return XMLD;

    }
    private bool checkval()
    {
        lblerror.ForeColor = System.Drawing.Color.Red;

        if (ddTware.SelectedIndex == 0)
        {
            lblerror.Text = "Select Supplier !";
            ddTware.Focus();
            return false;
        }
        if (ddlMSP.SelectedIndex == 0)
        {
            lblerror.Text = "Select Warehouse !";
            lblerror.Text = "Select Warehouse !";
            ddlMSP.Focus();
            return false;
        }

        if (txtremark.Text == "")
        {
            lblerror.Text = "Enter remark !";
            lblerror.Text = "Enter remark !";
            txtremark.Focus();
            return false;
        }
        if (txtTerms.Text == "")
        {
            lblerror.Text = "Enter Terms !";
            lblerror.Text = "Enter Terms !";
            txtTerms.Focus();
            return false;
        }
        if (ddlOrderStatus.SelectedIndex == 0)
        {
            lblerror.Text = "Select Order Status !";
            lblerror.Text = "Select Order Status !";
            ddlOrderStatus.Focus();
            return false;
        }
        lblerror.ForeColor = System.Drawing.Color.Green;
        return true;

    }
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        if (!checkval())
            return;
        else
        {
            string xmldocument = xmlBuild();
            try
            {
                HiddenField1.Value = "1";
                btnsubmit.Enabled = false;
                if (xmldocument != "")
                {
                    string spName = "Usp_ProductOrderdetails";
                    SqlParameter[] parram = new SqlParameter[28];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "UPDATE";

                    parram[1] = new SqlParameter("@VID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddTware.SelectedValue);

                    parram[2] = new SqlParameter("@Remark", SqlDbType.VarChar, 4000);
                    parram[2].Value = txtremark.Text;

                    parram[3] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[3].Value = noofproduct;

                    parram[4] = new SqlParameter("@Terms", SqlDbType.VarChar, 4000);
                    parram[4].Value = txtTerms.Text;

                    parram[5] = new SqlParameter("@requisitioner", SqlDbType.VarChar, 4000);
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
                    parram[9].Value = "";

                    parram[10] = new SqlParameter("@PODate", SqlDbType.DateTime);
                   
                        parram[10].Value = IndianTime.GetIndianTime().AddDays(7).ToString();

                    parram[11] = new SqlParameter("@TransferTo", SqlDbType.BigInt);
                    parram[11].Value = Convert.ToInt64(ddlMSP.SelectedValue);

                    parram[12] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[12].Direction = ParameterDirection.Output;

                    parram[13] = new SqlParameter("@ProductXML", SqlDbType.NVarChar, 800000);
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
                    parram[21].Value = Convert.ToInt32(ddlOrderStatus.SelectedValue);

                    parram[22] = new SqlParameter("@emailID", SqlDbType.VarChar, 100);
                    parram[22].Value = "";

                    parram[23] = new SqlParameter("@emailMatter", SqlDbType.NVarChar, 50000);
                    parram[23].Value = Literal1.Text;

                    parram[24] = new SqlParameter("@courierID", SqlDbType.Int);
                    parram[24].Value = 0;

                    parram[25] = new SqlParameter("@trackingNo", SqlDbType.VarChar, 80000);
                    parram[25].Value = "";


                    parram[26] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
                    parram[26].Value = Request.UserHostAddress;

                    parram[27] = new SqlParameter("@mailSent", SqlDbType.Int);
                  
                        parram[27].Value = 0;

                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblerror.ForeColor = System.Drawing.Color.Green;
                        lblerror.Text = "PO Update Successfully ";
                        int s = Convert.ToInt32(objdut.GetScalar("select poStatus from Purchase_Order where poid=" + ViewState["purchaseid"].ToString() + ""));
                        if (s == 0)
                        {
                            hypC1.Visible = false;
                        }
                        else
                        {
                            hypC1.Visible = true;
                        }

                    }
                }
            }
            catch (Exception ex)
            {
                HiddenField1.Value = "0";
                btnsubmit.Enabled = true;
                lblerror.Text = ex.Message;
            }
        }
    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void txtquantity_TextChanged(object sender, EventArgs e)
    {
        TextBox txtqty = (TextBox)sender;
        if (txtqty.Text != "")
        {
            showDetails();
        }
        else
        {
            txtqty.Text = "0";
            txtqty.Focus();
        }
    }
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label lblPrice = (Label)e.Item.FindControl("lblPrice");
            Label lbltaxrate = (Label)e.Item.FindControl("lbltaxrate");
            Label lbltaxhead = (Label)e.Item.FindControl("lbltaxhead");
            Label lbltaxAmount = (Label)e.Item.FindControl("lbltaxAmount");
            TextBox txtquantity = (TextBox)e.Item.FindControl("txtquantity");
            Label lbltotalAmount = (Label)e.Item.FindControl("lbltotalAmount");

            int iscombo = Convert.ToInt16(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + lblpid.Text + ""));
            if (iscombo == 1)
            {
                lbltaxhead.Text = "N/A";
                lbltaxrate.Text = "0.00";
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                ComboFPSum = 0;
                ComboTotalFPSum = 0;
                ComboTax = 0;
                ComboTotalMargin = 0;
                string uu = "";
                int TOSID = OBJTOPO.GetSID(Convert.ToInt16(ddlMSP.SelectedValue), "BRANCH");
                int FromSID = OBJTOPO.GetSID(Convert.ToInt16(ddlMSP.SelectedValue), "BRANCH");
                if (TOSID == FromSID && cform.Checked == false)
                {
                    uu = "Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                else
                {
                    uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }

                GridView GridView1 = (GridView)e.Item.FindControl("GridView1");
                dt = objdut.GetDataTable(uu);
                if (dt.Rows.Count > 0)
                {
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
                lblPrice.Text = string.Format("{0:f}", ComboFPSum);
                lbltaxAmount.Text = string.Format("{0:f}", ComboTax);
                lbltotalAmount.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(txtquantity.Text));
            }
        }
    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblTEWP = (Label)e.Row.FindControl("lblTEWP");
            Label lblGtaxAmount = (Label)e.Row.FindControl("lblGtaxAmount");
            Label lblquantityG = (Label)e.Row.FindControl("lblquantityG");
            Label Netamount = (Label)e.Row.FindControl("Netamount");
            //Label lblTEWP = (Label)e.Row.FindControl("lblTEWP");

            ComboTax = ComboTax + Convert.ToDecimal(lblGtaxAmount.Text) * Convert.ToDecimal(lblquantityG.Text);
            ComboFPSum = ComboFPSum + (Convert.ToDecimal(lblTEWP.Text) * Convert.ToDecimal(lblquantityG.Text));

            Netamount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblTEWP.Text) + Convert.ToDecimal(lblGtaxAmount.Text)) * Convert.ToDecimal(lblquantityG.Text));
            ComboTotalFPSum = ComboTotalFPSum + (Convert.ToDecimal(Netamount.Text));
        }
    }
}