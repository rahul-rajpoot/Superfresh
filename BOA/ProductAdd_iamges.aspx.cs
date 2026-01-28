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

public partial class BOA_Brand : System.Web.UI.Page
{
    string product_id = "0";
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
                    product_id = Request.QueryString[0].ToString();
                    ViewState["product_id"] = product_id;// Encryption64.Decrypt(product_id, CryptoKey);
                }
                else
                {
                    ViewState["product_id"] = product_id;
                }
               Bind_productimages();
            }
            catch
            {
                Response.Redirect("saveproduct.aspx", false);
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
    public void Bind_productimages()
    {
        Int64 pid = Convert.ToInt64(ViewState["product_id"].ToString());
        string str = "select imgurl ,imgid  from productimage_master where pid=" + pid + " and isactive=1";
        DataTable dtt = objDUT.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {


            img_prev.Src = dtt.Rows[0]["imgurl"].ToString();
            hf_img_prev.Value = dtt.Rows[0]["imgid"].ToString();
           
        }

    }

    protected void Save_Product_Images(object sender, EventArgs e)
    {
        try
        {
            string filepath = "";
            Int64 pid = Convert.ToInt64(ViewState["product_id"].ToString());

            //*****************default Image******************************//
            if (fileupload_default.PostedFile == null || fileupload_default.PostedFile.FileName == "")
            {

            }
            else
            {

                string FileExt = Path.GetExtension(fileupload_default.PostedFile.FileName);
                string filename = "A" + FileExt;
                FileExt = FileExt.ToLower();

                string directorypath = Server.MapPath("~/") + "ProductImages";
                if (!Directory.Exists(directorypath))
                {
                    Directory.CreateDirectory(directorypath);
                }

                string directorypath1 = Server.MapPath("~/ProductImages/") + pid;
                if (!Directory.Exists(directorypath1))
                {
                    Directory.CreateDirectory(directorypath1);
                }


                filepath = "~/ProductImages/" + pid + "/" + filename;

                fileupload_default.PostedFile.SaveAs(Server.MapPath(filepath));

                long imageid = Convert.ToInt64(objDUT.GetScalar("select imgid from productimage_master where pid="+pid+" and defaultimg=1 and isactive=1 "));

                SqlParameter[] arrParam = new SqlParameter[4];
                arrParam[0] = new SqlParameter("@pid", SqlDbType.Int);
                arrParam[0].Value = pid;

                arrParam[1] = new SqlParameter("@imgid", SqlDbType.VarChar, 20);
                arrParam[1].Value = imageid;


                arrParam[2] = new SqlParameter("@imagename", SqlDbType.VarChar, 100);
                arrParam[2].Value = filename;

                arrParam[3] = new SqlParameter("@url", SqlDbType.VarChar, 200);
                arrParam[3].Value = "../" + filepath.Replace("~/", "");

                int intResult = objDUT.ExecuteSql(arrParam, "update Productimage_master set imgname=@imagename, imgurl=@url where pid=" + pid + " and imgid=@imgid");
                Utility.ViewAlertMessage(this.Master.Page, "Image updated successfully");
                if (intResult > 0)
                {
                    // int intResult = objDUT.ExecuteSql("update Productimage_master set defaultimg=0  where pid= " + pid + " ;update Productimage_master set defaultimg=1  where pid= " + pid + "");
                    Bind_productimages();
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