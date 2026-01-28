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


public partial class BOM_newSubmitTicket : System.Web.UI.Page
{
    DataUtility data = new DataUtility();
    DataTable dt;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            try
            {

                dt = data.GetDataTable("select (isnull(fname,'')+' '+isnull(lname,'')) as Name, EmailID from Member_Master where regno='" + Session["MaxReg"] + "' ");
                text_Name.Value = dt.Rows[0][0].ToString();
                text_Email.Value = dt.Rows[0][1].ToString();
            }
            catch
            { }
        }
    }
    protected void SendMail(object sender, EventArgs e)
    {

        try
        {
            if (text_message.Value == "")
            {
                Label1.Text = "Please enter message..!!";
                Label1.CssClass = "span12 alert alert-error";
                return;
            }
            if (text_Subject.Value == "")
            {
                Label1.Text = "Please enter subject..!!";
                Label1.CssClass = "span12 alert alert-error";
                return;
            }

            SqlParameter[] param = new SqlParameter[4];

            param[0] = new SqlParameter("@FromRegNo", SqlDbType.BigInt);
            param[0].Value = Convert.ToInt32(Session["MaxReg"]);
            param[1] = new SqlParameter("@MsgSubject", SqlDbType.VarChar, 250);
            param[1].Value = text_Subject.Value.Replace("'", "");
            param[2] = new SqlParameter("@Message", SqlDbType.VarChar, 500);
            param[2].Value = text_message.Value.Replace("'", "");
            param[3] = new SqlParameter("@intResult", SqlDbType.Int);
            param[3].Direction = ParameterDirection.Output;

            int a = data.ExecuteSqlSP(param, "uspSaveMessage");

            if (a == 1)
            {
                lblMsg.Text = "Submitted successfully!!! your ticket no. is <b>" + data.GetScalar("select top 1 MsgCode from tblSupport_Mailbox where FromRegNo='" + Session["MaxReg"] + "' order by MsgID desc").ToString() + "</b>, we will update your ticket after review.";
                lblMsg.ForeColor = System.Drawing.Color.Green;
                Label1.Text = lblMsg.Text;
                Label1.ForeColor = System.Drawing.Color.Green;
                Label1.CssClass = "span12 alert alert-success";
                Sendbtn.Disabled = true;
            }

        }
        catch (Exception ex)
        {
            lblMsg.Text = ex.Message;
            lblMsg.ForeColor = System.Drawing.Color.Red;
            Label1.Text = ex.Message;
            Label1.ForeColor = System.Drawing.Color.Red;
        }
    }

}