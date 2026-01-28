using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Collections;
using System.Linq;
using System.Configuration;

public partial class LOC_Locmaster : System.Web.UI.MasterPage
{
    DataUtility objDUT = new DataUtility();
    string url;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        if (Session["LOGID"] == null)
        {
            Response.Redirect("Login.aspx");

        }
        else
        {
            lblBranch.Text = objDUT.GetScalar("select UserName from tbluser where  Userid=" + Session["LOGID"] + "").ToString();
        }
        if (Session["username"] == null)
        {
            url = Request.Url.ToString();
            if (Session["LOGID"] == null)
            {
                Response.Redirect("Login.aspx");
                Page.Header.DataBind();
            }
        }
        else
        {
            Response.ClearHeaders();
            Response.AddHeader("Cache-Control", "no-cache, no-store, max-age=0, must-revalidate");
            Response.AddHeader("Pragma", "no-cache");
            lblUserName.Text = Convert.ToString(Session["UserName"]);
            Session["currency"] = "INR";// objDUT.GetScalar("select currency from company_setting").ToString();

        }
        if (Session["AssociaTo"] != null)
        {
            if (Session["LOGID"].ToString() == "0")
            {
                Response.Redirect("Login.aspx");
            }
        }
       
        if (Session["LOGID"].ToString() != "0")
        {
            achpass.Visible = true;
            achpass.HRef = "ChangePassword.aspx";
            //achpass.HRef = "javascript:;";
        }
        else
        {
            achpass.Visible = false;
        }
        if (!Page.IsPostBack)
        {
            //divMenu.InnerHtml = RenderMenu(Session["UserID"].ToString());
        }
    }
    /// <summary>
    /// This is For Generate Menu By User Id.
    /// </summary>
    //protected void UpdateTimer_Tick(object sender, EventArgs e)
    //{
    //    DateStampLabel.Text = DateTime.Now.ToString();
    //}
    public string RenderMenu(string userId)
    {
        StringBuilder content = new StringBuilder();
        content.AppendFormat(@"<div align=""center"" style=""float: left; width: 100%; margin-top:10px;"" class="""">");
        DataTable dt = new DataTable();

        //if (Session["RootNode"] != null)
        //{
        //    dt = (DataTable)Session["RootNode"];
        //}
        //else
        //{
            string query11 = "select tr.id,tr.title,isnull(tr.ParentId,0) as ParentId,tr.Url,tr.AssociatedTO,tr.Image_url, childnodecount=(select count(*) from tblmenu t where isnull(t.parentID,0)=tr.id) from tblmenu tr where tr.associatedto='" + Session["AssTO"].ToString() + "' and tr.IsActive=1 and tr.IsDeleted=0 order by tr.displayorder";
            dt = objDUT.GetDataTable(query11);
            Session["RootNode"] = dt;
        //}


        IEnumerable query = from d in dt.AsEnumerable() where d.Field<int>("ParentId") == 0 select d;
        int count = 0;

        foreach (DataRow dr in query)
        {
            int countparent = Convert.ToInt32(dr["childnodecount"].ToString());
            //string width = (100 / countparent).ToString() + "%";
            string width = (100 / 9).ToString() + "%";
            if (count == 0 || count > 0)
            {
                string url = dr["Url"].ToString();
                string imageurl = dr["Image_url"].ToString();
                content.AppendFormat(@"<div style=""float: left; width:{0};"">", width);
                content.AppendFormat(@"<a href=""{0}"" data-popupmenu=""{1}"">", url, dr["id"].ToString());
                content.AppendFormat(@"<img src=""{0}"" border=""0"" width=""40"" height=""40"" />", imageurl);
                count++;
            }

            content.AppendFormat(@"<ul id=""{0}"" class=""jqpopupmenu"" >", dr["id"].ToString());
            IEnumerable childNode = from d in dt.AsEnumerable() where d.Field<int>("ParentId") == int.Parse(dr["id"].ToString()) select d;
            foreach (DataRow drChildNode in childNode)
            {

                content.AppendFormat(@"<li><a href=""{0}"">{1}</a><li>", drChildNode["Url"].ToString(), drChildNode["title"].ToString());


            }
            content.AppendFormat(@"</ul>");
            content.AppendFormat(@"</a>");
            content.AppendFormat(@"<br />");
            content.AppendFormat(@"<span class=""menu"">{0}</span>", dr["title"].ToString());

            content.AppendFormat(@"</div>");
        }
        content.AppendFormat(@"</div>");
        string context = content.ToString();
        return content.ToString();
    }
    protected void lbkInbox_Click(object sender, EventArgs e)
    {
        Response.Redirect("Inbox.aspx");
    }
    protected void lnkMyHome_Click(object sender, EventArgs e)
    {
        Response.Redirect("Default.aspx");
    }
    protected void lnkLogOut_Click(object sender, EventArgs e)
    {
        Response.Redirect("Logout.aspx");
    }
    protected void lnkLogOut_Click1(object sender, EventArgs e)
    {

        Response.Redirect("logout.aspx");

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        if (TextBox1.Text != "")
        {
            if (DropDownList1.SelectedIndex > 0)
            {
                this.TextBox1.Attributes.Add("value", this.TextBox1.Text);
                Response.Redirect("Default.aspx?id=" + DropDownList1.SelectedValue + " &text=" + TextBox1.Text.Trim() + "");

            }
        }
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        //  Response.Redirect("news.aspx");
    }
    protected void lnkmyprofile_Click(object sender, EventArgs e)
    {
        int franchisee = Convert.ToInt32(objDUT.GetScalar("select Userid from tbluser where  Userid=" + Session["LOGID"] + "").ToString());
        Response.Redirect("MyProfile.aspx?id=" + franchisee);
    }
}

