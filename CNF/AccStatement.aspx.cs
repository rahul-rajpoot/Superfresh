using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Configuration;

public partial class HO_AccStatement : System.Web.UI.Page
{
    string SearchSt = "", SearchStA = "";
    DataUtility objdut = new DataUtility();
    DataTable Dt = new DataTable();
    AccountManager OBJTOPO = new AccountManager();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["CNF"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }


        if (!IsPostBack)
        {
            ViewState["Franchisee"] = "";// objdut.GetScalar("Select Franchisee from Branch_master where BRID=" + Session["CNF"] + "").ToString();
            //txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            //txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            if (Request.QueryString.Count >0)
            {
                if (Session["accounttype"] == null)
                {
                    Response.Redirect("AccStatement.aspx");
                }
                ddrop();
                BindGrid(50);
            }           
        }
    }

    //********************************************************************************Type Head***********************************************************************************//
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]

    public static List<string> getheadlist(string prefixText, int count, string contextKey)
    {
        List<string> head = new List<string>();
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select distinct top 10 head from company_account where head like + '%'  + @SearchText + '%' order by head";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                //cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.mrp order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();

                List<string> type = new List<string>();

                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        type.Add(sdr["head"].ToString());
                    }
                }
                conn.Close();
                return type;
            }
        }

    }  
    protected void ddrop()
    {
        if (Session["accounttype"] == "CNF")
        {
            ddlaccount.SelectedValue = "3";
            BindAccountParty(ddlaccount.SelectedValue, "Account");
        }
        if (Session["accounttype"] == "FRN")
        {
            ddlaccount.SelectedValue = "1";
            BindAccountParty(ddlaccount.SelectedValue, "Account");
        }
        if (Session["accounttype"] == "STP")
        {
            ddlaccount.SelectedValue = "4";
            BindAccountParty(ddlaccount.SelectedValue, "Account");
        }
        if (Session["accounttype"] == "Company")
        {
            ddlaccount.SelectedValue = "2";
            BindAccountParty(ddlaccount.SelectedValue, "Account");
        }
        ddlaccountAccount.SelectedValue = Session["accountparty"].ToString();
        if (Request.QueryString.Count > 1)
        {
            txtHeadType.Text = Request.QueryString[1].ToString();
        }       
    }
    protected void BindGrid(int top)
    {
        long accountId = 0, partyId = 0;
        double credit = 0, debit = 0;
        int rowcount = Dt.Rows.Count;
        List<AccountManager> BillingValue = new List<AccountManager>();
        if(ddlaccountAccount.SelectedIndex>0)
        {
            accountId = Convert.ToInt64(ddlaccountAccount.SelectedValue);
        }
        if(ddlaccountparty.SelectedIndex>0)
        {
            partyId = Convert.ToInt64(ddlaccountparty.SelectedValue);
        }
        Dt.Columns.Add("Account", typeof(string));
        Dt.Columns.Add("Head", typeof(string));
        Dt.Columns.Add("Particulars", typeof(string));
        Dt.Columns.Add("trDate", typeof(string));
        Dt.Columns.Add("Credit",typeof(decimal));
        Dt.Columns.Add("Debit", typeof(decimal));
        Dt.Columns.Add("status", typeof(string));

        BillingValue = OBJTOPO.GetBillDetails(accountId, partyId, txtfromdate.Text, txttodate.Text, txtHeadType.Text);
        if(BillingValue.Count>0)
        {
            foreach(var list in BillingValue)
            {
                rowcount = rowcount + 1;
                DataRow newrow = Dt.NewRow();
                newrow["Account"] = list.Account;
                newrow["Head"] = list.Head;
                newrow["Particulars"] = list.Particulars;
                newrow["trDate"] = list.TrDate;
                newrow["Credit"] = list.Credit;
                newrow["Debit"] = list.Debit;
                newrow["status"] = list.Status;

                credit = credit + Convert.ToDouble(list.Credit);
                debit = debit + Convert.ToDouble(list.Debit);
                Dt.Rows.Add(newrow);
                Dt.AcceptChanges();
                StateGrid.DataSource = Dt;
                StateGrid.DataBind();
                StateGrid.Visible = true;
            }
        }
        else
        {
            StateGrid.DataSource = null;
            StateGrid.DataBind();
            lblavialablebalance.Text = "";
            lblavialablebalance.Text = "0";
            lblmessage.Text = "No Record found";
        }
        lblcredit.Text = string.Format("{0:f}", credit);
        lbldebit.Text = string.Format("{0:f}", debit);
        lblavialablebalance.Text = string.Format("{0:f}", (credit - debit));
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }   
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        Session.Remove("accounttype");
        Session.Remove("accountparty");
        if (Request.QueryString.Count > 0)
            Request.QueryString[0].Remove(0);
        BindGrid(50);
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("AccStatement.aspx");
    }
    protected void CleareDDp()
    {
        ddlaccountparty.Items.Clear();
        //ddlPAccount.Items.Clear();
        StateGrid.DataSource = null;
        StateGrid.DataBind();

    }
    protected void ddlaccount_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlaccount.SelectedIndex > 0)
        {
            CleareDDp();
            BindAccountParty(ddlaccount.SelectedValue, "Account");
        }        
    }

    protected void BindAccountParty(string Value, string Type)
    {
        if (Type == "Account")
        {
            ddlaccountAccount.Items.Clear();
            if (Value != "Vendor")
            {
                if (Value == ViewState["Franchisee"].ToString())
                {
                    Dt = objdut.GetDataTable("Select BRID, BrName=Brname+' ('+Brcode+' )' from Branch_master where Franchisee=" + Value + "  order by Brname");
                }
                if (ddlaccount.SelectedValue == "1")
                {
                    Dt = objdut.GetDataTable("Select BRID, BrName=Brname+' ('+Brcode+' )' from Branch_master where Franchisee=" + Value + " and parentid='" + Session["CNF"] + "' order by Brname");
                }
                else if (ddlaccount.SelectedValue == "4")
                {
                    Dt = objdut.GetDataTable("Select BRID, BrName=Brname+' ('+Brcode+' )' from Branch_master where Franchisee=" + Value + " and parentid='" + Session["CNF"] + "' order by Brname");
                }
                else if (ddlaccount.SelectedValue == "3")
                {
                    Dt = objdut.GetDataTable("Select BRID, BrName=Brname+' ('+Brcode+' )' from Branch_master where Franchisee=" + Value + " and brid='" + Session["CNF"] + "' order by Brname");
                }
                else
                {
                    Dt = objdut.GetDataTable("Select BRID, BrName=Brname+' ('+Brcode+' )' from Branch_master where Franchisee=" + Value + " order by Brname");
                }
                if (Dt.Rows.Count > 0)
                {
                    ddlaccountAccount.DataSource = Dt;
                    ddlaccountAccount.DataValueField = "BRID";
                    ddlaccountAccount.DataTextField = "BrName";
                    ddlaccountAccount.DataBind();
                    ddlaccountAccount.Items.Insert(0, new ListItem("Account Name", "0"));
                }
                BindPatyDropDown();
            }
        }
    }
    protected void BindPatyDropDown()
    {
        ddlPAccount.Items.Clear();
        DataTable DT = AccountManager.GetPartyNPartyListDropDown(Convert.ToInt64(Session["CNF"]), "PartytypeDroPDown", 0);
        if (DT.Rows.Count > 0)
        {

            ddlPAccount.DataSource = DT;

            ddlPAccount.DataTextField = "PartyType";
            ddlPAccount.DataValueField = "PartyID";
            ddlPAccount.DataBind();
            ddlPAccount.Items.Insert(0,"--Party Type--");
        }
    }
    protected void BindPatyListDropDown(int PartyID)
    {
        ddlaccountparty.Items.Clear();
        DataTable DTR = AccountManager.GetPartyNPartyListDropDown(Convert.ToInt64(Session["CNF"]), "PartyListDroPDown", PartyID);
        if (DTR.Rows.Count > 0)
        {

            ddlaccountparty.DataSource = DTR;
            ddlaccountparty.DataTextField = "Name";
            ddlaccountparty.DataValueField = "BRID";
            ddlaccountparty.DataBind();
            ddlaccountparty.Items.Insert(0, new ListItem("--Party Name--", "0"));
        }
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
protected void ddlPAccount_SelectedIndexChanged(object sender, EventArgs e)
{
     if (ddlPAccount.SelectedIndex > 0)
        {

            BindPatyListDropDown(Convert.ToInt32(ddlPAccount.SelectedValue));
        }
}
}