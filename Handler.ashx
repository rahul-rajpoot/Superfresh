<%@ WebHandler Language="C#" Class="Handler" %>

using System;
using System.Web;
using System.IO;

public class Handler : IHttpHandler {
    DataUtility dutobj = new DataUtility();
    public void ProcessRequest(HttpContext context)
    {
        if (context.Request.Files.Count > 0)
        {
            HttpFileCollection files = context.Request.Files;
            for (int i = 0; i < files.Count; i++)
            {
                HttpPostedFile file = files[i];
                string fname;
                if (HttpContext.Current.Request.Browser.Browser.ToUpper() == "IE" || HttpContext.Current.Request.Browser.Browser.ToUpper() == "INTERNETEXPLORER")
                {
                    string[] testfiles = file.FileName.Split(new char[] { '\\' });
                    fname = testfiles[testfiles.Length - 1];
                }
                else
                {
                    fname = file.FileName;
                }
                //fname = Path.Combine(context.Server.MapPath("~/uploads/"), fname);
                //file.SaveAs(fname);
                string catalogid = dutobj.GetScalar("select max(catalogid) from catalog").ToString();

                long size = fname.Length;
                 if (size <= 5242880)
                 {
                     string ext = System.IO.Path.GetExtension(fname);
                     string str = Path.GetExtension(fname);
                     string folder1 = context.Server.MapPath("~/CompanyImages/");
                     string filename1 = catalogid + "" + ext + "";
                     string NotesUrl1 = "CompanyImages/" + filename1 + "";
                     if (Directory.Exists(folder1))
                     {

                     }
                     else
                     {
                         Directory.CreateDirectory(folder1);
                     }

                     file.SaveAs(Path.Combine(folder1, filename1).ToString());
                     int intResult = dutobj.ExecuteSql("Update catalog Set catalogimage='../" + NotesUrl1 + "' where catalogid='" + catalogid + "'");
                     if (intResult > 0)
                     {

                     }
                 }
            }
        }
        context.Response.ContentType = "text/plain";
        context.Response.Write("File Uploaded Successfully!");
    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}