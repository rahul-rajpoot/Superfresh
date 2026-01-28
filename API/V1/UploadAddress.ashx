<%@ WebHandler Language="C#" Class="UploadAddress" %>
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


public class UploadAddress : IHttpHandler {
    DataUtility objdut = new DataUtility();
    dynamic output = new List<dynamic>();
    int brid = 0, membersefapproved=0;
    long id = 0;
    string mobileno = string.Empty, regno = string.Empty;
    string aadhaar_no = string.Empty, aadhaarfront_image = string.Empty, aadhaarfront_imagename = string.Empty, aadhaarback_image = string.Empty, aadhaarback_imagename = string.Empty;
    public void ProcessRequest (HttpContext context)
    {
        try
        {
            id = Convert.ToInt32(objdut.GetScalar("insert into API_Response (api_URL,ipaddress) values('" + context.Request.Url.ToString() + "','" + getclientIP() + "') select ident_current('API_Response')"));
            context.Response.ContentType = "application/json";
            string strJson = new StreamReader(context.Request.InputStream).ReadToEnd();
            objdut.ExecuteSql("update API_Response set posteddata='" + strJson + "' where id=" + id + "");
            dynamic obj = JsonConvert.DeserializeObject(strJson);
            // regno = obj.regno;
            mobileno = obj.Loginid;
            regno = objdut.GetScalar("select regNo from member_master where Loginid='"+ mobileno +"'").ToString();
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
                //int ccnt_AAdhaar = Convert.ToInt32(objdut.GetScalar("Select count(*) from member_master where Aadhar_no='"+aadhaar_no+"' and loginid<>'"+mobileno+"'"));
                //if (ccnt_AAdhaar > 0)
                //{
                //    dynamic ROW = new ExpandoObject();
                //    ROW.status = 201;
                //    ROW.message = "This Adhaar No. already exists with another user.";
                //    output.Add(ROW);
                //    context.Response.Write(JsonConvert.SerializeObject(output));
                //    return;
                //}
            }
            aadhaarfront_image = obj.aadhaarfront_image;
            aadhaarfront_imagename = obj.aadhaarfront_imagename;
            aadhaarback_image = obj.aadhaarback_image;
            aadhaarback_imagename = obj.aadhaarback_imagename;
            string path = "";

            if (aadhaarfront_image != "" && aadhaarfront_imagename != "")
            {
                try
                {
                    MemoryStream ms = new MemoryStream();
                    byte[] imageBytes = Convert.FromBase64String(aadhaarfront_image);
                    ms.Read(imageBytes, 0, imageBytes.Length);
                    ms.Seek(0, SeekOrigin.Begin);
                    path = "DocumentImages/ADDRESS/" + regno.ToString() + "Front" + GetExtension(aadhaarfront_imagename);
                    string filePath = context.Server.MapPath("~/" + path);
                    File.WriteAllBytes(filePath, imageBytes);
                    //objdut.ExecuteSql("Update KYC_Master set uploaded=1,uploaddate=getdate(), ImagePath='../" + path + "' where kycpart='Aadhar' and regno=" + intResult + "");
                    int intResult=objdut.ExecuteSql("Update member_kyc set uploaddate=getdate(), docUniqueNo='"+ aadhaar_no +"', docImage='~/" + path + "', statusid=2, statusname='Updated' where kycpartid=3 and regno=" + regno + "");
                    int ccnt_AAdhaar = objdut.ExecuteSql("Update member_master set Aadhar_no='" + aadhaar_no + "'  where regNo='" + regno + "'");

                    if (intResult > 0)
                    {
                        dynamic ROW = new ExpandoObject();
                        ROW.status = 200;
                        ROW.message = "Upload status: File uploaded ! ";
                        output.Add(ROW);
                        context.Response.Write(JsonConvert.SerializeObject(output));
                    }

                }
                catch (Exception ex)
                {
                    objdut.ExecuteSql("update API_Response set API_Response='" + ex.ToString() + "' where id=" + id + "");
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
                    path = "DocumentImages/ADDRESS/" + regno.ToString() + "Back" + GetExtension(aadhaarback_imagename);
                    string filePath = context.Server.MapPath("~/" + path);
                    File.WriteAllBytes(filePath, imageBytes);
                    //objdut.ExecuteSql("Update KYC_Master set uploaded=1,uploaddate=getdate(), ImagePath1='../" + path + "' where kycpart='Aadhar' and regno=" + intResult + "");
                    int intResult= objdut.ExecuteSql("Update member_kyc set uploaddate=getdate(), docUniqueNo='"+ aadhaar_no +"', ProfileImage='~/" + path + "', statusid=2, statusname='Updated' where kycpartid=3 and regno=" + regno + "");
                        int ccnt_AAdhaar = objdut.ExecuteSql("Update member_master set Aadhar_no='" + aadhaar_no + "'  where regNo='" + regno + "'");
                    if (intResult > 0)
                    {
                        dynamic ROW = new ExpandoObject();
                        ROW.status = 200;
                        ROW.message = "Upload status: File uploaded ! ";
                        output.Add(ROW);
                        context.Response.Write(JsonConvert.SerializeObject(output));
                    }
                }
                catch (Exception ex)
                {
                    objdut.ExecuteSql("update API_Response set API_Response='" + ex.ToString() + "' where id=" + id + "");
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


    public bool IsReusable {
        get {
            return false;
        }
    }
    public static string getclientIP()
    {
        var HostIP = HttpContext.Current != null ? HttpContext.Current.Request.UserHostAddress : "";
        return HostIP;
    }
    private string GetExtension(string attachment_name)
    {
        var index_point = attachment_name.IndexOf(".") + 1;
        return "." + attachment_name.Substring(index_point);
    }
}