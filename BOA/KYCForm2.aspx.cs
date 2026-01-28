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


public partial class BOA_DownLine_Detail : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    DataTable _datatable;
    SqlDataReader sdr;
    DataSet ds;
    string statusname;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString.Count > 0)
        {
            ViewState["MaxReg"] = Request.QueryString[0].ToString();
            Session["Mloginid"] = objdut.GetScalar("select loginid from member_master where regno=" + Request.QueryString[0].ToString() + "");
        }
        else
        {
            Response.Redirect("KYCForm1.aspx");
        }
        if (!Page.IsPostBack)
        {
            bindAll();
            bindDocuments(ViewState["MaxReg"].ToString());
            bind();
        }
        AnchorImage.HRef = ConfigurationManager.AppSettings["webRoot"].ToString() + "pdfdownload/Download.aspx?type=KYCForm&id=" + ViewState["MaxReg"].ToString();
    }
    protected void bindAll()
    {
        DataTable dt = objdut.GetDataTable("select documentname,docid from kyc_doc_master where isactive=1 and idfor in(3)");
        ddlAdddocument.DataSource = dt;
        ddlAdddocument.DataTextField = "documentname";
        ddlAdddocument.DataValueField = "docid";
        ddlAdddocument.DataBind();
        ddlAdddocument.Items.Insert(0, "Select");
        DataTable dt1 = objdut.GetDataTable("select docid,documentname from KYC_Doc_Master where isactive=1 and idfor in (4)");
        ddlidentity.DataSource = dt1;
        ddlidentity.DataTextField = "documentname";
        ddlidentity.DataValueField = "docid";
        ddlidentity.DataBind();
        ddlidentity.Items.Insert(0, "Select");
    }
    protected void bind()
    {
        ds = objdut.GetDataSet("select name=(fname+' '+isnull(lname,'')),* from member_master where regno=" + ViewState["MaxReg"].ToString() + "");
        if (ds.Tables[0].Rows.Count >= 0)
        {
            txtbname.Text = ds.Tables[0].Rows[0]["name"].ToString();
            txtkycname.Text = ds.Tables[0].Rows[0]["name"].ToString();
            txtpanname.Text = ds.Tables[0].Rows[0]["name"].ToString();
            txtaddname.Text = ds.Tables[0].Rows[0]["name"].ToString();
            txtidname.Text = ds.Tables[0].Rows[0]["name"].ToString();
            //if (ds.Tables[0].Rows[0]["profileimage"].ToString() == "MImage/0.jpg")
            //{
            string[] str1;
                /*string checkpdf = objdut.GetScalar("select docimage from member_kyc where regno='" + ViewState["MaxReg"] + "' and kycPartID= 1 ").ToString();
                str1 = checkpdf.Split('.');
                if (str1[1] == "pdf" || str1[1] == "PDF")
                {
                    Image8.ImageUrl = "../images/pdf_icon.png";
                    //docimage.Visible = true;
                    // achdic.HRef = Convert.ToString(checkpdf);
                }
                else
                {
                    Image8.ImageUrl = "~/" + ds.Tables[0].Rows[0]["profileimage"].ToString();
                }
            //}
            //else
            //{
            //    Image8.ImageUrl = "~/MImage/0.jpg";
            //}
            if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=1 ")) > 0) 
            {
                int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=1 "));
                if (status >= 3)
                {
                    chkkycverify.Enabled = true;
                    chkkycreceive.Enabled = true;
                    btnupdatekyc.Enabled = true;
                    RejectCheckBox1.Enabled = true;
                }
                else
                {
                    chkkycverify.Enabled = false;
                    chkkycreceive.Enabled = false;
                    btnupdatekyc.Enabled = false;
                    RejectCheckBox1.Enabled = false;
                }*/
                //if (status == 1)
                //{
                //    RejectCheckBox1.Checked = true;
                //}
                //else
                //{
                //    RejectCheckBox1.Checked = false;
                //}
            //}
            if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=2 ")) > 0)
            {
                int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=2 "));
                if (status >= 3)
                {
                    chkpanverify.Enabled = true;
                    chkpanreceived.Enabled = true;
                    Button3.Enabled = true;
                    RejectCheckBox2.Enabled = true;
                }
                else
                {
                    RejectCheckBox2.Enabled = false;
                    chkpanverify.Enabled = false;
                    chkpanreceived.Enabled = false;
                    Button3.Enabled = false;
                }
                if (status == 6)
                {
                    RejectCheckBox2.Checked = true;
                }
                else
                {
                    RejectCheckBox2.Checked = false;
                }
            }
            if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=3 ")) > 0) ;
            {
                int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=3 "));
                if (status >= 3)
                {
                    chkaddverify.Enabled = true;
                    chkaddreceived.Enabled = true;
                    Button11.Enabled = true;
                    RejectCheckBox3.Enabled = true;
                }
                else
                {
                    chkaddverify.Enabled = false;
                    chkaddreceived.Enabled = false;
                    Button11.Enabled = false;
                    RejectCheckBox3.Enabled = false;
                }
                //if (status == 1)
                //{
                //    RejectCheckBox3.Checked = true;
                //}
                //else
                //{
                //    RejectCheckBox3.Checked = false;
                //}
            }
            if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=4 ")) > 0) ;
            {
                int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=4 "));
                if (status >= 3)
                {
                    ckhidverify.Enabled = true;
                    chkidreceived.Enabled = true;
                    Button7.Enabled = true;
                    RejectCheckBox4.Enabled = true;
                }
                else
                {
                    ckhidverify.Enabled = false;
                    chkidreceived.Enabled = false;
                    Button7.Enabled = false;
                    RejectCheckBox4.Enabled = false;
                }
            }
            if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=5 ")) > 0) ;
            {
                int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=5 "));
                if (status >= 3)
                {
                    chkbankverify.Enabled = true;
                    chkbankreceived.Enabled = true;
                    Button9.Enabled = true;
                    RejectCheckBox5.Enabled = true;
                }
                else
                {
                    chkbankverify.Enabled = false;
                    chkbankreceived.Enabled = false;
                    Button9.Enabled = false;
                    RejectCheckBox5.Enabled = false;
                }
            }
            if (ds.Tables[0].Rows[0]["loginid"].ToString() == "0")
            { }
            else
            {
                txtkycrefrenceno.Text = ds.Tables[0].Rows[0]["loginid"].ToString();
                txtkycrefrenceno.Visible = false;
            }
            if (ds.Tables[0].Rows[0]["mempan"].ToString() == "0")
            { }
            else
            {
                txtpan.Text = ds.Tables[0].Rows[0]["mempan"].ToString();
                int t = Convert.ToInt32(objdut.GetScalar("select Count(*) from multiple_pancard where regno=" + ViewState["MaxReg"].ToString() + " and isactive=1").ToString());
                if (t > 0)
                {
                    ckhmultiplepan.Checked = true;
                    txtcountpan.Text = objdut.GetScalar("select maximum from multiple_pancard where regno=" + ViewState["MaxReg"].ToString() + " and isactive=1").ToString();
                    lblused.Text = objdut.GetScalar("select isnull(used,0) from multiple_pancard where regno=" + ViewState["MaxReg"].ToString() + " and isactive=1").ToString();
                    //txtcountpan.Enabled = false;
                    //ckhmultiplepan.Enabled = false;
                }
            }
            if (ds.Tables[0].Rows[0]["address"].ToString() == "NULL")
            { }
            else
            {
                txtaddress.Text = ds.Tables[0].Rows[0]["address"].ToString();

            }
            if (ds.Tables[0].Rows[0]["sid"].ToString() == "0")
            { }
            else
            {
                txtstate.Text = Convert.ToString(objdut.GetScalar("select statename from state where sid='" + ds.Tables[0].Rows[0]["sid"].ToString() + "' and sactive=1"));

            }
            if (ds.Tables[0].Rows[0]["district"].ToString() == "0")
            { }
            else
            {
                txtdistrict.Text = Convert.ToString(objdut.GetScalar("select distname from district where distid='" + ds.Tables[0].Rows[0]["district"].ToString() + "' and active=1"));
            }
            if (ds.Tables[0].Rows[0]["ctid"].ToString() == "0")
            { }
            else
            {
                txtpincode.Text = Convert.ToString(objdut.GetScalar("select pincode from city where ctid='" + ds.Tables[0].Rows[0]["ctid"].ToString() + "' and active=1"));
            }
            if (ds.Tables[0].Rows[0]["corebank"].ToString() == "")
            { }
            else
            {
                txtbankname.Text = ds.Tables[0].Rows[0]["corebank"].ToString();
            }
            //if (ds.Tables[0].Rows[0]["coreBankCity"].ToString() == "")
            //{ }
            //else
            //{
            //    txtbranchcity.Text = ds.Tables[0].Rows[0]["coreBankCity"].ToString();
            //}
            if (ds.Tables[0].Rows[0]["branchCode"].ToString() == "")
            { }
            else
            {
                txtbranchname.Text = ds.Tables[0].Rows[0]["branchCode"].ToString();
            }
            if (ds.Tables[0].Rows[0]["accountno"].ToString() == "")
            { }
            else
            {
                txtaccountno.Text = ds.Tables[0].Rows[0]["accountno"].ToString();
            }
            if (ds.Tables[0].Rows[0]["ifsccode"].ToString() == "")
            { }
            else
            {
                txtifsccode.Text = ds.Tables[0].Rows[0]["ifsccode"].ToString();
            }
            if (ds.Tables[0].Rows[0]["nameonaccount"].ToString() == "")
            {
                txtaccname.Text = ds.Tables[0].Rows[0]["name"].ToString();
            }
            else
            {
                txtaccname.Text = ds.Tables[0].Rows[0]["nameonaccount"].ToString();
            }
            if (ds.Tables[0].Rows[0]["ocity"].ToString() == "")
            { }
            else
            {
                txtcity.Text = ds.Tables[0].Rows[0]["ocity"].ToString();
            }
            if (ds.Tables[0].Rows[0]["mempan"].ToString() == "")
            { }
            else
            {
                txtpan.Text = ds.Tables[0].Rows[0]["mempan"].ToString();
            }
            bindstaus();

        }
    }
    protected void bindstaus()
    {
        string Query = "select * from  member_kyc where regno=" + ViewState["MaxReg"].ToString() + "";
        DataTable dtstatus = objdut.GetDataTable(Query);
        if (dtstatus.Rows.Count > 0)
        {
            if (objdut.GetScalar("select count(*) from member_kyc where kycpartid=1 and regno=" + ViewState["MaxReg"].ToString() + "").ToString() == "1")
            {
                if (Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where kycpartid=1 and regno=" + ViewState["MaxReg"].ToString() + "")) >= 4)
                {
                    chkkycverify.Checked = true;
                    chkkycverify.Enabled = false;
                }
            }
            if (objdut.GetScalar("select count(*) from member_kyc where kycpartid=2 and regno=" + ViewState["MaxReg"].ToString() + "").ToString() == "1")
            {

             string docimgs=   objdut.GetScalar("select isnull( docimage,'') from member_kyc where kycpartid=2 and regno=" + ViewState["MaxReg"].ToString()+"").ToString();
                if(docimgs != null)
                {
                      string[] str;
                string checkpdf = objdut.GetScalar("select docimage from member_kyc where regno='" + ViewState["MaxReg"] + "' and kycPartID= 2 ").ToString();
                str = checkpdf.Split('.');
                if (str[1] == "pdf" || str[1] == "PDF")
                {
                    Image5.ImageUrl = "../images/pdf_icon.png";
                    //docimage.Visible = true;
                    // achdic.HRef = Convert.ToString(checkpdf);
                }
                else
                {
                    Image5.ImageUrl = docimgs.Trim();
                }
                    hf_value.Value = docimgs.Trim();
                }
                else
                {
                    Image5.ImageUrl = "../img/noimage.jpg";
                }
             
                if (Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where kycpartid=2 and regno=" + ViewState["MaxReg"].ToString() + "")) >= 4 && Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where kycpartid=2 and regno=" + ViewState["MaxReg"].ToString() + "")) != 7)
                {
                  string panimg=   objdut.GetScalar("select docimage from member_kyc where kycpartid=2 and regno=" + ViewState["MaxReg"].ToString() + "").ToString();
                  
                    Image5.ImageUrl = panimg;
                
                    chkpanverify.Checked = true;
                    chkpanverify.Enabled = false;
                }
            }
            if (objdut.GetScalar("select count(*) from member_kyc where kycpartid=3 and regno=" + ViewState["MaxReg"].ToString() + "").ToString() == "1")
            {
                string[] str;
                string checkpdf = objdut.GetScalar("select docimage from member_kyc where regno='" + ViewState["MaxReg"] + "' and kycPartID= 3 ").ToString();
                str = checkpdf.Split('.');
                if (str[1] == "pdf" || str[1] == "PDF")
                {
                    Image7.ImageUrl = "../images/pdf_icon.png";
                    //docimage.Visible = true;
                    // achdic.HRef = Convert.ToString(checkpdf);
                }
                else
                {
                    Image7.ImageUrl = objdut.GetScalar("select docimage from member_kyc where kycpartid=3 and regno=" + ViewState["MaxReg"].ToString() + "").ToString();
                }
                ddlAdddocument.SelectedValue = objdut.GetScalar("select isnull(docid,1) from member_kyc where kycpartid=3 and regno=" + ViewState["MaxReg"].ToString() + "").ToString();
                txtaddref.Text = objdut.GetScalar("select docuniqueno from member_kyc where kycpartid=3 and regno=" + ViewState["MaxReg"].ToString() + "").ToString();
                txtaddref.Visible = false;
                if (Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where kycpartid=3 and regno=" + ViewState["MaxReg"].ToString() + "")) >= 4)
                {
                    chkaddverify.Checked = true;
                    chkaddverify.Enabled = false;
                }
            }
            if (objdut.GetScalar("select count(*) from member_kyc where kycpartid=4 and regno=" + ViewState["MaxReg"].ToString() + "").ToString() == "1")
            {
                string[] str;
                string checkpdf = objdut.GetScalar("select docimage from member_kyc where regno='" + ViewState["MaxReg"] + "' and kycPartID= 4 ").ToString();
                str = checkpdf.Split('.');
                if (str[1] == "pdf" || str[1] == "PDF")
                {
                    Image6.ImageUrl = "../images/pdf_icon.png";
                    //docimage.Visible = true;
                    // achdic.HRef = Convert.ToString(checkpdf);
                }
                else
                {
                    Image6.ImageUrl = objdut.GetScalar("select docimage from member_kyc where kycpartid=4 and regno=" + ViewState["MaxReg"].ToString() + "").ToString();
                }
                ddlidentity.SelectedValue = objdut.GetScalar("select isnull(docid,1) from member_kyc where kycpartid=4 and regno=" + ViewState["MaxReg"].ToString() + "").ToString();
                txtIrefrenceno.Text = objdut.GetScalar("select docuniqueno from member_kyc where kycpartid=4 and regno=" + ViewState["MaxReg"].ToString() + "").ToString();
                if (Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where kycpartid=4 and regno=" + ViewState["MaxReg"].ToString() + "")) >= 4)
                {
                    ckhidverify.Checked = true;
                    ckhidverify.Enabled = false;
                }
            }
            if (objdut.GetScalar("select count(*) from member_kyc where kycpartid=5 and regno=" + ViewState["MaxReg"].ToString() + "").ToString() == "1")
            {
                string[] str;
                string checkpdf = objdut.GetScalar("select docimage from member_kyc where regno='" + ViewState["MaxReg"] + "' and kycPartID= 5 ").ToString();
                str = checkpdf.Split('.');
                if (str[1] == "pdf" || str[1] == "PDF")
                {
                    Image9.ImageUrl = "../images/pdf_icon.png";
                    //docimage.Visible = true;
                   // achdic.HRef = Convert.ToString(checkpdf);
                }
                else
                {
                   // Image9.ImageUrl = "../images/pdf_icon.png";
                    Image9.ImageUrl = objdut.GetScalar("select docimage from member_kyc where kycpartid=5 and regno=" + ViewState["MaxReg"].ToString() + "").ToString();
                }
               
                txtPassRefno.Text = objdut.GetScalar("select docuniqueno from member_kyc where kycpartid=5 and regno=" + ViewState["MaxReg"].ToString() + "").ToString();
                if (Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where kycpartid=5 and regno=" + ViewState["MaxReg"].ToString() + "")) >= 4)
                {
                    chkbankverify.Checked = true;
                    chkbankverify.Enabled = false;
                }
            }
        }
    }
    private void bindDocuments(string regno)
    {
        // string Query = "Select isnull(k.D_size , 0)  as 'Size', k.active ,  k.Url , d.doc_name , d.docid , isnull(k.D_name , '') as 'FileName'    , isnull(  k.regno  , 0 )   as 'regno' from Document d  left outer join KYCUploadDocuments k  on d.docid = k.docid where d.Active=1 and k.active=1  and k.regno='" + regno + "' or k.regno is null";
        string Query = "select refrence= case when dd.kycpartid=2 then isnull(dd.docuniqueno,'') else ''   end  ,* from KYC_Part_Master d join member_kyc dd on d.partid=dd.kycpartid and dd.regno=" + ViewState["MaxReg"].ToString() + "";
        _datatable = objdut.GetDataTable(Query);
        DocRepeater1.DataSource = _datatable;
        DocRepeater1.DataBind();
        _datatable.Dispose();
        bindAll();
    }

    protected void Button1_Click(object sender, EventArgs e)
    {

    }
    protected void DocRepeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            HiddenField hfdocid = e.Item.FindControl("hfdocid") as HiddenField;
            HtmlAnchor hrf = e.Item.FindControl("hrf") as HtmlAnchor;
            HtmlAnchor AnchorImage1 = e.Item.FindControl("AnchorImage1") as HtmlAnchor;
            Label imagestaus = e.Item.FindControl("imagestaus") as Label;
            Label lblDocname = e.Item.FindControl("lblDocname") as Label;
            Image docimage = e.Item.FindControl("docimage") as Image;
            Image selfattest = e.Item.FindControl("selfattest") as Image;
            Image verify = e.Item.FindControl("verify") as Image;
            Image received = e.Item.FindControl("received") as Image;
            Label lblrefrenceno = e.Item.FindControl("lblrefrenceno") as Label;
            HtmlAnchor achdic = e.Item.FindControl("achdic") as HtmlAnchor;
            if (hfdocid.Value == "1")
            {
                if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + ViewState["MaxReg"] + " and kycpartid=1").ToString()) > 0)
                {
                    docimage.Visible = true;
                    docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString();
                    AnchorImage.Target = "_blank";
                    AnchorImage.HRef = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString();
                    int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,1) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=1"));
                    if (status < 6)
                    {
                        string Docimg = objdut.GetScalar("select isnull(docimage,'') from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=1").ToString();
                        if(Docimg == null)
                        {
                            docimage.ImageUrl = "../images/pdficon.png";
                            docimage.Visible = true;
                        }
                        else
                        {
                            docimage.ImageUrl =Docimg;
                            docimage.Visible = true;
                            achdic.HRef = Convert.ToString(Docimg);
                        }
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        AnchorImage1.HRef = ConfigurationManager.AppSettings["webRoot"].ToString() + "pdfdownload/Download.aspx?type=KYCForm&id=" + ViewState["MaxReg"].ToString();
                        if (status == 1)
                        {
                            docimage.Visible = false;
                            imagestaus.Visible = true;
                            hrf.Attributes["bubbletooltip1"] = "KYC FORM IS NOT UPDATED";
                            selfattest.ImageUrl = "~/img/wrongImg.jpg";
                            selfattest.ToolTip = "Document Not Self Approved";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 2)
                        {
                            //hrf.InnerText = "Updated";
                            hrf.Attributes["bubbletooltip1"] = "KYC FORM IS UPDATED BUT NOT SELF APPROVED";
                            selfattest.ImageUrl = "~/img/wrongImg.jpg";
                            selfattest.ToolTip = "Document Not Self Approved By Member";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 3)
                        {
                            //hrf.InnerText = "Self Approved";
                            hrf.Attributes["bubbletooltip1"] = "KYC FORM SELF APPROVED BY MEMBER NOW VERIFY/RECEIVE FORM";
                            selfattest.ImageUrl = "~/img/correctImg.jpg";
                            selfattest.ToolTip = "Document Self Approved By Member";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 4)
                        {
                            //hrf.InnerText = "Verified";
                            hrf.Attributes["bubbletooltip1"] = "KYC FORM VERIFIED BY ADMIN";
                            selfattest.ImageUrl = "~/img/correctImg.jpg";
                            selfattest.ToolTip = "Document Self Approved By Member";
                            verify.ImageUrl = "~/img/correctImg.jpg";
                            verify.ToolTip = "Document Verified By Admin";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                    }
                    else
                    {
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        hrf.Attributes["bubbletooltip1"] = "KYC FORM VERIFIED BY ADMIN";
                        docimage.ImageUrl = "../images/pdficon.png";
                        docimage.Visible = true;
                        selfattest.ImageUrl = "~/img/correctImg.jpg";
                        selfattest.ToolTip = "Document Self Approved By Member";
                        verify.ImageUrl = "~/img/correctImg.jpg";
                        verify.ToolTip = "Document Verified By Admin";
                        received.ImageUrl = "~/img/correctImg.jpg";
                        received.ToolTip = "Received Hard Copy By Admin";

                       
                    }
                    int j = Convert.ToInt32(objdut.GetScalar("select count(docuniqueno) from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID=1").ToString());
                    if (j < 1)
                    {
                      //  lblrefrenceno.Text = objdut.GetScalar("select loginid from member_master where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' ").ToString();

                    }
                    int i = Convert.ToInt32( objdut.GetScalar("select statusid from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString());
                    if(i >1)
                    {
                        string[] str;
                        string checkpdf = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString();
                        str = checkpdf.Split('.');
                        if (str[1] == "pdf" || str[1] == "PDF")
                        {
                            docimage.ImageUrl = "../images/pdf_icon.png";
                            docimage.Visible = true;
                            achdic.HRef = Convert.ToString(checkpdf);
                        }
                        else
                        {
                            docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "' ").ToString();
                        }
                    }
                   
                 
                  
                }
                else
                {
                    bindAll();
                    hrf.InnerText = "Not Update";
                    //hrf.HRef = "#myModal" + hfdocid.Value;
                    hrf.Attributes["bubbletooltip1"] = "KYC FORM IS NOT UPDATE BY MEMBER";
                    selfattest.ImageUrl = "~/img/wrongImg.jpg";
                    selfattest.ToolTip = "Document Not Self Approved";
                    docimage.ImageUrl = "../img/noimage.jpg";
                    docimage.Visible = true;
                    verify.ImageUrl = "~/img/wrongImg.jpg";
                    verify.ToolTip = "Document Not Verified Yet";
                    received.ImageUrl = "~/img/wrongImg.jpg";
                    received.ToolTip = "Not Received Hard Copy";
                }
            }
            if (hfdocid.Value == "2")
            {
                if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + ViewState["MaxReg"] + " and kycpartid='" + hfdocid.Value + "'")) > 0)
                {
                    int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,1) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid='" + hfdocid.Value + "'"));
                    if (status < 6)
                    {
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        if (objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid='" + hfdocid.Value + "'").ToString() == "")
                        {
                            //imagestaus.Visible = true;
                            docimage.Visible = true;
                            docimage.ImageUrl = "../images/ap.jpg";
                        }
                        else
                        {
                            imagestaus.Visible = false;
                            docimage.Visible = true;
                            docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                            AnchorImage1.HRef = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                            achdic.HRef = Convert.ToString(objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString());
                        }
                        if (status == 1)
                        {
                            docimage.Visible = false;
                            imagestaus.Visible = true;
                            hrf.Attributes["bubbletooltip1"] = "PAN No. IS NOT UPDATED";
                            selfattest.ImageUrl = "~/img/wrongImg.jpg";
                            selfattest.ToolTip = "Document Not Self Approved";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 2)
                        {
                            //hrf.InnerText = "Updated";
                            hrf.Attributes["bubbletooltip1"] = "PAN No. IS UPDATED BUT NOT SELF APPROVED";
                            selfattest.ImageUrl = "~/img/wrongImg.jpg";
                            selfattest.ToolTip = "Document Not Self Approved By Member";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 3)
                        {
                            //hrf.InnerText = "Self Approved";
                            hrf.Attributes["bubbletooltip1"] = "PAN No. SELF APPROVED BY MEMBER";
                            selfattest.ImageUrl = "~/img/correctImg.jpg";
                            selfattest.ToolTip = "Document Self Approved By Member";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 4)
                        {
                            //hrf.InnerText = "Verified";
                            hrf.Attributes["bubbletooltip1"] = "PAN No. VERIFIED BY ADMIN";
                            selfattest.ImageUrl = "~/img/correctImg.jpg";
                            selfattest.ToolTip = "Document Self Approved By Member";
                            verify.ImageUrl = "~/img/correctImg.jpg";
                            verify.ToolTip = "Document Verified By Admin";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }

                        int i = Convert.ToInt32(objdut.GetScalar("select statusid from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString());
                        if (i > 1)
                        {
                            string[] str;
                            string checkpdf = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString();
                            str = checkpdf.Split('.');
                            if (str[1] == "pdf" || str[1] == "PDF")
                            {
                                docimage.ImageUrl = "../images/pdf_icon.png";
                                docimage.Visible = true;
                                achdic.HRef = Convert.ToString(checkpdf);
                            }
                            else
                            {
                                docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "' ").ToString();
                            }
                        }
                   
                    }
                    else if (status == 7)
                    {
                        //imagestaus.Visible = true;
                        //imagestaus.Text = "A/F";
                        docimage.Visible = true;
                        docimage.ImageUrl = "../images/ap.jpg";
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        hrf.Attributes["bubbletooltip1"] = "PAN No. IS NOT UPDATED BUT SELF APPROVED BY MEMBER FOR PAYMENT RELEASE";
                        selfattest.ImageUrl = "~/img/correctImg.jpg";
                        selfattest.ToolTip = "Document Self Approved By Member";
                        verify.ImageUrl = "~/img/wrongImg.jpg";
                        verify.ToolTip = "Document Not Verified Yet";
                        received.ImageUrl = "~/img/wrongImg.jpg";
                        received.ToolTip = "Not Received Hard Copy";
                    }
                    else
                    {
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        hrf.Attributes["bubbletooltip1"] = "PAN No. VERIFIED AND RECEIVED H/C BY ADMIN";
                        selfattest.ImageUrl = "~/img/correctImg.jpg";
                        selfattest.ToolTip = "Document Self Approved By Member";
                        verify.ImageUrl = "~/img/correctImg.jpg";
                        verify.ToolTip = "Document Verified By Admin";
                        received.ImageUrl = "~/img/correctImg.jpg";
                        docimage.Visible = true;
                        int resultss = Convert.ToInt32(objdut.GetScalar("select count(*) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString());
                        if (resultss > 0)
                        {
                            docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                            received.ToolTip = "Received Hard Copy By Admin";
                        }
                    }
                }
                else
                {
                    bindAll();
                    hrf.InnerText = "Not Update";
                    hrf.HRef = "#myModal" + hfdocid.Value;
                    hrf.Attributes["bubbletooltip1"] = "PANCARD IS NOT UPDATE BY MEMBER";
                    docimage.ImageUrl = "../img/noimage.jpg";
                    docimage.Visible = true;
                    selfattest.ImageUrl = "~/img/wrongImg.jpg";
                    selfattest.ToolTip = "Document Not Self Approved";
                    verify.ImageUrl = "~/img/wrongImg.jpg";
                    verify.ToolTip = "Document Not Verified Yet";
                    received.ImageUrl = "~/img/wrongImg.jpg";
                    received.ToolTip = "Not Received Hard Copy";
                }
            }
            if (hfdocid.Value == "3")
            {
                if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + ViewState["MaxReg"] + " and kycpartid='" + hfdocid.Value + "'")) > 0)
                {
                    int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,1) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid='" + hfdocid.Value + "'"));
                    if (status < 6)
                    {
                        docimage.Visible = true;
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                        AnchorImage1.HRef = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                        achdic.HRef = Convert.ToString(objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString());
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        if (status == 1)
                        {
                            docimage.Visible = false;
                            imagestaus.Visible = true;
                            hrf.Attributes["bubbletooltip1"] = "ADDRESS IS NOT UPDATED";
                            selfattest.ImageUrl = "~/img/wrongImg.jpg";
                            selfattest.ToolTip = "Document Not Self Approved";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 2)
                        {
                            hrf.Attributes["bubbletooltip1"] = "ADDRESS IS UPDATED BUT NOT SELF APPROVED";
                            selfattest.ImageUrl = "~/img/wrongImg.jpg";
                            selfattest.ToolTip = "Document Not Self Approved By Member";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 3)
                        {
                            hrf.Attributes["bubbletooltip1"] = "ADDRESS SELF APPROVED BY MEMBER";
                            selfattest.ImageUrl = "~/img/correctImg.jpg";
                            selfattest.ToolTip = "Document Self Approved By Member";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 4)
                        {
                            hrf.Attributes["bubbletooltip1"] = "ADDRESS VERIFIED BY ADMIN";
                            selfattest.ImageUrl = "~/img/correctImg.jpg";
                            selfattest.ToolTip = "Document Self Approved By Member";
                            verify.ImageUrl = "~/img/correctImg.jpg";
                            verify.ToolTip = "Document Verified By Admin";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        int i = Convert.ToInt32(objdut.GetScalar("select statusid from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString());
                        if (i > 1)
                        {
                            string[] str;
                            string checkpdf = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "' ").ToString();
                            str = checkpdf.Split('.');
                            try
                            {
                                if (str[1] == "pdf" || str[1] == "PDF")
                                {
                                    docimage.ImageUrl = "../images/pdf_icon.png";
                                    docimage.Visible = true;
                                    achdic.HRef = Convert.ToString(checkpdf);
                                }
                                else
                                {
                                    docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString();
                                }
                            }
                            catch
                            {

                            }
                            
                        }
                   
                    }
                    else
                    {
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        hrf.Attributes["bubbletooltip1"] = "ADDRESS VERIFIED BY ADMIN";
                        selfattest.ImageUrl = "~/img/correctImg.jpg";
                        docimage.Visible = true;
                        AnchorImage1.HRef = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                        selfattest.ToolTip = "Document Self Approved By Member";
                        verify.ImageUrl = "~/img/correctImg.jpg";
                        verify.ToolTip = "Document Verified By Admin";
                        received.ImageUrl = "~/img/correctImg.jpg";
                        received.ToolTip = "Received Hard Copy By Admin";
                    }
                }
                else
                {
                    bindAll();
                    hrf.InnerText = "Not Update";
                    //hrf.HRef = "#myModal" + hfdocid.Value;
                    hrf.Attributes["bubbletooltip1"] = "ADDRESS DETAILS IS NOT UPDATE BY MEMBER";
                    selfattest.ImageUrl = "~/img/wrongImg.jpg";
                    selfattest.ToolTip = "Document Not Self Approved";
                    docimage.ImageUrl = "../img/noimage.jpg";
                    docimage.Visible = true;
                    verify.ImageUrl = "~/img/wrongImg.jpg";
                    verify.ToolTip = "Document Not Verified Yet";
                    received.ImageUrl = "~/img/wrongImg.jpg";
                    received.ToolTip = "Not Received Hard Copy";
                }
            }
            if (hfdocid.Value == "4")
            {
                if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + ViewState["MaxReg"] + " and kycpartid='" + hfdocid.Value + "'")) > 0)
                {
                    int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,1) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid='" + hfdocid.Value + "'"));
                    if (status < 6)
                    {
                        docimage.Visible = true;
                        AnchorImage1.HRef = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                        achdic.HRef = Convert.ToString(objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString());
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        if (status == 1)
                        {
                            docimage.Visible = false;
                            imagestaus.Visible = true;
                            hrf.Attributes["bubbletooltip1"] = "ID PROOF IS NOT UPDATED";
                            selfattest.ImageUrl = "~/img/wrongImg.jpg";
                            selfattest.ToolTip = "Document Not Self Approved";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 2)
                        {

                            hrf.Attributes["bubbletooltip1"] = "ID PROOF IS UPDATED BUT NOT SELF APPROVED";
                            selfattest.ImageUrl = "~/img/wrongImg.jpg";
                            selfattest.ToolTip = "Document Not Self Approved By Member";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 3)
                        {

                            hrf.Attributes["bubbletooltip1"] = "ID PROOF SELF APPROVED BY MEMBER";
                            selfattest.ImageUrl = "~/img/correctImg.jpg";
                            selfattest.ToolTip = "Document Self Approved By Member";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 4)
                        {

                            hrf.Attributes["bubbletooltip1"] = "ID PROOF VERIFIED BY ADMIN";
                            selfattest.ImageUrl = "~/img/correctImg.jpg";
                            selfattest.ToolTip = "Document Self Approved By Member";
                            verify.ImageUrl = "~/img/correctImg.jpg";
                            verify.ToolTip = "Document Verified By Admin";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        int i = Convert.ToInt32(objdut.GetScalar("select statusid from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString());
                        if (i > 1)
                        {
                            string[] str;
                            string checkpdf = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "' ").ToString();
                            str = checkpdf.Split('.');
                            if (str[1] == "pdf" || str[1] == "PDF")
                            {
                                docimage.ImageUrl = "../images/pdf_icon.png";
                                docimage.Visible = true;
                                achdic.HRef = Convert.ToString(checkpdf);
                            }
                            else
                            {
                                docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "' ").ToString();
                            }
                        }
                   
                    }
                    else
                    {
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        hrf.Attributes["bubbletooltip1"] = "ID PROOF VERIFIED AND RECEIVED H/C BY ADMIN";
                        selfattest.ImageUrl = "~/img/correctImg.jpg";
                        selfattest.ToolTip = "Document Self Approved By Member";
                        verify.ImageUrl = "~/img/correctImg.jpg";
                        verify.ToolTip = "Document Verified By Admin";
                        received.ImageUrl = "~/img/correctImg.jpg";
                        received.ToolTip = "Received Hard Copy By Admin";
                        docimage.Visible = true;
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                    }
                }
                else
                {
                    bindAll();
                    hrf.InnerText = "Not Update";
                    //hrf.HRef = "#myModal" + hfdocid.Value;
                    hrf.Attributes["bubbletooltip1"] = "ID PROOF NOT UPDATE BY MEMBER";
                    docimage.ImageUrl = "../img/noimage.jpg";
                    docimage.Visible = true;
                    selfattest.ImageUrl = "~/img/wrongImg.jpg";
                    selfattest.ToolTip = "Document Not Self Approved";
                    verify.ImageUrl = "~/img/wrongImg.jpg";
                    verify.ToolTip = "Document Not Verified Yet";
                    received.ImageUrl = "~/img/wrongImg.jpg";
                    received.ToolTip = "Not Received Hard Copy";
                }
            }
            if (hfdocid.Value == "5")
            {
                if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + ViewState["MaxReg"] + " and kycpartid='" + hfdocid.Value + "'")) > 0)
                {
                    int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,1) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid='" + hfdocid.Value + "'"));
                    if (status < 6)
                    {
                        docimage.Visible = true;
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        achdic.HRef = Convert.ToString(objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString());
                        AnchorImage1.HRef = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                        if (status == 1)
                        {
                            docimage.Visible = false;
                            imagestaus.Visible = true;
                            hrf.Attributes["bubbletooltip1"] = "BANK DETAILS IS NOT UPDATED";
                            selfattest.ImageUrl = "~/img/wrongImg.jpg";
                            selfattest.ToolTip = "Document Not Self Approved";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 2)
                        {
                            hrf.Attributes["bubbletooltip1"] = "BANK DETAILS IS UPDATED BUT NOT SELF APPROVED";
                            selfattest.ImageUrl = "~/img/wrongImg.jpg";
                            selfattest.ToolTip = "Document Not Self Approved By Member";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 3)
                        {
                            hrf.Attributes["bubbletooltip1"] = "BANK DETAILS SELF APPROVED BY MEMBER";
                            selfattest.ImageUrl = "~/img/correctImg.jpg";
                            selfattest.ToolTip = "Document Self Approved By Member";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 4)
                        {
                            hrf.Attributes["bubbletooltip1"] = "BANK DETAILS VERIFIED BY ADMIN";
                            selfattest.ImageUrl = "~/img/correctImg.jpg";
                            selfattest.ToolTip = "Document Self Approved By Member";
                            verify.ImageUrl = "~/img/correctImg.jpg";
                            verify.ToolTip = "Document Verified By Admin";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        int i = Convert.ToInt32(objdut.GetScalar("select statusid from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString());
                        if (i > 1)
                        {
                            string[] str;
                            string checkpdf = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "' ").ToString();
                            str = checkpdf.Split('.');
                            if (str[1] == "pdf" || str[1] == "PDF")
                            {
                                docimage.ImageUrl = "../images/pdf_icon.png";
                                docimage.Visible = true;
                                achdic.HRef = Convert.ToString(checkpdf);
                            }
                            else
                            {
                                docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(ViewState["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString();
                            }
                        }
                   
                    }
                    else
                    {
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        hrf.Attributes["bubbletooltip1"] = "BANK DETAILS VERIFIED AND RECEIVED H/C BY ADMIN";
                        selfattest.ImageUrl = "~/img/correctImg.jpg";
                        docimage.Visible = true;
                        AnchorImage1.HRef = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and docimage<>'' and kycpartid='" + hfdocid.Value + "'").ToString();
                        selfattest.ToolTip = "Document Self Approved By Member";
                        verify.ImageUrl = "~/img/correctImg.jpg";
                        verify.ToolTip = "Document Verified By Admin";
                        received.ImageUrl = "~/img/correctImg.jpg";
                        received.ToolTip = "Received Hard Copy By Admin";
                    }
                }
                else
                {
                    bindAll();
                    hrf.InnerText = "Not Update";
                    //hrf.HRef = "#myModal" + hfdocid.Value;
                    hrf.Attributes["bubbletooltip1"] = "BANK DETAILS IS NOT UPDATE BY MEMBER";
                    docimage.ImageUrl = "../img/noimage.jpg";
                    docimage.Visible = true;
                    selfattest.ImageUrl = "~/img/wrongImg.jpg";
                    selfattest.ToolTip = "Document Not Self Approved";
                    verify.ImageUrl = "~/img/wrongImg.jpg";
                    verify.ToolTip = "Document Not Verified Yet";
                    received.ImageUrl = "~/img/wrongImg.jpg";
                    received.ToolTip = "Not Received Hard Copy";
                }
            }

            string hint = Convert.ToString(lblDocname.Text).Trim();
            if (hint == "KYC Form")
            {
                lblDocname.Text = "Photo";
            }
            if (hint == "Pan Card")
            {
                lblDocname.Text = "Pan Card Proof";
            }
            if (hint == "Address")
            {
                lblDocname.Text = "Address Proof";
            }
            if (hint == "Identity Card")
            {
                lblDocname.Text = "Identity Proof";
            }
            if (hint == "Bank Account Details")
            {
                lblDocname.Text = "Bank Account Proof";
            }
        }
    }
    protected void btnupdatepan_Click(object sender, EventArgs e)
    {
        int check = 0;
        if (chkpanreceived.Checked == true && chkpanverify.Checked == true && RejectCheckBox2.Checked == false)
        {
            check = 6;
            statusname = "Received";
        }
        else if (chkpanverify.Checked == true && chkpanreceived.Checked == false && RejectCheckBox2.Checked == false)
        {
            check = 4;
            statusname = "Verified";
        }
        else if (chkpanreceived.Checked == true && chkpanverify.Checked == false && RejectCheckBox2.Checked == false)
        {
            check = 6;
            statusname = "Received";
        }
        else if (chkpanreceived.Checked == false && chkpanverify.Checked == false && RejectCheckBox2.Checked == true)
        {
            check = 1;
            statusname = "Rejected";
        }
        if (check > 0)
        {
            int intResult = objdut.ExecuteSql("Update member_kyc set verifydate=getdate(),receivedate=getdate(),docuniqueno='" + txtpan.Text.Trim().ToUpper() + "',statusid=" + check + ",statusname='" + statusname + "' where kycpartid=2 and regno=" + ViewState["MaxReg"].ToString() + "");
            if (intResult > 0)
            {

                int payid = Convert.ToInt32(objdut.GetScalar("select isnull(max(payid),1) from payout"));
                //    SqlParameter[] param = new SqlParameter[2];
                //    param[0] = new SqlParameter("@mregno", SqlDbType.Int);
                //    param[0].Value = Convert.ToInt32(ViewState["MaxReg"].ToString());
                //    param[1] = new SqlParameter("@mpayid", SqlDbType.Int);
                //    param[1].Value = Convert.ToInt32(ViewState["MaxReg"].ToString());
                //    int res = objdut.ExecuteSqlSP(param, "sp_ManageBank");
                //if (payid > 0)
                //{

                //    string _connection = ConfigurationManager.AppSettings["ConnectionString"].ToString();
                //    string strConnection = _connection;
                //    using (SqlConnection con = new SqlConnection(strConnection))
                //    {
                //        using (SqlCommand cmd = new SqlCommand("sp_checkNewtdsapplicable", con))
                //        {
                //            cmd.CommandType = CommandType.StoredProcedure;

                //            cmd.Parameters.Add("@mpayid", SqlDbType.VarChar).Value = payid;
                //            cmd.Parameters.Add("@mregno", SqlDbType.VarChar).Value = ViewState["MaxReg"].ToString();

                //            con.Open();
                //            cmd.ExecuteNonQuery();
                //            con.Close();
                //        }
                //    }
                //}

                if(hf_value.Value !="")
                {
                    int updateresult = objdut.ExecuteSql("update member_kyc set docimage='" + hf_value.Value + "' where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=2");
                }
              
                int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "' where regno=" + ViewState["MaxReg"].ToString() + "   ");
                successDiv.Visible = true;
                errorDiv.Visible = false;
                if (check == 6)
                {
                    lblSuccessText.Text = "Upload status: Document Is Verified/Received H/C ! ";
                }
                else if (check == 1)
                {
                    lblSuccessText.Text = "Upload status: Document Is Rejected ! ";
                }
                else
                {
                    lblSuccessText.Text = "Upload status: Document Is Verified! ";
                }
            }
        }
        if (ckhmultiplepan.Checked == true)
        {
            if (txtcountpan.Text.Trim() == "")
            {
                txtcountpan.Text = "1";
            }
            int t = Convert.ToInt32(objdut.GetScalar("select Count(*) from multiple_pancard where regno=" + ViewState["MaxReg"].ToString() + " and isactive=1").ToString());
            if (t == 0)
            {
                int intResult3 = objdut.ExecuteSql("Insert into  multiple_PANcard (regno,PANcard,maximum,used,usedby)  values(" + ViewState["MaxReg"].ToString() + ",'" + txtpan.Text.Trim().ToUpper() + "'," + txtcountpan.Text.Trim() + ",1," + ViewState["MaxReg"].ToString() + ")");
                if (intResult3 > 0)
                {
                }
            }
            else
            {
                int intup = objdut.ExecuteSql("update multiple_PANcard set maximum=" + txtcountpan.Text.Trim() + " where PANcard='" + txtpan.Text.Trim().ToUpper() + "'");
                if (intup > 0)
                {
                }
            }
        }
        int intResult12 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "' where regno=" + ViewState["MaxReg"].ToString() + "");
        ViewState["ddid"] = objdut.GetScalar("select partname from KYC_Part_Master where partid=2  ").ToString();

        if (fupan.PostedFile != null && fupan.PostedFile.FileName != "")
        {
            string fileName = Path.GetFileName(fupan.PostedFile.FileName);
            string ext = System.IO.Path.GetExtension(fupan.PostedFile.FileName);
            string str = Path.GetExtension(fupan.PostedFile.FileName);
            string folder1 = Server.MapPath("~/DocumentImages/PAN");
            string filename1 = ViewState["ddid"].ToString() + "" + ViewState["MaxReg"].ToString() + "" + ext + "";
            string NotesUrl1 = "~/DocumentImages/PAN/" + filename1 + "";
            if (Directory.Exists(folder1))
            {

            }
            else
            {
                Directory.CreateDirectory(folder1);
            }
           fupan.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
           int intResult2 = objdut.ExecuteSql("update member_kyc set docimage='" + NotesUrl1 + "' where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=2");
        }
        else  { 
        
        int intResulted = objdut.ExecuteSql("update member_kyc set docimage='" + hf_value.Value + "' where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=2");
        
        }
        bindDocuments(ViewState["MaxReg"].ToString());
    }
    protected void btnupdatekyc_Click(object sender, EventArgs e)
    {
        //if(txtkycrefrenceno.Text=="")
        //{
        //    lblErrorText.Text = "Please enter document unique no.!!";
        //    return;
        //}
      
        
        int check = 0;
        if (chkkycreceive.Checked == true && chkkycverify.Checked == true && RejectCheckBox1.Checked == false)
        {
            check = 6;
            statusname = "Received";
        }
        else if (chkkycverify.Checked == true && chkkycreceive.Checked == false && RejectCheckBox1.Checked == false)
        {
            check = 4;
            statusname = "Verified";
        }
        else if (chkkycverify.Checked == false && chkkycreceive.Checked == false && RejectCheckBox1.Checked == true)
        {
            check = 1;
            statusname = "Rejected";
        }
        if (check > 0)
        {
            int intResult = objdut.ExecuteSql("Update member_kyc set verifydate=getdate(),receivedate=getdate(),statusid=" + check + ",statusname='" + statusname + "' where kycpartid=1 and regno=" + ViewState["MaxReg"].ToString() + "");
            if (intResult > 0)
            {
                successDiv.Visible = true;
                errorDiv.Visible = false;
                if (check == 6)
                {
                    lblSuccessText.Text = "Upload status: Document Is Verified/Received H/C ! ";
                }
                else if (check == 1)
                {

                    lblSuccessText.Text = "Upload status: Document Is Rejected ! ";
                }
                else
                {
                    lblSuccessText.Text = "Upload status: Document Is Verified! ";
                }
            }
        }
        if (fuphoto.HasFile)
        {
            if (fuphoto.PostedFile != null && fuphoto.PostedFile.FileName != "")
            {
                string fileName = Path.GetFileName(fuphoto.PostedFile.FileName);
                string ext = System.IO.Path.GetExtension(fuphoto.PostedFile.FileName);
                string str = Path.GetExtension(fuphoto.PostedFile.FileName);
                string folder1 = Server.MapPath("~/mImage/");
                string filename1 = ViewState["MaxReg"].ToString() + "" + ext + "";
                string NotesUrl1 = "mImage/" + filename1 + "";
                SqlParameter[] arrParam = new SqlParameter[2];
                arrParam[0] = new SqlParameter("@regno", SqlDbType.BigInt);
                arrParam[0].Value = ViewState["MaxReg"].ToString();

                arrParam[1] = new SqlParameter("@doc", SqlDbType.VarChar, 250);
                if (fuphoto.HasFile)
                {
                    arrParam[1].Value = NotesUrl1;
                    fuphoto.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
                }
                else
                {
                    arrParam[1].Value = "";
                }

                //int intResult = objdut.ExecuteSql(arrParam, "Update member_master Set ProfileImage=@doc where regno=@regno");
                //if (intResult > 0)
                //{

                //}
            }
        }
        
                    Image8.ImageUrl = "~/" + objdut.GetScalar("select profileimage from member_master where regno=" + ViewState["MaxReg"].ToString() + "");
               
        bindDocuments(ViewState["MaxReg"].ToString());
    }
    protected void btnupdateadd_Click(object sender, EventArgs e)
    {
        //if (txtaddref.Text == "")
        //{
        //    lblErrorText.Text = "Please enter document unique no.!!";
        //    return;
        //}
        //if (txtaddref.Text.Length < 5)
        //{
        //    Response.Write("<script language=javascript>alert('Please enter document unique no. greater than equal to 5 digit .!!');</script>");
        //    return;
        //}
        
        int check = 0;
       
        if (chkaddverify.Checked == true && chkaddreceived.Checked == false && RejectCheckBox3.Checked == false)
        {
            check = 4;
            statusname = "Verified";
        }
        else if (chkaddreceived.Checked == true && chkaddverify.Checked == true && RejectCheckBox3.Checked == false)
        {
            check = 6;
            statusname = "Received";
        }
        else if (chkaddreceived.Checked == false && chkaddverify.Checked == false && RejectCheckBox3.Checked == true)
        {
            check = 1;
            statusname = "Rejected";
        }
        if (check > 0)
        {
            int intResult = objdut.ExecuteSql("Update member_kyc set verifydate=getdate(),receivedate=getdate(),statusid=" + check + ",statusname='" + statusname + "' where kycpartid=3 and regno=" + ViewState["MaxReg"].ToString() + "");
            if (intResult > 0)
            {
                successDiv.Visible = true;
                errorDiv.Visible = false;
                if (check == 6)
                {
                    lblSuccessText.Text = "Upload status: Document Is Verified/Received H/C ! ";
                }
                else if (check == 1)
                {
                    lblSuccessText.Text = "Upload status: Document Is Rejected ! ";
                }
                else
                {
                    lblSuccessText.Text = "Upload status: Document Is Verified! ";
                }
            }
        }
        ViewState["ddid"] = objdut.GetScalar("select partname from KYC_Part_Master where partid=3  ").ToString();
        if (fuaddress.PostedFile != null && fuaddress.PostedFile.FileName != "")
        {
            string fileName = Path.GetFileName(fuaddress.PostedFile.FileName);
            string ext = System.IO.Path.GetExtension(fuaddress.PostedFile.FileName);
            string str = Path.GetExtension(fuaddress.PostedFile.FileName);
            string folder1 = Server.MapPath("~/DocumentImages/ADDRESS");
            string filename1 = ViewState["ddid"].ToString() + "" + ViewState["MaxReg"].ToString() + "" + ext + "";
            string NotesUrl1 = "~/DocumentImages/ADDRESS/" + filename1 + "";
            if (Directory.Exists(folder1))
            {

            }
            else
            {
                Directory.CreateDirectory(folder1);
            }
            fuaddress.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
            int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=3"));
            if (Checkexeixt > 0)
            {
                int intResult = objdut.ExecuteSql("Update member_kyc set docimage='" + NotesUrl1 + "',uploaddate=getdate(),docid=" + ddlAdddocument.SelectedValue + ",docname='" + ddlAdddocument.SelectedItem.Text + "',docuniqueno='" + txtaddref.Text.Trim() + "'  where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=3");
                if (intResult > 0)
                {
                    successDiv.Visible = true;
                    errorDiv.Visible = false;
                    lblSuccessText.Text = "Upload status: File uploaded! ";
                }
            }
            else
            {
                int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,docimage,uploaddate,docid,docname,docuniqueno) values (3," + ViewState["MaxReg"].ToString() + ",'" + NotesUrl1 + "',getdate()," + ddlAdddocument.SelectedValue + ",'" + ddlAdddocument.SelectedItem.Text + "','" + txtaddref.Text.Trim() + "')");
                if (intResult > 0)
                {
                    successDiv.Visible = true;
                    errorDiv.Visible = false;
                    lblSuccessText.Text = "Upload status: File uploaded! ";
                }
            }
        }
        bindDocuments(ViewState["MaxReg"].ToString());
    }
    protected void btnIdentitycard_Click(object sender, EventArgs e)
    {
        //if (txtIrefrenceno.Text == "")
        //{
        //    lblErrorText.Text = "Please enter document unique no.!!";
        //    return;
        //}
        //if (txtIrefrenceno.Text.Length < 5)
        //{
        //    Response.Write("<script language=javascript>alert('Please enter document unique no. greater than equal to 5 digit .!!');</script>");
        //    return;
        //}
        int check = 0;
        if (ckhidverify.Checked == true && chkidreceived.Checked == false && RejectCheckBox4.Checked == false)
        {
            check = 4;
            statusname = "Verified";
        }
        else if (chkidreceived.Checked == true && ckhidverify.Checked == true && RejectCheckBox4.Checked == false)
        {
            check = 6;
            statusname = "Received";
        }
        else if (ckhidverify.Checked == false && chkidreceived.Checked == false && RejectCheckBox4.Checked == true)
        {
            check = 1;
            statusname = "Rejected";
        }
        if (check > 0)
        {
            int intResult = objdut.ExecuteSql("Update member_kyc set verifydate=getdate(),receivedate=getdate(),statusid=" + check + ",statusname='" + statusname + "' where kycpartid=4 and regno=" + ViewState["MaxReg"].ToString() + "");
            if (intResult > 0)
            {
                successDiv.Visible = true;
                errorDiv.Visible = false;
                if (check == 6)
                {
                    lblSuccessText.Text = "Upload status: Document Is Verified/Received H/C ! ";
                }
                else if (check == 1)
                {
                    lblSuccessText.Text = "Upload status: Document Is Rejected ! ";
                }
                else
                {
                    lblSuccessText.Text = "Upload status: Document Is Verified! ";
                }
            }
        }
        string DocName = objdut.GetScalar("select partname from KYC_Part_Master where partid=4").ToString();
        if (FileUpload1.PostedFile != null && FileUpload1.PostedFile.FileName != "")
        {
            string fileName = Path.GetFileName(FileUpload1.PostedFile.FileName);
            string ext = System.IO.Path.GetExtension(FileUpload1.PostedFile.FileName);
            string str = Path.GetExtension(FileUpload1.PostedFile.FileName);
            string folder1 = Server.MapPath("~/DocumentImages/Identitycard");
            string filename1 = DocName + "" + ViewState["MaxReg"].ToString() + "" + ext + "";
            string NotesUrl1 = "~/DocumentImages/Identitycard/" + filename1 + "";
            if (Directory.Exists(folder1))
            {

            }
            else
            {
                Directory.CreateDirectory(folder1);
            }
            FileUpload1.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
            int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=4"));
            if (Checkexeixt > 0)
            {
                int intResult = objdut.ExecuteSql("Update member_kyc set docimage='" + NotesUrl1 + "',uploaddate=getdate(),docid=" + ddlidentity.SelectedValue + ",docname='" + ddlidentity.SelectedItem.Text + "',docuniqueno='" + txtIrefrenceno.Text.Trim() + "' where regno=" + ViewState["MaxReg"].ToString() + " and kycpartid=4");
                if (intResult > 0)
                {
                    successDiv.Visible = true;
                    errorDiv.Visible = false;
                    //lblSuccessText.Text = "Upload status: File uploaded! ";
                }
            }
            else
            {
                int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,docimage,uploaddate,docid,docname,docuniqueno) values (4," + ViewState["MaxReg"].ToString() + ",'" + NotesUrl1 + "',getdate()," + ddlidentity.SelectedValue + ",'" + ddlidentity.SelectedItem.Text + "','" + txtIrefrenceno.Text.Trim() + "')");
                if (intResult > 0)
                {
                    successDiv.Visible = true;
                    errorDiv.Visible = false;
                    //lblSuccessText.Text = "Upload status: File uploaded! ";
                }
            }
        }
        bindDocuments(ViewState["MaxReg"].ToString());
    }
    protected void btnaccountdetails_Click(object sender, EventArgs e)
    {
        //if (txtPassRefno.Text == "")
        //{
        //    lblErrorText.Text = "Please enter document unique no.!!";
        //    return;
        //}
        //if(txtPassRefno.Text.Length < 5 )
        //{
        //    Response.Write("<script language=javascript>alert('Please enter document unique no. greater than equal to 5 digit .!!');</script>");           
        //    return;
        //}
        int check = 0;

       
        if (chkbankverify.Checked == true && chkbankreceived.Checked == false && RejectCheckBox5.Checked == false)
        {
            check = 4;
            statusname = "Verified";
        }
        if (chkbankreceived.Checked == true && chkbankverify.Checked == true && RejectCheckBox5.Checked == false)
        {
            check = 6;
            statusname = "Received";
        }
        if (chkbankverify.Checked == false && chkbankreceived.Checked == false && RejectCheckBox5.Checked == true)
        {
            check = 1;
            statusname = "Rejected";
        }
        if (check > 0)
        {
            int intResult = objdut.ExecuteSql("Update member_kyc set verifydate=getdate(),receivedate=getdate(),statusid=" + check + ",statusname='" + statusname + "' where kycpartid=5 and regno=" + ViewState["MaxReg"].ToString() + "");
            if (intResult > 0)
            {
                int iac = objdut.ExecuteSql("update member_master set corebank='" + hdfbank.Value.Trim() + "',nameonaccount='" + txtaccname.Text.Trim() + "',accountno='" + txtaccountno.Text.Trim() + "',ifsccode='" + txtifsccode.Text.Trim() + "',branchcode='" + hdfbranch.Value.Trim() + "'  where regno='" + Convert.ToString(ViewState["MaxReg"]) + "'");
                if (iac > 0)
                {
                    successDiv.Visible = true;
                    errorDiv.Visible = false;
                    lblSuccessText.Text = "Update status: Account details successfully updated !! ";
                }
                else
                {
                    errorDiv.Visible = true;
                    successDiv.Visible = false;
                    lblErrorText.Text = "Update status: Some technical problem !!.";
                    return;
                }
                successDiv.Visible = true;
                errorDiv.Visible = false;
                if (check == 6)
                {
                    lblSuccessText.Text = "Upload status: Document Is Verified/Received H/C ! ";
                }
                else if (check == 1)
                {
                    lblSuccessText.Text = "Upload status: Document Is Rejected ! ";
                }
                else
                {
                    lblSuccessText.Text = "Upload status: Document Is Verified! ";
                }
            }
        }
        bindDocuments(ViewState["MaxReg"].ToString());
    }
    protected void Image8_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void btnback_Click(object sender, EventArgs e)
    {
        Response.Redirect("Kycform1.aspx");
    }
}