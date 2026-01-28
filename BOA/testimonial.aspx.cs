using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;
public partial class BOA_Testimonial : System.Web.UI.Page
{
    DataTable dtt = null;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string name = string.Empty;
    long imageid;
    long imagremove;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            topRow();
            DataUtility objDut = new DataUtility();
            DataTable countrydt = new DataTable();
            string strcountry = objDUT.GetScalar("select default_value from Company_Settings  where comid = 24").ToString();
            string Isdmobcode = objDUT.GetScalar("select  ('+'+ISDCode) as ISDCODE1  from country Where Countryname='" + strcountry + "'").ToString();
            txtmobilecode.Text = Isdmobcode;
            //string strcountry = "select cid,CountryName,('+'+ISDCode) as ISDCODE1, ISDCode  from country Where cactive=1 and isdCode<>'' order by countryName";
            //countrydt = objDut.GetDataTable(strcountry);
            //txtmobilecode.DataTextField = "ISDCODE1";
            //txtmobilecode.DataValueField = "ISDCODE";
            //txtmobilecode.DataSource = countrydt;
            //txtmobilecode.DataBind();
            ////txtmobilecode.Items.Insert(0, new ListItem("+63"));
            //txtmobilecode.SelectedValue = "234"; 
        }
    }

    protected void topRow()
    {
        lblTotalAmount.Text = string.Format("{0:f}", objDUT.GetScalar("select isnull(sum(TotalAmount),0) from product_order where status=1 "));
        lblTotalAmount.Text = lblTotalAmount._ConvertCurrency();
        lblAmountDistributed.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(Sum(Credit),0) from Member_Account where trStatus=1")));
    }
    protected void button1_Click(object sender, EventArgs e)
    {
        long imagremove = Convert.ToInt64(objDUT.ExecuteSql("truncate table testimonialimg "));

        if (FileUpload1.PostedFile != null && FileUpload1.PostedFile.FileName != "")
        {
            int size = FileUpload1.PostedFile.ContentLength;
            if (size <= 5242880)
            {
                string[] validfiletypes = { "pdf", "jpg", "png" };
                string ext = System.IO.Path.GetExtension(FileUpload1.PostedFile.FileName);
                bool isvalidfile = true;
                for (int i = 0; i < validfiletypes.Length; i++)
                {
                    if (ext == "." + validfiletypes[i])
                    {
                        isvalidfile = false;
                        break;
                    }

                }
                if (isvalidfile)
                {
                    lblMessage.Text = "Invalid File uploaded by you!!";
                    lblMessage.CssClass = "alert-danger";
                    return;

                }
            }


        }
        else
        {
            lblMessage.Text = "Invalid File uploaded by you!!";
            lblMessage.CssClass = "alert-danger";
            return;
        }
        if (FileUpload1.HasFile)
        {

            if (FileUpload1.PostedFile != null && FileUpload1.PostedFile.FileName != "")
            {
                string fileName = Path.GetFileName(FileUpload1.PostedFile.FileName);
                string ext = System.IO.Path.GetExtension(FileUpload1.PostedFile.FileName);
                string str = Path.GetExtension(FileUpload1.PostedFile.FileName);
                string folder1 = Server.MapPath("~/testimonialimg/");
                string filename1 = "" + ext + "";
                string NotesUrl1 = "testimonialimg/" + fileName + "";


                long imageid = Convert.ToInt64(objDUT.GetScalar("select max(TID) from testimonial"));

                SqlParameter[] arrParam = new SqlParameter[2];

                arrParam[0] = new SqlParameter("@imgurlid", SqlDbType.BigInt);
                arrParam[0].Value = imageid + 1;


                arrParam[1] = new SqlParameter("@images", SqlDbType.VarChar, 250);
                if (FileUpload1.HasFile)
                {
                    arrParam[1].Value = NotesUrl1;
                    FileUpload1.PostedFile.SaveAs(Path.Combine(folder1, fileName).ToString());
                }
                else
                {
                    arrParam[1].Value = "";
                }


                int intResult = objDUT.ExecuteSql(arrParam, "insert into testimonialimg (imgurlid,imgurl) values(@imgurlid,@images)");
                if (intResult > 0)
                {
                    lblMessage.Text = "Profile Picture Uploaded Successfully.";

                    lblMessage.CssClass = "alert alert-success";
                }
                profile_long_Image.ImageUrl = @"~/testimonialimg/" + "" + fileName;

            }

        }


    }

    protected void button2_Click(object sender, EventArgs e)
    {

        long imagremove = Convert.ToInt64(objDUT.ExecuteSql("truncate table testimonialimg "));

        if (FileUpload2.PostedFile != null && FileUpload2.PostedFile.FileName != "")
        {
            int size = FileUpload2.PostedFile.ContentLength;
            if (size <= 5242880)
            {
                string[] validfiletypes = { "pdf", "jpg", "png" };
                string ext = System.IO.Path.GetExtension(FileUpload2.PostedFile.FileName);
                bool isvalidfile = true;
                for (int i = 0; i < validfiletypes.Length; i++)
                {
                    if (ext == "." + validfiletypes[i])
                    {
                        isvalidfile = false;
                        break;
                    }

                }
                if (isvalidfile)
                {
                    lblMessage.Text = "Invalid File uploaded by you!!";
                    lblMessage.CssClass = "alert-danger";
                    return;

                }
            }


        }
        else
        {
            lblMessage.Text = "Invalid File uploaded by you!!";
            lblMessage.CssClass = "alert-danger";
            return;
        }
        if (FileUpload2.HasFile)
        {

            if (FileUpload2.PostedFile != null && FileUpload2.PostedFile.FileName != "")
            {
                string fileName = Path.GetFileName(FileUpload2.PostedFile.FileName);
                string ext = System.IO.Path.GetExtension(FileUpload2.PostedFile.FileName);
                string str = Path.GetExtension(FileUpload2.PostedFile.FileName);
                string folder1 = Server.MapPath("~/testimonialimg/");
                string filename1 = "" + ext + "";
                string NotesUrl1 = "testimonialimg/" + fileName + "";


                long imageid = Convert.ToInt64(objDUT.GetScalar("select max(TID) from testimonial"));

                SqlParameter[] arrParam = new SqlParameter[2];

                arrParam[0] = new SqlParameter("@imgurlid", SqlDbType.BigInt);
                arrParam[0].Value = imageid + 1;


                arrParam[1] = new SqlParameter("@documenturl", SqlDbType.VarChar, 250);
                if (FileUpload2.HasFile)
                {
                    arrParam[1].Value = NotesUrl1;
                    FileUpload2.PostedFile.SaveAs(Path.Combine(folder1, fileName).ToString());
                }
                else
                {
                    arrParam[1].Value = "";
                }


                int intResult = objDUT.ExecuteSql(arrParam, "insert into testimonialimg (imgurlid,documenturl) values(@imgurlid,@documenturl)");
                if (intResult > 0)
                {
                    lblMessage.Text = "documents Uploaded Successfully.";

                    lblMessage.CssClass = "alert alert-success";
                }
                profile_long_Image.ImageUrl = @"~/testimonialimg/" + "" + fileName;

            }

        }


    }
}