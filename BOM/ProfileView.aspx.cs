using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
public partial class BOM_newProfileview : System.Web.UI.Page
{
    SqlDataReader sdr = null;
    DataUtility objDUT = new DataUtility();
    long regno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("login.aspx");
        }

        if (!Page.IsPostBack)
        {
            int joiningstop = Convert.ToInt32(objDUT.GetScalar("select limits from settings where caption='UnderMaintenance' and sid=5"));
            //if (joiningstop == 0)
            //{
            //    addnew.HRef = "../TermCondition.aspx";

            //}
            //else
            //{
            //    addnew.HRef = "../Stopwesite.htm";
            //}
            regno = Convert.ToInt64(Session["MaxReg"].ToString());
            LabelFill();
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
                lbl_headername.Text = lbl_fullname.Text;
                lbl_birthplace.Text = sdr["PlaceOfBirth"].ToString();
                lbl_gender.Text = sdr["Gender"].ToString();
                lbl_birthDate.Text = sdr["birthday"].ToString();
                lbl_fhname.Text = sdr["fat_husname"].ToString();
                lblNationality.Text = sdr["Nationality"].ToString();
                lblTin.Text = sdr["TIN"].ToString();
                lblSSS.Text = sdr["SSS"].ToString();
                lblMothersName.Text = sdr["MothersMaidenName"].ToString();

                lbl_regname.Text = sdr["RegistrationDate"].ToString();
                lbl_email.Text = sdr["emailID"].ToString();
                lbl_mobile.Text = sdr["mobile"].ToString();
                lbl_pan.Text = sdr["panno"].ToString();
                lbl_username.Text = sdr["loginid"].ToString();
                //  lbl_answer.Text = sdr["firstS_ANS"].ToString();
                lbl_bankname.Text = sdr["CoreBank"].ToString();
                // lbl_branchcode.Text = sdr["branchCode"].ToString();
                lbl_ifsccode.Text = sdr["IFSCCode"].ToString();
                lbl_accountno.Text = sdr["AccountNo"].ToString();
                lbl_address.Text = sdr["address"].ToString();
                lbl_state.Text = sdr["ostate"].ToString();
//                landmark.Text = sdr["landmark"].ToString();
                lbl_pincode.Text = sdr["pincode"].ToString();
                lbl_country.Text = sdr["CountryName"].ToString();
                lbl_city.Text = sdr["oCity"].ToString();
                lbl_branchaddress.Text = sdr["branchaddress"].ToString();
                lbl_add_fullname.Text = lbl_fullname.Text;
                lbl_emailID.Text = lbl_email.Text;
                lblNominee.Text = sdr["NomName"].ToString();
                lblRelation.Text = sdr["Relation"].ToString();


                string image_name = sdr["profileImage"].ToString();
                profile_long_Image.ImageUrl = @"~/" + image_name;

            }
        }
        sdr.Close();
        sdr.Dispose();

        lblCurrentPackage.Text = objDUT.GetScalar("Select kitCode from kit_master where kid=(select top 1 kid from member_master where regno='"+ Session["MaxReg"].ToString() +"')").ToString();

    }
    protected void button1_Click(object sender, EventArgs e)
    {

        if (FileUpload1.PostedFile != null && FileUpload1.PostedFile.FileName != "")
        {
            int size = FileUpload1.PostedFile.ContentLength;
            if (size <= 5242880)
            {
                string[] validfiletypes = { "pdf", "jpg", "jpeg", "png" };
                string ext = System.IO.Path.GetExtension(FileUpload1.PostedFile.FileName);
                bool isvalidfile = true;
                for (int i = 0; i < validfiletypes.Length; i++)
                {
                    if (ext.ToLower() == "." + validfiletypes[i])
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


}
