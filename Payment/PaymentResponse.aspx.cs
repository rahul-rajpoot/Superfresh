using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using System.Web.Services;
using System.IO;
using System.Net;
using System.Security.Cryptography;
using System.Collections.Specialized;
using Newtonsoft.Json;


public partial class BItpay_Testbitpay : System.Web.UI.Page
{
    string ipn_version = string.Empty, ipn_type = string.Empty, ipn_mode = string.Empty, ipn_id = string.Empty, merchant = string.Empty,
    status = string.Empty, status_text = string.Empty, txn_id = string.Empty, currency1 = string.Empty, currency2 = string.Empty,
    amount1 = string.Empty, amount2 = string.Empty, fee = string.Empty, buyer_name = string.Empty, item_name = string.Empty,
    item_number = string.Empty, invoice = string.Empty, custom = string.Empty, send_tx = string.Empty, received_amount = string.Empty,
    received_confirms = string.Empty;
    long OrderId = 0;
    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
       
       try
       {
             var sr = new StreamReader(Request.InputStream);
            string data = sr.ReadToEnd().ToString();
			objdut.ExecuteSql("insert into bitpay values('" + data + "')");

           // string tt = "ipn_version=1.0&ipn_id=601d4080336201ff180cdb49b3734147&ipn_mode=hmac&merchant=407c674f5ac1a74a480e9b863bb592fd&ipn_type=api&txn_id=CPCC1D8IFZW6WAM13J66JIEDZF&status=100&status_text=Complete&currency1=BTC&currency2=BTC&amount1=0.00435381&amount2=0.00435381&fee=2.0E-5&net=0.00432076&send_tx=d0922e923c76b7c8dd78600644ff56ec80b8d57b568f941df7c5d29ce97db25e&buyer_name=CoinPayments+API&email=Kagara60%40yahoo.com&item_name=IO1&item_number=21&invoice=joiz8&custom=joiz8&received_amount=0.00435381&received_confirms=2";
			//  string t = "amount1=0.0316191&amount2=0.0316191&buyer_name=CoinPayments+API&currency1=BTC&currency2=BTC&custom=Sumera&email=sumerah363%40gmail.com&fee=0.00016&invoice=Sumera&ipn_id=4fdc195aba4912db0ca0a685ccb6cb3d&ipn_mode=hmac&ipn_type=api&ipn_version=1.0&item_name=Advance+Pack&item_number=26&merchant=d1f009f3cfe834976985d3b27f7ff66d&received_amount=0.0316191&received_confirms=2&status=100&status_text=Complete&txn_id=CPCJ4AFACUZPORTNTZC9FP6COZ";
			//t.Split("&".ToCharArray()); //
            string[] arr2 =data.Split("&".ToCharArray());
            foreach (string item in arr2)
            {
                string[] arr3 = item.Split("=".ToCharArray());
                if (arr3[0] == "ipn_version")
                    ipn_version = arr3[1].ToString();
                if (arr3[0] == "ipn_type")
                    ipn_type = arr3[1].ToString();
                if (arr3[0] == "ipn_mode")
                    ipn_mode = arr3[1].ToString();
                if (arr3[0] == "ipn_id")
                    ipn_id = arr3[1].ToString();
                if (arr3[0] == "merchant")
                    merchant = arr3[1].ToString();
                if (arr3[0] == "status")
                    status = arr3[1].ToString();

                if (arr3[0] == "status_text")
                    status_text = arr3[1].ToString();

                if (arr3[0] == "txn_id")
                    txn_id = arr3[1].ToString();
                if (arr3[0] == "currency1")
                    currency1 = arr3[1].ToString();
                if (arr3[0] == "currency2")
                    currency2 = arr3[1].ToString();
                if (arr3[0] == "amount1")
                    amount1 = arr3[1].ToString();
                if (arr3[0] == "amount2")
                    amount2 = arr3[1].ToString();
                if (arr3[0] == "fee")
                    fee = arr3[1].ToString();
                if (arr3[0] == "buyer_name")
                    buyer_name = arr3[1].ToString();
                if (arr3[0] == "item_name")
                    item_name = arr3[1].ToString();
                if (arr3[0] == "item_number")
                    item_number = arr3[1].ToString();
                if (arr3[0] == "invoice")
                    invoice = arr3[1].ToString();
                if (arr3[0] == "custom")
                    custom = arr3[1].ToString();
                if (arr3[0] == "send_tx")
                    send_tx = arr3[1].ToString();
                if (arr3[0] == "received_amount")
                    received_amount = arr3[1].ToString();
                if (arr3[0] == "received_confirms")
                    received_confirms = arr3[1].ToString();

            }
           // objdut.ExecuteSql("insert into bitpay values('" + fee + "')");

            //*************************************************//
            SqlParameter[] param = new SqlParameter[18];
            param[0] = new SqlParameter("@order_id", SqlDbType.BigInt);
            param[0].Value = Convert.ToInt64(item_number);
            param[1] = new SqlParameter("@status", SqlDbType.Int);
            param[1].Value = Convert.ToInt32(status);
            param[2] = new SqlParameter("status_text", SqlDbType.VarChar, 500);
            param[2].Value = status_text;
            param[3] = new SqlParameter("@txn_id", SqlDbType.VarChar, 500);
            param[3].Value = txn_id;
            param[4] = new SqlParameter("@currency1", SqlDbType.VarChar, 100);
            param[4].Value = currency1;
            param[5] = new SqlParameter("@currency2", SqlDbType.VarChar, 100);
            param[5].Value = currency2;
            param[6] = new SqlParameter("@amount1", SqlDbType.Decimal);
            param[6].Value = Convert.ToDecimal(amount1);
            param[7] = new SqlParameter("@amount2", SqlDbType.Decimal);
            param[7].Value = Convert.ToDecimal(amount2);
            param[8] = new SqlParameter("@fee", SqlDbType.Decimal);
            param[8].Value = Convert.ToDecimal(0);

            param[9] = new SqlParameter("@buyer_name", SqlDbType.VarChar, 100);
            param[9].Value = buyer_name;
            param[10] = new SqlParameter("@item_name", SqlDbType.VarChar, 500);
            param[10].Value = item_name;
            param[11] = new SqlParameter("@item_number", SqlDbType.VarChar, 500);
            param[11].Value = item_number;
            param[12] = new SqlParameter("@invoice", SqlDbType.VarChar, 500);
            param[12].Value = invoice;
            param[13] = new SqlParameter("@custom", SqlDbType.VarChar, 500);
            param[13].Value = custom;
            param[14] = new SqlParameter("@send_tx", SqlDbType.VarChar, 500);
            param[14].Value = custom;
            param[15] = new SqlParameter("@received_amount", SqlDbType.Decimal);
            param[15].Value = Convert.ToDecimal(received_amount);
            param[16] = new SqlParameter("@received_confirms", SqlDbType.Int);
            param[16].Value = Convert.ToInt32(received_confirms);
            param[17] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            param[17].Direction = ParameterDirection.Output;
			
            int result = objdut.ExecuteSqlSP(param, "SP_GoCoin_UpdatePayments");
           // Response.Write("200 OK");

               try
               {
                   if(status=="100" || status_text=="Complete")
                   {
                      // check_payment(item_number);
                       SendMail.SendDepositMail(item_number);
                   }
               }
                   catch (Exception ex)
                   {
               } 
    

    }
        catch (Exception ex)
        {
		//Response.Write(ex.Message);
		objdut.ExecuteSql("insert into bitpay values('" + ex.ToString() + "')");
        }
	
    }
    public void check_payment(string orderId)
    {
        /*try
        {*/
           // objdut.ExecuteSql("update btc_patment set ReceivecAmt=" + amount + " where orderid=" + orderId + " ");
            if (orderId!="")
            {
                SqlParameter[] param = new SqlParameter[5];
                param[0] = new SqlParameter("@Orderid", SqlDbType.BigInt);
                param[0].Value = Convert.ToInt64(orderId);
                param[1] = new SqlParameter("@Status", SqlDbType.Int);
                param[1].Value = 1;
                param[2] = new SqlParameter("@Transfee", SqlDbType.Money);
                param[2].Value = 0;
                param[3] = new SqlParameter("@SaleForRegno", SqlDbType.Int);
                param[3].Value = 1;
                param[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                param[4].Direction = ParameterDirection.Output;
                int result = objdut.ExecuteSqlSP(param, "sp_UpdatePayment");
                if (result == 0)
                {
                   
                }
            }
      /*  }
        catch (Exception ex)
        {
            //  objdut.ExecuteSql("insert into temp_API values('" + Session["Orderid"] + "','" + ex.ToString() + "')");
        }
		*/
    }
}