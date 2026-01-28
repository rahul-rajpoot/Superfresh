using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_newMessageDetail : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataTable dt = null;
    string MSGID = string.Empty;
    long msgcode = 0;
    StringBuilder msgbody = new StringBuilder();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString.Count <= 0)
        {
            Response.Redirect("Mailbox.aspx");
        }


        if (!Page.IsPostBack)
        {
            msgcode = Convert.ToInt64(Request.QueryString[0].ToString());
            msgcode = msgcode / 875473534674;
            MSGID = Convert.ToString(msgcode);
            try
            {
                string query = @"   
    Select  ml.MsgSubject as 'Subject' , isnull(mm.loginid, 'Admin') As 'fromLoginID' ,
    isnull(mm.fname,'')+' '+isnull(mm.lname,'Administrator') as 'From_Name' , isnull(mm2.loginid, 'Admin') as 'ToLoginID' ,
     isnull(mm2.fname,'')+' '+isnull(mm2.lname,'') as 'to_Name'  ,ml.senddate , 
     datename (dw,ml.senddate) + ','+ datename (mm,ml.senddate)+' ,' +
       CAST(dATEPART(DD, ml.senddate) AS vARCHAR)+ ' ' +datename (yyyy,ml.senddate) +' '+datename (hh,ml.senddate)+':'+datename (mi,ml.senddate)  as 'Date',
       ml.message from member_mailbox ml  left outer join member_master mm on mm.regno = ml.fromregno left outer join member_master mm2 
       on ml.toregno = mm2.regno where msgid='" + MSGID + "' and isactive=1";
                dt = objDUT.GetDataTable(query);
                if (dt.Rows.Count > 0)
                {
                    lbl_subject.Text = dt.Rows[0]["Subject"].ToString();
                    lbl_from_name.Text = dt.Rows[0]["From_Name"].ToString();
                    lbl_fromuserid.Text = dt.Rows[0]["fromLoginID"].ToString();
                    lbl_to_name.Text = dt.Rows[0]["to_Name"].ToString();
                    lbl_touserid.Text = dt.Rows[0]["ToLoginID"].ToString();
                    lbl_date.Text = dt.Rows[0]["Date"].ToString();
                    msgbody.Append(@"<center><h4> Mr. " + dt.Rows[0]["From_Name"].ToString() + "</h4></center>");
                    msgbody.Append(dt.Rows[0]["message"].ToString());
                    Message_Div.InnerHtml = msgbody.ToString();

                }
                Attachments();
            }
            catch (Exception excep)
            {
                Response.Redirect("newMailbox.aspx");
            }
            finally
            {
                dt.Dispose();
            }
        }

    }
    private void Attachments()
    {
        int AttachmentCount = Convert.ToInt32(objDUT.GetScalar("Select * from Mail_attachments where msgid=" + MSGID));
        if (AttachmentCount > 0)
        {
            Attachments_Div.Visible = true;
            dt = objDUT.GetDataTable("Select msgid ,Name , size , url   from Mail_attachments where msgid=" + MSGID);
            AttachmentsRepeater.DataSource = dt;
            AttachmentsRepeater.DataBind();
        }
        int res = objDUT.ExecuteSql("update  Member_mailbox set seen=1 , readDate = dateadd(mi ,330 , getutcdate()) where seen=0 and  msgid=" + MSGID);
    }
}