using System;
using System.Collections.Generic;
using System.Web;
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script;
using System.Runtime.Serialization.Json;
using System.Collections;
using AjaxControlToolkit;
using System.Collections.Specialized;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using System.Net.Mail;
using System.Net;
using System.Globalization;
using System.Web.SessionState;
using System.Text;
using System.Configuration;
using System.Xml;

/// <summary>
/// Summary description for GetdataPayout
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
[System.Web.Script.Services.ScriptService]
public class GetdataPayout : System.Web.Services.WebService {
    DataUtility objDUT = new DataUtility();

    Utility objUT = new Utility();
    SqlDataReader sdr;
    SMS sms = new SMS();
    public GetdataPayout () {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

    [WebMethod]
    public List<PayoutDeatils> getPayoutIncomeMemberWise(string Loginid, string payid)
    {
        sdr = null;

        string st = null;
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();


        if (Loginid != "")
        {
            long regno = Convert.ToInt64(objUT.GetRegNo(Loginid));
            st = @"select  mp.payid, (select  DesigName+'( '+ cast(slab as varchar(10))+'% )' as DesigName from slabrates where levels=mp.desigid) as designation, p.dabpointvalue,p.dbpointvalue,mp.directorPoints, mp.regno,mp.payid,mm.loginid+' / '+mm.MemCode as loginid ,fullname=(mm.fname+' '+isnull(mm.lname,'')),CAST( MP.PPV AS VARCHAR(20))+'/'+ CAST( MP.PBV AS VARCHAR(20)) AS 'PS',
CAST( (MP.gpv+mp.PPV)  AS VARCHAR(20))+'/'+ CAST((MP.pbv+mp.gbv) AS   VARCHAR(20)) AS 'TGS',
CAST((MP.ppv+MP.PVPGS) AS VARCHAR(20))+'/'+ CAST((MP.pbv+MP.PGS) AS VARCHAR(20)) AS 'PGS' , mp.retailBonus,firstOrderBonus,leadershipincome,directorACHpv,directorACHbonus,DIRECTORBONUS,TRAVELBONUS,LevelIncome=isnull(mp.LevelIncome,0) ,leveldesig=(case when mp.qualifieddirectorle=0 then '' else (select LeDesigName from slabrates where levels=mp.qualifieddirectorle) end),totalincome=(isnull(mp.totalincome,0) )  
,mp.travelBonus,mp.YEPbonus,mp.carFund,mp.houseFund,mp.chairmanGlobalFund , p.carfundRate ,p.Yepbrate,p.ChairManBonusRate   ,p.travelbonusRate    ,p.housefundRate   ,mp.ChairManBonus   ,mp.chairmanGFlevel,mp.chairmanGFPoint,mp.qualifiedDLeg, case when  mp.qualifieddirect=1 then  'Y' else 'N' end  as directorstatus

from MEMBER_PAYOUT mp,member_master mm , payout p  where mp.payid=p.payID and  mp.regno=mm.regno and mp.regno='" + regno + "' ";

        }
        if (payid != "0")
        {
            st += " and mp.payid=" + payid + "";
        }
        st += "  and isnull(mp.totalincome,0)>0 order by mp.regno ";
        DataTable dt = objDUT.GetDataTable(st);
        foreach (DataRow row in dt.Rows)
        {
            PayoutDeatils Payout = new PayoutDeatils();
            Payout.regno = Convert.ToInt32(row["regno"].ToString());
            Payout.Loginid = row["loginid"].ToString();
            Payout.payid = objDUT.GetScalar("select (cast(payid as varchar)+'+>'+cast(convert(date,paydate,105) as varchar))  from payout where payid=" + row["payid"].ToString() + "").ToString(); //row["payid"].ToString();

            //Payout.payid = Convert.ToString(objDUT.GetScalar("select ((cast(payid as varchar)+'->'+cast(paydate as varchar)) as paydate from payout where payid=" + payid + "").ToString()); //row["payid"].ToString();
            Payout.fullName = row["fullname"].ToString();
            Payout.llpv = string.Format("{0:f}", row["PS"]);
            Payout.lpv = string.Format("{0:f}", row["TGS"]);
            Payout.PVIncome = string.Format("{0:f}", row["PGS"]);
            Payout.netpayble = row["leveldesig"].ToString();
            Payout.singleLegIncome = string.Format("{0:f}", row["firstOrderBonus"]); // firstOrderBonus
            Payout.singlelegDed = string.Format("{0:f}", row["directorACHbonus"]);//directorACHpv
            Payout.paidpv = string.Format("{0:f}", row["DIRECTORBONUS"]);
            Payout.DirectIncome = string.Format("{0:f}", row["LevelIncome"]);
            Payout.rpv = string.Format("{0:f}", row["leadershipincome"]);
            Payout.totalincome = string.Format("{0:f}", row["totalincome"]);
            Payout.confrside = string.Format("{0:f}", row["dabpointvalue"]);//d a b point value
            Payout.conflside = string.Format("{0:f}", row["dbpointvalue"]);
            Payout.CFlpv = string.Format("{0:f}", row["directorPoints"]);
            Payout.Mobile = row["designation"].ToString();

            //Payout.travelBonus = string.Format("{0:f}", row["travelBonus"]);
            //Payout.YEPbonus = string.Format("{0:f}", row["YEPbonus"]);
            //Payout.carFund = string.Format("{0:f}", row["carFund"]);
            //Payout.houseFund = string.Format("{0:f}", row["houseFund"]);
            //Payout.chairmanGlobalFund = string.Format("{0:f}", row["chairmanGlobalFund"]);
            //Payout.carfundRate = string.Format("{0:f}", row["carfundRate"]);
            //Payout.Yepbrate = string.Format("{0:f}", row["Yepbrate"]);
            //Payout.travelbonusRate = string.Format("{0:f}", row["travelbonusRate"]);
            //Payout.housefundRate = string.Format("{0:f}", row["housefundRate"]);
            //Payout.chairmanGFRate = string.Format("{0:f}", row["ChairManBonus"]);
            //Payout.chairmanGFlevel = string.Format("{0:f}", row["ChairManBonusRate"]);
            //Payout.chairmanGFPoint = string.Format("{0:f}", row["chairmanGFPoint"]);
            Payout.qualifiedDLeg = row["qualifiedDLeg"].ToString();
            Payout.qualifiedSTATUS = row["directorstatus"].ToString();

            PayoutList.Add(Payout);
        }
        //dt.Dispose();
        //}
        //catch (Exception ex)
        //{
        //    LogException.WriteToLog(ex);
        //}
        //finally
        //{

        //}
        return PayoutList;
    }
    [WebMethod]
    public List<ProductOrderToday> last5Debit(string regno, string Wallet_type)
    {
        sdr = null;
        string st = null;
        int type = Convert.ToInt32(Wallet_type);
        st = "select top 5 isnull( debit ,0.00) as credit, transDate, substring(remark,1,10) as remark, remark as remarks  from  member_account where   regno='" + regno + "' and trstatus=1 and debit>0 and  crdb='D' and walletType="+type+" order by acid desc";
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday listv = new ProductOrderToday();
                listv.GBP = string.Format("{0:f}", sdr["credit"]);
                listv.Paydate = string.Format("{0:dd/MM/yyyy}", sdr["transDate"]);
                listv.orderdate = sdr["remark"].ToString();
                listv.Username = sdr["remarks"].ToString();
                Requestlist.Add(listv);
            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }
    [WebMethod]
    public List<ProductOrderToday> last5Credit(string regno, string Wallet_type)
    {
        sdr = null;
        string st = null;
        int type = Convert.ToInt32(Wallet_type);

        st = "select top 5 isnull( credit ,0.00) as credit, transDate, substring(remark,1,10) as remark, remark as remarks  from  member_account where   regno='" + regno + "' and trstatus=1 and credit>0 and  crdb='C' and walletType="+type+"  order by acid desc";
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday listv = new ProductOrderToday();
                listv.GBP = string.Format("{0:f}", sdr["credit"]);
                listv.Paydate = string.Format("{0:dd/MM/yyyy}", sdr["transDate"]);
                listv.orderdate = sdr["remark"].ToString();
                listv.Username = sdr["remarks"].ToString();
                Requestlist.Add(listv);
            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }
    [WebMethod]
    public List<ProductOrderToday> last5Amount(string regno, string transtype)
    {
        sdr = null;
        string st = null;

        st = "select top 5 isnull( credit ,0.00) as credit,  cast( payid as varchar(10))+'=>'+ convert(varchar(20),transDate ,105) as transDate, substring(remark,1,10) as remark, remark as remarks  from  member_account where   regno='" + regno + "' and trstatus=0 and credit>0 and  crdb='C'  and transtype='" + transtype + "'  order by acid desc";
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday listv = new ProductOrderToday();
                listv.GBP = string.Format("{0:f}", sdr["credit"]);
                listv.Paydate = sdr["transDate"].ToString();
                listv.orderdate = sdr["remark"].ToString();
                listv.Username = sdr["remarks"].ToString();
                Requestlist.Add(listv);
            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }

    [WebMethod]
    public List<ProductOrderToday> last5ALC(string regno, string transtype)
    {
        sdr = null;
        string st = null;

        st = "select top 5 isnull( credit ,0.00) as credit, isnull( debit ,0.00) as debit, cast( payid as varchar(10))+'=>'+ convert(varchar(20),transDate ,105) as transDate, substring(remark,1,5) as remark, remark as remarks  from  member_account where   regno='" + regno + "' and trstatus=0 and transtype='" + transtype + "'    order by acid desc";
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday listv = new ProductOrderToday();
                listv.GBP = string.Format("{0:f}", sdr["credit"]);
                listv.gp1 = string.Format("{0:f}", sdr["debit"]);
                listv.Paydate = sdr["transDate"].ToString();
                listv.orderdate = sdr["remark"].ToString();
                listv.Username = sdr["remarks"].ToString();
                Requestlist.Add(listv);
            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }
}
