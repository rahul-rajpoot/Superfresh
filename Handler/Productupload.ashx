<%@ WebHandler Language="C#" Class="Productupload" %>

using System;
using System.Web;
using System.IO;
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script;
using System.Runtime.Serialization.Json;
using System.Collections;
using AjaxControlToolkit;
using System.Collections;
using System.Collections.Specialized;
using System.Web.SessionState;

public class Productupload : IHttpHandler, System.Web.SessionState.IRequiresSessionState
{
    
    public void ProcessRequest (HttpContext context) {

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
         //   string[] checkfolder = QueryString[1].Split('/');
            string categoryID = DataID[0].ToString();
            string pcode = DataID[1].ToString();

            tempPath = @"../ProductImages/" + categoryID;
           // tempPath = @"../ProductImages/";
            savepath = context.Server.MapPath(tempPath);
            string filename = postedFile.FileName;
            string[] filename_arr = filename.Split('.');

                string Extension = filename_arr[1];
                if (!Directory.Exists(savepath))
                    Directory.CreateDirectory(savepath);
              //  FileInfo _fileinfo = new System.IO.FileInfo(savepath+@"\A.jpg");
                
               // LogException.WriteToLog(savepath);
                //_fileinfo.Delete();
                if (pcode == "A")
                {
                //    _fileinfo.Delete();
                    postedFile.SaveAs(savepath + @"\" + pcode+ "." + Extension);

                    //  postedFile.SaveAs("D:\work\dot net\Todayscart\wwwroot\ProductImages\1\A.jpg");
                    context.Response.Write(tempPath + "/" + pcode + "." + Extension);
                    context.Session["imgurl1"] = tempPath + "/" + pcode + "." + Extension;
                    context.Session["filename1"] = pcode + "." + Extension;
                    context.Session["FileExtension1"] = (string)Extension;
                    context.Session["pcode1"] = categoryID;
                    context.Response.StatusCode = 200;
                }
                if (pcode == "B")
                {
                    postedFile.SaveAs(savepath + @"\" + pcode + "." + Extension);
                    context.Response.Write(tempPath + "/" + pcode + "." + Extension);
                    context.Session["imgurl2"] = tempPath + "/" + pcode + "." + Extension;
                    context.Session["filename2"] = pcode + "." + Extension;
                    context.Session["FileExtension2"] = (string)Extension;
                    context.Session["pcode1"] = categoryID;
                    context.Response.StatusCode = 200;

                }
                if (pcode == "C")
                {
                    postedFile.SaveAs(savepath + @"\" + pcode + "." + Extension);
                    context.Response.Write(tempPath + "/" + pcode + "." + Extension);
                    context.Session["imgurl3"] = tempPath + "/" + pcode + "." + Extension;
                    context.Session["filename3"] = pcode + "." + Extension;
                    context.Session["FileExtension3"] = (string)Extension;
                    context.Session["pcode1"] = categoryID;
                    context.Response.StatusCode = 200;
                }
                if (pcode == "D")
                {
                    postedFile.SaveAs(savepath + @"\" + pcode + "." + Extension);
                    context.Response.Write(tempPath + "/" + pcode + "." + Extension);
                    context.Session["imgurl4"] = tempPath + "/" + pcode + "." + Extension;
                    context.Session["filename4"] = pcode + "." + Extension;
                    context.Session["FileExtension4"] = (string)Extension;
                    context.Session["pcode1"] = categoryID;
                    context.Response.StatusCode = 200;
                }
                if (pcode == "E")
                {
                    postedFile.SaveAs(savepath + @"\" + pcode + "." + Extension);
                    context.Response.Write(tempPath + "/" + pcode + "." + Extension);
                    context.Session["imgurl5"] = tempPath + "/" + pcode + "." + Extension;
                    context.Session["filename5"] = pcode + "." + Extension;
                    context.Session["FileExtension5"] = (string)Extension;
                    context.Session["pcode1"] = categoryID;
                    context.Response.StatusCode = 200;
                }
                if (pcode != "A" && pcode != "B" && pcode != "C" && pcode != "D" && pcode != "E")
                {
                    postedFile.SaveAs(savepath + @"\" + pcode + "." + Extension);
                    context.Response.Write(tempPath + "/" + pcode + "." + Extension);
                    context.Session["imgurl"] = tempPath + "/" + pcode + "." + Extension;
                    context.Session["filename"] = pcode + "." + Extension;
                    context.Session["FileExtension"] = (string)Extension;
                    context.Session["pcode"] = categoryID;
                    context.Response.StatusCode = 200;
                }
            }
       
        catch (Exception ex)
        {
             LogException.WriteToLog(ex);
           // context.Response.Write("Error: " + ex.Message);
        }               
    }
 
    public bool IsReusable {
        get {
            return false;
        }
    }

}