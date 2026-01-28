using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_KYCform1 : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    DataTable _datatable;
    SqlDataReader sdr;
    DataSet ds;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            bindddl();
            bindstatus();
            binddate();
        } 
    }
    protected void binddate()
    {
        //txtfromdate.Text = DateTime.Now.AddDays(-120).ToString("dd/MM/yyyy");
        //txttodate.Text = DateTime.Now.ToString("dd/MM/yyyy");
    }
    protected void bindddl()
    {
        int v2 = 0;
        ddlkycpart.Items.Clear();
        DataTable dtkyc = objdut.GetDataTable("select partname,partid from KYC_Part_Master where isactive=1");
        if (dtkyc.Rows.Count > 0)
        {
            v2 = Convert.ToInt32(dtkyc.Rows.Count) + 1;
            ddlkycpart.DataSource = dtkyc;
            ddlkycpart.DataTextField = "partname";
            ddlkycpart.DataValueField = "partid";
            ddlkycpart.DataBind();
        }
        ddlkycpart.Items.Insert(0, new ListItem("Select", "0"));
        ddlkycpart.Items.Insert(v2, new ListItem("Payout Release", "" + v2 + ""));
    }
    protected void bindstatus()
    {
        ddlstatus.Items.Clear();
        DataTable dtkyc = objdut.GetDataTable("select Statusname,DSID from document_status where active=1");
        ddlstatus.DataSource = dtkyc;
        ddlstatus.DataTextField = "Statusname";
        ddlstatus.DataValueField = "DSID";
        ddlstatus.DataBind();
        ddlstatus.Items.Insert(0, new ListItem("Select", "0"));
    }
    private void bindDocuments()
    {
        string Query = "select regno,loginid,name=(fname+' '+isnull(lname,'')),attest=(case when isnull(Document_attest,0)=0 then 'Pending' else 'Attested' end) from member_master order by regno";
        _datatable = objdut.GetDataTable(Query);
        _datatable.Dispose();
    }
    protected string dateformatString(string str)
    {
        string[] str1;
        str1 = str.Split('/', '-');
        return (str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
    }
    protected void btn_search_Click(object sender, EventArgs e)
    {
        if (txtusername.Text.Trim() == "")
        {
            if (ddlkycpart.SelectedValue == "0")
            {
                errorDiv1.Visible = true;
                lblmsg.Text = "Please select the KYC Part !!";
                return;
            }
            if (ddlstatus.SelectedIndex == 0)
            {
                errorDiv1.Visible = true;
                lblmsg.Text = "Please select the status !!";
                return;
            }

            //if (chkgenerate.Checked == false)
            // {
            SqlParameter[] param = new SqlParameter[5];
            param[0] = new SqlParameter("@kyctype", SqlDbType.Int, 4);
            param[0].Value = Convert.ToInt32(ddlkycpart.SelectedValue);
            param[1] = new SqlParameter("@status", SqlDbType.Int, 4);
            param[1].Value = Convert.ToInt32(ddlstatus.SelectedValue);
            param[2] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
            param[2].Value = txtusername.Text.Trim();
            param[3] = new SqlParameter("@fromdate", SqlDbType.VarChar, 50);
            param[3].Value = "";
            param[4] = new SqlParameter("@todate", SqlDbType.VarChar, 50);
            param[4].Value = "";
            DataTable dt1 = objdut.GetDataTableSP(param, "sp_memberKYCstatus");
            if (dt1.Rows.Count > 0)
            {
                ViewState["datatable"] = dt1;
                //DocRepeater1.DataSource = dt1;
                //DocRepeater1.DataBind();
                dt1.Dispose();
                errorDiv1.Visible = false;
            }
            else
            {
                errorDiv1.Visible = true;
                lblmsg.Text = "NO RECORD FOUND !!";
                //DocRepeater1.DataSource = null;
                //DocRepeater1.DataBind();
                dt1.Dispose();
            }
            //}
            // else
            // {
            SqlParameter[] param1 = new SqlParameter[0];
            DataTable dt2 = objdut.GetDataTableSP(param1, "sp_showmember");
            if (dt2.Rows.Count > 0)
            {
                ViewState["datatable"] = dt2;
                //DocRepeater1.DataSource = dt2;
                //DocRepeater1.DataBind();
                dt2.Dispose();
                errorDiv1.Visible = false;
            }
            else
            {
                errorDiv1.Visible = true;
                lblmsg.Text = "NO RECORD FOUND !!";
                //DocRepeater1.DataSource = null;
                //DocRepeater1.DataBind();
                dt2.Dispose();
            }
            // }
        }
    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
        Response.Redirect("KYCform1.aspx");
    }

    protected void DocRepeater1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        //DocRepeater1.PageIndex = e.NewPageIndex;
        //DocRepeater1.DataSource = ViewState["datatable"];
        //DocRepeater1.DataBind();
        errorDiv1.Visible = false;
    }
    protected void DocRepeater1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (Session["ADID"] != "3")
        {
            if (e.CommandName == "redirect")
            {
                Response.Redirect("KYCForm2.aspx?id=" + e.CommandArgument.ToString() + "");
            }
            if (e.CommandName == "redirected")
            {
                Response.Redirect("updateKYCForm.aspx?id=" + e.CommandArgument.ToString() + "");
            }
        }
    }
    protected void DocRepeater1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            LinkButton lnkverify = (LinkButton)e.Row.FindControl("lnkverify");
            LinkButton linkselfapprove = (LinkButton)e.Row.FindControl("linkselfapprove");
            Label statusid = (Label)e.Row.FindControl("statusid");
            Label selfapprove = (Label)e.Row.FindControl("selfapprove");
            if (Convert.ToInt32(ddlkycpart.SelectedValue) > 0 && Convert.ToInt32(ddlkycpart.SelectedValue) != 6)
            {
                if ((Convert.ToInt32(statusid.Text) >= 3) || Convert.ToInt32(statusid.Text) == -1)
                {
                    lnkverify.Enabled = true;
                    lnkverify.Visible = true;
                    if (Convert.ToInt32(statusid.Text) != -1)
                    {
                        selfapprove.Text = objdut.GetScalar("select statusname from kyc_status_master where ksid=" + statusid.Text + "").ToString();
                        if (selfapprove.Text == "Verified")
                        {
                            linkselfapprove.CommandName = "no";
                        }
                    }
                }
                else
                {
                    lnkverify.Enabled = false;
                    lnkverify.Visible = false;
                }
            }
        }
    }
}