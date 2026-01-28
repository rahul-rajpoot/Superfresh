using System;
using System.Data;
using System.Configuration;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for CurrentInventory
/// </summary>
public class CurrentInventory
{
    public static string getBARCODE(int qty)
    {
        string barcode = "";
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        //-------------Get Barcode
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@qty", SqlDbType.Int);
        param[0].Value = qty;
        param[1] = new SqlParameter("@BARCODE", SqlDbType.VarChar, 20);
        param[1].Direction = ParameterDirection.Output;
        DataTable barcodeDt = objDUT.GetDataTableSP(param, "Sp_generateBARCODE");
        if (barcodeDt.Rows.Count > 0)
        {
            barcode = barcodeDt.Rows[0][0].ToString();
        }
        return barcode;
    }
    public static string getSKUNO(string Pname)
    {
        string SKUNo = "";
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        //-------------Get Barcode
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@Pname", SqlDbType.VarChar, 9);
        param[0].Value = Pname;
        param[1] = new SqlParameter("@SKUNO", SqlDbType.VarChar, 20);
        param[1].Direction = ParameterDirection.Output;
        DataTable barcodeDt = objDUT.GetDataTableSP(param, "Sp_generateSKUNo1");
        if (barcodeDt.Rows.Count > 0)
        {
            SKUNo = barcodeDt.Rows[0][0].ToString();
        }
        return SKUNo;
    }
    public static string getBARCODE_LOTWISE(int qty,Int64 pid,string LOTID, double NEWMRP, DateTime expirydate)
    {
        string barcode = "";
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        //-------------Get Barcode
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@qty", SqlDbType.Int);
        param[0].Value = qty;
        param[1] = new SqlParameter("@BARCODE", SqlDbType.VarChar, 20);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@PID", SqlDbType.Int);
        param[2].Value = pid;
        param[3] = new SqlParameter("@LOTID", SqlDbType.VarChar, 100);
        param[3].Value = LOTID;
        param[4] = new SqlParameter("@NEWMRP", SqlDbType.Money);
        param[4].Value = NEWMRP;
        param[5] = new SqlParameter("@expirydate", SqlDbType.DateTime);
        param[5].Value = expirydate;
        DataTable barcodeDt = objDUT.GetDataTableSP(param, "Sp_generateBARCODE_LOTWISE");
        if (barcodeDt.Rows.Count > 0)
        {
            barcode = barcodeDt.Rows[0][0].ToString();
        }
        return barcode;
    }
    public static int getInventory(int Brid, int Pid, String QueryType)
    {      
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        DataUtility objDUT = new DataUtility();
        //------------- Get account balance
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = "Sp_GetInventory";
        cmd.Connection = con;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Brid", Brid);
        cmd.Parameters.AddWithValue("@Pid", Pid);
        cmd.Parameters.AddWithValue("@QueryType", QueryType);
        SqlParameter strP = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        strP.Direction = ParameterDirection.Output;
        cmd.Parameters.Add(strP);
        con.Open();
        SqlDataReader sdr = cmd.ExecuteReader();
        int Inventory = Convert.ToInt32(strP.Value.ToString());
        con.Close();
        return Inventory;
    }

    public static int getInventoryBARCODE(int Brid, int Pid, String QueryType, string BARCODE)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        DataUtility objDUT = new DataUtility();
        //------------- Get account balance
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = "Sp_GetInventory_BARCODE";
        cmd.Connection = con;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Brid", Brid);
        cmd.Parameters.AddWithValue("@Pid", Pid);
        cmd.Parameters.AddWithValue("@QueryType", QueryType);
        cmd.Parameters.AddWithValue("@BARCODE", BARCODE);
        SqlParameter strP = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        strP.Direction = ParameterDirection.Output;
        cmd.Parameters.Add(strP);
        con.Open();
        SqlDataReader sdr = cmd.ExecuteReader();
        int Inventory = Convert.ToInt32(strP.Value.ToString());
        con.Close();
        return Inventory;
    }

    /// <summary>
    /// This is to read data in Disconnected mode using SQL as text. For fetch Record in datatable 
    /// </summary>
    /// <param name="strSql">string</param>
    /// <returns>DataTable</returns>
    public static DataTable getInventory_datatalbe(int Brid, int Pid, string QueryType) 
    {
        DataUtility objDUT = new DataUtility(); 
        SqlParameter[] param = new SqlParameter[4];
        param[0] = new SqlParameter("@Brid", SqlDbType.Int);
        param[0].Value = Brid;
        param[1] = new SqlParameter("@Pid", SqlDbType.Int);
        param[1].Value = Pid;
        param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[2].Value = QueryType;
        param[3] = new SqlParameter("@ResultQuantity",SqlDbType.Int);
        param[3].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "Sp_GetInventory_dt");
        return dt;
    }
    //============Duplicate Name========================
    public static DataTable getInventory_datatalbe(int Brid, int Pid, int Category, int subcategory)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[4];
        param[0] = new SqlParameter("@Brid", SqlDbType.Int);
        param[0].Value = Brid;
        param[1] = new SqlParameter("@Pid", SqlDbType.Int);
        param[1].Value = Pid;
        param[2] = new SqlParameter("@category", SqlDbType.Int);
        param[2].Value = Category;
        param[2] = new SqlParameter("@SubCategory", SqlDbType.Int);
        param[2].Value = subcategory;
        param[3] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[3].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "SP_GetInventory_Search");
        return dt;
    }

    protected static DateTime gDate(string d)
    {
        string[] s = d.Split('/');
        DateTime dd = Convert.ToDateTime(s[1] + "/" + s[0] + "/" + s[2]);
        return dd;
    }
    protected static DateTime gDate1(string d)
    {
        string[] s = d.Split('-');
        DateTime dd = Convert.ToDateTime(s[1] + "-" + s[0] + "-" + s[2]);
        return dd;
    }

    public static DataTable getInventory_data(String fDate, String tDate, Int64 Brid, Int64 Pid, int categoryid)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@Brid", SqlDbType.BigInt);
        param[0].Value = Brid;
        param[1] = new SqlParameter("@Pid", SqlDbType.BigInt);
        param[1].Value = Pid;
        param[2] = new SqlParameter("@categoryid", SqlDbType.Int);
        param[2].Value = categoryid;
        param[3] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[3].Direction = ParameterDirection.Output;
        param[4] = new SqlParameter("@fDate", SqlDbType.Date);
        param[4].Value = gDate(fDate);
        param[5] = new SqlParameter("@tDate", SqlDbType.Date);
        param[5].Value = gDate(tDate);
        DataTable dt = objDUT.GetDataTableSP(param, "Getinventoryfunction");
        return dt;
    }


    public static DataTable getInventory_DateBetween(int Brid, int Pid, string QueryType, DateTime FromDate, DateTime ToDate)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@Brid", SqlDbType.Int);
        param[0].Value = Brid;
        param[1] = new SqlParameter("@Pid", SqlDbType.Int);
        param[1].Value = Pid;
        param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[2].Value = QueryType;
        param[3] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[3].Direction = ParameterDirection.Output;
        param[4] = new SqlParameter("@FromDate", SqlDbType.DateTime);
        param[4].Value = FromDate;
        param[5] = new SqlParameter("@toDate", SqlDbType.DateTime);
        param[5].Value = ToDate;
        DataTable dt = objDUT.GetDataTableSP(param, "SP_GetInventoryBWdate");
        return dt;
    }
    //=======================Duplicate Name====================
    public static DataTable getInventory_DateBetween(int Brid, long Pid, int CatID, DateTime FromDate, DateTime ToDate)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@Brid", SqlDbType.Int);
        param[0].Value = Brid;
        param[1] = new SqlParameter("@Pid", SqlDbType.BigInt);
        param[1].Value = Pid;
        //param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        //param[2].Value = QueryType;
        param[2] = new SqlParameter("@categoryid", SqlDbType.Int);
        param[2].Value = CatID;
        param[3] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[3].Direction = ParameterDirection.Output;
        param[4] = new SqlParameter("@FromDate", SqlDbType.DateTime);
        param[4].Value = FromDate;
        param[5] = new SqlParameter("@toDate", SqlDbType.DateTime);
        param[5].Value = ToDate;
        //DataTable dt = objDUT.GetDataTableSP(param, "SP_GetInventoryBWdate");
        DataTable dt = objDUT.GetDataTableSP(param, "Getinventoryfunctiondatebeetween");
        return dt;
    }

    public static int getInventory_DateFromDateQ(int Brid, int Pid, string QueryType, DateTime FromDate, DateTime ToDate)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        DataUtility objDUT = new DataUtility();
        //------------- Get account balance
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = "SP_GetInventoryBWdate";
        cmd.Connection = con;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Brid", Brid);
        cmd.Parameters.AddWithValue("@Pid", Pid);
        cmd.Parameters.AddWithValue("@QueryType", QueryType);
        cmd.Parameters.AddWithValue("@FromDate", FromDate);
        cmd.Parameters.AddWithValue("@toDate", ToDate);
        SqlParameter strP = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        strP.Direction = ParameterDirection.Output;
        cmd.Parameters.Add(strP);
        con.Open();
        SqlDataReader sdr = cmd.ExecuteReader();
        int Inventory = Convert.ToInt32(strP.Value.ToString());
        con.Close();
        return Inventory;
    }

    /// <summary>
    /// This is to read data in Disconnected mode using SQL as text. For fetch Record in datatable  after search
    /// </summary>
    /// <param name="strSql">string</param>
    /// <returns>DataTable</returns>
  

    /// <summary>
    /// This is to read data in Disconnected mode using SQL as text. For fetch Record in datatable  after search
    /// </summary>
    /// <param name="strSql">string</param>
    /// <returns>DataTable</returns>
    /// return Datatable according TO REQUEST ORDER TYPE
    public static DataTable GetRequestDetails(int Brid, string Rt, string QueryType)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[5];
        param[0] = new SqlParameter("@Brid", SqlDbType.Int);
        param[0].Value = Brid;
        param[1] = new SqlParameter("@Pid", SqlDbType.Int);
        param[1].Value = 0;
        param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[2].Value = QueryType;
        param[3] = new SqlParameter("@ROID", SqlDbType.VarChar, 50);
        param[3].Value = Rt;
        param[4] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[4].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "Sp_GetRequestDetails");
        return dt;
    }

    /// <summary>
    /// This is to read data in Disconnected mode using SQL as text. For fetch Record in datatable 
    /// </summary>
    /// <param name="strSql">string</param>
    /// <returns>DataTable</returns>
    public static DataTable getInvoiceTaxDetails(Int64 Mpoid, string QueryType)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[3];
        param[0] = new SqlParameter("@Mpoid", SqlDbType.BigInt);
        param[0].Value = Mpoid;
        param[1] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[1].Value = QueryType;
        param[2] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[2].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "Sp_getInvoiceTaxDetails");
        return dt;
    }
    public DataTable getLedgerAccount(Int64 PartyID, Int64 AID, string Head, string Ledger, int trStatus, DateTime FromDate, DateTime ToDate)
    {

        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[8];
        param[0] = new SqlParameter("@PartyID", SqlDbType.BigInt);
        param[0].Value = PartyID;
        param[1] = new SqlParameter("@AID", SqlDbType.BigInt);
        param[1].Value = AID;
        param[2] = new SqlParameter("@Head", SqlDbType.VarChar, 50);
        param[2].Value = Head;
        param[3] = new SqlParameter("@Ledger", SqlDbType.VarChar, 50);
        param[3].Value = Ledger;
        param[4] = new SqlParameter("@trStatus", SqlDbType.Int);
        param[4].Value = trStatus;
        param[5] = new SqlParameter("@trFromDate", SqlDbType.DateTime);
        param[5].Value = FromDate;
        param[6] = new SqlParameter("@trToDate", SqlDbType.DateTime);
        param[6].Value = ToDate;
        param[7] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[7].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "Sp_getLedgerAccount");
        return dt;
    }
    public static DataTable getInventory_databetween(Int64 Brid, string Pname, int categoryid, DateTime Fromdate, DateTime todate)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@Brid", SqlDbType.BigInt);
        param[0].Value = Brid;
        param[1] = new SqlParameter("@Pname", SqlDbType.VarChar, 1000);
        param[1].Value = Pname;
        param[2] = new SqlParameter("@categoryid", SqlDbType.Int);
        param[2].Value = categoryid;
        param[3] = new SqlParameter("@Fromdate", SqlDbType.DateTime);
        param[3].Value = Fromdate;
        param[4] = new SqlParameter("@todate", SqlDbType.DateTime);
        param[4].Value = todate;
        param[5] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[5].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "Getinventoryfunctiondatebeetween");
        return dt;
    }
    //=======================Duplicate Name======================
    public static DataTable getInventory_databetween(Int64 Brid, Int64 Pid, int categoryid, DateTime Fromdate, DateTime todate)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@Brid", SqlDbType.BigInt);
        param[0].Value = Brid;
        param[1] = new SqlParameter("@Pid", SqlDbType.BigInt);
        param[1].Value = Pid;
        param[2] = new SqlParameter("@categoryid", SqlDbType.Int);
        param[2].Value = categoryid;
        param[3] = new SqlParameter("@Fromdate", SqlDbType.DateTime);
        param[3].Value = Fromdate;
        param[4] = new SqlParameter("@todate", SqlDbType.DateTime);
        param[4].Value = todate;
        param[5] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[5].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "Getinventoryfunctiondatebeetween");
        return dt;
    }




    public static DataTable getfranchisee_Invoice(Int64 Mpoid, string QueryType)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[3];
        param[0] = new SqlParameter("@Mpoid", SqlDbType.BigInt);
        param[0].Value = Mpoid;
        param[1] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[1].Value = QueryType;
        param[2] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[2].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "sp_franchisee_taxamt");
        return dt;
    }


    public static DataTable getInventory_databetweenStatement(long p1, long pid, int p2, DateTime dateTime1, DateTime dateTime2)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@Brid", SqlDbType.BigInt);
        param[0].Value = p1;
        param[1] = new SqlParameter("@Pid", SqlDbType.BigInt);
        param[1].Value = pid;
        param[2] = new SqlParameter("@categoryid", SqlDbType.Int);
        param[2].Value = 0;
        param[3] = new SqlParameter("@Fromdate", SqlDbType.DateTime);
        param[3].Value = dateTime1;
        param[4] = new SqlParameter("@todate", SqlDbType.DateTime);
        param[4].Value = dateTime2;
        param[5] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[5].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "Getinventoryfunctiondatebeetween");
        return dt;
    }
}