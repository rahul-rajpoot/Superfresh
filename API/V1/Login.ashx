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
using System.Data.SqlClient;

public class Handler : IHttpHandler
{
    DataUtility objdut = new DataUtility();
    dynamic output = new List<dynamic>();
    string deviceid = string.Empty, userid = string.Empty, pass = string.Empty;
    long id = 0;
    public void ProcessRequest(HttpContext context)
    {
        try
        {
            id = Convert.ToInt32(objdut.GetScalar("insert into API_Response (api_URL,ipaddress) values('" + context.Request.Url.ToString() + "','"+getclientIP()+"') select ident_current('API_Response')"));
            context.Response.ContentType = "application/json";
            if (context.Request.QueryString["userid"] != null)
            {
                userid = context.Request.QueryString["userid"].ToString();
            }
            if (context.Request.QueryString["pass"] != null)
            {
                pass = context.Request.QueryString["pass"].ToString();
            }
            if (userid != "" && pass != "")
            {
                DataTable _dt = objdut.GetDataTable("Select regno=isnull(regno,0), Loginid=isnull(loginid,'') from Member_Login where loginid='" + userid + "' and Password='" + pass + "' ");
                if (_dt.Rows.Count > 0)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 200;
                    ROW.message = "success";
                    ROW.regno = _dt.Rows[0]["regno"].ToString();
                    ROW.name = _dt.Rows[0]["Loginid"].ToString();
                    output.Add(ROW);
                    objdut.ExecuteSql("update API_Response set API_Response='" + JsonConvert.SerializeObject(output) + "' where id=" + id + "");
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
                else
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "Invalid Username/Password!";
                    output.Add(ROW);
                    objdut.ExecuteSql("update API_Response set API_Response='" + JsonConvert.SerializeObject(output) + "' where id=" + id + "");
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
            }
            else
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Invalid API Parameters.!";
                output.Add(ROW);
                objdut.ExecuteSql("update API_Response set API_Response='" + JsonConvert.SerializeObject(output) + "' where id=" + id + "");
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