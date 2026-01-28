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

public partial class BOA_Repurchase_Report : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    string strquery="";
     
    protected void Page_Load(object sender, EventArgs e)
    {
   
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                
                lblPayout.Text = objDUT.GetScalar("Select (cast(payid as varchar)+' =>('+cast(payfrom as varchar)+' - '+cast(payto as varchar)+')') as pay from payout where payid='" + Request.QueryString[0].ToString() + "'").ToString();
                
                Session["payiddetail"] = lblPayout.Text;
                strquery = @"select M.regno, P.Payid, M.Loginid, (M.fName+' '+M.lname) as Name, S.Designame, M.ostate, M.coreBank, ('A/c-'+m.accountNo) as accountNo, m.IFSCCode, m.mempan,
            P.PBV, (p.GBV+p.PBV) as GBV, P.ppoint, (p.gPoint+P.ppoint) as gpoint, P.DirectIncome, p.levelIncome, p.IndirectIncome, P.GoldClubBonus, p.platinumClubBonus, p.diamondClubBonus, p.carFund, p.houseFund, p.overridingBonus,
            p.totalIncome, (pw.TotalIncome-pw.tdsAmount) as NetAmount, pw.tdsAmount, p.tdsrate
            from member_master M, member_payout P, slabrates S, member_payout_weekly pw
            where m.regno=p.regno and M.lvlid=S.levels and p.totalIncome>0 and pw.regno=p.regno and p.payid=pw.payid and p.payid='" + Request.QueryString[0].ToString() + "' order by p.regno ";
                DataTable dt = objDUT.GetDataTable(strquery);
                if(dt.Rows.Count>0)
                  {
                     GridStateDetail.DataSource = dt;
                    GridStateDetail.DataBind();
                 }
            }
            else
                Response.Redirect("payoutReport.aspx");
        }
    }


    protected void imgDonwLoad_Click(object sender, ImageClickEventArgs e)
    {

      
      
        if (GridStateDetail.Rows.Count > 0)
        { lblmsg.Text = "";
        string filename = "PayoutReport.xls";
            GridViewExportUtil.Export(filename, GridStateDetail);
        }
        else

        {
            lblmsg.Text = "No Report For Exporting(Please Select Search Criteria)";
            return;

        }
    }
}