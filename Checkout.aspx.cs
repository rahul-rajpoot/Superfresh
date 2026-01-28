using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using Shopping;
using System.Text;
using System.Configuration;
using System.Security.Cryptography;
public partial class checkout : System.Web.UI.Page
{
    public string action1 = string.Empty;
    public string hash1 = string.Empty;
    public string txnid1 = string.Empty;
    List<Product> productList = new List<Product>();
    DataUtility objdut = new DataUtility();
    DataUtility_Service objdut_service = new DataUtility_Service();
   productSave objproductsave = new productSave();
   string webroot = ConfigurationManager.AppSettings["webRoot"];
    string webRootProduct = System.Configuration.ConfigurationManager.AppSettings["webRootProduct"];
    DataTable dt1;
    int ismember = 0;
    int brid = 0;
    int intResult = 0;
    double ShipCharge = 0;
    string currency=string.Empty;
	string ReturnUrl = null ;
    string sName = string.Empty, saddress = string.Empty, spincode = string.Empty, smobile = string.Empty, sEmail = string.Empty;
    int sstate = 0, sdistrict = 0, scity=0;
    //-------Billing Details
    string bName = string.Empty, baddress = string.Empty, bpincode = string.Empty, bMobile = string.Empty, bEmail = string.Empty;
    int bstate = 0, bdistrict = 0, bcity=0;   
    

    protected void Page_Load(object sender, EventArgs e)
     {
        if (Session["MaxReg"] != null)
         {
            Response.Redirect("login.aspx");
         }
		 
       if(Session["cartdetails"]==null)
       {
           table8.Visible = true;
           table2.Visible = false;
           table3.Visible = false;
           table4.Visible = false;
           table5.Visible = false;
           table1.Visible = false;
           table6.Visible = false;
           table7.Visible = false;
           
       }
       else
       { 

            if (!IsPostBack)
            {

                Shippingfillstate();
                billingfillstate();
                CheckQueryStrint();
                txtpaydate.Text = DateTime.UtcNow.ToShortDateString();
                bindstockpoint();
                bindcartdetailsandprice();

                table2.Visible = false;
                table3.Visible = false;
                table4.Visible = false;
                table5.Visible = false;

                if (Session["MaxReg"] != null)
                {
                    table8.Visible = false;
                    table4.Visible = true;
                    table1.Visible = false;
                    binddefaultdetails(Convert.ToInt64(Session["MaxReg"]));
                    // binddefaultdetails(1);

                }
            
            else
            {
                //Response.Redirect("~/login.aspx");
                Response.Redirect("login.aspx");
            }
            if (Session["currency"] != null)
            {
                lblcurrency1.Text = Session["currency"].ToString();
                lblcurrency2.Text = Session["currency"].ToString();
                lblcurrency3.Text = Session["currency"].ToString();
                lblcurrency4.Text = Session["currency"].ToString();
                lblcurrencysymbol.Text = Session["currency"].ToString();
            }
            else
            {
               // Session["currency"] = objdut.GetScalar("select currency from company_setting").ToString();
            }
        }
        if (Session["currency"] != null)
        {
            currency = Session["currency"].ToString();
        }
     
    }
    }
    protected void bindstockpoint()
    {
        if (ddlstatett.SelectedIndex > 0)
        {
            DataTable dtstockpoint = objdut.GetDataTable("select brid,(brname+'-'+brcode+' ('+d.distname+')') as bname from Branch_master b,district d where b.distid=d.distid and franchisee in(0,1) and bractive=1 and b.sid='" + ddlstatett.SelectedValue + "' order by brname asc");
            if (dtstockpoint.Rows.Count > 0)
            {
                ddlstockpoint.DataSource = dtstockpoint;
                ddlstockpoint.DataTextField = "bname";
                ddlstockpoint.DataValueField = "brid";
                ddlstockpoint.DataBind();
                ddlstockpoint.Items.Insert(0, "--select--");
            }
            else
            {
                //ddlstockpoint.Items.Clear();
            }
        }
        //else
        //{
        //    DataTable dtstockpoint = objdut.GetDataTable("select brid,(brname+'-'+brcode+' ('+d.distname+')') as bname from Branch_master b,district d where b.distid=d.distid and franchisee in(0,1) and bractive=1 order by brname asc");
        //    if (dtstockpoint.Rows.Count > 0)
        //    {
        //        ddlstockpoint.DataSource = dtstockpoint;
        //        ddlstockpoint.DataTextField = "bname";
        //        ddlstockpoint.DataValueField = "brid";
        //        ddlstockpoint.DataBind();
                
        //    }
        //}

    }
    protected void Shippingfillstate()
    {
        DataSet ds = objdut.GetDataSet(@"select  sid,statename from state  where sactive=1 order by statename");

        if (ds.Tables.Count > 0)
        {
            DataTable dt = ds.Tables[0];
            if (dt.Rows.Count > 0)
            {
                ddlshippingstate.DataSource = dt;
                ddlshippingstate.DataTextField = "statename";
                ddlshippingstate.DataValueField = "sid";
                ddlshippingstate.DataBind();

                ddlstatett.DataSource = dt;
                ddlstatett.DataValueField = "sid";
                ddlstatett.DataTextField = "statename";
                ddlstatett.DataBind();

                ListItem li1 = new ListItem("-Select State-", "0");
                ddlstatett.Items.Insert(0, li1); 


                ListItem li = new ListItem("-Select State-", "0");
                ddlshippingstate.Items.Insert(0, li);  

            }
        }
    }
    protected void billingfillstate()
    {
        DataSet ds = objdut.GetDataSet(@"select  sid,statename from state  where sactive=1 order by statename");

        if (ds.Tables.Count > 0)
        {
            DataTable dt = ds.Tables[0];
            if (dt.Rows.Count > 0)
            {              
                //---------------Billing State
                ddlbillstate.DataSource = dt;
                ddlbillstate.DataTextField = "statename";
                ddlbillstate.DataValueField = "sid";
                ddlbillstate.DataBind();
                ListItem li = new ListItem("-Select State-", "0");
                ddlbillstate.Items.Insert(0, li);

            }
        }
    }

    protected void bindShippcity(string distid,string ctid)
    {
        if (ctid!= "0")
        {
            DataTable dt2 = objdut.GetDataTable("select  ctid,cityname from city  where active=1 and distid=" + Convert.ToInt32(distid) + "  order by cityname");
            if (dt2.Rows.Count > 0)
            {
                ddlshippingcity.DataSource = dt2;
                ddlshippingcity.DataTextField = "cityname";
                ddlshippingcity.DataValueField = "ctid";
                ddlshippingcity.DataBind();
                //ListItem li = new ListItem("-Select City-", "0");
                //ddlshippingcity.Items.Insert(0, li);
                ddlshippingcity.SelectedValue = ctid.ToString();
               
            }
        }
        else {
            DataTable dt2 = objdut.GetDataTable("select  ctid,cityname from city  where active=1 and distid=" + Convert.ToInt32(distid) + "  order by cityname");
            if (dt2.Rows.Count > 0)
            {
                ddlshippingcity.DataSource = dt2;
                ddlshippingcity.DataTextField = "cityname";
                ddlshippingcity.DataValueField = "ctid";
                ddlshippingcity.DataBind();
                ListItem li = new ListItem("-Select City-", "0");
                ddlshippingcity.Items.Insert(0, li);
                
            }
        }

    }

    protected void bindBillcity(string distid,string ctid)
    {
        
        if (ctid!= "0")
        {
            DataTable dt2 = objdut.GetDataTable("select  ctid,cityname from city  where active=1 and distid=" + Convert.ToInt32(distid) + "  order by cityname");
            if (dt2.Rows.Count > 0)
            {
                ddlbillcity.DataSource = dt2;
                ddlbillcity.DataTextField = "cityname";
                ddlbillcity.DataValueField = "ctid";
                ddlbillcity.DataBind();
                //ListItem li = new ListItem("-Select City-", "0");
                //ddlbillcity.Items.Insert(0, li);
                //ddlbillcity.SelectedValue = ctid.ToString();
              
            }
        }
        else
        {
            DataTable dt2 = objdut.GetDataTable("select  ctid,cityname from city  where active=1 and distid=" + Convert.ToInt32(distid) + "  order by cityname");
            if (dt2.Rows.Count > 0)
            {
                ddlbillcity.DataSource = dt2;
                ddlbillcity.DataTextField = "cityname";
                ddlbillcity.DataValueField = "ctid";
                ddlbillcity.DataBind();
                ListItem li = new ListItem("-Select City-", "0");
                ddlbillcity.Items.Insert(0, li);
               
            }
        }


    }

    private void CheckQueryStrint()
    {
        Response.Write("<!--" + ConfigurationManager.AppSettings["ConnectionString"].ToString() + "-->");

        //ReturnUrl = objdut.GetScalar("Select Default_Value from Company_Settings where Caption='Return_Url'").ToString();
        try
        {
            if (Session["MaxReg"] != null)
            {
                DataTable dt2 = objdut.GetDataTable("select * from member_master where regNo=" + Session["MaxReg"].ToString() + "");
                //if (Request.QueryString.Count > 0)
                //{
                txtfullname.Text = dt2.Rows[0]["fname"].ToString() + " " + dt2.Rows[0]["lname"].ToString();
                txtshippmobile.Text = dt2.Rows[0]["mobile"].ToString();
                txtshppemail.Text = dt2.Rows[0]["emailId"].ToString();
                txtshippingadress.Text = dt2.Rows[0]["address"].ToString();
                ddlshippingstate.DataTextField = dt2.Rows[0]["ostate"].ToString();
                ddlshippingdistrict.DataTextField = dt2.Rows[0]["District"].ToString();
                ddlshippingcity.DataTextField = dt2.Rows[0]["ocity"].ToString();
                txtshippingpin.Text = dt2.Rows[0]["pinCode"].ToString();
                txtnearestlandmark.Text = dt2.Rows[0]["LandMark"].ToString();
                txtbillname.Text = dt2.Rows[0]["fname"].ToString();
                txtbillmobile.Text = dt2.Rows[0]["mobile"].ToString();
                txtbillemail.Text = dt2.Rows[0]["emailId"].ToString();
                //--------------------------Fill BillState and ShippState

                ddlshippingstate.SelectedValue = dt2.Rows[0]["sid"].ToString();
                ddlbillstate.SelectedValue = dt2.Rows[0]["sid"].ToString();
                //--------------------------Fill BillDistrict and ShippDistrict

                binddistrict_bill(dt2.Rows[0]["District"].ToString());
                binddistrict_shipp(dt2.Rows[0]["District"].ToString());

                //--------------------------Fill BillCity and ShippCity

                bindShippcity(dt2.Rows[0]["District"].ToString(), dt2.Rows[0]["oCity"].ToString());
                bindBillcity(dt2.Rows[0]["District"].ToString(), dt2.Rows[0]["oCity"].ToString());

                txtshippingadress.Text = dt2.Rows[0]["address"].ToString();
                txtbilladdress.Text = dt2.Rows[0]["address"].ToString();

                txtshippingpin.Text = dt2.Rows[0]["pinCode"].ToString();
                txtbillpincode.Text = dt2.Rows[0]["pinCode"].ToString();

                txtnearestlandmark.Text = dt2.Rows[0]["LandMark"].ToString();
                txtbillnland.Text = dt2.Rows[0]["LandMark"].ToString();
                ismember = 1;

                //}

            }
        }
        catch (Exception excep)
        {
            Response.Redirect("checkout");
            Response.Write(excep.Message);

        }
    }
  
    protected void btncontinue1_Click(object sender, EventArgs e)
    {
     
        if (rbusertype.SelectedIndex == -1)
        {
            lblmsg.Text = "Select atleast one value";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (rbusertype.SelectedValue == "RegisteredMember")
        {
            table8.Visible = false;
            table7.Visible = false;
            table1.Visible = false;
            table2.Visible = true;
            table3.Visible = false;
            table5.Visible = false;
            if (Session["MaxReg"] != null)
            { 

            }
        }

        else if (rbusertype.SelectedValue=="RegisterNow")
        {
            table7.Visible = false;
            Session["SubID"] = "1";
            table1.Visible = false;
            table2.Visible = false;
            table3.Visible = true;
            table5.Visible = false;
            table8.Visible = false;
            ismember = 1;
        }
        else
        {
            table7.Visible = false;
            table1.Visible = false;
            table2.Visible = false;
            table3.Visible = true;
            table5.Visible = false;
            table8.Visible = false;
            ismember = 0;
            Session["MaxReg"] = null;
        }
    }
    protected void btncancel1_Click(object sender, EventArgs e)
    {
        table1.Visible = true;
        table2.Visible = false;
        table3.Visible = false;
        table4.Visible = false;
        table5.Visible = false;
        table8.Visible = false;
        Response.Redirect("Index.aspx");
    }



    protected void bindcartdetailsandprice()
    {
        if (HttpContext.Current.Request.Cookies["CartInfo"] != null)
        {
            if (Session["CartDetails"] != null)
            {
                   totalitems.Text = (((CartDetails)Session["CartDetails"]).TotalItem).ToString();
                    lblcount.Text = (((CartDetails)Session["CartDetails"]).TotalItem).ToString();
                    lbltotalamt.Text = string.Format("{0:f}", (((CartDetails)Session["CartDetails"]).PayableAmt)).ToString();
                    lblshippingamt.Text = string.Format("{0:f}", (((CartDetails)Session["CartDetails"]).ShipmentAmt)).ToString();
                    lbldiscount.Text = string.Format("{0:f}", (((CartDetails)Session["CartDetails"]).TotalBv)).ToString();
                    lblpayableamt.Text = string.Format("{0:f}", (((CartDetails)Session["CartDetails"]).Totaldp)).ToString();
                    Session["totalamt"] = string.Format("{0:f}", (((CartDetails)Session["CartDetails"]).Totaldp)).ToString();
            }
        }
    }


    private System.Data.DataTable GetDataSourceTable()
    {
        throw new NotImplementedException();
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        int SUBID = 0;
        string str = "select count (*) from Customer_Master where CustEmail = '" + txtusername.Text + "' and CustPassword = '" + txtpassword.Text + "'";
        int count = Convert.ToInt32(objdut.GetScalar(str));
        if (count == 0)
        {
            lblmsg1.Text = "Invalid User Email OR Password";
            lblmsg1.ForeColor = System.Drawing.Color.Red;
            ismember = 0;
            return;
        }
        else
        {
            string str1 = "select Custid from Customer_Master where CustEmail = '" + txtusername.Text + "' and CustPassword = '" + txtpassword.Text + "'";
            long regno = Convert.ToInt64(objdut.GetScalar(str1));
            Session["MaxReg"] = regno.ToString();
            string str2 = "select * from Customer_master where CustID = " + regno + "";
            binddefaultdetails(Convert.ToInt64(Session["MaxReg"]));
            DataTable dtt = objdut.GetDataTable(str2);
            if (dtt.Rows.Count > 0)
            {
                SUBID = Convert.ToInt32(dtt.Rows[0]["SubID"].ToString());
                Session["mobile"] = dtt.Rows[0]["CustMobile"].ToString();
                Session["email"] = dtt.Rows[0]["CustEmail"].ToString();
                Session["name"] = dtt.Rows[0]["CustName"].ToString();
            }
 
                trDID.Visible = false;
                table4.Visible = true;
                table1.Visible = false;
                table2.Visible = false;
                table3.Visible = false;
                table5.Visible = false;
                table8.Visible = false;
                ismember = 1;

           
        }
    }
    protected void btnsubmit3_Click(object sender, EventArgs e)
    {
       
        if (txtmailid.Text == "")
        {
            lblmsg2.Text = "Invalid Mail id";
            lblmsg2.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (txtrmobilenumber.Text == "")
        {
            lblmsg2.Text = "Enter Mobile No.";
            lblmsg2.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (txtpasswordnew.Text == "")
        {
            lblmsg2.Text = "Enter Password";
            lblmsg2.ForeColor = System.Drawing.Color.Red;
            return;
        }

        ismember = 0;

        billingclear();
        shippingclear();
        Session["mobile"] = txtrmobilenumber.Text.ToString();
        Session["email"] = txtmailid.Text.ToString();
        txtbillmobile.Text = txtrmobilenumber.Text.ToString();
        txtshippmobile.Text = txtrmobilenumber.Text.ToString();
        txtbillemail.Text = txtmailid.Text.ToString();
        txtshppemail.Text = txtmailid.Text.ToString();
        chkbill.Checked = false;
        chkshipp.Checked = false;
        txtfullname.Enabled = true;
        txtshippmobile.Enabled = true;
        txtshppemail.Enabled = true;
        txtshippingadress.Enabled = true;
        ddlshippingstate.Enabled = true;
        ddlshippingdistrict.Enabled = true;
        ddlshippingcity.Enabled = true;
        txtshippingpin.Enabled = true;
        txtnearestlandmark.Enabled = true;
        txtbillname.Enabled = true;
        txtbilladdress.Enabled = true;
        ddlbillstate.Enabled = true;
        ddlbilldistrict.Enabled = true;
        ddlbillcity.Enabled = true;
        txtbillpincode.Enabled = true;
        txtbillnland.Enabled = true;
        txtbillemail.Enabled = true;
        txtbillmobile.Enabled = true;
        table4.Visible = true;
        table1.Visible = false;
        table2.Visible = false;
        table3.Visible = false;
        table5.Visible = false;


    }
   

    protected void Button3_Click(object sender, EventArgs e)
    {
        if (txtfullname.Text == "")
        {
            lblmsg3.Text = "Enter shipping name.";
            txtfullname.Enabled = true;
            txtfullname.Focus();
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            return;
        }
     
        if (txtbillname.Text == "")
        {
            lblmsg3.Text = "Enter billing name.";
            txtbillname.Enabled = true;
            txtbillname.Focus();
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            return;
        }
      
      
        if (txtshippingadress.Text == "")
        {
            lblmsg3.Text = "Enter shipping address";
            txtshippingadress.Enabled = true;
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (txtbilladdress.Text == "")
        {
            lblmsg3.Text = "Enter billing address";
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            txtbilladdress.Enabled = true;
            return;
        }
        if (txtbillpincode.Text == "")
        {
            lblmsg3.Text = "Enter billing pincode";
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            txtbillpincode.Enabled = true;
            return;
        }
        if (txtshippingpin.Text == "")
        {
            lblmsg3.Text = "Enter shipping pincode";
            txtshippingpin.Enabled = true;
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            return;
        }
       


        if (!IsNumeric(txtshippingpin.Text))
        {
            lblmsg3.Text = "Enter Valid shipping Pincode";
            txtshippingpin.Enabled = true;
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (!IsNumeric(txtbillpincode.Text))
        {
            lblmsg3.Text = "Enter Valid billing Pincode";
            txtbillpincode.Enabled = true;
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            return;
        }
        sName = txtfullname.Text;
        sstate = Convert.ToInt32(ddlshippingstate.SelectedValue);
        sdistrict = Convert.ToInt32(ddlshippingdistrict.SelectedValue);
        scity = Convert.ToInt32(ddlshippingcity.SelectedValue);
        saddress = txtshippingadress.Text;
        spincode = txtshippingpin.Text;
        smobile = txtshippmobile.Text;
        sEmail = txtshppemail.Text;
        //-------Billing Details
        bName = txtbillname.Text;
        bstate = Convert.ToInt32(ddlbillstate.SelectedValue);
        bdistrict = Convert.ToInt32(ddlbilldistrict.SelectedValue);
        bcity = Convert.ToInt32(ddlbillcity.SelectedValue);
        baddress = txtbilladdress.Text;
        bpincode = txtbillpincode.Text;
        bMobile = txtbillmobile.Text;
        bEmail = txtbillemail.Text;

        Session["name"] = txtbillname.Text;
        Session["state"] = ddlbillstate.SelectedValue;
        Session["District"] = ddlbilldistrict.SelectedValue;
        Session["city"] = ddlbillcity.SelectedValue;
        Session["address"] = txtbilladdress.Text.Trim();
        Session["pincode"] = txtbillpincode.Text.Trim();
        Session["LandMark"] = txtbillnland.Text.Trim();
        table5.Visible = true;
        table1.Visible = false;
        table2.Visible = false;
        table3.Visible = false;
        table4.Visible = false;
        table8.Visible = false;
        

    }
    protected void Button5_Click(object sender, EventArgs e)
    {
        int orderstatus = 0;
        if (ddlpaymode.SelectedIndex == 0)
        {
            lblmsg4.Text = "Select the paymode";
            lblmsg4.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (txtpaydate.Text == "")
        {
            lblmsg4.Text = "Enter the paydate";
            lblmsg4.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (ddlpaymode.SelectedItem.Text == "Ewallet")
        {
            if (Convert.ToDouble(Session["totalamt"]) > Convert.ToDouble(lblewalletbalance.Text))
            {
                lblmsg4.Text = "You have not Sufficient Ewallet Balance. Please choose another Payment Mode.";
                return;
            }
            orderstatus = 1;
        }

        Session["paymode"] = ddlpaymode.SelectedItem.Text;
        Session["refno"] = txtrefno.Text;
        Session["bankname"] = txtbankname.Text;
       if (Session["MaxReg"] == null)
       {
           Session["newuser"] = "1";
           SqlParameter[] arrParam = new SqlParameter[12];


           arrParam[0] = new SqlParameter("@name", SqlDbType.VarChar, 200);
           arrParam[0].Value = txtfullname.Text;
           arrParam[1] = new SqlParameter("@mobile", SqlDbType.VarChar, 200);
           arrParam[1].Value = txtbillmobile.Text;
           arrParam[2] = new SqlParameter("@mail", SqlDbType.VarChar, 200);
           arrParam[2].Value = txtbillemail.Text;
           arrParam[3] = new SqlParameter("@state", SqlDbType.VarChar, 200);
           arrParam[3].Value = ddlbillstate.SelectedValue;
           arrParam[4] = new SqlParameter("@city", SqlDbType.VarChar, 200);
           arrParam[4].Value = ddlbillcity.SelectedValue;
           arrParam[5] = new SqlParameter("@address", SqlDbType.VarChar, 200);
           arrParam[5].Value = txtbilladdress.Text;
           arrParam[6] = new SqlParameter("@pincode", SqlDbType.VarChar, 200);
           arrParam[6].Value = txtbillpincode.Text;
           arrParam[7] = new SqlParameter("@LandMark", SqlDbType.VarChar, 200);
           arrParam[7].Value = txtnearestlandmark.Text;
           arrParam[8] = new SqlParameter("@password", SqlDbType.VarChar, 200);
           arrParam[8].Value = txtpasswordnew.Text;
           arrParam[9] = new SqlParameter("@intresult", SqlDbType.Int);
           arrParam[9].Direction = ParameterDirection.Output;
           arrParam[10] = new SqlParameter("@District", SqlDbType.VarChar, 200);
           arrParam[10].Value = ddlbilldistrict.SelectedValue;
           arrParam[11] = new SqlParameter("@subid", SqlDbType.Int);
           if (Session["SubID"] != null)
           {
               arrParam[11].Value = Convert.ToInt32(Session["SubID"]); 
           }
           else
           {
               arrParam[11].Value = 1;
           }
           int intresult = objdut.ExecuteSqlSP(arrParam, "addmember");

           if (intresult == 0)
           {

               lblmsg4.Text = "There is some problem, try after some time";
               lblmsg4.ForeColor = System.Drawing.Color.Red;
               return;
           }


           else if (intresult == 2)
           {
               lblmsg4.Text = "Already Joined with this email id and mobile";
               lblmsg4.ForeColor = System.Drawing.Color.Red;
               return;
           }
           else if (intresult == 3)
           {
               lblmsg4.Text = "Already Joined with this mobile no.";
               lblmsg4.ForeColor = System.Drawing.Color.Red;
               return;
           }


           else
           {
               Session["MaxReg"] = objdut.GetScalar("select max(Custid) from Customer_master").ToString();
               //sendEmail(Session["email"].ToString());
                
           }


       }
      //  Session["MaxReg"] = objdut.GetScalar("select CustId from customer_master where custemail='" + txtbillemail.Text + "'").ToString();

     

        try
        {
            if(Convert.ToInt32(ddlstockpoint.SelectedValue)>0)
            {
                Session["brid"] = ddlstockpoint.SelectedValue;
                ViewState["BRID"] = ddlstockpoint.SelectedValue;
            }
            else
            {
                Session["brid"] = 2; ViewState["BRID"] = 2;
            }
            long regno = 0;
         
            decimal totalbv = 0;
            int totalquantity1 = 0;
            decimal totalamt = 0;
            decimal sellingprice = 0;
            int brIDStateID = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid="+Session["brid"].ToString()+"").ToString());
            //----------------------------------------------------------------------
          productSave objProductManagement = new productSave();
            //_________________ Add product in list_________________________________
          if (HttpContext.Current.Request.Cookies["CartInfo"] != null)
          {
              HttpCookie cartcookies = HttpContext.Current.Request.Cookies["CartInfo"];
              DataTable _dtcart = objdut.GetDataTable("select pid,Qty,mrp,dp,bv from cart_product where cuid=(select cuid from cart_user where Cookiesid=" + cartcookies["CookiesID"] + ") and Combo_pid=0");
              if (_dtcart.Rows.Count > 0)
              {
                  for (int i = 0; i < _dtcart.Rows.Count; i++)
                  {
                      Product product = new Product();

                      totalquantity1 = totalquantity1 + Convert.ToInt32(_dtcart.Rows[i]["Qty"].ToString());
                      totalbv = totalbv + Convert.ToDecimal(_dtcart.Rows[i]["bv"].ToString());

                      if (Convert.ToInt32(_dtcart.Rows[i]["Qty"].ToString()) != 0)
                      {
                          long avaible = getSellerData.getInventory(Convert.ToInt32(ViewState["BRID"].ToString()), Convert.ToInt32(_dtcart.Rows[i]["pid"]), "QuantityInStock");
                          if (avaible < Convert.ToInt64(_dtcart.Rows[i]["Qty"].ToString()))
                          {
                              //out of stock
                          }

                          product.categoryid = Convert.ToInt32(1);
                          product.productid = Convert.ToInt32(_dtcart.Rows[i]["pid"].ToString());
                          product.Quantity = Convert.ToInt32(_dtcart.Rows[i]["Qty"].ToString());
                          product.MRP = Convert.ToDouble(_dtcart.Rows[i]["mrp"].ToString());
                          product.DP = Convert.ToDouble(_dtcart.Rows[i]["dp"].ToString());
                          product.Amount = Convert.ToDouble(_dtcart.Rows[i]["dp"].ToString());
                          product.BV = Convert.ToDouble(_dtcart.Rows[i]["bv"].ToString());
                          product.sc = Convert.ToDouble(_dtcart.Rows[i]["dp"].ToString());
                          productList.Add(product);
                      }


                  }
              }
              if (Session["BFID"] != null)
              {
                  brid = Convert.ToInt32(Session["BFID"]);
              }
              else
              {
                  // brid = Convert.ToInt32(objdut.GetScalar("select max(brid) from branch_master where onlinestore=1 and bractive=1"));
                  Session["BFID"] = "5";
              }



              if (Session["SLID"] == null)
                  Session["SLID"] = "1";
              totalamt = Convert.ToDecimal(Session["totalamt"]);
              ViewState["totalBalance"] = Session["totalamt"].ToString();
              decimal shipCharge = Convert.ToDecimal(Session["shipCharge"]);
              decimal discountrate = Convert.ToDecimal(Session["Discount_Amount"]);
              decimal companydiscount = Convert.ToDecimal(Session["companydiscount"]);
              string paymode = Session["paymode"].ToString();
              string refno = Session["refno"].ToString();
              string bankname = Session["bankname"].ToString();
              //-------Shipping Details
              string sName = txtfullname.Text;
              int sstate = Convert.ToInt32(ddlshippingstate.SelectedValue);
              int sdistrict = Convert.ToInt32(ddlshippingdistrict.SelectedValue);
              int scity = Convert.ToInt32(ddlshippingcity.SelectedValue);
              string saddress = txtshippingadress.Text;
              string spincode = txtshippingpin.Text;
              string smobile = txtshippmobile.Text;
              string sEmail = txtshppemail.Text;
              //-------Billing Details
              string bName = txtbillname.Text;
              int bstate = Convert.ToInt32(ddlbillstate.SelectedValue);
              int bdistrict = Convert.ToInt32(ddlbilldistrict.SelectedValue);
              int bcity = Convert.ToInt32(ddlbillcity.SelectedValue);
              string baddress = txtbilladdress.Text;
              string bpincode = txtbillpincode.Text;
              string bMobile = txtbillmobile.Text;
              string bEmail = txtbillemail.Text;


              long slid = Convert.ToInt64(Session["SLID"].ToString());
              long customerid = Convert.ToInt64(Session["MaxReg"].ToString());
              decimal DiscountPer = 100;// Convert.ToDecimal(Session["DiscountPer"]);
              int comboid = Convert.ToInt32(Session["comboid"]);
              decimal totalme = 0;
              decimal totaldp = 0;
              decimal bv = 0;
              //Fetch the subscription ID from associated company database as per relationCode of our company subscription Master table
              int SUBID = Convert.ToInt32(objdut.GetScalar("select SubID from subscription_master"));
              string SUBrelationCode = objdut.GetScalar("select RelationCode from subscription_master where subid=" + SUBID + "").ToString();

              // For Grahak enter userid
             // int associatedSUBID = Convert.ToInt32(objdut_service.GetScalar("select subid from subscription_master where subcode='" + SUBrelationCode + "'").ToString());
          //    ViewState["associatedSUBID"] = associatedSUBID.ToString();
              if (Session["MaxReg"] != null)
              {
                  regno = Convert.ToInt64(objdut_service.GetScalar("select max(regno) from member_master where regno=" + Convert.ToInt64(Session["MaxReg"].ToString()) + ""));
                  //int membership = Convert.ToInt32(objdut_service.GetScalar("select case when count(membership)>0 then membership else 1 end from member_master where regno='" + Session["MaxReg"].ToString() + "'").ToString());
                   int membership = Convert.ToInt32(objdut_service.GetScalar("select membership from member_master where regno='" + Session["MaxReg"].ToString() + "'").ToString());
                  Session["MType"] = membership;
              }
              else
              {
                  Session["MaxReg"] = "0";
                  regno = 0;
                  Session["MType"] = 1;
              }
              DateTime paydate = DateTime.UtcNow;
              HttpRequest request = base.Request;
              string ipaddress = request.UserHostAddress;
              intResult = objproductsave.SaveProductInformation(productList, regno,  // REG NO
                               Convert.ToDecimal(string.Format("{0:f}", Convert.ToDouble(totalamt))), // totalAmount
                               Convert.ToDecimal(string.Format("{0:f}", Convert.ToDouble(totalamt))), // totalDP
                              ddlpaymode.SelectedValue, // payMode
                               txtrefno.Text, // refNo
                               txtbankname.Text, // bankName
                               orderstatus, // orderStatus
                               1, // paymentStatus
                               ipaddress, // IPAddress
                               Convert.ToDecimal(ViewState["totalbv"]), // totalbv
                               Convert.ToInt32(ViewState["totalquantity1"]), // totalquantity1
                               Convert.ToDecimal(0),// shipping charge
                               Convert.ToInt32(ViewState["BRID"]),  // brid
                               ddlbillstate.Text, // ostate
                              ddlbillcity.Text, // ocity
                              txtbilladdress.Text, // address
                              txtbillmobile.Text, // phone
                               "1", // BranchName,
                               "", //BranchCode,
                               "", //AccountNo,
                               "", //IFSCCode,
                               "", //BankAddress, 
                               "", //cardType, 
                               "", //cardNo,
                               "", //NameonCard, 
                               "", //ValidTo, 
                               "", //cvvNo, 
                               "127.0.0.1",//receiveIP,
                               Convert.ToInt32(0),
                               ddlbilldistrict.Text,//District
                               txtbillpincode.Text,//ShipPinno
                               txtbillemail.Text, //Shipemail,
                               paydate,
                                 Convert.ToDecimal(0),
                  Convert.ToDecimal(0),
                 Convert.ToDecimal(0),
                  Convert.ToDecimal(0), 0
                               );

              if (intResult > 0)
              {
                  Session["Mpoid"] = objdut.GetScalar("select max(mpoid) from product_order").ToString();
                  if (ddlpaymode.SelectedValue == "Online Payment")
                  {
                      Onlinepayment();
                  }

              }
              else
              {

              }
          }

        }
        catch (Exception EX)
        {
            lblmsg4.Text = "Please try after some time.";
            lblmsg4.ForeColor = System.Drawing.Color.Red;
           // return;
			Response.Write(EX.Message);
        }
       
           
            msgsuccess.Text = "Your checkout process successfuly";
            Session["cartdetails"] = null;
            Response.Redirect("http://victoryglobal.alpsoftech.com/confimaton.aspx?val=" + Session["Mpoid"]);
             
    }


    protected bool IsNumeric(string sText)
    {
        string ValidChars = "0123456789";
        bool IsNumber = true;
        string Char = "";


        for (int i = 0; i < sText.Length && IsNumber == true; i++)
        {
            Char = sText.Substring(i, 1);
            if (ValidChars.IndexOf(Char) == -1)
            {
                IsNumber = false;
            }
        }

        return IsNumber;

    }

    protected void binddistrict_bill(string district)
    {
        DataTable dt = objdut.GetDataTable("select  distid,distname  from district where distid='" + district + "'");
        if (dt.Rows.Count > 0)
        {
            ddlbilldistrict.DataSource = dt;
            ddlbilldistrict.DataTextField = "distname";
            ddlbilldistrict.DataValueField = "distid";
            ListItem li = new ListItem("0", "-Select district-");
            ddlbilldistrict.Items.Insert(0, li);
            ddlbilldistrict.DataBind();
        }

    }
    protected void binddistrict_shipp(string district)
    {
        DataTable dt = objdut.GetDataTable("select  distid,distname  from district where distid='" + district + "'");
        if (dt.Rows.Count > 0)
        {
          
            ddlshippingdistrict.DataSource = dt;
            ddlshippingdistrict.DataTextField = "distname";
            ddlshippingdistrict.DataValueField = "distid";
            ListItem li1 = new ListItem("0", "-Select district-");
            ddlshippingdistrict.Items.Insert(0, li1);
            ddlshippingdistrict.DataBind();
        }

    }
    protected void binddefaultdetails(long regno)
    {

        binddefaultdetails_bill(regno);
         binddefaultdetails_Shipp(regno);
    }

    protected void binddefaultdetails_bill(long regno)
    {
          string str = "select * from member_master where regNo = " + regno + "";
        DataTable dtt = objdut.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            txtbillname.Text = dtt.Rows[0]["fName"].ToString();        
            txtbillmobile.Text = dtt.Rows[0]["mobile"].ToString();
            txtbillemail.Text = dtt.Rows[0]["emailID"].ToString();  
            ddlbillstate.SelectedValue = dtt.Rows[0]["ostate"].ToString();
            binddistrict_bill(dtt.Rows[0]["District"].ToString());
            bindBillcity(dtt.Rows[0]["District"].ToString(), dtt.Rows[0]["ocity"].ToString());            
            txtbilladdress.Text = dtt.Rows[0]["address"].ToString();         
            txtbillpincode.Text = dtt.Rows[0]["pinCode"].ToString();           
            txtbillnland.Text = dtt.Rows[0]["Landmark"].ToString();
            //Session["mobile"] = dtt.Rows[0]["custMobile"].ToString();
            //Session["email"] = dtt.Rows[0]["custEmail"].ToString();          
        }
    }
    protected void binddefaultdetails_Shipp(long regno)
    {
        string str = "select * from Customer_master where custid = " + regno + "";
        DataTable dtt = objdut.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            txtfullname.Text = dtt.Rows[0]["Custname"].ToString();
            txtshippmobile.Text = dtt.Rows[0]["Custmobile"].ToString();
            txtshppemail.Text = dtt.Rows[0]["CustEmail"].ToString();  
            ddlshippingstate.SelectedValue = dtt.Rows[0]["CustState"].ToString();
            binddistrict_shipp(dtt.Rows[0]["CustDistrict"].ToString());  
            bindShippcity(dtt.Rows[0]["CustDistrict"].ToString(), dtt.Rows[0]["custcity"].ToString());      
            txtshippingadress.Text = dtt.Rows[0]["CustAddress"].ToString();
            txtshippingpin.Text = dtt.Rows[0]["custZip"].ToString();
            txtnearestlandmark.Text = dtt.Rows[0]["custlandmark"].ToString();
        }
    }


    protected void ddlpaymode_SelectedIndexChanged(object sender, EventArgs e)
    {
        //if (ddlpaymode.SelectedValue == "Ewallet")
        //{
        //    trewalletbal.Visible = true;
        //    txtrefno.Enabled = false;
        //    txtbankname.Enabled = false;
        //    lblewalletbalance.Text = string.Format("{0:f}", Convert.ToDouble(CurrentBalance.getBalance_service(Convert.ToInt64(Session["MaxReg"])).ToString()));
        //    if (Convert.ToDouble(Session["totalamt"]) > Convert.ToDouble(lblewalletbalance.Text))
        //    {
        //        lblmsg4.Text = "Insufficient balance in your account !!";
        //        Button5.Enabled = false;
        //        return;
        //    }
        //}
        if (ddlpaymode.SelectedValue == "Online Payment")
        {
            txtrefno.Enabled = false;
            txtbankname.Enabled = false;
        }
        else
        {
            Button5.Enabled = true;
            trewalletbal.Visible = false;
            txtrefno.Enabled = true;
            txtbankname.Enabled = true;
        }
    }
    protected void ddlshippingstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        DataTable dt = objdut.GetDataTable("select  distid,distname  from district  where active=1 and sid=" + ddlshippingstate.SelectedValue + "");
        if (dt.Rows.Count > 0)
        {
            ddlshippingdistrict.DataSource = dt;
            ddlshippingdistrict.DataTextField = "distname";
            ddlshippingdistrict.DataValueField = "distid";
            ddlshippingdistrict.DataBind();
            ListItem li = new ListItem("-Select District-","0");
            ddlshippingdistrict.Items.Insert(0, li);
            ddlshippingcity.Items.Clear();
            ddlshippingcity.Items.Insert(0, "--Select City--");
            txtshippingpin.Text = "";
        }
    }
    protected void ddlshippingdistrict_SelectedIndexChanged(object sender, EventArgs e)
    {
        bindShippcity(ddlshippingdistrict.SelectedValue,"0");
    }
    protected void ddlshippingcity_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtshippingpin.Text = objdut.GetScalar("select  pincode from city  where active=1 and ctid=" + ddlshippingcity.SelectedValue).ToString();
    }
  
    protected void ddlbillstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        DataTable dt = objdut.GetDataTable("select  distid,distname  from district  where active=1 and sid=" + ddlbillstate.SelectedValue + "");
        if (dt.Rows.Count > 0)
        {
            ddlbilldistrict.DataSource = dt;
            ddlbilldistrict.DataTextField = "distname";
            ddlbilldistrict.DataValueField = "distid";
            ddlbilldistrict.DataBind();
            ListItem li = new ListItem("-Select District-", "0");
            ddlbilldistrict.Items.Insert(0, li);
            ddlbillcity.Items.Clear();
            ddlbillcity.Items.Insert(0, "--Select City--");
            txtbillpincode.Text = ""; 
        }
    }
    protected void ddlbilldistrict_SelectedIndexChanged(object sender, EventArgs e)
    {
        bindBillcity(ddlbilldistrict.SelectedValue,"0");
    }
    protected void ddlbillcity_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtbillpincode.Text = objdut.GetScalar("select  pincode from city  where active=1 and ctid=" + ddlbillcity.SelectedValue).ToString();
    }
    protected void chkbill_CheckedChanged(object sender, EventArgs e)
    {
        if (chkbill.Checked == true)
        {
            txtbillname.Enabled = false;
            txtbilladdress.Enabled = false;
            ddlbillstate.Enabled = false;
            ddlbilldistrict.Enabled = false;
            ddlbillcity.Enabled = false;
            txtbillpincode.Enabled = false;
            txtbillnland.Enabled = false;
            txtbillemail.Enabled = false;
            txtbillmobile.Enabled = false;
            
           

            if (Session["MaxReg"]!=null)
            {
                binddefaultdetails_bill(Convert.ToInt64(Session["MaxReg"]));
            }
            
        }
        else
        {
            txtbillname.Enabled = true;
            txtbilladdress.Enabled = true;
            ddlbillstate.Enabled = true;
            ddlbilldistrict.Enabled = true;
            ddlbillcity.Enabled = true;
            txtbillpincode.Enabled = true;
            txtbillnland.Enabled = true;
            txtbillemail.Enabled = true;
            txtbillmobile.Enabled = true;
            //billingclear();
        }


    }

    protected void binddetails()
    {
        if (Session["MaxReg"] != null)
        {
            binddefaultdetails_Shipp(Convert.ToInt64(Session["MaxReg"]));
        }
        else
        {
            txtshippingadress.Text = txtbilladdress.Text;
            ddlshippingstate.SelectedValue = ddlbillstate.SelectedValue;
            DataTable dt = objdut.GetDataTable("select  distid,distname  from district  where active=1 and sid=" + ddlbillstate.SelectedValue + "");
            if (dt.Rows.Count > 0)
            {
                ddlshippingdistrict.DataSource = dt;
                ddlshippingdistrict.DataTextField = "distname";
                ddlshippingdistrict.DataValueField = "distid";
                ddlshippingdistrict.DataBind();
                ListItem li = new ListItem("-Select District-", "0");
                ddlshippingdistrict.Items.Insert(0, li);
                ddlshippingdistrict.SelectedValue = ddlbilldistrict.SelectedValue;
            }
            DataTable dt2 = objdut.GetDataTable("select  ctid,cityname from city  where active=1 and distid=" + Convert.ToInt32(ddlbilldistrict.SelectedValue) + " and ctid='" + ddlbillcity.SelectedValue + "' order by cityname");
            if (dt2.Rows.Count > 0)
            {
                ddlshippingcity.DataSource = dt2;
                ddlshippingcity.DataTextField = "cityname";
                ddlshippingcity.DataValueField = "ctid";
                ddlshippingcity.DataBind();
                ListItem li = new ListItem("-Select City-", "0");
                ddlshippingcity.Items.Insert(0, li);
                ddlshippingcity.SelectedValue = ddlbillcity.SelectedValue;

            }
            txtshippingpin.Text = txtbillpincode.Text;
            txtshippmobile.Text = txtbillmobile.Text;
            txtbillemail.Text = txtshppemail.Text;
            txtnearestlandmark.Text = txtbillnland.Text;
            txtfullname.Text = txtbillname.Text;

        }
    }
    protected void chkshipp_CheckedChanged(object sender, EventArgs e)
    {
        if (chkshipp.Checked == true)
        {
            txtfullname.Enabled = false;
            txtshippingadress.Enabled = false;
            txtshippmobile.Enabled = false;
            txtshppemail.Enabled = false;
            ddlshippingstate.Enabled = false;
            ddlshippingdistrict.Enabled = false;
            ddlshippingcity.Enabled = false;
            txtshippingpin.Enabled = false;
            txtnearestlandmark.Enabled = false;
            if (Session["MaxReg"] != null)
            {
                binddefaultdetails_Shipp(Convert.ToInt64(Session["MaxReg"]));
            }
            else
            {
                txtshippingadress.Text = txtbilladdress.Text;
                ddlshippingstate.SelectedValue = ddlbillstate.SelectedValue;
                DataTable dt = objdut.GetDataTable("select  distid,distname  from district  where active=1 and sid=" + ddlbillstate.SelectedValue + "");
                if (dt.Rows.Count > 0)
                {
                    ddlshippingdistrict.DataSource = dt;
                    ddlshippingdistrict.DataTextField = "distname";
                    ddlshippingdistrict.DataValueField = "distid";
                    ddlshippingdistrict.DataBind();
                    ListItem li = new ListItem("-Select District-", "0");
                    ddlshippingdistrict.Items.Insert(0, li);
                    ddlshippingdistrict.SelectedValue = ddlbilldistrict.SelectedValue;
                }
                DataTable dt2 = objdut.GetDataTable("select  ctid,cityname from city  where active=1 and distid=" + Convert.ToInt32(ddlbilldistrict.SelectedValue) + " and ctid='" + ddlbillcity.SelectedValue + "' order by cityname");
                if (dt2.Rows.Count > 0)
                {
                    ddlshippingcity.DataSource = dt2;
                    ddlshippingcity.DataTextField = "cityname";
                    ddlshippingcity.DataValueField = "ctid";
                    ddlshippingcity.DataBind();
                    ListItem li = new ListItem("-Select City-", "0");
                    ddlshippingcity.Items.Insert(0, li);
                    ddlshippingcity.SelectedValue = ddlbillcity.SelectedValue;

                }
                txtshippingpin.Text = txtbillpincode.Text;
                txtshippmobile.Text = txtbillmobile.Text;
                txtbillemail.Text = txtshppemail.Text;
                txtnearestlandmark.Text = txtbillnland.Text;
                txtfullname.Text = txtbillname.Text;

            }
        }
        else
        {
            txtfullname.Enabled = true;
            txtshippmobile.Enabled = true;
            txtshppemail.Enabled = true;
            txtshippingadress.Enabled = true;
            ddlshippingstate.Enabled = true;
            ddlshippingdistrict.Enabled = true;
            ddlshippingcity.Enabled = true;
            txtshippingpin.Enabled = true;
            txtnearestlandmark.Enabled = true;
            //shippingclear();
        }
    }

    protected void billingclear()
    {
        txtbillname.Text = "";
        txtbillmobile.Text = "";
        txtshippmobile.Text = "";
        txtbilladdress.Text = "";
        txtbillemail.Text = "";
        ddlbillstate.ClearSelection();
        billingfillstate();        
        ddlbilldistrict.Items.Clear();
        ddlbilldistrict.Items.Insert(0, "--Select District--");
        ddlbillcity.Items.Clear();
        ddlbillcity.Items.Insert(0, "--Select City--");
        txtbillpincode.Text = "";
        txtbillnland.Text = "";
    }
    protected void shippingclear()
    {
        txtfullname.Text = "";
        txtshippmobile.Text = "";
        txtshppemail.Text = "";
        txtshippingadress.Text = "";
        ddlshippingstate.ClearSelection();
        Shippingfillstate();
        ddlshippingdistrict.Items.Clear();
        ddlshippingdistrict.Items.Insert(0, "--Select District--");
        ddlshippingcity.Items.Clear();
        ddlshippingcity.Items.Insert(0, "--Select City--");
        txtshippingpin.Text = "";
        txtnearestlandmark.Text = "";
    }

    protected void ddlistodDID_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlistodDID.SelectedIndex > 0)
        {
            ddlistodDID.Enabled = false;
            Session["MaxReg"] = ddlistodDID.SelectedValue;
            table4.Visible = true;
            table1.Visible = false;
            table2.Visible = false;
            table3.Visible = false;
            table5.Visible = false;
            table8.Visible = false;
            ismember = 1;
        }
    }
    public string Generatehash512(string text)
    {
        byte[] message = Encoding.UTF8.GetBytes(text);
        UnicodeEncoding UE = new UnicodeEncoding();
        byte[] hashValue;
        SHA512Managed hashString = new SHA512Managed();
        string hex = "";
        hashValue = hashString.ComputeHash(message);
        foreach (byte x in hashValue)
        {
            hex += String.Format("{0:x2}", x);
        }
        return hex;
    }

    protected void Onlinepayment()
    {
        try
        {
            key.Value = ConfigurationManager.AppSettings["MERCHANT_KEY"];
            if (!IsPostBack)
            {
                //frmError.Visible = false; // error form
            }
            else
            {
                //frmError.Visible = true;
            }
            if (string.IsNullOrEmpty(Request.Form["hash"]))
            {
                //submit.Visible = true;
            }
            else
            {
                //submit.Visible = false;
            }
        }
        catch (Exception ex)
        {
            Response.Write("<span style='color:red'>" + ex.Message + "</span>");
        }
        try
        {
            string[] hashVarsSeq;
            string hash_string = string.Empty;
            if (string.IsNullOrEmpty(Request.Form["txnid"])) // generating txnid
            {
                Random rnd = new Random();
                string strHash = Generatehash512(rnd.ToString() + DateTime.Now);
                txnid1 = strHash.ToString().Substring(0, 20);
            }
            else
            {
                txnid1 = Request.Form["txnid"];
            }
            if (string.IsNullOrEmpty(Request.Form["hash"])) // generating hash value
            {

                DataTable dtmem = objdut_service.GetDataTable("select fname,lname,emailid,mobile,address,ocity,cid,ostate,pincode from member_master where regno="+Session["MaxReg"]+"");
                if (dtmem.Rows.Count > 0)
                {  //frmError.Visible = false;
                    hashVarsSeq = ConfigurationManager.AppSettings["hashSequence"].Split('|'); // spliting hash sequence from config
                    hash_string = "";
                    foreach (string hash_var in hashVarsSeq)
                    {
                        if (hash_var == "key")
                        {
                            hash_string = hash_string + ConfigurationManager.AppSettings["MERCHANT_KEY"];
                            hash_string = hash_string + '|';
                        }
                        else if (hash_var == "txnid")
                        {
                            hash_string = hash_string + txnid1;
                            hash_string = hash_string + '|';
                        }
                        else if (hash_var == "amount")
                        {
                            hash_string = hash_string + Convert.ToDecimal(ViewState["totalBalance"].ToString()).ToString("g29");
                            hash_string = hash_string + '|';
                        }
                        else if (hash_var == "productinfo")
                        {
                            hash_string = hash_string + "Products";
                            hash_string = hash_string + '|';
                        }
                        else if (hash_var == "firstname")
                        {
                            hash_string = hash_string + dtmem.Rows[0]["fname"].ToString();
                            hash_string = hash_string + '|';
                        }
                        else if (hash_var == "email")
                        {
                            hash_string = hash_string + dtmem.Rows[0]["emailid"].ToString();
                            hash_string = hash_string + '|';
                        }
                        else
                        {
                            hash_string = hash_string + (Request.Form[hash_var] != null ? Request.Form[hash_var] : "");// isset if else
                            hash_string = hash_string + '|';
                        }
                    }
                    hash_string += ConfigurationManager.AppSettings["SALT"];// appending SALT
                    hash1 = Generatehash512(hash_string).ToLower();         //generating hash
                    int resultValues = Convert.ToInt32(objdut.ExecuteSql("insert into paymentdetail_online (paymentuniqueID,ResponseCode,DateCreated,PaymentID,MerchantRefNo,Amount,Mode,BillingName,BillingAddress,BillingCity,BillingState,BillingPostalCode,BillingCountry,BillingPhone,BillingEmail,Description,IsFlagged,TransactionID,PaymentMethod,mpoid) values('" + txnid1 + "',0,getdate(),0,'" + Session["MaxReg"].ToString() + "','" + Convert.ToDecimal(ViewState["totalBalance"].ToString()) + "','Online','" + dtmem.Rows[0]["fname"].ToString() + "','" + dtmem.Rows[0]["address"].ToString() + "','" + dtmem.Rows[0]["ocity"].ToString() + "','" + dtmem.Rows[0]["ostate"].ToString() + "','" + dtmem.Rows[0]["pincode"].ToString() + "','" + dtmem.Rows[0]["cid"].ToString() + "','" + dtmem.Rows[0]["mobile"].ToString() + "','" + dtmem.Rows[0]["emailid"].ToString() + "','',1,'','Online','" + Session["Mpoid"].ToString() + "')").ToString());
                    action1 = ConfigurationManager.AppSettings["PAYU_BASE_URL"] + "/_payment";// setting URL
                    // }
                }
                else if (!string.IsNullOrEmpty(Request.Form["hash"]))
                {
                    hash1 = Request.Form["hash"];
                    action1 = ConfigurationManager.AppSettings["PAYU_BASE_URL"] + "/_payment";
                }
                if (!string.IsNullOrEmpty(hash1))
                {
                    hash.Value = hash1;
                    txnid.Value = txnid1;
                    System.Collections.Hashtable data = new System.Collections.Hashtable(); // adding values in gash table for data post
                    data.Add("hash", hash.Value);
                    data.Add("txnid", txnid.Value);
                    data.Add("key", key.Value);
                    string AmountForm = Convert.ToDecimal(ViewState["totalBalance"].ToString()).ToString("g29");// eliminating trailing zeros
                    //amount.Text = AmountForm;
                    data.Add("amount", AmountForm);
                    data.Add("firstname", dtmem.Rows[0]["fname"].ToString());
                    data.Add("email", dtmem.Rows[0]["emailid"].ToString());
                    data.Add("phone", dtmem.Rows[0]["mobile"].ToString());
                    data.Add("productinfo", "Products");
                    data.Add("surl", "" + webroot + "/ResponseHandling.aspx");
                    data.Add("furl", "" + webroot + "/failure.aspx");
                    data.Add("lastname", dtmem.Rows[0]["lname"].ToString());
                    data.Add("curl", "");
                    data.Add("address1", dtmem.Rows[0]["address"].ToString());
                    data.Add("address2", "");
                    data.Add("city", dtmem.Rows[0]["ocity"].ToString());
                    data.Add("state", dtmem.Rows[0]["ostate"].ToString());
                    data.Add("country", objdut.GetScalar("select countryname from country where cid=" + dtmem.Rows[0]["cid"].ToString() + "").ToString());
                    data.Add("zipcode", dtmem.Rows[0]["pincode"].ToString());
                    data.Add("udf1", "");
                    data.Add("udf2", "");
                    data.Add("udf3", "");
                    data.Add("udf4", "");
                    data.Add("udf5", "");
                    data.Add("pg", "");
                    data.Add("service_provider", "payu_paisa");
                    string strForm = PreparePOSTForm(action1, data);
                    Page.Controls.Add(new LiteralControl(strForm));
                }
                else
                {
                    //no hash
                }
            }
        }
        catch (Exception ex)
        {
            Response.Write("<span style='color:red'>" + ex.Message + "</span>");
        }
    }
    private string PreparePOSTForm(string url, System.Collections.Hashtable data)      // post form
    {
        //Set a name for the form
        string formID = "PostForm";
        //Build the form using the specified data to be posted.
        StringBuilder strForm = new StringBuilder();
        strForm.Append("<form id=\"" + formID + "\" name=\"" +
                       formID + "\" action=\"" + url +
                       "\" method=\"POST\">");
        foreach (System.Collections.DictionaryEntry key in data)
        {
            strForm.Append("<input type=\"hidden\" name=\"" + key.Key +
                           "\" value=\"" + key.Value + "\">");
        }
        strForm.Append("</form>");
        //Build the JavaScript which will do the Posting operation.
        StringBuilder strScript = new StringBuilder();
        strScript.Append("<script language='javascript'>");
        strScript.Append("var v" + formID + " = document." +
                         formID + ";");
        strScript.Append("v" + formID + ".submit();");
        strScript.Append("</script>");
        //Return the form and the script concatenated.
        //(The order is important, Form then JavaScript)
        return strForm.ToString() + strScript.ToString();
    }
    protected void ddlstatett_SelectedIndexChanged(object sender, EventArgs e)
    {
        bindstockpoint();
    }
    protected void rbdradio_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (rbdradio.SelectedValue == "2")
        {
            div21.Visible = true;
            ddlpaymode.Items.Add(new ListItem("On DSP Counter", "COD"));
            ddlpaymode.SelectedValue = "COD";
            ddlpaymode.Enabled = false;
            ddlstockpoint.Enabled = true;
            divref.Visible = false;
            
        }
        else
        {
            ddlpaymode.Items.Remove(new ListItem("On DSP Counter", "COD"));
            //ddlstockpoint.SelectedIndex = 0;
            bankdiv.Visible = true;
            divref.Visible = true;
            div21.Visible = false;

            ddlstockpoint.Enabled = false;
            ddlpaymode.SelectedValue = "0";
            ddlpaymode.Enabled = true;
            bankdiv.Visible = false;
            divref.Visible = true;
           
        }
    }
}