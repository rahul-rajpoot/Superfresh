using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_CompanySetting : System.Web.UI.Page
{
    DataTable dtt = null;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;
    long team_size = 0;

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            Binddata();
        }
    }
    public void Binddata()
    {



        DataTable chdt = null;
        SqlParameter[] param = new SqlParameter[1];

        chdt = objDUT.GetDataTable("select * from company_settings");
        DataView datview = new DataView(chdt);



        datview.RowFilter = "ComID = '1'";
        txtcompantname.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '3'";
        txtmobile.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '4'";
        txtphone.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '6'";
        //txtlogo.Text = datview[0]["Default_value"].ToString();
        string image_name = datview[0]["Default_value"].ToString();
        profile_long_Image.ImageUrl = image_name;

        datview.RowFilter = "ComID = '19'";
        txtservice.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '23'";
        txtaddress.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '24'";
        txtcountry.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '27'";
        txtlandmark.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '28'";
        txtpin.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '29'";
        txtcity.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '30'";
        txtstate.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '2'";
        txtmail.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '10'";
        txtsender.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '12'";
        txtsmtp.Text = datview[0]["Default_value"].ToString();

        datview.RowFilter = "ComID = '22'";
        txtpassword.Text = datview[0]["Default_value"].ToString();



    }

    protected void Submit_Click(object sender, EventArgs e)
    {


        if (Validate() == true)
        {
            SqlParameter[] param = new SqlParameter[29];

            param[0] = new SqlParameter("@comid1", SqlDbType.BigInt);
            param[0].Value = 1;
            param[1] = new SqlParameter("@comval1", SqlDbType.VarChar, 200);
            param[1].Value = txtcompantname.Text;

            param[2] = new SqlParameter("@comid2", SqlDbType.BigInt);
            param[2].Value = 2;
            param[3] = new SqlParameter("@comval2", SqlDbType.VarChar);
            param[3].Value = txtmail.Text;

            param[4] = new SqlParameter("@comid3", SqlDbType.BigInt);
            param[4].Value = 3;
            param[5] = new SqlParameter("@comval3", SqlDbType.VarChar);
            param[5].Value = txtmobile.Text;

            param[6] = new SqlParameter("@comid4", SqlDbType.BigInt);
            param[6].Value = 4;
            param[7] = new SqlParameter("@comval4", SqlDbType.VarChar);
            param[7].Value = txtphone.Text;

            //param[0] = new SqlParameter("@comid5", SqlDbType.BigInt);
            //param[0].Value = 5;
            //param[2] = new SqlParameter("@comval5", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid6", SqlDbType.BigInt);
            //param[0].Value = 6;
            //param[2] = new SqlParameter("@comval6", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid7", SqlDbType.BigInt);
            //param[0].Value = 7;
            //param[2] = new SqlParameter("@comval7", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid8", SqlDbType.BigInt);
            //param[0].Value = 8;
            //param[2] = new SqlParameter("@comval8", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid9", SqlDbType.BigInt);
            //param[0].Value = 9;
            //param[2] = new SqlParameter("@comval9", SqlDbType.VarChar);
            //param[2].Value = ;

            param[8] = new SqlParameter("@comid10", SqlDbType.BigInt);
            param[8].Value = 10;
            param[9] = new SqlParameter("@comval10", SqlDbType.VarChar);
            param[9].Value = txtsender.Text;

            //param[0] = new SqlParameter("@comid11", SqlDbType.BigInt);
            //param[0].Value = 11;
            //param[2] = new SqlParameter("@comval11", SqlDbType.VarChar);
            //param[2].Value = ;

            param[10] = new SqlParameter("@comid12", SqlDbType.BigInt);
            param[10].Value = 12;
            param[11] = new SqlParameter("@comval12", SqlDbType.VarChar);
            param[11].Value = txtsmtp.Text;

            //param[0] = new SqlParameter("@comid13", SqlDbType.BigInt);
            //param[0].Value = 13;
            //param[2] = new SqlParameter("@comval13", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid14", SqlDbType.BigInt);
            //param[0].Value = 14;
            //param[2] = new SqlParameter("@comval14", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid15", SqlDbType.BigInt);
            //param[0].Value = 15;
            //param[2] = new SqlParameter("@comval15", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid16", SqlDbType.BigInt);
            //param[0].Value = 16;
            //param[2] = new SqlParameter("@comval16", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid17", SqlDbType.BigInt);
            //param[0].Value = 17;
            //param[2] = new SqlParameter("@comval17", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid18", SqlDbType.BigInt);
            //param[0].Value = 18;
            //param[2] = new SqlParameter("@comval18", SqlDbType.VarChar);
            //param[2].Value = ;

            param[12] = new SqlParameter("@comid19", SqlDbType.BigInt);
            param[12].Value = 19;
            param[13] = new SqlParameter("@comval19", SqlDbType.VarChar);
            param[13].Value = txtservice.Text;

            //param[0] = new SqlParameter("@comid20", SqlDbType.BigInt);
            //param[0].Value = 20;
            //param[2] = new SqlParameter("@comval20", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid21", SqlDbType.BigInt);
            //param[0].Value = 21;
            //param[2] = new SqlParameter("@comval21", SqlDbType.VarChar);
            //param[2].Value = ;

            param[14] = new SqlParameter("@comid22", SqlDbType.BigInt);
            param[14].Value = 22;
            param[15] = new SqlParameter("@comval22", SqlDbType.VarChar);
            param[15].Value = txtpassword.Text;

            param[16] = new SqlParameter("@comid23", SqlDbType.BigInt);
            param[16].Value = 23;
            param[17] = new SqlParameter("@comval23", SqlDbType.VarChar);
            param[17].Value = txtaddress.Text;


            param[18] = new SqlParameter("@comid24", SqlDbType.BigInt);
            param[18].Value = 24;
            param[19] = new SqlParameter("@comval24", SqlDbType.VarChar);
            param[19].Value = txtcountry.Text;

            //param[0] = new SqlParameter("@comid25", SqlDbType.BigInt);
            //param[0].Value = 25;
            //param[2] = new SqlParameter("@comval25", SqlDbType.VarChar);
            //param[2].Value = ;

            //param[0] = new SqlParameter("@comid26", SqlDbType.BigInt);
            //param[0].Value = 26;
            //param[2] = new SqlParameter("@comval26", SqlDbType.VarChar);
            //param[2].Value = ;

            param[20] = new SqlParameter("@comid27", SqlDbType.BigInt);
            param[20].Value = 27;
            param[21] = new SqlParameter("@comval27", SqlDbType.VarChar);
            param[21].Value = txtlandmark.Text;

            param[22] = new SqlParameter("@comid28", SqlDbType.BigInt);
            param[22].Value = 28;
            param[23] = new SqlParameter("@comval28", SqlDbType.VarChar);
            param[23].Value = txtpin.Text;

            param[24] = new SqlParameter("@comid29", SqlDbType.BigInt);
            param[24].Value = 29;
            param[25] = new SqlParameter("@comval29", SqlDbType.VarChar);
            param[25].Value = txtcity.Text;

            param[26] = new SqlParameter("@comid30", SqlDbType.BigInt);
            param[26].Value = 30;
            param[27] = new SqlParameter("@comval30", SqlDbType.VarChar);
            param[27].Value = txtstate.Text;
            param[28] = new SqlParameter("@intResult", SqlDbType.Int);
            param[28].Direction = ParameterDirection.Output;

            int i = objDUT.ExecuteSqlSP(param, "sp_upCompanySettings");
            if (i > 0)
            {
                div_msg.Visible = true;
                div_msg.InnerHtml = "<button data-dismiss='alert' class='close'>×</button><Strong>Congratulation ,</strong>Your Company Settings Saved Successfully.";
                div_msg.Attributes.Add("class", "alert alert-success");
                div_error.Visible = false;
            }
            else
            {
                div_msg.Visible = false;
                div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button><Strong>Error ,</strong>There are some technical problem.";
                div_error.Attributes.Add("class", "alert alert-error");
                div_error.Visible = true;
            }

        }
        else
        {

        }
    }
    protected void button2_Click(object sender, EventArgs e)
    {
        Binddata();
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
                string folder1 = Server.MapPath("~/image/");
                string filename1 = "Logo" + "" + ext + "";
                string NotesUrl1 = Application["webRoot"] + "~/image/" + filename1 + "";
                int intResult1 = objDUT.ExecuteSql("Update Company_settings Set Default_value='" + NotesUrl1 + "' where Comid='6'");
                int intResult2 = objDUT.ExecuteSql("Update company_master Set comLogo='" + NotesUrl1 + "'");
                if (intResult1 > 0)
                {
                    FileUpload1.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());

                    lblMessage.Text = "Uploaded Profile Image Successfully. Close the popup. ";
                }


            }
        }
    }
    private void SetErrror(string errortext)
    {

        div_msg.Visible = false;
        div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error : </strong>" + Message;
        div_error.Attributes.Add("class", "alert alert-error");
        div_error.Visible = true;
    }
    string Message = "";
    public bool Validate()
    {
        bool result = false;



        if (String.IsNullOrWhiteSpace(txtcompantname.Text.Trim()))
        {
            txtcompantname.Focus();
            Message = "Sorry,Please Enter company name";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtmobile.Text.Trim()))
        {
            txtmobile.Focus();
            Message = "Sorry,Please Enter mobile Number";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtphone.Text.Trim()))
        {
            txtphone.Focus();
            Message = "Sorry,Please Enter phone Number";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtservice.Text.Trim()))
        {
            txtservice.Focus();
            Message = "Sorry,Please Enter company services";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtcountry.Text.Trim()))
        {
            txtcountry.Focus();
            Message = "Sorry,Please Enter country name";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtlandmark.Text.Trim()))
        {
            txtlandmark.Focus();
            Message = "Sorry,Please Enter Landmark";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtpin.Text.Trim()))
        {
            txtpin.Focus();
            Message = "Sorry,Please Enter pin code";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtcity.Text.Trim()))
        {
            txtcity.Focus();
            Message = "Sorry,Please Enter City";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtstate.Text.Trim()))
        {
            txtstate.Focus();
            Message = "Sorry,Please Enter state";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtaddress.Text.Trim()))
        {
            txtaddress.Focus();
            Message = "Sorry,Please Enter Company Address";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtmail.Text.Trim()))
        {
            txtmail.Focus();
            Message = "Sorry,Please Enter Company EmailId";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtsender.Text.Trim()))
        {
            txtsender.Focus();
            Message = "Sorry,Please enter Sender EmailId";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtsmtp.Text.Trim()))
        {
            txtsmtp.Focus();
            Message = "Sorry,Please Enter Smtp";
            SetErrror(Message);
            result = false;
            return result;
        }
        if (String.IsNullOrWhiteSpace(txtpassword.Text.Trim()))
        {
            txtpassword.Focus();
            Message = "Sorry,Please sender Email password";
            SetErrror(Message);
            result = false;
            return result;
        }
        result = true;
        return result;
    }
}