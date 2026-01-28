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
using System.Runtime.Serialization.Json;
using System.Web.Script.Serialization;

public partial class BO_offlineinvoiceBSP : System.Web.UI.Page
{

    //___________________product List__________________________
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> getproductList(string prefixText, int count, string contextKey)
    {
        List<string> productnames = new List<string>();


        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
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
    DataUtility_Service objDUT_Service = new DataUtility_Service();
    MemberMaster objMemberMaster = new MemberMaster();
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
        string url = webRoot + "BO/frmproducttransfer.aspx";

        if (Session["FRID"] != null)
        {

            Hf_Sessionval.Value = Convert.ToString(Session["FRID"]);
            hf_branch_SID.Value = objDUT.GetScalar("select sid from branch_master where brid=" + Hf_Sessionval.Value + "  ").ToString();
        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            ViewState["transferStatus"] = "1";
           // fillstate();
            otp.Visible = false;
            txtotp.Visible = false;
            imgbtnsendotp.Visible = false;
            txtotp1.Text = "";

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
            txtdp.Text = "";
            ViewState["pid"] = 0;
            fill_subcription_master();
            dt1 = new DataTable();
            dt1.Columns.Add("pid", typeof(int));
            dt1.Columns.Add("quantity", typeof(int));
            dt1.Columns.Add("totalquantity", typeof(int));
            dt1.Columns.Add("discountpercent", typeof(Decimal));
            int settinglimits = Convert.ToInt32(objDUT.GetScalar("select isnull(limits,0) from settings where caption='UnderMaintenance'"));
            if (settinglimits > 0)
            {
                contentPane.Visible = false;
                Response.Redirect("~/FRANCHISEE/Undermantance.aspx");
            }
            int RechargeCondition = Convert.ToInt32(objDUT.GetScalar("select  [dbo].[UDF_AccountStatus](" + Convert.ToInt64(Session["FRID"]) + ")").ToString());
            if (RechargeCondition > 0)
            {

                contentPane.Visible = false;
                divundermaintance.Visible = true;

                lbllockStore.Visible = true;
            }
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
            ddlcustomer.SelectedIndex = 1;

        }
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
        int associatedSUBID = Convert.ToInt32(objDUT_Service.GetScalar("select subid from subscription_master where subcode='" + SUBrelationCode + "'").ToString());
        ViewState["associatedSUBID"] = associatedSUBID.ToString();
        if (Convert.ToInt32(ddlcustomer.SelectedValue) == 1)
        {
            string APISubscription = "";
            if (Convert.ToInt32(ddlcustomer.SelectedValue) == 1)
            {
                APISubscription = "http://kansanworld.com/api_account_update.php?apikey=KANSONAKJNHUYBVCDSABVFVBXBBBBB&username=" + txtemailid.Text + "";
            }
            HttpWebRequest request1 = (HttpWebRequest)WebRequest.Create(APISubscription);
            request1.Credentials = CredentialCache.DefaultCredentials;
            WebResponse response1 = request1.GetResponse();
            Stream dataStream1 = response1.GetResponseStream();
            StreamReader reader1 = new StreamReader(dataStream1);
            string responseFromServer1 = reader1.ReadToEnd();
            JavaScriptSerializer serializer = new JavaScriptSerializer();
            dynamic item = serializer.Deserialize<object>(responseFromServer1);
            string status = item["Status"];

            if (status == "1")
            {
                Session["newuser"] = "1";
                SqlParameter[] arrParam = new SqlParameter[13];


                arrParam[0] = new SqlParameter("@name", SqlDbType.VarChar, 200);
                arrParam[0].Value = item["Name"].ToString();
                arrParam[1] = new SqlParameter("@mobile", SqlDbType.VarChar, 200);
                arrParam[1].Value = item["MobileNo"].ToString();
                arrParam[2] = new SqlParameter("@mail", SqlDbType.VarChar, 200);
                arrParam[2].Value = item["EmailId"].ToString() == "" ? txtemailid.Text : item["EmailId"].ToString();
                arrParam[3] = new SqlParameter("@state", SqlDbType.VarChar, 200);
                arrParam[3].Value = item["State"].ToString();
                arrParam[4] = new SqlParameter("@city", SqlDbType.VarChar, 200);
                arrParam[4].Value = item["City"].ToString();
                arrParam[5] = new SqlParameter("@address", SqlDbType.VarChar, 200);
                arrParam[5].Value = item["Address"].ToString();
                arrParam[6] = new SqlParameter("@pincode", SqlDbType.VarChar, 200);
                arrParam[6].Value = item["Pincode"].ToString();
                arrParam[7] = new SqlParameter("@LandMark", SqlDbType.VarChar, 200);
                arrParam[7].Value = item["Topup Status"].ToString();
                arrParam[8] = new SqlParameter("@password", SqlDbType.VarChar, 200);
                arrParam[8].Value = item["Account Status"].ToString();
                arrParam[9] = new SqlParameter("@intresult", SqlDbType.Int);
                arrParam[9].Direction = ParameterDirection.Output;
                arrParam[10] = new SqlParameter("@District", SqlDbType.VarChar, 200);
                arrParam[10].Value = "";
                arrParam[11] = new SqlParameter("@subid", SqlDbType.Int);
                if (Session["SubID"] != null)
                {
                    arrParam[11].Value = Convert.ToInt32(Session["SubID"]);
                }
                else
                {
                    arrParam[11].Value = 1;
                }
                arrParam[12] = new SqlParameter("@Custloginid", SqlDbType.VarChar, 200);
                arrParam[12].Value = txtemailid.Text;
                int regno = objDUT.ExecuteSqlSP(arrParam, "addmember");
                Session["MaxReg"] = regno;
                Session["custID"] = regno;
                Session["custStatus"] = item["Topup Status"].ToString();
                Session["MloginiD"] = txtemailid.Text.Trim();
                Session["tablename"] = "member_master";
                Session["SubID"] = ddlcustomer.SelectedValue;
                hd_company.Value = ddlcustomer.SelectedValue;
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
            string firquery = "select membership=1,custname,custState,custCity,custaddress,sid,ctid,custzip,custMobile,custEmail from customer_master where custid=" + Session["MaxReg"] + "";
            DataTable dtD = objDUT_Service.GetDataTable(firquery);
            if (dtD.Rows.Count > 0)
            {

                txtbillingname.Text = dtD.Rows[0]["custname"].ToString();
                Lblloginid.Text = txtemailid.Text.ToString();
                txtbillingaddress.Text = dtD.Rows[0]["custaddress"].ToString();
                ddlbillingstate.Text = dtD.Rows[0]["custState"].ToString();

                // ddlbillingdistrict.SelectedValue = dtD.Rows[0]["distid"].ToString();
                //DataTable dt2 = objDUT_Service.GetDataTable("select  ctid,cityname from city  where Active=1 and ctid=" + dtD.Rows[0]["ctid"].ToString() + "  order by cityname");
                //if (dt2.Rows.Count > 0)
                //{
                //    ddlbillingcity.Items.Clear();
                //    ddlbillingcity.DataSource = dt2;
                //    ddlbillingcity.DataTextField = "cityname";
                //    ddlbillingcity.DataValueField = "ctid";

                //    ddlbillingcity.DataBind();
                //}
                //ddlbillingcity.Items.Insert(0, new ListItem("--Select City--"));

                ddlbillingcity.Text = dtD.Rows[0]["custCity"].ToString();
                txtbillingpin.Text = dtD.Rows[0]["custzip"].ToString();
                txtbillmobile.Text = dtD.Rows[0]["custMobile"].ToString();
                lblcontactno.Text = dtD.Rows[0]["custMobile"].ToString();
                lblcustname.Text = dtD.Rows[0]["custname"].ToString();
                if (dtD.Rows[0]["custEmail"].ToString().Trim() == "")
                {
                    txtbillemail.Text = txtemailid.Text.Trim();
                    // int mreg = objDUT_Service.ExecuteSql("update member_master set emailid='" + txtbillemail.Text.Trim() + "' where loginid='" + txtemailid.Text.Trim() + "'");
                }
                else
                {
                    txtbillemail.Text = dtD.Rows[0]["custEmail"].ToString();
                }



                int membership = Convert.ToInt32(dtD.Rows[0]["membership"].ToString());
                Session["MType"] = membership;
                ViewState["Mobile"] = dtD.Rows[0]["custMobile"].ToString();
                ViewState["name"] = dtD.Rows[0]["custName"].ToString();

                double subs_dis_rate = 0;
                ViewState["subs_dis_rate"] = subs_dis_rate.ToString();
                hf_subs_dis_rate.Value = subs_dis_rate.ToString();
                double displayDiscountupTo = (subs_dis_rate / 100) * Convert.ToDouble(objDUT.GetScalar("select displayDiscount from subscription_master where subid=" + ddlcustomer.SelectedValue.ToString() + ""));
                lblmembership.Text = string.Format("{0:f}", displayDiscountupTo);

                ////------------- Previous BV ------
                //decimal MaxbillingBV = Convert.ToDecimal(objDUT.GetScalar("select isnull(LIMITS,0) from settings where caption='MaxBillingBV'"));
                //decimal CurrentMonthBV = Convert.ToDecimal(objDUT_Service.GetScalar("select dbo.UDF_GetCurrentPBV(" + Session["MaxReg"] + ")"));
                //if (CurrentMonthBV >= MaxbillingBV)
                //{
                //    lblMsg.Text = "Your limit crossed for a month purchase !!(Limit: Max " + MaxbillingBV + " BV/Month)";
                //    LblmsgSource.Text = "Your limit crossed for a month purchase !!(Limit: Max " + MaxbillingBV + " BV/Month)";
                //    ViewState["transferStatus"] = "0";
                //}
                //lblPreviousBV.Text = string.Format("{0:f3}", objDUT_Service.GetScalar("select dbo.UDF_GetCurrentPBV(" + Session["MaxReg"] + ")"));
            }
            int inum = Convert.ToInt32(objDUT_Service.GetScalar("select count(*) from subscription_master where subcode='NS'"));
            if (inum > 0)
            {
                ViewState["GrahakKavirrID"] = Convert.ToString(objDUT_Service.GetScalar("select subID from subscription_master where subcode='NS'"));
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
        //if (txtbillemail.Text == "")
        //{
        //    lblMsg.Text = "Enter Email Id";
        //    return;
        //}
        if (txtbillmobile.Text == "")
        {
            lblMsg.Text = "Enter Mobile No.";
            return;
        }
        if (chkbycash.Checked == true)
        {
            Save_2();
        }
        if (txtqty.Text == "")
        {
            lblMsg.Text = "Enter Product Quantity You want to purchase";
            return;
        }
        else
        {

            int productID = Convert.ToInt32(objDUT.GetScalar("select pid from store_inventory_master where barcode='" + txtbarcode.Text.Trim() + "'").ToString());
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(Session["FRID"]), Convert.ToInt32(productID), "QuantityInStock");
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
            //------------- Previous BV ------
            //decimal MaxbillingBV = Convert.ToDecimal(objDUT.GetScalar("select isnull(LIMITS,0) from settings where caption='MaxBillingBV'"));
            //decimal CurrentMonthBV = Convert.ToDecimal(objDUT_Service.GetScalar("select dbo.UDF_GetCurrentPBV(" + Session["MaxReg"] + ")"));
            //if ((CurrentMonthBV + Convert.ToDecimal(GetTBV())) >= MaxbillingBV)
            //{
            //    lblMsg.Text = "You can't purchase more than " + MaxbillingBV + " BV/Month !!";
            //    LblmsgSource.Text = "You can't purchase more than " + MaxbillingBV + " BV/Month !!";
            //    ViewState["transferStatus"] = "0";
            //}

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
    //public void FillDLLDate()
    //{
    //    for (int i = 2010; i <= Convert.ToInt32(System.DateTime.Today.Year); i++)
    //    {
    //        ddlFromYear.Items.Add(i.ToString());
    //    }
    //    for (int j = 1; j <= 12; j++)
    //    {
    //        ddlFromMonth.Items.Add(j.ToString());
    //    }
    //    ddlFromMonth.SelectedIndex = DateTime.Now.Month - 1;
    //    for (int k = 1; k <= 31; k++)
    //    {
    //        ddlFromDay.Items.Add(k.ToString());
    //    }
    //    ddlFromDay.SelectedIndex = DateTime.Now.Day - 1;
    //    ddlFromYear.SelectedValue = DateTime.Now.Year.ToString();
    //}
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

                    if (Session["Custstatus"].ToString() == "Paid")
                    {
                        myrow["totalpoints"] = Convert.ToDouble(txtbv.Text.Trim()) * q;
                        myrow["Amount"] = Convert.ToDouble(txtdp.Text.Trim()) * q;
                    }
                    else
                    {
                        myrow["totalpoints"] = Convert.ToDouble(objDUT.GetScalar("select isnull(pv,0) from product_master where pcode='" + myrow["Pcode"] + "'")) * q;
                        myrow["Amount"] = Convert.ToDouble(txtmrp.Text.Trim()) * q;
                    }

                    myrow["MRP"] = Convert.ToDecimal(txtmrp.Text.Trim());
                    //  ViewState["mrp"]=myrow["MRP"];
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
                // myrow["totalpoints"] = Convert.ToDouble(txtbv.Text.Trim()) * q;
                // myrow["Amount"] = Convert.ToDouble(txtdp.Text.Trim()) * q;
                if (Session["Custstatus"].ToString() == "Paid")
                {
                    myrow["totalpoints"] = Convert.ToDouble(txtbv.Text.Trim()) * q;
                    myrow["Amount"] = Convert.ToDouble(txtdp.Text.Trim()) * q;

                }
                else
                {
                    myrow["totalpoints"] = Convert.ToDouble(objDUT.GetScalar("select isnull(pv,0) from product_master where pcode='" + myrow["Pcode"] + "'")) * q;
                    myrow["Amount"] = Convert.ToDouble(txtmrp.Text.Trim()) * q;
                }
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
        txtbarcode.Text = "";
        txtmrp.Text = "0";
        lblofferprice.Text = "0";
        txtproductname.Text = "";
        txtdp.Text = "0";
        txtbv.Text = "0";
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
                // ViewState["mrp"] = mrp;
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


    List<Product> productList = new List<Product>();
    protected void btnsave_Click(object sender, ImageClickEventArgs e)
    {

       
        decimal a = Convert.ToDecimal(txtpayamount1.Text);
        decimal b = Convert.ToDecimal(txtpayamount2.Text);

        decimal c = Convert.ToDecimal(GetDP());
        if (a+b < c)
        {
            errortext.Text = "<strong>Required, </strong> Please enter valid Amount.!";
            return;
        }
        if (b>0)
        {
           
                if (!objDUT.IsExist("select count(*) from APP_OTP where OTPCODE='" + txtotp.Text + "' and usedstatus=0 and purpose='Checkout' and MobileNo=" + txtbillmobile.Text + ""))
                {
                    errortext.Text = "<strong>Required ,</strong> Please enter valid OTP";
                    return;
                }
        }
        btnsave.Enabled = false;
        hfcount.Value = "1";
        if (Convert.ToInt16(objDUT_Service.GetScalar("select limits from settings where caption='UnderMaintenance'")) != 0)
        {
            Response.Redirect("~/UnderMaintenance.aspx", true);
        }

        if (dropdownlist1.SelectedValue == "0")
        {
            paymsg.ForeColor = System.Drawing.Color.Red;
            paymsg.Text = "Please Select Payment Mode !!";
            return;
        }
        int exp = 0;
        try
        {
            //----------------------------------------------------------------------
            productSave objProductManagement = new productSave();
            //_________________ Add product in list_________________________________
            int totalquantity1 = 0;
            Double TotalTaxamt = 0;
            foreach (RepeaterItem row in GridView1.Items)
            {
                Product product = new Product();
                Label txtqty = row.FindControl("txtqty") as Label;
                totalquantity1 = totalquantity1 + Convert.ToInt32(txtqty.Text);

                int quantityondemand = (Convert.ToInt32(txtqty.Text));
                if (Convert.ToInt32(txtqty.Text) != 0)
                {
                    HiddenField hdPID = row.FindControl("Pid") as HiddenField;
                    HiddenField discountper = row.FindControl("HDMDpercentage") as HiddenField;
                    Label lbltaxrate = (Label)row.FindControl("lbltaxrate");
                    Label lbltaxamount = (Label)row.FindControl("lbltaxamount");
                    Label lblUnitPrice = (Label)row.FindControl("lblUnitPrice");
                    TotalTaxamt = +Convert.ToDouble(lbltaxamount.Text.Trim());

                    product.ProductID = Convert.ToInt32(hdPID.Value);
                    product.Quantity = Convert.ToInt32(txtqty.Text);
                    product.Discount = Convert.ToDecimal(discountper.Value);
                    if (lbltaxrate.Text.Trim() == "N/A")
                    {
                        product.Taxrat = Convert.ToDecimal(0);
                        product.Taxamt = Convert.ToDecimal(0);
                    }
                    else
                    {
                        string[] taxratefrom = lbltaxrate.Text.Trim().Split('%');
                        product.Taxrat = Convert.ToDecimal(taxratefrom[0].ToString());
                        product.Taxamt = Convert.ToDecimal(lbltaxamount.Text.Trim());
                    }
                    product.UnitPrice = Convert.ToDecimal(lblUnitPrice.Text.Trim());

                }
                productList.Add(product);
            }
            //--------------------------Billing  details
            string bname = txtbillingname.Text;
            string baddress = txtbillingaddress.Text;
            int bstateid = 0;// Convert.ToInt32(ddlbillingstate.SelectedValue);
            int bdistid = Convert.ToInt32(0);
            int bcityid = 0;// Convert.ToInt32(ddlbillingcity.SelectedValue);
            string bpincode = txtbillingpin.Text;
            string bemailid = txtbillemail.Text.Trim();
            string bcontactno = txtbillmobile.Text;
            //--------------------------Shipping Details
            string sname = txtbillingname.Text;
            string saddress = txtbillingaddress.Text;
            int sstateid = 0;// Convert.ToInt32(ddlbillingstate.SelectedValue);
            int sdistid = Convert.ToInt32(0);
            int scityid = 0;// Convert.ToInt32(ddlbillingcity.SelectedValue);
            string spincode = txtbillingpin.Text;
            string semailid = txtbillemail.Text.Trim();
            string scontactno = txtbillmobile.Text;


            int pstatus = 0;
            string name = lblcustname.Text;

            int MType;
            MType = Convert.ToInt32(Session["MType"].ToString());

            string paymentmode = dropdownlist1.SelectedItem.Text;
            string referenceno, bankname;
            if (dropdownlist1.SelectedItem.Text == "Cash" || dropdownlist1.SelectedItem.Text == "Credit Card")
            {
                referenceno = "";
                bankname = "";
            }
            else
            {
                referenceno = " ";
                bankname = " ";
            }
            HttpRequest request = base.Request;
            string ipaddress = request.UserHostAddress;
            string invoicetype = " ";
            string epinno = " ";
            int kid = 0;
            string currency = objDUT.GetScalar("select currency from company_setting").ToString();
            int brid = Convert.ToInt32(Session["FRID"].ToString());
            int intResult = 0;


            int totalQ = Convert.ToInt32(ViewState["no_of_qty"]);
            Decimal totalME = Convert.ToDecimal(ViewState["tme"]);
            Decimal totalDISCOUNT = Convert.ToDecimal(ViewState["tdiscount"]);
            Decimal totalMRP = Convert.ToDecimal(ViewState["tmrp"]);
            //ViewState["mrp"] = totalMRP;
            Decimal totaldp = Convert.ToDecimal(ViewState["TotalAmount"]);
            int regno = Convert.ToInt32(Session["MaxReg"].ToString());
            int custid = Convert.ToInt32(Session["custID"]);
            //---------------------------Is session["custid"] is null
            if (Session["MloginiD"] != null)
            {
                invoicetype = "Offline"; 
                intResult = objProductManagement.SaveProductInformation(
                productList, regno, Convert.ToDecimal(totaldp), Convert.ToDecimal(totaldp), Convert.ToDecimal(0), 0, Convert.ToDecimal(totalDISCOUNT),
                paymentmode.Trim(), referenceno.Trim(), bankname.Trim(), 1, 1, ipaddress, 0, totalQ, brid, sstateid, scityid, sdistid, bstateid, bcityid, bdistid, saddress, baddress, spincode, bpincode, bcontactno, scontactno, invoicetype,
                epinno, kid, MType, 0, Convert.ToInt64(Session["custID"]), semailid, bemailid, sname, bname, currency, totalME, Convert.ToDecimal(ViewState["subs_dis_rate"].ToString()), Convert.ToInt32(ViewState["associatedSUBID"].ToString()), TotalTaxamt, Convert.ToInt32(ViewState["transferStatus"]));
                if (intResult > 0)
                {
                    try
                    {
                        DataTable _dt = objDUT.GetDataTable("select Orderno,invno=isnull(invno,'N/A'),orderdate=CONVERT(VARCHAR(11),orderdate,20),totalamount=(totalamount+Discount),totalbv=isnull(totalme,0),totalpv=isnull(totalpv,0),totaldp=isnull(DPAmount,0),paymentmode from Product_order where mpoid='" + intResult + "'");
                        if (_dt.Rows.Count > 0)
                        {
                            if (chkbycash.Checked == false)
                            {
                                string Walletbalance = "0.00";
                                objDUT.ExecuteSql("insert into save_order_api values(" + Convert.ToInt64(Session["custID"]) + ",'" + Session["MloginiD"] + "','" + _dt.Rows[0]["orderno"] + "','" + _dt.Rows[0]["invno"] + "'," + Convert.ToDecimal(_dt.Rows[0]["totalamount"]) + "," + Convert.ToDecimal(_dt.Rows[0]["totaldp"]) + "," + Convert.ToDecimal(_dt.Rows[0]["totalbv"]) + "," + Convert.ToDecimal(_dt.Rows[0]["totalpv"]) + ",'" + _dt.Rows[0]["paymentmode"] + "',1,'" + Session["custStatus"] + "')");
                                //string APISubscription = "http://kansanworld.com/api_account_update.php?apikey=KANSONLDKDJDHTWRWERQSGFSGDDDDD&username=" + Session["Mloginid"] + "&OrderNo=" + _dt.Rows[0]["orderno"] + "&Orderdate=" + _dt.Rows[0]["orderdate"] + "&InvoiceNo=" + _dt.Rows[0]["invno"] + "&TotalAmount=" + _dt.Rows[0]["totalamount"] + "&TotalBV=" + _dt.Rows[0]["totalbv"] + "&PaymentMode=" + _dt.Rows[0]["paymentmode"] + "";
                                string APISubscription = "http://kansanworld.com/api_account_update.php?apikey=KANSONLDKDJDHTWRWERQSGFSGDDDDD&username=" + Session["Mloginid"] + "&OrderNo=" + _dt.Rows[0]["orderno"] + "&Orderdate=" + _dt.Rows[0]["orderdate"] + "&InvoiceNo=" + _dt.Rows[0]["invno"] + "&TotalMRPAmount=" + _dt.Rows[0]["totalamount"] + "&TotalDPAmount=" + _dt.Rows[0]["totaldp"] + "&TotalBV=" + _dt.Rows[0]["totalbv"] + "&TotalPV=" + _dt.Rows[0]["totalpv"] + "&Walletbalance="+ Walletbalance + "&PaymentMode=" + _dt.Rows[0]["paymentmode"] + "";
                                HttpWebRequest request1 = (HttpWebRequest)WebRequest.Create(APISubscription);
                                request1.Credentials = CredentialCache.DefaultCredentials;
                                WebResponse response1 = request1.GetResponse();
                                Stream dataStream1 = response1.GetResponseStream();
                                StreamReader reader1 = new StreamReader(dataStream1);
                                string responseFromServer1 = reader1.ReadToEnd();
                                JavaScriptSerializer serializer = new JavaScriptSerializer();
                                dynamic item = serializer.Deserialize<object>(responseFromServer1);
                                string status = item["Status"];
                                if (item["Status"] == "1")
                                {
                                    int iUpdate = objDUT.ExecuteSql("Update Product_order set ThirdPartyTransfer=1 where mpoid=" + intResult + "");
                                }
                            }
                            if (_dt.Rows[0]["orderno"].ToString() != "")
                            {
                                string strUrl = "http://www.smsleads.in/pushsms.php?username=kansanworld&password=jaiganesha&sender=KANSAN&numbers=" + ViewState["Mobile"].ToString() + "&message=Dear, " + ViewState["name"] + ", Thanks for your purchasing your orderno is  " + _dt.Rows[0]["orderno"].ToString() + " with Amount " + string.Format("{0:f}", _dt.Rows[0]["totalamount"]) + " Thanks & Regards, KansanWorld Team.!";
                                WebRequest requestmessage = HttpWebRequest.Create(strUrl);
                                HttpWebResponse response = (HttpWebResponse)requestmessage.GetResponse();
                            }
                          
                        }
                    }
                    catch
                    {

                    }
                }
            }
           

            if (intResult > 0)
            {
                exp = 1;
                lblAddtolist.Text = "";
                Response.Redirect("PrintOption.aspx?id=" + intResult);
            }
        }
        catch (Exception ex)
        {
            btnsave.Enabled = true;
            paymsg.Text = "Error: Technical/OutOfStcok !";
        }
    }
    public void Save_2()
    {
        string SUBrelationCode = objDUT.GetScalar("select RelationCode from subscription_master where subid=" + ddlcustomer.SelectedValue + "").ToString();
        int associatedSUBID = Convert.ToInt32(objDUT_Service.GetScalar("select subid from subscription_master where subcode='" + SUBrelationCode + "'").ToString());
        ViewState["associatedSUBID"] = associatedSUBID.ToString();
        SqlParameter[] arrParam = new SqlParameter[13];
        arrParam[0] = new SqlParameter("@name", SqlDbType.VarChar, 200);
        arrParam[0].Value = txtbillingname.Text == "" ? "N/A" : txtbillingname.Text;
        arrParam[1] = new SqlParameter("@mobile", SqlDbType.VarChar, 200);
        arrParam[1].Value = txtbillmobile.Text == "" ? "N/A" : txtbillmobile.Text; ;
        arrParam[2] = new SqlParameter("@mail", SqlDbType.VarChar, 200);
        arrParam[2].Value = txtbillemail.Text == "" ? "N/A" : txtbillemail.Text; ;
        arrParam[3] = new SqlParameter("@state", SqlDbType.VarChar, 200);
        arrParam[3].Value = "N/A";
        arrParam[4] = new SqlParameter("@city", SqlDbType.VarChar, 200);
        arrParam[4].Value = "N/A";
        arrParam[5] = new SqlParameter("@address", SqlDbType.VarChar, 200);
        arrParam[5].Value = "N/A";
        arrParam[6] = new SqlParameter("@pincode", SqlDbType.VarChar, 200);
        arrParam[6].Value = "N/A";
        arrParam[7] = new SqlParameter("@LandMark", SqlDbType.VarChar, 200);
        arrParam[7].Value = "Paid";
        arrParam[8] = new SqlParameter("@password", SqlDbType.VarChar, 200);
        arrParam[8].Value = "N/A";
        arrParam[9] = new SqlParameter("@intresult", SqlDbType.Int);
        arrParam[9].Direction = ParameterDirection.Output;
        arrParam[10] = new SqlParameter("@District", SqlDbType.VarChar, 200);
        arrParam[10].Value = "N/A";
        arrParam[11] = new SqlParameter("@subid", SqlDbType.Int);
        if (Session["SubID"] != null)
        {
            arrParam[11].Value = Convert.ToInt32(Session["SubID"]);
        }
        else
        {
            arrParam[11].Value = 1;
        }
        arrParam[12] = new SqlParameter("@Custloginid", SqlDbType.VarChar, 200);
        arrParam[12].Value = txtemailid.Text;
        int regno = objDUT.ExecuteSqlSP(arrParam, "addmember");
        Session["MaxReg"] = regno;
        Session["custID"] = regno;
        Session["custStatus"] = "Paid";
        Session["MloginiD"] = txtemailid.Text.Trim();
        Session["tablename"] = "member_master";
        Session["SubID"] = ddlcustomer.SelectedValue;
        hd_company.Value = ddlcustomer.SelectedValue;
        getmemberinfo();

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

    

    protected void chksame_CheckedChanged(object sender, EventArgs e)
    {
        if (chksame.Checked == true)
        {
            txtbillingname.Enabled = false;
            txtbillingaddress.Enabled = false;
            ddlbillingstate.Enabled = false;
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
            //ddlbillingdistrict.Enabled = true;
            ddlbillingcity.Enabled = true;
            // ddlbillingdistrict.Items.Clear();
            //ddlbillingdistrict.Items.Insert(0, "--Select District--");
            //ddlbillingcity.Items.Clear();
            //ddlbillingcity.Items.Insert(0, "--Select City--");
            txtbillingpin.Enabled = true;
            txtbillemail.Enabled = true;
            txtbillmobile.Enabled = true;
            txtbillingpin.Text = "";
            txtbillingname.Text = "";
            txtbillingaddress.Text = "";
            txtbillemail.Text = "";
            txtbillmobile.Text = "";
        }
    }
    protected void btncancel_Click(object sender, ImageClickEventArgs e)
    {
        clear();
    }
    protected void btncancel_Click1(object sender, ImageClickEventArgs e)
    {
        dropdownlist1.SelectedValue = "1";
        txtpayamount1.Text = "0.00";
        txtpayamount2.Text = "0.00";
        txtpaychangedue1.Text = "0.00";
        otp.Visible = false;
        txtotp.Visible = false;
        imgbtnsendotp.Visible = false;
        //Session.Remove("Data");
        //Response.Redirect("Default.aspx");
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

    protected void chkbycash_CheckedChanged(object sender, EventArgs e)
    {
        enable1();
    }
    public void enable1()
    {
        if (chkbycash.Checked == true)
        {
            txtbillingname.Enabled = true;
            txtbillmobile.Enabled = true;
            txtbillemail.Enabled = true;
            txtemailid.Text = "By Cash";
            txtemailid.Enabled = false;
            btnsubmit.Enabled = false;
            txtbillingname.Text = "";
            txtbillmobile.Text = "";
            txtbillemail.Text = "";
            txtbillingaddress.Text = "";
            ddlbillingstate.Text = "";
            ddlbillingcity.Text = "";
            txtbillingpin.Text = "";
            txtpayamount2.Text = "0.00";
            payment.Visible = false;
        }
        else if (chkbycash.Checked == false)
        {

            txtbillingname.Enabled = false;
            txtbillmobile.Enabled = false;
            txtbillemail.Enabled = false;
            txtemailid.Enabled = true;
            txtemailid.Text = "";
            btnsubmit.Enabled = true;
            txtbillingname.Text = "";
            txtbillmobile.Text = "";
            txtbillemail.Text = "";
            txtbillingaddress.Text = "";
            ddlbillingstate.Text = "";
            ddlbillingcity.Text = "";
            txtbillingpin.Text = "";
            payment.Visible = true;
        }
    }
    protected void txtpayamount1_TextChanged(object sender, EventArgs e)
    {
        if (txtpayamount1.Text != "")
        {
            decimal amount1 = Convert.ToDecimal(txtpayamount1.Text);
            decimal amount2 = Convert.ToDecimal(GetDP());
          //  ViewState["mrp"] = amount2;
            if (amount1 >= amount2)
            {
                payment.Visible = false;
                txtpayamount2.Text = "0.00";
                decimal diff = amount1 - amount2;
                txtpaychangedue1.Text = string.Format("{0:N0}", diff);
            }
            else if (txtemailid.Text=="By Cash" && amount1<amount2)
            {
                payment.Visible = false;
              
            }
        }
        else
        {
            txtpaychangedue1.Text = "00";
        }

    }
    protected void imgbtnsendotp_Click(object sender, ImageClickEventArgs e)
    {
        string balance = String.Format("{0:f}", CurrentBalance.getWalletBalance(Session["MloginiD"].ToString()));
        decimal wallet = Convert.ToDecimal(balance);
        decimal amount2=Convert.ToDecimal(txtpayamount2.Text);

        if(dropdownlist2.SelectedValue=="1" && amount2<=wallet)
        {
             sendOTP();
             txtotp1.Text = Convert.ToString(objDUT.GetScalar("select top 1 otpcode from app_otp order by otpid desc"));
             labelprint.Text = "<strong>Required,</strong>OTP Generated Successfully.!";
        }
        else
        {
            errortext.Text = "<strong>Required ,</strong>Insufficient Ballance In your Wallet.!";
        }
      
    }
    public int sendOTP()
    {
        int res = 0;
        string mobile = txtbillmobile.Text;
        string editdetail = "USP_SETOTP_CHECKOUT";
        SqlParameter[] arrParam = new SqlParameter[5];
        arrParam[0] = new SqlParameter("@intResult", SqlDbType.Int, 4);
        arrParam[0].Direction = ParameterDirection.Output;
        arrParam[1] = new SqlParameter("@mobile", SqlDbType.VarChar, 20);
        arrParam[1].Value = mobile;
        arrParam[2] = new SqlParameter("@Usedstatus", SqlDbType.Int);
        arrParam[2].Value = 0;
        arrParam[3] = new SqlParameter("@Ipaddress", SqlDbType.VarChar, 100);
        arrParam[3].Value = "1::";
        arrParam[4] = new SqlParameter("@What", SqlDbType.VarChar, 100);
        arrParam[4].Value = "Checkout";
        int intResult = objDUT.ExecuteSqlSP(arrParam, editdetail);
        if (intResult == 1)
        {
            string query = "select top 1 OTPCODE from APP_OTP where Usedstatus=0 and MobileNo='" + mobile + "' and purpose='Checkout'";
            string OTP = Convert.ToString(objDUT.GetScalar(query));
            string msg = "Dear user, your OTP for payment process is " + OTP + "  Regards, Kansan Team";
            string strUrl = "http://www.smsleads.in/pushsms.php?username=kansanworld&password=jaiganesha&sender=KANSAN&numbers=7428488865&message=" + msg + "";
            WebRequest requestmessage = HttpWebRequest.Create(strUrl);
            HttpWebResponse response = (HttpWebResponse)requestmessage.GetResponse();
            errortext.Text = "<strong>Required ,</strong> OTP sent successfully.!";
            //errordiv.Visible = true;
            res = 1;
        }

        return res;
    }
    protected void dropdownlist1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtpayamount1.Text = "0.00";
        txtpayamount2.Text = "0.00";
        txtpaychangedue1.Text = "0.00";
        txtotp.Visible = false;
        otp.Visible = false;
        imgbtnsendotp.Visible = false;
        txtotp1.Text = "";
    }
    protected void dropdownlist2_SelectedIndexChanged(object sender, EventArgs e)
    {
        if(dropdownlist2.SelectedItem.Text=="Wallet")
        {
            txtpayamount2.Enabled = true;
            otp.Visible = true;
            txtotp.Visible = true;
            imgbtnsendotp.Visible = true;
        }
        else
        {
            txtpayamount2.Enabled = false; ;
            otp.Visible = false;
            txtotp.Visible = false;
            imgbtnsendotp.Visible = false;
        }
    }
}


