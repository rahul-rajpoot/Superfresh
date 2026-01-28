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
using SmartSoft.QueryStringEncryption;


public partial class BOM_CustomerMaster : System.Web.UI.MasterPage
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty, maxregCookies = string.Empty;
    public string webRoot = ConfigurationManager.AppSettings["webRoot"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        url = Request.Url.ToString();
        if (Session["Mloginid"] == null || Session["MaxReg"] == null || Session["member"] == null)
        {
            Response.Redirect("login.aspx?redirectUrl=" + url);
        }
        maxregCookies = Convert.ToString(Session["MaxReg"]);
        Response.Cookies["Userregnocook"].Value = maxregCookies != string.Empty ? maxregCookies : null;
        pageName = Utility.GetCurrentPagename();
        if (!IsPostBack)
        {
            Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
            userName.Text = objDUT.GetScalar("Select loginid from Member_Master where loginid='" + Session["Mloginid"].ToString() + "'").ToString() + " / " + objDUT.GetScalar("Select randomid from Member_Master where loginid='" + Session["Mloginid"].ToString() + "'").ToString();
            userName.ToolTip = objDUT.GetScalar("Select randomid from Member_Master where loginid='" + Session["Mloginid"].ToString() + "'").ToString();
            string image_name = (String)objDUT.GetScalar("Select profileimage from Member_Master where loginid='" + Session["Mloginid"].ToString() + "'");
            userImg.ImageUrl = @"../" + image_name;
            string logo_img = (String)objDUT.GetScalar("select com_logo from company_setting where compid=1");
            logo.ImageUrl = logo_img;


            if (Session["MaxReg"] == null)
            {
                Response.Redirect("login.aspx");
            }
            bindMember();
            Currency_Master();
        }
        Bind_Notification();
        string s = Session["Mloginid"].ToString();

        Notification.GetNotificationDetails("View", 0, Convert.ToInt64(Session["MaxReg"]));

        string _Epin = @"select top(1)EpinNumber from Epin_Master  where sepinid<>0 and regno=0 order by epinid";
        Int64 _ePin = Convert.ToInt64(objDUT.GetScalar(_Epin));
        referrallink.Value = webRoot + "joinMember.aspx?id=" + Encryption64.Encrypt(s, "2") + "";//&" + Encryption64.Encrypt(_ePin.ToString(), "1") + "";
        b_link.HRef = "http://www.facebook.com/sharer.php?u=" + referrallink.Value;
        tw_link.HRef = "http://twitter.com/share?url=" + referrallink.Value;
        go_link.HRef = "https://plus.google.com/share?url=" + referrallink.Value;


    }
    protected void bindMember()
    {
        query = "select i.* , I.senddate as 'Date', I.msgid , isnull(M.regno,0) as 'Regno', (Replace(Title,'-Select Title-','')+' '+fname+' '+lname) as name, isnull(m.loginid,'Administrator') as 'loginid', M.RegDate, I.Message from Member_mailbox I left outer join MEMBER_Master M on i.FromRegNo=m.RegNo where    I.seen=0 and   i.ToRegNo= '" + Session["MaxReg"] + "' order by i.SendDate desc";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            RepMessage.DataSource = dt;
            RepMessage.DataBind();
            lblMessageCount.Text = dt.Rows.Count.ToString();
            lblNewMessage.Text = dt.Rows.Count.ToString();
        }
    }

    private void Currency_Master()
    {
        DataTable dt = objDUT.GetDataTable("Select CMID , CID , CurrencyRate , CurrencyCode, CurrencyName ,CurrencySymbol, CountryName  , '../Flag/'+Cast(CMID as varchar)+'.png' as 'Flag' from Currency_Master");
        //Currency_MasterRep.DataSource = dt;
        //Currency_MasterRep.DataBind();
        //lblCurrencyCount.Text = dt.Rows.Count.ToString();
        //dt.Dispose();

    }
    protected void RepMessage_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            System.Web.UI.HtmlControls.HtmlImage imgAvtar = e.Item.FindControl("imgAvtar") as System.Web.UI.HtmlControls.HtmlImage;
            System.Web.UI.HtmlControls.HtmlInputHidden hidReg = e.Item.FindControl("hidReg") as System.Web.UI.HtmlControls.HtmlInputHidden;
            imgAvtar.Src = Int64.Parse(hidReg.Value) == 0 ? "~/MImage/Admin_S.png" : "~/" + Convert.ToString(objDUT.GetScalar("Select profileimage from Member_master where regno='" + hidReg.Value + "'"));
            //imgAvtar.Src = "~/"+Convert.ToString(objDUT.GetScalar("Select profileimage from Member_master where regno='"+hidReg.Value+"'"));
        }
    }
    protected void Notification_onItemCommand(object sender, RepeaterCommandEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {

            HtmlInputHidden hd_nid = e.Item.FindControl("hd_notificationID") as HtmlInputHidden;
            Notification.GetNotificationDetails("Update", Convert.ToInt32(hd_nid.Value), Convert.ToInt64(Session["MaxReg"]));
        }
    }


    private void Bind_Notification()
    {
        string query = " Select * from Member_Notification where noofnotification is not null or noofnotification > 0 order by noofnotification desc";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            //notificationlebel_count1.Text = dt.Rows.Count.ToString();
            // notificationlebel_count2.Text = dt.Rows.Count.ToString();
            //Repeater_Notificatiopn.DataSource = dt;
            //Repeater_Notificatiopn.DataBind();

        }
    }

    protected void Currency_MasterRep_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

    }
    protected void Currency_MasterRep_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {

    }

}
