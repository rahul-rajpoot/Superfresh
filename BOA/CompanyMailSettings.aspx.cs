using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Reflection;
using System.Collections;
using AjaxControlToolkit;
using System.Collections;
using System.Collections.Specialized;
using System.Web.Services;
using System.Data;
using System.Data.SqlClient;

public partial class BOA_CompanyMailSettings : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility ObjUT = new Utility();
    Company cm = null;
    string query = string.Empty;

    string Prpasswd = string.Empty;
    string npasswd = string.Empty;
    string Conpasswd = string.Empty;
    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["ADID"] == null)
        {
            Response.Redirect("~/BOA/Login.aspx");
        }
        //if (!IsPostBack)
        //{
        //    query = @"select comsid,caption from company_mail_settings where active=1 and Setting_Type='E-Mail' order by comsid";
        //    SqlDataAdapter sda = new SqlDataAdapter();
        //    DataTable dt = objDUT.GetDataTable(query);
        //    if (dt.Rows.Count > 0)
        //    {

        //        ddlcaption.DataSource = dt;
        //        ddlcaption.DataTextField = "caption";
        //        ddlcaption.DataValueField = "comsid";
        //        ddlcaption.DataBind();
        //        ddlcaption.Items.Insert(0, new ListItem("--Selected Caption--", "0"));
        //    }
        //}
        bindclear();

    }
    public void bindclear()
    {
        
        txtsubject.Text = ""; 
        txtbodymessage.Text = "";
        txthostemail.Text = "";
        txtsendemail.Text = "";
        txtsendpass1.Text = "";
    }
    //public void BindCaption()
    //{
    //    bindclear();
    //    query = @"select comsid,caption,Subject,Body_Message,Support_Name,senderemailid,senderpassword,sender_SMTP from company_mail_settings where comsid=" + ddlcaption.SelectedValue + "";
    //    SqlDataAdapter sda = new SqlDataAdapter();
    //    DataTable dt = objDUT.GetDataTable(query);
    //    if (dt.Rows.Count > 0)
    //    {

    //        txtsubject.Text = dt.Rows[0]["Subject"].ToString();
    //        txtbodymessage.Text = dt.Rows[0]["Body_Message"].ToString();
    //        txthostemail.Text = dt.Rows[0]["sender_SMTP"].ToString();
    //        txtsendemail.Text = dt.Rows[0]["senderemailid"].ToString();
    //        txtsendpass1.Text = dt.Rows[0]["senderpassword"].ToString();
    //    }
    //}
    
    
    //protected void ddlcaption_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    if (ddlcaption.SelectedIndex > 0)
    //        BindCaption();
    //}
}