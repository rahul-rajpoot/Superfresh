using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public class SaveFile
{
    public string FileName { set; get; }
    public string FileExtension { set; get; }
    public byte[] FileContent { set; get; }
    public string regno { set; get; }
    public string side { set; get; }
    public string size { set; get; }
    public string url { set; get; }
    public Result SaveFileInDB()
    {
        Result Result = new Result();
       string _connection =  ConfigurationManager.AppSettings["ConnectionString"].ToString();
       string strConnection = _connection;

        using (SqlConnection conn = new SqlConnection(strConnection))
        {
            SqlCommand cmd = new SqlCommand();
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "SavefileTemp";
            cmd.Connection = conn;

          
            cmd.Parameters.AddWithValue("@FileName", FileName);
            cmd.Parameters.AddWithValue("@FileExtension", FileExtension);
            cmd.Parameters.AddWithValue("@Regno",regno);
            cmd.Parameters.AddWithValue("@from_side", side);
            cmd.Parameters.AddWithValue("@size", size);
            cmd.Parameters.AddWithValue("@url", url);
            try
            {
                conn.Open();
                cmd.ExecuteNonQuery();
                Result.IsError = false;
            }
            catch (Exception ex)
            {
                Result.IsError = true;
                Result.ErrorMessage = ex.Message;
                Result.InnerException = ex.InnerException.ToString();
                Result.StackTrace = ex.StackTrace.ToString();
            }
            finally
            {
                conn.Close();
                cmd.Dispose();
                conn.Dispose();
            }
        }
        return Result;
    }
}