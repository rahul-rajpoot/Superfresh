using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.UI.HtmlControls;
using System.Globalization;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web.Security;
using System.Web.UI.WebControls.WebParts;
using System.Data.SqlClient;
public partial class HO_LedgerSummary : System.Web.UI.Page
{
    CurrentInventory obLgbalace = new CurrentInventory();
    DataUtility objdut = new DataUtility();
    Utility objut = new Utility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["FRID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
         
        if (!IsPostBack)
        {
            //ddrop();
            //pintLink.NavigateUrl = "print/pledgersummary.aspx";
            bindLedger();
        }
    }

    protected void ddrop()
    {
        //string Account = "select accountname,accounttype from Ledger_account where Isactive=1 and AccountType in ('PDP-F','PDP-B','Sub') order by accountname";
        string Account = "select Accountname from Ledger_account where Accountname in('FRN','STP') order by accountname";
        DataTable dt = objdut.GetDataTable(Account);
        if (dt.Rows.Count > 0)
        {
            ddlaccount.DataSource = dt;
            ddlaccount.DataTextField = "Accountname";
            ddlaccount.DataValueField = "Accountname";
            ddlaccount.DataBind();
            ddlaccount.Items.Insert(0, "--Account --");
        }

    }
    protected void bindLedger()
    {
        string query = "";
        int PBRID = Convert.ToInt32(objdut.GetScalar("select ParentID from Branch_master where BRID="+Session["FRID"]+""));
       
        query = "Select Name=B.BRNAME+' ('+b.Brcode+')',Adds=b.Braddress,T=b.Tin,cp=b.ContactPerson,E=b.EmailID,M=b.mobileNo from Branch_master b where b.BRID=(select ParentID from Branch_master where BRID=" + Session["FRID"] + ")";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            lblhead.Text = dt.Rows[0]["Name"].ToString();
            lblcodeTinGrn.Text = dt.Rows[0]["T"].ToString();
            lblcontactperson.Text = dt.Rows[0]["Cp"].ToString();
            lblpartyaddess.Text = dt.Rows[0]["Adds"].ToString();
            lblemail.Text = dt.Rows[0]["E"].ToString();
            lblmobile.Text = dt.Rows[0]["M"].ToString();
            tabdetails.Visible = true;
            tabdetails.Visible = true;

            DateTime dateFrom = new DateTime();
            DateTime dateTo = new DateTime();
            dateFrom = Convert.ToDateTime("1900-01-01");
            dateTo = Convert.ToDateTime("1900-01-01");
            Session["accounttype"] = "FRN";
            if (PBRID == 0 || PBRID == 1)
            {
                lnkbtnsecDeposit.Text = string.Format("{0:f}", objdut.GetScalar("select isnull(sum(credit),0) from ViewTransactionHistory where   AID=" + Session["FRID"].ToString() + " and Status=1 and Head='F-Security'"));
                lnkbtPtoMFA.Text = string.Format("{0:f}", objdut.GetScalar("Select isnull(Sum(Debit),0) from ViewTransactionHistory where   AID=" + Session["FRID"].ToString() + " and PartyID in (1,(select BRID from Branch_master where Franchisee=2))"));//

                lnkbtnWPInvoice.Text = string.Format("{0:f}", objdut.GetScalar("Select isnull(Sum(Credit),0) from ViewTransactionHistory where   AID=" + Session["FRID"].ToString() + "  and PartyID in (1,(select BRID from Branch_master where Franchisee=2))"));
                Linktotalcredit.Text = string.Format("{0:f}", Convert.ToDecimal(lnkbtnsecDeposit.Text) + Convert.ToDecimal(lnkbtPtoMFA.Text));
                Linktotaldebit.Text = lnkbtnWPInvoice.Text;


                lnkledgerbal.Text = string.Format("{0:f}", Convert.ToDecimal(objdut.GetScalar("select isnull(sum(Debit),0) from ViewTransactionHistory_status0 where   AID=" + Session["FRID"].ToString() + " and PartyID in (1,(select BRID from Branch_master where Franchisee=2))")));
            }
            else
            {
                lnkbtnsecDeposit.Text = string.Format("{0:f}", objdut.GetScalar("select isnull(sum(credit),0) from ViewTransactionHistory where   AID=" + Session["FRID"].ToString() + " and Status=1 and Head='F-Security' and PartyID="+PBRID+""));
                lnkbtPtoMFA.Text = string.Format("{0:f}", objdut.GetScalar("Select isnull(Sum(Debit),0) from ViewTransactionHistory where   AID=" + Session["FRID"].ToString() + " "));//

                lnkbtnWPInvoice.Text = string.Format("{0:f}", objdut.GetScalar("Select isnull(Sum(Credit),0) from ViewTransactionHistory where   AID=" + Session["FRID"].ToString() + "  and PartyID=" + PBRID + ""));
                Linktotalcredit.Text = string.Format("{0:f}", Convert.ToDecimal(lnkbtnsecDeposit.Text) + Convert.ToDecimal(lnkbtPtoMFA.Text));
                Linktotaldebit.Text = lnkbtnWPInvoice.Text;


                lnkledgerbal.Text = string.Format("{0:f}", Convert.ToDecimal(objdut.GetScalar("select isnull(sum(Debit),0) from ViewTransactionHistory_status0 where   AID=" + Session["FRID"].ToString() + " and PartyID=" + PBRID + "")));
            }
            lnkavailablebal.Text = string.Format("{0:f}", (Convert.ToDecimal(Linktotalcredit.Text) - Convert.ToDecimal(Linktotaldebit.Text)));

            lnkmybill.Text = string.Format("{0:f}", objdut.GetScalar("select isnull(sum(pod.TotalAmount),0) from product_order_details pod,product_order po where po.mpoid=pod.mpoid and  po.brid=" + Session["FRID"].ToString() + "  "));
            //lbldeliveryRate.Text = string.Format("{0:f}", objdut.GetScalar("select Commission from Branch_master where brid=" + Session["BFID"].ToString() + ""));
            linkdeliveryComm.Text = string.Format("{0:f}", objdut.GetScalar("select isnull((sum(p.DCommission*pod.Quantity)*b.Commission)/100,0) from Product_master p, Product_order_details pod,branch_master b,product_order po where po.brid=b.brid and pod.ProductID=p.pid and pod.mpoid=po.mpoid and  po.brid=" + Session["FRID"].ToString() + " group by b.Commission "));
        }
    }
    protected void ddlaccount_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlaccount.SelectedIndex > 0)
        {
            string str = "";            
            if (ddlaccount.SelectedValue == "FRN")
            {
                str = "select brid,brname=brname+'('+brcode+')' from branch_master where franchisee=1 and brid="+Session["FRID"]+" order by brname";
            }
            else if (ddlaccount.SelectedValue == "STP")
            {
                str = "select brid,brname=brname+'('+brcode+')' from branch_master where franchisee=4 and parentid=" + Session["FRID"] + " order by brname";
            }            

            DataTable dt = objdut.GetDataTable(str);
            ddlaccountparty.DataSource = dt;
            ddlaccountparty.DataValueField = "brid";
            ddlaccountparty.DataTextField = "brname";
            ddlaccountparty.DataBind();
            ddlaccountparty.Items.Insert(0, "Account Party");
        }
    }

    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("LedgerSummary.aspx");
    }

    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void lnkbtnsecDeposit_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["FRID"] + "&LT=F-Security");    
    }
    protected void lnkbtPtoMFA_Click(object sender, EventArgs e)
    {
        Session["accounttype"] = ddlaccount.SelectedValue;
        Session["accountparty"] = ddlaccountparty.SelectedValue;
        if (ddlaccount.SelectedValue == "WH")
        {
            Response.Redirect("AccStatement.aspx?id=" + Session["FRID"] + "&LT=LB-Purchase");
        }
        else if (ddlaccount.SelectedValue != "" && ddlaccount.SelectedValue != "")
        {
            Response.Redirect("AccStatement.aspx?id=" + Session["FRID"] + "&LT=Payment");
        }
    }
    protected void lnkbtnWPInvoice_Click(object sender, EventArgs e)
    {
        Session["accounttype"] = ddlaccount.SelectedValue;
        Session["accountparty"] = ddlaccountparty.SelectedValue;

        if (ddlaccount.SelectedValue != "" && ddlaccountparty.SelectedValue != "")
        {
            Response.Redirect("AccStatement.aspx?id=" + Session["FRID"] + "&LT=Purchase");
        }
        else if (ddlaccount.SelectedValue == "WH")
        {
            Response.Redirect("AccStatement.aspx?id=" + Session["FRID"] + "&LT=ME-Payment");
        }
        else if (ddlaccount.SelectedValue == "Vendor")
        {
            Response.Redirect("AccStatement.aspx?id=" + Session["FRID"] + "&LT=Purchase");
        }
    }
    protected void lnkledgerbal_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["FRID"] + "&LT=LedgerBalance");
    }
    protected void lnkavailablebal_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["FRID"] + "&LT=Availablebalance");
    }
    protected void lnkmybill_Click(object sender, EventArgs e)
    {

    }
}