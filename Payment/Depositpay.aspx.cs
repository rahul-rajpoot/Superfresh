using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using libCoinPaymentsNET;
using SmartSoft.QueryStringEncryption;
using System.Data;
using System.Data.Sql;

public partial class Payment_Depositpay : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    //CoinPayments nnn = new CoinPayments("a98985c172749750ef991630560C73136101A656C6B1b8c84800149bca4fDCc9", "908f46145a877d054d952f6e0bc11b241a464b9b5d12182becb37509dbb3c5ea");
	CoinPayments nnn = new CoinPayments("4c21F6352a330b44997eF69167a5D0fc49d981A494913E4D6bE1E375A0f8c3f0", "a3bd4be4d744e152fd1dec3174e0e037ba0b404da50de0fdd9bd77385a8a6b9a");
    long OrderID = 0;
    string amount = string.Empty, txn_id = string.Empty, address = string.Empty, status_url = string.Empty, qrcode_url = string.Empty;
    Decimal fee = 0, netAmount = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        //Response.Redirect("/");

        if (!IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                OrderID = Convert.ToInt64(Encryption64.Decrypt(Request.QueryString[0].ToString(), "abc"));
                BindDetails(OrderID);
            }
        }
    }

    public void BindDetails(long OrderNo)
    {
        DataTable _dt = objdut.GetDataTable("select amount,customFee,coinlabel, Emailid=box,userid,pool=(select kitcode from kit_master where kid=BTC_PATMENT.kitid) from BTC_PATMENT where Orderid=" + OrderNo + "");
        if (_dt.Rows.Count > 0)
        {
            netAmount = Convert.ToDecimal(_dt.Rows[0]["Amount"].ToString()) + Convert.ToDecimal(_dt.Rows[0]["customFee"].ToString());

            string cmd = "create_transaction";
            SortedList<string, string> dict = new SortedList<string, string>();
            dict.Add("version", "1");
            dict.Add("key", "a3bd4be4d744e152fd1dec3174e0e037ba0b404da50de0fdd9bd77385a8a6b9a");
            dict.Add("cmd", "create_transaction");
            dict.Add("amount", netAmount.ToString());// _dt.Rows[0]["Amount"].ToString());
            dict.Add("currency1", _dt.Rows[0]["coinlabel"].ToString());
            dict.Add("currency2", _dt.Rows[0]["coinlabel"].ToString());
           // dict.Add("address", "ETH");
            dict.Add("buyer_email", _dt.Rows[0]["Emailid"].ToString());
            dict.Add("item_name", _dt.Rows[0]["pool"].ToString());
            dict.Add("item_number", OrderNo.ToString());
            dict.Add("invoice", _dt.Rows[0]["userid"].ToString());
            dict.Add("custom", _dt.Rows[0]["userid"].ToString());
            dict.Add("ipn_url", "https://blockchainvalley.io/payment/PaymentResponse.aspx");

            ServicePointManager.Expect100Continue = true;
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls
                   | SecurityProtocolType.Tls11
                   | SecurityProtocolType.Tls12
                   | SecurityProtocolType.Ssl3;


            var json = nnn.CallAPI(cmd, dict);
            string Errormsg = json["error"];
            if (Errormsg == "ok")
            {
                var Result = json["result"];
                amount = Result["amount"];
                txn_id = Result["txn_id"];
                address = Result["address"];
                status_url = Result["status_url"];
                Session["temp"] = status_url;
                qrcode_url = Result["qrcode_url"];
                int res = Convert.ToInt32(objdut.ExecuteSql("update BTC_PATMENT set tx='" + txn_id + "',addr='" + address + "' where orderid="+OrderNo+""));
                  Response.Redirect("../PaymentPay.aspx?data=" + Encryption64.Encrypt(OrderNo.ToString(), "abc") + "&Key=" + Encryption64.Encrypt(qrcode_url, "abc") + "");
                // MyIframe.Attributes.Add("src", qrcode_url);
               // Response.Write(Result);
            }
            else
            {
                Response.Write(Errormsg);
            }
            
        }
        
    }
}