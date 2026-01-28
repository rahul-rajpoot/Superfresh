using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Text;
using System.IO;

public partial class BOM_TicketDetail : System.Web.UI.Page
{
    DataUtility data = new DataUtility();
    DataTable dt;
    string MsgID = string.Empty;
    long mid = 0, RMID = 0;
    DateTime createtime;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            try
            {
                createtime = DateTime.UtcNow.AddMinutes(480);
                mid = long.Parse(Request.QueryString[0]) / 32987;
                RMID = long.Parse(Request.QueryString[1]);
                dt = data.GetDataTable(@"select 'loginid'=case when m.loginid='rootid' then 'Administrator' else m.loginid  end , 
                                    'msgStatus' =  case ms.messagestatus when 1 then 'New' when 2 then 'Open' when 3 then 'Closed' else '' end, 
                                    'priority'= case ms.priority when 1 then 'Normal' when 2 then 'Urgent' when 3 then 'Very Urgent' else 'Normal' end,
                                   m.loginid as fullname,m.EmailID,m.mobile, ms.msgCode, ms.msgSubject from Member_Master M, tblSupport_Mailbox ms
                                    where m.regNo = ms.fromRegNo  and ms.msgid =" + mid + "");

                // MessageRepeater.DataSource = dt;
                // MessageRepeater.DataBind();

                lblMsgID.Text = dt.Rows[0]["MsgCode"].ToString();
                lblMsgSub.Text = dt.Rows[0]["MsgSubject"].ToString();
                lblStatus.Text = dt.Rows[0]["msgStatus"].ToString() + " (" + data.GetScalar("select case  sendstatus when 1 then 'New' when 2 then 'Read' when 3 then 'Update' else 'Repleid' end as 'sendstatus' from tblSupportMailbox_Reply where rmsgid=" + RMID + "") + ")";
                lblPriority.Text = dt.Rows[0]["priority"].ToString();
                lblFullName.Text = dt.Rows[0]["Fullname"].ToString();
                lblContact.Text = dt.Rows[0]["mobile"].ToString();
                lblEmail.Text = dt.Rows[0]["emailID"].ToString();
                bindrepeater(mid);
                if (lblStatus.Text == "Closed")
                {
                    btReplt.Enabled = false;
                }
                data.ExecuteSql("update tblSupportMailbox_Reply set readdate='" + createtime + "', sendstatus=2 where rmsgid=" + RMID + " and toregno=" + Session["MaxReg"] + " and readdate is null");
                data.ExecuteSql("update tblSupport_Mailbox set readdate='" + createtime + "', messagestatus=2 where msgid=" + mid + " and toregno=" + Session["MaxReg"] + " and readdate is null");
            }
            catch
            { }
        }
    }
    public void bindrepeater(long mid)
    {
        DataTable _dt = data.GetDataTable(@"select 'loginid'=case when m.loginid='rootid' then 'Administrator' else m.loginid  end , md.message as 'reply',
                                    'msgStatus' =  case ms.messagestatus when 1 then 'Open' when 2 then 'Replied' when 3 then 'Closed' else '' end, 
                                    'priority'= case ms.priority when 1 then 'Normal' when 2 then 'Urgent' when 3 then 'Very Urgent' else 'Normal' end,
                                    md.sendDate as 'replyDate',m.fname+' '+m.lname as fullname,m.EmailID,m.mobile, ms.msgCode, ms.msgSubject from Member_Master M, tblSupport_Mailbox ms, tblSupportMailbox_Reply md
                                    where m.regNo = md.fromRegNo and ms.msgid = md.msgid and ms.msgid =" + mid + " order by md.senddate desc");
        if (_dt.Rows.Count > 0)
        {
            MessageRepeater.DataSource = _dt;
            MessageRepeater.DataBind();
        }
    }

    protected void btReplt_Click(object sender, EventArgs e)
    {
        Response.Redirect("ReplyTickets.aspx?msgid=" + Request.QueryString[0] + "&rmsgid=" + Request.QueryString[1] + "");
    }
    protected void Unnamed_ServerClick(object sender, EventArgs e)
    {
        Response.Redirect("SupportTickets.aspx");
    }
}