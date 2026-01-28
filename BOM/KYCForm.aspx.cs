using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Text;
using System.IO;
using System.Text.RegularExpressions;
using Pechkin;


public partial class BOA_DownLine_Detail : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    DataTable _datatable ;
    protected void Page_Load(object sender, EventArgs e)
    {
        try
         {
            if (!Page.IsPostBack)
            {
                tbUrl.Text = "http://idearewardscard.com/KYCFormDownload.aspx?id=" + Session["MaxReg"].ToString();
                bindDocuments(Session["MaxReg"].ToString());
                try
                {
                    int regno = Convert.ToInt32(objdut.GetScalar("Select regno from KYCUploadDocuments where docid=1 and regno=" + Session["MaxReg"].ToString() + " and Active=1"));
                    lblststus.Text = "OK";
                }
                catch (Exception exce)
                {
                    lblststus.Text = "Not OK";
                }
            }
         }
        catch (Exception excep)
        {
            Response.Redirect("Login.aspx?redirectUrl="+Request.Url.ToString());
        }

    }


    private void bindDocuments( string regno )
    {
        string Query = "Select isnull(k.D_size , 0)  as 'Size', k.active ,  k.Url , d.doc_name , d.docid , isnull(k.D_name , '') as 'FileName'    , isnull(  k.regno  , 0 )   as 'regno' from Document d  left outer join KYCUploadDocuments k  on d.docid = k.docid where d.Active=1 and k.active=1  and k.regno='" + regno + "' or k.regno is null";
        _datatable = objdut.GetDataTable(Query);
        DocRepeater1.DataSource = _datatable;
        DocRepeater1.DataBind();
        _datatable.Dispose();
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        
        litError.Text = string.Empty;
        try
        {
            if (string.IsNullOrEmpty(tbUrl.Text.Trim()))
            {
                throw new ApplicationException("The URL is empty.");
            }

            #region Transform the HTML into PDF

            var pechkin = Factory.Create(new GlobalConfig());
            var pdf = pechkin.Convert(new ObjectConfig()
                                    .SetLoadImages(true).SetZoomFactor(1)
                                    .SetPrintBackground(true)
                                    .SetScreenMediaType(true)
                                    .SetCreateExternalLinks(true)
                                    .SetIntelligentShrinking(true).SetCreateInternalLinks(true)
                                    .SetPageUri(tbUrl.Text));

            #endregion

            #region Return the pdf file

            Response.Clear();

            Response.ClearContent();
            Response.ClearHeaders();

            Response.ContentType = "application/pdf";
            Response.AddHeader("Content-Disposition", string.Format("attachment;filename=KYCForm.pdf; size={0}", pdf.Length));
            Response.BinaryWrite(pdf);

            Response.Flush();
            Response.End();

            #endregion
        }
        catch (Exception ex)
        {
            litError.Text = string.Format("<div style='padding-top: 20px; color: #ff0000; width:100%;'><strong>Error message:</strong> {0}<hr /><strong>Stack trace:</strong> {1}", ex.Message, ex.StackTrace);
        }
    }
    protected void DocRepeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        { 
            HiddenField  hdregno =  e.Item.FindControl("hdstatus") as HiddenField ;
            HiddenField hdDocid = e.Item.FindControl("hddocid") as HiddenField;
            HiddenField hdimgurl = e.Item.FindControl("hdurl") as HiddenField;
            FileUpload FileUpload1 = e.Item.FindControl("FileUpload1") as FileUpload;
            LinkButton HLDownload = e.Item.FindControl("HLDownload") as LinkButton;
            HtmlAnchor HLview = e.Item.FindControl("HLview") as HtmlAnchor;
            Image stsimg = e.Item.FindControl("statusImage1") as Image;
            Button uloadbtn = e.Item.FindControl("uploadbtn") as Button;
            
            if (Convert.ToInt32(hdregno.Value) > 0)
            {
                 FileUpload1.Visible = false;
                 HLDownload.Visible = true;
                  HLview.Visible = true;
                  stsimg.ImageUrl = "~/img/correctImg.jpg";
                  HLview.HRef = "../" + hdimgurl.Value;
                  uloadbtn.Visible = false;
            }
            else
            {
                FileUpload1.Visible = true;
                HLDownload.Visible = false;
                  HLview.Visible = false;
                 stsimg.ImageUrl = "~/img/wrongimg.jpg";
                 uloadbtn.Visible = true;
            }
        
        }
    }
    protected void DocRepeater1_ItemCreated(object sender, RepeaterItemEventArgs e)
    {

    }
    protected void DocRepeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

        LinkButton LinkButton = e.Item.FindControl("HLDownload") as LinkButton;
        Button btncommanName = e.Item.FindControl("uploadbtn") as Button;

        FileUpload FileUpload1 = e.Item.FindControl("FileUpload1") as FileUpload;
        HiddenField hdDocid = e.Item.FindControl("hddocid") as HiddenField;
        Label lblDocname = e.Item.FindControl("lblDocname") as Label;
        

        string ComanndName = Convert.ToString(e.CommandName);
        switch (ComanndName)
        {
            case "Download":
                {

                    HiddenField url = e.Item.FindControl("hdurl") as HiddenField;
                    string filePath = "~/" + url.Value;
                    Response.ContentType = ContentType;
                    Response.AppendHeader("Content-Disposition", "attachment; filename=" + Path.GetFileName(filePath));
                    Response.WriteFile(filePath);
                    Response.End();
                }
                break;
            case "upload":
                {
                    string regggg = Session["MaxReg"].ToString();
                    string des = Server.MapPath(@"~\KYCDocuments\"+lblDocname.Text+"\\");
                    string dburl = @"KYCDocuments/" + lblDocname.Text + @"/" + regggg ;
                    saveFile(regggg, des, FileUpload1, hdDocid.Value, dburl);
                }
                break;
           
            default:
                {
                   
                }
                break;
        }

      
            
    }

    public void saveFile( string regno , string destination, FileUpload uploadedFile ,string docid  , string dburl)
    {
        if (uploadedFile.HasFile)
        {

        }
        else
        {
            errorDiv.Visible = true;
            successDiv.Visible = false;
            lblErrorText.Text = "Upload status: Please Select File.";
            return;
        }


        string ContentType = (string)objdut.GetScalar("Select isnull(ContentType,'Empty') from Document where docid=" + docid);
        double ContentLength = Convert.ToDouble(objdut.GetScalar("Select Limits from Document where docid=" + docid));

        if (ContentType != "Empty")
        {
            if (uploadedFile.PostedFile.ContentType == ContentType)
            {

                if (uploadedFile.PostedFile.ContentLength > ContentLength)
                {
                    errorDiv.Visible = true;
                    successDiv.Visible = false;
                    lblErrorText.Text = "Upload status: The file has to be less than " + ContentLength + " kb!";
                    return;
                }

            }
            else
            {
                errorDiv.Visible = true;
                successDiv.Visible = false;
                lblErrorText.Text = "Upload status: Only " + ContentType + " files are accepted!";
                return;
            }
        }
        else
        {
            if (uploadedFile.PostedFile.ContentLength > ContentLength)
            {
                errorDiv.Visible = true;
                lblErrorText.Text = "Upload status: The file has to be less than " + ContentLength + " kb!";
                return;
                 
            }
        }
        
        

        destination = destination + @"\" + regno;

        if (!Directory.Exists(destination))
        {
            Directory.CreateDirectory(destination);
        }

        string fname = Path.GetFileNameWithoutExtension(uploadedFile.FileName);
        string ext = Path.GetExtension(uploadedFile.FileName);
        byte[] myfile = new byte[uploadedFile.PostedFile.ContentLength];
        HttpPostedFile file = uploadedFile.PostedFile;
        file.InputStream.Read(myfile, 0, (int)uploadedFile.PostedFile.ContentLength);
        string s = DateTime.Now.ToString("dd-MM-yyyy-hh-mm-ss") + "(" + fname + ")" + ext;
        uploadedFile.SaveAs(Path.Combine(destination, s).ToString());
        string size = uploadedFile.PostedFile.ContentLength.ToString();
        Save_FileinDatabase(docid, size, dburl + @"/" + s);
 
    }

    private void Save_FileinDatabase(string  docid , string size , string url)
    {
        SqlParameter[] param = new SqlParameter[5];
        param[0] = new SqlParameter("@regno", SqlDbType.BigInt, 10);
        param[0].Value = Session["MaxReg"].ToString();
        param[1] = new SqlParameter("@docid", SqlDbType.Int, 10);
        param[1].Value = docid;
        param[2] = new SqlParameter("@size", SqlDbType.BigInt);
        param[2].Value = size;
        param[3] = new SqlParameter("@url", SqlDbType.VarChar, 1000);
        param[3].Value = url;
        param[4] = new SqlParameter("@intResult", SqlDbType.Int);
        param[4].Direction = ParameterDirection.Output;
        int res = objdut.ExecuteSqlSP(param , "sp_kycuploaddocuments");
        if (res > 0)
        {
            bindDocuments(Session["MaxReg"].ToString());
            successDiv.Visible = true;
            errorDiv.Visible = false;
            lblSuccessText.Text = "Upload status: File uploaded!";
        }
    }
}