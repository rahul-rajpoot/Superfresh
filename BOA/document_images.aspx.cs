using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Drawing;
using System.Security;
using System.Configuration;
using SmartSoft.QueryStringEncryption;

public partial class BOA_document_images : System.Web.UI.Page
{
    string document_id = "0";
    DataUtility objDUT = new DataUtility();
    SqlDataReader sdr = null;
    string CryptoKey = ConfigurationManager.AppSettings["CryptoKey"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            try
            {

                if (Request.QueryString.Count > 0)
                {
                    document_id = Request.QueryString[0].ToString();
                    ViewState["document_id"] = document_id;// Encryption64.Decrypt(document_id, CryptoKey);
                }
                else
                {
                    ViewState["document_id"] = document_id;
                }
               Bind_testimonialimg();
            }
            catch
            {
                Response.Redirect("testimonial.aspx", false);
            }
           
        }
    }
    public string GenQueryString()
    {
        string QueryStringData = "00000";
        if (Request.QueryString.Count > 0)
        {
            QueryStringData = Request.QueryString[0].ToString();
        }
        else
        {
            QueryStringData = "00000";
        }
        return QueryStringData;
    }
    public void Bind_testimonialimg()
    {
        Int64 TID = Convert.ToInt64(ViewState["document_id"].ToString());
        string str = "select TID,documenturl  from document_image where TID=" + TID + " and isactive=1";
        DataTable dtt = objDUT.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {

            img_prev.Src = dtt.Rows[0]["documenturl"].ToString();
            hf_img_prev.Value = dtt.Rows[0]["TID"].ToString();
           
           
        }

    }


    protected void btn_add_ServerClick(object sender, EventArgs e)
    {
        try
        {
            string filepath = "";
            Int64 TID = Convert.ToInt64(ViewState["document_id"].ToString());

            //*****************default Image******************************//
            if (fileupload_default.PostedFile == null || fileupload_default.PostedFile.FileName == "")
            {

            }
            else
            {

                string FileExt = Path.GetExtension(fileupload_default.PostedFile.FileName);
                string filename = "A" + FileExt;
                FileExt = FileExt.ToLower();
              
                    string directorypath = Server.MapPath("~/") + "testimonialimg";
                    if (!Directory.Exists(directorypath))
                    {
                        Directory.CreateDirectory(directorypath);
                    }

                    string directorypath1 = Server.MapPath("~/testimonialimg/") + TID;
                    if (!Directory.Exists(directorypath1))
                    {
                        Directory.CreateDirectory(directorypath1);
                    }


                    filepath = "~/testimonialimg/" + TID + "/" + filename;

                    fileupload_default.PostedFile.SaveAs(Server.MapPath(filepath));

                    long imageid = Convert.ToInt64(objDUT.GetScalar("select max(imgid) from document_image"));

                    SqlParameter[] arrParam = new SqlParameter[4];
                    arrParam[0] = new SqlParameter("@TID", SqlDbType.Int);
                    arrParam[0].Value = TID;

                    arrParam[1] = new SqlParameter("@imgid", SqlDbType.VarChar,20);
                    
                    arrParam[1].Value = imageid+1;
                  
                   

                    arrParam[2] = new SqlParameter("@documentname", SqlDbType.VarChar, 100);
                    arrParam[2].Value = filename;

                    arrParam[3] = new SqlParameter("@documenturl", SqlDbType.VarChar, 200);
                    arrParam[3].Value = "../" + filepath.Replace("~/", "");

                    int intResult = objDUT.ExecuteSql(arrParam, "insert into document_image (TID,documentname,documenturl,defaultimg,isactive,isdeleted,createdon) values (@TID,@documentname,@documenturl,1,1,0,'" + DateTime.UtcNow.ToString() + "')");
                    if (intResult > 0)
                    {
                        // int intResult = objDUT.ExecuteSql("update Productimage_master set defaultimg=0  where TID= " + TID + " ;update Productimage_master set defaultimg=1  where TID= " + TID + "");
                       // Bind_testimonialimg();
                         Utility.ViewAlertMessage(this.Master.Page, "Image inserted successfully");


                    }
                
            }
            //*****************Image_B******************************//

            if (fileupload1.PostedFile == null || fileupload1.PostedFile.FileName == "")
            {

            }
            else
            {

                string FileExt = Path.GetExtension(fileupload1.PostedFile.FileName);
                string filename = "B" + FileExt;
                FileExt = FileExt.ToLower();

                string directorypath = Server.MapPath("~/") + "testimonialimg";
                if (!Directory.Exists(directorypath))
                {
                    Directory.CreateDirectory(directorypath);
                }

                string directorypath1 = Server.MapPath("~/testimonialimg/") + TID;
                if (!Directory.Exists(directorypath1))
                {
                    Directory.CreateDirectory(directorypath1);
                }


                filepath = "~/testimonialimg/" + TID + "/" + filename;

                fileupload1.PostedFile.SaveAs(Server.MapPath(filepath));

                long imageid = Convert.ToInt64(objDUT.GetScalar("select max(imgid) from document_image"));

                SqlParameter[] arrParam = new SqlParameter[4];
                arrParam[0] = new SqlParameter("@TID", SqlDbType.Int);
                arrParam[0].Value = TID;

                arrParam[1] = new SqlParameter("@imgid", SqlDbType.VarChar, 20);

                arrParam[1].Value = imageid + 2;



                arrParam[2] = new SqlParameter("@documentname", SqlDbType.VarChar, 100);
                arrParam[2].Value = filename;

                arrParam[3] = new SqlParameter("@documenturl", SqlDbType.VarChar, 200);
                arrParam[3].Value = "../" + filepath.Replace("~/", "");

                int intResult = objDUT.ExecuteSql(arrParam, "insert into document_image (TID,documentname,documenturl,defaultimg,isactive,isdeleted,createdon) values (@TID,@documentname,@documenturl,1,1,0,'" + DateTime.UtcNow.ToString() + "')");
                if (intResult > 0)
                {
                    // int intResult = objDUT.ExecuteSql("update Productimage_master set defaultimg=0  where TID= " + TID + " ;update Productimage_master set defaultimg=1  where TID= " + TID + "");
                    // Bind_testimonialimg();
                    Utility.ViewAlertMessage(this.Master.Page, "Image inserted successfully");


                }

            }


            //*****************Image_C******************************//

            if (fileupload2.PostedFile == null || fileupload2.PostedFile.FileName == "")
            {

            }
            else
            {

                string FileExt = Path.GetExtension(fileupload2.PostedFile.FileName);
                string filename = "C" + FileExt;
                FileExt = FileExt.ToLower();

                string directorypath = Server.MapPath("~/") + "testimonialimg";
                if (!Directory.Exists(directorypath))
                {
                    Directory.CreateDirectory(directorypath);
                }

                string directorypath1 = Server.MapPath("~/testimonialimg/") + TID;
                if (!Directory.Exists(directorypath1))
                {
                    Directory.CreateDirectory(directorypath1);
                }


                filepath = "~/testimonialimg/" + TID + "/" + filename;

                fileupload2.PostedFile.SaveAs(Server.MapPath(filepath));

                long imageid = Convert.ToInt64(objDUT.GetScalar("select max(imgid) from document_image"));

                SqlParameter[] arrParam = new SqlParameter[4];
                arrParam[0] = new SqlParameter("@TID", SqlDbType.Int);
                arrParam[0].Value = TID;

                arrParam[1] = new SqlParameter("@imgid", SqlDbType.VarChar, 20);

                arrParam[1].Value = imageid + 3;



                arrParam[2] = new SqlParameter("@documentname", SqlDbType.VarChar, 100);
                arrParam[2].Value = filename;

                arrParam[3] = new SqlParameter("@documenturl", SqlDbType.VarChar, 200);
                arrParam[3].Value = "../" + filepath.Replace("~/", "");

                int intResult = objDUT.ExecuteSql(arrParam, "insert into document_image (TID,documentname,documenturl,defaultimg,isactive,isdeleted,createdon) values (@TID,@documentname,@documenturl,1,1,0,'" + DateTime.UtcNow.ToString() + "')");
                if (intResult > 0)
                {
                    // int intResult = objDUT.ExecuteSql("update Productimage_master set defaultimg=0  where TID= " + TID + " ;update Productimage_master set defaultimg=1  where TID= " + TID + "");
                    // Bind_testimonialimg();
                    Utility.ViewAlertMessage(this.Master.Page, "Image inserted successfully");


                }

            }

            //*****************Image_D******************************//

            if (fileupload3.PostedFile == null || fileupload3.PostedFile.FileName == "")
            {

            }
            else
            {

                string FileExt = Path.GetExtension(fileupload3.PostedFile.FileName);
                string filename = "D" + FileExt;
                FileExt = FileExt.ToLower();

                string directorypath = Server.MapPath("~/") + "testimonialimg";
                if (!Directory.Exists(directorypath))
                {
                    Directory.CreateDirectory(directorypath);
                }

                string directorypath1 = Server.MapPath("~/testimonialimg/") + TID;
                if (!Directory.Exists(directorypath1))
                {
                    Directory.CreateDirectory(directorypath1);
                }


                filepath = "~/testimonialimg/" + TID + "/" + filename;

                fileupload3.PostedFile.SaveAs(Server.MapPath(filepath));

                long imageid = Convert.ToInt64(objDUT.GetScalar("select max(imgid) from document_image"));

                SqlParameter[] arrParam = new SqlParameter[4];
                arrParam[0] = new SqlParameter("@TID", SqlDbType.Int);
                arrParam[0].Value = TID;

                arrParam[1] = new SqlParameter("@imgid", SqlDbType.VarChar, 20);

                arrParam[1].Value = imageid + 4;



                arrParam[2] = new SqlParameter("@documentname", SqlDbType.VarChar, 100);
                arrParam[2].Value = filename;

                arrParam[3] = new SqlParameter("@documenturl", SqlDbType.VarChar, 200);
                arrParam[3].Value = "../" + filepath.Replace("~/", "");

                int intResult = objDUT.ExecuteSql(arrParam, "insert into document_image (TID,documentname,documenturl,defaultimg,isactive,isdeleted,createdon) values (@TID,@documentname,@documenturl,1,1,0,'" + DateTime.UtcNow.ToString() + "')");
                if (intResult > 0)
                {
                    // int intResult = objDUT.ExecuteSql("update Productimage_master set defaultimg=0  where TID= " + TID + " ;update Productimage_master set defaultimg=1  where TID= " + TID + "");
                    // Bind_testimonialimg();
                    Utility.ViewAlertMessage(this.Master.Page, "Image inserted successfully");


                }

            }

           

    }
        catch(Exception ex)
        {
            Response.Write(ex.ToString());
           // Response.Redirect("Productlist.aspx", false);
        }
    }

    protected void Save_Product_Images(object sender, EventArgs e)
    {
        try
        {
            string filepath = "";
            Int64 TID = Convert.ToInt64(ViewState["document_id"].ToString());

            //*****************default Image******************************//
            if (fileupload_default.PostedFile == null || fileupload_default.PostedFile.FileName == "")
            {

            }
            else
            {

                string FileExt = Path.GetExtension(fileupload_default.PostedFile.FileName);
                string filename = "A" + FileExt;
                FileExt = FileExt.ToLower();

                string directorypath = Server.MapPath("~/") + "testimonialimg";
                if (!Directory.Exists(directorypath))
                {
                    Directory.CreateDirectory(directorypath);
                }

                string directorypath1 = Server.MapPath("~/testimonialimg/") + TID;
                if (!Directory.Exists(directorypath1))
                {
                    Directory.CreateDirectory(directorypath1);
                }


                filepath = "~/testimonialimg/" + TID + "/" + filename;

                fileupload_default.PostedFile.SaveAs(Server.MapPath(filepath));

                long imageid = Convert.ToInt64(objDUT.GetScalar("select imgid from document_image where TID=" + TID + " and defaultimg=1 and isactive=1 "));

                SqlParameter[] arrParam = new SqlParameter[4];
                arrParam[0] = new SqlParameter("@TID", SqlDbType.Int);
                arrParam[0].Value = TID;

                arrParam[1] = new SqlParameter("@imgid", SqlDbType.VarChar, 20);
                arrParam[1].Value = imageid;


                arrParam[2] = new SqlParameter("@documentname", SqlDbType.VarChar, 100);
                arrParam[2].Value = filename;

                arrParam[3] = new SqlParameter("@documenturl", SqlDbType.VarChar, 200);
                arrParam[3].Value = "../" + filepath.Replace("~/", "");

                int intResult = objDUT.ExecuteSql(arrParam, "update document_image set documentname=@documentname, documenturl=@documenturl where TID=" + TID + " and imgid=@imgid");
                Utility.ViewAlertMessage(this.Master.Page, "Image updated successfully");
                if (intResult > 0)
                {
                    // int intResult = objDUT.ExecuteSql("update Productimage_master set defaultimg=0  where TID= " + TID + " ;update Productimage_master set defaultimg=1  where TID= " + TID + "");
                    Bind_testimonialimg();
                    Utility.ViewAlertMessage(this.Master.Page, "Image updated successfully");


                }

            }

            //*****************Image_B******************************//

            if (fileupload1.PostedFile == null || fileupload1.PostedFile.FileName == "")
            {

            }
            else
            {

                string FileExt = Path.GetExtension(fileupload1.PostedFile.FileName);
                string filename = "B" + FileExt;
                FileExt = FileExt.ToLower();

                string directorypath = Server.MapPath("~/") + "testimonialimg";
                if (!Directory.Exists(directorypath))
                {
                    Directory.CreateDirectory(directorypath);
                }

                string directorypath1 = Server.MapPath("~/testimonialimg/") + TID;
                if (!Directory.Exists(directorypath1))
                {
                    Directory.CreateDirectory(directorypath1);
                }


                filepath = "~/testimonialimg/" + TID + "/" + filename;

                fileupload1.PostedFile.SaveAs(Server.MapPath(filepath));

                long imageid = Convert.ToInt64(objDUT.GetScalar("select imgid from document_image where TID=" + TID + " and defaultimg=1 and isactive=1 "));

                SqlParameter[] arrParam = new SqlParameter[4];
                arrParam[0] = new SqlParameter("@TID", SqlDbType.Int);
                arrParam[0].Value = TID;

                arrParam[1] = new SqlParameter("@imgid", SqlDbType.VarChar, 20);
                arrParam[1].Value = imageid+1;


                arrParam[2] = new SqlParameter("@documentname", SqlDbType.VarChar, 100);
                arrParam[2].Value = filename;

                arrParam[3] = new SqlParameter("@documenturl", SqlDbType.VarChar, 200);
                arrParam[3].Value = "../" + filepath.Replace("~/", "");

                int intResult = objDUT.ExecuteSql(arrParam, "update document_image set documentname=@documentname, documenturl=@documenturl where TID=" + TID + " and imgid=@imgid");
                Utility.ViewAlertMessage(this.Master.Page, "Image updated successfully");
                if (intResult > 0)
                {
                    // int intResult = objDUT.ExecuteSql("update Productimage_master set defaultimg=0  where TID= " + TID + " ;update Productimage_master set defaultimg=1  where TID= " + TID + "");
                    Bind_testimonialimg();
                    Utility.ViewAlertMessage(this.Master.Page, "Image updated successfully");


                }

            }

            //*****************Image_C******************************//

            if (fileupload2.PostedFile == null || fileupload2.PostedFile.FileName == "")
            {

            }
            else
            {

                string FileExt = Path.GetExtension(fileupload2.PostedFile.FileName);
                string filename = "C" + FileExt;
                FileExt = FileExt.ToLower();

                string directorypath = Server.MapPath("~/") + "testimonialimg";
                if (!Directory.Exists(directorypath))
                {
                    Directory.CreateDirectory(directorypath);
                }

                string directorypath1 = Server.MapPath("~/testimonialimg/") + TID;
                if (!Directory.Exists(directorypath1))
                {
                    Directory.CreateDirectory(directorypath1);
                }


                filepath = "~/testimonialimg/" + TID + "/" + filename;

                fileupload2.PostedFile.SaveAs(Server.MapPath(filepath));

                long imageid = Convert.ToInt64(objDUT.GetScalar("select imgid from document_image where TID=" + TID + " and defaultimg=1 and isactive=1 "));

                SqlParameter[] arrParam = new SqlParameter[4];
                arrParam[0] = new SqlParameter("@TID", SqlDbType.Int);
                arrParam[0].Value = TID;

                arrParam[1] = new SqlParameter("@imgid", SqlDbType.VarChar, 20);
                arrParam[1].Value = imageid+2;


                arrParam[2] = new SqlParameter("@documentname", SqlDbType.VarChar, 100);
                arrParam[2].Value = filename;

                arrParam[3] = new SqlParameter("@documenturl", SqlDbType.VarChar, 200);
                arrParam[3].Value = "../" + filepath.Replace("~/", "");

                int intResult = objDUT.ExecuteSql(arrParam, "update document_image set documentname=@documentname, documenturl=@documenturl where TID=" + TID + " and imgid=@imgid");
                Utility.ViewAlertMessage(this.Master.Page, "Image updated successfully");
                if (intResult > 0)
                {
                    // int intResult = objDUT.ExecuteSql("update Productimage_master set defaultimg=0  where TID= " + TID + " ;update Productimage_master set defaultimg=1  where TID= " + TID + "");
                    Bind_testimonialimg();
                    Utility.ViewAlertMessage(this.Master.Page, "Image updated successfully");


                }

            }


            //*****************Image_D******************************//

            if (fileupload3.PostedFile == null || fileupload3.PostedFile.FileName == "")
            {

            }
            else
            {

                string FileExt = Path.GetExtension(fileupload3.PostedFile.FileName);
                string filename = "D" + FileExt;
                FileExt = FileExt.ToLower();

                string directorypath = Server.MapPath("~/") + "testimonialimg";
                if (!Directory.Exists(directorypath))
                {
                    Directory.CreateDirectory(directorypath);
                }

                string directorypath1 = Server.MapPath("~/testimonialimg/") + TID;
                if (!Directory.Exists(directorypath1))
                {
                    Directory.CreateDirectory(directorypath1);
                }


                filepath = "~/testimonialimg/" + TID + "/" + filename;

                fileupload3.PostedFile.SaveAs(Server.MapPath(filepath));

                long imageid = Convert.ToInt64(objDUT.GetScalar("select imgid from document_image where TID=" + TID + " and defaultimg=1 and isactive=1 "));

                SqlParameter[] arrParam = new SqlParameter[4];
                arrParam[0] = new SqlParameter("@TID", SqlDbType.Int);
                arrParam[0].Value = TID;

                arrParam[1] = new SqlParameter("@imgid", SqlDbType.VarChar, 20);
                arrParam[1].Value = imageid + 3;


                arrParam[2] = new SqlParameter("@documentname", SqlDbType.VarChar, 100);
                arrParam[2].Value = filename;

                arrParam[3] = new SqlParameter("@documenturl", SqlDbType.VarChar, 200);
                arrParam[3].Value = "../" + filepath.Replace("~/", "");

                int intResult = objDUT.ExecuteSql(arrParam, "update document_image set documentname=@documentname, documenturl=@documenturl where TID=" + TID + " and imgid=@imgid");
                Utility.ViewAlertMessage(this.Master.Page, "Image updated successfully");
                if (intResult > 0)
                {
                    // int intResult = objDUT.ExecuteSql("update Productimage_master set defaultimg=0  where TID= " + TID + " ;update Productimage_master set defaultimg=1  where TID= " + TID + "");
                    Bind_testimonialimg();
                    Utility.ViewAlertMessage(this.Master.Page, "Image updated successfully");


                }

            }


        }
        catch (Exception ex)
        {
            Response.Write(ex.ToString());
            // Response.Redirect("Productlist.aspx", false);
        }
    }
}