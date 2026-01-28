<%@ WebHandler Language="C#" Class="Upload" %>

using System;
using System.Web;
using System.IO;

public class Upload : IHttpHandler, System.Web.SessionState.IRequiresSessionState
{
    
    public void ProcessRequest (HttpContext context)
    {
        context.Response.ContentType = "text/plain";
        context.Response.Expires = -1;
        try
        {
            HttpPostedFile postedFile = context.Request.Files["Filedata"];
            
            string savepath = "";
            string tempPath = "";
          string FullQueryString = context.Request.QueryString[0].ToString();
          string[] QueryString = FullQueryString.Split('?');
          string[] DataID = QueryString[0].Split('/');
          string categoryID = DataID[0].ToString();
          string pcode = DataID[1].ToString();
          tempPath = @"../ProductImages/" + categoryID;
            savepath = context.Server.MapPath(tempPath);
            string filename = postedFile.FileName;
            string [] filename_arr = filename.Split('.');
            string Extension = filename_arr[1];
            if (!Directory.Exists(savepath))
                Directory.CreateDirectory(savepath);

            postedFile.SaveAs(savepath + @"\" + pcode + "." + Extension);
            context.Response.Write(tempPath + "/" + pcode + "." + Extension);
            context.Session["FileExtension"] = (string)Extension;
            context.Response.StatusCode = 200;
        }
        catch (Exception ex)
        {
            context.Response.Write("Error: " + ex.Message);
        }
    }
 
    public bool IsReusable {
        get {
            return false;
        }
    }
}