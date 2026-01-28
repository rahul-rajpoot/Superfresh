using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_Wallet1 : System.Web.UI.Page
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
            Response.Redirect("GetDistID.aspx?id=EW");
        }


        DataTable dt = objDUT.GetDataTable("select * from incomeclub where icid<=11");
        if (dt.Rows.Count > 0)
        {


            txtmpayout1.InnerHtml = "Direct Income";//dt.Rows[1][1].ToString();
            //txtmpayout2.InnerHtml = dt.Rows[1][1].ToString();
            //txtmpayout3.InnerHtml = dt.Rows[2][1].ToString();
            //txtmpayout4.InnerHtml = dt.Rows[3][1].ToString();

            txtmpayout5.InnerHtml = "Binary Bonus";//dt.Rows[4][1].ToString();
            smbtext.InnerHtml = "Admin Deposit";

            // txtmpayout6.InnerHtml = dt.Rows[5][1].ToString();
            //  txtmpayout7.InnerHtml = dt.Rows[6][1].ToString();
            // txtmpayout8.InnerHtml = dt.Rows[7][1].ToString();
            //txtmpayout9.InnerHtml = dt.Rows[9][1].ToString();
            //txtmpayout10.InnerHtml = dt.Rows[10][1].ToString();
            //txtmpayout11.InnerHtml = "Deposit";
            txtmpayout12.InnerHtml = "Deduction";
            txtmpayout13.InnerHtml = "Payment";
            // txtmpayout11.InnerHtml = dt.Rows[10][1].ToString();

        }

        double credit = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(credit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus=1 and transtype<>'Return' and walletType=0"));
        double creditL = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(credit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus in (1,0) and transtype<>'Return' and walletType=0"));
        double debit = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(debit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus in(0,1)  and walletType=0"));
        double debit1 = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(debit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus in(1)  and walletType=0"));
        double total = credit - debit;
        double totaled = creditL - debit1;
        lblledger.InnerHtml = string.Format("{0:f}", totaled);
        lbltotal.InnerHtml = string.Format("{0:f}", total);
        
        double FOBb = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(credit),0) as directincome from member_account where regno = '" + Session["MaxReg"] + "' and transtype='directIncome' and trstatus =1 and walletType=0"));
        FOB.InnerHtml = string.Format("{0:f}", FOBb);

        double binaryIncome = Convert.ToDouble(objDUT.GetScalar(" select  isnull( sum(credit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='binaryIncome' and trstatus=1"));
        lblbillionary.InnerHtml = string.Format("{0:f}", binaryIncome);

        double TF = Convert.ToDouble(objDUT.GetScalar("  select isnull( sum(credit),0.00) as cerdit from member_account  where regno='" + Session["MaxReg"] + "'  and transType='Deposit' and trstatus=1 and walletType=0"));
        smbvalue.InnerHtml = string.Format("{0:f}", TF);

        double HFa = Convert.ToDouble(objDUT.GetScalar("  select   isnull(sum(debit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='TDS' and trstatus in(0,1)"));
     //   lHF.InnerHtml = string.Format("{0:f}", HFa);
        double CGRCa = Convert.ToDouble(objDUT.GetScalar("  select isnull(sum(debit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='handlingCharge' and trstatus in(0,1)"));
       // lCGRC.InnerHtml = string.Format("{0:f}", CGRCa);


        txtdeduction.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(debit),0) as tds from member_account where trstatus=1 and regno ='" + Session["MaxReg"] + "'  AND transType in('handlingCharge','TDS') and walletType=0")));


      //  txtdeposit.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(credit),0) as Deposit from member_account where  transtype='Deposit' and trstatus=1  and regno= '" + Session["MaxReg"] + "' ")));
        txtpayment.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("  select isnull(sum(debit),0) as Payment from member_account where  transtype='Withdraw' and trstatus = 1  and regno = '" + Session["MaxReg"] + "' and walletType=0")));

        lblmonthlypayout.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(credit),0.00) as credit from member_account ma  inner join incomeclub ic on ma.transtype=ic.transtype where deductiontype='M' and regno ='" + Session["MaxReg"] + "' and  ma.transtype <>'Return' and trstatus=1")));
        lblyearly.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(credit),0) as yearlyinome from member_account ma  inner join incomeclub ic on ma.transtype=ic.transtype where deductiontype='Y' and regno ='" + Session["MaxReg"] + "' and ma.trstatus=1")));
        lblyearlyLocked.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(credit),0) as yearlyinomelocked from member_account ma  inner join incomeclub ic on ma.transtype=ic.transtype where deductiontype='Y' and regno ='" + Session["MaxReg"] + "' and ma.trstatus=0")));
        lblrechargeamt.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(credit),0) as Deposit from member_account where  transtype='Deposit' and regno= '" + Session["MaxReg"] + "' and trstatus=1 ")));
        lbllockedamt.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar(" select isnull(sum(debit),0) as tds from member_account where  transtype='TDS' and trstatus=0 and regno ='" + Session["MaxReg"] + "'")));
        //   lblmonthlypayout.InnerHtml = Convert.ToDouble(objDUT.GetScalar("  select  isnull( sum(credit),0.00)- isnull(sum(debit),0.00) as cerdit from member_account where regno='" + Session["MaxReg"] + "'  and transType='CGRC'"));
    }
}