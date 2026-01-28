using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Reflection;
using System.Collections;
using AjaxControlToolkit;
using System.Collections.Specialized;
using System.Web.Services;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Configuration;
using System.Text;
using System.IO;
using SmartSoft.QueryStringEncryption;

public partial class Joining_payment_options : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    Utility obDut = new Utility();
    private static string API_KEY = "b47d636d-a911-4be3-86f4-ad07333b7be9";
    string btcc = "";
    protected void Page_Load(object sender, EventArgs e)
    {
       
        if (!IsPostBack)
        {
            ViewState["id"] = Request.QueryString["handler"];
            
            DataTable _dt = objdut.GetDataTable("select kid,kitcode,kitprice from kit_master where kitactive=1 and kitType=1 and onlyadmin=0 order by kid");
            if (_dt.Rows.Count > 0)
            {                
                ddlkit.DataSource = _dt;
                ddlkit.DataTextField = "kitcode";
                ddlkit.DataValueField = "kid";
                ddlkit.DataBind();
                ddlkit.Items.Insert(0, "Select package");
            }

          
        }

    }
    static string makeAPICall(string v)
    {

        //var URL = new UriBuilder("https://pro-api.coinmarketcap.com/v1/cryptocurrency/quotes/latest");
        //ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls;
        //var queryString = HttpUtility.ParseQueryString(string.Empty);
        //queryString["symbol"] = "BTC";
        //URL.Query = queryString.ToString();
        //var client = new WebClient();
        //client.Headers.Add("X-CMC_PRO_API_KEY", API_KEY);
        //client.Headers.Add("Accepts", "application/json");


        //return client.DownloadString(URL.ToString());
        string Result_FromSMS = "";
        StreamWriter myWriter = null;
		
		ServicePointManager.Expect100Continue = true;
        ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls
               | SecurityProtocolType.Tls11
               | SecurityProtocolType.Tls12
               | SecurityProtocolType.Ssl3;
		
        HttpWebRequest objRequest = (HttpWebRequest)WebRequest.Create("https://blockchain.info/tobtc?currency=EUR&value=" + v +"");
        objRequest.Method = "POST";
        objRequest.ContentType = "application/x-www-form-urlencoded";
        myWriter = new StreamWriter(objRequest.GetRequestStream());
        //myWriter.Write(strRequest);
        myWriter.Close();
        HttpWebResponse objResponse = (HttpWebResponse)objRequest.GetResponse();
        using (StreamReader sr = new StreamReader(objResponse.GetResponseStream()))
        {
            Result_FromSMS = sr.ReadToEnd();
            sr.Close();
        }
        return Result_FromSMS;


    


    }
    private void SetErrror(string errortext)
    {

        div_msg.Visible = false;
        div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error : </strong>" + Message;
        div_error.Attributes.Add("class", "alert alert-error");
        div_error.Visible = true;
    }

    string Message = "";
    
    protected void ddlkit_SelectedIndexChanged(object sender, EventArgs e)
    {
        div_error.InnerHtml = "";
        div_error.Attributes.Add("class", "alert alert-error");
        div_error.Visible = false;


        if (ddlkit.SelectedIndex > 0)
        {
            DataTable d = objdut.GetDataTable("select  kitprice, kitDesc from kit_master where kid=" + ddlkit.SelectedValue + "");
            txtamount.Value = string.Format("{0:f}", Convert.ToDecimal(d.Rows[0]["kitprice"].ToString()));
            lblPackDesc.Text = d.Rows[0]["KitDesc"].ToString();
            Session["Amount"] = txtamount.Value;
            string data = makeAPICall(txtamount.Value);
            lblBTC.Text = data;
        }
    }

    protected void Cancel_Button_ServerClick(object sender, EventArgs e)
    {

    }

    protected void ddlpaymode_SelectedIndexChanged(object sender, EventArgs e)
    {
        div_error.InnerHtml = "";
        div_error.Attributes.Add("class", "alert alert-error");
        div_error.Visible = false;

        if (ddlpaymode.SelectedValue == "E-Pin")
        {
            div_voucher.Visible = true;
            div_wallet.Visible = false;
        }
        if (ddlpaymode.SelectedValue == "Wallet")
        {
            div_voucher.Visible =false;
            div_wallet.Visible = true;
        }
        if (ddlpaymode.SelectedValue == "Cash")
        {
            div_cash.Visible = false;
        }
        else
        {
            div_cash.Visible = false;
        }

    }
    public void Save()
    {

            DataTable _dt = objdut.GetDataTable("SElect * from pre_member_master where id="+ ViewState["id"] + "");
            string date = DateTime.Now.ToString("MM/dd/yyyy");
            string strSPInsert = "sp_InsertNetwork";

            SqlParameter[] objMemInsert = new SqlParameter[49];

            objMemInsert[0] = new SqlParameter("@introRegNo", SqlDbType.BigInt, 8);
            objMemInsert[0].Value = Convert.ToInt64(_dt.Rows[0]["Introregno"]);
            

            objMemInsert[1] = new SqlParameter("@introSide", SqlDbType.Char, 1);
            objMemInsert[1].Value = _dt.Rows[0]["IntroSide"].ToString();

            objMemInsert[2] = new SqlParameter("@title", SqlDbType.VarChar, 10);
            objMemInsert[2].Value = _dt.Rows[0]["title"].ToString();

            objMemInsert[3] = new SqlParameter("@fName", SqlDbType.VarChar, 50);
            objMemInsert[3].Value = _dt.Rows[0]["fname"];

            objMemInsert[4] = new SqlParameter("@lName", SqlDbType.VarChar, 50);
            objMemInsert[4].Value = _dt.Rows[0]["lname"];

            objMemInsert[5] = new SqlParameter("@gender", SqlDbType.Int);
            objMemInsert[5].Value = Convert.ToInt32(_dt.Rows[0]["Gender"]);


            objMemInsert[6] = new SqlParameter("@dob", SqlDbType.VarChar, 50);
            objMemInsert[6].Value = _dt.Rows[0]["dob"];

            objMemInsert[7] = new SqlParameter("@payMode", SqlDbType.VarChar, 50);
            objMemInsert[7].Value = ddlpaymode.SelectedValue;

            objMemInsert[8] = new SqlParameter("@address", SqlDbType.VarChar, 100);
            objMemInsert[8].Value = "";

            objMemInsert[9] = new SqlParameter("@sid", SqlDbType.Int, 4);
            objMemInsert[9].Value = Convert.ToInt32(_dt.Rows[0]["sid"]);

            objMemInsert[10] = new SqlParameter("@DistId", SqlDbType.Int, 4);
            objMemInsert[10].Value = 0;


            objMemInsert[11] = new SqlParameter("@pinCode", SqlDbType.VarChar, 6);
            objMemInsert[11].Value = _dt.Rows[0]["pincode"];


            objMemInsert[12] = new SqlParameter("@mobile", SqlDbType.VarChar, 50);
            objMemInsert[12].Value = _dt.Rows[0]["mobile"];



            objMemInsert[13] = new SqlParameter("@email", SqlDbType.VarChar, 50);
            objMemInsert[13].Value = _dt.Rows[0]["email"];

            objMemInsert[14] = new SqlParameter("@panNo", SqlDbType.VarChar, 10);
            objMemInsert[14].Value = _dt.Rows[0]["panno"];

            objMemInsert[15] = new SqlParameter("@chk_dft_Ref_no", SqlDbType.VarChar, 50);
            if (ddlpaymode.SelectedValue == "E-Pin")
            {
                objMemInsert[15].Value = txtvoucher.Value;// Session["evoucherno"].ToString();
            }
            if (ddlpaymode.SelectedValue == "Wallet")
            {
                objMemInsert[15].Value = txtUserName.Value;
            }
            if (ddlpaymode.SelectedValue == "Cash")
            {
                objMemInsert[15].Value = "";
            }
            objMemInsert[16] = new SqlParameter("@kcode", SqlDbType.Int, 4);
            objMemInsert[16].Value = Convert.ToInt32(ddlkit.SelectedValue);

            objMemInsert[17] = new SqlParameter("@NomineeName", SqlDbType.VarChar, 100);
            objMemInsert[17].Value = "";

            objMemInsert[18] = new SqlParameter("@NominiRel", SqlDbType.VarChar, 100);
            objMemInsert[18].Value = "";

            objMemInsert[19] = new SqlParameter("@txtusername", SqlDbType.VarChar, 50);
            objMemInsert[19].Value = _dt.Rows[0]["username"];

            objMemInsert[20] = new SqlParameter("@txtpwd", SqlDbType.VarChar, 100);
            objMemInsert[20].Value = _dt.Rows[0]["password"];

            objMemInsert[21] = new SqlParameter("@security_question", SqlDbType.Int, 4);
            objMemInsert[21].Value = 0;

            objMemInsert[22] = new SqlParameter("@security_ans", SqlDbType.VarChar, 250);
            objMemInsert[22].Value = "";

            objMemInsert[23] = new SqlParameter("@AcHolderName", SqlDbType.VarChar, 50);
            objMemInsert[23].Value = "";

            objMemInsert[24] = new SqlParameter("@CoreBank", SqlDbType.VarChar, 200);
            objMemInsert[24].Value = "";


            objMemInsert[25] = new SqlParameter("@AccountNo", SqlDbType.VarChar, 20);
            objMemInsert[25].Value = "";

            objMemInsert[26] = new SqlParameter("@bankbranch", SqlDbType.VarChar, 100);

            objMemInsert[26].Value = "";

            objMemInsert[27] = new SqlParameter("@ifsc", SqlDbType.VarChar, 50);
            objMemInsert[27].Value = "";


            objMemInsert[28] = new SqlParameter("@statename", SqlDbType.VarChar, 250);
            objMemInsert[28].Value = "";

            objMemInsert[29] = new SqlParameter("@ocity", SqlDbType.VarChar, 250);
            objMemInsert[29].Value = "";

            objMemInsert[30] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            objMemInsert[30].Direction = ParameterDirection.Output;

            objMemInsert[31] = new SqlParameter("@Pcode", SqlDbType.BigInt, 8);
            objMemInsert[31].Value = Convert.ToInt32(0);//  

            objMemInsert[32] = new SqlParameter("@fatherName", SqlDbType.VarChar, 50);
            objMemInsert[32].Value = "";

            objMemInsert[33] = new SqlParameter("@landmark", SqlDbType.VarChar, 100);
            objMemInsert[33].Value = "";

            objMemInsert[34] = new SqlParameter("@joinas", SqlDbType.VarChar, 50);
            objMemInsert[34].Value = "Indivisual";

            objMemInsert[35] = new SqlParameter("@cid ", SqlDbType.Int, 4);
            objMemInsert[35].Value = Convert.ToInt32(_dt.Rows[0]["cid"]);

            objMemInsert[36] = new SqlParameter("@distname ", SqlDbType.VarChar, 100);
            objMemInsert[36].Value = "";

            objMemInsert[37] = new SqlParameter("@bankaddress ", SqlDbType.VarChar, 100);
            objMemInsert[37].Value = "";

            objMemInsert[38] = new SqlParameter("@MaxregNo", SqlDbType.BigInt);
            objMemInsert[38].Direction = ParameterDirection.Output;
            objMemInsert[39] = new SqlParameter("@depths", SqlDbType.Int, 4);
            objMemInsert[39].Value = ViewState["DepthM"];
            objMemInsert[40] = new SqlParameter("@ctid ", SqlDbType.Int, 4);
            objMemInsert[40].Value = Convert.ToInt32(_dt.Rows[0]["ctid"]);
            objMemInsert[41] = new SqlParameter("@maxpayno ", SqlDbType.Int, 4);
            objMemInsert[41].Value = Convert.ToInt32(objdut.GetScalar("select isnull(max(payid),0)+1 from payout ").ToString());
            objMemInsert[42] = new SqlParameter("@ddlpackage ", SqlDbType.VarChar, 20);
            objMemInsert[42].Value = ddlkit.SelectedItem.Text;

            objMemInsert[43] = new SqlParameter("@packageid ", SqlDbType.Int, 4);
            objMemInsert[43].Value = Convert.ToInt32(ddlkit.SelectedValue);// objJDS2.packageid;

            objMemInsert[44] = new SqlParameter("@parentregnob ", SqlDbType.Int, 4);
            objMemInsert[44].Value = 0;// P_regno;

            objMemInsert[45] = new SqlParameter("@parentsideb ", SqlDbType.Char, 4);
            objMemInsert[45].Value = "L";// Session["Pside"].ToString();

            objMemInsert[46] = new SqlParameter("@MobileCode", SqlDbType.VarChar, 50);
            objMemInsert[46].Value = _dt.Rows[0]["MobileC"];

            objMemInsert[47] = new SqlParameter("@brid", SqlDbType.Int);
            objMemInsert[47].Value = 1;// Convert.ToInt32(objJDS1.brid);
            
            objMemInsert[48] = new SqlParameter("@SecurityCode", SqlDbType.VarChar, 25);
            objMemInsert[48].Value = _dt.Rows[0]["TransPassword"];

        /*
        foreach (SqlParameter p in objMemInsert)
        {
            Response.Write(p.ParameterName + "=" + p.Value + "<br>");
        }
        */
        //return;

        int intResult = objdut.ExecuteSqlSP(objMemInsert, strSPInsert);

            if (intResult > 0 && Convert.ToInt64(objMemInsert[38].Value) != 0)
            {

                Session["MaxRegA"] = _dt.Rows[0]["username"].ToString();
				Session["VMaxReg"] = objMemInsert[38].Value;
                Session["VKid"] = ddlkit.SelectedValue;

                div_msg.InnerHtml = "<button data-dismiss='alert' class='close'>×</button> Welcome, you have successfully join.";
                div_msg.Attributes.Add("class", "alert alert-success");
                div_msg.Visible = true;
                div_error.Visible = false;
				if (ddlpaymode.SelectedValue == "OnlinePayment")
				{
					Response.Redirect("Payment/PayU/Payrequest.aspx?id=J");
				}
				else
				{
					Response.Redirect("Welcome.aspx?welcom=letter");
				}
               
            }
            else
            {
                if (intResult == 0)
                {
                    div_msg.Visible = false;
                    div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error: Epin is already used.</strong>";
                    div_error.Attributes.Add("class", "alert alert-error");
                    div_error.Visible = true;
                }
            }
    }


    public void GOURL_PAYMENT(string coin)
    {
        // long Regno = Convert.ToInt64(objDUT.GetScalar("select max(regno)  from member_master "));
        //long Regno = Convert.ToInt64(Session["MaxReg"].ToString());
        //long Regno = Convert.ToInt64("1390");
        DataTable _dt = objdut.GetDataTable("select fname+' '+lname as Name, username, email, cid as ocountry from Pre_Member_Master where ID=" + ViewState["id"].ToString() + "");

        if (_dt.Rows.Count > 0)
        {
            Decimal fee = 0, amount = 0, ActivationFee = 0;
            string coinName = "", coinpayments = "";
            if (coin == "BTC")
            {
                coinpayments = "coinpayments";
                amount = Convert.ToDecimal(lblBTC.Text);
                fee = 0; ;
                ActivationFee = 0;// Convert.ToDecimal(lblactivfee.Text);

                coinName = "Bitcoin";
            }
            /*
             if (coin == "Wallet")
            {
                amount = Convert.ToDecimal(lbltotalprice.Text);
                fee = 0;// Convert.ToDecimal(lbltotalprice.Text) * Convert.ToDecimal(0.0);
                ActivationFee = Convert.ToDecimal(lblactivfee.Text);
                coinName = "Wallet";
                coinpayments = "walletpayments";
            }
            */
            if (amount <= 0)
            {
                // Response.Redirect(Web);
            }
            //Response.Write(Convert.ToDecimal(payamnt.Value) + "-" + fee.ToString() + "=" + Convert.ToDecimal(0.001));
            //return;

            SqlParameter[] param = new SqlParameter[15];
            param[0] = new SqlParameter("@Regno", SqlDbType.VarChar, 100);
            param[0].Value = ViewState["id"].ToString();
            param[1] = new SqlParameter("@private_key", SqlDbType.VarChar, 100);
            param[1].Value = "KEY";
            param[2] = new SqlParameter("@Kitid", SqlDbType.Int);
            param[2].Value = Convert.ToInt32(ddlkit.SelectedValue);
            param[3] = new SqlParameter("@boxid", SqlDbType.VarChar, 100);
            param[3].Value = _dt.Rows[0]["email"].ToString();
            param[4] = new SqlParameter("@boxtype", SqlDbType.VarChar, 50);
            param[4].Value = coinpayments;
            param[5] = new SqlParameter("@userId", SqlDbType.VarChar, 200);
            param[5].Value = _dt.Rows[0]["username"].ToString();
            param[6] = new SqlParameter("@usercountry", SqlDbType.VarChar, 50);
            param[6].Value = _dt.Rows[0]["ocountry"].ToString();
            param[7] = new SqlParameter("@amount", SqlDbType.Decimal);
            param[7].Value = Convert.ToDecimal(amount);
            param[8] = new SqlParameter("@amountusd", SqlDbType.Money);
            param[8].Value = Convert.ToDecimal(txtamount.Value);
            param[9] = new SqlParameter("@fee", SqlDbType.Decimal);
            param[9].Value = fee;
            param[10] = new SqlParameter("@intResult", SqlDbType.BigInt);
            param[10].Direction = ParameterDirection.Output;
            param[11] = new SqlParameter("@coinlabel", SqlDbType.VarChar, 10);
            param[11].Value = coin;
            param[12] = new SqlParameter("@coinname", SqlDbType.VarChar, 50);
            param[12].Value = coinName;
            param[13] = new SqlParameter("@Quantity", SqlDbType.Int);
            param[13].Value = Convert.ToInt32("1");
            param[14] = new SqlParameter("@ActivationFee", SqlDbType.Money);
            param[14].Value = ActivationFee;


            long result = objdut.ExecuteSqlSP(param, "sp_initializeDeposit");
            if (result > 0)
            {
                //string Remark = "Purchase Package:" + ddlkit.SelectedItem.ToString() + " QTY:" + 1 + " and Payment Mode:" + coinName + " by UserName:" + Session["Mloginid"].ToString() + ", hit ";
                //string TryTo = "PURCHASEPACKAGE";
                //string UserID = Session["Mloginid"].ToString();
                //string iResult = objUT.User_log(UserID, TryTo, Remark);

                //long regno = Convert.ToInt64(objdut.GetScalar("select regno from member_master where loginid='" + UserID + "'"));
                Session["MaxReg"] = ViewState["id"].ToString();// regno;
                Session["Orderid"] = result.ToString();

                if (coin == "BTC")
                {
                    Response.Redirect("Payment/depositpay.aspx?Data=" + Encryption64.Encrypt(result.ToString(), "abc") + "");
                }
                //if (coin == "Wallet")
                //{
                //    Response.Redirect("WalletPayment.aspx?Data=" + Encryption64.Encrypt(result.ToString(), "abc") + "");
                //}
            }
        }
    }


    protected void btnsave_ServerClick(object sender, EventArgs e)
    {
        div_error.InnerHtml = "";
        div_error.Attributes.Add("class", "alert alert-error");
        div_error.Visible = false;

        if (ddlkit.SelectedValue == "Select package")
        {
            div_msg.Visible = false;
            div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Required : </strong>Select Package";
            div_error.Attributes.Add("class", "alert alert-error");
            div_error.Visible = true;
            return;
        }
        if (ddlpaymode.SelectedValue == "0")
        {
            div_msg.Visible = false;
            div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Required : </strong>Select Payment Mode";
            div_error.Attributes.Add("class", "alert alert-error");
            div_error.Visible = true;
            return;
        }
        if (!chkTerms.Checked)
        {
            div_msg.Visible = false;
            div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error: </strong>You must accept our Terms & Conditions";
            div_error.Attributes.Add("class", "alert alert-error");
            div_error.Visible = true;
            return;
        }
        if (ddlpaymode.SelectedValue == "BTC")
        {
            GOURL_PAYMENT("BTC");
        }
        if (ddlpaymode.SelectedValue == "Cash")
        {
            Save();
        }
        if (ddlpaymode.SelectedValue == "OnlinePayment")
        {
            Save();
        }
        if (ddlpaymode.SelectedValue== "E-Pin")
        {
            int ccntpin = Convert.ToInt32(objdut.GetScalar("Select count(*) from epin_master where epinnumber='"+txtvoucher.Value+"' and sepinid>0 and regno=0 and kid="+ddlkit.SelectedValue+" and eActive=1"));
            if (ccntpin <= 0)
            {
                div_msg.Visible = false;
                div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Required : </strong>Enter Valid Voucher No.";
                div_error.Attributes.Add("class", "alert alert-error");
                div_error.Visible = true;
                return;
            }
        }
        if (ddlpaymode.SelectedValue == "Wallet")
        {
            int ccntpin = Convert.ToInt32(objdut.GetScalar("Select count(*) from member_Login where Loginid='" + txtUserName.Value + "' and Password='"+ txtPass.Value +"' and ePassword='" + txtSPin.Value + "'"));
            if (ccntpin <= 0)
            {
                div_msg.Visible = false;
                div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Required : </strong>Enter valid user credentials";
                div_error.Attributes.Add("class", "alert alert-error");
                div_error.Visible = true;
                return;
            }

            
            long r = obDut.GetRegistrationNo(txtUserName.Value);
            Decimal ba = CurrentBalance.getBalance(r, 0);
            if (ba < Decimal.Parse(txtamount.Value))
            {
                div_msg.Visible = false;
                div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error : </strong>You don't have sufficient balance in wallet";
                div_error.Attributes.Add("class", "alert alert-error");
                div_error.Visible = true;
                return;
            }
            
        }
        
        
    }
}
