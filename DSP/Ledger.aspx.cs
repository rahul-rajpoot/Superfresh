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

public partial class HO_Ledger : System.Web.UI.Page
{
    CompanySettings comSettings = new CompanySettings();
    CurrentInventory obLgbalace = new CurrentInventory();
    DataUtility objdut = new DataUtility();
    Utility objut = new Utility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["ADID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        //tblledgersum.Visible = false;
        tabdetails.Visible = false;
       
        if (!IsPostBack)
        {
            bindaccount();
            //ddrop();
            //Binddetails();
            lblhead.Text = "MFA Retails";
            pintLink.NavigateUrl = "print/pledgersummary.aspx";
        }
    }

    protected void bindaccount()
    {
        string str = "select accounttype  from ledger_account where Isactive=1";
        DataTable dt = objdut.GetDataTable(str);
        if(dt.Rows.Count>0)
        {
            ddlaccount.DataSource = dt;
            ddlaccount.DataTextField = "accounttype";
            ddlaccount.DataBind();
            ddlaccount.Items.Insert(0, "Account");
        }
    }  

    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("LedgerSummary.aspx");
    }

    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        if(ddlaccount.SelectedIndex==0)
        {
            lblmsg.Text = "Please select Account";
            lblmsg.ForeColor = System.Drawing.Color.Red;
        }
        if(ddlaccountparty.SelectedIndex==0)
        {
            lblmsg.Text = "Please select Party Account";
            lblmsg.ForeColor = System.Drawing.Color.Red;
        }

        string query = "";
        if(ddlaccountparty.SelectedValue!="")
        {
            query = "select id= brid,name=Brname+' ('+brcode+')',Adds=brAddress,Brname,Cp=ContactPerson,e=emailid,T=isnull(TIN,'N/A'),M=mobileNo from branch_master where brid=" + ddlaccountparty.SelectedValue + " ";
            DataTable dt = objdut.GetDataTable(query);
            if(dt.Rows.Count>0)
            {
                lblcodeTinGrn.Text = dt.Rows[0]["T"].ToString();
                lblcontactperson.Text = dt.Rows[0]["Cp"].ToString();
                lblpartyaddess.Text = dt.Rows[0]["Adds"].ToString();
                lblemail.Text = dt.Rows[0]["e"].ToString();
                lblmobile.Text = dt.Rows[0]["M"].ToString();
                tabdetails.Visible = true;
                tabdetails.Visible = true;

                DateTime dateFrom = new DateTime();
                DateTime dateTo = new DateTime();
                dateFrom = Convert.ToDateTime("1900-01-01");
                dateTo = Convert.ToDateTime("1900-01-01");

                if (ddlaccount.SelectedValue != "" && ddlaccountparty.SelectedValue != "")
                {
                    lnkbtnsecDeposit.Text = string.Format("{0:f}", objdut.GetScalar("select isnull(sum(Credit),0) from Company_account where PartyID=" + ddlaccountparty.SelectedValue + " and Ledger='" + ddlaccount.SelectedValue.ToString() + "' and Head='F-Security'  and trStatus in (1)"));

                    string sque = "select isnull(sum(debit),0) from Company_account where PartyID=" + ddlaccountparty.SelectedValue + " and Ledger='" + ddlaccount.SelectedValue.ToString() + "' and Head in ('Purchase','F-Invoice')  and trStatus in (1)";
                    lnkbtnWPInvoice.Text=string.Format("{0:f}",objdut.GetScalar("select isnull(sum(Credit),0) from ViewTransactionHistory where Account='"+ddlaccount.SelectedValue+"' and aid='"+ddlaccountparty.SelectedValue+"' and Head='Purchase'"));

                    lnkbtPtoMFA.Text= string.Format("{0:f}",objdut.GetScalar("select isnull(sum(Debit),0) from ViewTransactionHistory where Account='"+ddlaccount.SelectedValue+"' and aid='"+ddlaccountparty.SelectedValue+"' and Head='Payment'"));

                    Linktotalcredit.Text = string.Format("{0:f}",(Convert.ToDecimal(lnkbtnsecDeposit.Text)+Convert.ToDecimal(lnkbtPtoMFA.Text)));
                    Linktotaldebit.Text = lnkbtnWPInvoice.Text;

                    lnkavailablebal.Text = string.Format("{0:f}", Convert.ToDecimal(Linktotaldebit.Text) - Convert.ToDecimal(Linktotalcredit.Text));
                    lnkledgerbal.Text = string.Format("{0:f}", Convert.ToDecimal(objdut.GetScalar("select isnull(sum(Debit),0) from ViewTransactionHistory_status0 where Account='" + ddlaccount.SelectedValue + "' and aid='" + ddlaccountparty.SelectedValue + "' ")));
                    lnkmybill.Text = string.Format("{0:f}", objdut.GetScalar("select isnull(sum(pod.TotalAmount),0) from product_order_details pod, product_order po where po.mpoid=pod.mpoid and po.brid='" + ddlaccountparty.SelectedValue + "'"));
                }
                else
                {
                     tabdetails.Visible = false;
                }
            }
            tabdetails.Visible = true;
        }
       
    }   
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void lnkbtnsecDeposit_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id="+ddlaccountparty.SelectedValue + "&LT=F-Security");    
    }
    protected void lnkbtPtoKavirr_Click(object sender, EventArgs e)
    {
        Session["accounttype"] = ddlaccount.SelectedValue;
        Session["accountparty"] = ddlaccountparty.SelectedValue;
        if(ddlaccount.SelectedValue=="WH")
        {
            Response.Redirect("AccStatement.aspx?id=" + ddlaccountparty.SelectedValue + "&LT=LB-Purchase");
        }
        else if (ddlaccount.SelectedValue !="" && ddlaccount.SelectedValue !="")
        {
            Response.Redirect("AccStatement.aspx?id=" + ddlaccountparty.SelectedValue + "&LT=Payment");
        }
    }
    protected void lnkbtnWPInvoice_Click(object sender, EventArgs e)
    {
        Session["accounttype"] = ddlaccount.SelectedValue;
        Session["accountparty"] = ddlaccountparty.SelectedValue;

        if (ddlaccount.SelectedValue !="" && ddlaccountparty.SelectedValue !="")
        {
            Response.Redirect("AccStatement.aspx?id=" + ddlaccountparty.SelectedValue + "&LT=Purchase");
        }        
        else if (ddlaccount.SelectedValue == "WH")
        {
            Response.Redirect("AccStatement.aspx?id=" + ddlaccountparty.SelectedValue + "&LT=ME-Payment");
        }
        else if (ddlaccount.SelectedValue == "Vendor")
        {
            Response.Redirect("AccStatement.aspx?id=" + ddlaccountparty.SelectedValue + "&LT=Purchase");
        }
    }
    protected void lnkbtLBPInvoice_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["ADID"].ToString() + "&LT=LB-Purchase");
    }
    protected void lnkledgerbal_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + ddlaccountparty.SelectedValue + "&LT=LedgerBalance");
    }
    protected void lnkavailablebal_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + ddlaccountparty.SelectedValue + "&LT=Availablebalance");
    }
    protected void lnkmybill_Click(object sender, EventArgs e)
    {
        //Response.Redirect("AccStatement.aspx?id=" + ddlaccountparty.SelectedValue + "&LT=Available");
    }
    protected void ddlaccountparty_SelectedIndexChanged1(object sender, EventArgs e)
    {

    }
    protected void ddlaccount_SelectedIndexChanged(object sender, EventArgs e)
    {
        if(ddlaccount.SelectedIndex>0)
        {
            string str = "";
            if(ddlaccount.SelectedValue=="CNF")
            {
                str = "select brid,brname=brname+'('+brcode+')' from branch_master where franchisee=3 order by brname";
            }
            else if (ddlaccount.SelectedValue == "FRN")
            {
                str = "select brid,brname=brname+'('+brcode+')' from branch_master where franchisee=1 order by brname";
            }
            else if (ddlaccount.SelectedValue == "STP")
            {
                str = "select brid,brname=brname+'('+brcode+')' from branch_master where franchisee=4 order by brname";
            }
            else if (ddlaccount.SelectedValue == "WH")
            {
                str = "select brid,brname=brname+'('+brcode+')' from branch_master where franchisee=2 order by brname";
            }

            DataTable dt = objdut.GetDataTable(str);
            ddlaccountparty.DataSource = dt;
            ddlaccountparty.DataValueField = "brid";
            ddlaccountparty.DataTextField = "brname";
            ddlaccountparty.DataBind();
            ddlaccountparty.Items.Insert(0, "Account Party");
        }
    }
}