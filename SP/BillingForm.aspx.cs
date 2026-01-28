using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI.HtmlControls;
using Shopping;
using System.Web.SessionState;
using System.Configuration;

public partial class SP_BillingForm : System.Web.UI.Page
{
    //________________grahak member___________________________________




    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> grahakMember(string prefixText, int count)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select top 10 ml.regno,ml.loginid from member_login ml, member_master m where m.active=1 and ml.regno=m.regno and  ml.loginid like @SearchText + '%' order by ml.loginid";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);

                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> GmemberList = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        GmemberList.Add(sdr["loginid"].ToString());
                    }
                }
                conn.Close();
                return GmemberList;
            }
        }
    }

    //___________________product List__________________________

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod(EnableSession = true)]
    //public static List<string> getproductList(string prefixText, int count, string contextKey,string catid,string subcatid)
    public static List<string> getproductList(string prefixText, int count, string contextKey)
    {
        List<string> productnames = new List<string>();


        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                HttpSessionState Session = HttpContext.Current.Session;
                // string cmdText = "select pm.pid,(pm.pname) as pcode,(pm.pcode+' (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pname like '%'+ @SearchText + '%'";
                string cmdText = "select pm.pid,(pm.Pname+' || '+pm.pcode+' || '+L.barcode+' || MRP: @'+cast(L.Unitprice as varchar)) as 'pnamemrp' from product_master pm,BranchLotwise_inventory L where L.Pid=pm.pid and pm.pActive=1 and pm.units=0 and pm.pname like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                string UsrDealerID1 = Session["BFID"].ToString();

                if (UsrDealerID1 == null)
                {
                    cmdText += " and L.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", UsrDealerID1);
                }
                else
                {

                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,L.barcode,L.Unitprice having (sum(L.credit)-sum(L.debit))>0 order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        productnames.Add(AjaxControlToolkit.AutoCompleteExtender.CreateAutoCompleteItem(sdr["pnamemrp"].ToString(), sdr["pid"].ToString()));
                    }
                }
                conn.Close();

            }
        }
        return productnames;
    }


    //_________________webmethod_____________________

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> GetSKUNOList(string prefixText, int count, string contextKey)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            HttpSessionState Session = HttpContext.Current.Session;
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                // string cmdText = "select (p.pcode+' (MRP: '+cast(p.Mrp as varchar)+'/-)') as 'pcode' from product_master p join Store_Inventory_master s on p.pid=s.pid where p.pcode like @SearchText + '%'";
                string cmdText = "select pm.pid,(pm.pcode+' || '+pm.pname+' || '+L.barcode+' || MRP: @'+cast(L.UnitPrice as varchar)) as 'pnamemrp' from product_master pm , BranchLotwise_Inventory L where L.pid=pm.pid and pm.pActive=1 and pm.units=0 and pm.pcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                string UsrDealerID1 = Session["BFID"].ToString();

                if (UsrDealerID1 == null)
                {
                    cmdText += " and L.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", UsrDealerID1);
                }
                else
                {

                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,L.barcode,L.UnitPrice having (sum(L.credit)-sum(L.debit))>0 order by pm.pname";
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
            HttpSessionState Session = HttpContext.Current.Session;
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                // string cmdText = "select (p.pcode+' (MRP: '+cast(p.Mrp as varchar)+'/-)') as 'pcode' from product_master p join Store_Inventory_master s on p.pid=s.pid where p.pcode like @SearchText + '%'";
                string cmdText = "select pm.pid,L.BARCODE, (L.barcode+' || '+pm.pname+' || '+pm.pcode+' || MRP: @'+cast(L.UnitPrice as varchar)) as 'pnamemrp' from product_master pm,branchLotwise_inventory L where L.pid=pm.pid  and pm.pActive=1 and pm.units=0 and L.barcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                string UsrDealerID1 = Session["BFID"].ToString();

                if (UsrDealerID1 == null)
                {
                    cmdText += " and L.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", UsrDealerID1);
                }
                else
                {

                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,L.barcode,L.UnitPrice having (sum(L.credit)-sum(L.debit))>0 order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> customers = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        customers.Add(sdr["BARCODE"].ToString());
                    }
                }
                conn.Close();
                return customers;
            }
        }
    }

    DataUtility objDUT = new DataUtility();
    //DataUtility_Service objDUT = new DataUtility_Service();

    DataTable dt = null;
    SqlDataReader dr = null;
    double discount;
    Double TotalAmount = 0, varlbldPer = 0, varlblIT = 0;
    long totalquantity = 0, lngRegNo, lngIntroRegNo;
    DataTable dt1;
    string querytype = string.Empty;
    double totalbv = 0, totalamount;
    int roleID, intresult, intresult1, checkmop;
    IndianTime time = new IndianTime();
    decimal grdTotal = 0;
    decimal gTotal = 0, gdp = 0, gBV = 0;
    Double no_of_qty = 0, totalDiscount = 0, totalmrp = 0, totalme = 0, totbv = 0, totalcompdis = 0;
    string mop, DOP, referenceno, bankname, paneltype;
    List<Product> productList1 = new List<Product>();
    productSave objproductsave = new productSave();

    protected void Page_Load(object sender, EventArgs e)
    {

        string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRootProduct"];


        if (Session["BFID"] != null)
        {
            ViewState["BFID"] = Session["BFID"];
            Hf_Sessionval.Value = Convert.ToString(Session["BFID"]);
            hf_branch_SID.Value = objDUT.GetScalar("select sid from branch_master where brid=" + ViewState["BFID"] + "  ").ToString();
        }
        else
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {

            fillstate();
            FillDLLDate();
            if (Session["BFID"] != null)
            {
                ViewState["BFID"] = Session["BFID"];
            }

            hfcount.Value = "0";
            if (Session["Data"] != null)
            {
                Session.Remove("Data");
            }
            GridView1.DataSource = null;
            GridView1.DataBind();

            lblMsg.Text = "";

            ViewState["gTotal"] = 0;
            ViewState["gdp"] = 0;
            ViewState["gBV"] = 0;
            txtproductname.Text = "";


            //txtbv.Text = "";

            ViewState["pid"] = 0;

            fill_subcription_master();
            DropDownList1.SelectedIndex = 1;
            ViewState["mpoid"] = "0";
            if (Request.QueryString.Count > 0)
            {
                ViewState["mpoid"] = Request.QueryString[0].ToString();
                btreject.Visible = true;
                bindPendingOrder(Convert.ToInt64(Request.QueryString[0].ToString()));
            }
            else
            {
                btreject.Visible = false;
            }
            dt1 = new DataTable();
            dt1.Columns.Add("pid", typeof(int));
            dt1.Columns.Add("quantity", typeof(int));
            dt1.Columns.Add("totalquantity", typeof(int));
            dt1.Columns.Add("discountpercent", typeof(Decimal));
            int settinglimits = Convert.ToInt32(objDUT.GetScalar("select isnull(limits,0) from settings where caption='BillingOFF'"));
            if (settinglimits > 0)
            {
                //DateTime currentTime = DateTime.Now;
                //DateTime limitsTime = Convert.ToDateTime("select updateDate from settings where caption='UnderMaintenance'").AddMinutes(settinglimits);

                //var resumeMinutes = (limitsTime.Subtract(currentTime).TotalMinutes);
                //var resumeTime = DateTime.Now.AddMinutes(resumeMinutes);

                //string format = "MM dd HH:mm yyyy";


                //if (currentTime > limitsTime)
                //{
                //    int updated = objDUT.ExecuteSql("Update settings set limits=0 where caption='BillingOFF'");
                //    contentPane.Visible = false;
                //    divundermaintance.Visible = true;
                //}


                contentPane.Visible = false;
                divundermaintance.Visible = true;
            }
            int Offlinemode = Convert.ToInt32(objDUT.GetScalar("select  isnull(OfflineMode,0) from Branch_master where BRID=" + Session["BFID"] + ""));
            if (Offlinemode > 0)
            {

                contentPane.Visible = false;
                divundermaintance.Visible = false;
                lblOffLinemode.Visible = true;
                divundermaintance.Visible = true;
            }
            int OnlineStore = Convert.ToInt32(objDUT.GetScalar("select  isnull(Onlinestore,0) from Branch_master where BRID=" + Session["BFID"] + ""));
            if (OnlineStore!= 1)
            {
                int RechargeCondition = Convert.ToInt32(objDUT.GetScalar("select  [dbo].[UDF_AccountStatus](" + Convert.ToInt64(Session["BFID"]) + ")").ToString());
                if (RechargeCondition > 0)
                {

                   // contentPane.Visible = false;
                   // divundermaintance.Visible = false;
                   // lblOffLinemode.Visible = true;
                   // rechargediv.Visible = true;
                }
            }
            else
            {
                contentPane.Visible = false;
                divundermaintance.Visible = false;
                lblOffLinemode.Visible = true;
                divundermaintance.Visible = true;
            }
        }
       
    }
    protected void bindPendingOrder(Int64 mpoid)
    {
        DataTable dt;
        if (Session["Data"] == null)
        {
            dt = new DataTable();
            Session["i"] = 0;
            dt.Columns.Add("SNo", typeof(int));
            dt.Columns.Add("pcode", typeof(string));
            dt.Columns.Add("Pid", typeof(int));
            dt.Columns.Add("Pname", typeof(string));
            dt.Columns.Add("BV", typeof(decimal));

            dt.Columns.Add("dp", typeof(decimal));
            dt.Columns.Add("qty", typeof(decimal));
            dt.Columns.Add("totalBV", typeof(decimal));
            dt.Columns.Add("Amount", typeof(decimal));
            dt.Columns.Add("MRP", typeof(decimal));

            dt.Columns.Add("Unit", typeof(string));
            dt.Columns.Add("ME", typeof(decimal));
            dt.Columns.Add("Taxrate", typeof(decimal));
            dt.Columns.Add("Taxrateamt", typeof(decimal));
        }
        else
        {
            dt = (DataTable)Session["Data"];
        }
        DataTable pendingData = objDUT.GetDataTable("select m.sid,m.ctid,m.District,m.loginid,p.expenserate,p.pcode,p.pname,p.pid,p.bv,pod.Quantity,p.dp,p.mrp,Taxrateamt=isnull(pod.VAT,0),Taxrate=isnull(pod.Vatrate,0),pod.mid,po.Orderno,po.orderdate,po.status,po.paymentmode,po.paymentdate,po.refno,po.bankname,po.Saddress,po.Semail,po.FirstOrder,po.mpoid from product_order po,product_order_details pod,product_master p, member_master m where po.regno=m.regno and pod.productID=p.pid and pod.mpoid=po.mpoid and po.mpoid=" + mpoid + "");
        if (pendingData.Rows.Count > 0)
        {
            txtemailid.Text = pendingData.Rows[0]["loginid"].ToString();
            txtemailid.Enabled = false;
            BindMemberDetails();
            // bindDistrict(Convert.ToInt32(pendingData.Rows[0]["sid"].ToString()));
            ddlbillingstate.SelectedValue = pendingData.Rows[0]["sid"].ToString();
            ddlbillingdistrict.SelectedValue = pendingData.Rows[0]["District"].ToString();
            //bindcity(Convert.ToInt32(pendingData.Rows[0]["District"].ToString()));
            ddlbillingcity.SelectedValue = pendingData.Rows[0]["ctid"].ToString();
            for (int i = 0; i < pendingData.Rows.Count; i++)
            {
                DataRow myrow = dt.NewRow();
                int q = Convert.ToInt32(pendingData.Rows[i]["Quantity"].ToString());

                Session["i"] = (int)Session["i"] + 1;
                int j = (int)Session["i"];
                // myrow[0] = j;
                myrow["Pcode"] = pendingData.Rows[i]["pcode"].ToString();
                myrow["PID"] = pendingData.Rows[i]["pid"].ToString();
                myrow["Pname"] = pendingData.Rows[i]["pname"].ToString();
                myrow["bv"] = Convert.ToDecimal(pendingData.Rows[i]["bv"]);
                myrow["Dp"] = Convert.ToDecimal(pendingData.Rows[i]["DP"]);
                myrow["qty"] = q.ToString();
                myrow["totalBV"] = Convert.ToDouble(pendingData.Rows[i]["BV"]) * q;

                myrow["Amount"] = string.Format("{0:f}", q * Convert.ToDouble(pendingData.Rows[i]["dp"]));

                //myrow["Amount"] = Convert.ToDouble(txtdp.Text.Trim()) * q;
                myrow["MRP"] = Convert.ToDecimal(pendingData.Rows[i]["MRP"]);

                if (q > 1)
                {
                    myrow["unit"] = "Pieces";
                }
                else
                {
                    myrow["unit"] = "Piece";
                }
                myrow["ME"] = Convert.ToDouble(pendingData.Rows[i]["expenserate"].ToString()) * q;

                myrow["Taxrate"] = Convert.ToDecimal(objDUT.GetScalar("select isnull(dbo.UDF_getTaxAmountNRate_Combo(" + pendingData.Rows[i]["pid"].ToString() + "," + hf_branch_SID.Value + "," + pendingData.Rows[i]["DP"] + "),0)"));
                myrow["Taxrateamt"] = Convert.ToDecimal(objDUT.GetScalar("select isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(" + pendingData.Rows[i]["pid"].ToString() + "," + hf_branch_SID.Value + "," + pendingData.Rows[i]["DP"] + "),0)")) * q;
                dt.Rows.Add(myrow);
                dt.AcceptChanges();
                Session["Data"] = dt;
                GridView1.DataSource = dt;
                GridView1.DataBind();
                lblAddtolist.Text = "Select your details to add another product...";

                btnsave.Visible = true;
                //hfTotalAmount.Value = Convert.ToString(Convert.ToDouble(hfTotalAmount.Value) + discount);
                //hfTotalBV.Value = Convert.ToString(Convert.ToDouble(hfTotalBV.Value) + Convert.ToDouble(Request.Form[txtbv.UniqueID]) * q);
            }

        }
        txtpayamount.Text = string.Format("{0:f}", GetDP());
        btnsave.Enabled = true;
    }
    protected void fill_subcription_master()
    {
        DataTable dt = objDUT.GetDataTable("select subid,companyname from subscription_master where active=1");
        if (dt.Rows.Count > 0)
        {
            ddlcustomer.DataSource = dt;
            ddlcustomer.DataTextField = "companyname";
            ddlcustomer.DataValueField = "subid";
            ddlcustomer.DataBind();
            ListItem li = new ListItem("-Select Source-", "0");
            ddlcustomer.Items.Insert(0, li);
            ddlcustomer.SelectedIndex = 1;

        }
    }

    protected void fillstate()
    {

        DataSet ds = objDUT.GetDataSet(@"select  sid,statename from state  where sactive=1 and cid=96 order by StateName");

        if (ds.Tables.Count > 0)
        {
            DataTable dt = ds.Tables[0];
            if (dt.Rows.Count > 0)
            {
                ddlbillingstate.DataSource = dt;
                ddlbillingstate.DataTextField = "statename";
                ddlbillingstate.DataValueField = "sid";
                ddlbillingstate.DataBind();
                ddlbillingstate.Items.Insert(0, new ListItem("--Select State--"));
            }
        }

        string str = " select  distid,distname  from district  where active=1 order by distname";
        DataTable dt1 = objDUT.GetDataTable(str);
        if (dt1.Rows.Count > 0)
        {
            ddlbillingdistrict.Items.Clear();
            ddlbillingdistrict.DataSource = dt1;
            ddlbillingdistrict.DataTextField = "distname";
            ddlbillingdistrict.DataValueField = "distid";

            ddlbillingdistrict.DataBind();
        }
        ddlbillingdistrict.Items.Insert(0, new ListItem("--Select District--", "0"));




    }


    private void getmemberinfo()
    {
        int firstbill = 0;
        string tablename = Session["tablename"].ToString();
        if (tablename == "member_master")
        {

            string firquery = "select regno, membership=isnull(membership,1),name=fname+' '+isnull(lname,' '),isnull(emailid,'N/A') as emailid,isnull(mobile,'N/A') as mobile,membership,address=isnull(address,' ')+' '+ocity+' '+ostate+' '+pincode, sid,ctid as city,district ,isnull(pincode,'N/A') as pincode from member_master where '" + Session["MloginiD"].ToString() + "' in (loginID,RandomID)";
            DataTable dtD = objDUT.GetDataTable(firquery);
            if (dtD.Rows.Count > 0)
            {
                Session["Maxreg"] = objDUT.GetScalar("select max(regno) from member_master where regno='" + dtD.Rows[0]["regno"].ToString() + "'").ToString();

                if (Convert.ToInt32(dtD.Rows[0]["membership"]) == 1)
                {
                    firstbill = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_order where regno=" + Session["MaxReg"] + "").ToString());
                    if (firstbill == 0)
                    {
                        Session["firstbill"] = "1";
                    }
                    else
                    {
                        int status = Convert.ToInt32(objDUT.GetScalar("select  Count(*) from product_order where regno=" + Session["MaxReg"] + " and firstorder=1 and status=2").ToString());
                        if (status == 0)
                        {
                            Session["firstbill"] = "2";
                        }
                        else
                        {
                            int status1 = Convert.ToInt32(objDUT.GetScalar("select  Count(*) from product_order where regno=" + Session["MaxReg"] + " and firstorder=1 and status<>2").ToString());
                            if (status1 == 0)
                            {
                                Session["firstbill"] = "1";
                            }
                            else
                            {
                                Session["firstbill"] = "2";
                            }
                        }
                    }
                }
                else
                {
                    Session["firstbill"] = "2";
                }

                txtbillingname.Text = dtD.Rows[0]["name"].ToString();
                Lblloginid.Text = Session["MloginiD"].ToString();
                txtbillingaddress.Text = dtD.Rows[0]["Address"].ToString();
                ddlbillingstate.SelectedValue = dtD.Rows[0]["sid"].ToString();

                ddlbillingdistrict.SelectedValue = dtD.Rows[0]["district"].ToString();
                DataTable dt2 = objDUT.GetDataTable("select  ctid,cityname from city  where Active=1 and ctid=" + dtD.Rows[0]["city"].ToString() + "  order by cityname");
                if (dt2.Rows.Count > 0)
                {
                    ddlbillingcity.Items.Clear();
                    ddlbillingcity.DataSource = dt2;
                    ddlbillingcity.DataTextField = "cityname";
                    ddlbillingcity.DataValueField = "ctid";

                    ddlbillingcity.DataBind();
                }
                ddlbillingcity.Items.Insert(0, new ListItem("--Select City--"));

                ddlbillingcity.SelectedValue = dtD.Rows[0]["city"].ToString();
                txtbillingpin.Text = dtD.Rows[0]["pincode"].ToString();
                txtbillmobile.Text = dtD.Rows[0]["mobile"].ToString();
                lblcontactno.Text = dtD.Rows[0]["mobile"].ToString();
                lblcustname.Text = dtD.Rows[0]["name"].ToString();
                txtbillemail.Text = dtD.Rows[0]["emailid"].ToString();
                //    Lblemailid.Text = dtD.Rows[0]["emailid"].ToString();


                int membership = Convert.ToInt32(dtD.Rows[0]["membership"].ToString());
                Session["MType"] = membership;
                ViewState["Mobile"] = dtD.Rows[0]["mobile"].ToString();
                ViewState["name"] = dtD.Rows[0]["name"].ToString();

                double subs_dis_rate = Convert.ToDouble(objDUT.GetScalar("select discountrate from memberShip_master where msid=" + membership + ""));
                ViewState["subs_dis_rate"] = subs_dis_rate.ToString();
                hf_subs_dis_rate.Value = subs_dis_rate.ToString();
                double displayDiscountupTo = (subs_dis_rate / 100) * Convert.ToDouble(objDUT.GetScalar("select displayDiscount from subscription_master where subid=" + ddlcustomer.SelectedValue.ToString() + ""));
                lblmembership.Text = string.Format("{0:f}", displayDiscountupTo);
            }
            DataTable dtSUBID = objDUT.GetDataTable("select subID from subscription_master where subcode='kavirr'");
            if (dtSUBID.Rows.Count > 0)
            {
                ViewState["GrahakKavirrID"] = dtSUBID.Rows[0]["subID"].ToString();
            }
        }
        else
        {
            string secquery = "select isnull(custname,'N/A') as custname ,custemail,isnull(custmobile,'N/A') as custmobile,Address=isnull(custaddress,'N/A')+' '+isnull(custcity,'')+' '+isnull(custstate,'')+' '+ isnull(custzip,''),isnull(custstate,'') as custstate,isnull(custzip,'')as pincode,isnull(custcity,'')as custcity,isnull(custcountry,'') as custcountry from customer_master where  custemail='" + Session["Emailid"].ToString() + "'";
            DataTable dtD = objDUT.GetDataTable(secquery);
            if (dtD.Rows.Count > 0)
            {
                Lblloginid.Text = dtD.Rows[0]["custemail"].ToString();
                txtbillingaddress.Text = dtD.Rows[0]["Address"].ToString();

                lblcontactno.Text = dtD.Rows[0]["custmobile"].ToString();
                lblcustname.Text = dtD.Rows[0]["custname"].ToString();

            }
        }
    }

 
    protected void btnAdd_Click(object sender, ImageClickEventArgs e)
    {
        string a = "a";
        int lotQTY = Convert.ToInt32(txtAvailableqty.Text.Trim());
        int EntryQTY = Convert.ToInt32(txtqty.Text.Trim());
        if (EntryQTY > lotQTY)
        {
            txtqty.Focus();
            lblMsg.Text = "Require quantity can't greater than Lot Quantity";
            return;
        }
        lblMsg.Text = "";
        if (txtbillemail.Text == "")
        {
            lblMsg.Text = "Enter Email Id";
            return;
        }
        if (txtbillmobile.Text == "")
        {
            lblMsg.Text = "Enter Mobile No.";
            return;
        }

        if (txtqty.Text == "")
        {
            lblMsg.Text = "Enter Product Quantity You want to purchase";
            return;
        }
        else
        {

            int productID = Convert.ToInt32(objDUT.GetScalar("select pid from Product_master where Pcode='" + txtskuno.Text.Trim() + "'").ToString());

            int avaible = getSellerData.getInventory(Convert.ToInt32(ViewState["BFID"]), Convert.ToInt32(productID), "QuantityInStock");
            if (avaible >= Convert.ToInt32(txtqty.Text.Trim()))
            {
            }
            else
            {
                lblMsg.Text = "There is only " + avaible + " product in stock !";
                btnAdd.Enabled = true;
                return;
            }

            try
            {
                Convert.ToInt32(txtqty.Text);
            }
            catch
            {
                lblMsg.Text = "Enter Numeric Product Quantity";
                btnAdd.Enabled = true;
                return;
            }
            int CountRate = 0;
            CountRate = Convert.ToInt32(objDUT.GetScalar("select dbo.UDF_CheckTaxSettings(" + productID + "," + hf_branch_SID.Value + ")").ToString());
            if (CountRate == 0)
            {
                lblMsg.Text = "Tax rate is not set, please contact Administrator!";
                return;
            }
            else
            {
                lblMsg.Text = "";
            }
            optionProduct.DataSource = null;
            optionProduct.DataBind();
            int isCombo = Convert.ToInt32(objDUT.GetScalar("select Usedascombo from Product_master where PID='" + productID + "'").ToString());
            if (isCombo > 0)
            {
                if (int.Parse(objDUT.GetScalar("select count(*) from Combo_details where coid='" + productID + "' and optionSale>0").ToString()) > 0)
                {
                    optionProduct.Visible = true;
                    DataTable dtOptionProduct = objDUT.GetDataTable("select p.pname, CD.Quantity, p.pid, CD.Description, c.no_of_product from Combo_details CD, product_master P, Combo_master c  where cD.pid=p.Pid and c.coid=cd.coid and CD.coid='" + productID + "' and cD.optionSale=1");
                    if (dtOptionProduct.Rows.Count > 0)
                    {
                        optionProduct.DataSource = dtOptionProduct;
                        optionProduct.DataBind();
                        t.Visible = true;
                        desc.Text = dtOptionProduct.Rows[0]["Description"].ToString();
                        HF1.Value = dtOptionProduct.Rows[0]["no_of_product"].ToString();
                        Td1.Visible = true;
                    }
                    a = "b";
                    Session["a"] = a;
                    return;

                }
                else
                {
                    optionProduct.Visible = false;
                    t.Visible = false;
                    Td1.Visible = false;
                }
            }
        }
        Session["a"] = "a";

        GridView1.Visible = true;
        bindgridview(a);
        if (GridView1.Items.Count > 0)
        {
            btnsave.Enabled = true;
            Table3.Visible = true;
            lblnoofitems.Text = GridView1.Items.Count.ToString();
            txtemailid.Enabled = false;
            btnsubmit.Enabled = false;
            ddlcustomer.Enabled = false;
        }
        else
        {
            ddlcustomer.Enabled = true;
            btnsubmit.Enabled = true;
            btnsubmit.Enabled = true;
        }
        //Checkoutshowtable();
        lblnoofitems.Text = GridView1.Items.Count.ToString();

        txtskuno.Text = "";
        txtqty.Text = "0";
        txtAvailableqty.Text = "0";
        txtskuno.Focus();
        clear();
        txtqty.Text = "1";
        txtpayamount.Text = string.Format("{0:f}", GetDP());


        int IsActive = Convert.ToInt32(objDUT.GetScalar("select confpayno from member_master where regno='" + Session["MaxReg"].ToString() + "'"));

        if (IsActive == 0)
        {
            double preTotalBV = Convert.ToInt32(objDUT.GetScalar("select isnull(sum(totalAmount),0) from product_order  where regno='" + Session["MaxReg"].ToString() + "' and status=1"));
            double currTotalBV = Convert.ToDouble(GetDP());
            if ((preTotalBV + currTotalBV) < 2000)
            {
                double BV = preTotalBV + currTotalBV;
                //string BV = Convert.ToDouble(GetTBV()).ToString();
                lblMsg.Text = "You are not active member so your activation order must be equal or more than 2000.";
                btnsave.Enabled = false;
                return;

            }
            else
            {
                btnsave.Enabled = true;
            }
        }
    }
    public void FillDLLDate()
    {
        for (int i = 2020; i <= Convert.ToInt32(System.DateTime.Today.Year); i++)
        {
            ddlFromYear.Items.Add(i.ToString());
        }
        for (int j = 1; j <= 12; j++)
        {
            ddlFromMonth.Items.Add(j.ToString());
        }
        ddlFromMonth.SelectedIndex = DateTime.Now.Month - 1;
        for (int k = 1; k <= 31; k++)
        {
            ddlFromDay.Items.Add(k.ToString());
        }
        ddlFromDay.SelectedIndex = DateTime.Now.Day - 1;
        ddlFromYear.SelectedValue = DateTime.Now.Year.ToString();
    }
    public void bindgridview(string a)
    {

        DataTable dt;
        if (Session["Data"] == null)
        {
            dt = new DataTable();
            Session["i"] = 0;
            dt.Columns.Add("SNo", typeof(int));
            dt.Columns.Add("pcode", typeof(string));
            dt.Columns.Add("Pid", typeof(int));
            dt.Columns.Add("Pname", typeof(string));
            dt.Columns.Add("BV", typeof(decimal));

            dt.Columns.Add("dp", typeof(decimal));
            dt.Columns.Add("qty", typeof(decimal));
            dt.Columns.Add("totalBV", typeof(decimal));
            dt.Columns.Add("Amount", typeof(decimal));
            dt.Columns.Add("MRP", typeof(decimal));

            dt.Columns.Add("Unit", typeof(string));
            dt.Columns.Add("ME", typeof(decimal));
            dt.Columns.Add("Taxrate", typeof(decimal));
            dt.Columns.Add("Taxrateamt", typeof(decimal));
        }
        else
        {
            dt = (DataTable)Session["Data"];
        }
        DataRow myrow = dt.NewRow();
        int rcount = dt.Rows.Count;
        int flag = 0;
        if (rcount > 0)
        {

            //int productID = Convert.ToInt32(objDUT.GetScalar("select pid from store_inventory_master where Pcode='" + txtbarcode.Text.Trim() + "'").ToString());
            int productID = Convert.ToInt32(objDUT.GetScalar("select pid from Product_master where Pcode='" + txtskuno.Text.Trim() + "'").ToString());
            DataTable dtproductID = objDUT.GetDataTable("select Pcode, pname, expenserate=[dbo].[UFN_getPoints](pid,1), usedascombo from product_master where pid='" + productID + "'");
            if (dtproductID.Rows.Count > 0)
            {
                for (int k = 0; k < dt.Rows.Count; k++)
                {
                    if (dtproductID.Rows[0]["pname"].ToString() == dt.Rows[k][3].ToString()) //GridView1.Rows[k].Cells[1].Text.ToString())
                    {
                        flag = 1;
                    }
                }
                if (flag != 1)
                {
                    int q = Convert.ToInt32(txtqty.Text.ToString());

                    Session["i"] = (int)Session["i"] + 1;
                    int j = (int)Session["i"];
                    // myrow[0] = j;
                    myrow["Pcode"] = dtproductID.Rows[0]["pcode"].ToString();
                    myrow["PID"] = productID;
                    myrow["Pname"] = dtproductID.Rows[0]["pname"].ToString();
                    myrow["bv"] = Convert.ToDecimal(txtbv.Text.Trim());
                    myrow["Dp"] = Convert.ToDecimal(txtdp.Text.Trim());
                    myrow["qty"] = txtqty.Text.Trim();
                    myrow["totalBV"] = Convert.ToDouble(txtbv.Text.Trim()) * q;
                    if (Convert.ToInt32(Session["firstbill"]) == 0)
                    {
                        myrow["Amount"] = string.Format("{0:f}", q * Convert.ToDouble(txtmrp.Text));
                    }
                    else
                    {
                        myrow["Amount"] = string.Format("{0:f}", q * Convert.ToDouble(txtdp.Text));
                    }
                    //myrow["Amount"] = Convert.ToDouble(txtdp.Text.Trim()) * q;
                    myrow["MRP"] = Convert.ToDecimal(txtmrp.Text.Trim());

                    if (q > 1)
                    {
                        myrow["unit"] = "Pieces";
                    }
                    else
                    {
                        myrow["unit"] = "Piece";
                    }
                    myrow["ME"] = Convert.ToDouble(dtproductID.Rows[0]["expenserate"].ToString()) * q;
                    myrow["Taxrate"] = Convert.ToDecimal(lbltaxrate.Text.Trim());
                    myrow["Taxrateamt"] = Convert.ToDecimal(lbltaxamount.Text.Trim()) * q;
                    dt.Rows.Add(myrow);
                    dt.AcceptChanges();
                    Session["Data"] = dt;
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                    lblAddtolist.Text = "Select your details to add another product...";

                    btnsave.Visible = true;
                    hfTotalAmount.Value = Convert.ToString(Convert.ToDouble(hfTotalAmount.Value) + discount);
                    hfTotalBV.Value = Convert.ToString(Convert.ToDouble(hfTotalBV.Value) + Convert.ToDouble(Request.Form[txtbv.UniqueID]) * q);

                    if (int.Parse(dtproductID.Rows[0]["usedascombo"].ToString()) > 0)
                    {

                    }


                }
                else
                {
                    lblAddtolist.Text = "Product Already exists !!";
                    GridView1.Visible = true;
                }
            }
        }
        else
        {
            int productID = Convert.ToInt32(objDUT.GetScalar("select pid from Product_master where Pcode='" + txtskuno.Text.Trim() + "'").ToString());
            DataTable dtproductID = objDUT.GetDataTable("select Pcode,pname,expenserate=[dbo].[UFN_getPoints](pid,1)  from product_master where pid='" + productID + "'");
            if (dtproductID.Rows.Count > 0)
            {
                int q = Convert.ToInt32(txtqty.Text.ToString());
                Session["i"] = (int)Session["i"] + 1;
                int j = (int)Session["i"];
                myrow["Pcode"] = dtproductID.Rows[0]["pcode"].ToString();
                myrow["PID"] = productID;
                myrow["Pname"] = dtproductID.Rows[0]["pname"].ToString();

                myrow["bv"] = Convert.ToDecimal(txtbv.Text.Trim());

                myrow["Dp"] = Convert.ToDecimal(txtdp.Text.Trim());
                myrow["qty"] = txtqty.Text.Trim();
                myrow["totalBV"] = Convert.ToDouble(txtbv.Text.Trim()) * q;
                if (Convert.ToInt32(Session["firstbill"]) == 0)
                {
                    myrow["Amount"] = string.Format("{0:f}", q * Convert.ToDouble(txtmrp.Text));
                }
                else
                {
                    myrow["Amount"] = string.Format("{0:f}", q * Convert.ToDouble(txtdp.Text));
                }
                myrow["MRP"] = Convert.ToDecimal(txtmrp.Text.Trim());

                if (q > 1)
                {
                    myrow["unit"] = "Pieces";
                }
                else
                {
                    myrow["unit"] = "Piece";
                }
                myrow["ME"] = Convert.ToDouble(dtproductID.Rows[0]["expenserate"].ToString()) * q;
                myrow["Taxrate"] = Convert.ToDecimal(lbltaxrate.Text.Trim());
                myrow["Taxrateamt"] = Convert.ToDecimal(lbltaxamount.Text.Trim()) * q;
                dt.Rows.Add(myrow);
                dt.AcceptChanges();
                Session["Data"] = dt;
                GridView1.DataSource = dt;
                GridView1.DataBind();
                lblAddtolist.Text = "<B>Select your details to add another product...</B>";

                btnsave.Visible = true;
                hfTotalBV.Value = Convert.ToString(Convert.ToDouble(hfTotalBV.Value) + Convert.ToDouble(Request.Form[txtbv.UniqueID]) * q);

            }
        }

    }
    protected void clear()
    {

        txtskuno.Text = "";

        txtbarcode.Text = "";

        txtproductname.Text = "";

        txtbv.Text = "0";
        txtmrp.Text = "0.00";
        txtdp.Text = "0.00";
        txtqty.Text = "0";
        txtAvailableqty.Text = "0";
        lbltaxamount.Text = "0.00";
        lbltaxrate.Text = "0.00";
    }

    //Aggrigate Details 
    public string Getmrp()
    {
        double mrp = 0;
        DataTable datatable = (DataTable)Session["Data"];
        if (datatable.Rows.Count > 0)
        {
            for (int i = 0; i < datatable.Rows.Count; i++)
            {
                mrp += Convert.ToDouble(datatable.Rows[i]["MRP"].ToString());
            }
        }
        datatable.Dispose();
        return string.Format("{0:f}", mrp);

    }
    public string GetPV()
    {
        double PV = 0;
        DataTable datatable = (DataTable)Session["Data"];
        if (datatable.Rows.Count > 0)
        {
            for (int i = 0; i < datatable.Rows.Count; i++)
            {
                PV += Convert.ToDouble(datatable.Rows[i]["BV"].ToString());
            }
        }
        datatable.Dispose();
        return string.Format("{0:f}", PV);

    }
    public string GetDP()
    {
        double DP = 0;
        DataTable datatable = (DataTable)Session["Data"];
        if (datatable.Rows.Count > 0)
        {
            for (int i = 0; i < datatable.Rows.Count; i++)
            {
                DP += Convert.ToDouble(datatable.Rows[i]["Amount"].ToString());
            }
        }
        datatable.Dispose();
        return string.Format("{0:f}", DP);

    }
    public string GetQTY()
    {
        double QT = 0;
        DataTable datatable = (DataTable)Session["Data"];
        if (datatable.Rows.Count > 0)
        {
            for (int i = 0; i < datatable.Rows.Count; i++)
            {
                QT += Convert.ToDouble(datatable.Rows[i]["Qty"].ToString());
            }
        }
        datatable.Dispose();
        return Convert.ToString(QT);

    }
    public string GetTTL()
    {
        double TL = 0;
        DataTable datatable = (DataTable)Session["Data"];
        if (datatable.Rows.Count > 0)
        {
            for (int i = 0; i < datatable.Rows.Count; i++)
            {
                TL += Convert.ToDouble(datatable.Rows[i]["Ta"].ToString());
            }
        }
        datatable.Dispose();
        return string.Format("{0:f}", TL);

    }
    public string GetTDP()
    {
        double TDp = 0;
        int Isactive = Convert.ToInt32(objDUT.GetScalar("select confpayno from member_master where regno='" + Session["Maxreg"] + "' "));
        DataTable datatable = (DataTable)Session["Data"];
        if (datatable.Rows.Count > 0)
        {
            for (int i = 0; i < datatable.Rows.Count; i++)
            {
                if(Isactive==0)
                {
                    TDp += Convert.ToDouble(datatable.Rows[i]["MRP"].ToString()) * Convert.ToDouble(datatable.Rows[i]["Qty"].ToString());
                }
                else
                {
                    TDp += Convert.ToDouble(datatable.Rows[i]["Dp"].ToString()) * Convert.ToDouble(datatable.Rows[i]["Qty"].ToString());
                }
                
            }
        }
        datatable.Dispose();
        return string.Format("{0:f}", TDp);

    }
    public string GetTBV()
    {
        double TDp = 0;
        DataTable datatable = (DataTable)Session["Data"];
        if (datatable.Rows.Count > 0)
        {
            for (int i = 0; i < datatable.Rows.Count; i++)
            {
                TDp += Convert.ToDouble(datatable.Rows[i]["totalBV"].ToString());
            }
        }
        datatable.Dispose();
        return string.Format("{0:f}", TDp);

    }
    public string GetRetailProfit()
    {
        double RP = 0;
        DataTable datatable = (DataTable)Session["Data"];
        if (datatable.Rows.Count > 0)
        {
            for (int i = 0; i < datatable.Rows.Count; i++)
            {
                RP += Convert.ToDouble(datatable.Rows[i]["bv"].ToString());
            }
        }
        datatable.Dispose();
        return string.Format("{0:f}", RP);

    }
    // End Aggrigate Function



    protected void GridView1_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            DataTable dt = (DataTable)Session["Data"];
            string pid = e.CommandArgument.ToString();
            for (int i = 0; i < dt.Rows.Count; i++)
            {


                dt.Rows[i].BeginEdit();
                if (pid == dt.Rows[i]["pid"].ToString())
                {
                    dt.Rows[i].Delete();
                }

                dt.AcceptChanges();

            }
            GridView1.DataSource = Session["Data"];
            GridView1.DataBind();
            lblnoofitems.Text = GridView1.Items.Count.ToString();
            lblAddtolist.Text = "";

            int IsActive = Convert.ToInt32(objDUT.GetScalar("select confpayno from member_master where regno='" + Session["MaxReg"].ToString() + "'"));

            if (IsActive == 0)
            {
                double preTotalBV = Convert.ToInt32(objDUT.GetScalar("select isnull(sum(totalbv),0) from product_order  where regno='" + Session["MaxReg"].ToString() + "' and status=1"));
                double currTotalBV = Convert.ToDouble(GetTBV());
                if ((preTotalBV + currTotalBV) > 600)
                {
                    double BV = preTotalBV + currTotalBV;
                    //string BV = Convert.ToDouble(GetTBV()).ToString();
                    lblMsg.Text = "You are not active member so you can't order more than 600 BV";
                    btnsave.Enabled = false;
                    return;

                }
                else
                {
                    btnsave.Enabled = true;
                }
            }
        }
    }

    protected void ddlbillingstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlbillingstate.SelectedIndex > 0)
        {
            bindDistrict(Convert.ToInt32(ddlbillingstate.SelectedValue));
        //    bindcity(Convert.ToInt32(ddlbillingstate.SelectedValue));
        }
    }
    protected void bindDistrict(int sid)
    {
        if (sid > 0)
        {
            ddlbillingdistrict.Items.Clear();
            DataTable dt = objDUT.GetDataTable("select  distid,distname  from district  where active=1 and sid=" + ddlbillingstate.SelectedValue + "");
            if (dt.Rows.Count > 0)
            {
                ddlbillingdistrict.DataSource = dt;
                ddlbillingdistrict.DataTextField = "distname";
                ddlbillingdistrict.DataValueField = "distid";
                ListItem li = new ListItem("0", "-Select district-");
                ddlbillingdistrict.Items.Insert(0, li);
                ddlbillingdistrict.DataBind();
                ddlbillingcity.ClearSelection();
            }
        }
    }
    protected void ddlbillingdistrict_SelectedIndexChanged(object sender, EventArgs e)
    {
        bindcity(Convert.ToInt32(ddlbillingdistrict.SelectedValue));

    }
    protected void bindcity(int ctid)
    {
        DataTable dt2 = objDUT.GetDataTable("select distinct  ctid, cityname from city  where active=1 and distid=" + ctid + " order by cityname");
        if (dt2.Rows.Count > 0)
        {
            ddlbillingcity.DataSource = dt2;
            ddlbillingcity.DataTextField = "cityname";
            ddlbillingcity.DataValueField = "ctid";
            ddlbillingcity.Items.Insert(0, new ListItem("--Select City--"));
            ddlbillingcity.DataBind();
        }

    }
    protected void ddlbillingcity_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtbillingpin.Text = objDUT.GetScalar("select  pincode from city  where active=1 and ctid=" + ddlbillingcity.SelectedValue).ToString();
    }

    protected void chksame_CheckedChanged(object sender, EventArgs e)
    {
        if (chksame.Checked == true)
        {
            txtbillingname.Enabled = false;
            txtbillingaddress.Enabled = false;
            ddlbillingstate.Enabled = false;
            ddlbillingdistrict.Enabled = false;
            ddlbillingcity.Enabled = false;
            txtbillingpin.Enabled = false;
            txtbillemail.Enabled = false;
            txtbillmobile.Enabled = false;

            getmemberinfo();
        }
        else
        {
            txtbillingname.Enabled = true;
            txtbillingaddress.Enabled = true;
            ddlbillingstate.Enabled = true;
            ddlbillingdistrict.Enabled = true;
            ddlbillingcity.Enabled = true;

            txtbillingpin.Enabled = true;
            txtbillemail.Enabled = true;
            txtbillmobile.Enabled = true;

        }
    }
    protected void btncancel_Click(object sender, ImageClickEventArgs e)
    {
        clear();
    }
    protected void btncancel_Click1(object sender, ImageClickEventArgs e)
    {
        Session.Remove("Data");
        Response.Redirect("Default.aspx");
    }
    protected void GridView1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            HiddenField Pid = (HiddenField)e.Item.FindControl("Pid");
            Label txtqty = (Label)e.Item.FindControl("txtqty");
            Label lbltaxrate = (Label)e.Item.FindControl("lbltaxrate");
            Label lbltaxamount = (Label)e.Item.FindControl("lbltaxamount");
            HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
            int iscombo = Convert.ToInt32(objDUT.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + Pid.Value + ""));
            if (iscombo == 1)
            {
                if (Session["a"].ToString() == "a")
                {
                    lbltaxrate.Text = "N/A";
                    lbltaxamount.Visible = false;

                    string pi = "";
                    int cc = 0;
                    foreach (GridViewRow gvr in optionProduct.Rows)
                    {
                        CheckBox c = (CheckBox)gvr.FindControl("chO");
                        HiddenField h = (HiddenField)gvr.FindControl("hf1");
                        if (c.Checked)
                        {
                            cc++;
                            if (pi == "")
                            {
                                pi = h.Value;
                            }
                            else
                            {
                                pi = pi + "," + h.Value;
                            }
                        }
                    }


                    DataTable dt = objDUT.GetDataTable(@"select Gpoints=0,GMRP=cd.MRP,Gdiscount=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=isnull(cd.dp,cd.MRP),GtaxAmount=isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + hf_branch_SID.Value + ",isnull(cd.dp,cd.mrp)),0), GTRP=0,GTAmount=cd.dp*(cd.quantity*" + Convert.ToInt32(txtqty.Text) + "),GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + hf_branch_SID.Value + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(txtqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_details cd, product_master p where cd.pid=p.pid and cd.coid=" + Pid.Value + " order by cd.dp desc");
                    GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                    GridView2.DataSource = dt;
                    GridView2.DataBind();
                    GridView2.Visible = true;
                    trcombo.Visible = true;
                }
                else
                {
                    string pi = "";
                    int cc = 0;
                    foreach (GridViewRow gvr in optionProduct.Rows)
                    {
                        CheckBox c = (CheckBox)gvr.FindControl("chO");
                        HiddenField h = (HiddenField)gvr.FindControl("hf1");
                        if (c.Checked)
                        {
                            cc++;
                            if (pi == "")
                            {
                                pi = h.Value;
                            }
                            else
                            {
                                pi = pi + "," + h.Value;
                            }
                        }
                    }
                    if (pi == "")
                    {
                        lblMsg.Text = "Select Optional product";
                        return;
                    }
                    if (cc < Convert.ToInt32(HF1.Value))
                    {
                        lblMsg.Text = "Select at least " + HF1.Value + " products in this combo";
                        return;
                    }
                    if (cc > Convert.ToInt32(HF1.Value))
                    {
                        lblMsg.Text = "You can select " + HF1.Value + " products only in this combo";
                        return;
                    }

                    lbltaxrate.Text = "N/A";
                    lbltaxamount.Visible = false;
                    DataTable dt = objDUT.GetDataTable(@"select Gpoints=0,GMRP=cd.MRP,Gdiscount=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=isnull(cd.dp,cd.MRP),GtaxAmount=isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + hf_branch_SID.Value + ",isnull(cd.dp,cd.mrp)),0), GTRP=0,GTAmount=cd.dp*(cd.quantity*" + Convert.ToInt32(txtqty.Text) + "),GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + hf_branch_SID.Value + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(txtqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_details cd, product_master p where cd.pid=p.pid and cd.coid=" + Pid.Value + " and cd.optionSale=0 order by cd.dp desc");
                    DataTable dt1 = objDUT.GetDataTable(@"select Gpoints=0,GMRP=cd.MRP,Gdiscount=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=isnull(cd.dp,cd.MRP),GtaxAmount=isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + hf_branch_SID.Value + ",isnull(cd.dp,cd.mrp)),0), GTRP=0,GTAmount=cd.dp*(cd.quantity*" + Convert.ToInt32(txtqty.Text) + "),GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + hf_branch_SID.Value + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(txtqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_details cd, product_master p where cd.pid=p.pid and cd.coid=" + Pid.Value + " and cd.pid in(" + pi + ") order by cd.dp desc");

                    dt.Merge(dt1);

                    GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                    GridView2.DataSource = dt;
                    GridView2.DataBind();
                    GridView2.Visible = true;
                    trcombo.Visible = true;
                    Session["a"] = "a";
                }
            }
            else
            {
                lbltaxrate.Text = lbltaxrate.Text + "%";
            }

        }
        if (e.Item.ItemType == ListItemType.Header)
        {
            Label HeadAmount = (Label)e.Item.FindControl("HeadAmount");
            if (Convert.ToInt32(Session["firstbill"]) == 0)
            {
                HeadAmount.Text = "Total MRP";
            }
            else
            {
                HeadAmount.Text = "Total DP";
            }
        }
    }

    protected void txtproductname_TextChanged(object sender, EventArgs e)
    {
        string spPname = "";
        string mrp = "";
        if (txtproductname.Text != "")
        {
            int a = txtproductname.Text.Trim().IndexOf('|');
            if (a > -1)
            {
                mrp = txtproductname.Text.Trim().Substring(txtproductname.Text.Trim().IndexOf('@') + 1, 7);
                spPname = txtproductname.Text.Trim().Substring(0, a);
                txtproductname.Text = spPname;

            }
            string query = "";
            if (Convert.ToInt32(Session["firstbill"]) == 0)
            {
                query = "select MRP=BR.Unitprice,br.Dp,BV=[dbo].[UFN_getPoints_ME](br.pid,1,br.ME),p.BArcode,p.Pcode,p.Pname,GTAXRATE=dbo.UDF_getTaxAmountNRate_Combo(br.pid," + hf_branch_SID.Value + ",br.UnitPrice) ,GtaxAmount=dbo.UDF_getTaxAmountNRate_Combo_Rate(br.pid," + hf_branch_SID.Value + ",br.UnitPrice), QTY= (sum(br.credit)-sum(br.debit))  from product_master p, BranchLotWise_inventory BR where BR.Pid=p.pid and p.pactive=1 and BR.brid=" + Session["BFID"].ToString() + " and  replace(p.Pname,'''','@')='" + txtproductname.Text.Trim().Replace("'", "@") + "'   and br.UnitPrice='"+ mrp +"' group by BR.Unitprice,br.Dp,br.ME,p.BArcode,p.Pcode,p.Pname,br.pid having (sum(br.credit)-Sum(br.debit))>0 ";
            }
            else
            {
                query = "select MRP=BR.Unitprice,br.Dp,BV= [dbo].[UFN_getPoints_ME](br.pid,1,br.ME) ,p.BArcode,p.Pcode,p.Pname,GTAXRATE=dbo.UDF_getTaxAmountNRate_Combo(br.pid," + hf_branch_SID.Value + ",br.DP) ,GtaxAmount=dbo.UDF_getTaxAmountNRate_Combo_Rate(br.pid," + hf_branch_SID.Value + ",br.DP), QTY= (sum(br.credit)-sum(br.debit))  from product_master p, BranchLotWise_inventory BR where BR.Pid=p.pid and p.pactive=1 and BR.brid=" + Session["BFID"].ToString() + " and   replace(p.Pname,'''','@')='" + txtproductname.Text.Trim().Replace("'", "@") + "'   and br.UnitPrice='"+ mrp +"' group by BR.Unitprice,br.Dp,br.ME,p.BArcode,p.Pcode,p.Pname,br.pid having (sum(br.credit)-Sum(br.debit))>0 ";
            }

            //string query = "select MRP=BR.Unitprice,br.Dp,BV=br.ME,p.BArcode,p.Pcode,p.Pname,GTAXRATE=dbo.UDF_getTaxAmountNRate_Combo(p.pid," + hf_branch_SID.Value + ",br.UnitPrice) ,GtaxAmount=dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + hf_branch_SID.Value + ",p.MRP), QTY= (br.credit-br.debit) from product_master p, BranchLotWise_inventory BR where BR.Pid=p.pid and BR.brid=" + Session["BFID"].ToString() + " and  p.Pname='" + txtproductname.Text.Trim() + "' and (br.credit-br.debit)>0 group by BR.Unitprice,br.Dp,br.ME,p.BArcode,p.Pcode,p.Pname,p.pid,br.credit-br.debit ";
            DataTable dt = objDUT.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                txtskuno.Text = dt.Rows[0]["Pcode"].ToString();
                txtbarcode.Text = dt.Rows[0]["BArcode"].ToString();
                txtmrp.Text = string.Format("{0:f}", dt.Rows[0]["MRP"]);

                txtdp.Text = string.Format("{0:f}", dt.Rows[0]["Dp"]);
                lbltaxrate.Text = string.Format("{0:f}", dt.Rows[0]["GTAXRATE"]);
                lbltaxamount.Text = string.Format("{0:f}", dt.Rows[0]["GtaxAmount"]);
                txtbv.Text = string.Format("{0:f}", dt.Rows[0]["BV"]);
                txtAvailableqty.Text = dt.Rows[0]["QTY"].ToString();
            }
            else
            {
                txtAvailableqty.Text = "0";
            }
        }
    }
    protected void txtskuno_TextChanged(object sender, EventArgs e)
    {
        string spPname = "";
        string mrp = "";
        if (txtskuno.Text != "")
        {
            int a = txtskuno.Text.Trim().IndexOf('|');
            if (a > -1)
            {
                spPname = txtskuno.Text.Trim().Substring(0, a);
                mrp = txtskuno.Text.Trim().Substring(txtskuno.Text.Trim().IndexOf('@')+1, 7);

                //txtbarcode.Text = mrp;
                txtskuno.Text = spPname;
            //    return;

            }

            string query = "";
            if (Convert.ToInt32(Session["firstbill"]) == 0)
            {
                query = "select MRP=BR.Unitprice,br.Dp,BV=[dbo].[UFN_getPoints_ME](br.pid,1,br.ME),p.BArcode,p.Pcode,p.Pname,GTAXRATE=dbo.UDF_getTaxAmountNRate_Combo(br.pid," + hf_branch_SID.Value + ",br.UnitPrice) ,GtaxAmount=dbo.UDF_getTaxAmountNRate_Combo_Rate(br.pid," + hf_branch_SID.Value + ",br.UnitPrice), QTY=(sum(br.credit)-sum(br.debit))  from product_master p, BranchLotWise_inventory BR where BR.Pid=p.pid and p.pactive=1 and BR.brid=" + Session["BFID"].ToString() + " and  p.Pcode='" + txtskuno.Text.Trim() + "'   and br.UnitPrice='"+ mrp +"'   group by BR.Unitprice,br.Dp,br.ME,p.BArcode,p.Pcode,p.Pname,br.pid having (sum(br.credit)-Sum(br.debit))>0  ";
            }
            else
            {
                query = "select MRP=BR.Unitprice,br.Dp,BV=[dbo].[UFN_getPoints_ME](br.pid,1,br.ME),p.BArcode,p.Pcode,p.Pname,GTAXRATE=dbo.UDF_getTaxAmountNRate_Combo(br.pid," + hf_branch_SID.Value + ",br.DP) ,GtaxAmount=dbo.UDF_getTaxAmountNRate_Combo_Rate(br.pid," + hf_branch_SID.Value + ",br.DP), QTY=(sum(br.credit)-sum(br.debit))  from product_master p, BranchLotWise_inventory BR where BR.Pid=p.pid and p.pactive=1 and BR.brid=" + Session["BFID"].ToString() + " and  p.Pcode='" + txtskuno.Text.Trim() + "'  and br.UnitPrice='"+ mrp +"' group by BR.Unitprice,br.Dp,br.ME,p.BArcode,p.Pcode,p.Pname,br.pid having (sum(br.credit)-Sum(br.debit))>0 ";
            }



            DataTable dt = objDUT.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                txtskuno.Text = dt.Rows[0]["Pcode"].ToString();
                txtbarcode.Text = dt.Rows[0]["BArcode"].ToString();
                txtmrp.Text = string.Format("{0:f}", dt.Rows[0]["MRP"]);
                txtproductname.Text = dt.Rows[0]["Pname"].ToString();
                txtdp.Text = string.Format("{0:f}", dt.Rows[0]["Dp"]);
                lbltaxrate.Text = string.Format("{0:f}", dt.Rows[0]["GTAXRATE"]);
                lbltaxamount.Text = string.Format("{0:f}", dt.Rows[0]["GtaxAmount"]);
                txtbv.Text = string.Format("{0:f}", dt.Rows[0]["BV"]);
                txtAvailableqty.Text = dt.Rows[0]["QTY"].ToString();
            }
            else
            {
                txtAvailableqty.Text = "0";
            }
        }
    }
    protected void txtbarcode_TextChanged(object sender, EventArgs e)
    {

        if (txtbarcode.Text != "")
        {
            string query = "";
            if (Convert.ToInt32(Session["firstbill"]) == 0)
            {
                query = "select MRP=BR.Unitprice,br.Dp,BV=[dbo].[UFN_getPoints_ME](br.pid,1,br.ME),p.BArcode,p.Pcode,p.Pname,GTAXRATE=dbo.UDF_getTaxAmountNRate_Combo(br.pid," + hf_branch_SID.Value + ",br.UnitPrice) ,GtaxAmount=dbo.UDF_getTaxAmountNRate_Combo_Rate(br.pid," + hf_branch_SID.Value + ",br.UnitPrice), QTY=(sum(br.credit)-sum(br.debit))  from product_master p, BranchLotWise_inventory BR where BR.Pid=p.pid and p.pactive=1 and BR.brid=" + Session["BFID"].ToString() + " and  p.Barcode='" + txtbarcode.Text.Trim() + "'   group by BR.Unitprice,br.Dp,br.ME,p.BArcode,p.Pcode,p.Pname,br.pid having (sum(br.credit)-Sum(br.debit))>0 ";
            }
            else
            {
                query = "select MRP=BR.Unitprice,br.Dp,BV=[dbo].[UFN_getPoints_ME](br.pid,1,br.ME),p.BArcode,p.Pcode,p.Pname,GTAXRATE=dbo.UDF_getTaxAmountNRate_Combo(br.pid," + hf_branch_SID.Value + ",br.DP) ,GtaxAmount=dbo.UDF_getTaxAmountNRate_Combo_Rate(br.pid," + hf_branch_SID.Value + ",br.DP), QTY=(sum(br.credit)-sum(br.debit))  from product_master p, BranchLotWise_inventory BR where BR.Pid=p.pid and p.pactive=1 and BR.brid=" + Session["BFID"].ToString() + " and  p.Barcode='" + txtbarcode.Text.Trim() + "'  group by BR.Unitprice,br.Dp,br.ME,p.BArcode,p.Pcode,p.Pname,br.pid having (sum(br.credit)-Sum(br.debit))>0 ";
            }

            DataTable dt = objDUT.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                txtskuno.Text = dt.Rows[0]["Pcode"].ToString();
                txtbarcode.Text = dt.Rows[0]["BArcode"].ToString();
                txtmrp.Text = string.Format("{0:f}", dt.Rows[0]["MRP"]);

                txtdp.Text = string.Format("{0:f}", dt.Rows[0]["Dp"]);
                lbltaxrate.Text = string.Format("{0:f}", dt.Rows[0]["GTAXRATE"]);
                lbltaxamount.Text = string.Format("{0:f}", dt.Rows[0]["GtaxAmount"]);
                txtbv.Text = string.Format("{0:f}", dt.Rows[0]["BV"]);
                txtAvailableqty.Text = dt.Rows[0]["QTY"].ToString();
            }
            else
            {
                txtAvailableqty.Text = "0";
            }
        }
    }
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        if (txtemailid.Text != "")
        {
            BindMemberDetails();
        }
    }
    protected void BindMemberDetails()
    {
        if (ddlcustomer.SelectedIndex == 0)
        {
            LblmsgSource.Text = "Select Customer Source!";
            LblmsgSource.ForeColor = System.Drawing.Color.Red;
            return;
        }
        else
        {
            int countCheck = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where Active=1 and '" + txtemailid.Text.Trim() + "' in (LoginID,RandomID)").ToString());
            if (countCheck == 0)
            {
                LblmsgSource.Text = "Invalid UserID/ Name!";
                LblmsgSource.ForeColor = System.Drawing.Color.Red;
                return;
            }
        }

        //Fetch the subscription ID from associated company database as per relationCode of our company subscription Master table
        string SUBrelationCode = objDUT.GetScalar("select RelationCode from subscription_master where subid=" + ddlcustomer.SelectedValue + "").ToString();

        // For Grahak enter userid
        int associatedSUBID = Convert.ToInt32(objDUT.GetScalar("select subid from subscription_master where subid=1").ToString());
        ViewState["associatedSUBID"] = associatedSUBID.ToString();
        if (Convert.ToInt32(ddlcustomer.SelectedValue) == 1)
        {
            int countCheck = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where '" + txtemailid.Text.Trim() + "' in (LoginID,RandomID)").ToString());
            if (countCheck > 0)
            {
                long regno = Convert.ToInt64(objDUT.GetScalar("select regno from member_master where '" + txtemailid.Text.Trim() + "' in (LoginID,RandomID)").ToString());
                if (regno > 1)
                {
                    Session.Remove("SubID");
                    Session["MaxReg1"] = objDUT.GetScalar("select max(regno) from member_master where regno='" + regno + "'").ToString();
                    Session["MaxReg"] = objDUT.GetScalar("select max(regno) from member_master where regno='" + regno + "'").ToString(); 
                    Session["MloginiD"] = txtemailid.Text.Trim();
                    Session["tablename"] = "member_master";
                    Session["SubID"] = ddlcustomer.SelectedValue;
                    hd_company.Value = ddlcustomer.SelectedValue;

                    LblmsgSource.Text = "";
                    //btnsubmit.Enabled = false;
                    tduserdetail.Visible = false;
                    //if (Convert.ToInt32(objDUT.GetScalar("select isnull(membership,1) from Member_master where regno=" + Session["MaxReg"] + "").ToString()) <= 1)
                    //{
                    if (Convert.ToInt32(objDUT.GetScalar("select count(*) from product_order where regno=" + Session["MaxReg"] + " and firstorder=1 and Status<>2").ToString()) > 0)
                    {
                        int status = Convert.ToInt32(objDUT.GetScalar("select status from product_order where regno=" + Session["MaxReg"] + " and firstorder=1 and Status<>2 ").ToString());
                        if (status == 0)
                        {

                            if (ViewState["mpoid"].ToString() != "0")
                            {
                                if (Session["BFID"].ToString() != objDUT.GetScalar("Select BRID from Product_order where MPOID=" + ViewState["mpoid"].ToString() + "").ToString())
                                {
                                    LblmsgSource.Text = "Please confirm first order first !";
                                    btnsave.Enabled = false;
                                    return;
                                }
                            }
                            else
                            {
                                LblmsgSource.Text = "Please confirm first order first !";
                                btnsave.Enabled = false;
                                return;
                            }
                        }
                    }
                    //}


                    getmemberinfo();

                }
            }
            else
            {
                tduserdetail.Visible = false;

                LblmsgSource.Text = "Invalid User Name/ ID!";
                Session.Remove("MaxReg1");
                Session.Remove("MaxReg");
                Session.Remove("MloginiD");
                Session.Remove("custID");
                LblmsgSource.ForeColor = System.Drawing.Color.Red;
                return;
            }
        }
        else
        {
            LblmsgSource.Text = "Invalid User Name/ ID!";
            LblmsgSource.ForeColor = System.Drawing.Color.Red;
            return;
        }
    }
    protected void btOAdd_Click(object sender, EventArgs e)
    {
        string pi = "";
        int cc = 0;
        foreach (GridViewRow gvr in optionProduct.Rows)
        {
            CheckBox c = (CheckBox)gvr.FindControl("chO");
            HiddenField h = (HiddenField)gvr.FindControl("hf1");
            
            if (c.Checked)
            {
                cc++;
                if (pi == "")
                {
                    pi = h.Value;
                }
                else
                {
                    pi = pi + "," + h.Value;
                }
            }
        }
        if (pi == "")
        {
            lblMsg.Text = "Select Optional product";
            return;
        }
        if (cc < Convert.ToInt32(HF1.Value))
        {
            lblMsg.Text = "Select at least " + HF1.Value + " products in this combo";
            pi = "";
            return;
        }
        if (cc > Convert.ToInt32(HF1.Value))
        {
            lblMsg.Text = "You can select " + HF1.Value + " products only in this combo";
            pi = "";
            return;
        }


        GridView1.Visible = true;
        bindgridview(txtskuno.Text);
        if (GridView1.Items.Count > 0)
        {
            btnsave.Enabled = true;
            Table3.Visible = true;
            lblnoofitems.Text = GridView1.Items.Count.ToString();
            txtemailid.Enabled = false;
            btnsubmit.Enabled = false;
            ddlcustomer.Enabled = false;
        }
        else
        {
            ddlcustomer.Enabled = true;
            btnsubmit.Enabled = true;
            btnsubmit.Enabled = true;
        }
        //Checkoutshowtable();
        lblnoofitems.Text = GridView1.Items.Count.ToString();

        txtskuno.Text = "";
        txtqty.Text = "0";
        txtAvailableqty.Text = "0";
        txtskuno.Focus();
        clear();
        txtqty.Text = "1";
        txtpayamount.Text = string.Format("{0:f}", GetDP());

    }
    protected void btnsave_Click(object sender, ImageClickEventArgs e)
    {

        if (txtbillingaddress.Text == "")
        {

            txtbillingaddress.Focus();
            txtbillingaddress.Enabled = true;
            paymsg.Text = "Enter address !!";
            return;
        }

        if (DropDownList1.SelectedValue == "eWallet")
        {
            string balance = String.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"].ToString()),0));
            if (Convert.ToDecimal(GetDP()) > Convert.ToDecimal(balance))
            {
                //Div1message.Visible = true;
                paymsg.Text = "Insufficient balance in your account !!";
                return;
            }
        }
        if (DropDownList1.SelectedValue == "CreditCard" || DropDownList1.SelectedValue == "DebitCard")
        {

            if (txtrefno.Text == "")
            {
                //Div1message.Visible = true;
                paymsg.Text = "Enter the reference no. !!";
                txtrefno.Focus();
                return;
            }
            if (txtbankname.Text == "")
            {
                //Div1message.Visible = true;
                paymsg.Text = "Enter the bank name !!";
                txtbankname.Focus();
                return;
            }
        }
        //_________________ Add product in list_________________________________
        int OrderSaveResult = 0;
        int totalquantity1 = 0;
        Double TotalTaxamt = 0;
        foreach (RepeaterItem item in GridView1.Items)
        {

            Shopping.Product product = new Shopping.Product();
            Label txt_Rep_Quantity = item.FindControl("txtqty") as Label;
            Label lblbv = item.FindControl("lblbv") as Label;
            Label lblmrp = item.FindControl("lblUnitPrice") as Label;
            Label lbldprice = item.FindControl("lbldprice") as Label;

            totalquantity1 = totalquantity1 + Convert.ToInt32(txt_Rep_Quantity.Text);
            totalbv = totalbv + Convert.ToDouble(lblbv.Text);

            HiddenField hfproductid = item.FindControl("Pid") as HiddenField;
            HiddenField hfhandlingcost = item.FindControl("hfhandlingcost") as HiddenField;
            if (Convert.ToInt32(txt_Rep_Quantity.Text.Trim()) != 0)
            {
                int avaible = getSellerData.getInventory(Convert.ToInt32(Session["BFID"]), Convert.ToInt32(hfproductid.Value), "QuantityInStock");
                if (avaible < Convert.ToInt32(txt_Rep_Quantity.Text))
                {
                    txt_Rep_Quantity.Focus();
                    paymsg.Text = "Qty. Out Of Stock !!";
                    return;
                }
                product.productid = Convert.ToInt32(hfproductid.Value);
                product.Quantity = Convert.ToInt32(txt_Rep_Quantity.Text);
                product.MRP = Convert.ToDouble(lblmrp.Text);
                product.DP = Convert.ToDouble(lbldprice.Text);
                product.BV = Convert.ToDouble(lblbv.Text);


            }
            productList1.Add(product);

            GridView GVO = item.FindControl("GridView2") as GridView;
            if (GVO != null)
            {
                foreach (GridViewRow itemO in GVO.Rows)
                {
                    Shopping.Product productO = new Shopping.Product();
                    Label lbl2 = itemO.FindControl("lbl2") as Label;

                    totalquantity1 = totalquantity1 + Convert.ToInt32(lbl2.Text);
                    Label Gpcode = itemO.FindControl("Gpcode") as Label;
                    int PID = Convert.ToInt32(objDUT.GetScalar("select PID from product_master where pcode='" + Gpcode.Text + "'").ToString());

                    if (Convert.ToInt32(lbl2.Text.Trim()) != 0)
                    {
                        int avaible = getSellerData.getInventory(Convert.ToInt32(Session["BFID"]), PID, "QuantityInStock");
                        if (avaible < Convert.ToInt32(lbl2.Text))
                        {
                            paymsg.Text = "Qty. Out Of Stock for :"+ Gpcode.Text;
                            return;
                        }
                        productO.productid = PID;
                        productO.Quantity = Convert.ToInt32(lbl2.Text);
                        productO.MRP = 0;
                        productO.DP = 0;
                        productO.BV = 0;
                    }
                    productList1.Add(productO);
                }
            }
        }

        DateTime paydate = DateTime.UtcNow;// DateFormat1(txtpaymentdate.Text);
        ViewState["totalquantity1"] = totalquantity1;
        ViewState["totalbv"] = string.Format("{0:f}", Math.Ceiling(totalbv));
        HttpRequest request = base.Request;
        string ipaddress = request.UserHostAddress;

        OrderSaveResult = objproductsave.SaveProductInformation_Branch(productList1, Convert.ToInt64(Session["MaxReg"].ToString()),  // REG NO
                 Convert.ToDecimal(string.Format("{0:f}", Convert.ToDouble(GetTDP()))), // totalAmount
                 Convert.ToDecimal(string.Format("{0:f}", Convert.ToDouble(GetTDP()))), // totalDP
                 DropDownList1.SelectedValue, // payMode
                 txtrefno.Text, // refNo
                 txtbankname.Text, // bankName
                 1, // orderStatus
                 1, // paymentStatus
                 ipaddress, // IPAddress
                 Convert.ToDecimal(GetTBV()), // totalbv
                 Convert.ToInt32(GetQTY()), // totalquantity1
                0,// ,
                 Convert.ToInt32(Session["BFID"]),  // brid
                 ddlbillingstate.SelectedValue, // ostate
                 ddlbillingcity.SelectedValue, // ocity
                 txtbillingaddress.Text, // address
                 txtbillmobile.Text, // phone
                 "", // BranchName,
                 "", //BranchCode,
                 "", //AccountNo,
                 "", //IFSCCode,
                 "", //BankAddress, 
                 "", //cardType, 
                 "", //cardNo,
                 txtbillingname.Text, //NameonCard, 
                 "", //ValidTo, 
                 "", //cvvNo, 
                 "127.0.0.1",//receiveIP,
                 Convert.ToInt32(0),
                ddlbillingdistrict.SelectedItem.Text,//District
                 txtbillingpin.Text,//ShipPinno
                 txtbillemail.Text, paydate,//Shipemail,

                   Convert.ToDecimal(0),
    Convert.ToDecimal(0),
   Convert.ToDecimal(0),
    Convert.ToDecimal(0), 0, Convert.ToInt64(ViewState["mpoid"].ToString()), txtGST.Text.Trim()
                 );
        if (OrderSaveResult > 0)
        {
          /*  int OrderSaveResult1;
            OrderSaveResult1 = objproductsave.SaveProductInformation_Branch(productList1, Convert.ToInt64(Session["MaxReg"].ToString()),  // REG NO
                 Convert.ToDecimal(string.Format("{0:f}", Convert.ToDouble(GetTDP()))), // totalAmount
                 Convert.ToDecimal(string.Format("{0:f}", Convert.ToDouble(GetTDP()))), // totalDP
                 DropDownList1.SelectedValue, // payMode
                 txtrefno.Text, // refNo
                 txtbankname.Text, // bankName
                 1, // orderStatus
                 1, // paymentStatus
                 ipaddress, // IPAddress
                 Convert.ToDecimal(GetTBV()), // totalbv
                 Convert.ToInt32(GetQTY()), // totalquantity1
                0,// ,
                 Convert.ToInt32(Session["BFID"]),  // brid
                 ddlbillingstate.SelectedValue, // ostate
                 ddlbillingcity.SelectedValue, // ocity
                 txtbillingaddress.Text, // address
                 txtbillmobile.Text, // phone
                 "", // BranchName,
                 "", //BranchCode,
                 "", //AccountNo,
                 "", //IFSCCode,
                 "", //BankAddress, 
                 "", //cardType, 
                 "", //cardNo,
                  txtbillingname.Text, //NameonCard, 
                 "", //ValidTo, 
                 "", //cvvNo, 
                 "127.0.0.1",//receiveIP,
                 Convert.ToInt32(0),
                ddlbillingdistrict.SelectedItem.Text,//District
                 txtbillingpin.Text,//ShipPinno
                 txtbillemail.Text, paydate,//Shipemail,

                   Convert.ToDecimal(0),
    Convert.ToDecimal(0),
   Convert.ToDecimal(0),
    Convert.ToDecimal(0), 0, Convert.ToInt64(ViewState["mpoid"].ToString()), txtGST.Text.Trim()
                 );
          */
            //if (DropDownList1.SelectedValue != "CREDITCARD")
            //{
           
            DataTable dt = objDUT.GetDataTable("Select  p.orderno ,P.regno,p.totalbv  from   product_order P where     P.mpoid='" + OrderSaveResult + "'");
            DataTable dts = objDUT.GetDataTable("Select (isnull(title,'')+' '+Fname+' '+ isnull(lname,'')) as name,  M.MOBILE from member_master M  where       m.regno='" + dt.Rows[0]["regno"].ToString() + "'");
            string msg = "Dear " + dts.Rows[0]["NAME"].ToString() + ", we recieved your order and your order no is " + dt.Rows[0]["orderno"].ToString() + ", and Total BV is '" + string.Format("{0:f}", dt.Rows[0]["totalbv"]) + "' Regards, Kjlife Team";
            string mob = dts.Rows[0]["mobile"].ToString();
            SMS SMS = new SMS();
            //SMS.SendSMS(mob, msg);

            Session.Remove("Data");
            Response.Redirect("PrintOption.aspx?id=" + OrderSaveResult);
            //}

        }
        else if (OrderSaveResult< 0)
        {
            paymsg.Text = "Only Activated member can order from store!!";
        }
        else
        {

            paymsg.Text = "You can't submit same order try after sometime !!";
        }
    }
    protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    protected void txtcash_TextChanged(object sender, EventArgs e)
    {
        if (txtpayamount.Text != "")
        {
            if (txtcash.Text != "")
            {

                txtchancedue.Text = string.Format("{0:f}", Convert.ToDecimal(txtpayamount.Text) - Convert.ToDecimal(txtcash.Text));
            }
            else
            {
                paymsg.Text = "Enter Cash Amount !";
                paymsg.ForeColor = System.Drawing.Color.Red;
                return;
            }
        }
        else
        {
            paymsg.Text = "Enter Bill Amount !";
            paymsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

    }
    protected void btreject_Click(object sender, ImageClickEventArgs e)
    {
        tdCancelOrder.Visible = true;
        btnsave.Visible = false;
        btreject.Visible = false;
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        if (txtCancelremarks.Text != "")
        {
            int CaninResult = 0;
            CancelOrder CanCelOBJ = new CancelOrder();
            CaninResult = CanCelOBJ.CancelOrderNo("2", ViewState["mpoid"].ToString().Trim(), txtCancelremarks.Text);
            if (CaninResult == 2)
            {
                paymsg.Text = "Order cancel sucessfulled !!";
                paymsg.ForeColor = System.Drawing.Color.Green;
            }
            if (CaninResult == 6)
            {
                paymsg.Text = "Please Confirm First Order !!";
                paymsg.ForeColor = System.Drawing.Color.Red;
            }
        }
        else
        {
            paymsg.Text = "Enter remarks !!";
            txtCancelremarks.Focus();
        }
    }
}