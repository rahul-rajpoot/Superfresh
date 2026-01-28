using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_Wallet2 : System.Web.UI.Page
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


            txtmpayout1.InnerHtml = "Package Purchase";//dt.Rows[1][1].ToString();
            //txtmpayout2.InnerHtml = dt.Rows[1][1].ToString();
            //txtmpayout3.InnerHtml = dt.Rows[2][1].ToString();
            //txtmpayout4.InnerHtml = dt.Rows[3][1].ToString();

            //txtmpayout5.InnerHtml = "Pass Up Bonus(PUB)";//dt.Rows[4][1].ToString();
            //smbtext.InnerHtml = "Pass Up Bonus(PUB)";

            // txtmpayout6.InnerHtml = dt.Rows[5][1].ToString();
            //  txtmpayout7.InnerHtml = dt.Rows[6][1].ToString();
            // txtmpayout8.InnerHtml = dt.Rows[7][1].ToString();
            //txtmpayout9.InnerHtml = dt.Rows[9][1].ToString();
            //txtmpayout10.InnerHtml = dt.Rows[10][1].ToString();
            //txtmpayout11.InnerHtml = "Deposit";
            txtmpayout12.InnerHtml = "Withdraw";
          //  txtmpayout13.InnerHtml = "Payment";
            // txtmpayout11.InnerHtml = dt.Rows[10][1].ToString();

        }

        double credit = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(credit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus=1 and transtype<>'Return' and walletType=1"));
        double creditL = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(credit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus in (1,0) and transtype<>'Return' and walletType=1"));
        double debit = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(debit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus in(0,1) and walletType=1"));
        double debit1 = Convert.ToDouble(objDUT.GetScalar("select isnull( sum(debit),0.00) from member_account where regno='" + Session["MaxReg"] + "'  and trstatus in(1)  and walletType=1"));
        double total = credit - debit;
        double totaled = creditL - debit1;
        lblledger.InnerHtml = string.Format("{0:f}", totaled);
        lbltotal.InnerHtml = string.Format("{0:f}", total);
        
        double FOBb = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(credit),0) as binnaryincome from member_account where regno = '" + Session["MaxReg"] + "' and transtype='TokenCredit' and trstatus =1 and WalletType=1"));
        FOB.InnerHtml = string.Format("{0:f}", FOBb);
        
        txtdeduction.InnerHtml = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select isnull(sum(debit),0.00) as debit from member_account where regno='" + Session["MaxReg"] + "'  and transType='Withdraw' and trstatus in(0,1) and WalletType=1")));
        
    }
}