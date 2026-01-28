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

public partial class HO_LedgerSummary : System.Web.UI.Page
{
   
    DataUtility objdut = new DataUtility();
    Utility objut = new Utility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["BFID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        //tblledgersum.Visible = false;
        tabdetails.Visible = false;
       
        if (!IsPostBack)
        {
            bindMSSDetails();
            ddrop();
            Binddetails();
           
            
        }
    }

    protected void bindMSSDetails()
    {
        int ParentID = Convert.ToInt32(objdut.GetScalar("select ParentID from branch_master where brid=" + Session["BFID"] + "").ToString());
        DataTable dtMSS = getSellerData.GetStoreData(ParentID, 3, 0);
        if (dtMSS.Rows.Count > 0)
        {
            lblhead.Text = dtMSS.Rows[0]["BrName"].ToString();
            lblcodeTinGrn.Text = dtMSS.Rows[0]["TIN"].ToString();
            lblcontactperson.Text = dtMSS.Rows[0]["ContactPerson"].ToString();
            lblmobile.Text = "Mobile: " + dtMSS.Rows[0]["MobileNo"].ToString();
            lblemail.Text = "Email: " + dtMSS.Rows[0]["emailID"].ToString();
            //lblpartyname.Text = details.Rows[0]["name"].ToString();
            lblpartyaddess.Text = dtMSS.Rows[0]["BRAddress"].ToString();
        }
      

    }
    protected void ddrop()
    {
       int franchisee = Convert.ToInt32(objdut.GetScalar("select isnull(franchisee,0) from branch_master where brid=" + Session["BFID"] + "").ToString());
        if (franchisee == 1)
        {
             Session["accounttype"] = "DSP";
        }
        else
        {
             Session["accounttype"]= "NSP";
        }
    }

    protected void ddlaccountparty_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    

   
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("LedgerSummary.aspx");
    }

    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        Binddetails();
       
    }
    private void Binddetails()
    {

        string query2 = "select Name=CompanyName,Adds='Grakah Power',T=isnull(TIN,'N/A') ,Cp=CompanyPerson,E=EmailID,M=Mobile from subscription_master where subid=1 ";

        if (query2 != "")
        {

            DataTable details = objdut.GetDataTable(query2);
            if (details.Rows.Count > 0)
            {
                
               
                tabdetails.Visible = true;
                // Bind Ledger Amount
                DateTime dateFrom = new DateTime();
                DateTime dateTo = new DateTime();
                dateFrom = Convert.ToDateTime("1900-01-01");
                dateTo = Convert.ToDateTime("1900-01-01");


                // F-Sucurity
                  //DataTable dtsecurity = obLgbalace.getLedgerAccount(Convert.ToInt64(Session["BFID"].ToString()), Convert.ToInt64(Session["BFID"].ToString()), "F-Security", Session["accounttype"].ToString(), Convert.ToInt32(1), Convert.ToDateTime(dateFrom), Convert.ToDateTime(dateTo));
              //  lnkbtnsecDeposit.Text = "Rs. " + string.Format("{0:f}", dtsecurity.Rows[0]["Credit"]);
                lnkbtnsecDeposit.Text = "Rs. " + string.Format("{0:f}", objdut.GetScalar("select isnull(sum(credit),0) from Company_account where Ledger in ('DSP','NSP') and PartyID=" + Session["BFID"].ToString() + " and trStatus=1 and Head='F-Security'"));
                // Purchase
               // DataTable dtPurchase = obLgbalace.getLedgerAccount(Convert.ToInt64(Session["BFID"].ToString()), Convert.ToInt64(Session["BFID"].ToString()), "Purchase", Session["accounttype"].ToString(), Convert.ToInt32(1), Convert.ToDateTime(dateFrom), Convert.ToDateTime(dateTo));
                lnkbtnWPInvoice.Text = "Rs. " + string.Format("{0:f}", objdut.GetScalar("select isnull(sum(debit),0) from Company_account where Ledger in ('DSP','NSP') and PartyID=" + Session["BFID"].ToString() + " and trStatus=1 and Head='Purchase'"));// "Rs. " + string.Format("{0:f}", dtPurchase.Rows[0]["Debit"]);
               
             
                // On Be haft of Company
               // DataTable dtLBP = obLgbalace.getLedgerAccount(Convert.ToInt64(Session["BFID"].ToString()), Convert.ToInt64(Session["BFID"].ToString()), "Payment", Session["accounttype"].ToString(), Convert.ToInt32(1), Convert.ToDateTime(dateFrom), Convert.ToDateTime(dateTo));
                lnkbtPtoKavirr.Text = "Rs. " + string.Format("{0:f}", objdut.GetScalar("select isnull(sum(credit),0) from Company_account where Ledger in ('DSP','NSP') and PartyID=" + Session["BFID"].ToString() + " and trStatus=1 and Head='Payment'"));// "Rs. " + string.Format("{0:f}", dtLBPurchase.Rows[0]["Debit"]);

                //// Details
                    // DataTable dtledgerbal = obLgbalace.getLedgerAccount(Convert.ToInt64(Session["BFID"].ToString()), Convert.ToInt64(Session["BFID"].ToString()), "LedgerBalance", Session["accounttype"].ToString(), Convert.ToInt32(1), Convert.ToDateTime(dateFrom), Convert.ToDateTime(dateTo));
                lnkledgerbal.Text = "Rs. " + string.Format("{0:f}", objdut.GetScalar("select isnull(sum(credit)-sum(debit),0) from Company_account where Ledger in ('DSP','NSP') and PartyID=" + Session["BFID"].ToString() + " and trStatus in (1,0)")); //"Rs. " + string.Format("{0:f}", Convert.ToDecimal(dtledgerbal.Rows[0]["Credit"]) - Convert.ToDecimal(dtledgerbal.Rows[0]["debit"]));
              //  DataTable dtavailblebel = obLgbalace.getLedgerAccount(Convert.ToInt64(Session["BFID"].ToString()), Convert.ToInt64(Session["BFID"].ToString()), "Availablebalance", Session["accounttype"].ToString(), Convert.ToInt32(1), Convert.ToDateTime(dateFrom), Convert.ToDateTime(dateTo));
                lnkavailablebal.Text = "Rs. " + string.Format("{0:f}", objdut.GetScalar("select isnull(sum(credit)-sum(debit),0) from Company_account where Ledger in ('DSP','NSP') and PartyID=" + Session["BFID"].ToString() + " and trStatus in (1)"));// "Rs. " + string.Format("{0:f}", Convert.ToDecimal(dtavailblebel.Rows[0]["Credit"]) - Convert.ToDecimal(dtavailblebel.Rows[0]["Debit"]));
                //DataTable dtmybill = obLgbalace.getLedgerAccount(Convert.ToInt64(ddlaccountparty.SelectedValue), Convert.ToInt64(0), "Payment", ddlaccount.SelectedValue.ToString(), Convert.ToInt32(1), Convert.ToDateTime(txtfromdate.Text), Convert.ToDateTime(txttodate.Text));
                lnkmybill.Text = "Rs. " + string.Format("{0:f}", objdut.GetScalar("select isnull(sum(pod.TotalAmount),0) from product_order_details pod,product_order po where po.mpoid=pod.mpoid and  po.brid=" + Session["BFID"].ToString() + ""));

                 

            }
            else
            {
                //tblledgersum.Visible = false;
                tabdetails.Visible = false;
            }
        }
        tabdetails.Visible = true;
    }
    
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void lnkbtnsecDeposit_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["BFID"].ToString() + "&LT=F-Security");
    }
    protected void lnkbtPtoKavirr_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["BFID"].ToString() + "&LT=Payment");
    }
    protected void lnkbtnWPInvoice_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["BFID"].ToString() + "&LT=Purchase");
    }
    protected void lnkbtLBPInvoice_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["BFID"].ToString() + "&LT=LB-Purchase");
    }
    protected void lnkledgerbal_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["BFID"].ToString() + "&LT=LedgerBalance");
    }
    protected void lnkavailablebal_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["BFID"].ToString() + "&LT=Availablebalance");
    }
    protected void lnkmybill_Click(object sender, EventArgs e)
    {
        //Response.Redirect("AccStatement.aspx?id=" + ddlaccountparty.SelectedValue + "&LT=Available");
    }
    protected void lnkbtnLBpCom_Click(object sender, EventArgs e)
    {
        Response.Redirect("AccStatement.aspx?id=" + Session["BFID"].ToString() + "&LT=LB-Payment");
    }
}