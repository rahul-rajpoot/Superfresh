using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public class productManagemen
{
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlTransaction tran;
    SqlTransaction tran_grahak;
    DataUtility objDUT = new DataUtility();
    string returnValue = string.Empty;
    int returnvalue1 = 0;
    string t = string.Empty;
    int orderno = 0;
    //string invno = string.Empty;
    //DateTime invdate;
    public int SaveProductInformation(string ProductXml, Int64 mRegNo, Decimal totalAmount, Decimal totalDP, Decimal shipCharge, decimal companydiscount, Decimal discountPer, string payMode, string refNo, string bankName, int orderStatus, int paymentStatus, string IPAddress, decimal totalbv, int totalquantity, int brid, int ssid, int sctid, int sdistid, int bsid, int bctid, int bdistid, string saddress, string baddress, string spincode, string bpincode, string sphone, string bphone, string InvoType, string EpinNo, int kid, int MType, Int64 slid, Int64 custid, string sEmail, string bEmail, string sName, string bName, string currency, Decimal totalme, Decimal discountRate)
    {
        string spcreate = "uspSaveOrder";
        SqlCommand cmd = new SqlCommand(spcreate);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.CommandTimeout = 1000;
        cmd.Connection = con;
        con.Open();
        tran = con.BeginTransaction();
        cmd.Transaction = tran;
        SqlParameter[] ProductParam = new SqlParameter[42];
        try
        {
            ProductParam[0] = new SqlParameter("@ProductXml", ProductXml);
            ProductParam[1] = new SqlParameter("@mRegNo", mRegNo);
            ProductParam[2] = new SqlParameter("@totalAmount", totalAmount);
            ProductParam[3] = new SqlParameter("@totalDP", totalDP);
            ProductParam[4] = new SqlParameter("@shipCharge", shipCharge);
            ProductParam[5] = new SqlParameter("@discountPer", discountPer);
            ProductParam[6] = new SqlParameter("@payMode", payMode);
            ProductParam[7] = new SqlParameter("@refNo", refNo);
            ProductParam[8] = new SqlParameter("@bankName", bankName);
            ProductParam[9] = new SqlParameter("@orderStatus", orderStatus);
            ProductParam[10] = new SqlParameter("@paymentStatus", paymentStatus);
            ProductParam[11] = new SqlParameter("@IPAddress", IPAddress);
            ProductParam[12] = new SqlParameter("@totalbv", totalbv);
            ProductParam[13] = new SqlParameter("@totalquantity", totalquantity);
            ProductParam[14] = new SqlParameter("@brid", brid);
            ProductParam[15] = new SqlParameter("@shipsid", ssid);
            ProductParam[16] = new SqlParameter("@shipctid", sctid);
            ProductParam[17] = new SqlParameter("@shipaddress", saddress);
            ProductParam[18] = new SqlParameter("@shipphone", sphone);
            ProductParam[19] = new SqlParameter("@intResult", SqlDbType.BigInt);
            ProductParam[19].Direction = ParameterDirection.Output;
            ProductParam[20] = new SqlParameter("@InvoType", InvoType);
            ProductParam[21] = new SqlParameter("@EpinNo", EpinNo);
            ProductParam[22] = new SqlParameter("@kid", kid);
            ProductParam[23] = new SqlParameter("@MType", MType);
            ProductParam[24] = new SqlParameter("@slid", slid);
            ProductParam[25] = new SqlParameter("@custID", custid);
            ProductParam[26] = new SqlParameter("@sEmail", sEmail);
            ProductParam[27] = new SqlParameter("@sName", sName);
            ProductParam[28] = new SqlParameter("@currency", currency);
            ProductParam[29] = new SqlParameter("@totalme", totalme);
            ProductParam[30] = new SqlParameter("@CompanyDiscount", companydiscount);
            ProductParam[31] = new SqlParameter("@sdistid", sdistid);
            ProductParam[32] = new SqlParameter("@bdistid", bdistid);
            ProductParam[33] = new SqlParameter("@bsid", bsid);
            ProductParam[34] = new SqlParameter("@bctid", bctid);
            ProductParam[35] = new SqlParameter("@biladdress", baddress);
            ProductParam[36] = new SqlParameter("@shippincode", spincode);
            ProductParam[37] = new SqlParameter("@bilbpincode", bpincode);
            ProductParam[38] = new SqlParameter("@bilphone", bphone);
            ProductParam[39] = new SqlParameter("@billEmail", bEmail);
            ProductParam[40] = new SqlParameter("@bname", bName);
            ProductParam[41] = new SqlParameter("@membershipRate", discountRate);
            cmd.Parameters.AddRange(ProductParam);

            t = cmd.ExecuteNonQuery().ToString();
            returnValue = cmd.Parameters["@intResult"].Value.ToString();
            //string[] splitdata = returnValue.Split(',');
            orderno = Convert.ToInt32(returnValue);// Convert.ToInt32(splitdata[0]);
            //invdate = Convert.ToDateTime(splitdata[1]);
            //  invno = splitdata[2].ToString();
            if (orderno <= 0)
            {
                tran.Rollback();
                con.Close();
            }
            else
            {
                tran.Commit();

            }
        }
        catch (Exception ex)
        {
            tran.Rollback();
            con.Close();
            throw ex;
        }
        return orderno;
    }

    public int SaveProductInformation_Branch(string ProductXml, Int64 mRegNo, Decimal totalAmount, Decimal totalDP, string payMode, string refNo, string bankName, int orderStatus, int paymentStatus, string IPAddress, decimal totalbv, int totalquantity, Decimal shipAmount, int brid, string ostate, string ocity, string address, string phone, string BranchName, string BranchCode, string AccountNo, string IFSCCode, string BankAddress, string cardType, string cardNo, string NameonCard, string ValidTo, string cvvNo, string receiveIP, int Comboid, string disname, string pins, string email, DateTime paydate, decimal cashback, decimal lrp, decimal vatrate, decimal vatamt, int slid, Int64 mpoid)
    {
        int returnValue = 0;
        SqlParameter[] ProductParam = new SqlParameter[41];
        //try
        //{
            ProductParam[0] = new SqlParameter("@ProductXml", ProductXml);
            ProductParam[1] = new SqlParameter("@mRegNo", mRegNo);
            ProductParam[2] = new SqlParameter("@totalAmount", totalAmount);
            ProductParam[3] = new SqlParameter("@totalDP", totalDP);
            ProductParam[4] = new SqlParameter("@payMode", payMode);
            ProductParam[5] = new SqlParameter("@refNo", refNo);
            ProductParam[6] = new SqlParameter("@bankName", bankName);
            ProductParam[7] = new SqlParameter("@orderStatus", orderStatus);
            ProductParam[8] = new SqlParameter("@paymentStatus", paymentStatus);
            ProductParam[9] = new SqlParameter("@IPAddress", IPAddress);
            ProductParam[10] = new SqlParameter("@totalbv", totalbv);
            ProductParam[11] = new SqlParameter("@totalquantity", totalquantity);
            ProductParam[12] = new SqlParameter("@shipCharge", shipAmount);
            ProductParam[13] = new SqlParameter("@brid", brid);
            ProductParam[14] = new SqlParameter("@shipstate", ostate);
            ProductParam[15] = new SqlParameter("@shipcity", ocity);
            ProductParam[16] = new SqlParameter("@shipaddress", address);
            ProductParam[17] = new SqlParameter("@shipphone", phone);
            ProductParam[18] = new SqlParameter("@BranchName", BranchName);
            ProductParam[19] = new SqlParameter("@BranchCode", BranchCode);
            ProductParam[20] = new SqlParameter("@AccountNo", AccountNo);
            ProductParam[21] = new SqlParameter("@IFSCCode", IFSCCode);
            ProductParam[22] = new SqlParameter("@BankAddress", BankAddress);
            ProductParam[23] = new SqlParameter("@cardType", cardType);
            ProductParam[24] = new SqlParameter("@cardNo", cardNo);
            ProductParam[25] = new SqlParameter("@NameonCard", NameonCard);
            ProductParam[26] = new SqlParameter("@ValidTo", ValidTo);
            ProductParam[27] = new SqlParameter("@cvvNo", cvvNo);
            ProductParam[28] = new SqlParameter("@receiveIP", receiveIP);
            ProductParam[29] = new SqlParameter("@comboid", Comboid);
            ProductParam[30] = new SqlParameter("@disname", disname);
            ProductParam[31] = new SqlParameter("@Spincode", pins);
            ProductParam[32] = new SqlParameter("@Semail", email);

            ProductParam[33] = new SqlParameter("@intResult", SqlDbType.Int);
            ProductParam[33].Direction = ParameterDirection.Output;
            ProductParam[34] = new SqlParameter("@paydate", paydate);
            ProductParam[35] = new SqlParameter("@cashBack  ", cashback);
            ProductParam[36] = new SqlParameter("@lrp", lrp);
            ProductParam[37] = new SqlParameter("@vatrate  ", vatrate);
            ProductParam[38] = new SqlParameter("@vatamt", vatamt);
            ProductParam[39] = new SqlParameter("@slid", slid);
            ProductParam[40] = new SqlParameter("@MpoidEdit", mpoid);
            returnValue = objDUT.ExecuteSqlSP(ProductParam, "[uspSaveOrder_BRID]");
            //returnValue = objDUT.ExecuteSqlSP(ProductParam, "[uspSaveOrder_BRID]");
       // }
        //catch (Exception ex)
        //{
        //    throw ex;
        //}
        return returnValue;
    }
    
    public int SavePaymentInformation(int OrderSaveResult, int ResponseCode, string DateCreated, long PaymentID, string MerchantRefNo, decimal Amount, string Mode, string BillingName, string BillingAddress, string BillingCity, string BillingState, string BillingPostalCode, string BillingCountry, string BillingPhone, string BillingEmail, string DeliveryName, string DeliveryAddress, string DeliveryCity, string DeliveryState, string DeliveryPostalCode, string DeliveryCountry, string DeliveryPhone, string Description, string IsFlagged, string TransactionID, string PaymentMethod, string query)
    {
        int returnValue = 0;
        SqlParameter[] ProductParam = new SqlParameter[28];
        try
        {
            ProductParam[0] = new SqlParameter("@ResponseCode", ResponseCode);
            ProductParam[1] = new SqlParameter("@DateCreated", DateCreated);
            ProductParam[2] = new SqlParameter("@PaymentID", PaymentID);
            ProductParam[3] = new SqlParameter("@MerchantRefNo", MerchantRefNo);
            ProductParam[4] = new SqlParameter("@Amount", Amount);
            ProductParam[5] = new SqlParameter("@Mode", Mode);
            ProductParam[6] = new SqlParameter("@BillingName", BillingName);
            ProductParam[7] = new SqlParameter("@BillingAddress", BillingAddress);
            ProductParam[8] = new SqlParameter("@BillingCity", BillingCity);
            ProductParam[9] = new SqlParameter("@BillingState", BillingState);
            ProductParam[10] = new SqlParameter("@BillingPostalCode", BillingPostalCode);
            ProductParam[11] = new SqlParameter("@BillingCountry", BillingCountry);
            ProductParam[12] = new SqlParameter("@BillingPhone", BillingPhone);
            ProductParam[13] = new SqlParameter("@BillingEmail", BillingEmail);
            ProductParam[14] = new SqlParameter("@DeliveryName", DeliveryName);
            ProductParam[15] = new SqlParameter("@DeliveryAddress", DeliveryAddress);
            ProductParam[16] = new SqlParameter("@DeliveryCity", DeliveryCity);
            ProductParam[17] = new SqlParameter("@DeliveryState", DeliveryState);
            ProductParam[18] = new SqlParameter("@DeliveryPostalCode", DeliveryPostalCode);
            ProductParam[19] = new SqlParameter("@DeliveryCountry", DeliveryCountry);
            ProductParam[20] = new SqlParameter("@DeliveryPhone", DeliveryPhone);
            ProductParam[21] = new SqlParameter("@Description", Description);
            ProductParam[22] = new SqlParameter("@IsFlagged", IsFlagged);
            ProductParam[23] = new SqlParameter("@TransactionID", TransactionID);
            ProductParam[24] = new SqlParameter("@PaymentMethod", PaymentMethod);

            ProductParam[25] = new SqlParameter("@queryType", query);
            ProductParam[26] = new SqlParameter("@orderno", OrderSaveResult);

            ProductParam[27] = new SqlParameter("@intResult", SqlDbType.Int);
            ProductParam[27].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(ProductParam, "Sp_RequestResponcePaynemt");
        }
        catch (Exception ex)
        {
            throw ex;
        }
        return returnValue;
    }



}
