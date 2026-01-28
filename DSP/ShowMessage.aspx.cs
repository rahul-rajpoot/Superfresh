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

public partial class FRANCHISEE_ShowMessage : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    SqlDataReader sdr;
    MemberMaster objMemberMaster = new MemberMaster();
    string MsgId;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["FRID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"];
        if (!Page.IsPostBack)
        {


            MsgId = Request.QueryString[0].ToString();
            objDUT.ExecuteSql("Update Branch_mailbox Set ReadDate=(select getdate()),seen=1 where MsgId=" + MsgId);
            sdr = objDUT.GetDataReader("select bi.*,case when bi.FromRegNo=1 then 'Administrator'  else bm.brname end as Branchname from branch_mailbox bi,branch_master bm where bi.fromregno=bm.brid and Isactive=1 and bi.msgid='" + MsgId + "' and (bi.ToRegno='" + Session["FRID"].ToString() + "' or bi.toregno=0) order by bi.MsgId desc");
            while (sdr.Read())
            {
                DateTime t = Convert.ToDateTime(sdr["SendDate"].ToString());
                lblDate.Text = t.ToString("dd/MM/yyyy");
                lblFromAdd.Text = sdr["Branchname"].ToString();
                lblMessage.Text = sdr["Message"].ToString();
                lblMsgType.Text = sdr["MsgType"].ToString();
                lblSubject.Text = sdr["MsgSubject"].ToString();
                HiddenField1.Value = sdr["MsgId"].ToString();

            }
            sdr.Close();


        }
    }
    protected void btnInbox_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("Inbox.aspx");
    }
    protected void btnComp_Click(object sender, EventArgs e)
    {
        MsgId = HiddenField1.Value;
        string toAdd = objDUT.GetScalar("Select FromRegNo From Branch_mailbox where MsgId=" + MsgId).ToString();

        Response.Redirect("ComposeMsg.aspx?to=" + toAdd + "&f=inbox&msgId=" + MsgId);

    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        MsgId = HiddenField1.Value;
        objDUT.ExecuteSql("Update Branch_mailbox Set IsActive=0 where MsgId=" + MsgId);
        Response.Redirect("SentMail.aspx");
    }
}