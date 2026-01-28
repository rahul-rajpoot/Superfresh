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

public partial class BO_ComposeMsg : System.Web.UI.Page
{

    string EmailID, strRegNo;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    MemberMaster objMemberMaster = new MemberMaster();
    int Brid;
    int msgid, to;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["BFID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
       
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"];
        if (!Page.IsPostBack)
        {

            tr2.Visible = false;
            TABLE2.Visible = false;
        }

        if (Request.QueryString.Count > 0)
        {
             to = Convert.ToInt32(Request.QueryString["to"]);
             msgid = Convert.ToInt32(Request.QueryString["msgid"]);
           TABLE1.Visible = false;
           Label1.Text ="";
           TABLE2.Visible = true;
           Label1.Text = objDUT.GetScalar("select Branchname=case when bi.FromRegNo=1 then 'Administrator'  else bm.brname end  from branch_mailbox bi,branch_master bm where bi.fromregno=bm.brid and Isactive=1 and bi.fromRegno='" + to + "' and msgid='" + msgid + "'").ToString();
           if (Label1.Text == "Administrator")
           {
               HiddenField1.Value = "Administrator";
           }
           else
           {
               HiddenField1.Value = "All";
           }
        }
    }
    protected void Button2_Click1(object sender, EventArgs e)
    {
        Response.Redirect("Inbox.aspx");
    }


    protected bool function()
    {

        if (elm1.Text == "")
        {
            lblMsg.Text = "Enter Message";
            lblMsg.ForeColor = System.Drawing.Color.Red;
            return false;
        }


        return true;
    }
    protected void Submit1_ServerClick(object sender, ImageClickEventArgs e)
    {
        if (function())
        {

            //--------------- Save Mail into Database
            if (HiddenField1.Value == "All")
            {

                string query = "Insert Into Branch_mailbox(From_Side,FromRegNo,ToRegNo,MsgType,MsgSubject,Message,SendDate,ReadDate,Attachments,ToAll,IsActive,seen,sentStatus) values(@fromSide,@From,@To,@msgtype,@subject,@message,@Date,@Date,0,1,1,0,1)";

                //************ Create Parameter List 
                SqlParameter[] arrParam = new SqlParameter[9];
                arrParam[0] = new SqlParameter("@msgtype", ddlMsgType.SelectedItem.Text);
                arrParam[1] = new SqlParameter("@subject", txtSubject.Text.Trim());
                arrParam[2] = new SqlParameter("@From", Session["BFID"].ToString());


                DateTime t = DateTime.Now;
                arrParam[3] = new SqlParameter("@Date", t.ToShortDateString());
                if (Request.QueryString.Count > 0)
                {
                  
                    arrParam[4] = new SqlParameter("@To", to);
                }
                else
                {
                    arrParam[4] = new SqlParameter("@To", ddlstoretype.SelectedValue);
                }
                arrParam[5] = new SqlParameter("@message", elm1.Text);

                arrParam[6] = new SqlParameter("@toall", "0");
                arrParam[7] = new SqlParameter("@activeflag", "1");

                arrParam[8] = new SqlParameter("@fromSide", "Stock_Point");

                objDUT.ExecuteSql(arrParam, query);
                lblMsg.Text = "Message Sent!!";
            }

            if (HiddenField1.Value == "Administrator")
            {
                string query = "Insert Into Branch_mailbox(From_Side,FromRegNo,ToRegNo,MsgType,MsgSubject,Message,SendDate,ReadDate,Attachments,ToAll,IsActive,seen,sentStatus) values(@fromSide,@From,@To,@msgtype,@subject,@message,@Date,@Date,0,0,1,0,1)";

                //************ Create Parameter List 
                SqlParameter[] arrParam = new SqlParameter[9];
                arrParam[0] = new SqlParameter("@msgtype", ddlMsgType.SelectedItem.Text);
                arrParam[1] = new SqlParameter("@subject", txtSubject.Text.Trim());
                arrParam[2] = new SqlParameter("@From", Session["BFID"].ToString());


                DateTime t = DateTime.Now;
                arrParam[3] = new SqlParameter("@Date", t.ToShortDateString());
                arrParam[4] = new SqlParameter("@To", "1");
                arrParam[5] = new SqlParameter("@message", elm1.Text);

                arrParam[6] = new SqlParameter("@toall", " ");
                arrParam[7] = new SqlParameter("@activeflag", "1");

                arrParam[8] = new SqlParameter("@fromSide", "Stock_Point");

                objDUT.ExecuteSql(arrParam, query);
                lblMsg.Text = "Message Sent!!";
            }
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("SentMail.aspx");
    }
    protected void Reset1_Click(object sender, ImageClickEventArgs e)
    {
        elm1.Text = "";
        txtSubject.Text = "";
    }
    protected void ddlstoretype_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlstoretype.SelectedIndex > 0)
        {
            Label1.Text = "";
            Label1.Text=ddlstoretype.SelectedItem.Text;
            TABLE2.Visible = true;
               
         }

        
    }
    protected void ddlbranch_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlbranch.SelectedIndex > 0)
        {
            int brvalue = Convert.ToInt32(ddlbranch.SelectedValue);
            int brid = Convert.ToInt32(objDUT.GetScalar("select brid from branch_master where brid='" + brvalue + "'"));
            string brname = objDUT.GetScalar("select brname from branch_master where brid='" + brvalue + "'").ToString();
            Session["BRName"] = brname;
            Session["BRIDTO"] = brid;
            Label1.Text = ddlbranch.SelectedItem.Text;
            TABLE2.Visible = true;
            //HiddenField1.Value = "individual";
        }
    }
    protected void RadioButton1_CheckedChanged(object sender, EventArgs e)
    {
        Label1.Text = "";
        HiddenField1.Value = "";
        tr2.Visible = false;
        HiddenField1.Value = "Administrator";
        Label1.Text = "Administrator";
        TABLE2.Visible = true;
    }
    protected void RadioButton4_CheckedChanged(object sender, EventArgs e)
    {
        Label1.Text = "";
        HiddenField1.Value = "All";
        tr2.Visible = true;
        string qry = null;
        DataTable dt = null;
        qry = "select brid,BrcodeName=brname+'('+brcode+')' from branch_master where brid=(select parentID from branch_master where brid='" + Session["BFID"].ToString() + "')";
        dt = objDUT.GetDataTable(qry);
        if (dt.Rows.Count > 0)
        {
            ddlstoretype.DataSource = dt;
            ddlstoretype.DataTextField = "BrcodeName";
            ddlstoretype.DataValueField = "brid";
            ddlstoretype.DataBind();
            dt.Dispose();
        }
        ddlstoretype.Items.Insert(0, new ListItem("--Select--", "0"));

    }
    protected void Button2_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("Inbox.aspx");
    }
}