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

public partial class BOA_payout_paywise : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    string strquery="";
     
    protected void Page_Load(object sender, EventArgs e)
    {
   
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                lblPayout.Text = objDUT.GetScalar("Select (cast(payid as varchar)+' =>('+convert(varchar, convert(varchar(20),payfrom,103), 103)+' - '+cast(convert(varchar(20),payto,103) as varchar)+')') as pay from payout where payid='" + Request.QueryString[0].ToString() + "'").ToString();
                Session["payiddetail"] = lblPayout.Text;

                int rep = Convert.ToInt32(objDUT.GetScalar("select monthlyclosing from payout where payid=" + Request.QueryString[0].ToString() + ""));
                if (rep > 0)
                {
                    replink.Visible = true;
                }
                else
                {
                    replink.Visible = false;
                }

                strquery = @"select mp.qualifieddleg, (select  DesigName+'( '+ cast(slab as varchar(10))+'% )' as DesigName from slabrates where levels=mp.desigid) as designation, p.dabpointvalue,p.dbpointvalue,mp.directorPoints, mp.regno,mp.payid,mm.loginid+' / '+mm.randomid as loginid ,fullname=(mm.fname+' '+isnull(mm.lname,'')),CAST( MP.PPV AS VARCHAR(20))+'/'+ CAST( MP.PBV AS VARCHAR(20)) AS 'PS',
                            CAST( (MP.gpv+mp.PPV)  AS VARCHAR(20))+'/'+ CAST((MP.pbv+mp.gbv) AS   VARCHAR(20)) AS 'TGS',
                            CAST((MP.ppv+MP.PVPGS) AS VARCHAR(20))+'/'+ CAST((MP.pbv+MP.PGS) AS VARCHAR(20)) AS 'PGS' , mp.retailBonus,firstOrderBonus,leadershipincome,directorACHpv,directorACHbonus,DIRECTORBONUS,TRAVELBONUS,LevelIncome=isnull(mp.LevelIncome,0) ,leveldesig=(case when mp.qualifieddirectorle=0 then '' else (select DesigName from slabrates where levels=mp.qualifieddirectorle) end),totalincome=(isnull(mp.totalincome,0) )  
                            ,mp.travelBonus,mp.YEPbonus,mp.performancebonus,mp.carFund,mp.houseFund,mp.chairmanGlobalFund , p.carfundRate ,p.Yepbrate   ,p.travelbonusRate ,p.ChairManBonusRate   ,p.housefundRate   ,mp.ChairManBonus   ,mp.chairmanGFlevel,mp.chairmanGFPoint,mp.qualifiedDLeg, case when  mp.qualifieddirect=1 then  'Yes' else 'No' end  as directorstatus
                            from MEMBER_PAYOUT mp,member_master mm , payout p  where mp.payid=p.payID and  mp.regno=mm.regno and mp.payid='" + Request.QueryString[0].ToString() + "' and isnull(mp.totalincome,0)>0 order by mp.regno ";
               // DataTable dt = objDUT.GetDataTable(strquery);
              //  if(dt.Rows.Count>0)
              //  {
                   // GridStateDetail.DataSource = dt;
                  //  GridStateDetail.DataBind();
              //  }
            }
            else
                Response.Redirect("PayoutReport.aspx");
        }
    }

    public string getpayid()
    {
        string payid = "0";
        if(Request.QueryString.Count > 0)
        {
            payid = Request.QueryString[0].ToString();
        }
        return payid;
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