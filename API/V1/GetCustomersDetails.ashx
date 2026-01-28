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
using System.Configuration;
public class Handler : IHttpHandler
{
    DataUtility objdut = new DataUtility();
    public string webRoot = ConfigurationManager.AppSettings["webRoot"].ToString();
    dynamic output = new List<dynamic>();
    long id = 0;
    public void ProcessRequest(HttpContext context)
    {
        try
        {
            id = Convert.ToInt32(objdut.GetScalar("insert into API_Response (api_URL,ipaddress) values('" + context.Request.Url.ToString() + "','" + getclientIP() + "') select ident_current('API_Response')"));
            context.Response.ContentType = "application/json";
            if (context.Request.QueryString["userid"].Length != 10)
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Enter Valid Mobile No.";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            else
            {
                SqlParameter[] arrParam = new SqlParameter[1];
                arrParam[0] = new SqlParameter("@CustMobile", SqlDbType.NVarChar, 10);
                arrParam[0].Value = context.Request.QueryString["userid"].ToString();
                DataTable _dt = objdut.GetDataTableSP(arrParam, "GetkycProfile");
                //DataTable _dt = objdut.GetDataTable("Select * from customer_master where loginid='"+context.Request.QueryString["userid"].ToString()+"'");
                if (_dt.Rows.Count > 0)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 200;
                    ROW.message = "Success";
                    ROW.data = data(_dt);
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
                else
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "Enter Valid Mobile No.!";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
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
    public dynamic data(DataTable _dt)
    {
        dynamic output = new List<dynamic>();
        if (_dt.Rows.Count > 0)
        {
            dynamic data = new ExpandoObject();
            data.name = _dt.Rows[0]["name"].ToString();
            data.pan_no = _dt.Rows[0]["PAN"].ToString();
            if (_dt.Rows[0]["panimage"].ToString() != "")
            {
                data.pan_imageurl = _dt.Rows[0]["panimage"].ToString().Replace("../", webRoot);
            }
            else
            {
                data.pan_imageurl = "";
            }
            data.pan_status = _dt.Rows[0]["panstatus"].ToString() == "" ? "Pending" : _dt.Rows[0]["panstatus"].ToString();
            data.aadhaar_no = _dt.Rows[0]["aadhar_no"].ToString();
            //data.aadhaarfront_imageurl = _dt.Rows[0]["aadhaarimagefront"].ToString();
            if (_dt.Rows[0]["aadhaarimagefront"].ToString() != "")
            {
                data.aadhaarfront_imageurl = _dt.Rows[0]["aadhaarimagefront"].ToString().Replace("../", webRoot);
            }
            else
            {
                data.aadhaarfront_imageurl = "";
            }
            //data.aadhaarback_imageurl = _dt.Rows[0]["aadhaarimageback"].ToString();
            if (_dt.Rows[0]["aadhaarimageback"].ToString() != "")
            {
                data.aadhaarback_imageurl = _dt.Rows[0]["aadhaarimageback"].ToString().Replace("../", webRoot);
            }
            else
            {
                data.aadhaarback_imageurl = "";
            }
            data.aadhaar_status = _dt.Rows[0]["aadhaarstatus"].ToString() == "" ? "Pending" : _dt.Rows[0]["aadhaarstatus"].ToString();
            data.bank_name = _dt.Rows[0]["corebank"].ToString();
            data.account_no = _dt.Rows[0]["accountno"].ToString();
            data.ifsc_code = _dt.Rows[0]["ifsc"].ToString();
            data.bank_branch = _dt.Rows[0]["bank_branch"].ToString();
            //data.bank_imageurl = _dt.Rows[0]["bankimage"].ToString();
            if (_dt.Rows[0]["bankimage"].ToString() != "")
            {
                data.bank_imageurl = _dt.Rows[0]["bankimage"].ToString().Replace("../", webRoot);
            }
            else
            {
                data.bank_imageurl = "";
            }
            data.bank_status = _dt.Rows[0]["bankstatus"].ToString() == "" ? "Pending" : _dt.Rows[0]["bankstatus"].ToString();
            data.rideshareacceptance = _dt.Rows[0]["RideShareAcceptance"].ToString();
            output.Add(data);
        }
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