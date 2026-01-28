<%@ WebHandler Language="C#" Class="Handler" %>

using System;
using System.Web;
using System.Configuration;
using System.Data.SqlClient;


public class Handler : IHttpHandler
{

    public void ProcessRequest(HttpContext context)
    {
        if (Convert.ToInt32(context.Request.QueryString[0]) > 0)
        {
            SqlConnection con = new SqlConnection();

            con.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();

            // Create SQL Command 

            SqlCommand cmd = new SqlCommand();
            cmd.CommandText = "select flag from country where cid =" + Convert.ToInt32(context.Request.QueryString[0]);
            cmd.CommandType = System.Data.CommandType.Text;
            cmd.Connection = con;

            //SqlParameter ImageID = new SqlParameter("@pid", System.Data.SqlDbType.Int);
            //ImageID.Value = Convert.ToInt32(context.Request.QueryString["pid"]);
            //cmd.Parameters.Add(ImageID);
            con.Open();
            //int intImg = Convert.ToInt32(context.Request.QueryString["img"]);
            SqlDataReader dReader = cmd.ExecuteReader();
            dReader.Read();
            //if (intImg == 1)
            //{
            if (dReader["flag"] != null)
            {
                context.Response.BinaryWrite((byte[])dReader["flag"]);
            }
            //else if (intImg == 2)
            //{
            //    context.Response.BinaryWrite((byte[])dReader["product_image"]);
            //}
            dReader.Close();
            con.Close();
        }
    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}