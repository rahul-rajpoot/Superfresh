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

public partial class BOA_Gallery : System.Web.UI.Page
{
    DataTable dtt = null;
    DataUtility objdut = new DataUtility();
    Utility obDut = new Utility();
    long imageid;
    DataUtility objDUT = new DataUtility();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            getcategory(0);
            topRow();

        }
    }
    protected void topRow()
    {
        lblTotalAmount.Text = string.Format("{0:f}", objDUT.GetScalar("select isnull(sum(TotalAmount),0) from product_order where status=1 "));
        lblTotalAmount.Text = lblTotalAmount._ConvertCurrency();
        lblAmountDistributed.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(Sum(Credit),0) from Member_Account where trStatus=1")));
    }
    public void getcategory(int Display)
    {
        DataUtility objDut = new DataUtility();
        DataTable categorydt = new DataTable();
        string strcategory = "Select * from categoryname Where activeflag=1 and Display in (" + Display + ",0) order by createdcategory";
        categorydt = objDut.GetDataTable(strcategory);
        ddlcategory.DataTextField = "createdcategory";
        ddlcategory.DataValueField = "CID";
        ddlcategory.DataSource = categorydt;
        ddlcategory.DataBind();
        ddlcategory.Items.Insert(0, new ListItem("--Select category--", "0"));

    }


    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('/');
        return Convert.ToDateTime(str1[0] + "/" + str1[1] + "/" + str1[2].ToString());
    }
    protected void btn_ServerClick(object sender, System.EventArgs e)
    {
        if (Session["PreRegNo"] != null)
        {
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@gtpay_cust_id", SqlDbType.VarChar, 200);
            param[0].Value = Session["PreRegNo"].ToString();
            param[1] = new SqlParameter("@gtpay_tranx_curr", SqlDbType.VarChar, 200);
            param[1].Value = "566";
            param[2] = new SqlParameter("@gtpay_tranx_amt", SqlDbType.Money);
            param[2].Value = Convert.ToDecimal(ViewState["payableamount"]) * 100;
            param[3] = new SqlParameter("@strResult", SqlDbType.VarChar, 200);
            param[3].Direction = ParameterDirection.Output;
            string Transid = objdut.ExecuteSqlSPS(param, "SaveGTpay");
            if (Transid != "Error")
            {
                Session["TransID"] = Transid.ToString();
                //Response.Redirect("GTPayment/payinit.aspx?data=SDFASD76876868743KJKLJKLJKKLJ98989898KLJKLJKLJKL9890890KJKLJK9809890KJK");
                Response.Redirect("");
            }
        }
    }


    protected void RadioButton1_CheckedChanged(object sender, System.EventArgs e)
    {
        if (RadioButton1.Checked == true)
        {
            tblwallet.Visible = true;
            // tblevoucher.Visible = false;
            tblinsert.Visible = false;
            
            //btnevoucher.Visible = false;
        }

    }








    protected void button2_Click(object sender, System.EventArgs e)
    {
        if (FileUpload1.PostedFile != null && FileUpload1.PostedFile.FileName != "")
        {
            //    int size = FileUpload1.PostedFile.ContentLength;
            //    if (size <= 5242880)
            //    {
            //        string[] validfiletypes = { "pdf", "jpg", "png" };
            //        string ext = System.IO.Path.GetExtension(FileUpload1.PostedFile.FileName);
            //        bool isvalidfile = true;
            //        for (int i = 0; i < validfiletypes.Length; i++)
            //        {
            //            if (ext == "." + validfiletypes[i])
            //            {
            //                isvalidfile = false;
            //                break;
            //            }

            //        }
            //        if (isvalidfile)
            //        {
            //            lblMessage.Text = "Invalid File uploaded by you!!";
            //            lblMessage.CssClass = "alert-danger";
            //            return;

            //        }
            //    }


            //}
            //else
            //{
            //    lblMessage.Text = "Invalid File uploaded by you!!";
            //    lblMessage.CssClass = "alert-danger";
            //    return;
            //}
            if (FileUpload1.HasFile)
            {

                if (FileUpload1.PostedFile != null && FileUpload1.PostedFile.FileName != "")
                {
                    string fileName = Path.GetFileName(FileUpload1.PostedFile.FileName);
                    string ext = System.IO.Path.GetExtension(FileUpload1.PostedFile.FileName);
                    string str = Path.GetExtension(FileUpload1.PostedFile.FileName);
                    string folder1 = Server.MapPath("~/galleryimg/");
                    string filename1 = "" + ext + "";
                    string NotesUrl1 = "galleryimg/" + fileName + "";

                    long imageid = Convert.ToInt64(objdut.GetScalar("select max(GID) from gallery"));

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


                    int intResult = objdut.ExecuteSql(arrParam, "insert into galleryimg (imgurlid,imgurl) values(@imgurlid,@images)");
                    if (intResult > 0)
                    {
                        lblMessage.Text = "Profile Picture Uploaded Successfully.";

                        lblMessage.CssClass = "alert alert-success";
                    }
                    //profile_long_Image.ImageUrl = @"~/galleryimg/" + "" + fileName;

                }

            }
        }

    }



    protected void RadioButton2_SelectedIndexChanged(object sender, System.EventArgs e)
    {
        if (RadioButton2.SelectedValue == "1")
        {
            getcategory(1);
            tblinsert.Visible = true;
            tblimg.Visible = false;
            tblurl.Visible = true;
            tblwallet.Visible = false;
            txtname.Text = "";
            RadioButton1.Checked = false;
        }
        if (RadioButton2.SelectedValue == "2")
        {
            getcategory(2);
            tblinsert.Visible = true;
            tblimg.Visible = true;
            tblurl.Visible = false;
            RadioButton1.Checked = false;
        }
    }

    protected void btngallery_ServerClick(object sender, EventArgs e)
    {
        //string Urltype = ddlcategory.SelectedValue == "1" || ddlcategory.SelectedValue == "2" ? "I" : "V";
        string NotesUrl1 = "";
        if (RadioButton2.SelectedValue == "2")
        {
            if (imageupload.HasFile)
            {
                string ext = System.IO.Path.GetExtension(imageupload.PostedFile.FileName);
                if (RadioButton2.SelectedValue == "1")
                {
                    if (ext != ".mp4")
                    {
                        error.Visible = true;
                        error.Attributes.Add("Class", "alert alert-danger");
                        error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button><Strong>* Required </strong> , only .mp4 file allowed!";
                        
                        return;
                    }
                }
                else
                {
                    if (ext.ToUpper() == ".JPG" || ext.ToUpper() == ".PNG" || ext.ToUpper() == ".JPEG")
                    {

                    }
                    else
                    {
                        error.Attributes.Add("Class", "alert alert-danger");
                        error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button><Strong>* Required </strong> , only .jpeg,.png file allowed!";
                        error.Visible = true;
                        return;
                    }
                }
                string folder1 = Server.MapPath("~/Media/1005");
                string filename1 = Guid.NewGuid() + "" + ext + "";
                NotesUrl1 = "Media/1005" + "/" + filename1 + "";
                if (!Directory.Exists(folder1))
                {
                    Directory.CreateDirectory(folder1);
                }
                imageupload.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
            }
            else
            {
                error.Attributes.Add("Class", "alert alert-danger");
                error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button><Strong>* Required </strong> , Select File!";
                error.Visible = true;
                return;
            }
        }
        else
        {
            if (txturl.Text == "")
            {
                error.Attributes.Add("Class", "alert alert-danger");
                error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button><Strong>* Required </strong> , Enter URL!";
                error.Visible = true;
                return;
            }
            
        }
        if (txtname.Text == "")
        {
            error.Attributes.Add("Class", "alert alert-danger");
            error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button><Strong>* Required </strong> , Enter Name!";
            error.Visible = true;
            return;
        }
       string catname = objDUT.GetScalar("select createdcategory from categoryname where CID='" + ddlcategory.SelectedValue + "'").ToString();
        if (RadioButton2.SelectedValue == "2")
        {
            int intResult2 = objdut.ExecuteSql("Insert into gallery (name,images,videourl,CID,activeflag,display,Date,categoryname) Values ('" + txtname.Text + "','" + NotesUrl1 + "','','"+ catname + "',1,1,getdate(),'Gallery')");
            if (intResult2 > 0)
            {
                error.Attributes.Add("Class", "alert alert-success");
                error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button> Image uploaded successfully!!";
                error.Visible = true;
                return;
            }
           

        }
        else
        {
            int intResult2 = objdut.ExecuteSql("Insert into gallery (name,images,videourl,CID,activeflag,display,Date,categoryname) Values ('" + txtname.Text + "','','"+txturl.Text+"','"+ catname + "',1,0,getdate(),'Gallery')");
            if (intResult2 > 0)
            {
                error.Attributes.Add("Class", "alert alert-success");
                error.InnerHtml = "<button data-dismiss ='alert' class='close'>×</button> Video uploaded successfully!!";
                error.Visible=true;
                return;
               
            }
            
        }
        
    }
}
