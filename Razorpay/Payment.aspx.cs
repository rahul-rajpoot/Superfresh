using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Razorpay.Api;
using System.IO;
using System.Net;
using System.Data;

public partial class Payment_Dikshant_Payment : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    public string orderId;
    public string amt;
    public string name;
    public string email;
    public string mobileno;
    public string receipt;
    protected void Page_Load(object sender, EventArgs e)
    {
      // Session["Mpoid"] = "7";
        if (Session["Mpoid"] != null)
        {
            DataTable _dt = objdut.GetDataTable("select O.*, (M.fname+' '+M.lname) as Name, M.emailid, M.Mobile from product_order O, member_master M where m.regno=O.regno and O.mpoid=" + Convert.ToInt32(Session["Mpoid"]) + "");
            if (_dt.Rows.Count > 0)
            {
                int ccnt = Convert.ToInt32(objdut.GetScalar("select count(*) from Razor_payment where mpoid="+ Session["Mpoid"] + ""));
                if (ccnt <= 0)
                {
                    objdut.ExecuteSql("Insert into Razor_payment (mpoid,totalamount) values(" + Session["Mpoid"] + ","+ _dt.Rows[0]["TotalAmount"] + ")");
                }
                amt = string.Format("{0:0}", Convert.ToInt32( _dt.Rows[0]["TotalAmount"])*100);
                name =  _dt.Rows[0]["Name"].ToString();
                email = _dt.Rows[0]["emailid"].ToString();
                mobileno = _dt.Rows[0]["Mobile"].ToString();
                receipt = _dt.Rows[0]["OrderNo"].ToString();
                
                //**************************************************
                ServicePointManager.SecurityProtocol = (SecurityProtocolType)768 | (SecurityProtocolType)3072;

                string key = "rzp_live_dGoJVL2M3Qph4V";
                string secret = "8lJO0rGJ9ZQELTA6aAb65T7C";
                RazorpayClient client = new RazorpayClient(key, secret);
                Dictionary<string, object> options = new Dictionary<string, object>();
                options.Add("amount", amt); // amount in the smallest currency unit
                options.Add("receipt", receipt);
                options.Add("currency", "INR");
                options.Add("payment_capture", "0");
                Order order = client.Order.Create(options);
                orderId = order.Attributes["id"];
            
            }
        } 
    }
}