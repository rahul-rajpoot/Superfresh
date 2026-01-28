using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.IO;
public partial class BOM_MessageDetail : System.Web.UI.Page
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
            CheckStatus(msgcode);
            MSGID = Convert.ToString(msgcode);
            
            try
            {
                //.
                //.  Select  ml.MsgSubject as 'Subject' , mm.loginid As 'fromLoginID' ,isnull(mm.fname,'')+' '+isnull(mm.lname,'') as 'From_Name' , tbl.username as 'ToLoginID'  ,isnull(temp.Name,'')  as 'to_Name'  ,ml.senddate , datename (dw,ml.senddate) + ','+ datename (mm,ml.senddate)+' ,'+datename (yyyy,ml.senddate) +' '+datename (hh,ml.senddate)+':'+datename (mi,ml.senddate)  as 'Date',ml.message from Admin_mailbox ml  left outer join member_master mm on mm.regno = ml.fromregno left outer join tblEmployee temp on ml.toregno = temp.eid left outer join  tbluser tbl on tbl.eid = temp.eid where msgid='8'  

                string query = @"
                  Select  ml.MsgSubject as 'Subject' , mm.loginid As 'fromLoginID' ,isnull(mm.fname,'')+' '+isnull(mm.lname,'') as 'From_Name' ,
   tbl.username as 'ToLoginID'  ,isnull(temp.Name,'')  as 'to_Name'  ,ml.senddate , datename (dw,ml.senddate) + ','+ datename (mm,ml.senddate)+' '+ CAST(dATEPART(DD, ml.senddate) AS vARCHAR)+' ,'+datename (yyyy,ml.senddate) +' '+datename (hh,ml.senddate)+':'+datename (mi,ml.senddate)  as 'Date',ml.message from Admin_mailbox ml  
   left outer join member_master mm on mm.regno = ml.fromregno left outer join tblEmployee temp on ml.toregno = temp.eid left outer join 
    tbluser tbl on tbl.eid = temp.eid where msgid=
        '"+MSGID+"'";
                 dt = objDUT.GetDataTable(query);
                if (dt.Rows.Count > 0)
                {
                    lbl_subject.Text = dt.Rows[0]["Subject"].ToString();
                    lbl_from_name.Text = dt.Rows[0]["From_Name"].ToString();
                    lbl_fromuserid.Text = dt.Rows[0]["fromLoginID"].ToString();
                    lbl_to_name.Text = dt.Rows[0]["to_Name"].ToString();
                    lbl_touserid.Text = "Administration";
                    lbl_date.Text = dt.Rows[0]["Date"].ToString();
                    msgbody.Append(@"<center><h4> Mr. "+dt.Rows[0]["From_Name"].ToString()+"</h4></center>");
                    msgbody.Append(dt.Rows[0]["message"].ToString());
                    Message_Div.InnerHtml = msgbody.ToString();

                }
                Attachments();
                HiddenFieldMsgID.Value = lbl_fromuserid.Text.ToString();
            }
            catch (Exception excep)
            {
                Response.Redirect("Mailbox.aspx");
            }
            finally
            {
                dt.Dispose();
            }
        }

    }
    private void CheckStatus(long msgid_p)
    {

        int ctr = Convert.ToInt32(objDUT.GetScalar(" Select Count(msgid) from admin_mailbox where msgid="+msgid_p));

        
        int max_msgid = Convert.ToInt32(objDUT.GetScalar("Select max(msgid) from admin_mailbox"));
        if (msgid_p == max_msgid || msgid_p > max_msgid)
        {
            Nxt_Dummybtn();
        }
        if(msgid_p < max_msgid)
        {
              Nxt_btn();
        }
        else { Nxt_Dummybtn();}
        if (msgid_p > 1)
        {
            Pre_btn();
        }
        else { Pre_Dummybtn(); }
        if (msgid_p == 1)
        {
            Pre_Dummybtn();
        }
        if  (msgid_p >  max_msgid)
        {
            Nxt_Dummybtn();
             Pre_btn();
        }
    }
    private void Attachments()
    {
        int AttachmentCount = Convert.ToInt32(objDUT.GetScalar("Select * from AdminMail_attachments where msgid=" + MSGID));
            if (AttachmentCount > 0)
            {
                Attachments_Div.Visible = true;
                dt = objDUT.GetDataTable("Select msgid ,Name , size , url   from AdminMail_attachments where msgid=" + MSGID);
                AttachmentsRepeater.DataSource = dt;
                AttachmentsRepeater.DataBind();
            }
            int res = objDUT.ExecuteSql("update  Admin_mailbox set seen=1 , readDate = dateadd(mi ,330 , getutcdate()) where seen=0 and  msgid=" + MSGID);
    }
    protected void AttachmentsRepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Download")
        {
            HiddenField url = e.Item.FindControl("urlHiddenField") as HiddenField;
            string filePath = "~/" + url.Value;
            Response.ContentType = ContentType;
            Response.AppendHeader("Content-Disposition", "attachment; filename=" + Path.GetFileName(filePath));
            Response.WriteFile(filePath);
            Response.End();
        }
    }
    protected void Pre_button(object sender, EventArgs e)
    {
        long msgid = (Convert.ToInt64(Request.QueryString[0]) / 875473534674 - 1) * 875473534674;
        Response.Redirect("MessageDetail.aspx?msgid=" + msgid);
    }
    protected void Next_button(object sender, EventArgs e)
    {
        long msgid = (Convert.ToInt64(Request.QueryString[0]) / 875473534674 + 1) * 875473534674;
        Response.Redirect("MessageDetail.aspx?msgid=" + msgid);
    }
    private void Pre_Dummybtn()
    {
        PreButtonView.Disabled = true;
        PreButtonView.Visible = true;
        PreButton.Visible = false;
    }
    private void Pre_btn()
    {
        PreButtonView.Disabled = true;
        PreButtonView.Visible = false;
        PreButton.Visible = true;
    }

    private void Nxt_Dummybtn()
    {
        NextButtonView.Disabled = true;
        NextButtonView.Visible = true;
        NextButton.Visible = false;   
    }
    private void Nxt_btn()
    {
        NextButtonView.Disabled = false;
        NextButtonView.Visible = false;
        NextButton.Visible = true;
    }
}