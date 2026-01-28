using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;

public partial class UploadEngine : System.Web.UI.Page
{
    #region Web Methods
    protected void Page_Load(object sender, EventArgs e)
    {
        if (this.IsPostBack)
        {
            UploadDetail Upload = (UploadDetail)this.Session["UploadDetail"];
            //Let the webservie know that we are not yet ready
            Upload.IsReady = false;
            if (this.fileUpload.PostedFile != null && this.fileUpload.PostedFile.ContentLength > 0)
            {

                //START : Saving File in Database
                SaveFile saveFileInDB = new SaveFile();
                saveFileInDB.FileName = this.fileUpload.PostedFile.FileName;
                saveFileInDB.FileExtension = Path.GetExtension(this.fileUpload.PostedFile.FileName);
                saveFileInDB.FileContent = this.fileUpload.FileBytes;
                saveFileInDB.regno = Session["MaxReg"].ToString();
                saveFileInDB.side = "Member";
                saveFileInDB.size = this.fileUpload.PostedFile.ContentLength.ToString();

                 //   File Name Change Begin
                string fname = Path.GetFileNameWithoutExtension(fileUpload.FileName);
                string ext = Path.GetExtension(fileUpload.FileName);
                string change_filename = DateTime.Now.ToString("dd-MM-yyyy-hh-mm-ss") + "(" + fname + ")" + ext;
                // End File Name Change
                saveFileInDB.url = @"Attachments/" + change_filename;
                Result Result = saveFileInDB.SaveFileInDB();
                if (Result.IsError == false)
                {
                    //File Save in Database Successfully!
                }
                else
                {
                    //Error in Saving File in Database!
                    //Error: Result.ErrorMessage
                    //InnerException: Result.InnerException
                    //StackTrace: Result.StackTrace
                }
                //END : Saving File in Database



                //build the local path where upload all the files
                string path = this.Server.MapPath(@"Uploads");
                string fileName = Path.GetFileName(this.fileUpload.PostedFile.FileName);

                //Build the strucutre and stuff it into session
                Upload.ContentLength = this.fileUpload.PostedFile.ContentLength;
                Upload.FileName = fileName;
                Upload.UploadedLength = 0;
               
                //Let the polling process know that we are done initializing ...
                Upload.IsReady = true;

                //set the buffer size to something larger.
                //the smaller the buffer the longer it will take to download, 
                //but the more precise your progress bar will be.
                int bufferSize = 1;
                byte[] buffer = new byte[bufferSize];

                
                //Writing the byte to disk
                using (FileStream fs = new FileStream(Path.Combine(path, fileName), FileMode.Create))
                {
                    //Aslong was we haven't written everything ...
                    while (Upload.UploadedLength < Upload.ContentLength)
                    {
                        //Fill the buffer from the input stream
                        int bytes = this.fileUpload.PostedFile.InputStream.Read(buffer, 0, bufferSize);
                        //Writing the bytes to the file stream
                        fs.Write(buffer, 0, bytes);
                        //Update the number the webservice is polling on to the session
                        Upload.UploadedLength += bytes;
                    }
                }

             //   string fname = Path.GetFileNameWithoutExtension(fileUpload.FileName);
               // string ext = Path.GetExtension(fileUpload.FileName);
                byte[] myfile = new byte[fileUpload.PostedFile.ContentLength];
                HttpPostedFile file = fileUpload.PostedFile;
                file.InputStream.Read(myfile, 0, (int)fileUpload.PostedFile.ContentLength);
                string s = DateTime.Now.ToString("dd-MM-yyyy-hh-mm-ss") + "(" + fname + ")" + ext;
                fileUpload.SaveAs(Path.Combine(Server.MapPath(@"~\Attachments\"), change_filename).ToString());
                 


                //Call parent page know we have processed the uplaod
                const string js = "window.parent.onComplete(1,'File uploaded successfully.','{0}','{1} of {2} Bytes');";
                ScriptManager.RegisterStartupScript(this, typeof(UploadEngine), "progress", string.Format(js, fileName, Upload.UploadedLength, Upload.ContentLength), true);
            }
            else
            {
                //Call parent page know we have processed the uplaod
                const string js = "window.parent.onComplete(4, 'There was a problem with the file.','','0 of 0 Bytes');";
                ScriptManager.RegisterStartupScript(this, typeof(UploadEngine), "progress", js, true);
            }
            //Let webservie know that we are not yet ready
            Upload.IsReady = false;
        }
    }
    #endregion
}
