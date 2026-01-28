using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI.HtmlControls;
using System.IO;
public partial class BOA_Manageproduct : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        url = Request.Url.ToString();

        if (Session["User"] == null)
        {
            Response.Redirect("~/BOA/Login.aspx?redirectUrl=" + url);
        }

    }
    /*
    protected void btSubmit_ServerClick(object sender, EventArgs e)
    {
        //string FileUpload1 = Request["FileUpload1"].ToString();
        if (FileUpload3.PostedFile != null && FileUpload3.PostedFile.FileName != "")
        {
            int size = FileUpload3.PostedFile.ContentLength;
            if (size <= 5242880)
            {
                string[] validfiletypes = { "pdf", "jpg", "png", "jpeg" };
                string ext = System.IO.Path.GetExtension(FileUpload3.PostedFile.FileName);
                bool isvalidfile = false;
                for (int i = 0; i < validfiletypes.Length; i++)
                {
                    if (ext == "." + validfiletypes[i])
                    {
                        isvalidfile = true;
                        break;
                    }
                }
                if (isvalidfile == false)
                {
                    //lblMessage.Text = "Invalid File uploaded by you!!";
                    //return;
                }
            }
        }
        else
        {
            //lblMessage.Text = "Invalid File uploaded by you!!";
            //return;
        }
        if (FileUpload3.HasFile)
        {
            
            if (FileUpload3.PostedFile != null && FileUpload3.PostedFile.FileName != "")
            {
                string fileName = Path.GetFileName(FileUpload3.PostedFile.FileName);
                string ext = System.IO.Path.GetExtension(FileUpload3.PostedFile.FileName);
                string str = Path.GetExtension(FileUpload3.PostedFile.FileName);
                string folder1 = Server.MapPath("~/CompanyImages/");
                string filename1 = ViewState["catalogid"] + "" + ext + "";
                string NotesUrl1 = "CompanyImages/" + filename1 + "";
                if (Directory.Exists(folder1))
                {

                }
                else
                {
                    Directory.CreateDirectory(folder1);
                }
                FileUpload3.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
                int intResult = objDUT.ExecuteSql("Update catalog Set catalogimage='../" + NotesUrl1 + "' where catalogname='" + Request.Form[Ddl_Category.UniqueID.Trim()] + "'");
                if (intResult > 0)
                {

                }
            }
        }
    }  */




    
}

