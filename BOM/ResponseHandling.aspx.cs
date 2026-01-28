using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Security.Cryptography;
using System.Text;

public partial class ResponseHandling : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
        
        string [] merc_hash_vars_seq ;
        string merc_hash_string = string.Empty;
        string merc_hash = string.Empty;
        string order_id = string.Empty;         
        string hash_seq="key|txnid|amount|productinfo|firstname|email|udf1|udf2|udf3|udf4|udf5|udf6|udf7|udf8|udf9|udf10";

        if (Request.Form["status"] == "success")
        {
            DataTable dtmem = objDUT.GetDataTable("select PaymentUniqueID,Amount from paymentdetail_online where PaymentUniqueID='" + Request.Form["txnid"].ToString() + "'");
                if (dtmem.Rows.Count > 0)
                { 

                }
            
                Session["Mode"]= Request.Form["Mode"];
                Session["status"] = Request.Form["status"];
                Session["Error"] = Request.Form["Error"];
                Session["PG_type"] = Request.Form["PG_type"];
                Session["bank_ref_num"] = Request.Form["bank_ref_num"];
                Session["payumoneyid"] = Request.Form["payumoneyid"];
                Session["key"] = Request.Form["key"];
                Session["txnid"] = Request.Form["txnid"];
                Session["amount"] = Request.Form["amount"];
                Session["productinfo"] = Request.Form["productinfo"];
                Session["firstname"] = Request.Form["firstname"];
                Session["email"] = Request.Form["email"];
                Session["hash"] = Request.Form["hash"];
            
                merc_hash_vars_seq = hash_seq.Split('|');
           Array.Reverse(merc_hash_vars_seq);
            merc_hash_string = ConfigurationManager.AppSettings["SALT"] + "|" + Request.Form["status"];


            foreach (string merc_hash_var in merc_hash_vars_seq)
            {
                merc_hash_string += "|";
                merc_hash_string = merc_hash_string + (Request.Form[merc_hash_var] != null ? Request.Form[merc_hash_var] : "");
            }
               
			//Response.Write(merc_hash_string);
            merc_hash = Generatehash512(merc_hash_string).ToLower();

            

            if (merc_hash!=Request.Form["hash"])
            {
                //Response.Write("Hash value did not matched");
                Response.Redirect("Failure.aspx");
            }
            else if (Convert.ToDecimal(Session["amount"].ToString()) != Convert.ToDecimal(dtmem.Rows[0]["amount"].ToString()))
            {
                Response.Redirect("Failure.aspx");
            }
            else
            {
                order_id = Request.Form["txnid"];

                int regst = Convert.ToInt32(objDUT.ExecuteSql("update paymentdetail_online set PaymentMethod='" + Session["Mode"].ToString() + "',Status='" + Session["status"].ToString() + "',error='" + Session["Error"].ToString() + "',PG_type='" + Session["PG_type"].ToString() + "',bank_ref_num='" + Session["bank_ref_num"].ToString() + "',hash='" + Session["hash"].ToString() + "',mpoid=" + Convert.ToInt64(Session["mpoid"].ToString()) + " where PaymentUniqueID='" + Request.Form["txnid"].ToString() + "'"));
                int regst1 = Convert.ToInt32(objDUT.ExecuteSql("update product_order set refno='" + Session["bank_ref_num"].ToString() + "' where mpoid='" + Session["mpoid"].ToString() + "'"));
                string spName = "sp_changeOrderstatus";
                SqlParameter[] parram = new SqlParameter[3];

                parram[0] = new SqlParameter("@MPOID", SqlDbType.Int);
                parram[0].Value = Convert.ToInt32(Session["mpoid"]).ToString();

                parram[1] = new SqlParameter("@status", SqlDbType.Int);
                parram[1].Value = Convert.ToInt32(1);

                parram[2] = new SqlParameter("@intResult", SqlDbType.Int);
                parram[2].Direction = ParameterDirection.Output;

                int Result = objDUT.ExecuteSqlSP(parram, spName);
                if (Result > 0)
                {

                }

              
                Response.Redirect("Message.aspx?id="+Session["mpoid"].ToString()+"");

                //Hash value did not matched
            }

        }

        else
            {

                //Response.Write("Hash value did not matched");
                Response.Redirect("Failure.aspx");
            //osc_redirect(osc_href_link(FILENAME_CHECKOUT, 'payment' , 'SSL', null, null,true));
            
            }
        }

        catch( Exception ex)
        {
            Response.Write("<span style='color:red'>" + ex.Message + "</span>");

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



 
}
