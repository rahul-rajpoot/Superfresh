using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Razorpay.Api;
public partial class Payment_Dikshant_Charge : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        DataUtility objdut = new DataUtility();
        ServicePointManager.SecurityProtocol = (SecurityProtocolType)768 | (SecurityProtocolType)3072;
        string razorpay_payment_id = Request.Form["razorpay_payment_id"];//pay_EarlDnyDA2nsWf
        string razorpay_order_id = Request.Form["razorpay_order_id"];//order_EarkXEa65OPg0F
        string razorpay_signature = Request.Form["razorpay_signature"];//73f5da6f163a85ee56be2dbeddbd7da1497de1880e0d9e2c47d76ae2a6834a1b
        // string key = "rzp_test_nAF257ouUsEtJU";
        string secret = "8lJO0rGJ9ZQELTA6aAb65T7C";
        string generated_signature = HmacSha256Digest(razorpay_order_id + "|" + razorpay_payment_id, secret);
        if (generated_signature == razorpay_signature)
        {
            DataTable _dt = objdut.GetDataTable("select O.*, (M.fname+' '+M.lname) as Name, M.emailid, M.Mobile from product_order O, member_master M where m.regno=O.regno and O.mpoid=" + Convert.ToInt32(Session["Mpoid"]) + "");
            if (_dt.Rows.Count > 0)
            {
                SqlParameter[] p = new SqlParameter[3];
                p[0] = new SqlParameter("@Mpoid", SqlDbType.BigInt);
                p[0].Value = Convert.ToInt64(Session["Mpoid"]);
                p[1] = new SqlParameter("@status", SqlDbType.Int, 4);
                p[1].Value = 1;
                p[2] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                p[2].Direction = ParameterDirection.Output;
                int returnValue =Convert.ToInt32(objdut.ExecuteSqlSP(p, "sp_changeOrderstatus").ToString());
                if (returnValue == 1)
                {
                    objdut.ExecuteSql("update Razor_payment set razorpay_payment_id='" + razorpay_payment_id + "', razorpay_order_id='" + razorpay_order_id + "', razorpay_signature='" + razorpay_signature + "',paymentstatus=1 where mpoid=" + Convert.ToInt32(Session["Mpoid"]) + "");
                    lblname.Text = _dt.Rows[0]["Name"].ToString();
                    lblemail.Text = _dt.Rows[0]["emailid"].ToString();
                    lblamount.Text = string.Format("{0:0}", _dt.Rows[0]["TotalAmount"]);
                    lbl_paymentid.Text = _dt.Rows[0]["orderNo"].ToString();
                }

            }
        }
       
    }
 
    public string HmacSha256Digest(string message, string secret)
    {
        ASCIIEncoding encoding = new ASCIIEncoding();
        byte[] keyBytes = encoding.GetBytes(secret);
        byte[] messageBytes = encoding.GetBytes(message);
        System.Security.Cryptography.HMACSHA256 cryptographer = new System.Security.Cryptography.HMACSHA256(keyBytes);

        byte[] bytes = cryptographer.ComputeHash(messageBytes);

        return BitConverter.ToString(bytes).Replace("-", "").ToLower();
    }
}