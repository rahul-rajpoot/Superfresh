using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text;
using ShoppingCart;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using System.Web.Services;
using System.IO;
using System.Net;
using Shopping;

public partial class BO_offlineinvoiceBSP : System.Web.UI.Page
{
    //________________grahak member___________________________________

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> grahakMember(string prefixText, int count)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString_Services"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select top 10 regno,loginid from member_login where loginactive=1  and loginid like @SearchText + '%' order by loginid";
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
    [System.Web.Services.WebMethod]
    //public static List<string> getproductList(string prefixText, int count, string contextKey,string catid,string subcatid)
    public static List<string> getproductList(string prefixText, int count, string contextKey)
    {
        List<string> productnames = new List<string>();


        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {

                // string cmdText = "select pm.pid,(pm.pname) as pcode,(pm.pcode+' (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pname like '%'+ @SearchText + '%'";
                string cmdText = "select pm.pid,(pm.Pname+' || '+pm.pcode+' || '+L.barcode+' || MRP: @'+cast(L.Unitprice as varchar)) as 'pnamemrp' from product_master pm,BranchLotwise_inventory L where L.Pid=pm.pid and pm.pActive=1 and pm.pname like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0" || contextKey != null)
                {
                    cmdText += " and L.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", contextKey);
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
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                // string cmdText = "select (p.pcode+' (MRP: '+cast(p.Mrp as varchar)+'/-)') as 'pcode' from product_master p join Store_Inventory_master s on p.pid=s.pid where p.pcode like @SearchText + '%'";
                string cmdText = "select pm.pid,(pm.pcode+' || '+pm.pname+' || '+L.barcode+' || MRP: @'+cast(L.UnitPrice as varchar)) as 'pnamemrp' from product_master pm , BranchLotwise_Inventory L where L.pid=pm.pid and pm.pActive=1 and pm.pcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {
                    cmdText += " and L.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", contextKey);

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
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                // string cmdText = "select (p.pcode+' (MRP: '+cast(p.Mrp as varchar)+'/-)') as 'pcode' from product_master p join Store_Inventory_master s on p.pid=s.pid where p.pcode like @SearchText + '%'";
                string cmdText = "select pm.pid,L.BARCODE, (L.barcode+' || '+pm.pname+' || '+pm.pcode+' || MRP: @'+cast(L.UnitPrice as varchar)) as 'pnamemrp' from product_master pm,branchLotwise_inventory L where L.pid=pm.pid  and pm.pActive=1 and L.barcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {
                    cmdText += " and L.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", contextKey);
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

    //_______________________________________________

    DataUtility objDUT = new DataUtility();
   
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
            Response.Redirect("~/Login.aspx");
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
            txtmrp.Text = "";

            //txtbv.Text = "";
            txtdp.Text = "";
            ViewState["pid"] = 0;

            fill_subcription_master();
            DropDownList1.SelectedIndex = 1;
        }
        dt1 = new DataTable();
        dt1.Columns.Add("pid", typeof(int));
        dt1.Columns.Add("quantity", typeof(int));
        dt1.Columns.Add("totalquantity", typeof(int));
        dt1.Columns.Add("discountpercent", typeof(Decimal));
        int settinglimits = Convert.ToInt32(objDUT.GetScalar("select isnull(limits,0) from settings where caption='UnderMaintenance'"));
        if (settinglimits > 0)
        {
            DateTime currentTime = DateTime.Now;
            DateTime limitsTime = DateTime.Now;// Convert.ToDateTime("select updateDate from settings where caption='UnderMaintenance'").AddMinutes(settinglimits);

            var resumeMinutes = (limitsTime.Subtract(currentTime).TotalMinutes);
            var resumeTime = DateTime.Now.AddMinutes(resumeMinutes);

            string format = "MM dd HH:mm yyyy";


            if (currentTime > limitsTime)
            {
                int updated = objDUT.ExecuteSql("Update settings set limits=0 where caption='UnderMaintenance'");
                contentPane.Visible = false;
                divundermaintance.Visible = true;
            }


            contentPane.Visible = false;
            divundermaintance.Visible = true;
        }
        int Offlinemode = Convert.ToInt32(objDUT.GetScalar("select  isnull(OnlineStore,0) from Branch_master where BRID=" + Session["BFID"] + ""));
        if (Offlinemode > 0)
        {

            contentPane.Visible = false;
            divundermaintance.Visible = false;
            lblOffLinemode.Visible = true;
            divundermaintance.Visible = true;
        }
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
            ddlcustomer.SelectedIndex = 2;

        }
    }

    protected void fillstate()
    {

        DataSet ds = objDUT.GetDataSet(@"select  sid,statename from state  where sactive=1");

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
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        if (ddlcustomer.SelectedIndex == 0)
        {
            LblmsgSource.Text = "Select Customer Source!";
            LblmsgSource.ForeColor = System.Drawing.Color.Red;
            return;
        }

        //Fetch the subscription ID from associated company database as per relationCode of our company subscription Master table
        string SUBrelationCode = objDUT.GetScalar("select RelationCode from subscription_master where subid=" + ddlcustomer.SelectedValue + "").ToString();

        // For Grahak enter userid
        int associatedSUBID = Convert.ToInt32(objDUT.GetScalar("select subid from subscription_master where subcode='" + SUBrelationCode + "'").ToString());
        ViewState["associatedSUBID"] = associatedSUBID.ToString();
        if (Convert.ToInt32(ddlcustomer.SelectedValue) == 2)
        {
            long regno =Convert.ToInt64( objDUT.GetScalar("select regno from member_master where emailID='" +txtemailid.Text.Trim()+"'").ToString());
            if (regno > 1)
            {
                Session.Remove("SubID");
                Session["MaxReg1"] = regno;
                Session["MaxReg"] = regno;
                Session["MloginiD"] = txtemailid.Text.Trim();
                Session["tablename"] = "member_master";
                Session["SubID"] = ddlcustomer.SelectedValue;
                hd_company.Value = ddlcustomer.SelectedValue;
                Session.Remove("custID");
                string email = objDUT.GetScalar("select emailid from member_master where regno='" + regno + "'").ToString();
                int custid = Convert.ToInt32(objDUT.GetScalar("select custid from customer_master where custemail='" + email + "'"));
                if (custid > 0)
                {
                    Session["custID"] = custid;
                }
                LblmsgSource.Text = "";
                //btnsubmit.Enabled = false;
                tduserdetail.Visible = true;


                getmemberinfo();

            }
            else
            {
                tduserdetail.Visible = false;

                LblmsgSource.Text = "Invalid Email ID/User ID!";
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
            LblmsgSource.Text = "Invalid Email ID/User ID!";
            LblmsgSource.ForeColor = System.Drawing.Color.Red;
            return;
        }
    }

    private void getmemberinfo()
    {



        string tablename = Session["tablename"].ToString();
        if (tablename == "member_master")
        {
            string firquery = "select name=fname+' '+isnull(lname,' '),isnull(emailid,'N/A') as emailid,isnull(mobile,'N/A') as mobile,membership,address=isnull(address,' ')+' '+ocity+' '+ostate+' '+pincode, sid,ctid as city,district ,isnull(pincode,'N/A') as pincode from member_master where loginid='" + Session["MloginiD"].ToString() + "'";
            DataTable dtD = objDUT.GetDataTable(firquery);
            if (dtD.Rows.Count > 0)
            {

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

            int productID = Convert.ToInt32(objDUT.GetScalar("select pid from store_inventory_master where barcode='" + txtbarcode.Text.Trim() + "'").ToString());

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
        }

        GridView1.Visible = true;
        bindgridview();
        if (GridView1.Items.Count > 0)
        {
            btnsave.Enabled = true;
            Table3.Visible = true;
            lblnoofitems.Text = GridView1.Items.Count.ToString();
            btnsubmit.Enabled = false;
        }
        else
        {
            btnsubmit.Enabled = true;
        }
        //Checkoutshowtable();
        lblnoofitems.Text = GridView1.Items.Count.ToString();

        txtskuno.Text = "";
        txtqty.Text = "0";
        txtAvailableqty.Text = "0";
        txtskuno.Focus();
        clear();
    }
    public void FillDLLDate()
    {
        for (int i = 2010; i <= Convert.ToInt32(System.DateTime.Today.Year); i++)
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
    public void bindgridview()
    {
        string iui = txtbv.Text + lblofferprice.Text + lbldiscountamt.Text + txtdp.Text;
        DataTable dt;
        if (Session["Data"] == null)
        {
            dt = new DataTable();
            Session["i"] = 0;
            dt.Columns.Add("SNo", typeof(int));
            dt.Columns.Add("pcode", typeof(string));
            dt.Columns.Add("Pid", typeof(int));
            dt.Columns.Add("Pname", typeof(string));
            dt.Columns.Add("points", typeof(decimal));
            dt.Columns.Add("offerprice", typeof(decimal));
            dt.Columns.Add("Mdiscout", typeof(decimal));
            dt.Columns.Add("dp", typeof(decimal));
            dt.Columns.Add("qty", typeof(decimal));
            dt.Columns.Add("totalpoints", typeof(decimal));
            dt.Columns.Add("Amount", typeof(decimal));
            dt.Columns.Add("MRP", typeof(decimal));
            dt.Columns.Add("MDpercentageRate", typeof(decimal));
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

            int productID = Convert.ToInt32(objDUT.GetScalar("select pid from store_inventory_master where barcode='" + txtbarcode.Text.Trim() + "'").ToString());
            DataTable dtproductID = objDUT.GetDataTable("select Pcode,pname,expenserate from product_master where pid='" + productID + "'");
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
                 
                    myrow["points"] = Convert.ToDecimal(txtbv.Text.Trim());
                    myrow["offerprice"] = Convert.ToDecimal(lblofferprice.Text.Trim());
                    myrow["Mdiscout"] = Convert.ToDecimal(lbldiscountamt.Text.Trim());
                    myrow["Dp"] = Convert.ToDecimal(txtdp.Text.Trim());
                    myrow["qty"] = txtqty.Text.Trim();
                    myrow["totalpoints"] = Convert.ToDouble(txtbv.Text.Trim()) * q;
                    myrow["Amount"] = Convert.ToDouble(txtdp.Text.Trim()) * q;
                    myrow["MRP"] = Convert.ToDecimal(txtmrp.Text.Trim());
                    myrow["MDpercentageRate"] = Convert.ToDouble(ViewState["subs_dis_rate"].ToString());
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
            int productID = Convert.ToInt32(objDUT.GetScalar("select pid from store_inventory_master where barcode='" + txtbarcode.Text.Trim() + "'").ToString());
            DataTable dtproductID = objDUT.GetDataTable("select Pcode,pname,expenserate from product_master where pid='" + productID + "'");
            if (dtproductID.Rows.Count > 0)
            {
                int q = Convert.ToInt32(txtqty.Text.ToString());
                Session["i"] = (int)Session["i"] + 1;
                int j = (int)Session["i"];
                myrow["Pcode"] = dtproductID.Rows[0]["pcode"].ToString();
                myrow["PID"] = productID;
                myrow["Pname"] = dtproductID.Rows[0]["pname"].ToString();
                //myrow[4] = Convert.ToDecimal(Request.Form[txtbv.UniqueID]);
                myrow["points"] = Convert.ToDecimal(txtbv.Text.Trim());
                myrow["offerprice"] = Convert.ToDecimal(lblofferprice.Text.Trim());
                myrow["Mdiscout"] = Convert.ToDecimal(lbldiscountamt.Text.Trim());
                myrow["Dp"] = Convert.ToDecimal(txtdp.Text.Trim());
                myrow["qty"] = txtqty.Text.Trim();
                myrow["totalpoints"] = Convert.ToDouble(txtbv.Text.Trim()) * q;
                myrow["Amount"] = Convert.ToDouble(txtdp.Text.Trim()) * q;
                myrow["MRP"] = Convert.ToDecimal(txtmrp.Text.Trim());
                myrow["MDpercentageRate"] = Convert.ToDouble(ViewState["subs_dis_rate"].ToString());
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
       // lbldiscrate.Text = "0.0";
        txtbarcode.Text = "";
        txtmrp.Text = "0";
        lblofferprice.Text = "0";
        txtproductname.Text = "";
        txtdp.Text = "0";
        txtbv.Text = "0";
        // hfme.Value = "0";
        // hfcompdis.Value = "0";
        //  hfdiscountper.Value = "0";
        txtqty.Text = "0";
        lbldiscountamt.Text = "0";
        lbltaxamount.Text = "0.00";
        lbltaxrate.Text = "0";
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
        DataTable datatable = (DataTable)Session["Data"];
        if (datatable.Rows.Count > 0)
        {
            for (int i = 0; i < datatable.Rows.Count; i++)
            {
                TDp += Convert.ToDouble(datatable.Rows[i]["tdp"].ToString()) * Convert.ToDouble(datatable.Rows[i]["Qty"].ToString());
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
                TDp += Convert.ToDouble(datatable.Rows[i]["totalpoints"].ToString());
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
                RP += Convert.ToDouble(datatable.Rows[i]["discount"].ToString());
            }
        }
        datatable.Dispose();
        return string.Format("{0:f}", RP);

    }

 
    private void sendmailforInvoiceDetails(string email, string mpoid)
    {
        try
        {
            DataTable dtt1 = objDUT.GetDataTable("select po.bName,po.sEmail,po.invno,po.Orderdate,po.orderno,po.totalbv,po.totaldp from product_order po where po.mpoid=" + mpoid + "");
            DataTable dttpodetails = objDUT.GetDataTable("select p.pname,pod.dp,pod.Quantity ,TotalAmount=pod.Quantity*pod.dp from product_master p, product_order_details pod where pod.productID=p.pid and pod.mpoid=" + mpoid + "");
            DataTable companydetails = objDUT.GetDataTable("select com_logo,sendingmailid,sendingmailpass,sendinghost,com_phone from company_setting");

            StringBuilder sb = new StringBuilder();

            string Enloginid = email;


            sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; font-size:0.7em;' width='100%'>");

            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append(" <img src= " + companydetails.Rows[0][0] + " alt='Logo Kavirr Retails Ltd.' /></td>");
            sb.Append("</tr>");



            sb.Append("<tr style = 'background-color:#016887;height:25px; width:90%'");
            sb.Append("<td style = 'color:white; colspan = '5' padding-left :30px;'> &nbsp; Hi " + dtt1.Rows[0]["bName"].ToString() + ",");
            sb.Append("</td>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED;'> Your Order Details :");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'> Invoice No. :");
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>" + dtt1.Rows[0]["invno"].ToString());
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'> Order Date :");
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>" + dtt1.Rows[0]["orderdate"].ToString());
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'> Order No. :");
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>" + dtt1.Rows[0]["orderno"].ToString());
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>Your Items List :");
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("<td  style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr style ='background-color:#F0EDED;'>");
            sb.Append("<td colspan = '5' style = 'height:20px; width :80%; padding-left : 15px;' " + ConvertDataTableToHTMLString(dttpodetails, "2", true, "2") + "    ");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED; line-height:10px;'> Total Point :Rs." + string.Format("{0:f}", dtt1.Rows[0]["totalbv"]));
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED; line-height:10px;'> Total Amount :Rs." + string.Format("{0:f}", dtt1.Rows[0]["totaldp"]));
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");



            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; color : #016887; padding-left:15px; background-color : #F0EDED'>");
            sb.Append("Happy Shopping");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; background-color : #F0EDED'");
            sb.Append("</td>");
            sb.Append("</tr>");



            sb.Append("<tr style = 'background-color:#016887;height:30px; width:90%'");
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>Sincerly");
            sb.Append("</td>");
            sb.Append("<tr style = 'background-color:#016887;height:30px;width:90%'");
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>Kavirr Retails Pvt. Ltd.");
            sb.Append("</td>");


            sb.Append("</table>");
            if (email != string.Empty)
            {

                string sendingimailid = companydetails.Rows[0][1].ToString();
                string sendingimailpass = companydetails.Rows[0][2].ToString();
                string sendingimailserver = companydetails.Rows[0][3].ToString();
                MailMessage Email = new MailMessage(sendingimailid, email);
                Email.IsBodyHtml = true;
                Email.Subject = "Welcome to Kavirr Retails, Your login Details";
                Email.Body = sb.ToString();



                System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(sendingimailid, sendingimailpass);
                System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(sendingimailserver);

                mailClient.UseDefaultCredentials = false;

                mailClient.Credentials = mailAuthentication;
                mailClient.Send(Email);


            }
            else
            {

            }
        }
        catch (Exception ex)
        {

        }


    }

    public string ConvertDataTableToHTMLString(DataTable dt, string fontsize, bool headers, string border)
    {
        StringBuilder sb = new StringBuilder();
        sb.Append("<table align = 'center' width = '100%' style='font-family:Verdana; font-size:0.7em;' St border='" + border + "'b>");
        if (headers)
        {
            foreach (DataColumn dc in dt.Columns)
            {
                string column = "";
                if (dc.ColumnName == "pname")
                {
                    column = "Item Name";
                    sb.Append("<td style = 'background-color:white; padding-left:5px; width:45%;'>" + column + "</td>");
                }
                if (dc.ColumnName == "dp")
                {
                    column = "DP";
                    sb.Append("<td align = 'Left' style = 'background-color:white; width:20%;'>" + column + "</td>");
                }
                if (dc.ColumnName == "Quantity")
                {
                    column = "Qty.";
                    sb.Append("<td align = 'Right' style = 'Padding-right:5px; width:25%; background-color:white;'>" + column + "</td>");
                }
                if (dc.ColumnName == "TotalAmount")
                {
                    column = "Total Amount";
                    sb.Append("<td align = 'Right' style = 'Padding-right:5px; width:10%; background-color:white'>" + column + "</td>");
                }
            }
            sb.Append("</tr>");
        }
        foreach (DataRow dr in dt.Rows)
        {
            sb.Append("<tr>");
            foreach (DataColumn dc in dt.Columns)
            {
                if (dc.ColumnName == "pname")
                {
                    dc.ColumnName = "Item Name";
                    sb.Append("<td align = 'left'  style='width:45%; padding-left:5px;  background-color : white'>" + dr[dc].ToString() + "</td>");
                }
                else if (dc.ColumnName == "dp")
                {
                    dc.ColumnName = "DP";
                    sb.Append("<td align = 'left'  style='width:45%; padding-left:5px;  background-color : white'>" + string.Format("{0:f}", dr[dc]) + "</td>");
                }
                else if (dc.ColumnName == "Quantity")
                {
                    dc.ColumnName = "Qty.";
                    sb.Append("<td align = 'Right'  style='width:10%; padding-left:5px;  background-color : white'>" + string.Format("{0:f}", dr[dc]) + "</td>");
                }
                else if (dc.ColumnName == "TotalAmount")
                {
                    dc.ColumnName = "Total Amount";
                    sb.Append("<td align = 'Right'  style='width:20%; padding-left:5px;  background-color : white'>" + string.Format("{0:f}", dr[dc]) + "</td>");
                }
                else
                {
                    sb.Append("<td align = 'Right' style='width:25%; padding-right:5px; background-color : white'>" + dr[dc].ToString() + "</td>");
                }
            }
            sb.Append("</tr>");
        }
        sb.Append("</table>");
        return sb.ToString();
    }

    private void sendEmailexception(string email)
    {
        try
        {
            DataTable companydetails = objDUT.GetDataTable("select com_logo,sendingmailid,sendingmailpass,sendinghost,com_phone from company_setting");
            StringBuilder sb = new StringBuilder();

            string Enloginid = email;


            sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; font-size:0.7em;' width='100%'>");

            sb.Append("<tr style = 'background-color:#016887;height:25px; width:90%'");
            sb.Append("<td style = 'color:white; colspan = '5' padding-left :30px;'> &nbsp; Hi Team,");
            sb.Append("</td>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED; line-height:10px;'>Your client have an exception in online process.");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; color : Black; padding-left:15px; background-color : #F0EDED'>");
            sb.Append("Exception is " + email + "");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");

 

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; color : #016887; padding-left:15px; background-color : #F0EDED'>");
            sb.Append("You can change the password later.");
            sb.Append("</td>");
            sb.Append("</tr>");

             

            sb.Append("<tr style = 'background-color:#016887;height:30px; width:90%'");
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>Sincerly");
            sb.Append("</td>");
            sb.Append("<tr style = 'background-color:#016887;height:30px;width:90%'");
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>Kavirr Retails Pvt. Ltd.");
            sb.Append("</td>");


            sb.Append("</table>");
            if (email != string.Empty)
            {

                string sendingimailid = companydetails.Rows[0][1].ToString();
                string sendingimailpass = companydetails.Rows[0][2].ToString();
                string sendingimailserver = companydetails.Rows[0][3].ToString();
                MailMessage Email = new MailMessage(sendingimailid, "nganba@alpssoftech.in");
                Email.IsBodyHtml = true;
                Email.Subject = "Exception Details";
                Email.Body = sb.ToString();



                System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(sendingimailid, sendingimailpass);
                System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(sendingimailserver);

                mailClient.UseDefaultCredentials = false;

                mailClient.Credentials = mailAuthentication;
                mailClient.Send(Email);


            }
            else
            {

            }
        }
        catch (Exception ex)
        {

        }


    }
    private void sendEmail(string email)
    {
        try
        {
            DataTable dtt1 = objDUT.GetDataTable("select mm.Custid, mm.custname,MM.custEmail,mm.Custpassword from Customer_master mm where mm.custid = " + Session["custID"] + "");
            DataTable companydetails = objDUT.GetDataTable("select com_logo,sendingmailid,sendingmailpass,sendinghost,com_phone from company_setting");

            StringBuilder sb = new StringBuilder();

            string Enloginid = email;


            sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; font-size:0.7em;' width='100%'>");

            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append(" <img src= " + companydetails.Rows[0][0] + " alt='Logo Kavirr Retails Ltd.' /></td>");
            sb.Append("</tr>");



            sb.Append("<tr style = 'background-color:#016887;height:25px; width:90%'");
            sb.Append("<td style = 'color:white; colspan = '5' padding-left :30px;'> &nbsp; Hi " + dtt1.Rows[0]["custname"] + ",");
            sb.Append("</td>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'");
            sb.Append("</td>");
            sb.Append("</tr>");




            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED;'>Thanks for creating your new Kavir Retails. account. You can start browsing and buying today. But before you do, we'd like to share a few tips to help you personalize and get the most out of your account");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED; line-height:10px;'>You can start browsing and buying today. But before you do, we'd like to share a few tips to help you personalize and get the most out of your account");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; color : Black; padding-left:15px; background-color : #F0EDED'>");
            sb.Append("Your Kavirr's User Id is " + dtt1.Rows[0][1] + "");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED; line-height:10px;'>Your User ID is shown when  you buy on Kavirr Retails. ");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; color : Black;  padding-left:15px; background-color : #F0EDED'>");
            sb.Append("Your First Password is Your Registered Mobile Number");
            sb.Append("</td>");
            sb.Append("</tr>");



            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; color : #016887; padding-left:15px; background-color : #F0EDED'>");
            sb.Append("You can change the password later.");
            sb.Append("</td>");
            sb.Append("</tr>");



            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; color : #016887; padding-left:15px; background-color : #F0EDED'>");
            sb.Append("In case you have question or need further assitance, call us on " + companydetails.Rows[0]["com_phone"] + ". We would be glad to help you");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; color : #016887; padding-left:15px; background-color : #F0EDED'>");
            sb.Append("Happy Shopping");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; background-color : #F0EDED'");
            sb.Append("</td>");
            sb.Append("</tr>");



            sb.Append("<tr style = 'background-color:#016887;height:30px; width:90%'");
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>Sincerly");
            sb.Append("</td>");
            sb.Append("<tr style = 'background-color:#016887;height:30px;width:90%'");
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>Kavirr Retails Pvt. Ltd.");
            sb.Append("</td>");


            sb.Append("</table>");
            if (email != string.Empty)
            {

                string sendingimailid = companydetails.Rows[0][1].ToString();
                string sendingimailpass = companydetails.Rows[0][2].ToString();
                string sendingimailserver = companydetails.Rows[0][3].ToString();
                MailMessage Email = new MailMessage(sendingimailid, email);
                Email.IsBodyHtml = true;
                Email.Subject = "Welcome to Kavirr Retails, Your login Details";
                Email.Body = sb.ToString();



                System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(sendingimailid, sendingimailpass);
                System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(sendingimailserver);

                mailClient.UseDefaultCredentials = false;

                mailClient.Credentials = mailAuthentication;
                mailClient.Send(Email);


            }
            else
            {

            }
        }
        catch (Exception ex)
        {

        }


    }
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
        }
    }

    protected void ddlbillingstate_SelectedIndexChanged(object sender, EventArgs e)
    {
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

    protected void ddlbillingdistrict_SelectedIndexChanged(object sender, EventArgs e)
    {
        bindcity(ddlbillingdistrict.SelectedValue);

    }
    protected void bindcity(string ctid)
    {
        DataTable dt2 = objDUT.GetDataTable("select  ctid,cityname from city  where active=1 and ctid=" + ctid + " order by cityname");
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
            ddlbillingdistrict.Items.Clear();
            ddlbillingdistrict.Items.Insert(0, "--Select District--");
            ddlbillingcity.Items.Clear();
            ddlbillingcity.Items.Insert(0, "--Select City--");
            txtbillingpin.Enabled = true;
            txtbillemail.Enabled = true;
            txtbillmobile.Enabled = true;
            txtbillingpin.Text = "";
            txtbillingname.Text = "";
            txtbillingaddress.Text = "";
            txtbillemail.Text = "";
            txtbillmobile.Text = "";
            fillstate();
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
                lbltaxrate.Text = "N/A";
                lbltaxamount.Visible = false;
                DataTable dt = objDUT.GetDataTable(@"select Gpoints=0,GMRP=cd.MRP,Gdiscount=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=isnull(cd.dp,cd.MRP),GtaxAmount=isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + hf_branch_SID.Value + ",isnull(cd.dp,cd.mrp)),0), GTRP=0,GTAmount=cd.dp*(cd.quantity*" + Convert.ToInt32(txtqty.Text) + "),GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + hf_branch_SID.Value + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(txtqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid=" + Pid.Value + " order by cd.dp desc");
                GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                GridView2.DataSource = dt;
                GridView2.DataBind();
                GridView2.Visible = true;
                trcombo.Visible = true;
            }
            else
            {
                lbltaxrate.Text = lbltaxrate.Text + "%";
            }
            
        }

    }
}