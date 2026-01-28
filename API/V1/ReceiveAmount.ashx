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
    int brid = 0;
    long id = 0;
    string mobileno = string.Empty, otp = string.Empty, name = string.Empty, nooforders = string.Empty, regno = string.Empty, receivedamount = string.Empty, deposit_slip_image = string.Empty, deposit_image_name = string.Empty, payment_method = string.Empty;
    public void ProcessRequest(HttpContext context)
    {
        try
        {
            id = Convert.ToInt32(objdut.GetScalar("insert into API_Response (api_URL,ipaddress) values('" + context.Request.Url.ToString() + "','"+getclientIP()+"') select ident_current('API_Response')"));
            context.Response.ContentType = "application/json";
            string strJson = new StreamReader(context.Request.InputStream).ReadToEnd();
            //objdut.ExecuteSql("update API_Response set posteddata='"+strJson+"' where id="+id+"");
            dynamic obj = JsonConvert.DeserializeObject(strJson);
            regno = obj.regno;
            if (Convert.ToInt64(regno) <= 0)
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Invalid Regno.";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            mobileno = obj.mobileno;
            if (mobileno.Length != 10)
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Invalid Mobile No.";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            otp = obj.otp;
            name = obj.name;
            if (name == "")
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Invalid Customer Name!";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            nooforders = obj.nooforders;
            if (Convert.ToInt64(nooforders) <= 0)
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Invalid No. of orders.";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            receivedamount = obj.receivedamount;
            if (Convert.ToDecimal(receivedamount) <= 0)
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Invalid Received Amount";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            deposit_slip_image = obj.deposit_slip_image;
            deposit_image_name = obj.deposit_image_name;
            payment_method = obj.payment_method;
            //********check otp for new user
            int ccntuser = Convert.ToInt32(objdut.GetScalar("Select count(*) from customer_master where loginid='" + mobileno + "'"));
            if (ccntuser <= 0)
            {
                int chkotp = Convert.ToInt32(objdut.GetScalar("Select count(*) from otp_master where Mobile_Email='" + mobileno + "' and OTP='" + otp + "' and isactive=1"));
                if (chkotp <= 0)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "Enter Valid OTP";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
            }
            //************end check otp

            SqlParameter[] arrParam = new SqlParameter[8];
            arrParam[0] = new SqlParameter("@bdeRegNo", SqlDbType.BigInt);
            arrParam[0].Value = Convert.ToInt64(regno);
            arrParam[1] = new SqlParameter("@CustMobile", SqlDbType.NVarChar, 10);
            arrParam[1].Value = mobileno;
            arrParam[2] = new SqlParameter("@custName", SqlDbType.VarChar, 100);
            arrParam[2].Value = name;
            arrParam[3] = new SqlParameter("@receivedAmount", SqlDbType.Money);
            arrParam[3].Value = Convert.ToDecimal(receivedamount);
            arrParam[4] = new SqlParameter("@noOfOrders", SqlDbType.Int);
            arrParam[4].Value = Convert.ToInt32(nooforders);
            arrParam[5] = new SqlParameter("@MOP", SqlDbType.NVarChar, 100);
            arrParam[5].Value = payment_method;
            arrParam[6] = new SqlParameter("@ipAddress", SqlDbType.NVarChar, 100);
            arrParam[6].Value = getclientIP();
            arrParam[7] = new SqlParameter("@intResult", SqlDbType.Int);
            arrParam[7].Direction = ParameterDirection.Output;

            //************ Save Details in Database
            int intResult = objdut.ExecuteSqlSP(arrParam, "usp_BDEOrdersEntry");
            if (intResult == 0)
            {
                int ids = Convert.ToInt32(objdut.GetScalar("Select top 1 id from BDEOrders where MobileNo='"+mobileno+"' order by id desc"));
                string path = "";
                if (deposit_slip_image != "" && deposit_image_name != "")
                {
                    try
                    {
                        MemoryStream ms = new MemoryStream();
                        byte[] imageBytes = Convert.FromBase64String(deposit_slip_image);
                        ms.Read(imageBytes, 0, imageBytes.Length);
                        ms.Seek(0, SeekOrigin.Begin);
                        path = "kycDocuments/DepositSlip/" + ids.ToString() + GetExtension(deposit_image_name);
                        string filePath = context.Server.MapPath("~/" + path);
                        File.WriteAllBytes(filePath, imageBytes);
                        objdut.ExecuteSql("Update BDEOrders set DepositSlipImg='../" + path + "' where id=" + ids + "");
                    }
                    catch
                    {

                    }
                }
                dynamic ROW = new ExpandoObject();
                ROW.status = 200;
                ROW.message = "Order Request Placed Successfully!";
                ROW.data = data(ids);
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            else
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 203;
                ROW.message = "An Unexpected error occured!";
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
    public dynamic data(int id)
    {

        dynamic output = new List<dynamic>();
        DataTable _dt = objdut.GetDataTable("Select * from BDEOrders where id="+id+"");
        if (_dt.Rows.Count > 0)
        {
            dynamic data = new ExpandoObject();
            data.orderreqno = _dt.Rows[0]["reqno"].ToString();
            data.nooforder = _dt.Rows[0]["noOfOrders"].ToString();
            data.receivedamount = "₹ "+ string.Format("{0:f}", _dt.Rows[0]["amount"]).ToString()+"/-";
            data.mobileno = _dt.Rows[0]["MobileNo"].ToString();
            data.name = _dt.Rows[0]["fname"].ToString();
            data.reserveamount = "₹ " + string.Format("{0:f}", objdut.GetScalar("select limits from Settings where Caption='ReserveAmount'")).ToString() + "/-";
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
    private string GetExtension(string attachment_name)
    {
        var index_point = attachment_name.IndexOf(".") + 1;
        return "." + attachment_name.Substring(index_point);
    }
    public static string getclientIP()
    {
        var HostIP = HttpContext.Current != null ? HttpContext.Current.Request.UserHostAddress : "";
        return HostIP;
    }
}