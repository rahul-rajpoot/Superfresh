//using Microsoft.IdentityModel.JsonWebTokens;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using libBillDeskNET;
using System.IO;
using System.Drawing;
using Microsoft.SqlServer.Management.Sdk.Sfc;

public partial class Payment_BillDesk_PayRequest : System.Web.UI.Page
{
    public string authorization = string.Empty, bdorderid = string.Empty;
    public string MerChantID = "SHISUPLV2", SecretKey = "H19MTJVpQl99VfHO5DPZcBopl0Fq57YF", ReturnURL = "https://shisu.co.in/Payment/BillDesk/Responsehandling.aspx";


    DataUtility objdut = new DataUtility();
    string txnid1 = "", hash1 = "", action1 = "", type="J";
    long mpoid = 0;
    
    public string webroot = System.Configuration.ConfigurationManager.AppSettings["webRoot"];
    string CryptoKey = ConfigurationManager.AppSettings["CryptoKey"].ToString();
    public string orderId;
    public string amt;
    public string name;
    public string email;
    public string mobileno;
    public string receipt;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["mpoid"] != null)
        {
            mpoid = Convert.ToInt64(Session["mpoid"].ToString());
        }
        if (Request.QueryString.Count>0)
        {
            mpoid = Convert.ToInt64(Request.QueryString[0]);
        }

        if (mpoid>0)
        { 
            DataTable _dt = objdut.GetDataTable("select O.*, (M.fname+' '+M.lname) as Name, M.emailid, M.Mobile from product_order O, member_master M where m.regno=O.regno and O.mpoid=" + mpoid + "");
            if (_dt.Rows.Count > 0)
            {
                int ccnt = Convert.ToInt32(objdut.GetScalar("select count(*) from Online_payment where mpoid=" + mpoid + ""));
                if (ccnt <= 0)
                {
                    objdut.ExecuteSql("Insert into Online_payment (mpoid,totalamount, payment_id) values(" + mpoid + "," + _dt.Rows[0]["TotalAmount"] + "," + _dt.Rows[0]["OrderNo"] + ")");
                }
                dynamic payload = new JObject();
                payload.mercid = MerChantID;
                payload.orderid = _dt.Rows[0]["Mpoid"].ToString();
                payload.amount = string.Format("{0:f}",_dt.Rows[0]["totalAmount"]);
                payload.order_date = Convert.ToDateTime(_dt.Rows[0]["OrderDate"].ToString()).ToString("yyyy-MM-dd'T'HH:mm:ss'+05:30'"); //"2021-03-05T10:59:15+05:30";
                payload.currency = "356";
                payload.ru = ReturnURL;
                payload.additional_info = new JObject();
                payload.additional_info.additional_info1 = _dt.Rows[0]["SName"].ToString();
                payload.additional_info.additional_info2 = _dt.Rows[0]["SPhone"].ToString();
                payload.additional_info.additional_info3 = _dt.Rows[0]["brid"].ToString();
                payload.itemcode = "DIRECT";
                payload.device = new JObject();
                payload.device.init_channel = "internet";
                payload.device.ip = GetIpValue();
                payload.device.mac = "11-AC-58-21-1B-AA";
                payload.device.imei = "990000112233445";
                payload.device.accept_header = "text/html";
                payload.device.fingerprintid = "61b12c18b5d0cf901be34a23ca64bb19";

                //Create JWS Signature
                string JWS_signature = JsonWebToken.Encode(payload, SecretKey, JwtHashAlgorithm.HS256);

                //Create Order
                try
                {
                    CreateOrder(JWS_signature);
                }
                catch (Exception ex)
                {
                    Response.Write(ex.ToString());
                }
            }
        }
        else {
            lbl1.Text = "Invalid Order No";
        }
    }

    public string GetIpValue()
    {
        string ipAdd = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
        if (string.IsNullOrEmpty(ipAdd))
        {
            ipAdd = Request.ServerVariables["REMOTE_ADDR"];
        }
        return ipAdd;
    }
    public void CreateOrder(string postData)
    {
        ServicePointManager.Expect100Continue = true;
        ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls
               | SecurityProtocolType.Tls11
               | SecurityProtocolType.Tls12
               | SecurityProtocolType.Ssl3;

            string url = "https://api.billdesk.com/payments/ve1_2/orders/create";
        var request = (HttpWebRequest)WebRequest.Create(url);

        var data = Encoding.ASCII.GetBytes(postData);
        //Response.Write(postData);
        //Response.Write("<br/>");
        request.Method = "POST";
        request.ContentType = "application/jose";
        request.Accept = "application/jose";
        request.Headers.Add("bd-traceid", Guid.NewGuid().ToString().ToUpper().Replace("-", ""));
        request.Headers.Add("bd-timestamp", System.DateTime.Now.ToString("yyyyMMddhhmmss"));
        request.ContentLength = data.Length;
        request.PreAuthenticate = true;

        objdut.ExecuteSql("Update Online_payment set bdtraceid='" + Guid.NewGuid().ToString().ToUpper().Replace("-", "") + "', bdtimestamp='"+System.DateTime.Now.ToString("yyyyMMddhhmmss")+"' where  mpoid=" + Session["Mpoid"] + "");

        using (var stream = request.GetRequestStream())
        {
            stream.Write(data, 0, data.Length);
        }

        HttpWebResponse result = (HttpWebResponse)request.GetResponse();
        string Result_FromSMS;
        using (StreamReader sr = new StreamReader(result.GetResponseStream()))
        {
             Result_FromSMS = sr.ReadToEnd();
             sr.Close();
         }

        dynamic response = JObject.Parse(JsonWebToken.Decode(Result_FromSMS.ToString(), SecretKey));
        string status = response["status"];

        if (status == "ACTIVE")
        {
            authorization = response["links"][1]["headers"]["authorization"];

            bdorderid = response["links"][1]["parameters"]["bdorderid"];
            objdut.ExecuteSql("Update Online_payment set order_id='"+ bdorderid +"' where  mpoid=" + Session["Mpoid"] + "");

        }
        else
        {
            Response.Write("Response Error");
        }
    }
    public string imgG()
    {

        using (Image image = Image.FromFile(Server.MapPath("../../images/logo.png")))
        {
            using (MemoryStream m = new MemoryStream())
            {
                image.Save(m, image.RawFormat);
                byte[] imageBytes = m.ToArray();

                // Convert byte[] to Base64 String
                string base64String = Convert.ToBase64String(imageBytes);

                //Response.Write(base64String);

                return base64String;
            }
        }
    }

}



 
