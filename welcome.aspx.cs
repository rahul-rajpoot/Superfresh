using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Configuration;
//using Pechkin;
using System.Net.Mail;
using System.Net;

public partial class welcome : System.Web.UI.Page
{
    SqlDataReader sdr = null;
    DataUtility objDUT = new DataUtility();
    long regno = 0;
    string url = "";
    CompanySettings comSettings;

    string  ComLogo, Comname, ComNoreply, ComEpass, ComSenderPort, BodyMessage, Subject, Headermessage;
    SendMail objSent = new SendMail();
    SMS sms = new SMS();
    protected void Page_Load(object sender, EventArgs e)
    {


        if (!Page.IsPostBack)
        {
            try
            {
                //Session["MaxRegA"] = "3222222222";


                comSettings = Session["CompanySettings"] as CompanySettings;
                lblcompname.Text = comSettings.CompanyName;
                if (Request.QueryString.Count > 0)
                {
                    regno = Convert.ToInt64(objDUT.GetScalar("Select Max(regno) from Member_master where Loginid='"+ Session["MaxRegA"] + "'"));
					Session["MaxRegA"]=regno;
                }
                else
                {
                    regno = Convert.ToInt64(objDUT.GetScalar("Select Max(regno) from Member_master where Loginid='" + Session["MaxRegA"] + "'"));
                    Session["MaxRegA"] = regno;
                }
                Session["MaxReg"] = regno;
                try
                {
                    DataTable dt = objDUT.GetDataTable("select mobile,password,ml.loginid from member_master mm , member_login ml where mm.regno=ml.regno and mm.regno=(select max(regno) from member_login)");
                    string msg = "Welcome to Suresh Chellam You have been registered with us.  Username: " + dt.Rows[0]["Loginid"] + "  and Password: " + dt.Rows[0]["password"] + " Thank You.!";
                    string mob = dt.Rows[0]["mobile"].ToString();
                  //  sms.SendSMS(mob, msg);
                }
                catch { }
                CompanyDetails();
                LabelFill();
                DataTable dtComailsetting = new DataTable();
                dtComailsetting = objDUT.GetDataTable("select * from company_mail_settings where caption='Joining Mail' and active=1");
                if (dtComailsetting.Rows.Count > 0)
                {
                    Comname = comSettings.CompanyName;
                    ComNoreply = dtComailsetting.Rows[0]["SenderEmailID"].ToString();
                    ComEpass = dtComailsetting.Rows[0]["SenderPassword"].ToString();
                    ComLogo = comSettings.Company_Logo;
                    ComSenderPort = dtComailsetting.Rows[0]["Sender_SMTP"].ToString();
                    BodyMessage = dtComailsetting.Rows[0]["Body_Message"].ToString();
                    Subject = dtComailsetting.Rows[0]["Subject"].ToString();
                    Headermessage = dtComailsetting.Rows[0]["Header_message"].ToString();
                }
                else
                {
                    Comname = comSettings.CompanyName;
                    ComNoreply = comSettings.Sender_Email;
                    ComEpass = comSettings.Sender_Email_Password;
                    ComLogo = comSettings.Company_Logo;
                    ComSenderPort = comSettings.Sender_Email_SMTP;
                }
                objSent.SendWelcomeMail(regno, ComLogo, Comname, ComNoreply, ComEpass, ComSenderPort, BodyMessage, Subject, Headermessage);

				//Response.Redirect("Product.aspx");
        }
            catch (Exception excep)
        {
         //       Response.Write(excep.Message);
            //Response.Redirect("~/index.aspx");
        }

    }
        RemoveSession();

    }
    private void LabelFill()
    {
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 100);
        param[0].Value = regno;
        sdr = objDUT.GetDataReaderSP(param, "Sp_viewprofile_welcome");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                if (sdr["joinas"].ToString() == "Individual")
                {
                    namecaption.InnerHtml = "Full Name:";
                    
                }
                else
                {
                    namecaption.InnerHtml = "Company Name:";
                }
                lblrname.Text = sdr["Name"].ToString();
                lblname.Text = lblrname.Text;
				//lbl_refNo.Text =sdr["RandomID"].ToString();
                

     //           if (sdr["paymentMode"].ToString()=="Cash")					
					//tb1.Visible=true;
                
                lblcompname.Text = "Your Account has been successfully activated. You can now log in using this Username : "+ sdr["Loginid"].ToString() + " and password you chose during the registration.";
                lbl_fullname.Text = sdr["Name"].ToString();
                lbl_headername.Text = lbl_fullname.Text;
                
                hpPrint.NavigateUrl = "../print_welcome.aspx?id=" + regno;
                lbl_regname.Text = sdr["RegistrationDate"].ToString();
                lbl_email.Text = sdr["emailID"].ToString();
                lbl_mobile.Text = sdr["mobile"].ToString();
                lbl_username.Text = sdr["loginid"].ToString();
                lblUname.Text = lbl_username.Text;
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
                lbl_dist.Text =  sdr["distname"].ToString();
                //Label1.Text = Session["CurrencySymbol"].ToString()+String.Format("{0:f}",Convert.ToDouble(sdr["kitPrice"].ToString()));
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


        
        lbladdress.Text = comSettings.Company_Address;
		P_Mobilecode.Text = Convert.ToString(objDUT.GetScalar("select mobilecode from member_master where regno='" + Convert.ToInt64(Session["MaxRegA"].ToString()) + "'"));
        lblpincode.Text = comSettings.PinCode;
        lblcity.Text = comSettings.City;
        lblstate.Text = comSettings.State;
        P_Mobile.Text = comSettings.Company_Mobile;
        com_phone.Text = comSettings.Company_Phone;
    }





    public void RemoveSession()
    {
        Session.Remove("JoinStep1");
        Session.Remove("JoinStep2");
        Session.Remove("Ref_Username");
        Session.Remove("Ref_epinno");
        Session.Remove("Ref_epincode");
    }
}
