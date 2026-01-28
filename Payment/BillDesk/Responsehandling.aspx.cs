using libBillDeskNET;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class PayU_Responsehandling : System.Web.UI.Page
{
    public string webroot = System.Configuration.ConfigurationManager.AppSettings["webRoot"];
    DataUtility objDUT = new DataUtility();
    string SecretKey = "H19MTJVpQl99VfHO5DPZcBopl0Fq57YF";

    string transactionid = string.Empty, transaction_error_type = string.Empty, orderid=string.Empty, payment_method_type=string.Empty, transaction_date=string.Empty;
    string charge_amount = string.Empty, transaction_error_desc=string.Empty, auth_status=string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        var sr = new StreamReader(Request.InputStream);
        string data = sr.ReadToEnd().ToString();
        objDUT.ExecuteSql("insert into test values('" + data + "')");

        string[] a=data.Split('&');
        foreach (string s in a)
        {
            if (s.Contains("transaction_response"))
            {
                string[] p = s.Split('=');
                dynamic response = JObject.Parse(JsonWebToken.Decode(p[1], SecretKey));
                objDUT.ExecuteSql("insert into test values('" + response.ToString() + "')");

                transactionid = response["transactionid"];
                charge_amount = response["charge_amount"];
                transaction_error_desc = response["transaction_error_desc"];
                transaction_error_type = response["transaction_error_type"];
                orderid = response["orderid"];
                payment_method_type = response["payment_method_type"];
                transaction_date = response["transaction_date"];
                auth_status = response["auth_status"];

                objDUT.ExecuteSql("Update Online_payment set transactionid='" + transactionid + "', returnAmount='" + charge_amount + "', transaction_error_type='"+ transaction_error_type + "', transaction_error_desc='"+ transaction_error_desc + "', payment_method_type='"+ payment_method_type + "', Paymentstatus='" + auth_status + "' where mpoid='" + orderid + "'  ");
                if (auth_status == "300" && transaction_error_type == "success")
                {
                    SqlParameter[] objMemInsert = new SqlParameter[7];

                    objMemInsert[0] = new SqlParameter("@MPOID", SqlDbType.BigInt, 8);
                    objMemInsert[0].Value = Convert.ToInt64(orderid);
                    objMemInsert[1] = new SqlParameter("@status", SqlDbType.Int);
                    objMemInsert[1].Value = Convert.ToInt32(1);
                    objMemInsert[2] = new SqlParameter("@ADID", SqlDbType.VarChar, 30);
                    objMemInsert[2].Value = "2";
                    objMemInsert[3] = new SqlParameter("@IPAdd", SqlDbType.VarChar, 200);
                    objMemInsert[3].Value = GetIpValue();
                    objMemInsert[4] = new SqlParameter("@appComment", SqlDbType.VarChar, 500);
                    objMemInsert[4].Value = "Online Order Auto Updated";
                    objMemInsert[5] = new SqlParameter("@callfrom", SqlDbType.Int);
                    objMemInsert[5].Value = 1;
                    objMemInsert[6] = new SqlParameter("@intResult", SqlDbType.Int);
                    objMemInsert[6].Direction = ParameterDirection.Output;
                    int intResult = objDUT.ExecuteSqlSP(objMemInsert, "sp_UpdateOrder");
                    if (intResult == 1)
                    {
                        objDUT.ExecuteSql("Update [Online_payment] set thirdPartyStatus=1 where mpoid='"+ orderid +"'");
                    }
                }
                
                Session["mpoid"] = orderid;
                Response.Redirect("../Paysuccess.aspx");

            }
        }

        

        //try
        //{

        //    string[] merc_hash_vars_seq;
        
        //    string hash_seq = "key|txnid|amount|productinfo|firstname|email|udf1|udf2|udf3|udf4|udf5|udf6|udf7|udf8|udf9|udf10";

        //    if (Request.Form["status"] == "success")
        //    {
        //        DataTable dtmem = objDUT.GetDataTable("select PaymentUniqueID, Amount, orderType, mpoid, kid from paymentdetail_online where PaymentUniqueID='" + Request.Form["txnid"].ToString() + "'");
        //        if (dtmem.Rows.Count > 0)
        //        {

        //        }

        //        Session["Mode"] = Request.Form["Mode"];
        //        Session["status"] = Request.Form["status"];
        //        Session["Error"] = Request.Form["Error"];
        //        Session["PG_type"] = Request.Form["PG_type"];
        //        Session["bank_ref_num"] = Request.Form["bank_ref_num"];
        //        Session["payumoneyid"] = Request.Form["payumoneyid"];
        //        Session["key"] = Request.Form["key"];
        //        Session["txnid"] = Request.Form["txnid"];
        //        Session["amount"] = Request.Form["amount"];
        //        Session["productinfo"] = Request.Form["productinfo"];
        //        Session["firstname"] = Request.Form["firstname"];
        //        Session["email"] = Request.Form["email"];
        //        Session["hash"] = Request.Form["hash"];


        //        merc_hash_vars_seq = hash_seq.Split('|');
        //        Array.Reverse(merc_hash_vars_seq);
        //        merc_hash_string = ConfigurationManager.AppSettings["SALT"] + "|" + Request.Form["status"];


        //        foreach (string merc_hash_var in merc_hash_vars_seq)
        //        {
        //            merc_hash_string += "|";
        //            merc_hash_string = merc_hash_string + (Request.Form[merc_hash_var] != null ? Request.Form[merc_hash_var] : "");
        //        }

        //        //Response.Write(merc_hash_string);
        //        merc_hash = Generatehash512(merc_hash_string).ToLower();



        //        if (merc_hash != Request.Form["hash"])
        //        {
        //            //Response.Write("Hash value did not matched");
        //            Response.Redirect("Failure.aspx");
        //        }
        //        else if (Convert.ToDecimal(Session["Amount"].ToString()) != Convert.ToDecimal(dtmem.Rows[0]["Amount"].ToString()))
        //        {
        //            Response.Redirect("Failure.aspx");
        //        }
        //        else
        //        {
        //            order_id = Request.Form["txnid"];

        //            int regst = Convert.ToInt32(objDUT.ExecuteSql("update paymentdetail_online set PaymentMethod='" + Session["Mode"].ToString() + "',Status='" + Session["status"].ToString() + "',error='" + Session["Error"].ToString() + "',PG_type='" + Session["PG_type"].ToString() + "',bank_ref_num='" + Session["bank_ref_num"].ToString() + "',hash='" + Session["hash"].ToString() + "',mpoid="+Convert.ToInt32(Session["MaxReg"]) +" where PaymentUniqueID='" + Request.Form["txnid"].ToString() + "'"));

        //            if (dtmem.Rows[0]["orderType"].ToString() == "J")
        //            {
        //                SqlParameter[] objMemInsert = new SqlParameter[5];

        //                objMemInsert[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt, 8);
        //                objMemInsert[0].Value = Convert.ToInt32(Session["MaxReg"]);
        //                objMemInsert[1] = new SqlParameter("@kid", SqlDbType.Int);
        //                objMemInsert[1].Value = Convert.ToInt32(dtmem.Rows[0]["Kid"].ToString());
        //                objMemInsert[2] = new SqlParameter("@payMode", SqlDbType.VarChar, 30);
        //                objMemInsert[2].Value = "Online";
        //                objMemInsert[3] = new SqlParameter("@epinno", SqlDbType.VarChar, 25);
        //                objMemInsert[3].Value = Request.Form["txnid"].ToString();
        //                objMemInsert[4] = new SqlParameter("@intResult", SqlDbType.Int);
        //                objMemInsert[4].Direction = ParameterDirection.Output;
        //                int intResult = objDUT.ExecuteSqlSP(objMemInsert, "Sp_recharge");

        //                if (intResult == 0)
        //                {

        //                }


        //                Response.Redirect(webroot + "Welcome.aspx?welcom=letter");
        //            }
        //            else if (dtmem.Rows[0]["orderType"].ToString() == "P")
        //            {
        //                SqlParameter[] objMemInsert = new SqlParameter[7];

        //                objMemInsert[0] = new SqlParameter("@MPOID", SqlDbType.BigInt, 8);
        //                objMemInsert[0].Value = Convert.ToInt64(dtmem.Rows[0]["mpoid"].ToString());
        //                objMemInsert[1] = new SqlParameter("@status", SqlDbType.Int);
        //                objMemInsert[1].Value = Convert.ToInt32(1);
        //                objMemInsert[2] = new SqlParameter("@ADID", SqlDbType.VarChar, 30);
        //                objMemInsert[2].Value = "1";
        //                objMemInsert[3] = new SqlParameter("@IPAdd", SqlDbType.VarChar, 200);
        //                objMemInsert[3].Value = GetIpValue();
        //                objMemInsert[4] = new SqlParameter("@appComment", SqlDbType.VarChar, 500);
        //                objMemInsert[4].Value = "Online Order Auto Updated";
        //                objMemInsert[5] = new SqlParameter("@callfrom", SqlDbType.Int);
        //                objMemInsert[5].Value = 0;
        //                objMemInsert[6] = new SqlParameter("@intResult", SqlDbType.Int);
        //                objMemInsert[6].Direction = ParameterDirection.Output;
        //                int intResult = objDUT.ExecuteSqlSP(objMemInsert, "sp_UpdateOrder");
        //                Response.Redirect("~/BOM/Message.aspx");
        //            }
        //                //Hash value did not matched
        //        }

        //    }

        //    else
        //    {
        //        failed.Visible = true;
        //        //Response.Write("Payment Failed");
        //        //Response.Redirect("Failure.aspx");
        //        //osc_redirect(osc_href_link(FILENAME_CHECKOUT, 'payment' , 'SSL', null, null,true));

        //    }
        //}

        //catch (Exception ex)
        //{
        //    Response.Write("<span style='color:red'>" + ex.Message + "</span>");

        //}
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


    public string GetIpValue()
    {
        string ipAdd = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
        if (string.IsNullOrEmpty(ipAdd))
        {
            ipAdd = Request.ServerVariables["REMOTE_ADDR"];
        }
        return ipAdd;
    }

}