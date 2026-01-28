using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using SmartSoft.QueryStringEncryption;
using System.Data;
using System.Net;
using System.IO;
using System.Data.SqlClient;
public partial class BOM_paymentRequestDetails : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    string[] a;
    long acid = 0;
    decimal CurrentBTCRate = 0;
    Decimal MerchantAvailableBalance = 0;


    protected void Page_Load(object sender, EventArgs e)
    {

        if (!Page.IsPostBack)
        {
            try
            {

                a = Encryption64.Decrypt(Request.QueryString[0], "abc").Split('=');
                acid = Convert.ToInt64(a[0]);
                ViewState["acid"] = acid.ToString();

                string Query = @"select t.bankname,t.BranchName, t.Bankname,t.trAppDate, M.Loginid,name= M.fname+' '+M.Lname, t.trStatus, t.ip, t.regNo,token=T.trCode, T.trAmount, T.acid, t.debit,t.TransDate,
                                t.trStatus, t.trKid,'state'=case when t.trStatus=0 then 'Under Process' when (t.trStatus=1 and t.trKid=1) then 'Rejected' when (t.trStatus=1 and t.trKid=0) then 'Completed' end,
                                'WA'= t.AccountNo, t.tdsRate, t.tdsAmount, t.handlingcharge,	t.handlingrate, t.walletType, t.txn, t.IFSCCode
                            from Member_Account T left outer join  Member_Master M on T.regno=M.regNo where t.transType='Withdraw'  and T.acid=" + acid + "";

                DataTable dt = objdut.GetDataTable(Query);
                lblUserName.Text = dt.Rows[0]["Loginid"].ToString();
                lblName.Text = dt.Rows[0]["name"].ToString();
                lblAccountNo.Text = dt.Rows[0]["WA"].ToString();
                lblIP.Text = dt.Rows[0]["ip"].ToString();
                ViewState["Bankname"] = dt.Rows[0]["Bankname"].ToString();
                lblbankName.Text = dt.Rows[0]["bankname"].ToString();
                lblIFSC.Text = dt.Rows[0]["IFSCCode"].ToString();
				
				hpL.NavigateUrl = dt.Rows[0]["txn"].ToString();
				hpL.Text = dt.Rows[0]["txn"].ToString();
				
				 if (dt.Rows[0]["walletType"].ToString() == "0")
                {
                    lblWA.Text = Session["CurrencySymbol"] + " " + String.Format("{0:f}", Convert.ToDecimal(dt.Rows[0]["debit"].ToString()));
                    //string data = makeAPICall(dt.Rows[0]["debit"].ToString());
                    //lblBt.Text = "<i class='fa fa-btc'></i>" + data;
                    lblBt.Visible =false;
                }
                else
                    lblWA.Text = "BCV " + String.Format("{0:f}", Convert.ToDecimal(dt.Rows[0]["debit"].ToString()));
				
                //lblWA.Text = Session["A_CurrencySymbol"] + " " + String.Format("{0:f}", Convert.ToDecimal(dt.Rows[0]["debit"].ToString()));

                lblTRDate.Text = dt.Rows[0]["TransDate"].ToString();
                //******************* Status
                lblStatus.Text = dt.Rows[0]["sTATE"].ToString();
                if (dt.Rows[0]["trStatus"].ToString() == "0")
                    lblStatus.CssClass = "badge purple-skin";
                else if (dt.Rows[0]["trStatus"].ToString() == "1" && dt.Rows[0]["trkid"].ToString() == "0")
                    lblStatus.CssClass = "badge green-skin";
                else
                    lblStatus.CssClass = "badge red-skin";

                //************ With Holding Tax
                lblWTax.Text = Session["A_CurrencySymbol"] + " " + String.Format("{0:f}", Convert.ToDecimal(dt.Rows[0]["tdsAmount"].ToString())) + " @" + String.Format("{0:f}", Convert.ToDecimal(dt.Rows[0]["tdsRate"].ToString())) + "%";
                lblSTax.Text = Session["A_CurrencySymbol"] + " " + String.Format("{0:f}", Convert.ToDecimal(dt.Rows[0]["handlingcharge"].ToString())) + " @" + String.Format("{0:f}", Convert.ToDecimal(dt.Rows[0]["handlingrate"].ToString())) + "%";



                lblApprovedDate.Text = dt.Rows[0]["trAppDate"].ToString();

            }
            catch (Exception ex)
            {
                Response.Write(ex.Message);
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

        HttpWebRequest objRequest = (HttpWebRequest)WebRequest.Create("https://blockchain.info/tobtc?currency=EUR&value=" + v + "");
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
}