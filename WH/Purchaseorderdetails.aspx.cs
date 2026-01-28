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

public partial class HO_PurchaseOrder : System.Web.UI.Page
{
    //___________________product List__________________________
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    //public static List<string> getproductList(string prefixText, int count, string contextKey,string catid,string subcatid)
    public static List<string> getproductList(string prefixText, int count, string contextKey)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select pm.pid,pm.pcode,(pm.Pname+' |(MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp',pm.pname from product_master pm,vendor_product_master sm where pm.pid=sm.pid and sm.active=1 and pm.pActive=1 and pm.pname like + '%' + @SearchText + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0" || contextKey != null)
                {
                    cmdText += " and sm.vid=@vid";
                    cmd.Parameters.AddWithValue("@vid", contextKey);
                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.mrp order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> productnames = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        //productnames.Add(sdr["pcode"].ToString());
                        productnames.Add(AjaxControlToolkit.AutoCompleteExtender.CreateAutoCompleteItem(sdr["pnamemrp"].ToString(), sdr["pid"].ToString()));
                    }
                }
                conn.Close();
                return productnames;
            }
        }

    }

    //____________________________________________________________

    //_________________webmethod_____________________

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> GetSKUNOList(string prefixText, int count, string contextKey)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.pcode+' || '+pm.pname+' || '+pm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,vendor_product_master  sm where pm.pid=sm.pid and sm.active=1 and pm.pActive=1 and pm.pcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {

                    cmdText += " and sm.vid=@vid";
                    cmd.Parameters.AddWithValue("@vid", contextKey);

                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.barcode,pm.mrp order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> customers = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        customers.Add(sdr["pnamemrp"].ToString());
                    }
                }
                conn.Close();
                return customers;
            }
        }
    }

    //_______________________________________________



    //_________________webmethod_____________________

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> GetBARCODEList(string prefixText, int count, string contextKey)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.barcode+' || '+pm.pname+' || '+pm.pcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,vendor_product_master sm where pm.pid=sm.pid and sm.active=1 and pm.pActive=1 and pm.barcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {

                    cmdText += " and sm.vid=@vid";
                    cmd.Parameters.AddWithValue("@vid", contextKey);

                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.barcode,pm.mrp   order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> customers = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        customers.Add(sdr["pnamemrp"].ToString());
                    }
                }
                conn.Close();
                return customers;
            }
        }
    }

    //_______________________________________________

    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    int i = 0, noofproduct = 0;
    
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    decimal totalvendorcost = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0, amountdiscount = 0, amounttax=0;
    int vendorid = 0;

    string sendingmailid, sendingmailpass, sendinghost;

    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["ADID"] != null)
        {
            int purchaseid = Convert.ToInt32(Request.QueryString[0].ToString());
            ViewState["purchaseid"] = purchaseid;
        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {

            Session.Remove("Data");
            Session.Remove("Data2");
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            bindvendor();
            bindwarehouse();
        
            if (ViewState["purchaseid"] != null)
            {
                txtOrderno.Text = objdut.GetScalar("select ponumber from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "").ToString();
                txtrequiredby.Text = objdut.GetScalar("select podate=convert(varchar(20),podate,103) from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "").ToString();
                vendorid = Convert.ToInt32(objdut.GetScalar("SELECT VID FROM PURCHASE_ORDER WHERE POID=" + ViewState["purchaseid"].ToString() + "").ToString());
     
                bindvendorinfo(vendorid);
               
                bindwarehouseinfo();   
                bindstatus();
                bindreapeater();
                showtable(1);
                bindReceivedDispatch(Convert.ToInt32(ViewState["purchaseid"].ToString()));
                CheckOrderStatus(Convert.ToInt32(ViewState["purchaseid"].ToString()));
            }
            bindCompanydetails();

            if (int.Parse(HFlastStatus.Value) >= 4)
            {                
                cform.Enabled = false;				 
				ddwarehouse.Enabled=false;			             
            }
			else
			{
			//hypC1.Visible = false;
			}


        }
        //ImageButton1.Enabled = true;

    }
    // Check Order Status if New
    protected void CheckOrderStatus(int POID)
    {
        int orderStatus = Convert.ToInt32(objdut.GetScalar("select POstatus from purchase_order where POID="+POID+"").ToString());
        if (orderStatus == 0)
        {
            tdAdd.Visible = true;          
        }
        else
        {
            tdAdd.Visible = false;
        }
    }

    /// Bind The Dispatched Or Reveived list And Visible 
    private void bindReceivedDispatch(int poid)
    {
		int qty = 0;		
		int q1 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(POD.Qty),0) from Purchase_Order PO, Purchase_Order_Details POD where POD.POID=PO.POID and PO.poid=" + poid +""));		
		int q2 = Convert.ToInt32(objdut.GetScalar("select isnull(sum(Qty),0) from re_de_note PD, re_de_note_Details PDN where PDN.RE_DE_ID=PD.RE_DE_ID and PD.poid=" + poid +""));        
		qty = q1-q2;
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
    // Bind data Warehouse
    private void bindwarehouse()
    {
        string wareHs = "select brid, brname1=brname+'('+brcode+')' from branch_master where franchisee=2 and bractive=1 order by brname";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddwarehouse.DataSource = dtware;
            ddwarehouse.DataTextField = "brname1";
            ddwarehouse.DataValueField = "brid";
            ddwarehouse.DataBind();
            ddwarehouse.Items.Insert(0, "-Ship To-");
        }
        dtware.Dispose();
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
                    
                    Toltips.Text = Genearatedby  + Genearatedremark + "\n";
                    if(countsend==0)
                    {
                         ViewState["sendOld"]=Toltips.Text;
                    }
                    else if (countsend >0)
                    {
                        Genearatedby = "* Email sent by " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + "), " + dr["Remarks"].ToString() + " ";

                        Toltips.Text = Genearatedby + "\n";
                        ViewState["send"] = ViewState["send"].ToString()+ Toltips.Text;
                    }
                    countsend = countsend + 1;
                    lk1.Visible = true;
                }
                if (dr["ocaption"].ToString() == "partiallyshipped")
                {
                    Genearatedby = "Partiallyshipped by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ") ";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " \n  ";
                    Toltips.Text = Genearatedby  + Genearatedremark + "\n";
                }
                if (dr["ocaption"].ToString() == "shipped")
                {
                    Genearatedby = "Shipped by : " + Username + " (" + string.Format("{0:dd/MM/yyyy}", dr["Updateddate"]) + ")";
                    Genearatedremark = "\n" + dr["Remarks"].ToString() + " \n  ";
                    Toltips.Text = Genearatedby  + Genearatedremark + "\n";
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
                    Toltips.Text = Genearatedby  + Genearatedremark + "\n";
                    ddlstatus.Enabled = false;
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
                        angerSend.Attributes["bubbletooltip"] =ViewState["sendOld"].ToString()+ ViewState["send"].ToString() ;
                    }
                    else
                    {
                        angerSend.Attributes["bubbletooltip"] =  Toltips.Text;
 
                    }
                    sendMail.Visible = true;
                    sendSMS.Visible = true;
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
                    //HyperLink3.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    angerpartiallyShip.Attributes["bubbletooltip"] = ViewState["partialR"].ToString()+ Toltips.Text;
                    ViewState["partialR"] = Toltips.Text;
                    //HyperLink3.ToolTip = HyperLink3.ToolTip + Toltips.Text;
                }
                if (dr["ocaption"].ToString() == "received")
                {
                    LinkButton4.ForeColor = System.Drawing.Color.FromName("#389Bc5");
                    //LinkButton4.ToolTip = "Remark :" + dr["Remarks"].ToString();
                    angerrecved.Attributes["bubbletooltip"] = ViewState["partialR"].ToString() + Toltips.Text;
                    HyperLink3.ForeColor = System.Drawing.Color.FromName("Gray");
                    angerpartiallyShip.Attributes.Clear();
                }
            }

        }
        # endregion 

        dtStatus.Dispose();

        int s = Convert.ToInt32(objdut.GetScalar("select poStatus from Purchase_Order where poid=" + ViewState["purchaseid"].ToString() + ""));
        string querycat="";
        if (Orderstatusgame == "approved")
        {
            querycat = "select id,sstatus from orderstatus_master where isactive=1 and id  in ( select id from orderstatus_master where isactive=1 and Ocaption in ('send')) and id not in (" + ststus + ")";
        }
        else if (Orderstatusgame == "send")
        {
            querycat = "select id,sstatus from orderstatus_master where isactive=1 and id  in ( select id from orderstatus_master where isactive=1 and Ocaption in ('shipped','shipmentdelayed')) and id not in (" + ststus + ")";
        }
        else
        {
            querycat = "select id,sstatus from orderstatus_master where isactive=1 and id  in ( select id from orderstatus_master where isactive=1 and Ocaption in ('approved','reject')) and id not in (" + ststus + ")";
        }      
        DataTable catdt = objdut.GetDataTable(querycat);
        if (catdt.Rows.Count > 0)
        {
            ddlstatus.DataSource = catdt;
            ddlstatus.DataTextField = "sstatus";
            ddlstatus.DataValueField = "id";
            ddlstatus.DataBind();
        }
        else
        {
            btnsubmit.Visible = false;
            ddlstatus.Enabled = false;
        }
        catdt.Dispose();

        int postatetushh = Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "").ToString());
        if (postatetushh == 0)
        {
            ddlstatus.Items.Insert(1, "Edit");
        }
       
            ddlstatus.Items.Insert(0, "--- Select Status --- ");
       
        int POstatusCheck = Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where Poid=" + ViewState["purchaseid"].ToString() + ""));
        if (POstatusCheck != 0)
        {           
            cform.Enabled = false;
            txtrequiredby.Enabled = false;
        }

        //===============================================



        string query = "select p.* from purchase_order p where  p.poid=" + ViewState["purchaseid"].ToString() + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {     
            if (Convert.ToBoolean(dt.Rows[0]["cForm"].ToString()) == true)
            {
                cform.Checked = true;
            }
            if (Convert.ToInt32(dt.Rows[0]["POstatus"].ToString()) >= 3)
            {
                sendMail.Visible = true;
                sendSMS.Visible = true;
            }
        }
        dt.Dispose();
      

    }
    // Bind Repeater with all product details 
    private void bindreapeater()
    {
        DataTable dt2 = new DataTable();
        if (Session["Data"] == null)
        {
            dt2.Columns.Add("SNo", typeof(Int32));
            dt2.Columns.Add("categoryname", typeof(string));
            dt2.Columns.Add("scatname", typeof(string));
            dt2.Columns.Add("pname", typeof(string));
            dt2.Columns.Add("vendorcost", typeof(decimal));
            dt2.Columns.Add("UnitPrice", typeof(decimal));
            dt2.Columns.Add("commission", typeof(decimal));
            dt2.Columns.Add("handlingcharge", typeof(decimal));
            dt2.Columns.Add("U_Code", typeof(string));
            dt2.Columns.Add("UID", typeof(string));
            dt2.Columns.Add("Qty", typeof(string));
            dt2.Columns.Add("TotalHandling", typeof(decimal));
            dt2.Columns.Add("TotalVcost", typeof(decimal));
            dt2.Columns.Add("pid", typeof(Int64));
            dt2.Columns.Add("Status", typeof(Int32));
            dt2.Columns.Add("poStatus", typeof(Int32));
            dt2.Columns.Add("TAXHEAD", typeof(string));
            dt2.Columns.Add("RATE", typeof(decimal));
            dt2.Columns.Add("taxAmount", typeof(decimal));
            dt2.Columns.Add("totalMRP", typeof(decimal));
            Session["Data"] = dt2;
        }

        int countp = 0;
        int rowcount = dt2.Rows.Count;

        string query = "select distinct   pod.*,vpm.vendorcost,vpm.commission,vpm.handlingcharge,p.pname,u.u_code,po.postatus,taxAmount=pod.unitprice*pod.taxrate/100,totalMRP=(POD.UnitPrice+ POD.UnitPrice*POD.taxrate/100)*POD.QTY  from product_master p,vendor_product_master vpm,Unit_master U,purchase_order po,purchase_order_details pod,product_master pr  where   vpm.pid=p.pid   and p.pactive=1  and vpm.pid=pod.pid and pod.poid=po.poid and pod.pid=pr.pid   and pod.uid=u.uid and vpm.vid=po.vid and po.poid=" + ViewState["purchaseid"].ToString() + "";
        dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {

            foreach (DataRow row in dt.Rows)
            {
                if (rowcount == 0)
                {

                    DataRow newrow = dt2.NewRow();
                    rowcount = rowcount + 1;
                    newrow["SNo"] = rowcount;
                    newrow["pname"] = row["pname"];
                    newrow["vendorcost"] = row["vendorcost"];
                    newrow["UnitPrice"] = row["UnitPrice"];
                    newrow["commission"] = row["commission"];
                    newrow["handlingcharge"] = row["handlingcharge"];
                    newrow["UID"] = row["UID"];
                    newrow["U_Code"] = row["U_Code"];
                    newrow["QTY"] = row["QTY"];
                    newrow["handlingcharge"] = row["handlingcharge"];
                    newrow["pid"] = row["pid"];
                    newrow["TAXHEAD"] = row["Taxname"];
                    newrow["RATE"] = row["taxrate"];
                    newrow["taxAmount"] = row["taxAmount"];
                    newrow["totalMRP"] = row["totalMRP"];
                    dt2.Rows.Add(newrow);
                    dt2.AcceptChanges();

                    Session["Data"] = dt2;
                    StateGrid.DataSource = dt2;
                    StateGrid.DataBind();
                    //}
                }
                else
                {
                    DataRow newrow = dt2.NewRow();
                    rowcount = rowcount + 1;
                    newrow["SNo"] = rowcount;
                    newrow["pname"] = row["pname"];
                    newrow["vendorcost"] = row["vendorcost"];
                    newrow["UnitPrice"] = row["UnitPrice"];
                    newrow["commission"] = row["commission"];
                    newrow["handlingcharge"] = row["handlingcharge"];
                    newrow["UID"] = row["UID"];
                    newrow["U_Code"] = row["U_Code"];
                    newrow["QTY"] = row["QTY"];
                    newrow["handlingcharge"] = row["handlingcharge"];
                    newrow["pid"] = row["pid"];
                    newrow["TAXHEAD"] = row["Taxname"];
                    newrow["RATE"] = row["taxrate"];
                    newrow["taxAmount"] = row["taxAmount"];
                    newrow["totalMRP"] = row["totalMRP"];
                    dt2.Rows.Add(newrow);
                    dt2.AcceptChanges();

                    Session["Data"] = dt2;
                    StateGrid.DataSource = dt2;
                    StateGrid.DataBind();
                }
            }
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
        string query = "select  vid,vname from vendor_master where isActive=1 order by vname";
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
        string comdts = " select * from company_setting";
        DataTable dtcom = objdut.GetDataTable(comdts);
        if (dtcom.Rows.Count > 0)
        {
            conpanylogo.ImageUrl = dtcom.Rows[0]["com_logo"].ToString();
            lblcompanyaddress.Text = dtcom.Rows[0]["com_name"].ToString() + "<br/> " + dtcom.Rows[0]["com_address"].ToString() + "<br/>GSTIN: " + dtcom.Rows[0]["com_tinno"].ToString(); ;
            txtbillingaddress.Text = dtcom.Rows[0]["com_name"].ToString() + "<br/> " + dtcom.Rows[0]["com_address"].ToString() + "<br/>GSTIN: " + dtcom.Rows[0]["com_tinno"].ToString(); ;
        }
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
        if (StateGrid.Items.Count < 0)
        {
            lblMsg.Text = "Enter atleast one product !";
            lblMsg1.Text = "Enter atleast one product !";
            bindstatus();
            return;
        }
        if (ddlstatus.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Purchase Order Status !!";
            lblMsg1.Text = "Select Purchase Order Status !!";
            bindstatus();
            ddlstatus.Focus();
            return;
        }
        if (ddlstatus.SelectedValue=="0")
        {
            lblMsg.Text = "Select Purchase Order Status !!";
            lblMsg1.Text = "Select Purchase Order Status !!";
            bindstatus();
            ddlstatus.Focus();
            return;
        }
        if (txtAWB.Text == "")
        {
            lblMsg.Text = "Enter Remarks !!";
            lblMsg1.Text = "Enter Remarks !!";
            bindstatus();
            ddlstatus.Focus();
            return;
        }       
      
        if (ddlstatus.SelectedItem.Text == "Edit")
        {
            savedetailsEdit("Edit");
        }
        else if (ddlstatus.SelectedValue == "1")
        {
            savedetails("INSERT");
        }
        else
        {
            savedetails("UPDATE");
        }
    }

    protected void savedetailsEdit(string queryType)
    {
        //prepareMail("0");
        if (!checkval())
            return;
        else
        {
            string xmldocument = xmlBuild();
            try
            {
                if (xmldocument != "")
                {
                    string spName = "Usp_ProductOrderdetails_Edit";
                    SqlParameter[] parram = new SqlParameter[28];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = queryType;

                    parram[1] = new SqlParameter("@VID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddvendor.SelectedValue);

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

                    parram[13] = new SqlParameter("@ProductXML", SqlDbType.NVarChar, 800000);
                    parram[13].Value = xmldocument;

                    parram[14] = new SqlParameter("@generatedby", SqlDbType.BigInt);
                    parram[14].Value = Convert.ToInt64(Session["ADID"].ToString());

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
                    parram[21].Value = 0;

                    parram[22] = new SqlParameter("@emailID", SqlDbType.VarChar, 100);
                    parram[22].Value = lblvendoremail.Text;

                    parram[23] = new SqlParameter("@emailMatter", SqlDbType.NVarChar, 50000);
                    parram[23].Value = Literal1.Text;

                    parram[24] = new SqlParameter("@courierID", SqlDbType.Int);
                    parram[24].Value = 0;

                    parram[25] = new SqlParameter("@trackingNo", SqlDbType.VarChar, 80000);
                    parram[25].Value = txtAWB.Text;


                    parram[26] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
                    parram[26].Value = Request.UserHostAddress;

                    parram[27] = new SqlParameter("@mailSent", SqlDbType.Int);
                    if (ddlstatus.Text.Contains("email"))
                        parram[27].Value = 1;
                    else
                        parram[27].Value = 0;

                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "You have successfully edited PO status!!";
                        
                        bindstatus();
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = ex.Message;
            }
        }
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void savedetails(string queryType)
    {
        //prepareMail("0");
        if (!checkval())
            return;
        else
        {

            string xmldocument = xmlBuild();
            try
            {
                if (xmldocument != "")
                {
                    string spName = "Usp_ProductOrderdetails";
                    SqlParameter[] parram = new SqlParameter[28];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = queryType;

                    parram[1] = new SqlParameter("@VID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddvendor.SelectedValue);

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

                    parram[13] = new SqlParameter("@ProductXML", SqlDbType.NVarChar, 800000);
                    parram[13].Value = xmldocument;

                    parram[14] = new SqlParameter("@generatedby", SqlDbType.BigInt);
                    parram[14].Value = Convert.ToInt64(Session["ADID"].ToString());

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

                    parram[22] = new SqlParameter("@emailID", SqlDbType.VarChar,100);
                    parram[22].Value = lblvendoremail.Text;

                    parram[23] = new SqlParameter("@emailMatter", SqlDbType.NVarChar, 50000);
                    parram[23].Value = Literal1.Text;

                    parram[24] = new SqlParameter("@courierID", SqlDbType.Int);
                    parram[24].Value = 0;

                    parram[25] = new SqlParameter("@trackingNo", SqlDbType.VarChar, 80000);
                    parram[25].Value = txtAWB.Text;


                    parram[26] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
                    parram[26].Value = Request.UserHostAddress;

                    parram[27] = new SqlParameter("@mailSent", SqlDbType.Int);
                    if (ddlstatus.Text.Contains("email"))
                        parram[27].Value = 1;
                    else
                        parram[27].Value = 0;

                    int Result =  objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                            lblMsg.ForeColor = System.Drawing.Color.Green;
                            lblMsg.Text = "You have successfully updated PO status!!";
                            lblMsg1.ForeColor = System.Drawing.Color.Green;
                            lblMsg1.Text = "You have successfully updated PO status!!";             
                        bindstatus();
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
            lblMsg.Text = "Select Ware House !";
            Label1.Text = "Select Ware House !";
            ddwarehouse.Focus();
            return false;
        }

        if (txtremark.Text == "")
        {
            lblMsg.Text = "Enter remark !";
            Label1.Text = "Enter remark !";
            txtremark.Focus();
            return false;
        }
        if (txtTerms.Text == "")
        {
            lblMsg.Text = "Enter Terms !";
            Label1.Text = "Enter Terms !";
            txtTerms.Focus();
            return false;
        }
        lblMsg.ForeColor = System.Drawing.Color.Green;
        return true;

    }
    private string xmlBuild()
    {
        string XMLD = "";
        XmlDocument xmldoc = new XmlDocument();
        XmlElement RootNode = xmldoc.CreateElement("Purchase");
        xmldoc.AppendChild(RootNode);
        decimal taxrate1 = 0;
        int stateIDforVendor = Convert.ToInt32(objdut.GetScalar("select oSID from vendor_master where vid=" + ddvendor.SelectedValue + "").ToString());
        int stateIDforWare = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + ddwarehouse.SelectedValue + "").ToString());

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            noofproduct = noofproduct + 1;
            Label lbltaxHead = (Label)ri.FindControl("lbltaxHead");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            TextBox lblQTY = (TextBox)ri.FindControl("lblQTY");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblunitid = (Label)ri.FindControl("lblunitid");
            Label lblVCost = (Label)ri.FindControl("lblVCost");
            Label lblHandCharge = (Label)ri.FindControl("lblHandCharge");
            if (lblQTY.Text != "" && lblQTY.Text != "0")
            {
                XmlElement childNode = xmldoc.CreateElement("Order");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UnitPrice", lblVCost.Text);

                childNode.SetAttribute("TaxName", lbltaxHead.Text);
                childNode.SetAttribute("Taxrate", lbltaxrate.Text);

                childNode.SetAttribute("Qty", lblQTY.Text);
                childNode.SetAttribute("UID", lblunitid.Text);
                childNode.SetAttribute("HC", "0");
                RootNode.AppendChild(childNode);
            }
        }
        XMLD = xmldoc.OuterXml;
        return XMLD;
    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("Purchaseorderlist.aspx");
    }
    private void bindgridview()
    {
        if (Session["Data"] == null)
        {
           dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("categoryname", typeof(string));
            dt.Columns.Add("scatname", typeof(string));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("vendorcost", typeof(decimal));
            dt.Columns.Add("UnitPrice", typeof(decimal));
            dt.Columns.Add("commission", typeof(decimal));
            dt.Columns.Add("handlingcharge", typeof(decimal));
            dt.Columns.Add("U_Code", typeof(string));
            dt.Columns.Add("UID", typeof(string));                      
            dt.Columns.Add("Qty", typeof(string));
            dt.Columns.Add("TotalHandling", typeof(decimal));
            dt.Columns.Add("TotalVcost", typeof(decimal));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("Status", typeof(Int32));
            dt.Columns.Add("poStatus", typeof(Int32));
            dt.Columns.Add("TAXHEAD", typeof(string));
            dt.Columns.Add("RATE", typeof(string));
            dt.Columns.Add("taxAmount", typeof(decimal));
            dt.Columns.Add("totalMRP", typeof(decimal));
            Session["Data"] = dt;
        }

        int stateIDforVendor = Convert.ToInt32(objdut.GetScalar("select oSID from vendor_master where vid=" + ddvendor.SelectedValue + "").ToString());
        int stateIDforWare = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + ddwarehouse.SelectedValue + "").ToString());
 
        dt = (DataTable)Session["Data"];
        int rowcount = dt.Rows.Count;

        int countp = 0;

        dt2 = dt;
        tblStateGrid.Visible = true;

        if (dt2.Rows.Count > 0)
        {
            for (int i = 0; i < dt2.Rows.Count; i++)
            {
                if (txtProductname.Text.Trim() == dt2.Rows[i]["pname"].ToString())
                {
                    countp = 1;
                }
            }
            if (countp == 0)
            {
                DataRow newrow = dt2.NewRow();
                rowcount = rowcount + 1;
                newrow["SNo"] = rowcount;
                newrow["pname"] = txtProductname.Text;
                newrow["vendorcost"] = txtVC.Text;
                newrow["UnitPrice"] = txtVC.Text; 
                newrow["commission"] ="0";
                newrow["handlingcharge"] = "0";
                newrow["UID"] = "1";
                newrow["U_Code"] = "Piece";
                newrow["QTY"] = txtsameQty.Text;

                Int64 pid = Convert.ToInt64(objdut.GetScalar("select pid from product_master where pcode='" + txtskuno.Text.Trim() + "'"));
                newrow["pid"] = pid;
                string TaxamountNrate = objdut.GetScalar("select dbo.UDF_getTaxAmountNRate(" + pid + "," + stateIDforVendor + "," + txtVC.Text + ")").ToString();
                if (TaxamountNrate != "0.00,0.00")
                {
                    string[] strrate = TaxamountNrate.Split(',');
                    taxrate = Convert.ToDecimal(strrate[1].ToString());
                }
                else
                {
                    taxrate = 0;
                }
                newrow["TAXHEAD"] ="";
                newrow["RATE"] = taxrate;
                newrow["taxAmount"] = "";
                newrow["totalMRP"] = "";
                dt2.Rows.Add(newrow);
                dt2.AcceptChanges();


                Session["Data"] = dt;
                StateGrid.DataSource = dt;
                StateGrid.DataBind();
            }
            else
            {
                Label1.Text = "Product is already added!";
            }

        }
        else
        {
            DataRow newrow = dt.NewRow();
            rowcount = rowcount + 1;
            newrow["SNo"] = rowcount;          
            newrow["pname"] =txtProductname.Text;
            newrow["vendorcost"] = txtVC.Text;
            newrow["UnitPrice"] = txtVC.Text;
            newrow["commission"] = "0";
            newrow["handlingcharge"] = "0";
            newrow["UID"] = "1";
            newrow["U_Code"] = "Piece";
            newrow["QTY"] = txtsameQty.Text;

            Int64 pid = Convert.ToInt64(objdut.GetScalar("select pid from product_master where pcode='" + txtskuno.Text.Trim() + "'"));
            newrow["pid"] = pid;
            string TaxamountNrate = objdut.GetScalar("select dbo.UDF_getTaxAmountNRate(" + pid + "," + stateIDforVendor + "," + txtVC.Text + ")").ToString();
            if (TaxamountNrate != "0.00")
            {
                string[] strrate = TaxamountNrate.Split(',');
                taxrate = Convert.ToDecimal(strrate[1].ToString());
            }
            else
            {
                taxrate = 0;
            }
            newrow["TAXHEAD"] = "";
            newrow["RATE"] = taxrate;
            newrow["taxAmount"] = "";
            newrow["totalMRP"] = "";
            dt.Rows.Add(newrow);
            dt.AcceptChanges();
            Session["Data"] = dt;
            StateGrid.DataSource = dt;
            StateGrid.DataBind();
        }
    }
   
    protected void ddvendor_SelectedIndexChanged(object sender, EventArgs e)
    {
        adamountm = 0; adamountp = 0; amountdiscount = 0; amounttax = 0;
        tblStateGrid.Visible = false;
        txtsameQty.Text = "0";
        if (ddvendor.SelectedIndex > 0)
        {
            Session.Remove("Data");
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
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            if (Convert.ToInt32(objdut.GetScalar("select POStatus from purchase_order where poid=" + ViewState["purchaseid"].ToString() + "").ToString()) == 0)
            {
                int i = int.Parse(e.CommandArgument.ToString());
                Label lbpid = (Label)StateGrid.Items[i].FindControl("lblpid");
                int jdelete = objdut.ExecuteSql("delete purchase_order_details where pid=" + lbpid.Text + " and poid=" + ViewState["purchaseid"].ToString() + "");

                DataTable dt = (DataTable)Session["Data"];
                dt.Rows[i].Delete();
                dt.AcceptChanges();
                Session["data"] = dt;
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
                    Session["Data"] = null;
                }
            }            
        }
        if (e.CommandName == "recalculate")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            CheckBox chk = (CheckBox)StateGrid.Items[i].FindControl("chkbxstatus");
            chk.Checked = true;
        }
        showtable(1);
    }
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lbltotaovencost = (Label)e.Item.FindControl("lbltotaovencost");
            TextBox lblQTY = (TextBox)e.Item.FindControl("lblQTY");
            Label lblVCost = (Label)e.Item.FindControl("lblVCost");
            HiddenField hfpoStatus=(HiddenField)e.Item.FindControl("hfpoStatus");
			HiddenField hfStatus=(HiddenField)e.Item.FindControl("hfStatus");
            ImageButton imgbtn = (ImageButton)e.Item.FindControl("imgbtn");
            int orderStatus = Convert.ToInt32(objdut.GetScalar("select POstatus from purchase_order where POID=" + ViewState["purchaseid"].ToString() + "").ToString());
            if (orderStatus == 0)
            {
                imgbtn.Enabled = true;
            }
            else
            {
                imgbtn.Enabled = false;
            }
            if (hfpoStatus.Value != "0")
            {
                if (ddlstatus.SelectedItem.Text == "Edit")
                {
                    lblQTY.Enabled = true;
                }
                else
                {
                    lblQTY.Enabled = false;
                }
            }
            else
            { 
            }
        }

    }    
    protected void prepareMail(string sen)
    {
        string vName = "", cPerson = "", email = "";
        string poNo = "0", podate = "", Qty = "0", gepodate = "";

        string query = "select * from Vendor_master where VID=" + ddvendor.SelectedValue + "";
        DataTable DtDet = objdut.GetDataTable(query);
        if (DtDet.Rows.Count > 0)
        {
            vName = DtDet.Rows[0]["vName"].ToString();
            cPerson = DtDet.Rows[0]["contactPerson"].ToString();
            email = DtDet.Rows[0]["oemail"].ToString();
        }
        //_________________________________________________
        query = "select * from Purchase_Order where POID=" + ViewState["purchaseid"].ToString() + "";
        DataTable DtPO = objdut.GetDataTable(query);
        if (DtPO.Rows.Count > 0)
        {
            poNo = DtPO.Rows[0]["PoNumber"].ToString();
            podate = DtPO.Rows[0]["PoDate"].ToString();
            gepodate = DtPO.Rows[0]["pogenerateddate"].ToString();
            Qty = DtPO.Rows[0]["Qty"].ToString();
        }

        //_______________________________________________________
        string maildetail = "select * from company_settings where caption in('Sender Email','Sender Email Password','Sender Email SMTP','Company Logo','CompanyName') order by comid";
        DataTable dt = objdut.GetDataTable(maildetail);
        if (dt.Rows.Count > 0)
        {
            sendingmailid = dt.Rows[2]["Default_value"].ToString();
            sendingmailpass = dt.Rows[4]["Default_value"].ToString();
            sendinghost = dt.Rows[3]["Default_value"].ToString();
            // com_email = dt.Rows[0]["com_email"].ToString();
        }
        StringBuilder sb = new StringBuilder();

        sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; font-size:0.7em;' width='100%'>");
        sb.Append("<tr>");
        sb.Append("<td colspan='5'>");
        sb.Append(" <img src=" + dt.Rows[1]["Default_value"].ToString() + " alt='Logo' /></td>");
        sb.Append("</tr>");

        sb.Append("<tr>");
        sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
        sb.Append("</td>");
        sb.Append("</tr>");

        sb.Append("<tr style = 'background-color:#016887;height:25px; width:90%'>");
        sb.Append("<td colspan='5' style = 'color:white; width: 30%; padding-left :15px;'> Dear " + vName + ", here is purchase order. Details are bellow ");
        sb.Append("</td></tr>");

        sb.Append("<tr>");
        sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
        sb.Append("</td>");
        sb.Append("</tr>");

        sb.Append("<tr style = 'background-color:#016887;height:25px; width:90%'>");
        sb.Append("<td colspan='2' style = 'color:white; width: 20%; border :none;' align = 'center'>Purchase Order No. :&nbsp;");
        sb.Append("</td>");


        sb.Append("<td style = 'color:white; width: 8%; border :none;' align = 'center'>" + poNo + "");
        sb.Append("</td>");


        sb.Append("<td colspan = '1' style = 'color:white; width: 42%; border :none;' align = 'Right'>Expected Date : &nbsp;" + podate + " ");
        sb.Append("</td>");
        sb.Append("<td colspan = '1' style = 'color:white; width: 42%; border :none;' align = 'Center'>PO Date : &nbsp;" + gepodate + "");
        sb.Append("</td>");
        sb.Append("</tr>");


        sb.Append("<tr>");
        sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
        sb.Append("</td>");
        sb.Append("</tr>");


        sb.Append("<tr>");
        sb.Append("<td colspan = '3' align = 'Left' style = 'height:20px; padding-left : 15px; color : #016887; background-color:#F0EDED'> <B> Company Details </B>");
        sb.Append("</td>");

        sb.Append("<td colspan = '2' align = 'Right' style = 'height:20px; padding-right : 65px; color : #016887; background-color:#F0EDED'><B> Shipping Address </B>");
        sb.Append("</td>");
        sb.Append("</tr>");

        sb.Append("<tr>");
        sb.Append("<td colspan = '3' align = 'Left' style = 'height:20px; padding-left : 15px; color : #016887; background-color:#F0EDED'>");
        sb.Append("</td>");

        sb.Append("<td colspan = '2' align = 'Right' style = 'height:20px; padding-right : 35px; color : #016887; background-color:#F0EDED'>");
        sb.Append("</td>");
        sb.Append("</tr>");

        DataTable dtaddress = objdut.GetDataTable("select * from company_setting");

        sb.Append("<tr>");
        sb.Append("<td colspan = '3' align = 'Left' style = 'height:20px; background-color:#F0EDED; color:#016887;'>");
        sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; color:#016887; font-size:0.9em;' width = '100%'>");
        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'> Name : </td><td style = 'padding-left : 15px'>" + dtaddress.Rows[0]["com_Name"] + "  ");
        sb.Append("</td> </tr>");
        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'> Address : </td><td style = 'padding-left : 15px'>" + dtaddress.Rows[0]["com_address"] + "   ");
        sb.Append("</td> </tr>");
        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'>  Email : </td><td style = 'padding-left : 15px'>" + dtaddress.Rows[0]["Com_Email"] + "   ");
        sb.Append("</td> </tr>");
        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'>     </td><td style = 'padding-left : 15px'>");
        sb.Append("</td> </tr>");
        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'>   </td><td style = 'padding-left : 15px'>");
        sb.Append("</td> </tr>");
        sb.Append("</table>");
        sb.Append("</td>");

        DataTable dtbranch = objdut.GetDataTable("select * from Branch_master where brid=(Select transferTo from purchase_order where poNumber='" + poNo + "')");

        sb.Append("<td colspan = '2' align = 'right' style = 'height:20px; background-color:#F0EDED; color:#016887;' width='50%'>");

        sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; color:#016887; font-size:0.9em;' width='100%'>");
        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'> Name : </td><td style = 'padding-left : 15px'>" + dtbranch.Rows[0]["brname"] + "  ");
        sb.Append("</td> </tr>");

        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'> Contact Person : </td><td style = 'padding-left : 15px'>" + dtbranch.Rows[0]["contactPerson"] + "   ");
        sb.Append("</td> </tr>");

        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'> Address : </td><td style = 'padding-left : 15px'>" + dtbranch.Rows[0]["braddress"] + "   ");
        sb.Append("</td> </tr>");
        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'>  Email : </td><td style = 'padding-left : 15px'>" + dtbranch.Rows[0]["EmailID"] + "   ");
        sb.Append("</td> </tr>");
        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'>     </td><td style = 'padding-left : 15px'>");
        sb.Append("</td> </tr>");
        sb.Append("<tr>");
        sb.Append("<td style = 'padding-left : 15px'>   </td><td style = 'padding-left : 15px'>");
        sb.Append("</td> </tr>");
        sb.Append("</table>");

        sb.Append("</td>");
        sb.Append("</tr>");
        sb.Append("<tr style = 'background-color:#F0EDED;height:30px; height : 30px; width:90%'>");
        sb.Append("<td colspan = '5'>");
        sb.Append("</td>");
        sb.Append("</tr>");

        DataTable dtGrid = objdut.GetDataTable("select pod.*,vpm.*,p.pname,cat.categoryname,sub.scatname,u.u_code,po.postatus  from product_master p,category c,subcategory sc,vendor_product_master vpm,Unit_master U,purchase_order po,purchase_order_details pod,product_master pr,category cat,subcategory sub where vpm.UID=U.UID and vpm.pid=p.pid and p.pcat=c.categoryid and p.scid=sc.scid and p.pactive=1  and vpm.pid=pod.pid and pod.poid=po.poid and pod.pid=pr.pid and vpm.catid=cat.categoryid and vpm.scid=sub.scid and pod.uid=u.uid and po.ponumber='" + poNo + "'");

        sb.Append("<tr style = 'background-color:#F0EDED;height:30px; height : 30px; width:90%'>");
        sb.Append("<td colspan = '5'>");

        sb.Append("<table width='100%' cellspacing='0' cellpadding='0' border = '1' style='font-family:Verdana; color:#016887; font-size:0.7em;'>");
        sb.Append("<tr>");
        sb.Append("<td width='50px'># </td><td width='150px'>Product Name</td> <td width='50px'>Price</td><td width='50px'>No Of Quantity</td><td width='50px'>Unit</td><td width='50px'>Total Price</td>");
        sb.Append("</tr>");
        int a = 1;
        double tcM = 0;
        foreach (DataRow dr in dtGrid.Rows)
        {

            tcM = Convert.ToDouble(dr["UnitPrice"]) * Convert.ToDouble(dr["Qty"]);
            sb.Append("<tr>");
            sb.Append("<td>" + a + "</td><td>" + dr["pname"] + "</td> <td>" + dr["UnitPrice"] + "</td><td>" + dr["Qty"] + "</td><td>" + dr["U_Code"] + "</td><td>" + tcM + "</td>");
            sb.Append("</tr>");
        }

        sb.Append("</table>");
        sb.Append("</td>");
        sb.Append("</tr>");

        sb.Append("<tr style = 'background-color:#F0EDED ;height:30px; width:90%'>");
        sb.Append("<td colspan = '5' style = 'color: #016887; width: 30%; padding-left :15px;'>Note: Post shipment, the delivery of your item(s) will take anywhere between 4 to 7 days depending on the location being served. ");
        sb.Append("</td>");

        sb.Append("<tr style = 'background-color:#F0EDED ;height:30px; width:90%'>");
        sb.Append("<td colspan = '5' style = 'color: #016887; width: 30%; padding-left :15px;'>");
        sb.Append("</td>");

        sb.Append("<tr style = 'background-color:#016887;height:30px; width:90%'>");
        sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>Sincerly");
        sb.Append("</td>");
        sb.Append("<tr style = 'background-color:#016887;height:30px;width:90%'>");
        sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>" + dt.Rows[0]["Default_value"].ToString() + "");
        sb.Append("</td>");
        sb.Append("</table>");

        //_______________________________________________________
        Literal1.Text = sb.ToString();

        if (lblvendoremail.Text != string.Empty && sen == "1")
        {

            lblMsg.Text = sendingmailid;

            MailMessage Email = new MailMessage(sendingmailid, lblvendoremail.Text);
            Email.IsBodyHtml = true;
            Email.Subject = "PO From Kavirr Retails with PO No-" + txtOrderno.Text;
            Email.Body = sb.ToString();
            Email.To.Add(lblvendoremail.Text);

            System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(sendingmailid, sendingmailpass);
            System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(sendinghost);

            mailClient.UseDefaultCredentials = false;

            mailClient.Credentials = mailAuthentication;
            mailClient.Send(Email);
            lblMsg.Text = "Email sent Successfully!!";
            lblMsg1.Text = "Email sent Successfully!!";
            lblMsg.ForeColor = System.Drawing.Color.Green;
            lblMsg1.ForeColor = System.Drawing.Color.Green;

            //________________ Change PO Status
        }
    }

    protected void sendMail_Click(object sender, ImageClickEventArgs e)
    {
        prepareMail("1");
        string spName = "Usp_ProductOrderdetails";
        SqlParameter[] parram = new SqlParameter[28];

        parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
        parram[0].Value = "SENDMAIL";

        parram[1] = new SqlParameter("@VID", SqlDbType.BigInt);
        parram[1].Value = Convert.ToInt64(ddvendor.SelectedValue);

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

        parram[13] = new SqlParameter("@ProductXML", SqlDbType.VarChar, 8000);
        parram[13].Value = "";

        parram[14] = new SqlParameter("@generatedby", SqlDbType.BigInt);
        parram[14].Value = Convert.ToInt64(Session["ADID"].ToString());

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
        parram[21].Value =0;

        parram[22] = new SqlParameter("@emailID", SqlDbType.VarChar, 100);
        parram[22].Value = lblvendoremail.Text;

        parram[23] = new SqlParameter("@emailMatter", SqlDbType.NVarChar, 50000);
        parram[23].Value = Literal1.Text;

        parram[24] = new SqlParameter("@courierID", SqlDbType.Int);
        parram[24].Value = 0;

        parram[25] = new SqlParameter("@trackingNo", SqlDbType.VarChar, 80000);
        parram[25].Value = txtAWB.Text;


        parram[26] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
        parram[26].Value = Request.UserHostAddress;

        parram[27] = new SqlParameter("@mailSent", SqlDbType.Int);
        if (ddlstatus.Text.Contains("email"))
            parram[27].Value = 1;
        else
            parram[27].Value = 0;

        int Result = objdut.ExecuteSqlSP(parram, spName);
        if (Result > 0)
        {
 
        }
        bindstatus();
    }
    protected void sendSMS_Click(object sender, ImageClickEventArgs e)
    {
        bindstatus();

    }
    protected void lblhandling_TextChanged(object sender, EventArgs e)
    {
        if(lblhandling.Text!="")
        bindstatus();
    }
   
    protected void ddlstatus_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlstatus.SelectedIndex > 0)
        {
            if (ddlstatus.SelectedItem.Text == "Edit")
            {
                foreach (RepeaterItem RI in StateGrid.Items)
                {
                    TextBox lblQTY = (TextBox)RI.FindControl("lblQTY");
                    ImageButton imgbtn = (ImageButton)RI.FindControl("imgbtn");
                    lblQTY.Enabled = true;
                }
            }
            else
            {
                foreach (RepeaterItem RI in StateGrid.Items)
                {
                    TextBox lblQTY = (TextBox)RI.FindControl("lblQTY");
                    ImageButton imgbtn = (ImageButton)RI.FindControl("imgbtn");
                    lblQTY.Enabled = false;
                }
            }
        }
    }

    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        if (ddvendor.SelectedIndex== 0)
        {
            ddvendor.Focus();
            Label1.Text = "Select Vendor !!";
            return;
        }
        if (ddwarehouse .SelectedIndex== 0)
        {
            ddwarehouse.Focus();
            Label1.Text = "Select Warehouse !!";
            return;
        }
        decimal VC = 0;
        if (!decimal.TryParse(txtVC.Text, out VC))
        {
            txtsameQty.Focus();
            Label1.Text = "Enter valid vendor rate!";
            return;
        }
        if (txtsameQty.Text == "")
        {
            txtsameQty.Focus();
            Label1.Text = "Enter the Product Quantity!!";
            return;
        }
        else
        {
            if (Convert.ToInt32(txtsameQty.Text) == 0)
            {
                txtsameQty.Focus();
                Label1.Text = "Enter the Product Quantity!!";
                return;
            }
            bindgridview();
            //showtable1();
            showtable(5);
            txtsameQty.Text = "0";
            txtskuno.Text = "";
            txtProductname.Text = "";
            txtbarcode.Text = "";
            txtVC.Text = "";
        }
    }
    protected void showtable(int i)
    {
        totalvendorcost = 0;
        totalhandling = 0;
        decimal totalmrp = 0;       
        ddvendor.Enabled = false;
        ddwarehouse.Enabled = false;
        taxrate = 0;

        foreach (RepeaterItem ri in StateGrid.Items)
        {

            TextBox lblQTY = (TextBox)ri.FindControl("lblQTY");
            Label lblHandCharge = (Label)ri.FindControl("lblHandCharge");
            Label lblVCost = (Label)ri.FindControl("lblVCost");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label showTaxType = (Label)ri.FindControl("showTaxType");
            Label lblTaxAmount = (Label)ri.FindControl("lblTaxAmount");
            Label lbltaxHead = (Label)ri.FindControl("lbltaxHead");
            Label lbltotaovencost = (Label)ri.FindControl("lbltotaovencost");
            totalmrp = totalmrp + (Convert.ToDecimal(lblVCost.Text) * Convert.ToDecimal(lblQTY.Text));
           // taxrate = taxrate + (Convert.ToDecimal(lblQTY.Text) * Convert.ToDecimal(lblTaxAmount.Text));

        }

        totaltaxamount = taxrate;
        lblSubT.Text = String.Format("{0:f}", totalmrp);
        lblTax.Text = string.Format("{0:f}", totaltaxamount);

        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text)).ToString();
        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
        lblGT.Text = String.Format("{0:f}", gtotal);        
    }   
}   