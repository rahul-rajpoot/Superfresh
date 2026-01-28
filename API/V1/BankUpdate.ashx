<%@ WebHandler Language="C#" Class="BankUpdate" %>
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

public class BankUpdate : IHttpHandler {
    DataUtility objdut = new DataUtility();
    dynamic output = new List<dynamic>();
    int brid = 0, membersefapproved=0;
    long id = 0;
    string mobileno = string.Empty, regno = string.Empty;
    string bankname = string.Empty, account_no = string.Empty, ifsc_code = string.Empty, bank_branch = string.Empty, bank_image = string.Empty, bank_imagename = string.Empty;

    public void ProcessRequest (HttpContext context) {
        try
        {
            id = Convert.ToInt32(objdut.GetScalar("insert into API_Response (api_URL,ipaddress) values('" + context.Request.Url.ToString() + "','" + getclientIP() + "') select ident_current('API_Response')"));
            context.Response.ContentType = "application/json";
            string strJson = new StreamReader(context.Request.InputStream).ReadToEnd();
            objdut.ExecuteSql("update API_Response set posteddata='" + strJson + "' where id=" + id + "");
            dynamic obj = JsonConvert.DeserializeObject(strJson);
            // regno = obj.regno;
            mobileno = obj.Loginid;
            regno = objdut.GetScalar("select regNo from member_master where Loginid='" + mobileno + "'").ToString();

            bankname = obj.bankname;
            account_no = obj.account_no;
                ifsc_code = obj.ifsc_code;
            if (account_no != "" && account_no != null)
            {
                if (account_no.Length > 18)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "Enter Valid Account No.";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
            }
            else {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Enter Valid Account No.";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            if (bankname == "")
            {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Enter Valid Bank Name";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            if (ifsc_code == "")
            { 
                dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "Enter Valid IFS Code";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
            ifsc_code = obj.ifsc_code;
            bank_branch = obj.bank_branch;
            bank_image = obj.bank_image;
            bank_imagename = obj.bank_imagename;
            string path = "";
            if (bank_image != "" && bank_imagename != "")
            {
                try
                {
                    int iac = objdut.ExecuteSql("update member_master set corebank='" + bankname + "', branchCode='"+ bank_branch +"', nameonaccount=(fname+' '+lname), accountno='" + account_no + "', ifsccode='" + ifsc_code + "'  where regno='" + regno + "'");


                    MemoryStream ms = new MemoryStream();
                    byte[] imageBytes = Convert.FromBase64String(bank_image);
                    ms.Read(imageBytes, 0, imageBytes.Length);
                    ms.Seek(0, SeekOrigin.Begin);
                    path = "DocumentImages/Bankaccount/" + regno.ToString() + GetExtension(bank_imagename);
                    string filePath = context.Server.MapPath("~/" + path);
                    File.WriteAllBytes(filePath, imageBytes);
                    //objdut.ExecuteSql("Update KYC_Master set uploaded=1,uploaddate=getdate(), ImagePath='../" + path + "' where kycpart='Bank' and regno=" + regno + "");
                    int intResult = objdut.ExecuteSql("Update member_kyc set uploaddate=getdate(), docUniqueNo='" + account_no + "', DocImage='~/" + path + "', statusid=2, statusname='Updated' where kycpartid=5 and regno=" + regno + "");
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

                }
            }
            else {
                dynamic ROW = new ExpandoObject();
                ROW.status = 201;
                ROW.message = "Upload status: Invalid cheque details! ";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));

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