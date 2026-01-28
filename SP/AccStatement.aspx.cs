using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

public partial class HO_AccStatement : System.Web.UI.Page
{
    string query = "", query2 = "";
    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["BFID"] != null)
        {
        }
        else
        {
            Response.Redirect("~/Store/Login.aspx");
        }

        if (!IsPostBack)
        {
           // BindDropdown();
           // BindGrid();
        }
    }
  
    protected void BindGrid()
    {
        string queryAmount = "";
       
            queryAmount = "select isnull(sum(Debit)-sum(Credit),0) as amount    from ViewTransactionHistory where AID>0";
        // query2 = "select Ledger,Particulars,Credit,Debit,case when trstatus=0 then 'Pending' when trstatus=2  then 'Rejected' else 'Confirmed' end as trstatus, Trdate,partyid,AID,Head,FromName=(select Brname+' ('+brcode+')' from branch_master where BRID=Partyid),PartyName=(select Brname+' ('+brcode+')' from branch_master where BRID=AID) from Company_account where AID>0 ";
        query2 = "select * from ViewTransactionHistory where AID>0";
        if (Request.QueryString.Count > 1)
        {
           
        }
        else if (Request.QueryString.Count == 1)
        {
               
        }


        if (ddlaccount.SelectedIndex > 0)
        {
            if (ddlaccount.SelectedValue == "1")
            {
                if (ddlaccountparty.SelectedIndex > 0)
                {
                    query2 = query2 + " and PartyID='" + ddlaccountparty.SelectedValue + "' and AID=" + Session["BFID"] + "";
                    queryAmount = queryAmount + " and PartyID='" + ddlaccountparty.SelectedValue + "' and AID=" + Session["BFID"] + "";
                }

                else
                {
                    lblmessage.Text = "Select Party Name";
                    lblmessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }
            else if (ddlaccount.SelectedValue == "4")
            {
                if (ddlaccountparty.SelectedIndex > 0)
                {
                    query2 = query2 + " and PartyID='" + ddlaccountparty.SelectedValue + "' and AID=" + Session["BFID"] + "";
                    queryAmount = queryAmount + " and PartyID='" + ddlaccountparty.SelectedValue + "' and AID=" + Session["BFID"] + "";
                }

                else
                {
                    lblmessage.Text = "Select Party Name";
                    lblmessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }
            else if (ddlaccount.SelectedValue == "2")
            {
                if (ddlaccountparty.SelectedIndex > 0)
                {
                    query2 = query2 + " and PartyID in (1,(select BRID from Branch_master where Franchisee=2)) and AID=" + Session["BFID"] + "";
                    queryAmount = queryAmount + " and PartyID in (1,(select BRID from Branch_master where Franchisee=2))  and AID=" + Session["BFID"] + "";
                }

                else
                {
                    lblmessage.Text = "Select Party Name";
                    lblmessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }
            else
            {
                if (ddlaccountparty.SelectedIndex > 0)
                {
                    query2 = query2 + "  and AID=" + Session["BFID"] + "";
                    queryAmount = queryAmount + "  and AID=" + Session["BFID"] + "";
                }
                else
                {
                    lblmessage.Text = "Select Party Name";
                    lblmessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }
        }
        else
        {
            query2 = query2 + " and " + Session["BFID"] + " in (Partyid,AID) and Account='MSP'";
            queryAmount = queryAmount + " and " + Session["BFID"] + " in (Partyid,AID) and Account='MSP'";
        }
        if (ddlhead.SelectedIndex > 0)
        {
            query2 = query2 + " and head='" + ddlhead.SelectedValue + "'";
            queryAmount = queryAmount + " and head='" + ddlhead.SelectedValue + "'";
        }
        if (txtfromdate.Text != "")
        {
            query2 = query2 + " and trDate>='" + dateformat(txtfromdate.Text) + "'";
            queryAmount = queryAmount + " and trDate>='" + dateformat(txtfromdate.Text) + "'";

            //lblDate.Text = txtfromdate.Text + " To ";
        }
        if (txttodate.Text != "")
        {
            query2 = query2 + " and trDate<='" + dateformat(txttodate.Text).AddDays(1) + "'";
            queryAmount = queryAmount + " and trDate<='" + dateformat(txttodate.Text).AddDays(1) + "'";

        }

         

 
         query2 = query2 + "     order by trdate desc";
        
        DataTable dt = objdut.GetDataTable(query2);
        if (dt.Rows.Count > 0)
        {
            lblavialablebalance.Text = string.Format("{0:f}", objdut.GetScalar(queryAmount));
            GridView1.DataSource = dt;
            GridView1.DataBind();
            StateGrid.DataSource = dt;
            StateGrid.DataBind();
        }
        else
        {
            lblmessage.Text = "no record found";
            lblmessage.ForeColor = System.Drawing.Color.Red;
            GridView1.DataSource = null;
            GridView1.DataBind();
            StateGrid.DataSource = null;
            StateGrid.DataBind();

        }

    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }   
    protected void radioLedgertp_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindGrid();
    }


    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {

        if (GridView1.Rows.Count > 0)
        {
            string filename = "AccountStatement.xls";
            GridViewExportUtil.Export(filename, GridView1);
        }
        else
        {
            lblmessage.Text = "No Record found To Export";

        }
    }
    protected void ddltype_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddltype.SelectedIndex > 0)
        {
            string query = "Select Head,HeadType from trans_Account_head where HeadType in ('ByForm', 'System')   and IsActive=1 order by Head ";
            DataTable DThead = objdut.GetDataTable(query);
            if (DThead.Rows.Count > 0)
            {
                ddlhead.DataSource = DThead;
                ddlhead.DataTextField = "Head";
                ddlhead.DataValueField = "Head";
                ddlhead.DataBind();
                // tabdetails.Visible = true;
            }
            ddlhead.Items.Insert(0, "-- Head --");
            DThead.Dispose();
        }

    }
    protected void ddlaccount_SelectedIndexChanged(object sender, EventArgs e)
    {
       
            if (ddlaccount.SelectedIndex > 0)
            {
                BindChild();
            }
           
           
        
    }
    protected void BindChild()
    {
        if (ddlaccount.SelectedValue == "4")
        {
            ddlaccountparty.Items.Clear();
            string query = "select brid,code=brname+'-('+brcode+')' from branch_master where   brid='" + Session["BFID"] + "' order by brname";
            DataTable DThead = objdut.GetDataTable(query);
            if (DThead.Rows.Count > 0)
            {
                ddlaccountparty.DataSource = DThead;
                ddlaccountparty.DataTextField = "code";
                ddlaccountparty.DataValueField = "brid";
                ddlaccountparty.DataBind();
                // tabdetails.Visible = true;
            }
            ddlaccountparty.Items.Insert(0, "-- Party --");
            DThead.Dispose();
           
        }
        else if (ddlaccount.SelectedValue == "2")
        {
            ddlaccountparty.Items.Clear();
            string query = "select brid,code=brname+'-('+brcode+')' from branch_master where  franchisee=2 Union all select brid,code='Company' from branch_master where BRID=1  ";
            DataTable DThead = objdut.GetDataTable(query);
            if (DThead.Rows.Count > 0)
            {
                ddlaccountparty.DataSource = DThead;
                ddlaccountparty.DataTextField = "code";
                ddlaccountparty.DataValueField = "brid";
                ddlaccountparty.DataBind();
                // tabdetails.Visible = true;
            }
            ddlaccountparty.Items.Insert(0, "-- Party --");
            DThead.Dispose();

        }
        else
        {
            ddlaccountparty.Items.Clear();
            string query = "select brid,code=brname+'-('+brcode+')' from branch_master where franchisee=1 and brid=(select parentid  From Branch_master where brid='" + Session["BFID"] + "') order by brname";
            DataTable DThead = objdut.GetDataTable(query);
            if (DThead.Rows.Count > 0)
            {
                ddlaccountparty.DataSource = DThead;
                ddlaccountparty.DataTextField = "code";
                ddlaccountparty.DataValueField = "brid";
                ddlaccountparty.DataBind();
                // tabdetails.Visible = true;
            }
            ddlaccountparty.Items.Insert(0, "-- Party --");
            DThead.Dispose();
           
        }
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        BindGrid();
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {

    }
}