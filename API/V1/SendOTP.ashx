<%@ WebHandler Language="C#" Class="Handler" %>

using System;
using System.Web;
using System.IO;
using System.Web.Script.Serialization;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System.Collections.Generic;
using System.Dynamic;
using System.Data;
using System.Data.SqlClient;

public class Handler : IHttpHandler
{
    DataUtility objdut = new DataUtility();
    dynamic output = new List<dynamic>();
    long id = 0;
    public void ProcessRequest(HttpContext context)
    {
        try
        {
            id = Convert.ToInt32(objdut.GetScalar("insert into API_Response (api_URL,ipaddress) values('" + context.Request.Url.ToString() + "','" + getclientIP() + "') select ident_current('API_Response')"));
            context.Response.ContentType = "application/json";
            if (context.Request.QueryString["mobileno"] == null || context.Request.QueryString["mobileno"].Length != 10)
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Enter Valid Mobile No.!";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            else
            {
                SqlParameter[] param = new SqlParameter[3];
                param[0] = new SqlParameter("@Mobile", System.Data.SqlDbType.VarChar, 10);
                param[0].Value = context.Request.QueryString["mobileno"].ToString();
                param[1] = new SqlParameter("@OTP", System.Data.SqlDbType.VarChar, 6);
                param[1].Value = "0";
                param[2] = new SqlParameter("@intResult", System.Data.SqlDbType.Int);
                param[2].Direction = System.Data.ParameterDirection.Output;
                int re = objdut.ExecuteSqlSP(param, "MemberLogin");
                SMS SS = new SMS();
                //SS.SendSMS(context.Request.QueryString["mobileno"].ToString(), "Your OTP is " + re.ToString() + " for Sahayak portal.");
                dynamic ROW = new ExpandoObject();
                ROW.status = 200;
                ROW.message = "OTP(" + re.ToString() + ") Sent Successfully!";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
        }
        catch (Exception ex)
        {
            objdut.ExecuteSql("update API_Response set API_Response='" + ex.ToString() + "' where id=" + id + "");
            dynamic ROW = new ExpandoObject();
            ROW.status = 203;
            ROW.message = ex.Message.ToString();
            output.Add(ROW);
            context.Response.Write(JsonConvert.SerializeObject(output));
            return;
        }
    }
    public bool IsReusable
    {
        get
        {
            return false;
        }
    }
    public static string getclientIP()
    {
        var HostIP = HttpContext.Current != null ? HttpContext.Current.Request.UserHostAddress : "";
        return HostIP;
    }
}