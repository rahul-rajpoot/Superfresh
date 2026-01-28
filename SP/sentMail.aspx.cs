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

public partial class TLC_Admin_SentMail : System.Web.UI.Page
{
    int roleID;
    int i = 0, k = 0;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    MemberMaster objMemberMaster = new MemberMaster();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["BFID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
     
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"];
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
       

       
    //DataTable dt = objDUT.GetDataTable("Select i.*, isnull(Replace(m.LoginId,'rootid','Administrator'),'All') as loginid From Member_Inbox i Left join Member_Master m on i.TORegNo=m.RegNo  where (i.FromRegNo=1) and i.Activeflag=1 order by msgid desc");
        DataTable dt = objDUT.GetDataTable("select bi.*,Status=case when bi.seen=1 then 'Seen' when bi.seen=0 then 'Unseen' end,case when bi.ToRegNo=1 then 'Administrator'  else bm.brname end as Branchname from branch_mailbox bi,branch_master bm where bi.ToRegNo=bm.brid and bi.IsActive=1 and bi.FromRegNo='" + Session["BFID"].ToString() + "' order by bi.MsgId desc");

           if (dt.Rows.Count > 0)
          {         
         
          dataGrid1.DataSource = dt;
          dataGrid1.DataBind();
           }
         else
        {
            lblMsg.Text = "No Message in your Sent msg Folder";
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
        //Response.Redirect("MsgSelector.aspx");
        Response.Redirect("ComposeMsg.aspx?to=1&f=all");
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("Inbox.aspx");
    }
    protected void dataGrid1_ItemDataBound(object sender, DataGridItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            HiddenField hf1 = (HiddenField)e.Item.FindControl("hfm");



            ImageButton im = (ImageButton)e.Item.FindControl("Img11");
            if (hf1.Value == "True" || hf1.Value == "1")
            {
                im.Visible = true;
            }
            else
            {
                im.Visible = false;
            }

            Label lblK = (Label)e.Item.FindControl("lblKid");
            if (lblK.Text == "0")
            {
                lblK.Text = "All Business Plan";
            }
            else
            {
                lblK.Text = objDUT.GetScalar("Select Kcode From kit_master where kid=" + lblK.Text).ToString();
            }
        }
    }
   
    protected void dataGrid1_ItemCommand1(object source, RepeaterCommandEventArgs e)
    {
        string comName = e.CommandName.ToString();
        //string msgId = dataGrid1.DataKeys[e.Item.ItemIndex].ToString();
        HiddenField HFmsgID = (HiddenField)e.Item.FindControl("HFmsgID");

        HiddenField fgh = (HiddenField)e.Item.FindControl("HiddenField1");
        if (comName == "Reply")
        {

            string toAdd = objDUT.GetScalar("Select toRegNo From Member_Inbox where MsgId=" + HFmsgID.Value.ToString()).ToString();
            Response.Redirect("ComposeMsg.aspx?to=" + toAdd + "&f=inbox&msgId=" + HFmsgID.Value.ToString());
        }
        else if ((comName == "Show") || (comName == "Show"))
        {
            //string toAdd = objDUT.GetScalar("Select FromRegNo From Member_Inbox where MsgId=" + msgId).ToString();
            Response.Redirect("Show_SentMessage.aspx?msgId=" + HFmsgID.Value.ToString() + "&f=inbox");
        }



        else if ((comName == "Show1") || (comName == "Show1"))
        {
            //string toAdd = objDUT.GetScalar("Select slid From Member_Inbox where MsgId=" + HFmsgID.Value.ToString()).ToString();
            Response.Redirect("ShowSellerMessage.aspx?msgid=" + HFmsgID.Value.ToString() + "&f=inbox");
        }

        else if (comName == "Edit")
        {
            Response.Redirect("ComposeMsg.aspx?to=1&f=Edit&msgId=" + HFmsgID.Value.ToString());
        }
    }
    protected void btnDelete_Click(object sender, ImageClickEventArgs e)
    {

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

        //if (dataGrid1.Items.Count != 0)
        //{
        //    btnDelete.Visible = true;
        //    for (int j = 0; j < dataGrid1.Items.Count; j++)
        //    {
        //        CheckBox ch = (CheckBox)dataGrid1.Items[j].FindControl("ch1");
        //        HiddenField hf = (HiddenField)dataGrid1.Items[j].FindControl("HFmsgID");
        //        HiddenField hf1 = (HiddenField)dataGrid1.Items[j].FindControl("HiddenField1");
        //        {

        //            k++;
        //            string MsgId = hf.Value.ToString();
        //            string slid = hf1.Value.ToString();
              
        //            objDUT.ExecuteSql("Update Member_Inbox set Activeflag=0 where MsgId='" + MsgId + "'");
            
        //        }
        //    }
        //    if (k.Equals(0))
        //    {
        //        lblMsg.Text = "Select Message to Delete";
        //    }
        //    else
        //    {
        //        lblMsg.Text = k.ToString() + " Message Deleted";
        //        fillInbox();
        //    }
        //}
        //else
        //{
        //    lblMsg.Text = " No Sent Message Available";
        //    btnDelete.Visible = false;
        //}
    }
}


