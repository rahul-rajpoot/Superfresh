using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Payment_Payu_PayRequest : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    string txnid1 = "", hash1 = "", action1 = "", type="J";
    long mpoid = 0;
    
    public string webroot = System.Configuration.ConfigurationManager.AppSettings["webRoot"];
    string CryptoKey = ConfigurationManager.AppSettings["CryptoKey"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {

        //Session["VMaxReg"] = "3";
        if (Request.QueryString.Count > 0)
        {
            if (Request.QueryString[0] == "J")
            {
                type = "J";
                if (Session["VKid"] == null)
                {
                    Session["VKid"] = objDUT.GetScalar("Select packageid from member_master where regno='" + Session["VMaxReg"] + "'").ToString();
                    ViewState["totalBalance"] = objDUT.GetScalar("select kitPrice from Kit_master where kid='" + Session["VKid"] + "'").ToString();
                }
                else {
                    
                        ViewState["totalBalance"] = objDUT.GetScalar("select kitPrice from Kit_master where kid='" + Session["VKid"] + "'").ToString();
                }
            }
            else {
                type = "P";
                ViewState["totalBalance"] = Session["totalBalance"].ToString();
            }
        }
        else
        {
            type = "J";
            ViewState["totalBalance"] = objDUT.GetScalar("select kitPrice from Kit_master where kid=(Select packageid from member_master where regno='" + Session["VMaxReg"] + "')").ToString();
        }
        onlinepayment(type);
    }

    protected void onlinepayment(string T)
    {
        try
        {
            if (T == "J")
                mpoid = Convert.ToInt64(Session["VMaxReg"].ToString());
            else
                mpoid = Convert.ToInt64(Session["mpoid"].ToString());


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
        //try
        //{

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
                DataTable dtmem = objDUT.GetDataTable("select fname,lname,emailid,mobile,address,ocity,cid,ostate,pincode from member_master where regno=" + Session["VMaxReg"] + "");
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
                            hash_string = hash_string + "|||||||||||";
                        }
                    //    else if (hash_var == "SALT")
                    //    {
                    //        hash_string = hash_string + ConfigurationManager.AppSettings["SALT"];
                    //        hash_string = hash_string + '|';
                    //    }
                    //else if (hash_var == "additional_charges")
                    //    {
                    //        hash_string = hash_string + "0";
                    //       // hash_string = hash_string + '|';
                    //    }
                        //else
                        //{

                        //    hash_string = hash_string + (Request.Form[hash_var] != null ? Request.Form[hash_var] : "");// isset if else
                        //    hash_string = hash_string + '|';
                        //}
                    }

                    hash_string += ConfigurationManager.AppSettings["SALT"];// appending SALT
                    //hash_string += '0';// appending SALT

                    hash1 = Generatehash512(hash_string).ToLower();         //generating hash
                    int resultValues = Convert.ToInt32(objDUT.ExecuteSql("insert into paymentdetail_online (paymentuniqueID,ResponseCode,DateCreated,PaymentID,MerchantRefNo,Amount,Mode,BillingName,BillingAddress,BillingCity,BillingState,BillingPostalCode,BillingCountry,BillingPhone,BillingEmail,Description,IsFlagged,TransactionID,PaymentMethod,mpoid, hash, orderType, Kid) values('" + txnid1 + "',0,getdate(),0,'" + Session["VMaxReg"].ToString() + "','" + Convert.ToDecimal(ViewState["totalBalance"].ToString()) + "','Online','" + dtmem.Rows[0]["fname"].ToString() + "','" + dtmem.Rows[0]["address"].ToString() + "','" + dtmem.Rows[0]["ocity"].ToString() + "','" + dtmem.Rows[0]["ostate"].ToString() + "','" + dtmem.Rows[0]["pincode"].ToString() + "','" + dtmem.Rows[0]["cid"].ToString() + "','" + dtmem.Rows[0]["mobile"].ToString() + "','" + dtmem.Rows[0]["emailid"].ToString() + "','',1,'','Online','" + mpoid + "','"+ hash_string + "','"+ T +"','"+ Session["VKid"].ToString() + "')").ToString());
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
                    data.Add("surl", "" + webroot + "Payment/Payu/ResponseHandling.aspx");
                    data.Add("furl", "" + webroot + "Payment/Payu/failure.aspx");
                    data.Add("lastname", dtmem.Rows[0]["lname"].ToString());
                    data.Add("curl", "");
                    data.Add("address1", dtmem.Rows[0]["address"].ToString());
                    data.Add("address2", "");
                    data.Add("city", dtmem.Rows[0]["ocity"].ToString());
                    data.Add("state", dtmem.Rows[0]["ostate"].ToString());
                    data.Add("country", objDUT.GetScalar("select countryname from country where cid=" + dtmem.Rows[0]["cid"].ToString() + "").ToString());
                    data.Add("zipcode", dtmem.Rows[0]["pincode"].ToString());
                    data.Add("udf1", "");
                    data.Add("udf2", "");
                    data.Add("udf3", "");
                    data.Add("udf4", "");
                    data.Add("udf5", "");
                    data.Add("pg", "");
                    string strForm = PreparePOSTForm(action1, data);
                    Page.Controls.Add(new LiteralControl(strForm));

                }
                else
                {
                    //no hash

                }
            }

        //}

        //catch (Exception ex)
        //{
        //    Response.Write("<span style='color:red'>" + ex.Message + "</span>");

        //}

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