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
using System.Net.Mail;
using System.Net;

public partial class welcome : System.Web.UI.Page
{
    SqlDataReader sdr = null;
    DataUtility objDUT = new DataUtility();
    long regno = 0;
    string url = "";
    CompanySettings comSettings; 
    protected void Page_Load(object sender, EventArgs e)
    {
      
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        try
        {

            if (!Page.IsPostBack)
            {
                string logo_img = (String)objDUT.GetScalar("select com_logo from company_setting where compid=1");
                logo.ImageUrl = logo_img;

                comSettings  = Session["CompanySettings"] as CompanySettings;
                regno =Convert.ToInt64(Session["MaxReg"].ToString());
                
                CompanyDetails();
                LabelFill();    
            }

        }
        catch (Exception excep)
        {
            Response.Redirect("Login.aspx");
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

                hpPrint.NavigateUrl = "../print_welcome.aspx?id=" + regno;
                lbl_fullname.Text = sdr["Name"].ToString();
                lblname.Text = sdr["Name"].ToString();
                lbl_birthday.Text = sdr["birthday"].ToString();  
                lbl_gender.Text = sdr["Gender"].ToString();
                lbl_regname.Text =  sdr["RegistrationDate"].ToString();
                lbl_email.Text = sdr["emailID"].ToString();
                lbl_mobile.Text = sdr["mobile"].ToString();
                lbl_username.Text = sdr["loginid"].ToString() + "/" + sdr["randomid"].ToString();
                lbl_nominne.Text = sdr["nomName"].ToString();
               lbl_nomRelation.Text = sdr["Relation"].ToString();
                lbl_address.Text = sdr["address"].ToString();
                lbl_state.Text = sdr["ostate"].ToString();
                landmark.Text = sdr["landmark"].ToString();
                lbl_pincode.Text = sdr["pincode"].ToString();
                lbl_country.Text = sdr["CountryName"].ToString();
                lbl_city.Text = sdr["oCity"].ToString();
               // lbl_add_fullname.Text = lbl_fullname.Text;
               // lbl_emailID.Text = lbl_email.Text;
                lbl_Dist.Text = sdr["distName"].ToString();


                string image_name = sdr["profileImage"].ToString();
                profile_long_Image.ImageUrl = @"~/" + image_name;

            }
        }
        sdr.Close();
        sdr.Dispose();
    }
    
    public void CompanyDetails()
    {

         
       // lblname.Text = comSettings.CompanyName.ToString();
        lbladdress.Text = comSettings.Company_Address;

        lblpincode.Text = comSettings.PinCode;
       // lblcity.Text = comSettings.City;
        lblstate.Text = comSettings.State;
       // P_Mobile.Text = comSettings.Company_Mobile;
      com_phone.Text = comSettings.Company_Phone;
       
        lblEmail.Text = comSettings.Company_Email;
    }


    
}
