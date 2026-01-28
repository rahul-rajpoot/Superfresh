using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Net;
using System.IO;
using System.Text;
using System.Net.Mail;
using ShoppingCart;
using System.Data.SqlClient;
using Shopping;

public partial class ShoppingCheckout : System.Web.UI.Page
{
    List<Productdata> productList = new List<Productdata>();
    DataUtility objdut = new DataUtility();
    string webRootProduct = System.Configuration.ConfigurationManager.AppSettings["webRoot"];
    DataTable dt1;
    DataTable dt2;
    int ismember = 0;
    int brid = 0;
    int intResult = 0;
    string currency = string.Empty;
    string ReturnUrl = null;
    string sName = string.Empty, saddress = string.Empty, spincode = string.Empty, smobile = string.Empty, sEmail = string.Empty;
    int sstate = 0, sdistrict = 0, scity = 0;
    //-------Billing Details
    string bName = string.Empty, baddress = string.Empty, bpincode = string.Empty, bMobile = string.Empty, bEmail = string.Empty;
    int bstate = 0, bdistrict = 0, bcity = 0;
    protected void Page_Load(object sender, EventArgs e)
    {

        if (Session["MaxReg"] == null)
        {
            table6.Visible = false;
        }

        if (!IsPostBack)
        {
            if (Session["checkid"] == null)
            {
                Response.Redirect("product.aspx");
            }
            Shippingfillstate();
            billingfillstate();
            txtpaydate.Text = DateTime.UtcNow.ToShortDateString();

            if (Session["MaxReg"] != null)
            {
                string str = "select * from member_master where regno = '" + Session["MaxReg"] + "'";
                DataTable dtt = objdut.GetDataTable(str);
                if (dtt.Rows.Count > 0)
                {
                    txtmailid.Text = dtt.Rows[0]["emailid"].ToString();
                    txtrmobilenumber.Text = dtt.Rows[0]["mobile"].ToString();
                    ddlbillstate.Text = dtt.Rows[0]["ostate"].ToString();
                    ddlbillcity.Text = dtt.Rows[0]["ocity"].ToString();
                }
            }


            if (Session["checkid"] != null)
            {
                DataTable dt = objdut.GetDataTable("select * from Pcartdetail where checkmanid=" + Session["checkid"] + "");
                GridView1.DataSource = dt;
                GridView1.DataBind();
                //img.PostBackUrl = webRootProduct + "cart.aspx";
                //itemcount.HRef = webRootProduct + "cart.aspx";

                //Session.Remove("Data");
            }
            else if (Session["checkid"] == null)
            {
                //img.PostBackUrl = webRootProduct + "cart.aspx";
                //itemcount.HRef = webRootProduct + "cart.aspx";
            }

            bindcartdetailsandprice();
            table2.Visible = false;
            table3.Visible = false;
            table4.Visible = false;
            table5.Visible = false;

            if (Session["MaxReg"] != null)
            {
                table4.Visible = true;
                table1.Visible = false;
                binddefaultdetails(Convert.ToInt64(Session["MaxReg"]));

            }
            if (Session["currency"] != null)
            {
                lblcurrency1.Text = Session["currency"].ToString();
                lblcurrency2.Text = Session["currency"].ToString();
                //lblcurrency3.Text = Session["currency"].ToString();
                lblcurrency4.Text = Session["currency"].ToString();
                lblcurrencysymbol.Text = Session["currency"].ToString();
            }
            else
            {
                Session["currency"] = "$";
            }
        }
        if (Session["currency"] != null)
        {
            currency = Session["currency"].ToString();
        }
        dt1 = new DataTable();
        dt1.Columns.Add("pid", typeof(int));
        dt1.Columns.Add("quantity", typeof(int));
        dt1.Columns.Add("totalquantity", typeof(int));
        dt1.Columns.Add("quantityondemand", typeof(int));
        dt1.Columns.Add("size", typeof(string));

    }
    protected void Shippingfillstate()
    {
        //DataSet ds = objdut.GetDataSet(@"select  sid,statename from state  where sactive=1 order by statename");

        //if (ds.Tables.Count > 0)
        //{
        //    DataTable dt = ds.Tables[0];
        //    if (dt.Rows.Count > 0)
        //    {
        //        ddlshippingstate.DataSource = dt;
        //        ddlshippingstate.DataTextField = "statename";
        //        ddlshippingstate.DataValueField = "sid";
        //        ddlshippingstate.DataBind();
        //        ListItem li = new ListItem("-Select State-", "0");
        //        ddlshippingstate.Items.Insert(0, li);

        //    }
        //}
    }
    protected void billingfillstate()
    {
        //DataSet ds = objdut.GetDataSet(@"select  sid,statename from state  where sactive=1 order by statename");

        //if (ds.Tables.Count > 0)
        //{
        //    DataTable dt = ds.Tables[0];
        //    if (dt.Rows.Count > 0)
        //    {
        //        //---------------Billing State
        //        ddlbillstate.DataSource = dt;
        //        ddlbillstate.DataTextField = "statename";
        //        ddlbillstate.DataValueField = "sid";
        //        ddlbillstate.DataBind();
        //        ListItem li = new ListItem("-Select State-", "0");
        //        ddlbillstate.Items.Insert(0, li);

        //    }
        //}
    }

    protected void bindShippcity(string distid, string ctid)
    {
        //if (ctid != "0")
        //{
        //    DataTable dt2 = objdut.GetDataTable("select  ctid,cityname from city  where active=1  and ctid='" + ctid + "' order by cityname");
        //    if (dt2.Rows.Count > 0)
        //    {
        //        ddlshippingcity.DataSource = dt2;
        //        ddlshippingcity.DataTextField = "cityname";
        //        ddlshippingcity.DataValueField = "ctid";
        //        ddlshippingcity.DataBind();
        //        ListItem li = new ListItem("-Select City-", "0");
        //        ddlshippingcity.Items.Insert(0, li);
        //        ddlshippingcity.SelectedValue = ctid;
        //    }
        //}
        //else
        //{
        //    DataTable dt2 = objdut.GetDataTable("select  ctid,cityname from city  where active=1 and distid=" + Convert.ToInt32(distid) + "  order by cityname");
        //    if (dt2.Rows.Count > 0)
        //    {
        //        ddlshippingcity.DataSource = dt2;
        //        ddlshippingcity.DataTextField = "cityname";
        //        ddlshippingcity.DataValueField = "ctid";
        //        ddlshippingcity.DataBind();
        //        ListItem li = new ListItem("-Select City-", "0");
        //        ddlshippingcity.Items.Insert(0, li);

        //    }
        //}

    }

    protected void bindBillcity(string distid, string ctid)
    {
        //if (ctid != "0")
        //{
        //    DataTable dt2 = objdut.GetDataTable("select  ctid,cityname from city  where active=1 and ctid='" + ctid + "' order by cityname");
        //    if (dt2.Rows.Count > 0)
        //    {
        //        ddlbillcity.DataSource = dt2;
        //        ddlbillcity.DataTextField = "cityname";
        //        ddlbillcity.DataValueField = "ctid";
        //        ddlbillcity.DataBind();
        //        ListItem li = new ListItem("-Select City-", "0");
        //        ddlbillcity.Items.Insert(0, li);
        //        ddlbillcity.SelectedValue = ctid;
        //    }
        //}
        //else
        //{
        //    DataTable dt2 = objdut.GetDataTable("select  ctid,cityname from city  where active=1 and distid=" + Convert.ToInt32(distid) + "  order by cityname");
        //    if (dt2.Rows.Count > 0)
        //    {
        //        ddlbillcity.DataSource = dt2;
        //        ddlbillcity.DataTextField = "cityname";
        //        ddlbillcity.DataValueField = "ctid";
        //        ddlbillcity.DataBind();
        //        ListItem li = new ListItem("-Select City-", "0");
        //        ddlbillcity.Items.Insert(0, li);

        //    }
        //}


    }


    protected void btncontinue1_Click(object sender, EventArgs e)
    {

        if (rbusertype.SelectedIndex == -1)
        {
            lblmsg.Text = "Select atleast one value";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (rbusertype.SelectedIndex == 0)
        {
            table1.Visible = false;
            table2.Visible = true;
            table3.Visible = false;
            table5.Visible = false;
        }

        else if (rbusertype.SelectedIndex == 1)
        {
            table1.Visible = false;
            table2.Visible = false;
            table3.Visible = true;
            table5.Visible = false;
            ismember = 1;
            Response.Redirect("joinmember.aspx");
        }
        else
        {
            table1.Visible = false;
            table2.Visible = false;
            table3.Visible = true;
            table5.Visible = false;
            ismember = 0;
            Session["custID"] = null;
        }
    }
    protected void btncancel1_Click(object sender, EventArgs e)
    {
        table1.Visible = true;
        table2.Visible = false;
        table3.Visible = false;
        table4.Visible = false;
        table5.Visible = false;
        Response.Redirect("Products.aspx");
    }



    protected void bindcartdetailsandprice()
    {
        if (Session["checkid"] != null)
        {
            string QUER = "SELECT  isnull(sum(dISCOUNT),0) as dISCOUNT, isnull(sum(TOTAMT),0) as TOTAMT, isnull(sum(GTOTAL),0) as GTOTAL, isnull(sum(SHIPING),0) as SHIPING, isnull(sum(totalbv),0) as totalbv  FROM PCARTDETAIL WHERE CHECKMANID='" + Session["checkid"] + "' AND TOTAMT>0";
            DataTable DT = objdut.GetDataTable(QUER);
            if (DT.Rows.Count > 0)
            {
                lbltotalamt.Text = string.Format("{0:f}", Convert.ToDouble(DT.Rows[0]["TOTAMT"])).ToString();
                lblshippingamt.Text = string.Format("{0:f}", Convert.ToDouble(DT.Rows[0]["SHIPING"])).ToString();
                lbldiscount.Text = string.Format("{0:f}", Convert.ToDouble(DT.Rows[0]["TOTAMT"])).ToString();
                lblpayableamt.Text = string.Format("{0:f}", Convert.ToDouble(DT.Rows[0]["TOTAMT"])).ToString();
                lblcount.Text = objdut.GetScalar("select sum(qty) from Pcartdetail where checkmanid =" + Session["checkid"]).ToString();
                itemcount.InnerText = objdut.GetScalar("select count(qty) from Pcartdetail where checkmanid =" + Session["checkid"]).ToString();
            }
        }
        else
        {
            lbltotalamt.Text = "0.00";
            lblshippingamt.Text = "0.00";
            lbldiscount.Text = "0.00";
            lblpayableamt.Text = "0.00";
            lblcount.Text = "0.00";
            itemcount.InnerText = "0.00";
        }
    }


    private System.Data.DataTable GetDataSourceTable()
    {
        throw new NotImplementedException();
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string str = "select count (*) from Member_login ml, member_master mm where mm.regno=ml.regno and ml.loginid = '" + txtusername.Text + "' and ml.password = '" + txtpassword.Text + "' and ml.active=1 and mm.active=1";
        int count = Convert.ToInt32(objdut.GetScalar(str));
        if (count == 0)
        {
            lblmsg1.Text = "Invalid USer Name OR Password";
            lblmsg1.ForeColor = System.Drawing.Color.Red;
            ismember = 0;
            return;
        }
        else
        {
            string str1 = "select (fname+' '+lname) as name, mm.mobile,mm.regno,mm.emailid from Member_login ml, member_master mm where mm.regno=ml.regno and ml.loginid = '" + txtusername.Text + "' and ml.password = '" + txtpassword.Text + "'";
            DataTable dttable = objdut.GetDataTable(str1);
            if (dttable.Rows.Count > 0)
            {
                Session["MaxReg"] = dttable.Rows[0]["regno"].ToString();
                binddefaultdetails(Convert.ToInt64(dttable.Rows[0]["regno"].ToString()));
                Session["mobile"] = dttable.Rows[0]["mobile"].ToString();
                Session["email"] = dttable.Rows[0]["emailid"].ToString();
                Session["name"] = dttable.Rows[0]["name"].ToString();

            }
            table4.Visible = true;
            table1.Visible = false;
            table2.Visible = false;
            table3.Visible = false;
            table5.Visible = false;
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

        //if (!IsNumeric(txtrmobilenumber.Text))
        //{

        //    lblmsg2.Text = "Enter valid Mobile number";
        //    lblmsg2.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}

        ismember = 0;
        billingclear();
        shippingclear();
        Session["mobile"] = txtrmobilenumber.Text.ToString();
        Session["email"] = txtmailid.Text.ToString();
        Session["password"] = txtpasswordnew.Text;
        txtbillmobile.Text = txtrmobilenumber.Text.ToString();
        txtshippmobile.Text = txtrmobilenumber.Text.ToString();
        txtbillemail.Text = txtmailid.Text.ToString();
        txtshppemail.Text = txtmailid.Text.ToString();
        //chkbill.Checked = false;
        //chkshipp.Checked = false;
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

        if (ddlbillstate.Text == "")
        {
            lblmsg3.Text = "Enter billing State.";
            ddlbillstate.Enabled = true;
            ddlbilldistrict.Enabled = true;
            ddlbillcity.Enabled = true;
            ddlbillstate.Focus();
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (ddlshippingstate.Text == "")
        {
            lblmsg3.Text = "Enter shipping State.";
            ddlshippingstate.Enabled = true;
            ddlshippingdistrict.Enabled = true;
            ddlshippingcity.Enabled = true;
            ddlshippingstate.Focus();
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            return;
        }

        //if (ddlbilldistrict.SelectedIndex == 0)
        //{
        //    lblmsg3.Text = "Select billing district";
        //    ddlbillstate.Enabled = true;
        //    ddlbilldistrict.Enabled = true;
        //    ddlbillcity.Enabled = true;
        //    ddlbilldistrict.Focus();
        //    lblmsg3.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}

        //if (ddlshippingdistrict.SelectedIndex == 0)
        //{
        //    lblmsg3.Text = "Select shipping district";
        //    ddlshippingstate.Enabled = true;
        //    ddlshippingdistrict.Enabled = true;
        //    ddlshippingcity.Enabled = true;
        //    ddlshippingdistrict.Focus();
        //    lblmsg3.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}


        //if (ddlbillcity.SelectedIndex == 0)
        //{
        //    lblmsg3.Text = "Select billing city";
        //    ddlbillstate.Enabled = true;
        //    ddlbilldistrict.Enabled = true;
        //    ddlbillcity.Enabled = true;
        //    ddlbillcity.Focus();
        //    lblmsg3.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}

        //if (ddlshippingcity.SelectedIndex == 0)
        //{
        //    lblmsg3.Text = "Select shipping city";
        //    ddlshippingstate.Enabled = true;
        //    ddlshippingdistrict.Enabled = true;
        //    ddlshippingcity.Enabled = true;
        //    ddlshippingcity.Focus();
        //    lblmsg3.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}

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
            lblmsg3.Text = "Enter billing Zip Code";
            lblmsg3.ForeColor = System.Drawing.Color.Red;
            txtbillpincode.Enabled = true;
            return;
        }
        if (txtshippingpin.Text == "")
        {
            lblmsg3.Text = "Enter shipping Zip code";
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
        sstate = Convert.ToInt32(0);
        sdistrict = Convert.ToInt32(0);
        scity = Convert.ToInt32(0);
        saddress = txtshippingadress.Text;
        spincode = txtshippingpin.Text;
        smobile = txtshippmobile.Text;
        sEmail = txtshppemail.Text;
        //-------Billing Details
        bName = txtbillname.Text;
        bstate = Convert.ToInt32(0);
        bdistrict = Convert.ToInt32(0);
        bcity = Convert.ToInt32(0);
        baddress = txtbilladdress.Text;
        bpincode = txtbillpincode.Text;
        bMobile = txtbillmobile.Text;
        bEmail = txtbillemail.Text;

        Session["name"] = txtbillname.Text;
        Session["state"] = 0;
        Session["District"] = 0;
        Session["city"] = 0;
        Session["address"] = txtbilladdress.Text.Trim();
        Session["pincode"] = txtbillpincode.Text.Trim();
        Session["LandMark"] = txtbillnland.Text.Trim();
        table5.Visible = true;
        table1.Visible = false;
        table2.Visible = false;
        table3.Visible = false;
        table4.Visible = false;
    }

    protected void Button5_Click(object sender, EventArgs e)
    {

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

        Session["paymode"] = ddlpaymode.SelectedItem.Text;
        Session["refno"] = "";
        Session["bankname"] = "";


        if (Session["custID"] == null)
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
            arrParam[3].Value = "0";
            arrParam[4] = new SqlParameter("@city", SqlDbType.VarChar, 200);
            arrParam[4].Value = "0";

            arrParam[5] = new SqlParameter("@address", SqlDbType.VarChar, 200);
            arrParam[5].Value = txtbilladdress.Text;
            arrParam[6] = new SqlParameter("@pincode", SqlDbType.VarChar, 200);
            arrParam[6].Value = txtbillpincode.Text;
            arrParam[7] = new SqlParameter("@LandMark", SqlDbType.VarChar, 200);
            arrParam[7].Value = txtnearestlandmark.Text;
            arrParam[8] = new SqlParameter("@password", SqlDbType.VarChar, 200);
            arrParam[8].Value = "123456";
            arrParam[9] = new SqlParameter("@intresult", SqlDbType.Int);
            arrParam[9].Direction = ParameterDirection.Output;
            arrParam[10] = new SqlParameter("@District", SqlDbType.VarChar, 200);
            arrParam[10].Value = "0";
            arrParam[11] = new SqlParameter("@subid", SqlDbType.Int);
            if (Session["SubID"] != null)
            {
                arrParam[11].Value = Convert.ToInt32(Session["SubID"]);
            }
            else
            {
                arrParam[11].Value = 1;
            }
            //arrParam[12] = new SqlParameter("@oCity", SqlDbType.VarChar, 200);
            //arrParam[12].Value = ddlbillcity.Text;
            //arrParam[13] = new SqlParameter("@oState", SqlDbType.VarChar, 200);
            //arrParam[13].Value = ddlbillstate.Text;
            int intresult = objdut.ExecuteSqlSP(arrParam, "addmember");

            if (intresult == 0)
            {

                lblmsg4.Text = "There is some problem, try after some time";
                lblmsg4.ForeColor = System.Drawing.Color.Red;
                return;
            }


            else if (intresult == 2)
            {
                //lblmsg4.Text = "Already Joined with this email id and mobile";
                // lblmsg4.ForeColor = System.Drawing.Color.Red;
                //return;
                Session["custID"] = objdut.GetScalar("select Custid from Customer_master where custemail='" + txtbillemail.Text + "'").ToString();
            }
            else if (intresult == 3)
            {
                // lblmsg4.Text = "Already Joined with this mobile no.";
                //  lblmsg4.ForeColor = System.Drawing.Color.Red;
                return;
            }


            else
            {
                Session["custID"] = objdut.GetScalar("select max(Custid) from Customer_master").ToString();
                sendEmail(Session["email"].ToString());

            }


        }

        try
        {
            decimal totalbv = 0;
            int totalquantity1 = 0;
            decimal totalamt = 0;
            decimal sellingprice = 0;
            //----------------------------------------------------------------------
            productSav objProductManagement = new productSav();
            //_________________ Add product in list_________________________________

            foreach (GridViewRow Ritem in GridView1.Rows)
            {
                Productdata Productdata = new Productdata();
                TextBox txtqty = Ritem.FindControl("txtqty") as TextBox;
                Label lblmrp = Ritem.FindControl("lbltotal") as Label;
                Label lblbv = Ritem.FindControl("lblbv") as Label;
                Label lblsellingprice = Ritem.FindControl("lblsellingprice") as Label;

                if (lblbv.Text == "")
                { totalbv = totalbv + Convert.ToDecimal(0); }
                else
                { totalbv = totalbv + Convert.ToDecimal(lblbv.Text); }

                totalquantity1 = Convert.ToInt32(txtqty.Text);//totalquantity1 + 

                totalamt = totalamt + Convert.ToDecimal(lblmrp.Text);
                sellingprice = sellingprice + Convert.ToDecimal(lblsellingprice.Text);


                if (Convert.ToInt32(txtqty.Text) != 0)
                {

                    HiddenField hdPID = Ritem.FindControl("pidhf") as HiddenField;
                    HiddenField hdslid = Ritem.FindControl("hdfslids") as HiddenField;
                    HiddenField hdsize = Ritem.FindControl("hdfsize") as HiddenField;
                    Productdata.ProductID = Convert.ToInt32(hdPID.Value);
                    Productdata.Quantity = Convert.ToInt32(txtqty.Text);
                    Productdata.slid = hdslid.Value;
                    Productdata.Size = hdsize.Value;
                    DataRow dr1 = dt1.NewRow();
                    dr1[0] = Convert.ToInt32(hdPID.Value);
                    dr1[1] = Convert.ToInt32(txtqty.Text);
                    dr1[2] = hdslid.Value;
                    dr1[3] = 0;
                    //dr1[4] = Convert.ToInt32(hdsize.Value);
                    dt1.Rows.Add(dr1);
                    dt1.AcceptChanges();

                }
                productList.Add(Productdata);
            }
            if (Session["brid"] != null)
            {
                brid = Convert.ToInt32(Session["brid"]);
            }
            else
            {
                //brid = Convert.ToInt32(objdut.GetScalar("select max(brid) from branch_master where onlinestore=1 and bractive=1"));
                Session["brid"] = 2;//brid;
                brid = 2;
            }

            if (Session["MaxReg"] == null)
            {
                table1.Visible = true;
                table2.Visible = false;
                table3.Visible = false;
                table4.Visible = false;
                table5.Visible = false;
                return;
            }

            if (Session["SLID"] == null)
                Session["SLID"] = "1";
            totalamt = Convert.ToDecimal(lblpayableamt.Text);
            decimal shipCharge = Convert.ToDecimal(Session["shipCharge"]);
            decimal discountrate = Convert.ToDecimal(Session["Discount_Amount"]);
            decimal companydiscount = Convert.ToDecimal(Session["companydiscount"]);
            string paymode = Session["paymode"].ToString();
            string refno = Session["refno"].ToString();
            string bankname = Session["bankname"].ToString();
            //-------Shipping Details
            string sName = txtfullname.Text;
            int sstate = Convert.ToInt32(0);
            int sdistrict = Convert.ToInt32(0);
            int scity = Convert.ToInt32(0);
            string saddress = txtshippingadress.Text;
            string spincode = txtshippingpin.Text;
            string smobile = txtshippmobile.Text;
            string sEmail = txtshppemail.Text;
            //-------Billing Details
            string bName = txtbillname.Text;
            int bstate = Convert.ToInt32(0);
            int bdistrict = Convert.ToInt32(0);
            int bcity = Convert.ToInt32(0);
            string baddress = txtbilladdress.Text;
            string bpincode = txtbillpincode.Text;
            string bMobile = txtbillmobile.Text;
            string bEmail = txtbillemail.Text;
            long slid = Convert.ToInt64(Session["SLID"].ToString());
            long customerid = Convert.ToInt64(Session["custID"].ToString());
            decimal DiscountPer = Convert.ToDecimal(Session["DiscountPer"]);
            int comboid = Convert.ToInt32(Session["comboid"]);
            decimal totalme = 0;
            decimal bv = 100;
            //Fetch the subscription ID from associated company database as per relationCode of our company subscription Master table
            // int SUBID = Convert.ToInt32(objdut.GetScalar("select SubID from Customer_master where CustId=" + customerid + "").ToString());
            int SUBID = 1;
            string SUBrelationCode = objdut.GetScalar("select RelationCode from subscription_master where subid=" + SUBID + "").ToString();

            // For Grahak enter userid
            string QUE = "select TOP 1 subid from subscription_master where subcode='" + SUBrelationCode + "'";

            ViewState["associatedSUBID"] = 1;//associatedSUBID.ToString();
            if (Session["MaxReg"] != null)
            {
                int membership = 1;
                Session["MType"] = membership;
            }
            else
            {
                Session["MType"] = 1;
            }
            if (Convert.ToDouble(lbltotalamt.Text) <= 0)
            {
                lblmsg4.Text = "You have not any amount.";
                lblmsg4.ForeColor = System.Drawing.Color.Red;
                return;
            }
            else
            {
                List<Shopping.Product> Listproduct = new List<Shopping.Product>();
                totalme = Convert.ToDecimal(Session["expenserate"]);
                bv = 100;// Convert.ToDecimal(Session["BV"].ToString());
                         //intResult = Convert.ToInt32(objProductManagement.SaveProductInformation(Listproduct, 1,totalamt,totalbv,paymode,refno,bankname,1,1,"",totalbv,totalquantity1,shipCharge,brid, baddress, baddress, baddress,bMobile, bankname, bpincode,"","",baddress,"","","","","","",comboid, baddress, spincode,sEmail,DateTime.Now,0,0,0,0,1));
                intResult = Convert.ToInt32(objProductManagement.SaveProductInformation(
                   productList, Convert.ToInt64(Session["MaxReg"].ToString()), totalamt, totalamt, shipCharge, companydiscount, discountrate, paymode, refno, bankname, 0, 0, Request.UserHostAddress.ToString(), totalbv,
                   Convert.ToInt32(totalquantity1), brid, sstate, scity, sdistrict, bstate, bcity, bdistrict, saddress, baddress, spincode, bpincode, bMobile, smobile, "Product", " ", 0, Convert.ToInt32(Session["MType"]), slid, customerid, sEmail, bEmail, sName, bName, currency, totalme, DiscountPer, Convert.ToInt32(ViewState["associatedSUBID"].ToString())));
            }

            if (intResult > 0)
            {
                //

                //   }
                Session["orderNo"] = intResult.ToString();
                Session["totalBalance"] = totalamt.ToString();
                Session["mpoid"]= intResult.ToString();
                if (ddlpaymode.SelectedIndex == 2)
                {
                    Response.Redirect("Payment/BillDesk/PayRequest.aspx");
                }

                //SecureUrl url = new SecureUrl(webRoot+"/mailvalidation.aspx?id=" + encode1 + "&mailid=" + loginid + "");

                Response.Redirect("message.aspx?id=" + intResult.ToString());

            }

        }
        catch (Exception EX)
        {

            //Response.Write(EX.Message);
        }
        finally
        {


        }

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
        //    DataTable dt = objdut.GetDataTable("select  distid,distname  from district where distid='" + district + "'");
        //    if (dt.Rows.Count > 0)
        //    {
        //        ddlbilldistrict.DataSource = dt;
        //        ddlbilldistrict.DataTextField = "distname";
        //        ddlbilldistrict.DataValueField = "distid";
        //        ListItem li = new ListItem("0", "-Select district-");
        //        ddlbilldistrict.Items.Insert(0, li);
        //        ddlbilldistrict.DataBind();
        //    }

    }
    protected void binddistrict_shipp(string district)
    {
        //DataTable dt = objdut.GetDataTable("select  distid,distname  from district where distid='" + district + "'");
        //if (dt.Rows.Count > 0)
        //{

        //    ddlshippingdistrict.DataSource = dt;
        //    ddlshippingdistrict.DataTextField = "distname";
        //    ddlshippingdistrict.DataValueField = "distid";
        //    ListItem li1 = new ListItem("0", "-Select district-");
        //    ddlshippingdistrict.Items.Insert(0, li1);
        //    ddlshippingdistrict.DataBind();
        //}

    }
    protected void binddefaultdetails(long regno)
    {

        binddefaultdetails_bill(regno);
        binddefaultdetails_Shipp(regno);
    }

    protected void binddefaultdetails_bill(long regno)
    {
        string str = "select (fname+' '+lname) as name,isnull(mobile,1234567890) as mobile,emailid,ostate,sid,district,ctid,address,pincode,landmark from member_master where regno=" + regno + "";
        DataTable dtt = objdut.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            txtbillname.Text = dtt.Rows[0]["name"].ToString();
            txtbillmobile.Text = dtt.Rows[0]["mobile"].ToString();
            txtbillemail.Text = dtt.Rows[0]["emailid"].ToString();
            ddlbillstate.Text = dtt.Rows[0]["ostate"].ToString();
            binddistrict_bill(dtt.Rows[0]["district"].ToString());
            bindBillcity(dtt.Rows[0]["district"].ToString(), dtt.Rows[0]["ctid"].ToString());
            txtbilladdress.Text = dtt.Rows[0]["address"].ToString();
            txtbillpincode.Text = dtt.Rows[0]["pincode"].ToString();
            txtbillnland.Text = dtt.Rows[0]["landmark"].ToString();
            Session["mobile"] = dtt.Rows[0]["mobile"].ToString();
            Session["email"] = dtt.Rows[0]["emailid"].ToString();
        }
    }
    protected void binddefaultdetails_Shipp(long regno)
    {
        string str = "select (fname+' '+lname) as name,mobile,emailid,sid,district,ctid,ostate,address,pincode,landmark from member_master where regno=" + regno + "";
        DataTable dtt = objdut.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            txtfullname.Text = dtt.Rows[0]["name"].ToString();
            txtshippmobile.Text = dtt.Rows[0]["mobile"].ToString();
            txtshppemail.Text = dtt.Rows[0]["emailid"].ToString();
            ddlshippingstate.Text = dtt.Rows[0]["ostate"].ToString();
            binddistrict_shipp(dtt.Rows[0]["district"].ToString());
            bindShippcity(dtt.Rows[0]["district"].ToString(), dtt.Rows[0]["ctid"].ToString());
            txtshippingadress.Text = dtt.Rows[0]["address"].ToString();
            txtshippingpin.Text = dtt.Rows[0]["pincode"].ToString();
            txtnearestlandmark.Text = dtt.Rows[0]["landmark"].ToString();
        }
    }



    private void sendEmail(string email)
    {
        try
        {
            DataTable dtt1 = objdut.GetDataTable("select mm.Custid, mm.custname,MM.custEmail,mm.Custpassword from customer_master mm where mm.custid = " + Session["custID"] + "");
            DataTable companydetails = objdut.GetDataTable("select com_logo,sendingmailid,sendingmailpass,sendinghost,com_phone,company_name from company_setting");

            StringBuilder sb = new StringBuilder();

            string Enloginid = email;


            sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; font-size:0.7em;' width='100%'>");

            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append(" <img src= " + companydetails.Rows[0]["com_logo"] + " alt='Logo ' /></td>");
            sb.Append("</tr>");



            sb.Append("<tr style = 'background-color:#016887;height:25px; width:90%'");
            sb.Append("<td style = 'color:white; colspan = '5' padding-left :30px;'> &nbsp; Hi " + dtt1.Rows[0]["fname"] + ",");
            sb.Append("</td>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'");
            sb.Append("</td>");
            sb.Append("</tr>");




            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED;'>Thanks for creating your new account. You can start browsing and buying today. But before you do, we'd like to share a few tips to help you personalize and get the most out of your account");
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
            sb.Append("Your User Id is " + dtt1.Rows[0][1] + "");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED; line-height:10px;'>Your User ID is shown when  you buy on Todays Cart. It will also be displayed when you contact other " + companydetails.Rows[0]["company_name"] + " Members.");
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
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>The Team " + companydetails.Rows[0]["company_name"] + "");
            sb.Append("</td>");


            sb.Append("</table>");
            if (email != string.Empty)
            {

                string sendingimailid = companydetails.Rows[0]["sendingmailid"].ToString();
                string sendingimailpass = companydetails.Rows[0]["sendingmailpass"].ToString();
                string sendingimailserver = companydetails.Rows[0]["sendinghost"].ToString();
                MailMessage Email = new MailMessage(sendingimailid, email);
                Email.IsBodyHtml = true;
                Email.Subject = "Welcome to " + companydetails.Rows[0]["company_name"] + "., Your login Details";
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
    private void sendEmail_seller(string email)
    {
        try
        {

            DataTable companydetails = objdut.GetDataTable("select com_logo,sendingmailid,sendingmailpass,sendinghost,com_phone from company_setting");

            StringBuilder sb = new StringBuilder();

            string Enloginid = email;


            sb.Append("<table style='font-family:Verdana;font-size:9pt; border:solid 1px #48433D' width='100%'>");

            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append(" <img src= " + companydetails.Rows[0]["com_logo"] + " alt='logo' /></td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append("&nbsp;</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan='5'>A purchase order has been made on your store please arrange for delivery immediately " + companydetails.Rows[0]["company_name"] + " confirms to you the payment from the buyer.</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append("&nbsp;</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'>Sincerly,");
            sb.Append("</td>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'><br/><strong> " + companydetails.Rows[0]["company_name"] + " Team </strong><br/></td>");
            sb.Append("</tr>");


            sb.Append("</table>");
            if (email != string.Empty)
            {

                string sendingimailid = companydetails.Rows[0]["sendingmailid"].ToString();
                string sendingimailpass = companydetails.Rows[0]["sendingmailpass"].ToString();
                string sendingimailserver = companydetails.Rows[0]["sendinghost"].ToString();
                MailMessage Email = new MailMessage(sendingimailid, email);
                Email.IsBodyHtml = true;
                Email.Subject = "New " + companydetails.Rows[0]["company_name"] + " Retails Order";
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

    //protected void ddlpaymode_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    if (ddlpaymode.SelectedItem.Text.ToUpper() == "ONLINE PAYMENT")
    //    {
    //        lblmsg4.Text = "Online Payment option not active right now, please try other mode";
    //        return;
    //    }
    //    if (ddlpaymode.SelectedItem.Text.ToUpper() == "CASH")
    //    {
    //        tr2.Visible = false;
    //        trewalletbal.Visible = false;
    //        refrence.Visible = false;
    //        txtbankname.Visible = false;
    //        bank.Visible = false;
    //        date.Visible = true;
    //        txtpaydate.Enabled = false;
    //        lblmsg4.Text = "";
    //    }
    //    else
    //    {
    //        tr2.Visible = false;          
    //        trewalletbal.Visible = false;
    //        txtrefno.Visible = true;
    //        refrence.Visible = true;
    //        txtbankname.Visible = true;
    //        bank.Visible = true;
    //        date.Visible = true;
    //        lblmsg4.Text = "";
    //    }

    //}
    //protected void ddlshippingstate_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    getshipDistrict();
    //}
    //private void getshipDistrict()
    //{
    //    DataTable dt = objdut.GetDataTable("select  distid,distname  from district  where active=1 and sid=" + ddlshippingstate.SelectedValue + "");
    //    if (dt.Rows.Count > 0)
    //    {
    //        ddlshippingdistrict.DataSource = dt;
    //        ddlshippingdistrict.DataTextField = "distname";
    //        ddlshippingdistrict.DataValueField = "distid";
    //        ddlshippingdistrict.DataBind();
    //        ListItem li = new ListItem("-Select District-", "0");
    //        ddlshippingdistrict.Items.Insert(0, li);
    //        ddlshippingcity.Items.Clear();
    //        ddlshippingcity.Items.Insert(0, "--Select City--");
    //        txtshippingpin.Text = "";
    //    }

    //}
    //protected void ddlshippingdistrict_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    bindShippcity(ddlshippingdistrict.SelectedValue, "0");
    //}
    //protected void ddlshippingcity_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    txtshippingpin.Text = objdut.GetScalar("select  pincode from city  where active=1 and ctid=" + ddlshippingcity.SelectedValue).ToString();
    //}

    //protected void ddlbillstate_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    DataTable dt = objdut.GetDataTable("select  distid,distname  from district  where active=1 and sid=" + ddlbillstate.SelectedValue + "");
    //    if (dt.Rows.Count > 0)
    //    {
    //        ddlbilldistrict.DataSource = dt;
    //        ddlbilldistrict.DataTextField = "distname";
    //        ddlbilldistrict.DataValueField = "distid";
    //        ddlbilldistrict.DataBind();
    //        ListItem li = new ListItem("-Select District-", "0");
    //        ddlbilldistrict.Items.Insert(0, li);
    //        ddlbillcity.Items.Clear();
    //        ddlbillcity.Items.Insert(0, "--Select City--");
    //        txtbillpincode.Text = "";
    //    }
    //}
    //protected void ddlbilldistrict_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    bindBillcity(ddlbilldistrict.SelectedValue, "0");
    //}
    //protected void ddlbillcity_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    txtbillpincode.Text = objdut.GetScalar("select  pincode from city  where active=1 and ctid=" + ddlbillcity.SelectedValue).ToString();
    //}
    //protected void chkbill_CheckedChanged(object sender, EventArgs e)
    //{
    //    if (chkbill.Checked == true)
    //    {
    //        txtbillname.Enabled = false;
    //        txtbilladdress.Enabled = false;
    //        ddlbillstate.Enabled = false;
    //        ddlbilldistrict.Enabled = false;
    //        ddlbillcity.Enabled = false;
    //        txtbillpincode.Enabled = false;
    //        txtbillnland.Enabled = false;
    //        txtbillemail.Enabled = false;
    //        txtbillmobile.Enabled = false;
    //        if (Session["MaxReg"] != null)
    //        {
    //            binddefaultdetails_bill(Convert.ToInt64(Session["MaxReg"]));
    //        }
    //    }
    //    else
    //    {
    //        txtbillname.Enabled = true;
    //        txtbilladdress.Enabled = true;
    //        ddlbillstate.Enabled = true;
    //        ddlbilldistrict.Enabled = true;
    //        ddlbillcity.Enabled = true;
    //        txtbillpincode.Enabled = true;
    //        txtbillnland.Enabled = true;
    //        txtbillemail.Enabled = true;
    //        txtbillmobile.Enabled = true;
    //        billingclear();
    //    }
    //}
    //protected void chkshipp_CheckedChanged(object sender, EventArgs e)
    //{
    //    if (chkshipp.Checked == true)
    //    {
    //        txtfullname.Text = txtbillname.Text;
    //        txtfullname.Enabled = false;

    //        txtshippmobile.Text = txtbillmobile.Text;
    //        txtshippmobile.Enabled = false;

    //        txtshppemail.Text = txtbillemail.Text;
    //        txtshppemail.Enabled = false;

    //        txtshippingadress.Text = txtbilladdress.Text;
    //        txtshippingadress.Enabled = false;
    //        ddlshippingstate.SelectedValue = ddlbillstate.SelectedValue;
    //        ddlshippingstate.Enabled = false;
    //        getshipDistrict();
    //        ddlshippingdistrict.SelectedValue = ddlbilldistrict.SelectedValue;
    //        ddlshippingdistrict.Enabled = false;
    //        bindShippcity(ddlshippingdistrict.SelectedValue, "0");
    //        ddlshippingcity.SelectedValue = ddlbillcity.SelectedValue;
    //        ddlshippingcity.Enabled = false;

    //        txtshippingpin.Text = txtbillpincode.Text;
    //        txtshippingpin.Enabled = false;

    //        txtnearestlandmark.Text = txtbillnland.Text;
    //        txtnearestlandmark.Enabled = false;
    //        if (Session["MaxReg"] != null)
    //        {
    //            binddefaultdetails_Shipp(Convert.ToInt64(Session["MaxReg"]));
    //        }
    //    }
    //    else
    //    {
    //        txtfullname.Enabled = true;
    //        txtshippmobile.Enabled = true;
    //        txtshppemail.Enabled = true;
    //        txtshippingadress.Enabled = true;
    //        ddlshippingstate.Enabled = true;
    //        ddlshippingdistrict.Enabled = true;
    //        ddlshippingcity.Enabled = true;
    //        txtshippingpin.Enabled = true;
    //        txtnearestlandmark.Enabled = true;
    //        shippingclear();
    //    }
    //}

    protected void billingclear()
    {
        txtbillname.Text = "";
        txtbillmobile.Text = "";
        txtshippmobile.Text = "";
        txtbilladdress.Text = "";
        txtbillemail.Text = "";
        ddlbillstate.Text = "";
        billingfillstate();
        ddlbilldistrict.Items.Clear();
        ddlbilldistrict.Items.Insert(0, "--Select District--");
        ddlbillcity.Text = "";
        //ddlbillcity.Items.Insert(0, "--Select City--");
        txtbillpincode.Text = "";
        txtbillnland.Text = "";
    }
    protected void shippingclear()
    {
        txtfullname.Text = "";
        txtshippmobile.Text = "";
        txtshppemail.Text = "";
        txtshippingadress.Text = "";
        ddlshippingstate.Text = "";
        Shippingfillstate();
        ddlshippingdistrict.Items.Clear();
        ddlshippingdistrict.Items.Insert(0, "--Select District--");
        ddlshippingcity.Text = "";
        //ddlshippingcity.Items.Insert(0, "--Select City--");
        txtshippingpin.Text = "";
        txtnearestlandmark.Text = "";
    }



    protected void Button7_Click(object sender, EventArgs e)
    {
        if (rbusertype.SelectedIndex == -1)
        {
            lblmsg.Text = "Select atleast one value";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (rbusertype.SelectedIndex == 0)
        {
            table1.Visible = false;
            table2.Visible = true;
            table3.Visible = false;
            table5.Visible = false;
        }

        else if (rbusertype.SelectedIndex == 1)
        {
            table1.Visible = false;
            table2.Visible = false;
            table3.Visible = true;
            table5.Visible = false;
            ismember = 1;
            Response.Redirect("joinmember.aspx");
        }
        else
        {
            table1.Visible = false;
            table2.Visible = false;
            table3.Visible = true;
            table5.Visible = false;
            ismember = 0;
            Session["custID"] = null;
        }

    }
}