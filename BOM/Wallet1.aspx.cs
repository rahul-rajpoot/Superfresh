using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_Wallet1 : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;
    long team_size = 0;
    DataTable dtt;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("login.aspx");
        }

        DataTable dt = objDUT.GetDataTable("select * from incomeclub where icid<=11");
        if (dt.Rows.Count > 0)
        {
            txtmpayout1.InnerHtml = "Level Income"; //dt.Rows[1][1].ToString();
            txtpayout5.InnerHtml = "Performance Bonus";
            smb.InnerHtml = "Silver Club Bonus";
            Rd.InnerHtml = "Gold Club Bonus";
            Lb.InnerHtml = "Platinum Club Bonus";
            lblMerit.InnerText = "Diamond Club Bonus";
            lblProduct.InnerText = "Diamond Overriding Bonus";
            lblLogistics.InnerText = "Car Fund";
            lblPartnership.InnerHtml = "House Fund";
            lblRetirement.InnerHtml = "Direct Deposit";

            //txtmpayout9.InnerHtml = dt.Rows[9][1].ToString();
            txtDebitCap1.InnerHtml = "Payment";
            txtDebitCap2.InnerHtml = "TDS";
            txtDebitCap3.InnerHtml = "Admin Fee";
            txtDebitCap4.InnerHtml = "Direct Deduction";

            // txtmpayout11.InnerHtml = dt.Rows[10][1].ToString();

        }

        double credit = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(credit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus in(0,1) and transtype<>'Return' and walletType=0"));
        double creditL = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(credit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus in(0,1) and transtype<>'Return' and walletType=0"));
        double debit = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(debit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus in (0,1) and walletType=0"));
        double debit1 = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(debit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus in(0,1) and walletType=0"));
        double total = credit - debit;
        double totaled = creditL - debit1;
        lblledger.InnerHtml = string.Format("{0:f}", totaled);
        lbltotal.InnerHtml = string.Format("{0:f}", total);
        
        double directincome = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(credit),0) as directincome from member_account where regno = '" + Session["MaxReg"] + "' and transtype='levelIncome' and trstatus =1 and walletType=0"));
        lbldirectincome.InnerHtml = string.Format("{0:f}", directincome);

        double IndirectIncome = Convert.ToDouble(objDUT.GetScalar(" select isnull( sum(credit),0.00) as cerdit from member_account  where regno='" + Session["MaxReg"] + "'  and transType='levelIncome' and trstatus=1"));
        lblIndirectIncome.InnerHtml = string.Format("{0:f}", IndirectIncome);

        double binaryIncome = Convert.ToDouble(objDUT.GetScalar(" select  isnull( sum(credit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='silverClubIncome' and trstatus=1"));
        lblbinaryIncome.InnerHtml = string.Format("{0:f}", binaryIncome);

        double LeadershipIncome = Convert.ToDouble(objDUT.GetScalar(" select  isnull( sum(credit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='goldClubIncome' and trstatus=1"));
        lblleadershipBonus.InnerHtml = string.Format("{0:f}", LeadershipIncome);


        double platinum = Convert.ToDouble(objDUT.GetScalar(" select  isnull( sum(credit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='platinumClubIncome' and trstatus=1"));
        lblSalesBonus.InnerHtml = string.Format("{0:f}", platinum);

        double diamond = Convert.ToDouble(objDUT.GetScalar(" select  isnull( sum(credit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='diamondClubIncome' and trstatus=1"));
        lblMeritBonus.InnerHtml = string.Format("{0:f}", diamond);

        double diamondOver = Convert.ToDouble(objDUT.GetScalar(" select  isnull( sum(credit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='overridingBonus' and trstatus=1"));
        lblProductBonus.InnerHtml = string.Format("{0:f}", diamondOver);

        double CarFund = Convert.ToDouble(objDUT.GetScalar(" select  isnull( sum(credit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='carFund' and trstatus=1"));
        lblLogisticsBonus.InnerHtml = string.Format("{0:f}", CarFund);


        double HouseFund = Convert.ToDouble(objDUT.GetScalar(" select  isnull( sum(credit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='HouseFund' and trstatus=1"));
        lblLogisticsBonus.InnerHtml = string.Format("{0:f}", HouseFund);


        double deposit = Convert.ToDouble(objDUT.GetScalar(" select  isnull( sum(credit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='deposit' and trstatus=1"));
        lblRetirementBonus.InnerHtml = string.Format("{0:f}", deposit);


        

        //*************Deduction
        txtDebit1.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("  select isnull(sum(debit),0) as Payment from member_account where  transtype='Withdraw' and trstatus = 1  and regno = '" + Session["MaxReg"] + "' and walletType=0")));
        double HFa = Convert.ToDouble(objDUT.GetScalar("  select   isnull(sum(debit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='TDS' and trstatus in(0,1) and walletType=0"));
        txtDebit2.InnerHtml = string.Format("{0:f}", HFa);
        double CGRCa = Convert.ToDouble(objDUT.GetScalar("  select isnull(sum(debit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='Deduct' and trstatus in(0,1) and walletType=0"));
        txtDebit3.InnerHtml = string.Format("{0:f}", CGRCa);
        txtDebit4.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("  select isnull(sum(debit),0) as Payment from member_account where  transtype='productPurchase' and trstatus = 1  and regno = '" + Session["MaxReg"] + "' and walletType=0")));
        
        //txtdeposit.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(credit),0) as Deposit from member_account where  transtype='Deposit' and trstatus=1  and regno= '" + Session["MaxReg"] + "' and walletType=0")));
        lblmonthlypayout.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(credit),0.00) as credit from member_account ma  inner join incomeclub ic on ma.transtype=ic.transtype where deductiontype='M' and regno ='" + Session["MaxReg"] + "' and  ma.transtype !='Return' and walletType=0")));
        lblyearly.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(credit),0) as yearlyinome from member_account ma  inner join incomeclub ic on ma.transtype=ic.transtype where deductiontype='Y' and regno ='" + Session["MaxReg"] + "' and ma.trstatus=1 and walletType=0")));
        lblyearlyLocked.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(credit),0) as yearlyinomelocked from member_account ma  inner join incomeclub ic on ma.transtype=ic.transtype where deductiontype='Y' and regno ='" + Session["MaxReg"] + "' and ma.trstatus=0 and walletType=0")));
        lblrechargeamt.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(credit),0) as Deposit from member_account where  transtype='Deposit' and regno= '" + Session["MaxReg"] + "' and walletType=0")));
        lbllockedamt.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(debit),0) as tds from member_account where  transtype='TDS' and trstatus=0 and regno ='" + Session["MaxReg"] + "' and walletType=0")));


    }
}