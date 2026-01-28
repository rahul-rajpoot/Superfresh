<%@ WebHandler Language="C#" Class="categoryinagehandler" %>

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

public class categoryinagehandler : IHttpHandler, System.Web.SessionState.IRequiresSessionState
{
    DataUtility obj = new DataUtility();
    public void ProcessRequest(HttpContext context)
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
            string[] checkfolder = QueryString[1].Split('/');
            string categoryID = DataID[0].ToString();
            string pcode = DataID[1].ToString();
            if (pcode == "indexr")
            {
               categoryID= obj.GetScalar("select max(categoryid)+1 from category").ToString();
            }
            tempPath = @"../categoryimage/" + categoryID;
            savepath = context.Server.MapPath(tempPath);
            string filename = postedFile.FileName;
            string[] filename_arr = filename.Split('.');

            string Extension = filename_arr[1];
            if (!Directory.Exists(savepath))
                Directory.CreateDirectory(savepath);

            if (pcode == "index" || pcode == "indexr")
            {
                postedFile.SaveAs(savepath + @"\" + pcode + "." + Extension);
                context.Response.Write(tempPath + "/" + pcode + "." + Extension);
                context.Session["imgurl1"] = tempPath + "/" + pcode + "." + Extension;
                context.Session["filename1"] = pcode + "." + Extension;
                context.Session["FileExtension1"] = (string)Extension;
                context.Session["pcode1"] = categoryID;
                context.Response.StatusCode = 200;
            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
            //context.Response.Write("Error: " + ex.Message);
        }  
    }
 
    public bool IsReusable {
        get {
            return false;
        }
    }

}