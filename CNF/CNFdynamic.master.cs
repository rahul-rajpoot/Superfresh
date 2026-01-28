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

public partial class CNFdynamic : System.Web.UI.MasterPage
{
    DataUtility objDUT = new DataUtility();
    string url;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        url = Request.Url.ToString();
        if (Session["CNF"] == null)
        {
            Response.Redirect("logout.aspx");
        }
        if (Session["AssTO"].ToString() != "104")
        {
            Response.Redirect("logout.aspx");
        }


        if (Session["username"] != null)
        {
            Response.ClearHeaders();
            Response.AddHeader("Cache-Control", "no-cache, no-store, max-age=0, must-revalidate");
            Response.AddHeader("Pragma", "no-cache");
            lblUserName.Text = Convert.ToString(Session["UserName"]);
            Session["currency"] = objDUT.GetScalar("select currency from company_setting").ToString();            
        }
        else
        {
            achpass.Visible = false;
            Response.Redirect("~/admin?redirectUrl=" + url);
            Page.Header.DataBind(); 
        }
      
        if (!Page.IsPostBack)
        {
            divMenu.InnerHtml = RenderMenu(Session["RoleID"].ToString());
        }
    }
    /// <summary>
    /// This is For Generate Menu By User Id.
    /// </summary>
    public string RenderMenu(string userId)
    {
        StringBuilder content = new StringBuilder();
        content.AppendFormat(@"<div align=""center"" style=""float: left; width: 100%; margin-top:10px;"" class="""">");
        DataTable dt = new DataTable();

        if (Session["RootNode"] != null)
        {
            dt = (DataTable)Session["RootNode"];
        }
        else
        {
            string query11 = "select tr.id,tr.title,tr.ParentId,tr.Url,tr.AssociatedTO,tr.Image_url, childnodecount=(select count(*) from tblmenu t where t.parentID=tr.id) from tblmenu tr where tr.associatedto='" + Session["AssTO"].ToString() + "' and tr.IsActive=1 and tr.IsDeleted=0 order by tr.displayorder";
            dt = objDUT.GetDataTable(query11);
            Session["RootNode"] = dt;
        }


        IEnumerable query = from d in dt.AsEnumerable() where d.Field<int>("ParentId") == 0 select d;
        int count = 0;

        foreach (DataRow dr in query)
        {
            int countparent = Convert.ToInt32(dr["childnodecount"].ToString());
            //string width = (100 / countparent).ToString() + "%";
            string width = (100 / 7).ToString() + "%";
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

        Response.Redirect("~/logout.aspx");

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
        Response.Redirect("news.aspx");
    }
    protected void lnkmyprofile_Click(object sender, EventArgs e)
    {
       // int franchisee = Convert.ToInt32(objDUT.GetScalar("select Userid from Branch where  Userid=" + Session["CNF"] + "").ToString());
        Response.Redirect("MyProfile.aspx?id=" + 2);
    }
}