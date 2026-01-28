using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI.HtmlControls;
using System.IO;
using System.Configuration;

public partial class BOA_AdminMaster : System.Web.UI.MasterPage
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;
    Company company = null;
    protected void Page_Load(object sender, EventArgs e)
    {

        url = Request.Url.ToString();
        if (Session["User"] == null)
        {
            Response.Redirect("login.aspx?redirectUrl=" + url);
        }
        pageName = Utility.GetCurrentPagename();
        if (!IsPostBack)
        {
            double joiningstop = Convert.ToDouble(objDUT.GetScalar("select limits from settings where caption='UnderMaintenance' and sid=5"));
            if (joiningstop == 0)
            {
                addnew.HRef = "../TermCondition.aspx";
            }
            else
            {
                addnew.HRef = "../Stopwesite.htm";
            }
            // Chart.JoiningChart();
            Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
            userName.Text = Session["username"].ToString();
            if (Session["ADID"] == null)
            {
                Response.Redirect("login.aspx");
            }
            bindMember();
            Small_ProfileImage();
            string logo_img = (String)objDUT.GetScalar("select com_logo from company_setting where compid=1");
            logo.ImageUrl = logo_img;
        }

        Notification.GetNotificationDetails("View", 0);
        Bind_Notification();
        Currency_Master();
    }
    public void Small_ProfileImage()
    {

        company = (Company)Session["Company"];
        userImg.ImageUrl = "Images/alps.png";
    }
    protected void bindMember()
    {
        query = "select top 5 I.MSGID   ,M.regno, (Replace(Title,'-Select Title-','')+' '+fname+' '+lname) as name,M.Loginid,M.RegDate, I.Message ,I.sendDate as 'Date' from MEMBER_Master M, admin_mailbox I where M.regNo=I.fromRegNo and I.seen=0 ";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            RepMessage.DataSource = dt;
            RepMessage.DataBind();
            lblMessageCount.Text = dt.Rows.Count.ToString();
            lblNewMessage.Text = dt.Rows.Count.ToString();
        }
    }
    protected void RepMessage_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            System.Web.UI.HtmlControls.HtmlImage imgAvtar = e.Item.FindControl("imgAvtar") as System.Web.UI.HtmlControls.HtmlImage;
            System.Web.UI.HtmlControls.HtmlInputHidden hidReg = e.Item.FindControl("hidReg") as System.Web.UI.HtmlControls.HtmlInputHidden;
            //imgAvtar.Src = "~/mImage/" + hidReg.Value + ".JPG";
            //  Update Company_settings Set Default_value='" + NotesUrl1 + "' where Comid='6'
            userImg.ImageUrl = Application["webRoot"] + "/" + Convert.ToString(objDUT.GetScalar("Select Default_value from Company_settings where Comid='6'"));
            
            
        }
    }
    protected void Notification_onItemCommand(object sender, RepeaterCommandEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            HtmlInputHidden hd_nid = e.Item.FindControl("hd_notificationID") as HtmlInputHidden;
            Notification.GetNotificationDetails("Update", Convert.ToInt32(hd_nid.Value));
        }
    }


    private void Bind_Notification()
    {
        string query = " Select * from Sys_Notification where nid in(1,4,3) order by noofnotification desc";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            //notificationlebel_count1.Text = dt.Rows.Count.ToString();
            notificationlebel_count2.Text = dt.Rows.Count.ToString();
            Repeater_Notificatiopn.DataSource = dt;
            Repeater_Notificatiopn.DataBind();

        }
        notificationlebel_count1.Text = string.Format("{0:0}", objDUT.GetScalar("select count(*) from Sys_Notification where noofnotification>0 and nid in(1,4,3)").ToString());
    }

    protected void RepMessage_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

    }
    private void Currency_Master()
    {
        DataTable dt = objDUT.GetDataTable("Select CMID , CID , CurrencyRate , CurrencyCode, CurrencyName ,CurrencySymbol, CountryName  , '../Flag/'+Cast(CMID as varchar)+'.png' as 'Flag' from Currency_Master");
        Currency_MasterRep.DataSource = dt;
        Currency_MasterRep.DataBind();
        lblCurrencyCount.Text = dt.Rows.Count.ToString();
        dt.Dispose();

    }
    protected void Currency_MasterRep_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

    }
    protected void Currency_MasterRep_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {

    }

}
