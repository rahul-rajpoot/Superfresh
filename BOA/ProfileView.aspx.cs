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
public partial class BOA_ProfileView : System.Web.UI.Page
{
    SqlDataReader sdr = null;
    DataUtility objDUT = new DataUtility();
    long regno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString.Count > 0)
        {
            regno = Convert.ToInt64(Request.QueryString[0].ToString());
        }
        if (!Page.IsPostBack)
        {
            if (Session["ADID"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (Request.QueryString.Count <= 0)
            {
                Response.Redirect("Default.aspx");
            }
            //regno = Convert.ToInt64(Request.QueryString[0].ToString()) / 598349573478;

            lblWallet1.Text = Session["A_CurrencySymbol"] + " " + String.Format("{0:f}", CurrentBalance.getBalance(regno, 0));
            lblWallet2.Text = String.Format("{0:f}", CurrentBalance.getBalance(regno, 1));
            

            LabelFill();
            CreateFolder();
            
            topRow();

            

        }

    }

    protected void topRow()
    {
        double income = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(TotalAmount),0) from product_order where status=1 ").ToString());
        income = income + Convert.ToDouble(objDUT.GetScalar("select isnull(sum(SEAmount),0) from SoldEpin").ToString());
        lblTotalAmount.Text = string.Format("{0:f}", income);
        lblTotalAmount.Text = lblTotalAmount._ConvertCurrency();
        lblAmountDistributed.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(Sum(Credit),0) from Member_Account where trStatus=1")));
    }


    private void CreateFolder()
    {

        string path = Server.MapPath("~/mImage/" + regno + "");
        if (!Directory.Exists(path))
        {
            Directory.CreateDirectory(path);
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
                lbl_fullname.Text = sdr["Name"].ToString();
                lbl_birthday.Text = sdr["birthday"].ToString();
                lbl_gender.Text = sdr["Gender"].ToString();
                lbl_fhname.Text = sdr["fat_husname"].ToString();
                lbl_regname.Text = sdr["RegistrationDate"].ToString();
                lbl_email.Text = sdr["emailID"].ToString();
                lbl_mobile.Text = sdr["mobile"].ToString();
                lbl_pan.Text = sdr["panno"].ToString();
                lbl_pincode.Text = sdr["pincode"].ToString();
                lbl_city.Text = sdr["oCity"].ToString();
                lbl_address.Text = sdr["address"].ToString();
                lbl_state.Text = sdr["ostate"].ToString();
                lbl_country.Text = sdr["CountryName"].ToString();
                lbl_branchaddress.Text = sdr["branchaddress"].ToString();


                lbl_bankname.Text = sdr["BTC_Address"].ToString();
                lbl_accountno.Text = sdr["tokenWallet"].ToString();

                lblBankName.Text= sdr["coreBank"].ToString();
                lblAc.Text = sdr["accountNo"].ToString();
                lblIFSC.Text = sdr["ifsccode"].ToString();
                lblBankAddress.Text = sdr["branchaddress"].ToString();
                lblpan.Text= sdr["panNO"].ToString();
                lblSPSide.Text = sdr["introside"].ToString();
                if (lblSPSide.Text == "L")
                    lblSPSide.Text = "Left";
                else
                    lblSPSide.Text = "Right";
                lblSPUser.Text = sdr["spLoginid"].ToString();
                lblSPName.Text = sdr["sName"].ToString();
                

                string image_name = sdr["profileImage"].ToString();
        
                lblTIN.Text = sdr["TIN"].ToString();
                lblSSS.Text = sdr["SSS"].ToString();
                lblNationality.Text = sdr["Nationality"].ToString();
                lblMotherName.Text = sdr["MothersMaidenName"].ToString();
                lblPlaceOfBirth.Text = sdr["PlaceOfBirth"].ToString();

            }
        }
        sdr.Close();

        sdr.Dispose();

        DataTable d = objDUT.GetDataTable("select P.Loginid, (M.Title+' '+P.Fname+' '+P.Lname) as name, M.ParentSideB from member_master M, member_master P where M.parentregnoM=P.regno and M.regno='" + regno + "'");
        if (d.Rows.Count > 0)
        {
            lblPSide.Text = d.Rows[0]["parentsideB"].ToString();
            if (lblPSide.Text == "L")
                lblPSide.Text = "Left";
            else
                lblPSide.Text = "Right";
            lblPUser.Text = d.Rows[0]["Loginid"].ToString();
            lblPName.Text = d.Rows[0]["Name"].ToString();
        }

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
                string filename1 = regno + "" + ext + "";
                string NotesUrl1 = "mImage/" + filename1 + "";

                SqlParameter[] arrParam = new SqlParameter[2];

                arrParam[0] = new SqlParameter("@regno", SqlDbType.BigInt);
                arrParam[0].Value = Convert.ToInt64(regno);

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
                //profile_long_Image.ImageUrl = @"~/mImage/" + regno + "" + ext;

            }

        }
    }

}