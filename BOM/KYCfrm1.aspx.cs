using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Web.UI.HtmlControls;
using System.IO;

public partial class BOM_newKYCstatus : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    DataTable _datatable;
    SqlDataReader sdr;
    DataSet ds;
    string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRoot"].ToString();
    int membersefapproved = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        CheckBox2.Enabled = false;
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("Login.aspx");
        }

        if (!Page.IsPostBack)
        {
            bindbankname();
            tbUrl.Text = webRoot + "KYCFormDownload.aspx?id=" + Session["MaxReg"].ToString();
            bindDocuments(Session["MaxReg"].ToString());

            int regno = Convert.ToInt32(objdut.GetScalar("Select Count(*) from KYCUploadDocuments where docid=1 and regno=" + Session["MaxReg"].ToString() + " and Active=1"));
            if (regno > 0)
            {
                lblststus.Text = "OK";
                lblststus.Visible = false;
            }
            else
            {
                lblststus.Text = "Not OK";
                lblststus.Visible = false;
            }
            tbBranch.Visible = false;
            TBCourior.Visible = false;
            TrChecked.Visible = false;
            hfbutton.HRef = ConfigurationManager.AppSettings["webRoot"].ToString() + "../Download.aspx?type=KYCForm&id=" + Session["MaxReg"].ToString();
			bindAll();
        }
    }
    protected void bindAll()
    {
        DataTable dt = objdut.GetDataTable("select documentname,docid from kyc_doc_master where isactive=1 and idfor in(1,2,3)");
        ddlAdddocument.DataSource = dt;
        ddlAdddocument.DataTextField = "documentname";
        ddlAdddocument.DataValueField = "docid";
        ddlAdddocument.DataBind();
        ddlAdddocument.Items.Insert(0, new ListItem("Select", "0"));
        DataTable dt1 = objdut.GetDataTable("select documentname,docid from kyc_doc_master where isactive=1 and idfor in(1,3)");
        ddlidentity.DataSource = dt1;
        ddlidentity.DataTextField = "documentname";
        ddlidentity.DataValueField = "docid";
        ddlidentity.DataBind();
        ddlidentity.Items.Insert(0, new ListItem("Select", "0"));
        if (Convert.ToInt32(objdut.GetScalar("select isnull(docid,0) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=3")) > 0)
        {
            ddlAdddocument.SelectedValue = objdut.GetScalar("select isnull(docid,0) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=3").ToString();
            txtaddref.Text = objdut.GetScalar("select docuniqueno from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=3").ToString();
        }
        if (Convert.ToInt32(objdut.GetScalar("select isnull(docid,0) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=4")) > 0)
        {
            ddlidentity.SelectedValue = objdut.GetScalar("select isnull(docid,0) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=4").ToString();
            txtIrefrenceno.Text = objdut.GetScalar("select docuniqueno from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=4").ToString();
        }
        ds = objdut.GetDataSet("select name=(fname+' '+isnull(lname,'')),* from member_master where regno=" + Session["MaxReg"].ToString() + "");
        if (ds.Tables[0].Rows.Count >= 0)
        {
            if (ds.Tables[0].Rows[0]["loginid"].ToString() == "")
            { }
            else
            {
                txtkycrefrenceno.Text = ds.Tables[0].Rows[0]["loginid"].ToString();
                txtkycrefrenceno.Enabled = false;

            }
            if (ds.Tables[0].Rows[0]["mempan"].ToString() == "")
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "chkfradioo", "chkfradioo();", true);
            }
            else
            {
                txtpan.Text = ds.Tables[0].Rows[0]["mempan"].ToString();
                ScriptManager.RegisterStartupScript(this, GetType(), "chkfradio", "chkfradio();", true);
            }
            if (ds.Tables[0].Rows[0]["address"].ToString() == "NULL")
            { }
            else
            {
                txtaddress.Text = ds.Tables[0].Rows[0]["address"].ToString();
            }
            if (ds.Tables[0].Rows[0]["sid"].ToString() == "")
            { }
            else
            {
                txtstate.Text = Convert.ToString(objdut.GetScalar("select statename from state where sid='" + ds.Tables[0].Rows[0]["sid"].ToString() + "' and sactive=1"));
            }
            if (ds.Tables[0].Rows[0]["district"].ToString() == "")
            {
                txtdistrict.Text = " ";
            }
            else
            {
                txtdistrict.Text = ds.Tables[0].Rows[0]["distname"].ToString();
            }
            if (ds.Tables[0].Rows[0]["pincode"].ToString() == "")
            { }
            else
            {
                txtpincode.Text = ds.Tables[0].Rows[0]["pincode"].ToString();//Convert.ToString(objdut.GetScalar("select pincode from city where ctid='" + ds.Tables[0].Rows[0]["ctid"].ToString() + "' and active=1"));
            }
            if (ds.Tables[0].Rows[0]["bank_id"].ToString() == "0")
            {
                bindbankname();
            }
            else
            {
                ddlbankname.SelectedValue = ds.Tables[0].Rows[0]["bank_id"].ToString();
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
            {
                txtcity.Text = " ";
            }
            else
            {
                txtcity.Text = ds.Tables[0].Rows[0]["ocity"].ToString();
            }
        }
    }
    private void bindDocuments(string regno)
    {

        // string Query = "Select isnull(k.D_size , 0)  as 'Size', k.active ,  k.Url , d.doc_name , d.docid , isnull(k.D_name , '') as 'FileName'    , isnull(  k.regno  , 0 )   as 'regno' from Document d  left outer join KYCUploadDocuments k  on d.docid = k.docid where d.Active=1 and k.active=1  and k.regno='" + regno + "' or k.regno is null";
        string Query = "select refrence=isnull(dd.docuniqueno,'N/A'),* from KYC_Part_Master d join member_kyc dd on d.partid=dd.kycpartid and d.isactive=1 and dd.regno=" + Session["MaxReg"] + "";
        _datatable = objdut.GetDataTable(Query);
        DocRepeater1.DataSource = _datatable;
        DocRepeater1.DataBind();
        _datatable.Dispose();
    }
    protected void DocRepeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            HiddenField hfdocid = e.Item.FindControl("hfdocid") as HiddenField;
            HtmlAnchor hrf = e.Item.FindControl("hrf") as HtmlAnchor;
            Label imagestaus = e.Item.FindControl("imagestaus") as Label;
            Image docimage = e.Item.FindControl("docimage") as Image;

            Image verify = e.Item.FindControl("verify") as Image;
            Image received = e.Item.FindControl("received") as Image;
            CheckBox CheckBox1 = (CheckBox)e.Item.FindControl("CheckBox1");
            if (Convert.ToInt32(objdut.GetScalar("select count(*) from member_kyc where statusid>=3 and regno='" + Convert.ToString(Session["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'")) > 0)
            {
                if (Convert.ToInt32(objdut.GetScalar("select count(*) from member_kyc where statusid<>7 and regno='" + Convert.ToString(Session["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'")) > 0)
                {
                    CheckBox1.Checked = true;
                    CheckBox1.Enabled = false;
                }
            }


            if (Convert.ToInt32(objdut.GetScalar("select count(*) from member_kyc where regno='" + Convert.ToString(Session["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "' and isnull(docimage,'')<>''")) > 0)
            {
                // AnchorImage.Target = "_blank";
                //AnchorImage.HRef = objdut.GetScalar("select docimage from member_kyc where regno='" + Convert.ToString(Session["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'").ToString();
            }
            if (hfdocid.Value == "1")
            {
                Image profileimage = e.Item.FindControl("profileimage") as Image;
                HtmlGenericControl div1 = e.Item.FindControl("prid") as HtmlGenericControl;

                if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + Session["MaxReg"] + " and isnull(docimage,'')<>'' and kycpartid=1")) > 0)
                {
                    int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=1"));
                    if (status < 6)
                    {
                        bindAll();
                        if (status > 1)
                        {
                            string url = objdut.GetScalar("select docimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=1").ToString();
                            string url1 = objdut.GetScalar("select profileimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=1").ToString();
                            docimage.ImageUrl = url;
                            docimage.Visible = true;
                            div1.Visible = true;
                            profileimage.ImageUrl = url1;
                            profileimage.Visible = true;
                        }
                        //docimage.ImageUrl = "../images/pdficon.png";
                        //docimage.Visible = true;
                        if (status == 1)
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            hrf.Attributes["bubbletooltip1"] = "KYC FORM IS NOT UPDATED";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 2)
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            hrf.Attributes["bubbletooltip1"] = "KYC FORM IS UPDATED BUT NOT SELF APPROVED";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                            CheckBox1.Enabled = true;
                        }
                        if (status == 3)
                        {
                            hrf.Attributes["bubbletooltip1"] = "KYC FORM SELF APPROVED BY MEMBER";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 4)
                        {
                            hrf.Attributes["bubbletooltip1"] = "KYC FORM VERIFIED BY ADMIN";
                            verify.ImageUrl = "~/img/correctImg.jpg";
                            verify.ToolTip = "Document Verified By Admin";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                    }
                    else
                    {
                        hrf.Attributes["bubbletooltip1"] = "KYC FORM VERIFIED BY ADMIN";
                        docimage.ImageUrl = "../images/pdficon.png";
                        docimage.Visible = true;
                        div1.Visible = true;
                        profileimage.ImageUrl = "../images/pdficon.png";
                        profileimage.Visible = true;
                        verify.ImageUrl = "~/img/correctImg.jpg";
                        verify.ToolTip = "Document Verified By Admin";
                        received.ImageUrl = "~/img/correctImg.jpg";
                        received.ToolTip = "Received Hard Copy By Admin";
                    }
                }
                else
                {
                    bindAll();
                    hrf.InnerText = "Update";
                    hrf.HRef = "#myModal" + hfdocid.Value;
                    docimage.ImageUrl = "../img/noimage.jpg";
                    docimage.Visible = true;
                    hrf.Attributes["bubbletooltip1"] = "PLEASE UPLOAD KYC FORM";
                    verify.ImageUrl = "~/img/wrongImg.jpg";
                    verify.ToolTip = "Document Not Verified Yet";
                    received.ImageUrl = "~/img/wrongImg.jpg";
                    received.ToolTip = "Not Received Hard Copy";
                }
            }
            if (hfdocid.Value == "2")
            {
                if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + Session["MaxReg"] + " and kycpartid=2")) > 0)
                {
                    int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2"));
                    if (status < 6)
                    {
                        docimage.Visible = true;
                        if (objdut.GetScalar("select docimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2").ToString() == "")
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            imagestaus.Visible = true;
                            //imagestaus.Text = "A/F";
                            docimage.Visible = false;
                            docimage.ImageUrl = "../images/ap.jpg";
                            docimage.Visible = true;

                        }
                        else
                        {

                            imagestaus.Visible = false;
                            docimage.Visible = true;
                            docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and docimage<>'' and kycpartid=2").ToString();
                        }
                        if (status == 1)
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            docimage.Visible = false;
                            imagestaus.Visible = true;

                            hrf.Attributes["bubbletooltip1"] = "PAN No. IS NOT UPDATED";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 2)
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            hrf.Attributes["bubbletooltip1"] = "PAN No. IS UPDATED BUT NOT SELF APPROVED";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                            CheckBox1.Enabled = true;
                        }
                        if (status == 3)
                        {
                            hrf.Attributes["bubbletooltip1"] = "PAN No. SELF APPROVED BY MEMBER";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 4)
                        {
                            hrf.Attributes["bubbletooltip1"] = "PAN No. VERIFIED BY ADMIN";
                            verify.ImageUrl = "~/img/correctImg.jpg";
                            verify.ToolTip = "Document Verified By Admin";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                    }
                    else if (status == 7)
                    {
                        hrf.HRef = "#myModal" + hfdocid.Value;
                        imagestaus.Visible = true;
                        //imagestaus.Text = "A/F";
                        docimage.Visible = true;
                        docimage.ImageUrl = "../images/ap.jpg";

                        hrf.Attributes["bubbletooltip1"] = "PAN No. IS NOT UPDATED BUT SELF APPROVED BY MEMBER FOR PAYMENT RELEASE";
                        verify.ImageUrl = "~/img/wrongImg.jpg";
                        verify.ToolTip = "Document Not Verified Yet";
                        received.ImageUrl = "~/img/wrongImg.jpg";
                        received.ToolTip = "Not Received Hard Copy";
                        CheckBox1.Enabled = true;
                    }
                    else
                    {
                        hrf.Attributes["bubbletooltip1"] = "PAN No. VERIFIED AND RECEIVED H/C BY ADMIN";
                        verify.ImageUrl = "~/img/correctImg.jpg";
                        docimage.ImageUrl = "../img/noimage.jpg";
                        docimage.Visible = true;

                        verify.ToolTip = "Document Verified By Admin";
                        received.ImageUrl = "~/img/correctImg.jpg";
                        received.ToolTip = "Received Hard Copy By Admin";
                        docimage.Visible = true;
                        DataTable url = objdut.GetDataTable("select docimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and docimage<>'' and kycpartid=2");

                        if (url.Rows.Count > 0)
                        {
                            docimage.ImageUrl = url.Rows[0]["docimage"].ToString();
                        }
                    }
                }
                else
                {
                    bindAll();
                    hrf.InnerText = "Update";
                    hrf.HRef = "#myModal" + hfdocid.Value;
                    hrf.Attributes["bubbletooltip1"] = "PLEASE UPDATE PANCARD";
                    docimage.Visible = true;
                    docimage.ImageUrl = "../img/noimage.jpg";

                    verify.ImageUrl = "~/img/wrongImg.jpg";
                    verify.ToolTip = "Document Not Verified Yet";
                    received.ImageUrl = "~/img/wrongImg.jpg";
                    received.ToolTip = "Not Received Hard Copy";
                }
            }
            if (hfdocid.Value == "3")
            {
                int Ino = Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno=" + Session["MaxReg"] + " and isnull(docimage,'')<>'' and kycpartid=3"));
                if (Ino > 0)
                {
                    int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=3"));
                    if (status < 6)
                    {
                        docimage.Visible = true;
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and docimage<>'' and kycpartid=3").ToString();

                        if (status == 1)
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            docimage.Visible = false;

                            imagestaus.Visible = true;
                            hrf.Attributes["bubbletooltip1"] = "ADDRESS IS NOT UPDATED";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 2)
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            hrf.Attributes["bubbletooltip1"] = "ADDRESS IS UPDATED BUT NOT SELF APPROVED";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                            CheckBox1.Enabled = true;
                        }
                        if (status == 3)
                        {
                            hrf.InnerText = "Self Approved";
                            hrf.Attributes["bubbletooltip1"] = "ADDRESS SELF APPROVED BY MEMBER";

                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 4)
                        {
                            hrf.Attributes["bubbletooltip1"] = "ADDRESS VERIFIED BY ADMIN";
                            verify.ImageUrl = "~/img/correctImg.jpg";
                            verify.ToolTip = "Document Verified By Admin";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                    }
                    else
                    {
                        hrf.Attributes["bubbletooltip1"] = "ADDRESS VERIFIED AND RECEIVED H/C BY ADMIN";
                        verify.ImageUrl = "~/img/correctImg.jpg";
                        verify.ToolTip = "Document Verified By Admin";
                        received.ImageUrl = "~/img/correctImg.jpg";
                        received.ToolTip = "Received Hard Copy By Admin";

                        docimage.Visible = true;
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and docimage<>'' and kycpartid=3").ToString();
                    }

                }
                else
                {
                    bindAll();
                    hrf.InnerText = "Update";
                    hrf.HRef = "#myModal" + hfdocid.Value;
                    docimage.ImageUrl = "../img/noimage.jpg";
                    docimage.Visible = true;

                    hrf.Attributes["bubbletooltip1"] = "PLEASE UPDATE ADDRESS DETAILS";
                    verify.ImageUrl = "~/img/wrongImg.jpg";
                    verify.ToolTip = "Document Not Verified Yet";
                    received.ImageUrl = "~/img/wrongImg.jpg";
                    received.ToolTip = "Not Received Hard Copy";
                }
            }
            if (hfdocid.Value == "4")
            {
                if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno='" + Convert.ToString(Session["MaxReg"]) + "' and kycpartid=4")) > 0)
                {

                    int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=4"));
                    if (status < 6)
                    {

                        docimage.Visible = true;
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and docimage<>'' and kycpartid=4").ToString();
                        if (status == 1)
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            docimage.Visible = false;

                            imagestaus.Visible = true;
                            hrf.Attributes["bubbletooltip1"] = "ID PROOF IS NOT UPDATED";


                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 2)
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            hrf.Attributes["bubbletooltip1"] = "ID PROOF IS UPDATED BUT NOT SELF APPROVED";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                            CheckBox1.Enabled = true;
                        }
                        if (status == 3)
                        {
                            hrf.Attributes["bubbletooltip1"] = "ID PROOF SELF APPROVED BY MEMBER";

                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 4)
                        {
                            hrf.Attributes["bubbletooltip1"] = "ID PROOF VERIFIED BY ADMIN";
                            verify.ImageUrl = "~/img/correctImg.jpg";
                            verify.ToolTip = "Document Verified By Admin";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                    }
                    else
                    {
                        hrf.Attributes["bubbletooltip1"] = "ID PROOF VERIFIED AND RECEIVED H/C BY ADMIN";

                        docimage.Visible = true;
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and docimage<>'' and kycpartid=4").ToString();

                        verify.ImageUrl = "~/img/correctImg.jpg";
                        verify.ToolTip = "Document Verified By Admin";
                        received.ImageUrl = "~/img/correctImg.jpg";
                        received.ToolTip = "Received Hard Copy By Admin";
                    }

                }
                else
                {
                    bindAll();
                    hrf.InnerText = "Update";
                    hrf.Attributes["bubbletooltip1"] = "PLEASE UPDATE ID PROOF";
                    hrf.HRef = "#myModal" + hfdocid.Value;

                    docimage.ImageUrl = "../img/noimage.jpg";
                    docimage.Visible = true;
                    verify.ImageUrl = "~/img/wrongImg.jpg";
                    verify.ToolTip = "Document Not Verified Yet";
                    received.ImageUrl = "~/img/wrongImg.jpg";
                    received.ToolTip = "Not Received Hard Copy";
                }
            }
            if (hfdocid.Value == "5")
            {
                if (Convert.ToInt32(objdut.GetScalar("select Count(*) from member_kyc where regno='" + Convert.ToString(Session["MaxReg"]) + "' and kycpartid=5")) > 0)
                {
                    int status = Convert.ToInt32(objdut.GetScalar("select isnull(statusid,0) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=5"));
                    if (status < 6)
                    {

                        docimage.Visible = true;
                        docimage.ImageUrl = Convert.ToString(objdut.GetScalar("select docimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid<>'' and kycpartid=5"));

                        if (status == 1)
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            docimage.Visible = false;
                            imagestaus.Visible = true;

                            hrf.Attributes["bubbletooltip1"] = "BANK DETAILS IS NOT UPDATED";

                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 2)
                        {
                            hrf.HRef = "#myModal" + hfdocid.Value;
                            hrf.Attributes["bubbletooltip1"] = "BANK DETAILS IS UPDATED BUT NOT SELF APPROVED";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                            CheckBox1.Enabled = true;
                        }
                        if (status == 3)
                        {
                            hrf.Attributes["bubbletooltip1"] = "BANK DETAILS SELF APPROVED BY MEMBER";
                            verify.ImageUrl = "~/img/wrongImg.jpg";
                            verify.ToolTip = "Document Not Verified Yet";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                        if (status == 4)
                        {
                            hrf.Attributes["bubbletooltip1"] = "BANK DETAILS VERIFIED BY ADMIN";
                            verify.ImageUrl = "~/img/correctImg.jpg";
                            verify.ToolTip = "Document Verified By Admin";
                            received.ImageUrl = "~/img/wrongImg.jpg";
                            received.ToolTip = "Not Received Hard Copy";
                        }
                    }
                    else
                    {
                        hrf.Attributes["bubbletooltip1"] = "BANK DETAILS VERIFIED AND RECEIVED H/C BY ADMIN";

                        docimage.Visible = true;
                        docimage.ImageUrl = objdut.GetScalar("select docimage from member_kyc where regno=" + Session["MaxReg"].ToString() + " and docimage<>'' and kycpartid=5").ToString();
                        verify.ImageUrl = "~/img/correctImg.jpg";
                        verify.ToolTip = "Document Verified By Admin";
                        received.ImageUrl = "~/img/correctImg.jpg";
                        received.ToolTip = "Received Hard Copy By Admin";
                    }
                }
                else
                {
                    bindAll();
                    hrf.InnerText = "Update";
                    hrf.Attributes["bubbletooltip1"] = "PLEASE UPDATE BANK DETAILS";
                    hrf.HRef = "#myModal" + hfdocid.Value;
                    verify.ImageUrl = "~/img/wrongImg.jpg";
                    docimage.ImageUrl = "../img/noimage.jpg";
                    docimage.Visible = true;

                    verify.ToolTip = "Document Not Verified Yet";
                    received.ImageUrl = "~/img/wrongImg.jpg";
                    received.ToolTip = "Not Received Hard Copy";
                }
            }
        }
    }

    protected void btnupdatepan_Click(object sender, EventArgs e)
    {
        //if (fupan.HasFile)
        //{
        //    if (txtpan.Text.Trim() != "")
        //    {
        //        int Checkexeixt2 = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_master where mempan='" + txtpan.Text.Trim().ToUpper() + "' and regno<>"+Session["MaxReg"].ToString()+""));
        //        if (Checkexeixt2 > 0)
        //        {
        //            int iCnt = Convert.ToInt32(objdut.GetScalar("select count(*) from multiple_PANcard where pancard='" + txtpan.Text.Trim().ToUpper() + "'"));
        //            if (iCnt > 0)
        //            {
        //                int nOfPan = Convert.ToInt32(objdut.GetScalar("select maximum from multiple_PANcard where pancard='" + txtpan.Text.Trim().ToUpper() + "'"));
        //                if (nOfPan > 0)
        //                {
        //                    int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_master where mempan='" + txtpan.Text.Trim().ToUpper() + "'"));
        //                    if (Checkexeixt > 0)
        //                    {
        //                        if (Checkexeixt >= nOfPan)
        //                        {
        //                            membersefapproved = 0;
        //                            string allregno = objdut.GetScalar("select usedby from multiple_PANcard where pancard='" + txtpan.Text.Trim().ToUpper() + "'").ToString();
        //                            string[] sts = allregno.Split(',');
        //                            for (int i = 0; i < sts.Length; i++)
        //                            {
        //                                if (Session["MaxReg"].ToString() == sts[i])
        //                                {
        //                                    membersefapproved = membersefapproved + 1;
        //                                }
        //                            }
        //                            if (membersefapproved == 0)
        //                            {
        //                                successDiv.Visible = false;
        //                                errorDiv.Visible = true;
        //                                lblErrorText.Text = "THIS PANCARD IS USED BY MAXIMUM LIMIT !!";
        //                                return;
        //                            }
        //                            else
        //                            {
        //                                int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(),docuniqueno='" + txtpan.Text.Trim().ToUpper() + "',statusid=2,statusname='Updated' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2");
        //                                int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "' where regno=" + Session["MaxReg"].ToString() + "");
        //                                if (intResult > 0)
        //                                {
        //                                    successDiv.Visible = true;
        //                                    errorDiv.Visible = false;
        //                                    lblSuccessText.Text = "Upload status: File uploaded! ";
        //                                }
        //                            }
        //                        }
        //                        else
        //                        {
        //                            string usedbyregno = objdut.GetScalar("Select isnull(usedby,'') from multiple_PANcard where pancard='" + txtpan.Text.Trim().ToUpper() + "'").ToString();
        //                            if (usedbyregno == "")
        //                            {
        //                                usedbyregno = Session["MaxReg"].ToString();
        //                            }
        //                            else
        //                            {
        //                                usedbyregno = usedbyregno + "," + Session["MaxReg"].ToString();
        //                            }
        //                            int Checkexeixt1 = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2"));
        //                            if (Checkexeixt1 > 0)
        //                            {
        //                                int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(),docuniqueno='" + txtpan.Text.Trim().ToUpper() + "',statusid=2,statusname='Updated' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2");
        //                                if (intResult > 0)
        //                                {
        //                                    successDiv.Visible = true;
        //                                    errorDiv.Visible = false;
        //                                    lblSuccessText.Text = "Upload status: File uploaded ! ";
        //                                }
        //                            }
        //                            else
        //                            {
        //                                int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,uploaddate,statusid,statusname,docuniqueno) values (2," + Convert.ToString(Session["MaxReg"]) + ",getdate(),2,'Updated','" + txtpan.Text.Trim().ToUpper() + "')");
        //                                if (intResult > 0)
        //                                {
        //                                    successDiv.Visible = true;
        //                                    errorDiv.Visible = false;
        //                                    lblSuccessText.Text = "Upload status: File uploaded! ";
        //                                }
        //                            }
        //                            int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "' where regno=" + Session["MaxReg"].ToString() + "");
        //                            int intResult2 = objdut.ExecuteSql("update multiple_PANcard set usedby='" + usedbyregno + "',used=isnull(used,0)+1 where pancard='" + txtpan.Text.Trim().ToUpper() + "'");
        //                        }
        //                    }
        //                    else
        //                    {

        //                    }
        //                }
        //                else
        //                {
        //                    if (Convert.ToInt32(objdut.GetScalar("select count(*) from member_master where regno<>" + Session["MaxReg"].ToString() + " and mempan='" + txtpan.Text.Trim() + "'")) > 0)
        //                    {
        //                        successDiv.Visible = false;
        //                        errorDiv.Visible = true;
        //                        lblErrorText.Text = "PANCARD IS ALREADY USED BY ANOTHER MEMBER !!";
        //                        return;
        //                    }
        //                    int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2"));
        //                    if (Checkexeixt > 0)
        //                    {
        //                        int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "', where regno=" + Session["MaxReg"].ToString() + "");
        //                    }
        //                    else
        //                    {
        //                        int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,uploaddate,statusid,statusname,docuniqueno) values (2," + Convert.ToString(Session["MaxReg"]) + ",getdate(),2,'Updated','" + txtpan.Text.Trim().ToUpper() + "')");
        //                    }
        //                }
        //            }
        //            else
        //            {
        //                successDiv.Visible = false;
        //                errorDiv.Visible = true;
        //                lblErrorText.Text = "PANCARD IS ALREADY USED BY ANOTHER MEMBER  !!";
        //                return;
        //            }
        //        }
        //        else
        //        {
        //            int Checkexeixt1 = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2"));
        //            if (Checkexeixt1 > 0)
        //            {
        //                int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(),docuniqueno='" + txtpan.Text.Trim().ToUpper() + "',statusid=2,statusname='Updated' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2");
        //                if (intResult > 0)
        //                {
        //                    successDiv.Visible = true;
        //                    errorDiv.Visible = false;
        //                    lblSuccessText.Text = "Upload status: File uploaded ! ";
        //                }
        //            }
        //            else
        //            {
        //                int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,uploaddate,statusid,statusname,docuniqueno) values (2," + Convert.ToString(Session["MaxReg"]) + ",getdate(),2,'Updated','" + txtpan.Text.Trim().ToUpper() + "')");
        //                if (intResult > 0)
        //                {
        //                    successDiv.Visible = true;
        //                    errorDiv.Visible = false;
        //                    lblSuccessText.Text = "Upload status: File uploaded! ";
        //                }
        //            }
        //            int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "' where regno=" + Session["MaxReg"].ToString() + "");
        //        }
        //    }
        //}
        //else
        //{
        //    int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2"));
        //    if (Checkexeixt == 0)
        //    {
        //        int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,uploaddate,statusid,statusname,docuniqueno) values (2," + Convert.ToString(Session["MaxReg"]) + ",getdate(),7,'Updated','A/F')");
        //        if (intResult > 0)
        //        {
        //            successDiv.Visible = true;
        //            errorDiv.Visible = false;
        //            lblSuccessText.Text = "Upload status: File uploaded! ";
        //        }
        //    }
        //}
        if (fupan.HasFile)
        {
            if (txtpan.Text.Trim() != "")
            {
                int Checkexeixt2 = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_master where mempan='" + txtpan.Text.Trim().ToUpper() + "'"));
                if (Checkexeixt2 > 0)
                {
                    int iCnt = Convert.ToInt32(objdut.GetScalar("select count(*) from multiple_PANcard where pancard='" + txtpan.Text.Trim().ToUpper() + "'"));
                    if (iCnt > 0)
                    {
                        int nOfPan = 0;
                        int nompANcheck = Convert.ToInt32(objdut.GetScalar("select count(maximum) from multiple_PANcard where pancard='" + txtpan.Text.Trim().ToUpper() + "'"));
                        if (nompANcheck > 0)
                            nOfPan = Convert.ToInt32(objdut.GetScalar("select maximum from multiple_PANcard where pancard='" + txtpan.Text.Trim().ToUpper() + "'"));
                        if (nOfPan > 0)
                        {
                            int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_master where mempan='" + txtpan.Text.Trim().ToUpper() + "'"));
                            if (Checkexeixt > 0)
                            {
                                if (Checkexeixt >= nOfPan)
                                {
                                    membersefapproved = 0;
                                    string allregno = objdut.GetScalar("select usedby from multiple_PANcard where pancard='" + txtpan.Text.Trim().ToUpper() + "'").ToString();
                                    string[] sts = allregno.Split(',');
                                    for (int i = 0; i < sts.Length; i++)
                                    {
                                        if (Session["MaxReg"].ToString() == sts[i])
                                        {
                                            membersefapproved = membersefapproved + 1;
                                        }
                                    }

                                    if (membersefapproved == 0)
                                    {
                                        successDiv.Visible = false;
                                        errorDiv.Visible = true;
                                        lblErrorText.Text = "THIS PANCARD IS USED BY MAXIMUM LIMIT !!";
                                        return;
                                    }
                                    else
                                    {
                                        int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(),docuniqueno='" + txtpan.Text.Trim().ToUpper() + "', statusid=2, statusname='Updated' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2");
                                        int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "' where regno=" + Session["MaxReg"].ToString() + "");
                                        if (intResult > 0)
                                        {
                                            successDiv.Visible = true;
                                            errorDiv.Visible = false;
                                            lblSuccessText.Text = "Upload status: File uploaded! ";
                                        }
                                    }
                                }
                                else
                                {
                                    string usedbyregno = objdut.GetScalar("Select isnull(usedby,'') from multiple_PANcard where pancard='" + txtpan.Text.Trim().ToUpper() + "'").ToString();
                                    if (usedbyregno == "")
                                    {
                                        usedbyregno = Session["MaxReg"].ToString();
                                    }
                                    else
                                    {
                                        usedbyregno = usedbyregno + "," + Session["MaxReg"].ToString();
                                    }
                                    int Checkexeixt1 = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2"));
                                    if (Checkexeixt1 > 0)
                                    {
                                        int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(),docuniqueno='" + txtpan.Text.Trim().ToUpper() + "',statusid=2,statusname='Updated' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2");
                                        if (intResult > 0)
                                        {
                                            successDiv.Visible = true;
                                            errorDiv.Visible = false;
                                            lblSuccessText.Text = "Upload status: File uploaded ! ";
                                        }
                                    }
                                    else
                                    {
                                        int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,uploaddate,statusid,statusname,docuniqueno) values (2," + Convert.ToString(Session["MaxReg"]) + ",getdate(),2,'Updated','" + txtpan.Text.Trim().ToUpper() + "')");
                                        if (intResult > 0)
                                        {
                                            successDiv.Visible = true;
                                            errorDiv.Visible = false;
                                            lblSuccessText.Text = "Upload status: File uploaded! ";
                                        }
                                    }
                                    int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "' where regno=" + Session["MaxReg"].ToString() + "");
                                    int intResult2 = objdut.ExecuteSql("update multiple_PANcard set usedby='" + usedbyregno + "',used=isnull(used,0)+1 where pancard='" + txtpan.Text.Trim().ToUpper() + "'");
                                }
                            }
                            else
                            {

                            }
                        }
                        else
                        {
                            if (Convert.ToInt32(objdut.GetScalar("select count(*) from member_master where regno<>" + Session["MaxReg"].ToString() + " and mempan='" + txtpan.Text.Trim() + "'")) > 0)
                            {
                                successDiv.Visible = false;
                                errorDiv.Visible = true;
                                lblErrorText.Text = "PANCARD IS ALREADY USED BY ANOTHER MEMBER !!";
                                return;
                            }
                            int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2"));
                            if (Checkexeixt > 0)
                            {
                                int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "'  where regno=" + Session["MaxReg"].ToString() + "");
                            }
                            else
                            {
                                int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,uploaddate,statusid,statusname,docuniqueno) values (2," + Convert.ToString(Session["MaxReg"]) + ",getdate(),2,'Updated','" + txtpan.Text.Trim().ToUpper() + "')");
                            }
                        }
                    }
                    else
                    {

                        long checkregno = Convert.ToInt64(objdut.GetScalar("Select regno from member_master where mempan='" + txtpan.Text.Trim().ToUpper() + "'"));
                        int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where docuniqueno='" + txtpan.Text.Trim().ToUpper() + "' and kycpartid=2 and  regno<>" + Convert.ToInt64(Session["MaxReg"]) + ""));
                        //   int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where docuniqueno='" + txtpan.Text.Trim().ToUpper() + "' and kycpartid=2"));
                        if (Checkexeixt == 0 && checkregno == Convert.ToInt64(Session["MaxReg"]))
                        {
                            int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(),docuniqueno='" + txtpan.Text.Trim().ToUpper() + "',statusid=2,statusname='Updated' where regno=" + Convert.ToString(Session["MaxReg"]) + " and kycpartid=2");
                            if (intResult > 0)
                            {
                                successDiv.Visible = true;
                                errorDiv.Visible = false;
                                lblSuccessText.Text = "Upload status: File uploaded ! ";
                            }
                            int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "' where regno=" + Convert.ToString(Session["MaxReg"]) + "");


                        }
                        else
                        {

                            successDiv.Visible = false;
                            errorDiv.Visible = true;
                            lblErrorText.Text = "PANCARD IS ALREADY USED BY ANOTHER MEMBER  !!";
                            return;
                        }
                    }
                }
                else
                {
                    int Checkexeixt1 = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2"));
                    if (Checkexeixt1 > 0)
                    {
                        int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(),docuniqueno='" + txtpan.Text.Trim().ToUpper() + "',statusid=2,statusname='Updated' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2");
                        if (intResult > 0)
                        {
                            successDiv.Visible = true;
                            errorDiv.Visible = false;
                            lblSuccessText.Text = "Upload status: File uploaded ! ";
                        }
                    }
                    else
                    {
                        int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,uploaddate,statusid,statusname,docuniqueno) values (2," + Convert.ToString(Session["MaxReg"]) + ",getdate(),2,'Updated','" + txtpan.Text.Trim().ToUpper() + "')");
                        if (intResult > 0)
                        {
                            successDiv.Visible = true;
                            errorDiv.Visible = false;
                            lblSuccessText.Text = "Upload status: File uploaded! ";
                        }
                    }
                    int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + txtpan.Text.Trim().ToUpper() + "' where regno=" + Session["MaxReg"].ToString() + "");
                }
            }
        }
        else
        {
            int results = objdut.ExecuteSql("update member_master set mempan='' where regno='" + Session["MaxReg"].ToString() + "'");
            int rss = objdut.ExecuteSql("update member_kyc set docuniqueno='A/F', docimage='../img/noimage.jpg' where regno='" + Session["MaxReg"].ToString() + "' and kycpartid=2");
            int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2"));
            if (Checkexeixt > 0)
            {
                int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(),docuniqueno='A/F',statusid=7,statusname='Updated' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2");

                if (intResult > 0)
                {
                    successDiv.Visible = true;
                    errorDiv.Visible = false;
                    lblSuccessText.Text = "Upload status: File uploaded! ";
                }
            }
            else
            {
                int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,uploaddate,statusid,statusname,docuniqueno) values (2," + Session["MaxReg"].ToString() + ",getdate(),7,'Updated','A/F')");

                if (intResult > 0)
                {
                    successDiv.Visible = true;
                    errorDiv.Visible = false;
                    lblSuccessText.Text = "Upload status: File uploaded! ";
                }
            }
        }
        if (fupan.PostedFile != null && fupan.PostedFile.FileName != "")
        {
            int size = fupan.PostedFile.ContentLength;
            if (size <= 5242880)
            {
                string[] validfiletypes = { "pdf", "jpg", "png", "jpeg" };
                string ext = System.IO.Path.GetExtension(fupan.PostedFile.FileName);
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

                }
            }
        }
        else
        {

        }
        ViewState["ddid"] = objdut.GetScalar("select partname from KYC_Part_Master where partid=2  ").ToString();
        if (fupan.PostedFile != null && fupan.PostedFile.FileName != "")
        {
            string fileName = Path.GetFileName(fupan.PostedFile.FileName);
            string ext = System.IO.Path.GetExtension(fupan.PostedFile.FileName);
            string str = Path.GetExtension(fupan.PostedFile.FileName);
            string folder1 = Server.MapPath("~/DocumentImages/PAN");
            string filename1 = ViewState["ddid"].ToString() + "" + Session["MaxReg"] + "" + ext + "";
            string NotesUrl1 = "~/DocumentImages/PAN/" + filename1 + "";
            if (Directory.Exists(folder1))
            {

            }
            else
            {
                Directory.CreateDirectory(folder1);
            }
            fupan.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
            int intResult2 = objdut.ExecuteSql("update member_kyc set docimage='" + NotesUrl1 + "' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=2");
        }
        bindDocuments(Session["MaxReg"].ToString());
    }
    protected void btnupdatekyc_Click(object sender, EventArgs e)
    {
        if (fukyc.HasFile)
        {
            if (fukyc.PostedFile != null && fukyc.PostedFile.FileName != "")
            {
                int size = fukyc.PostedFile.ContentLength;
                if (size <= 5242880)
                {
                    string[] validfiletypes = { "pdf", "jpg", "png", "jpeg" };
                    string ext = System.IO.Path.GetExtension(fukyc.PostedFile.FileName);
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
                    }
                }
            }
            else
            {

            }
            ViewState["ddid"] = objdut.GetScalar("select partname from KYC_Part_Master where partid=1  ").ToString();
            if (fukyc.PostedFile != null && fukyc.PostedFile.FileName != "")
            {
                string fileName = Path.GetFileName(fukyc.PostedFile.FileName);
                string ext = System.IO.Path.GetExtension(fukyc.PostedFile.FileName);
                string str = Path.GetExtension(fukyc.PostedFile.FileName);
                string folder1 = Server.MapPath("~/DocumentImages/KYCFORM");
                string filename1 = ViewState["ddid"].ToString() + "" + Session["MaxReg"] + "" + ext + "";
                string NotesUrl1 = "~/DocumentImages/KYCFORM/" + filename1 + "";
                if (Directory.Exists(folder1))
                {

                }
                else
                {
                    Directory.CreateDirectory(folder1);
                }
                fukyc.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
                int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=1"));
                if (Checkexeixt > 0)
                {
                    int intResult = objdut.ExecuteSql("Update member_kyc set docimage='" + NotesUrl1 + "',uploaddate=getdate(),statusid=2,statusname='Updated',docUniqueNo='"+ txtkycrefrenceno.Text.Trim() + "' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=1");
                    if (intResult > 0)
                    {
                        successDiv.Visible = true;
                        errorDiv.Visible = false;
                        lblSuccessText.Text = "Upload status: File uploaded! ";
                    }
                }
                else
                {
                    int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,docimage,uploaddate,statusid,statusname,docuniqueno) values (1," + Session["MaxReg"].ToString() + ",'" + NotesUrl1 + "',getdate(),2,'Updated','" + txtkycrefrenceno.Text.Trim() + "')");
                    if (intResult > 0)
                    {
                        successDiv.Visible = true;
                        errorDiv.Visible = false;
                        lblSuccessText.Text = "Upload status: File uploaded! ";
                    }
                }
            }
        }
        else
        {
            errorDiv.Visible = true;
            successDiv.Visible = false;
            lblErrorText.Text = "Upload status: Please Select File.";
            return;
        }
        if (fuphoto.PostedFile != null && fuphoto.PostedFile.FileName != "")
        {
            int size = fuphoto.PostedFile.ContentLength;
            if (size <= 5242880)
            {
                string[] validfiletypes = { "pdf", "jpg", "png", "jpeg" };
                string ext = System.IO.Path.GetExtension(fuphoto.PostedFile.FileName);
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
                    //lblMessage.Text = "Invalid File uploaded by you!!";
                    return;

                }
            }


        }
        else
        {
            //lblMessage.Text = "Invalid File uploaded by you!!";
            return;
        }
        if (fuphoto.HasFile)
        {
            if (fuphoto.PostedFile != null && fuphoto.PostedFile.FileName != "")
            {
                string fileName = Path.GetFileName(fuphoto.PostedFile.FileName);
                string ext = System.IO.Path.GetExtension(fuphoto.PostedFile.FileName);
                string str = Path.GetExtension(fuphoto.PostedFile.FileName);
                string folder1 = Server.MapPath("~/img/");
                string filename1 = Session["MaxReg"].ToString() + "" + ext + "";
                string NotesUrl1 = "~/img/" + filename1 + "";

                SqlParameter[] arrParam = new SqlParameter[2];

                arrParam[0] = new SqlParameter("@regno", SqlDbType.BigInt);
                arrParam[0].Value = Session["MaxReg"].ToString();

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
                //int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=1"));
                //if (Checkexeixt > 0)

                int intResult = objdut.ExecuteSql("Update member_kyc set ProfileImage='" + NotesUrl1 + "'  where regno=" + Session["MaxReg"].ToString() + " and kycpartid=1");
                if (intResult > 0)
                {
                    successDiv.Visible = true;
                    errorDiv.Visible = false;
                    lblSuccessText.Text = "Upload status: File uploaded! ";
                }

                //else
                //{
                //    int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,docimage,uploaddate,statusid,statusname,docuniqueno) values (1," + Session["MaxReg"].ToString() + ",'" + NotesUrl1 + "',getdate(),2,'Updated','" + txtkycrefrenceno.Text.Trim() + "')");
                //    if (intResult > 0)
                //    {
                //        successDiv.Visible = true;
                //        errorDiv.Visible = false;
                //        lblSuccessText.Text = "Upload status: File uploaded! ";
                //    }
                //}
                //        //int intResult = objdut.ExecuteSql(arrParam, "Update member_master Set ProfileImage=@doc where regno=@regno");
                //        //if (intResult > 0)
                //        //{

                //        //}


            }

        }
        bindDocuments(Session["MaxReg"].ToString());

    }
    protected void btnupdateadd_Click(object sender, EventArgs e)
    {
        if (fuaddress.HasFile)
        {
            if (fuaddress.PostedFile != null && fuaddress.PostedFile.FileName != "")
            {
                int size = fuaddress.PostedFile.ContentLength;
                if (size <= 5242880)
                {
                    string[] validfiletypes = { "pdf", "jpg", "png", "jpeg" };
                    string ext = System.IO.Path.GetExtension(fukyc.PostedFile.FileName);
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

                    }
                }
            }
            else
            {

            }
            ViewState["ddid"] = objdut.GetScalar("select partname from KYC_Part_Master where partid=3  ").ToString();
            if (fuaddress.PostedFile != null && fuaddress.PostedFile.FileName != "")
            {
                string fileName = Path.GetFileName(fuaddress.PostedFile.FileName);
                string ext = System.IO.Path.GetExtension(fuaddress.PostedFile.FileName);
                string str = Path.GetExtension(fuaddress.PostedFile.FileName);
                string folder1 = Server.MapPath("~/DocumentImages/ADDRESS");
                string filename1 = ViewState["ddid"].ToString() + "" + Session["MaxReg"] + "" + ext + "";
                string NotesUrl1 = "~/DocumentImages/ADDRESS/" + filename1 + "";
                if (Directory.Exists(folder1))
                {

                }
                else
                {
                    Directory.CreateDirectory(folder1);
                }
                fuaddress.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
                int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=3"));
                if (Checkexeixt > 0)
                {
                    int intResult = objdut.ExecuteSql("Update member_kyc set docimage='" + NotesUrl1 + "',uploaddate=getdate(),docid=" + ddlAdddocument.SelectedValue + ",docname='" + ddlAdddocument.SelectedItem.Text + "',docuniqueno='" + txtaddref.Text.Trim() + "',statusid=2,statusname='Updated' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=3");
                    if (intResult > 0)
                    {
                        string sid = objdut.GetScalar("select sid from state where statename='" + txtstate.Text.Trim() + "'").ToString();
                        string distid = objdut.GetScalar("select distid from district where distname='" + txtdistrict.Text.Trim() + "' and sid=" + sid + "").ToString();
                        string ctid = objdut.GetScalar("select ctid from city where cityname='" + txtcity.Text.Trim() + "'  and sid=" + sid + "  and distid=" + distid + " ").ToString();

                        int results = objdut.ExecuteSql("update member_master set address='" + txtaddress.Text.Trim() + "' , ostate='" + txtstate.Text.Trim() + "' , sid='" + sid + "' , ocity='" + txtcity.Text.Trim() + "' , ctid='" + ctid + "', district='" + distid + "',distname='" + txtdistrict.Text.Trim() + "', pincode='" + txtpincode.Text.Trim() + "' where regno='" + Session["MaxReg"] + "'");

                        if (results > 0)
                        {

                            successDiv.Visible = true;
                            errorDiv.Visible = false;
                            lblSuccessText.Text = "Upload status: Update successfully! ";
                        }
                    }
                }
                else
                {
                    int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,docimage,uploaddate,statusid,statusname,docid,docname,docuniqueno) values (3," + Session["MaxReg"].ToString() + ",'" + NotesUrl1 + "',getdate(),2,'Updated'," + ddlAdddocument.SelectedValue + ",'" + ddlAdddocument.SelectedItem.Text + "','" + txtaddref.Text.Trim() + "')");
                    if (intResult > 0)
                    {
                        string sid = objdut.GetScalar("select sid from state where statename='" + txtstate.Text.Trim() + "'").ToString();
                        string distid = objdut.GetScalar("select distid from district where distname='" + txtdistrict.Text.Trim() + "'").ToString();
                        string ctid = objdut.GetScalar("select ctid from city where cityname='" + txtcity.Text.Trim() + "'").ToString();
                        int results = objdut.ExecuteSql("update member_master set address='" + txtaddress.Text.Trim() + "' , ostate='" + txtstate.Text.Trim() + "' , sid='" + sid + "' , ocity='" + txtcity.Text.Trim() + "' , ctid='" + ctid + "', district='" + distid + "',distname='" + txtdistrict.Text.Trim() + "', pincode='" + txtpincode.Text.Trim() + "' where regno='" + Session["MaxReg"] + "'");

                        if (results > 0)
                        {
                            successDiv.Visible = true;
                            errorDiv.Visible = false;
                            // lblSuccessText.Text = "Upload status: File uploaded! ";
                            lblSuccessText.Text = "Upload status: Update successfully! ";
                        }
                    }
                }
            }
        }
        else
        {
            errorDiv.Visible = true;
            successDiv.Visible = false;
            lblErrorText.Text = "Upload status: Please Select File.";
            return;
        }
        bindDocuments(Session["MaxReg"].ToString());

    }
    //=========================================================

    protected void btnIdentitycard_Click(object sender, EventArgs e)
    {
        if (FileUpload1.HasFile)
        {
            if (FileUpload1.PostedFile != null && FileUpload1.PostedFile.FileName != "")
            {
                int size = FileUpload1.PostedFile.ContentLength;
                if (size <= 5242880)
                {
                    string[] validfiletypes = { "pdf", "jpg", "png", "jpeg" };
                    string ext = System.IO.Path.GetExtension(fukyc.PostedFile.FileName);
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

                    }
                }
            }
            else
            {

            }
            string DocName = objdut.GetScalar("select partname from KYC_Part_Master where partid=4").ToString();
            if (FileUpload1.PostedFile != null && FileUpload1.PostedFile.FileName != "")
            {
                string fileName = Path.GetFileName(FileUpload1.PostedFile.FileName);
                string ext = System.IO.Path.GetExtension(FileUpload1.PostedFile.FileName);
                string str = Path.GetExtension(FileUpload1.PostedFile.FileName);
                string folder1 = Server.MapPath("~/DocumentImages/Identitycard");
                string filename1 = DocName + "" + Session["MaxReg"] + "" + ext + "";
                string NotesUrl1 = "~/DocumentImages/Identitycard/" + filename1 + "";
                if (Directory.Exists(folder1))
                {

                }
                else
                {
                    Directory.CreateDirectory(folder1);
                }
                FileUpload1.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
                int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=4"));
                if (Checkexeixt > 0)
                {
                    int intResult = objdut.ExecuteSql("Update member_kyc set docimage='" + NotesUrl1 + "',uploaddate=getdate(),docid=" + ddlidentity.SelectedValue + ",docname='" + ddlidentity.SelectedItem.Text + "',docuniqueno='" + txtIrefrenceno.Text.Trim() + "',statusid=2,statusname='Updated' where regno=" + Session["MaxReg"].ToString() + " and kycpartid=4");
                    if (intResult > 0)
                    {
                        successDiv.Visible = true;
                        errorDiv.Visible = false;
                        lblSuccessText.Text = "Upload status: File uploaded! ";
                    }
                }
                else
                {
                    int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,docimage,uploaddate,statusid,statusname,docid,docname,docuniqueno) values (4," + Session["MaxReg"].ToString() + ",'" + NotesUrl1 + "',getdate(),2,'Updated'," + ddlidentity.SelectedValue + ",'" + ddlidentity.SelectedItem.Text + "','" + txtIrefrenceno.Text.Trim() + "')");
                    if (intResult > 0)
                    {
                        successDiv.Visible = true;
                        errorDiv.Visible = false;
                        lblSuccessText.Text = "Upload status: File uploaded! ";
                    }
                }
            }
        }
        else
        {
            errorDiv.Visible = true;
            successDiv.Visible = false;
            lblErrorText.Text = "Upload status: Please Select File.";
            return;
        }
        bindDocuments(Session["MaxReg"].ToString());
    }

    //=========================================================

    protected void btnaccountdetails_Click(object sender, EventArgs e)
    {
        if (ddlbankname.SelectedValue != "" && txtaccountno.Text.Trim() != "" && txtifsccode.Text.Trim() != "" && txtaccname.Text.Trim() != "")
        {
            int iac = objdut.ExecuteSql("update member_master set corebank='" + ddlbankname.SelectedItem + "',bank_id='" + ddlbankname.SelectedValue + "',nameonaccount='" + txtaccname.Text.Trim() + "',accountno='" + txtaccountno.Text.Trim() + "',ifsccode='" + txtifsccode.Text.Trim() + "'  where regno='" + Convert.ToString(Session["MaxReg"]) + "'");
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
            int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + Session["MaxReg"].ToString() + " and kycpartid=5"));
            if (Checkexeixt == 0)
            {
                int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,uploaddate,statusid,statusname,docuniqueno) values (5," + Session["MaxReg"].ToString() + ",getdate(),2,'Updated','" + txtPassRefno.Text.Trim() + "')");
                if (intResult > 0)
                {
                    if (FileUpload2.HasFile)
                    {
                        if (FileUpload2.PostedFile != null && FileUpload2.PostedFile.FileName != "")
                        {
                            int size = FileUpload2.PostedFile.ContentLength;
                            if (size <= 5242880)
                            {
                                string[] validfiletypes = { "pdf", "jpg", "png", "jpeg" };
                                string ext = System.IO.Path.GetExtension(fukyc.PostedFile.FileName);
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

                                }
                            }
                        }
                        else
                        {

                        }
                        string DocName = objdut.GetScalar("select partname from KYC_Part_Master where partid=5").ToString();
                        if (FileUpload2.PostedFile != null && FileUpload2.PostedFile.FileName != "")
                        {
                            string fileName = Path.GetFileName(FileUpload2.PostedFile.FileName);
                            string ext = System.IO.Path.GetExtension(FileUpload2.PostedFile.FileName);
                            string str = Path.GetExtension(FileUpload2.PostedFile.FileName);
                            string folder1 = Server.MapPath("~/DocumentImages/Bankaccount");
                            string filename1 = DocName + "" + Session["MaxReg"] + "" + ext + "";
                            string NotesUrl1 = "~/DocumentImages/Bankaccount/" + filename1 + "";
                            if (Directory.Exists(folder1))
                            {

                            }
                            else
                            {
                                Directory.CreateDirectory(folder1);
                            }
                            FileUpload2.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
                            int intResult1 = objdut.ExecuteSql("Update member_kyc set docimage='" + NotesUrl1 + "' where regno='" + Session["MaxReg"].ToString() + "' and kycpartid=5");
                            if (intResult1 > 0)
                            {
                            }
                        }
                    }
                    successDiv.Visible = true;
                    errorDiv.Visible = false;
                    lblSuccessText.Text = "Upload status: File uploaded! ";
                }
            }
            else
            {
                string DocName = objdut.GetScalar("select partname from KYC_Part_Master where partid=5").ToString();
                if (FileUpload2.PostedFile != null && FileUpload2.PostedFile.FileName != "")
                {
                    string fileName = Path.GetFileName(FileUpload2.PostedFile.FileName);
                    string ext = System.IO.Path.GetExtension(FileUpload2.PostedFile.FileName);
                    string str = Path.GetExtension(FileUpload2.PostedFile.FileName);
                    string folder1 = Server.MapPath("~/DocumentImages/Bankaccount");
                    string filename1 = DocName + "" + Session["MaxReg"] + "" + ext + "";
                    string NotesUrl1 = "~/DocumentImages/Bankaccount/" + filename1 + "";
                    if (Directory.Exists(folder1))
                    {

                    }
                    else
                    {
                        Directory.CreateDirectory(folder1);
                    }
                    FileUpload2.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());
                    int intResult1 = objdut.ExecuteSql("Update member_kyc set docimage='" + NotesUrl1 + "',docuniqueno='" + txtPassRefno.Text.Trim() + "',statusid=2,statusname='Updated' where regno='" + Session["MaxReg"].ToString() + "' and kycpartid=5");
                    if (intResult1 > 0)
                    {
                    }
                }
            }
        }

        bindDocuments(Session["MaxReg"].ToString());
    }
    int icount = 0;
    protected void Check_Changed(Object sender, EventArgs e)
    {
        var item = ((CheckBox)sender).Parent as RepeaterItem;

        foreach (RepeaterItem itms in DocRepeater1.Items)
        {
            CheckBox CheckBox1 = (CheckBox)itms.FindControl("CheckBox1");
            if (CheckBox1.Checked == true)
            {
                icount++;
            }
        }

    }

    protected void Button12_Click(object sender, EventArgs e)
    {
        int Icont = 0;
        foreach (RepeaterItem itms in DocRepeater1.Items)
        {
            HiddenField hfdocid = (HiddenField)itms.FindControl("hfdocid");
            CheckBox CheckBox1 = (CheckBox)itms.FindControl("CheckBox1");
            if (CheckBox1.Checked == true && CheckBox1.Enabled == true)
            {
                Icont++;
                string I_ksid = Convert.ToString(objdut.GetScalar("select ksid from kyc_status_master where statusname='Self Approved'"));
                int IupD = objdut.ExecuteSql("update member_kyc set statusid='" + I_ksid + "',selfApprovalDate=getdate(),statusname='Self Approved' where regNo='" + Convert.ToString(Session["MaxReg"]) + "' and kycPartID='" + hfdocid.Value + "'");

            }
        }
        if (Icont > 0)
        {
            successDiv.Visible = true;
            errorDiv.Visible = false;
            lblSuccessText.Text = "Upload status: Scan Copy Is Self Approved By Member ";
        }
        else
        {
            errorDiv.Visible = true;
            successDiv.Visible = false;
            lblErrorText.Text = "Update status: Please select At least one document !!.";
            return;
        }

        /*
        int iexec = objdut.ExecuteSql("update document_details set selfapproved=1 where regno='" + Convert.ToString(Session["MaxReg"]) + "'");
        if (iexec > 0)
        {
            lblmessages.Text = "Successfully updated !!";
            lblmessages.ForeColor = System.Drawing.Color.Green;
        }
        else
        {
            lblmessages.Text = "Some technical problem !!";
            lblmessages.ForeColor = System.Drawing.Color.Red;
        }*/
    }
    protected void RadioButtonList1_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (RadioButtonList1.SelectedIndex == 0)
        {
            tbBranch.Visible = true;
            TBCourior.Visible = false;
        }
        else if (RadioButtonList1.SelectedIndex == 1)
        {
            tbBranch.Visible = false;
            TBCourior.Visible = true;
        }
    }

    protected void CheckBox2_CheckedChanged(object sender, EventArgs e)
    {
        if (CheckBox2.Checked == true)
        {
            TrChecked.Visible = true;
        }
        else
        {
            TrChecked.Visible = false;
            tbBranch.Visible = false;
            TBCourior.Visible = false;
        }
    }

    protected void bindbankname()
    {

        DataTable dtbank = objdut.GetDataTable("select bankname,bank_id from bank where isactive=1 order by bankname");
        if (dtbank.Rows.Count > 0)
        {
            ddlbankname.Items.Clear();
            ddlbankname.DataSource = dtbank;
            ddlbankname.DataTextField = "bankname";
            ddlbankname.DataValueField = "bank_id";
            ddlbankname.DataBind();
        }
        ddlbankname.Items.Insert(0, new ListItem("--select Bank--","0"));
    }

    protected void DocRepeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        CheckBox CheckBox1 = (CheckBox)e.Item.FindControl("CheckBox1");

        if (CheckBox1.Checked)
        {
            CheckBox2.Enabled = true;
        }
        else
        {
            CheckBox2.Checked = false;

        }
    }

}