using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

public partial class BOA_CompanyProfile : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
     string query = string.Empty;
     long UserId=0;
     int Companyid;
     Company cm = null;
    protected void Page_Load(object sender, EventArgs e)
    {

        
        cm = (Company)Session["Company"];
        if (Request.QueryString.Count > 0)
        {
            UserId = Convert.ToInt64(Request.QueryString[0].ToString());
        }

        if (Session["ADID"] == null)
        {
            Response.Redirect("~/BOA/Login.aspx");
        }
        
        if (!IsPostBack)
        {
            BindAdmininfo();
          
        }


    }



  
    public void BindAdmininfo()
    {
        query = @"select cm.Companyid,tu.UserId,tu.UserName,te.Name,tr.RoleName , cm.ComName,cm.ComCountry,cm.ComCity,cm.ComState, cm.ProfileImage,cm.comCode,cm.ComPhone,cm.ComMobile,cm.ComEmail,cm.ComAddress  from tblUser tu inner join  tblemployee te on tu.EID=te.EID join  tblRole tr on tu.RoleID=tr.RoleID  join Company_Master cm on tu.companyid=cm.CompanyID  where tu.IsActive=1 AND tu.IsDeleted=0 and tu.UserId=" +Session["ADID"]+" ";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            Companyid =  Convert.ToInt32( dt.Rows[0]["Companyid"].ToString());
            ViewState["cid"] = Companyid;
            lbl_fullname.Text = dt.Rows[0]["UserId"].ToString();
            lbl_birthday.Text = dt.Rows[0]["UserName"].ToString();
            lbl_gender.Text = dt.Rows[0]["Name"].ToString();
            lbl_regname.Text = dt.Rows[0]["RoleName"].ToString();
            lbl_username.Text = dt.Rows[0]["ComName"].ToString();
            Label4.Text = dt.Rows[0]["comCode"].ToString();
            lbl_bankname.Text = dt.Rows[0]["ComPhone"].ToString();
            lbl_answer.Text = dt.Rows[0]["ComMobile"].ToString();
            lbl_branchcode.Text = dt.Rows[0]["ComEmail"].ToString();
            lbl_address.Text = dt.Rows[0]["ComAddress"].ToString();
            lbl_country.Text = dt.Rows[0]["ComCountry"].ToString();
            lbl_state.Text = dt.Rows[0]["ComState"].ToString();
            lbl_city.Text = dt.Rows[0]["ComCity"].ToString();
            string image_name =dt.Rows[0]["profileImage"].ToString();
            bool result = File.Exists(profile_long_Image.ImageUrl);
            string imageFolder;
            imageFolder = Server.MapPath("~/Aimages") + image_name.ToString();
            if (image_name!="")
                profile_long_Image.ImageUrl =   "~/"+image_name;
            else
                profile_long_Image.ImageUrl = @"~/Aimages/Admin_L.jpg"; 
        }
    }
    protected void button1_Click(object sender, EventArgs e)
    {

        if (FileUpload1.PostedFile != null && FileUpload1.PostedFile.FileName != "")
        {
            int size = FileUpload1.PostedFile.ContentLength;
            if (size <= 5242880)
            {
                string[] validfiletypes = { "pdf", "jpg", "png","jpeg","PNG","JPG" };
                string ext = System.IO.Path.GetExtension(FileUpload1.PostedFile.FileName);
                bool isvalidfile = false;
                for (int i = 0; i < validfiletypes.Length; i++)
                {
                    if (ext == "." + validfiletypes[i])
                    {
                        isvalidfile = true;
                        break;
                    }

                }
                if (isvalidfile == false)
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
                string folder1 = Server.MapPath("~/Aimages/");
                string filename1 = ViewState["cid"] + "" + ext + "";
                string NotesUrl1 = "Aimages/" + filename1 + "";
                int intResult = objDUT.ExecuteSql("Update Company_Master Set ProfileImage='" + NotesUrl1 + "' where companyid='" + ViewState["cid"] + "'");
                if (intResult > 0)
                {
                    FileUpload1.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
                    BindAdmininfo();
                    lblMessage.Text = "Uploaded Profile Image Successfully. Close the popup. ";
                }


            }

        }
    }




}