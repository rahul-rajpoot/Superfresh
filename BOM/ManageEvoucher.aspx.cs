using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.IO;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Data;
using System.IO;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.HtmlControls;
public partial class BOA_Manageproduct : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    string filepath, fileExt, url, pageName;
    //SqlConnection conn = new SqlConnection("server=House1;database=alps_blueventure_15012015;uid=sa;pwd=alps@123456;");
    SqlConnection conn = new SqlConnection("Server=db.alpssoftech.us;database=alps_bpay_live;uid=alps_bpay_live;pwd=Bpay098^%$;");
    SqlCommand cmd;
    SqlDataReader sdr;
    int rCount = 0, rSuccess = 0, fCount = 0;
    int i = 0, j = 0;
    DataTable dt;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ManageProductBox.Visible = false;
            bindcatalog();
        }

    }
    protected void bindcatalog()
    {
        DataTable dt1 = objDUT.GetDataTable("select * from catalog where active=1");
        ddlcatalog.DataSource = dt1;
        ddlcatalog.DataTextField = "catalogname";
        ddlcatalog.DataValueField = "catalogid";
        ddlcatalog.DataBind();
        ddlcatalog.Items.Insert(0, "--Select--");
    }
    protected void ddlcatalog_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlcatalog.SelectedValue != "0")
        {
            DataTable dt1 = objDUT.GetDataTable("select * from category where active=1 and catalogid=" + ddlcatalog.SelectedValue + "");
            ddlcategory.DataSource = dt1;
            ddlcategory.DataTextField = "categoryname";
            ddlcategory.DataValueField = "categoryid";
            ddlcategory.DataBind();
            ddlcategory.Items.Insert(0, "--Select--");
        }
    }
    protected void ddlcategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        DataTable dtcategory = objDUT.GetDataTable("select * from category where active=1 and catalogid=" + ddlcatalog.SelectedValue + " and categoryid=" + ddlcategory.SelectedValue + "");
        if (dtcategory.Rows.Count > 0)
        {
            txtdiscount.Text = string.Format("{0:f}", dtcategory.Rows[0]["discount"]);
            txtme.Text = string.Format("{0:f}", dtcategory.Rows[0]["me"]);
            txtprofit.Text = string.Format("{0:f}", dtcategory.Rows[0]["company_dis"]);
        }
    }
 
    protected void btnadd_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload3.HasFile)
            {
                fileExt = Path.GetExtension(FileUpload3.FileName);
                if (fileExt.ToLower() == ".csv")
                {
                    string path = Server.MapPath("..\\A\\csv");
                    if (Directory.Exists(path))
                    {
                        
                    }
                    else
                    {
                        Directory.CreateDirectory(path);
                    }
                    //----Change File Name
                    string s = Path.GetFileNameWithoutExtension(FileUpload3.PostedFile.FileName) + "_" + DateTime.Now.ToString("yyyyMMddHHmmss");
                    //---- Add Same Ext.
                    s = s + fileExt;
                    //------- Upload File on server
                    FileUpload3.SaveAs(Path.Combine(path, s).ToString());
                    filepath = Path.Combine(path, s).ToString();
                    ///Transfer data to sql table
                    string str_SP = "Usp_ImportExcel";
                    SqlParameter[] arrParam1 = new SqlParameter[7];
                    arrParam1[0] = new SqlParameter("@path", SqlDbType.VarChar, 1000);
                    arrParam1[0].Value = filepath;
                    arrParam1[1] = new SqlParameter("@userID", SqlDbType.Int);
                    arrParam1[1].Value = 1;
                    arrParam1[2] = new SqlParameter("@fileName", SqlDbType.VarChar, 500);
                    arrParam1[2].Value = s;
                    arrParam1[3] = new SqlParameter("@SheetName", SqlDbType.VarChar, 50);
                    arrParam1[3].Value = "";
                    arrParam1[4] = new SqlParameter("@ipAddress", SqlDbType.VarChar, 50);
                    arrParam1[4].Value = Request.UserHostAddress;
                    arrParam1[5] = new SqlParameter("@catalogid", SqlDbType.Int);
                    arrParam1[5].Value = Convert.ToInt32(ddlcatalog.SelectedValue);
                    arrParam1[6] = new SqlParameter("@categoryid", SqlDbType.Int);
                    arrParam1[6].Value = Convert.ToInt32(ddlcategory.SelectedValue);
                    SqlParameter p = new SqlParameter("@intresult", SqlDbType.Int);
                    p.Direction = ParameterDirection.Output;
                    cmd = new SqlCommand();
                    cmd.CommandTimeout = 10000;
                    cmd.CommandText = str_SP;
                    cmd.Connection = conn;
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddRange(arrParam1);
                    cmd.Parameters.Add(p);
                    conn.Open();
                    sdr = cmd.ExecuteReader();
                    int result = Convert.ToInt32(p.Value);
                    sdr.Close();
                    conn.Close();
                    cmd.Dispose();
                    if (result == 0)
                    {
                       
                    }
                    else if (result == 1)
                    {
                        //lblMsg.Text = "Some Problem Occured";
                        return;
                    }
                    else if (result == 2)
                    {
                        //lblMsg.Text = "File Exists";
                    }
                    else if (result == 4)
                    {
                        //lblMsg.Text = "Enter Currect Sheet Name";
                    }
                    else
                    {
                       // lblMsg.Text = result.ToString();
                        return;
                    }
                    ////-------------- move csv file to backup folder (csvfiles)
                    string destPath = Server.MapPath("..\\A\\csvFiles");
                    if (!Directory.Exists(destPath))
                        Directory.CreateDirectory(Server.MapPath("..\\A\\csvFiles"));
                    destPath = Path.Combine(destPath, s).ToString();
                    System.IO.File.Move(filepath, destPath);
                    Utility.showAlertMessage(Page, "Evoucher Import Successfully.");
                }
                else
                {
                  Utility.showAlertMessage(Page, "Select CSV File.");
                    return;
                }
            }
            else
            {
                //lblMsg.Text = "Select CSV File";
                Utility.showAlertMessage(Page, "Select CSV File.");
                return;
            }
        }
        catch (Exception ex)
        {
           // lblMsg.Text = lblMsg.Text + ex.Message;
        }
    }

    protected void Button3_Click(object sender, EventArgs e)
    {
        ManageProductBox.Visible = true;
    }
}

