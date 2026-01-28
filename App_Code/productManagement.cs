using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;

public class productManagement
{
    DataUtility objDUT = new DataUtility();

    public int SaveProductInformation(string ProductXml, Int64 mRegNo, Decimal totalAmount, Decimal totalDP, string payMode, string refNo, string bankName, int orderStatus, int paymentStatus, string IPAddress, decimal totalbv, int totalquantity, Decimal shipAmount, int brid, string ostate, string ocity, string address, string phone, string BranchName, string BranchCode, string AccountNo, string IFSCCode, string BankAddress, string cardType, string cardNo, string NameonCard, string ValidTo, string cvvNo, string receiveIP, int Comboid, string disname, string pins, string email, DateTime paydate, decimal cashback, decimal lrp, decimal vatrate, decimal vatamt, int slid)
    {
        int returnValue = 0;
        SqlParameter[] ProductParam = new SqlParameter[40];
        try
        {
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

            returnValue = objDUT.ExecuteSqlSP(ProductParam, "[uspSaveOrder]");
        }
        catch (Exception ex)
        {
            throw ex;
        }
        return returnValue;
    }

    public int SaveProductInformation_Branch(string ProductXml, Int64 mRegNo, Decimal totalAmount, Decimal totalDP, string payMode, string refNo, string bankName, int orderStatus, int paymentStatus, string IPAddress, decimal totalbv, int totalquantity, Decimal shipAmount, int brid, string ostate, string ocity, string address, string phone, string BranchName, string BranchCode, string AccountNo, string IFSCCode, string BankAddress, string cardType, string cardNo, string NameonCard, string ValidTo, string cvvNo, string receiveIP, int Comboid, string disname, string pins, string email, DateTime paydate, decimal cashback, decimal lrp, decimal vatrate, decimal vatamt, int slid, Int64 mpoid, string gstNo)
    {
        int returnValue = 0;
        SqlParameter[] ProductParam = new SqlParameter[42];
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
            ProductParam[41] = new SqlParameter("@gstNo", gstNo);
        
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

