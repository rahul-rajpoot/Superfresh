using System;
using System.Data;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;

/// <summary>
/// Summary description for CurrentBalance
/// </summary>
public class CurrentBalance
{
     public static Decimal getBalance(long regno, int walletType)
    {   SqlCommand cmd;
    SqlConnection cnn = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    DataUtility objDUT = new DataUtility();
        //------------- Get account balance
        cmd = new SqlCommand();
        cmd.CommandText = "SP_GetCurrentBallance";
        cmd.Connection = cnn;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@RegNo", regno);
        SqlParameter strP = new SqlParameter("@Balance", SqlDbType.Money);
        strP.Direction = ParameterDirection.Output;
        cmd.Parameters.Add(strP);
        cmd.Parameters.AddWithValue("@wType", walletType);
        cnn.Open();
        SqlDataReader sdr = cmd.ExecuteReader();
        Decimal balance =Convert.ToDecimal(strP.Value.ToString());
        cnn.Close();
        return balance;
    }

     public static Decimal getAllBalance(string regno)
     {
         SqlCommand cmd;
         SqlConnection cnn = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
         DataUtility objDUT = new DataUtility();
         //------------- Get account balance
         cmd = new SqlCommand();
         cmd.CommandText = "SP_GetAllBalance";
         cmd.Connection = cnn;
         cmd.CommandType = CommandType.StoredProcedure;
         cmd.Parameters.AddWithValue("@mRegNo", regno);
         SqlParameter strP = new SqlParameter("@tMount", SqlDbType.Money);
         strP.Direction = ParameterDirection.Output;
         cmd.Parameters.Add(strP);
         cnn.Open();
         SqlDataReader sdr = cmd.ExecuteReader();
         Decimal balance = Convert.ToDecimal(strP.Value.ToString());
         cnn.Close();
         return balance;
     }

    public static Decimal getWithdrawAmount(long regno)
    {
        SqlCommand cmd;
        SqlConnection cnn = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        DataUtility objDUT = new DataUtility();
        //------------- Get account balance
        cmd = new SqlCommand();
        cmd.CommandText = "SP_GetAllowdWithdraw";
        cmd.Connection = cnn;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@RegNo", regno);
        SqlParameter strP = new SqlParameter("@Balance", SqlDbType.Money);
        strP.Direction = ParameterDirection.Output;
        cmd.Parameters.Add(strP);
        cnn.Open();
        SqlDataReader sdr = cmd.ExecuteReader();
        Decimal balance = Convert.ToDecimal(strP.Value.ToString());
        cnn.Close();
        return balance;
    }
    public static Decimal gettotalIncome(long regno)
    {
        SqlCommand cmd;
        SqlConnection cnn = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        DataUtility objDUT = new DataUtility();
        //------------- Get account balance
        cmd = new SqlCommand();
        cmd.CommandText = "Select isnull(sum(credit),0) from member_account where regno="+ regno +"";
        cmd.Connection = cnn;
        cmd.CommandType = CommandType.Text;
        cnn.Open();
        Decimal balance = Convert.ToDecimal(cmd.ExecuteScalar().ToString());
        cnn.Close();
        return balance;
    }
    public static Decimal getpendingkitbalance(long regno, string epin)
    {
        SqlCommand cmd;
        SqlConnection cnn = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        DataUtility objDUT = new DataUtility();
        //------------- Get account balance
        cmd = new SqlCommand();
        cmd.CommandText = "SP_GetRemainingkitamt";
        cmd.Connection = cnn;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@RegNo", regno);
        cmd.Parameters.AddWithValue("@epinno", epin);
        SqlParameter strP = new SqlParameter("@Balance", SqlDbType.Money);
        strP.Direction = ParameterDirection.Output;
        cmd.Parameters.Add(strP);
        cnn.Open();
        SqlDataReader sdr = cmd.ExecuteReader();
        Decimal balance = Convert.ToDecimal(strP.Value.ToString());
        cnn.Close();
        return balance;
    }

}
