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
using System.Data.Sql;

public class Handler : IHttpHandler
{
    DataUtility objdut = new DataUtility();
    dynamic output = new List<dynamic>();
    string type = string.Empty;
    long id = 0;
    public void ProcessRequest(HttpContext context)
    {

        try
        {
             id = Convert.ToInt32(objdut.GetScalar("insert into API_Response (api_URL,ipaddress) values('" + context.Request.Url.ToString() + "','" + getclientIP() + "') select ident_current('API_Response')"));
            context.Response.ContentType = "application/json";
            if (context.Request.QueryString["type"] != null)
            {
                type = context.Request.QueryString["type"].ToString();
            }
            if (type == "ReserveAmount")
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 200;
                ROW.message = "success";
                ROW.data = data();
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;

            }
            else
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Invalid PArameters";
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

            context.Response.Write(JsonConvert.SerializeObject(output));
            return;
        }
    }
    public dynamic data()
    {

        dynamic output = new List<dynamic>();
        dynamic data = new ExpandoObject();
        data.amount = string.Format("{0:f}", objdut.GetScalar("select limits from settings where Caption='ReserveAmount'"));
        output.Add(data);
        return output;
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