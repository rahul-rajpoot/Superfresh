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
using System.Text.RegularExpressions;

public class Handler : IHttpHandler
{
    DataUtility objdut = new DataUtility();
    dynamic output = new List<dynamic>();
    int brid = 0;
    long id = 0;
    string rideshareacceptance="0";
    string mobileno = string.Empty, otp = string.Empty, name = string.Empty, regno = string.Empty, pan_no = string.Empty, pan_image = string.Empty, pan_imagename = string.Empty;
    string aadhaar_no = string.Empty, aadhaarfront_image = string.Empty, aadhaarfront_imagename = string.Empty, aadhaarback_image = string.Empty, aadhaarback_imagename = string.Empty;
    string bankname = string.Empty, account_no = string.Empty, ifsc_code = string.Empty, bank_branch = string.Empty, bank_image = string.Empty, bank_imagename = string.Empty;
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
            ////********check otp for new user
            //int ccntuser = Convert.ToInt32(objdut.GetScalar("Select count(*) from customer_master where loginid='" + mobileno + "'"));
            //if (ccntuser <= 0)
            //{
            //    int chkotp = Convert.ToInt32(objdut.GetScalar("Select count(*) from otp_master where Mobile_Email='" + mobileno + "' and OTP='" + otp + "' and isactive=1"));
            //    if (chkotp <= 0)
            //    {
            //        dynamic ROW = new ExpandoObject();
            //        ROW.status = 201;
            //        ROW.message = "Enter Valid OTP";
            //        output.Add(ROW);
            //        context.Response.Write(JsonConvert.SerializeObject(output));
            //        return;
            //    }
            //}
            //************end check otp
            pan_no = obj.pan_no;
            if (pan_no != "" && pan_no!=null)
            {
                Regex regex = new System.Text.RegularExpressions.Regex("^[a-zA-Z]{5}[0-9]{4}[a-zA-Z]{1}$");
                Match match = regex.Match(pan_no);
                if (!match.Success)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "Enter Valid PAN No.";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
                int ccnt_PAN = Convert.ToInt32(objdut.GetScalar("Select count(*) from member_master where memPAN='"+pan_no+"' and loginid<>'"+mobileno+"'"));
                if (ccnt_PAN > 0)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "This PAN No. already exists with another user.";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
            }
            pan_image = obj.pan_image;
            pan_imagename = obj.pan_imagename;
            aadhaar_no = obj.aadhaar_no;
            if (aadhaar_no != "" && aadhaar_no!=null)
            {
                if (aadhaar_no.Length!=12)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "Enter Valid Adhaar No.";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
                int ccnt_AAdhaar = Convert.ToInt32(objdut.GetScalar("Select count(*) from customer_master where Aadhar_no='"+aadhaar_no+"' and loginid<>'"+mobileno+"'"));
                if (ccnt_AAdhaar > 0)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "This Adhaar No. already exists with another user.";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
            }
            aadhaarfront_image = obj.aadhaarfront_image;
            aadhaarfront_imagename = obj.aadhaarfront_imagename;
            aadhaarback_image = obj.aadhaarback_image;
            aadhaarback_imagename = obj.aadhaarback_imagename;
            bankname = obj.bankname;
            account_no = obj.account_no;
            rideshareacceptance = obj.rideshareacceptance;
            if(account_no!="" && account_no != null)
            {
                if (account_no.Length>18)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "Enter Valid Account No.";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
                int ccnt_account = Convert.ToInt32(objdut.GetScalar("Select count(*) from customer_master where accountNo='"+account_no+"' and loginid<>'"+mobileno+"'"));
                if (ccnt_account > 0)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "This Account No. already exists with another user.";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
            }
            ifsc_code = obj.ifsc_code;
            bank_branch = obj.bank_branch;
            bank_image = obj.bank_image;
            bank_imagename = obj.bank_imagename;
            SqlParameter[] arrParam = new SqlParameter[11];
            arrParam[0] = new SqlParameter("@bdeRegNo", SqlDbType.BigInt);
            arrParam[0].Value = Convert.ToInt64(regno);
            arrParam[1] = new SqlParameter("@CustMobile", SqlDbType.NVarChar, 10);
            arrParam[1].Value = mobileno;
            arrParam[2] = new SqlParameter("@custName", SqlDbType.VarChar, 100);
            arrParam[2].Value = name;
            arrParam[3] = new SqlParameter("@PanNo", SqlDbType.NVarChar, 10);
            arrParam[3].Value = pan_no;
            arrParam[4] = new SqlParameter("@AadhaarNo", SqlDbType.NVarChar, 12);
            arrParam[4].Value = aadhaar_no;
            arrParam[5] = new SqlParameter("@bankname", SqlDbType.NVarChar, 100);
            arrParam[5].Value = bankname;
            arrParam[6] = new SqlParameter("@accountNo", SqlDbType.NVarChar, 100);
            arrParam[6].Value = account_no;
            arrParam[7] = new SqlParameter("@ifsccode", SqlDbType.NVarChar, 100);
            arrParam[7].Value = ifsc_code;
            arrParam[8] = new SqlParameter("@bankbranch", SqlDbType.NVarChar, 100);
            arrParam[8].Value = bank_branch;
            arrParam[9] = new SqlParameter("@rideshareacceptance", SqlDbType.Int);
            arrParam[9].Value = Convert.ToInt32(rideshareacceptance);
            arrParam[10] = new SqlParameter("@intResult", SqlDbType.Int);
            arrParam[10].Direction = ParameterDirection.Output;

            //************ Save Details in Database
            int intResult = objdut.ExecuteSqlSP(arrParam, "usp_KYCRegistration");
            if (intResult > 0)
            {
                dynamic ROW = new ExpandoObject();
                string path = "";
                if (pan_image != "" && pan_imagename != "")
                {
                    try
                    {
                        MemoryStream ms = new MemoryStream();
                        byte[] imageBytes = Convert.FromBase64String(pan_image);
                        ms.Read(imageBytes, 0, imageBytes.Length);
                        ms.Seek(0, SeekOrigin.Begin);
                        path = "kycDocuments/PAN/" + intResult.ToString() + GetExtension(pan_imagename);
                        string filePath = context.Server.MapPath("~/" + path);
                        File.WriteAllBytes(filePath, imageBytes);
                        objdut.ExecuteSql("Update KYC_Master set uploaded=1,uploaddate=getdate(), ImagePath='../" + path + "' where kycpart='PAN' and regno=" + intResult + "");
                    }
                    catch (Exception ex)
                    {

                    }
                }
                if (aadhaarfront_image != "" && aadhaarfront_imagename != "")
                {
                    try
                    {
                        MemoryStream ms = new MemoryStream();
                        byte[] imageBytes = Convert.FromBase64String(aadhaarfront_image);
                        ms.Read(imageBytes, 0, imageBytes.Length);
                        ms.Seek(0, SeekOrigin.Begin);
                        path = "kycDocuments/Aadhar/" + intResult.ToString() + "Front" + GetExtension(aadhaarfront_imagename);
                        string filePath = context.Server.MapPath("~/" + path);
                        File.WriteAllBytes(filePath, imageBytes);
                        objdut.ExecuteSql("Update KYC_Master set uploaded=1,uploaddate=getdate(), ImagePath='../" + path + "' where kycpart='Aadhar' and regno=" + intResult + "");
                    }
                    catch (Exception ex)
                    {

                    }
                }
                if (aadhaarback_image != "" && aadhaarback_imagename != "")
                {
                    try
                    {
                        MemoryStream ms = new MemoryStream();
                        byte[] imageBytes = Convert.FromBase64String(aadhaarback_image);
                        ms.Read(imageBytes, 0, imageBytes.Length);
                        ms.Seek(0, SeekOrigin.Begin);
                        path = "kycDocuments/Aadhar/" + intResult.ToString() + "Back" + GetExtension(aadhaarback_imagename);
                        string filePath = context.Server.MapPath("~/" + path);
                        File.WriteAllBytes(filePath, imageBytes);
                        objdut.ExecuteSql("Update KYC_Master set uploaded=1,uploaddate=getdate(), ImagePath1='../" + path + "' where kycpart='Aadhar' and regno=" + intResult + "");
                    }
                    catch (Exception ex)
                    {

                    }
                }
                if (bank_image != "" && bank_imagename != "")
                {
                    try
                    {
                        MemoryStream ms = new MemoryStream();
                        byte[] imageBytes = Convert.FromBase64String(bank_image);
                        ms.Read(imageBytes, 0, imageBytes.Length);
                        ms.Seek(0, SeekOrigin.Begin);
                        path = "kycDocuments/Bank/" + intResult.ToString() + GetExtension(bank_imagename);
                        string filePath = context.Server.MapPath("~/" + path);
                        File.WriteAllBytes(filePath, imageBytes);
                        objdut.ExecuteSql("Update KYC_Master set uploaded=1,uploaddate=getdate(), ImagePath='../" + path + "' where kycpart='Bank' and regno=" + intResult + "");
                    }
                    catch (Exception ex)
                    {

                    }
                }

                ROW.status = 200;
                ROW.message = "KYC uploaded successfully";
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
    private string GetExtension(string attachment_name)
    {
        var index_point = attachment_name.IndexOf(".") + 1;
        return "." + attachment_name.Substring(index_point);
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