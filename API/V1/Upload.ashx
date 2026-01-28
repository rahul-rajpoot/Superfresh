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
    DataUtility_Service objdut = new DataUtility_Service();
    dynamic output = new List<dynamic>();
    string pan_imagepath = string.Empty;
    string aadhaar_imagepath = string.Empty;
    public void ProcessRequest(HttpContext context)
    {
        dynamic ROW = new ExpandoObject();
        try
        {
            context.Response.ContentType = "application/json";
            string strJson = new StreamReader(context.Request.InputStream).ReadToEnd();

            if (strJson == "" || strJson == null)
            {

                ROW.status = 201;
                ROW.message = "Invalid API Parameters";
                output.Add(ROW);
                context.Response.Write(JsonConvert.SerializeObject(output));
                return;
            }
            dynamic obj = JsonConvert.DeserializeObject(strJson);
            string pan_imagedata = obj.pan_imagedata;
            string pan_imagename = obj.pan_imagename;
            string aadhaar_imagedata = obj.aadhaar_imagedata;
            string aadhaar_imagename = obj.aadhaar_imagename;

            if(pan_imagedata!=null && pan_imagename != null)
            {
                MemoryStream ms = new MemoryStream();
                byte[] imageBytes = Convert.FromBase64String(pan_imagedata);
                ms.Read(imageBytes, 0, imageBytes.Length);
                ms.Seek(0, SeekOrigin.Begin);
                pan_imagepath = "DocumentImages/DOC/Pan_" + Guid.NewGuid().ToString() + "_" + pan_imagename;
                string filePath = context.Server.MapPath("~/"+pan_imagepath);
                File.WriteAllBytes(filePath, imageBytes);
                objdut.ExecuteSql("Update member_master set PanImage='" + pan_imagepath+"' where regno=3");
            }
            else if(aadhaar_imagedata!=null && aadhaar_imagename != null)
            {
                MemoryStream ms1 = new MemoryStream();
                byte[] imageBytes = Convert.FromBase64String(aadhaar_imagedata);
                ms1.Read(imageBytes, 0, imageBytes.Length);
                ms1.Seek(0, SeekOrigin.Begin);
                aadhaar_imagepath = "DocumentImages/DOC/AAdhaar_" + Guid.NewGuid().ToString() + "_" + aadhaar_imagename;
                string filePath = context.Server.MapPath("~/"+aadhaar_imagepath);
                File.WriteAllBytes(filePath, imageBytes);
                objdut.ExecuteSql("Update member_master set AAdharImage='" + aadhaar_imagepath+"' where regno=3");
            }
            else
            {
                    ROW.status = 202;
                    ROW.message = "Invalid Json Data!";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
            }

        }
        catch (Exception ex)
        {
            ROW.status = 202;
            ROW.message = ex.Message.ToString();
            output.Add(ROW);
            context.Response.Write(JsonConvert.SerializeObject(output));
            return;
        }
        ROW.status = 200;
        ROW.message = "Image Uploaded Successfully";
        output.Add(ROW);
        context.Response.Write(JsonConvert.SerializeObject(output));
        return;
    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }
}
public class userInfo
{
    public string image { get; set; }

}