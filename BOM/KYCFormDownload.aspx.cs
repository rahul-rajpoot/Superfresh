using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

public partial class KYCFormDownload : System.Web.UI.Page
{
    SqlDataReader sdr = null;
    DataUtility objDUT = new DataUtility();
    long regno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {

            if (!Page.IsPostBack)
            {
                regno = Convert.ToInt64( Request.QueryString[0].ToString());
                CompanyDetails();
                LabelFill();
            }

        }
        catch (Exception excep)
        {
            Response.Redirect("Login.aspx?redirectUrl=" + Request.Url.ToString());
        }

    }
    private void LabelFill()
    {
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 100);
        param[0].Value = regno;
        sdr = objDUT.GetDataReaderSP(param, "Sp_viewprofile");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                lblrname.Text = sdr["Name"].ToString();
                lbl_fullname.Text = sdr["Name"].ToString();
                lbl_headername.Text = lbl_fullname.Text;
                lbl_birthday.Text = sdr["birthday"].ToString();
                lbl_gender.Text = sdr["Gender"].ToString();
                lbl_fhname.Text = sdr["fat_husname"].ToString();
                lbl_regname.Text = sdr["RegistrationDate"].ToString();
                lbl_email.Text = sdr["emailID"].ToString();
                lbl_mobile.Text = sdr["mobile"].ToString();
                lbl_username.Text = sdr["loginid"].ToString();
                lbl_answer.Text = sdr["firstS_ANS"].ToString();
                lbl_bankname.Text = sdr["coreBank"].ToString();
                lbl_branchcode.Text = sdr["branchCode"].ToString();
                lbl_ifsccode.Text = sdr["IFSCCode"].ToString();
                lbl_accountno.Text = sdr["accountNo"].ToString();
                lbl_address.Text = sdr["address"].ToString();
                lbl_state.Text = sdr["ostate"].ToString();
                landmark.Text = sdr["landmark"].ToString();
                lbl_pincode.Text = sdr["pincode"].ToString();
                lbl_country.Text = sdr["CountryName"].ToString();
                lbl_city.Text = sdr["oCity"].ToString();
                lbl_add_fullname.Text = lbl_fullname.Text;
                lbl_emailID.Text = lbl_email.Text;



                string image_name = sdr["profileImage"].ToString();
                profile_long_Image.ImageUrl = @"~/" + image_name;

            }
        }
        sdr.Close();
        sdr.Dispose();
    }
    protected void button1_Click(object sender, EventArgs e)
    {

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
                    return;

                }
            }


        }
        else
        {
            lblMessage.Text = "Invalid File uploaded by you!!";
            return;
        }
        if (FileUpload1.HasFile)
        {

            if (FileUpload1.PostedFile != null && FileUpload1.PostedFile.FileName != "")
            {
                string fileName = Path.GetFileName(FileUpload1.PostedFile.FileName);
                string ext = System.IO.Path.GetExtension(FileUpload1.PostedFile.FileName);
                string str = Path.GetExtension(FileUpload1.PostedFile.FileName);
                string folder1 = Server.MapPath("~/mImage/");
                string filename1 = Session["MaxReg"].ToString() + "" + ext + "";
                string NotesUrl1 = "mImage/" + filename1 + "";

                SqlParameter[] arrParam = new SqlParameter[2];

                arrParam[0] = new SqlParameter("@regno", SqlDbType.BigInt);
                arrParam[0].Value = Session["MaxReg"].ToString();

                arrParam[1] = new SqlParameter("@doc", SqlDbType.VarChar, 250);
                if (FileUpload1.HasFile)
                {
                    arrParam[1].Value = NotesUrl1;
                    FileUpload1.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
                }
                else
                {
                    arrParam[1].Value = "";
                }


                int intResult = objDUT.ExecuteSql(arrParam, "Update member_master Set ProfileImage=@doc where regno=@regno");
                if (intResult > 0)
                {
                    lblMessage.Text = "Uploaded Profile Image Successfully. Close the popup. ";
                }
                profile_long_Image.ImageUrl = @"~/mImage/" + Session["MaxReg"].ToString() + "" + ext;

            }

        }
    }

    public void CompanyDetails()
    {

        string billing_Query = "Select Caption , Default_value from Company_settings where Active=1";
        DataTable Billing_datatable = objDUT.GetDataTable(billing_Query);

        lblname.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='CompanyName'");
        lbladdress.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Address'");

        lblpincode.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='PinCode'");
        lblcity.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='City'");
        lblstate.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='State'");
        P_Mobile.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Mobile'");
        com_phone.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Phone'");
    }


}