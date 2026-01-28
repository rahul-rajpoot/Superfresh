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

public partial class TLC_Admin_inbox : System.Web.UI.Page
{
    int i = 0, k = 0;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    MemberMaster objMemberMaster = new MemberMaster();
    int roleID;
    string toAdd;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        if (Session["RoleID"] != null)
        {
            roleID = int.Parse(Session["RoleID"].ToString());

        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count != 0)
            {
                if (Request.QueryString["from"].ToString() == "delete")
                {
                    lblMsg.Text = "Message Deleted!!";
                    lblMsg.BackColor = System.Drawing.Color.Yellow;
                }
            }
            fillInbox();
            
        }
    }
    private void fillInbox()
    {

        DataTable dt1 = null;
        dataGrid1.DataSource = dt1;
        dataGrid1.DataBind();
        DataTable dt = objDUT.GetDataTable("select bi.*,left(bi.message,70) as msg,case when bi.FromRegNo=1 then 'Administrator'  else bm.brname end as Branchname from branch_mailbox bi,branch_master bm where (bi.fromregno=bm.brid and bi.Isactive=1 and  bi.ToRegno='" + Session["BFID"].ToString() + "') or  (bi.fromregno=bm.brid and bi.FromRegNo=1 and bi.toregno=0 and bi.toall=1) order by bi.MsgId desc");
        dataGrid1.DataSource = dt;
        dataGrid1.DataBind();
        if (dt.Rows.Count <= 0)
        {
            lblMsg.Text = "No Message in your Inbox";
            tr1.Visible = false;
        }

    }
    protected string FillSerialNumber()
    {
        i = i + 1;
        return i.ToString();
    }
   
    protected void btnComp_Click(object sender, EventArgs e)
    {
        Response.Redirect("MsgSelector.aspx");
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {

       
    }
   
    protected void dataGrid1_ItemCommand1(object source, RepeaterCommandEventArgs e)
    {
        string comName = e.CommandName.ToString();
        //string msgId = dataGrid1.DataKeys[e.Item.ItemIndex].ToString();
        HiddenField HFmsgID = (HiddenField)e.Item.FindControl("HFmsgID");
        HiddenField fgh = (HiddenField)e.Item.FindControl("HiddenField1");
        if (comName == "Reply")
        {
             toAdd = objDUT.GetScalar("Select FromRegNo From Branch_mailbox where MsgId=" + HFmsgID.Value.ToString()).ToString();
             if (toAdd == "")
             {
                 toAdd = objDUT.GetScalar("Select slid From Branch_mailbox where MsgId=" + HFmsgID.Value.ToString()).ToString();
                 Response.Redirect("ComposeMsg.aspx?to=" + toAdd + "&f=seller&msgId=" + HFmsgID.Value.ToString());
             }
             else
             {
                 Response.Redirect("ComposeMsg.aspx?to=" + toAdd + "&f=inbox&msgId=" + HFmsgID.Value.ToString());
             }
        }
        else if ((comName == "Show") || (comName == "Show"))
        {
            //string toAdd = objDUT.GetScalar("Select FromRegNo From Branch_mailbox where MsgId=" + msgId).ToString();
            Response.Redirect("ShowMessage.aspx?msgId=" + HFmsgID.Value.ToString() + "&f=inbox");
        }



        //else if ((comName == "Show1") || (comName == "Show1"))
        //{
        //    //string toAdd = objDUT.GetScalar("Select slid From Branch_mailbox where MsgId=" + HFmsgID.Value.ToString()).ToString();
        //    Response.Redirect("ShowSellerMessage.aspx?msgid=" + fgh.Value.ToString() + "&f=inbox");
        //}

        ////for (int k = 1; k <= dataGrid1.PageCount; k++)
        ////{
        //dataGrid1.CurrentPageIndex = dataGrid1.CurrentPageIndex + 1;
        //    DataTable dt = objDUT.GetDataTable("Select i.*, Replace(m.memcode,'-237','Administrator') as memcode From Branch_mailbox i inner join Member_Master m on i.FromRegNo=m.RegNo  where (i.ToRegNo='1') and i.Activeflag=1 and toall=0");
        //    dataGrid1.DataSource = dt;
        //    dataGrid1.DataBind();
        ////}
    }
    protected void btnDelete_Click(object sender, ImageClickEventArgs e)
    {
        //for (int j = 0; j < dataGrid1.Items.Count; j++)
        //{
        //    CheckBox ch = (CheckBox)dataGrid1.Items[j].FindControl("ch1");
        //    if (ch.Checked)
        //    {
        //        k++;
        //        string MsgId = dataGrid1.Items[j].ToString();
        //        objDUT.ExecuteSql("Update Branch_mailbox set Activeflag=0 where MsgId='" + MsgId + "'");
        //    }
        //}
        //if (k.Equals(0))
        //{
        //    lblMsg.Text = "Select Message to Delete";
        //}
        //else
        //{
        //    lblMsg.Text = k.ToString() + " Message Deleted";
        //    fillInbox();
        //}




        for (int j = 0; j < dataGrid1.Items.Count; j++)
        {
            CheckBox ch = (CheckBox)dataGrid1.Items[j].FindControl("ch1");
            if (ch.Checked)
            {
                k++;

                HiddenField hd1 = (HiddenField)dataGrid1.Items[j].FindControl("HFmsgID");
                string MsgId = dataGrid1.Items[j].ToString();
                objDUT.ExecuteSql("Update Branch_mailbox set IsActive=0 where MsgId='" + hd1.Value + "'");
            }
        }

        if (k.Equals(0))
        {
            lblMsg.Text = "Select Message to Delete";
        }
        else
        {
            lblMsg.Text = k.ToString() + " Message Deleted";
            fillInbox();
        }

    }
}

