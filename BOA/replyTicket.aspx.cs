using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.Data.SqlClient;

public partial class User_replyTicket : System.Web.UI.Page
{
    DataUtility data = new DataUtility();
    DataTable dt;
    string MsgID = string.Empty;
    long mid = 0, RMSGID=0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            try
            {
               
                mid = long.Parse(Request.QueryString[0]) / 32987;
                RMSGID = long.Parse(Request.QueryString[1]);
                dt = data.GetDataTable(@"select 'loginid'=case when m.loginid='rootid' then 'Administrator' else m.loginid  end , md.message as 'reply',
                                    'msgStatus' =  case ms.messagestatus when 1 then 'Open' when 2 then 'Replied' when 3 then 'Closed' else '' end, 
                                    'priority'= case ms.priority when 1 then 'Normal' when 2 then 'Urgent' when 3 then 'Very Urgent' else 'Normal' end,
                                    md.sendDate as 'replyDate', ms.msgCode, ms.msgSubject, ms.SendDate from Member_Master M, tblSupport_Mailbox ms, tblSupportMailbox_Reply md
                                    where m.regNo = md.fromRegNo and ms.msgid = md.msgid and ms.msgid =" + mid + "");


                MessageRepeater.DataSource = dt;
            MessageRepeater.DataBind();

            lblTicketNo.Text = dt.Rows[0]["MsgCode"].ToString();
            lblSubject.Text = dt.Rows[0]["MsgSubject"].ToString();            
            lblPriority.Text = dt.Rows[0]["priority"].ToString();
            lblDate.Text = dt.Rows[0]["SendDate"].ToString();
            }
             catch
             {

            }
            
        }

    }
    
    protected void SendMail(object sender, EventArgs e)
    {

        try
        {
            if (text_message.Value == "")
            {

                Label1.Text = "Please enter message";
                Label1.CssClass = "span12 alert alert-error";
                return;
            }
           

                mid = long.Parse(Request.QueryString[0]) / 32987;
                SqlParameter[] param = new SqlParameter[5];

                param[0] = new SqlParameter("@FromRegNo", SqlDbType.BigInt);
                param[0].Value = 1;
                param[1] = new SqlParameter("@MsgSubject", SqlDbType.VarChar, 250);
                param[1].Value = "";
                param[2] = new SqlParameter("@Message", SqlDbType.VarChar, 500);
                param[2].Value = text_message.Value.Replace("'", "");
                param[3] = new SqlParameter("@intResult", SqlDbType.Int);
                param[3].Direction = ParameterDirection.Output;
                param[4] = new SqlParameter("@msgID", SqlDbType.BigInt, 8);
                param[4].Value = mid;
                int a = data.ExecuteSqlSP(param, "uspSaveMessage");

                if (a == 1)
                {
                    lblMsg.Text = "Your ticket updated";
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                    Label1.Text = lblMsg.Text;
                    Label1.ForeColor = System.Drawing.Color.Green;
                    Label1.CssClass = "span12 alert alert-success";
                    data.ExecuteSql("update tblSupportMailbox_Reply set sendstatus=4 where rmsgid=" + Request.QueryString[1] + " and toregno=1");
                    data.ExecuteSql("update tblSupportMailbox_Reply set sendstatus=3 where rmsgid=(select max(rmsgid) from tblSupportMailbox_Reply  where  msgid=" + mid + ") and fromregno=1");
                    if (chkclosed.Checked == true)
                    {
                        data.ExecuteSql("update tblSupport_Mailbox set messagestatus=3 where msgid=" + mid + "");
                    }
                    Sendbtn.Disabled = true;
                }
            
        }
        catch (Exception ex)
        {
            lblMsg.Text = ex.Message;
            lblMsg.ForeColor = System.Drawing.Color.Red;
            Label1.Text = ex.Message;
            Label1.ForeColor = System.Drawing.Color.Red;
            Label1.CssClass = "span12 alert alert-error";
        }
    }

  
}