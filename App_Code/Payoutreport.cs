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
/// Summary description for Payoutreport
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
[System.Web.Script.Services.ScriptService]
public class Payoutreport : System.Web.Services.WebService {

    DataUtility objDUT = new DataUtility();

    Utility objUT = new Utility();
    SqlDataReader sdr;
    SMS sms = new SMS();
    public Payoutreport () {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

   
    [WebMethod]
    public List<PayoutDeatils> LBINCOMEgetStatement(string loginid, string payid)
    {
        DataTable dt = null;
        DataTable dt1 = null;
        string st = null;
        if (loginid == "")
        {

            loginid = "0";
        }
        if (payid == "-1")
        {
            payid = "0";
        }
        long regno = objUT.GetRegNo(loginid);
        st = "select regno,payid, sum(slbamount) as slbamount, sum(slbincome) as slbincome,sum(rlbamount) as rlbamount,sum(rlbincome) as rlbincome,sum(elbamount) as elbamount,sum(elbincome) as elbincome,sum(dlbamount) as dlbamount,sum(dlbincome) as dlbincome ,sum(clbamount) as clbamount,sum(clbincome) as clbincome,sum(calbamount) as calbamount , sum(calbincome) as calbincome,sum(pclbamount) as pclbamount,sum(pclbincome) as pclbincome from  LeaderShip_income_Details  where  regno>2  ";

        if (regno > 0)
        {
            st += " and regno=" + regno + "";

        }
        if (payid != "0")
        {
            st += " and payid=" + payid + "";
        }
        st += "  group by regno,payid";

        List<PayoutDeatils> Requestlist = new List<PayoutDeatils>();
        try
        {
            dt = objDUT.GetDataTable(st);
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                PayoutDeatils listv = new PayoutDeatils();
                listv.slbamount = string.Format("{0:f}", dt.Rows[i]["slbamount"]);
                listv.slbincome = string.Format("{0:f}", dt.Rows[i]["slbincome"]);
                listv.rlbamount = string.Format("{0:f}", dt.Rows[i]["rlbamount"]);
                listv.rlbincome = string.Format("{0:f}", dt.Rows[i]["rlbincome"]);
                listv.elbamount = string.Format("{0:f}", dt.Rows[i]["elbamount"]);
                listv.elbincome = string.Format("{0:f}", dt.Rows[i]["elbincome"]);
                listv.dlbamount = string.Format("{0:f}", dt.Rows[i]["dlbamount"]);
                listv.dlbincome = string.Format("{0:f}", dt.Rows[i]["dlbincome"]);
                listv.clbamount = string.Format("{0:f}", dt.Rows[i]["clbamount"]);
                listv.clbincome = string.Format("{0:f}", dt.Rows[i]["clbincome"]);
                listv.calbamount = string.Format("{0:f}", dt.Rows[i]["calbamount"]);
                listv.calbincome = string.Format("{0:f}", dt.Rows[i]["calbincome"]);
                listv.pclbamount = string.Format("{0:f}", dt.Rows[i]["pclbamount"]);
                listv.pclbincome = string.Format("{0:f}", dt.Rows[i]["pclbincome"]);

                listv.SLB = "SLB";
                listv.RLB = "RLB";
                listv.ELB = "ELB";
                listv.DLB = "DLB";
                listv.CLB = "CLB";
                listv.CALB = "CALB";
                listv.PCLB = "PCLB";
                SqlParameter[] param = new SqlParameter[2];
                param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 100);
                param[0].Value = regno;
                param[1] = new SqlParameter("@payid", SqlDbType.VarChar, 100);
                param[1].Value = payid;
                dt1 = objDUT.GetDataTableSP(param, "sp_slbdetail");
                for (int ia = 0; ia < dt.Rows.Count; ia++)
                {
                    listv.SLBusername = slbdetail(dt1.Rows[0]["sbregno"].ToString()).ToString();
                    listv.RLBusername = slbdetail(dt1.Rows[0]["rlbregno"].ToString()).ToString();
                    listv.ELBusername = slbdetail(dt1.Rows[0]["elbregno"].ToString()).ToString();
                    listv.DLBusername = slbdetail(dt1.Rows[0]["dlbregno"].ToString()).ToString();
                    listv.CLBusername = slbdetail(dt1.Rows[0]["clbregno"].ToString()).ToString();
                    listv.CALBusername = slbdetail(dt1.Rows[0]["calbregno"].ToString()).ToString();
                    listv.PCLBusername = slbdetail(dt1.Rows[0]["pclbregNo"].ToString()).ToString();

                }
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

    public string slbdetail(string regno)
    {
        string value = "";
        DataTable dt = null;

        SqlParameter[] param1 = new SqlParameter[1];
        param1[0] = new SqlParameter("@regno", SqlDbType.NVarChar, 20000);
        param1[0].Value = regno;

        dt = objDUT.GetDataTableSP(param1, "sp_slbUSer");
        for (int si = 0; si < dt.Rows.Count; si++)
        {
            value = dt.Rows[si]["loginid"].ToString();

        }

        return value;
    }

    [WebMethod]
    public List<Req_MemberDetail> getleadershipdetails(string RequestID)
    {
        List<Req_MemberDetail> reqmemevoucherlist = new List<Req_MemberDetail>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
            param[0].Value = RequestID;

            sdr = objDUT.GetDataReaderSP(param, "Sp_MemberDetails");
            while (sdr.Read())
            {
                Req_MemberDetail MemRequestedEvoucher = new Req_MemberDetail();

                MemRequestedEvoucher.name = sdr["Name"].ToString();
                MemRequestedEvoucher.noepin = sdr["Username"].ToString();
                MemRequestedEvoucher.price = sdr["DOJ"].ToString();
                // MemRequestedEvoucher.amount = sdr["debit"].ToString();

                reqmemevoucherlist.Add(MemRequestedEvoucher);
            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return reqmemevoucherlist;
    }
    [WebMethod]
     public List<PayoutDeduct> getPayoutdeductionweekly(string payid)
    {
        sdr = null;
        List<PayoutDeduct> PayoutList = new List<PayoutDeduct>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@payid", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(payid);
        sdr = objDUT.GetDataReaderSP(param, "sp_payotdeductionWeekly");
        while (sdr.Read())
        {
            PayoutDeduct Payout = new PayoutDeduct();
            Payout.regno = Convert.ToInt32(sdr["regno"].ToString());
            Payout.Loginid = sdr["loginid"].ToString();
            Payout.fullName = sdr["name"].ToString();
            Payout.totalincome = string.Format("{0:f}", sdr["TI"]);
            Payout.tdsrate = string.Format("{0:0}", sdr["TRDR"]);
            Payout.tdsamount = string.Format("{0:f}", sdr["TDSA"]);
            Payout.procesingrate = string.Format("{0:0}", sdr["HR"]);
            Payout.procesingamount = string.Format("{0:f}", sdr["HA"]);
            Payout.lockamount = string.Format("{0:f}", sdr["Lockdebit"]);
           // Payout.TF = string.Format("{0:f}", sdr["LockTravelFund"]);
          //  Payout.CF = string.Format("{0:f}", sdr["LockCarFund"]);
            //Payout.HF = string.Format("{0:f}", sdr["LockHouseFund"]);
           // Payout.YEP = string.Format("{0:f}", sdr["LockYEPFund"]);
           // Payout.CGRC = string.Format("{0:f}", sdr["LockCGRC"]);
            Payout.totaldeduction = string.Format("{0:f}", sdr["totaldeduction"]);
            Payout.netpayable = string.Format("{0:f}", sdr["netpayble"]);
            PayoutList.Add(Payout);
        }
        return PayoutList;
    }
    //___________membeer wise payout detucation

    [WebMethod]
    public List<PayoutDeduct> getPayoutdeductionPayidWise(string payid, int regno)
    {
        sdr = null;
        List<PayoutDeduct> PayoutList = new List<PayoutDeduct>();
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@payid", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(payid);
        param[1] = new SqlParameter("@regno", SqlDbType.Int);
        param[1].Value = Convert.ToInt32(regno);

        sdr = objDUT.GetDataReaderSP(param, "sp_payotmemberwisededuction");
        while (sdr.Read())
        {
            PayoutDeduct Payout = new PayoutDeduct();
            Payout.regno = Convert.ToInt32(sdr["regno"].ToString());
            Payout.Loginid = sdr["loginid"].ToString();
            Payout.fullName = sdr["name"].ToString();
            Payout.totalincome = string.Format("{0:f}", sdr["TI"]);
            Payout.tdsrate = string.Format("{0:0}", sdr["TRDR"]);
            Payout.tdsamount = string.Format("{0:f}", sdr["TDSA"]);
            Payout.procesingrate = string.Format("{0:0}", sdr["HR"]);
            Payout.procesingamount = string.Format("{0:f}", sdr["HA"]);
            Payout.lockamount = string.Format("{0:f}", sdr["Lockdebit"]);
           // Payout.TF = string.Format("{0:f}", sdr["LockTravelFund"]);
           // Payout.CF = string.Format("{0:f}", sdr["LockCarFund"]);
           // Payout.HF = string.Format("{0:f}", sdr["LockHouseFund"]);
            //Payout.YEP = string.Format("{0:f}", sdr["LockYEPFund"]);
           // Payout.CGRC = string.Format("{0:f}", sdr["LockCGRC"]);
            Payout.totaldeduction = string.Format("{0:f}", sdr["totaldeduction"]);
            Payout.netpayable = string.Format("{0:f}", sdr["netpayble"]);
            PayoutList.Add(Payout);
        }
        return PayoutList;
    }


    [WebMethod]
    public List<SponsorList> GetSponsorList(string loginid)
    {
        long regno = objUT.GetRegistrationNo(loginid);
        List<SponsorList> sponsorlist = new List<SponsorList>();
        sdr = null;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 10);
        param[0].Value = regno;
        sdr = objDUT.GetDataReaderSP(param, "sp_sponsorlist");
        while (sdr.Read())
        {
            SponsorList sponsor = new SponsorList();
            sponsor.regNo = sdr["regno"].ToString();
            sponsor.Loginid = sdr["Username"].ToString();
            sponsor.fullName = sdr["Name"].ToString();
            sponsor.regDate = Convert.ToDateTime(sdr["RegistrationDate"].ToString()).ToString("dd/MM/yyyy");
            sponsor.kitcode = sdr["Kit"].ToString();
            sponsor.kitpv = sdr["kitpv"].ToString();
            sponsor.mobileNo = sdr["Mobile"].ToString();
            sponsor.SponsorCount = sdr["Sponsor"].ToString();
            sponsor.statusconf = sdr["memstatus"].ToString();
            sponsor.colorclass = sdr["class"].ToString();
            sponsorlist.Add(sponsor);
        }
        sdr.Dispose();
        return sponsorlist;
    }
    [WebMethod]
    public List<TDS> Get_tdsReport(string username)
    {   
        string regno = string.Empty;
        List<TDS> TDS_details = new List<TDS>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@UserName", SqlDbType.VarChar, 50);
        param[0].Value = username;
        sdr = objDUT.GetDataReaderSP(param, "Sp_GetTDS");
        while (sdr.Read())
        {
            TDS TDS_Report = new TDS();
            TDS_Report.Payid = sdr.GetInt32(0);
            TDS_Report.total = Convert.ToDecimal(string.Format("{0:f}", sdr.GetDecimal(1)));
            TDS_Report.tdsRate = sdr.GetDouble(2);
            TDS_Report.tds = Convert.ToDecimal(string.Format("{0:f}", sdr.GetDecimal(3)));
            TDS_details.Add(TDS_Report);
        }
        return TDS_details;
    }


    [WebMethod]
    public List<Member_Details> GetMember_Details(string username)
    { 
        string regno = string.Empty;
        List<Member_Details> mem_details = new List<Member_Details>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = username;
        sdr = objDUT.GetDataReaderSP(param, "Sp_MemberDetails");
        Member_Details mdetails = new Member_Details();
        while (sdr.Read())
        {
            mdetails.Username = sdr["Username"].ToString();
            mdetails.Name = sdr["Name"].ToString();
            mdetails.Doj = Convert.ToDateTime(sdr["DOJ"].ToString()).ToString("dd/MM/yyyy");
            mdetails.Designation = sdr["ispromoter"].ToString();
            mdetails.Spousername = sdr["SpoUsername"].ToString();
            mdetails.Sponame = sdr["Sponsorname"].ToString();
            mdetails.package = sdr["PACKAGE"].ToString();
            mdetails.active = sdr["active"].ToString();
            regno = sdr["regno"].ToString();
            mdetails.regno = regno;
            mem_details.Add(mdetails);
        }
        decimal Current_balance = CurrentBalance.getBalance(Convert.ToInt64(regno),0);
        mdetails.CurrentBalance = string.Format("{0:f}", Current_balance);
        return mem_details;
    }


    [WebMethod]
    public List<TDS> Get_tdsReport_weekly(string payid)
    {

        string regno = string.Empty;
        List<TDS> TDS_details = new List<TDS>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@payid", SqlDbType.VarChar, 50);
        param[0].Value = payid;
        sdr = objDUT.GetDataReaderSP(param, "Sp_GetTDS_Weekly");
        while (sdr.Read())
        {
            TDS TDS_Report = new TDS();
            TDS_Report.loginid = sdr.GetString(0);
            TDS_Report.PayNo = sdr.GetString(1);
            TDS_Report.total = sdr.GetDecimal(2);
            TDS_Report.tdsRate = Convert.ToDouble(sdr.GetDecimal(3));
            TDS_Report.tds = sdr.GetDecimal(4);
            TDS_Report.panno = sdr.GetString(6);
            TDS_details.Add(TDS_Report);
        }
        return TDS_details;
    }
 [WebMethod]
      public List<payoutStatement> getPayoutStatement(string Loginid, string payid)
    {
        Utility objUT = new Utility();
        NumberToEnglish ntoe = new NumberToEnglish();
        sdr = null;


        long regNo = Convert.ToInt64(Loginid);

        string st = null;
        List<payoutStatement> PayoutList = new List<payoutStatement>();
        try
        {
            // st = "select regNo, sum(paidPV) as 'paidPV',sum(flushPV) as 'flushPV',sum(pvIncome) as 'bIncome', sum(singleLegIncome) as 'sIncome',sum(levelIncome) as 'levelIncome', sum(singleLegDeduction) as 'slD', sum(tdsAmount) as 'TDS', sum(hAmount) as 'HC'  from member_payout where  totalIncome>0 and payid=" + payid + " and regno=" + regNo + "  group by regno";
            st = "select * from member_payout where payid=" + payid + " and regno=" + regNo + "";
            DataTable dt = objDUT.GetDataTable(st);
            payoutStatement Payout = new payoutStatement();
            Payout.pvIncome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["PVIncome"].ToString()));
            Payout.singleIncome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["residualincome"].ToString()));
            Payout.levelIncome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["levelIncome"].ToString()));
            Payout.paidPV = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["PaidPV"].ToString()));
            Payout.flushPV = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["flushPV"].ToString()));
            //Payout.UplineIncome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["UplineIncome"].ToString()));

            //*************add bilanior income*****************//

            Payout.MatrixPoolIncome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["MatrixPoolIncome"].ToString()));

            //*************add bilanior income end*****************//

      //      Payout.Directorbonus = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["DirectIncome"].ToString()));


            //Payout.leadreshipincome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["leadershipincome"].ToString()));
          //  Payout.totalDirectBinaryIncome = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select isnull(sum(PVIncome),0) from member_payout where payid=" + payid + " and regno in(Select regno from member_master where introregno=" + dt.Rows[0]["regno"].ToString()+")").ToString()));
           // Payout.travelbonus = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["travelbonus"].ToString()) - Convert.ToDouble(dt.Rows[0]["locktravelfund"].ToString()));
          //  Payout.yepbonus = "0.00";// string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["yepbonus"].ToString()) - Convert.ToDouble(dt.Rows[0]["lockyepfund"].ToString()));
            //Payout.carfund = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["carfund"].ToString()));
            //Payout.housefund = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["housefund"].ToString()));
            //Payout.chairmanGlobalfund = "0.00";//string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["chairmanGlobalfund"].ToString()));
            Payout.HCRate = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["hrate"].ToString()));
            Payout.TDSRate = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["tdsrate"].ToString()));
            try
            {
                //Payout.totaltdsAmt = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select trAmount from member_account where payid=" + payid + " and regno=" + dt.Rows[0]["regno"].ToString() + " and transtype='TDS'").ToString()));
                Payout.totaltdsAmt = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select sum(credit) from member_account where transtype not in('TDS') and payid=" + payid + " and regno=" + dt.Rows[0]["regno"].ToString() + " ").ToString()));
            }
            catch(Exception ex) 
            {
                Payout.totaltdsAmt = string.Format("{0:f}", Convert.ToDouble(0));
            }
            Payout.TDSAmount = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["tdsAmount"].ToString()));
            Payout.HCAmount = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["hAmount"].ToString()));
            //Payout.locktds = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["locktdsamount"].ToString()));
           // Payout.locktravel = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["locktravelfund"].ToString()));
           // Payout.lockhouse = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["lockhousefund"].ToString()));
            //Payout.lockcar = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["lockcarfund"].ToString()));
            //Payout.lockcgrc = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["lockcgrc"].ToString()));
           // Payout.lockyep = "0.00";// string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["lockyepfund"].ToString()));
            //Payout.bmoincome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["BMOincome"].ToString()));
           // Payout.PerformanceBonus = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["performancebonus"].ToString()));
            double totincome = Convert.ToDouble(dt.Rows[0]["totalIncome"].ToString());
            double totded = Convert.ToDouble(Payout.TDSAmount) + Convert.ToDouble(Payout.HCAmount) + Convert.ToDouble(Payout.locktds) + Convert.ToDouble(Payout.locktravel)  + Convert.ToDouble(Payout.lockcgrc) + Convert.ToDouble(Payout.lockyep);
            double netincome = totincome - totded;
            string inword = ntoe.changeNumericToWords(netincome);
            Payout.TotIncome = string.Format("{0:f}", totincome);
            Payout.totalIncome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["totalIncome"].ToString()));

            Payout.TotDeduction = string.Format("{0:f}", totded);
            Payout.NetIncome = string.Format("{0:f}", netincome);
            Payout.ValueInWord = inword.ToString();
            DataTable dtDetails = objDUT.GetDataTable("Select regno, (fname+' '+lname) as 'Name', Loginid, Emailid, Mobile, Address,oState, oCity, landMark, distName, memPan, pinCode from member_master where regno=" + regNo + " ");
            Payout.Name = dtDetails.Rows[0]["Name"].ToString();
            Payout.Loginid = dtDetails.Rows[0]["Loginid"].ToString();
            Payout.emailID = dtDetails.Rows[0]["emailid"].ToString();
            Payout.mobile = dtDetails.Rows[0]["Mobile"].ToString();
            Payout.LandMark = dtDetails.Rows[0]["landMark"].ToString();
            Payout.Address = dtDetails.Rows[0]["Address"].ToString();
            Payout.ostate = dtDetails.Rows[0]["oState"].ToString();
            Payout.ocity = dtDetails.Rows[0]["oCity"].ToString();
            Payout.district = dtDetails.Rows[0]["distName"].ToString();
            Payout.pinCode = dtDetails.Rows[0]["pinCode"].ToString();
            DataTable dt_Details = objDUT.GetDataTable("Select payfrom,payto from payout where payid=" + payid + " ");
            Payout.payFrom = Convert.ToDateTime(dt_Details.Rows[0]["Payfrom"]).ToString("dd/MM/yyyy");
            Payout.payTo = Convert.ToDateTime(dt_Details.Rows[0]["Payto"]).ToString("dd/MM/yyyy");
          


            //________________ B/F
            double bflpv = Convert.ToDouble(objDUT.GetScalar("select ((isnull(sum(lpv),0)) - isnull(sum(PaidPV+leftTail),0)) from member_payout where payid<" + payid + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            double bfrpv = Convert.ToDouble(objDUT.GetScalar("select ((isnull(sum(rpv),0)) - isnull(sum(PaidPV+rightTail),0)) from member_payout where payid<" + payid + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            Payout.bfLeft = string.Format("{0:f}", bflpv);
            Payout.bfRight = string.Format("{0:f}", bfrpv);
            //__________________ Current
            double lpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(lpv),0)) from member_payout where payid=" + payid + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            double rpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(rpv),0)) from member_payout where payid=" + payid + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            Payout.currentLeft = string.Format("{0:f}", lpv);
            Payout.currentRight = string.Format("{0:f}", rpv);

            //________________ C/F
            double cflpv = Convert.ToDouble(objDUT.GetScalar("select ((isnull(sum(lpv),0)) - isnull(sum(PaidPV+leftTail),0)) from member_payout where payid<=" + payid + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            double cfrpv = Convert.ToDouble(objDUT.GetScalar("select ((isnull(sum(rpv),0)) - isnull(sum(PaidPV+rightTail),0)) from member_payout where payid<=" + payid + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            Payout.cfLeft = string.Format("{0:f}", cflpv);
            Payout.cfRight = string.Format("{0:f}", cfrpv);

            //------------------ Total
            double totalLeft = 0, totalRight = 0;
            totalLeft = (bflpv + lpv);
            totalRight = (bfrpv + rpv);
            Payout.totalLeft = string.Format("{0:f}", totalLeft);
            Payout.totalRight = string.Format("{0:f}", totalRight);

            //___________________ Paid
            double matched = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(MATCHINGPV),0) from member_payout where payid=" + payid + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            Payout.matched = string.Format("{0:f}", matched);

            Payout.noOfActiveMember = objDUT.GetScalar("select isnull(noOfActiveMember,0) from payout where payid=" + payid + "").ToString();
            Payout.UplineBonusFund = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select isnull(UplineBonusFund,0) from payout where payid=" + payid + "").ToString()));



            PayoutList.Add(Payout);
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return PayoutList;
    }
    [WebMethod]
    public List<PayoutDeatils> getPayoutIncomePayidWise(string payid)
 {
     List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();
     sdr = null;
     string st = "";

     sdr = null;
     int p = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0)  from payout").ToString());
     p++;
     if (payid != "")
     {

         st = @"select  mm.loginid +' / '+ mm.MemCode as loginid,fullname=(mm.fname+' '+isnull(mm.lname,'')), totallbvL= isnull(mp.lefttail,0)+mp.lbv, totallbvR= isnull(mp.righttail,0)+mp.Rbv, 
                                TDS=(select isnull(sum(debit),0) from member_Account Ac where Ac.transtype='TDS' and Ac.regno=mp.regno and mp.payid=Ac.Payid),
                                HDCHARGE=(select isnull(sum(debit),0) from member_Account Ac where Ac.transtype='handlingcharge' and Ac.regno=mp.regno and mp.payid=Ac.Payid),
                                mp.MATCHINGPV, mp.regno, mp.payid, 
                                APVA=isnull(mp.lpv,0), BPVA=isnull(mp.rpv,0), APVR=isnull(mp.lpvr,0), BPVR=isnull(mp.rpvr,0),
                                conflside=isnull(mp.conflside,0), confrside=isnull(mp.confrside,0), paidpv=isnull(mp.paidpv,0),
                                pvincome=isnull(mp.PVIncome,0), levelincome=isnull(mp.LevelIncome,0), directincome=isnull(mp.directincome,0), mp.leadershipBonus, 
                                totalincome=(isnull(mp.totalincome,0)), indirectIncome from MEMBER_PAYOUT mp, member_master mm where mp.regno=mm.regno and mm.regno >1  and  mp.totalincome>0  and mp.payid=" + payid + " ";
    
    
         st = st + "and mp.payid=" + payid + "";
     }
     st = st + " order by  mp.payid desc ";
     DataTable dt = objDUT.GetDataTable(st);
     foreach (DataRow row in dt.Rows)
     {

         PayoutDeatils Payout = new PayoutDeatils();
         Payout.regno = Convert.ToInt32(row["regno"].ToString());
         Payout.Loginid = row["loginid"].ToString();
         Payout.userid = row["payid"].ToString();
         Payout.payid = objDUT.GetScalar("select (cast(payid as varchar)+'->'+cast(convert(date,paydate,103) as varchar))  from payout where payid=" + row["payid"] + "").ToString(); //row["payid"].ToString();
         //Payout.payid = Convert.ToString(objDUT.GetScalar("select ((cast(payid as varchar)+'->'+cast(paydate as varchar)) as paydate from payout where payid=" + payid + "").ToString()); //row["payid"].ToString();
         Payout.fullName = row["fullname"].ToString();
        ///////////2222		 
		 double APVA = Convert.ToDouble(row["APVA"]);
		 double BPVA= Convert.ToDouble(row["BPVA"]);
         Payout.llpv = string.Format("{0:f}", APVA);
         Payout.rpv = string.Format("{0:f}", BPVA);
		 //////////////////////222
         
         Payout.conflside = row["conflside"].ToString();
         Payout.confrside = row["confrside"].ToString();
         double cflpv = Convert.ToDouble(objDUT.GetScalar("select ((isnull(sum(lpv),0)+isnull(sum(lpvr),0))-((isnull(sum(MATCHINGPV),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + row["payid"] + " and regno=" + row["regno"]).ToString());
         Payout.CFlpv = string.Format("{0:f}", cflpv);
         double cfrpv = Convert.ToDouble(objDUT.GetScalar("select ((isnull(sum(rpv),0)+isnull(sum(rpvr),0))-((isnull(sum(MATCHINGPV),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + row["payid"] + " and regno=" + row["regno"]).ToString());
         Payout.CFRpv = string.Format("{0:f}", cfrpv);
         
         ///////////////2222222
		 Payout.APVR = string.Format("{0:f}", (APVA+cflpv));
         Payout.BPVR = string.Format("{0:f}", (BPVA+cfrpv));
         ///////////////2222222

		 Payout.paidpv = row["MATCHINGPV"].ToString();
         Payout.PVIncome = string.Format("{0:f}", row["PVIncome"]);
         Payout.DirectIncome = string.Format("{0:f}", row["directincome"]);
         Payout.singleLegIncome = string.Format("{0:f}", row["directincome"]);
         Payout.CALB = string.Format("{0:f}", row["leadershipBonus"]);
         Payout.singlelegroyalty = string.Format("{0:f}", row["indirectIncome"]);
         Payout.totalincome = string.Format("{0:f}", row["totalincome"]);
         //Payout.MatrixPoolIncome = string.Format("{0:f}", row["MatrixPoolIncome"]);
         Payout.tds = string.Format("{0:f}", row["TDS"]);
         Payout.processingcharge = string.Format("{0:f}", row["HDCHARGE"]);
         Payout.RepurchaseIncome = string.Format("{0:f}", Convert.ToDecimal(row["totalincome"]) - (Convert.ToDecimal(row["TDS"]) + Convert.ToDecimal(row["HDCHARGE"])));
         Payout.totalincome = string.Format("{0:f}", row["totalincome"]);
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
    public string CheckRepurchase(string Rep)
    {
        string Repurchase = "false";

        int repur = Convert.ToInt32(objDUT.GetScalar("select monthlyclosing from payout where payid=" + Rep + ""));
        if(repur > 0)
        {
            Repurchase = "true";
        }   
        return Repurchase;
    }

    [WebMethod]
    public List<PayoutDeatils> getPayoutIncomePayidWiseRep(string payid)
    {
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();
        sdr = null;
        string st = "";

        st = @"select M.regno, P.Payid, M.Loginid, (M.fName+' '+M.lname) as Name, S.Designame, M.ostate, M.coreBank, ('A/c-'+m.accountNo) as accountNo, m.IFSCCode, M.mempan,
            P.PBV, (p.GBV+p.PBV) as GBV, P.ppoint, (p.gPoint+P.ppoint) as gpoint, P.DirectIncome, p.levelIncome, p.IndirectIncome, P.GoldClubBonus, p.platinumClubBonus, p.diamondClubBonus, p.carFund, p.houseFund, p.overridingBonus,
            p.totalIncome, (pw.TotalIncome-pw.tdsAmount) as NetAmount, pw.tdsAmount, p.tdsrate
            from member_master M, member_payout P, slabrates S, member_payout_weekly pw
            where m.regno=p.regno and M.lvlid=S.levels and p.totalIncome>0 and pw.regno=p.regno and p.payid=pw.payid ";

        if (payid != "")
        {
            st = st + " and p.payid=" + payid + "";
        }
        st = st + " and p.totalincome>0 order by  p.regno ";
        DataTable dt = objDUT.GetDataTable(st);
        foreach (DataRow row in dt.Rows)
        {
            PayoutDeatils Payout = new PayoutDeatils();
            Payout.regno = Convert.ToInt32(row["regno"].ToString());
            Payout.Loginid = row["loginid"].ToString();
            Payout.payid = objDUT.GetScalar("select (cast(payid as varchar)+'->'+cast(convert(date,paydate,103) as varchar))  from payout where payid=" + row["payid"] + "").ToString(); //row["payid"].ToString();
            Payout.fullName = row["Name"].ToString();
            Payout.state = row["oState"].ToString();

            Payout.PAN = row["memPAN"].ToString();
            Payout.Bank = row["coreBank"].ToString();
            Payout.Ac = row["accountNo"].ToString();
            Payout.IFSC = row["IFSCCode"].ToString();


            Payout.PBV = string.Format("{0:f}", row["PBV"]);
            Payout.GBV = string.Format("{0:f}", row["GBV"]);
            Payout.pPoint = string.Format("{0:f}", row["pPoint"]);
            Payout.gPoint = string.Format("{0:f}", row["gPoint"]);
            
            Payout.DirectIncome = string.Format("{0:f}", row["directincome"]);
            Payout.levelincome = string.Format("{0:f}", row["levelincome"]);
            Payout.silverClubIncome = string.Format("{0:f}", row["indirectIncome"]);
            Payout.GoldClubIncome = string.Format("{0:f}", row["goldClubBonus"]);
            Payout.PlatinumClubIncome = string.Format("{0:f}", row["platinumClubBonus"]);
            Payout.diamondClubBonus = string.Format("{0:f}", row["diamondClubBonus"]);
            Payout.diamondOverridingIncome = string.Format("{0:f}", row["overridingBonus"]);
            Payout.carFund = string.Format("{0:f}", row["CarFund"]);
            Payout.houseFund = string.Format("{0:f}", row["HouseFund"]);
            Payout.tds = string.Format("{0:f}", row["tdsAmount"]);
            Payout.ELB = string.Format("{0:f}", row["tdsrate"]);
            Payout.elbamount = string.Format("{0:f}", row["NetAmount"]);
            Payout.totalincome = string.Format("{0:f}", row["totalincome"]);

            Payout.Rank = row["Designame"].ToString();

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
    public List<PayoutDeatils> getPayoutIncomeMemberWise(string Loginid, string payid)
    {
        sdr = null;
        int p = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0)  from payout").ToString());
        p++;
        string st = null;
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();
        //try
        //{
        if (Loginid != "")
        {
            st = @"select mm.loginid +' / '+ mm.MemCode as loginid, fullname=(mm.fname+' '+isnull(mm.lname,'')), totallbvL= isnull(lefttail,0)+lbv, totallbvR= isnull(righttail,0)+Rbv, TDS=(select isnull(sum(debit),0) from member_Account Ac where Ac.transtype='TDS' and Ac.regno=mp.regno and mp.payid=Ac.Payid), 
                HDCHARGE=(select isnull(sum(debit),0) from member_Account Ac where Ac.transtype='handlingcharge' and Ac.regno=mp.regno and mp.payid=Ac.Payid), 
                APVA=isnull(mp.lpv,0), BPVA=isnull(mp.rpv,0), APVR=isnull(mp.lpvr,0), BPVR=isnull(mp.rpvr,0), mp.regno, mp.payid, conflside=isnull(mp.conflside,0), confrside=isnull(mp.confrside,0),paidpv=isnull(mp.paidpv,0), 
                mp.MATCHINGPV, pvincome=isnull(mp.PVIncome,0), directincome=isnull(mp.directincome,0),mp.indirectIncome,
                levelincome=isnull(mp.levelincome,0), totalincome=(isnull(mp.totalincome,0)) 
                from MEMBER_PAYOUT mp, member_master mm where mp.regno=mm.regno and mm.loginid='" + Loginid + "' and mp.payid<" + p + " ";
        }
        if (payid != "")
        {
            st = st + "and mp.payid=" + payid + "";
        }
        st = st + " order by  mp.payid desc ";
        DataTable dt = objDUT.GetDataTable(st);
        foreach (DataRow row in dt.Rows)
        {

            PayoutDeatils Payout = new PayoutDeatils();
            Payout.regno = Convert.ToInt32(row["regno"].ToString());
            Payout.Loginid = row["loginid"].ToString();
            Payout.userid = row["payid"].ToString();
            Payout.payid = objDUT.GetScalar("select (cast(payid as varchar)+'->'+cast(convert(date,paydate,103) as varchar))  from payout where payid=" + row["payid"] + "").ToString(); //row["payid"].ToString();
            //Payout.payid = Convert.ToString(objDUT.GetScalar("select ((cast(payid as varchar)+'->'+cast(paydate as varchar)) as paydate from payout where payid=" + payid + "").ToString()); //row["payid"].ToString();
            Payout.fullName = row["fullname"].ToString();


            Payout.llpv = string.Format("{0:f}", row["APVA"]);
            Payout.rpv = string.Format("{0:f}", row["BPVA"]);
            Payout.APVR = string.Format("{0:f}", row["totallbvL"]);
            Payout.BPVR = string.Format("{0:f}", row["totallbvR"]);
            Payout.conflside = row["conflside"].ToString();
            Payout.confrside = row["confrside"].ToString();
            double cflpv = Convert.ToDouble(objDUT.GetScalar("select ((isnull(sum(lpv),0)+isnull(sum(lpvr),0))-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + row["payid"] + " and regno=" + row["regno"]).ToString());
            double cfrpv = Convert.ToDouble(objDUT.GetScalar("select ((isnull(sum(rpv),0)+isnull(sum(rpvr),0))-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + row["payid"] + " and regno=" + row["regno"]).ToString());
            Payout.CFlpv = string.Format("{0:f}", cflpv);
            Payout.CFRpv = string.Format("{0:f}", cfrpv);

            ///////////2222		 
            double APVA = Convert.ToDouble(row["APVA"]);
            double BPVA = Convert.ToDouble(row["BPVA"]);
            Payout.llpv = string.Format("{0:f}", APVA);
            Payout.rpv = string.Format("{0:f}", BPVA);
            //////////////////////222

            ///////////////2222222
            Payout.APVR = string.Format("{0:f}", (APVA + cflpv));
            Payout.BPVR = string.Format("{0:f}", (BPVA + cfrpv));
            ///////////////2222222

            Payout.paidpv = row["MATCHINGPV"].ToString();
            Payout.PVIncome = string.Format("{0:f}", row["PVIncome"]);
            Payout.DirectIncome = string.Format("{0:f}", row["directincome"]);
            //Payout.CALB = string.Format("{0:f}", row["uplineincome"]);
            Payout.singlelegroyalty = string.Format("{0:f}", row["levelincome"]);
            //Payout.MatrixPoolIncome = string.Format("{0:f}", row["indirectIncome"]);
            Payout.totalincome = string.Format("{0:f}", row["totalincome"]);
            Payout.tds = string.Format("{0:f}", row["TDS"]);
            Payout.processingcharge = string.Format("{0:f}", row["HDCHARGE"]);
            Payout.RepurchaseIncome = string.Format("{0:f}", Convert.ToDecimal(row["totalincome"]) - (Convert.ToDecimal(row["TDS"]) + Convert.ToDecimal(row["HDCHARGE"])));
            Payout.totalincome = string.Format("{0:f}", row["totalincome"]);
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
    public List<PayoutDeatils> getPayoutIncomeMemberWiseRep(string Loginid, string payid)
    {
        sdr = null;
        int p = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0)  from payout").ToString());
        p++;
        string st = null;
        int prevpayid = 0;
        int count = Convert.ToInt32(objDUT.GetScalar("select count(*) from payout where monthlyclosing=(select monthlyclosing-1  from payout where payid=" + payid + ")"));
        if (count > 1)
        {
            prevpayid = 1;
        }
        else
        {
            prevpayid = Convert.ToInt32(objDUT.GetScalar("select payid+1 from payout where monthlyclosing=(select monthlyclosing-1 from payout where payid=" + payid + ")"));
        }
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();
        //try
        //{
        if (Loginid != "")
        {
            st = @"select mm.lvlid,weeklyincome=(isnull(mp.retailbonus,0)+isnull(mp.levelincome,0)+isnull(mp.uplineincome,0)+isnull(mp.directincome,0)+isnull(mp.PVIncome,0)),mp.regno,mp.payid,
                mm.loginid +' / '+ mm.MemCode as loginid,fullname=(mm.fname+' '+isnull(mm.lname,'')),GBVA=isnull(mp.GBVA,0),GBV=isnull(mp.GBV,0),TBV=isnull(mp.GBV,0)-isnull(mp.PBV,0),
                PBV=isnull(mp.PBV,0),APVR=isnull(mp.lpvr,0),BPVR=isnull(mp.rpvr,0),conflside=isnull(mp.conflside,0),confrside=isnull(mp.confrside,0),paidpv=isnull(mp.paidpv,0),
                totalincome=(isnull(mp.totalincome,0)),mp.ACVMNTBONUS,mp.performancebonus,mp.bmoincome,mp.LockCarFund,mp.LockHouseFund,mp.leadershipIncome from MEMBER_PAYOUT mp,member_master mm where mp.regno=mm.regno and mm.loginid='" + Loginid + "' and mp.payid<" + p + " ";
        }
        if (payid != "")
        {
            st = st + "and mp.payid=" + payid + "";
        }
        st = st + " order by  mp.payid desc ";
        DataTable dt = objDUT.GetDataTable(st);
        foreach (DataRow row in dt.Rows)
        {
            PayoutDeatils Payout = new PayoutDeatils();
            Payout.regno = Convert.ToInt32(row["regno"].ToString());
            Payout.Loginid = row["loginid"].ToString();
        
            Payout.payid = objDUT.GetScalar("select (cast(payid as varchar)+'->'+cast(convert(date,paydate,103) as varchar))  from payout where payid=" + row["payid"] + "").ToString(); //row["payid"].ToString();
            //Payout.payid = Convert.ToString(objDUT.GetScalar("select ((cast(payid as varchar)+'->'+cast(paydate as varchar)) as paydate from payout where payid=" + payid + "").ToString()); //row["payid"].ToString();
            Payout.fullName = row["fullname"].ToString();
            //Payout.llpv = string.Format("{0:f}", row["APVA"]);
            //Payout.rpv = string.Format("{0:f}", row["BPVA"]);
            //Payout.APVR = string.Format("{0:f}", row["APVR"]);
            //Payout.BPVR = string.Format("{0:f}", row["BPVR"]);
            Payout.conflside = row["conflside"].ToString();
            Payout.confrside = row["confrside"].ToString();
            double cflpv = Convert.ToDouble(objDUT.GetScalar("select ((isnull(sum(lpv),0)+isnull(sum(lpvr),0))-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + row["payid"] + " and regno=" + row["regno"]).ToString());
            double cfrpv = Convert.ToDouble(objDUT.GetScalar("select ((isnull(sum(rpv),0)+isnull(sum(rpvr),0))-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + row["payid"] + " and regno=" + row["regno"]).ToString());
            Payout.CFlpv = string.Format("{0:f}", cflpv);
            Payout.CFRpv = string.Format("{0:f}", cfrpv);
            //Payout.paidpv = row["MATCHINGPV"].ToString();
            //Payout.PVIncome = string.Format("{0:f}", row["PVIncome"]);
            //Payout.DirectIncome = string.Format("{0:f}", row["directincome"]);
            //Payout.CALB = string.Format("{0:f}", row["uplineincome"]);
            //Payout.pclbincome = string.Format("{0:f}", row["levelincome"]);
            Payout.totalincome = string.Format("{0:f}", row["totalincome"]);
            //Payout.Achvmntbonus = string.Format("{0:f}", row["ACVMNTBONUS"]);
            //Payout.YEPbonus = string.Format("{0:f}", row["performancebonus"]);
            //Payout.RepurchaseIncome = string.Format("{0:f}", row["repurchaseIncome"]);
            //Payout.AGBV = string.Format("{0:f}", objDUT.GetScalar("select sum(gbva) from member_payout where regno=" + row["regno"] + " and payid>=" + prevpayid + " and payid <=" + payid + ""));
            //Payout.WeeklyIncome = string.Format("{0:f}", row["weeklyincome"]);
            Payout.GBV = string.Format("{0:f}", objDUT.GetScalar("select sum(gbv) from member_payout where regno=" + row["regno"] + " and payid>=" + prevpayid + " and payid <=" + payid + ""));
            Payout.TBV = string.Format("{0:f}", objDUT.GetScalar("select sum(isnull(GBV,0)-isnull(PBV,0)) from member_payout where regno=" + row["regno"] + " and payid>=" + prevpayid + " and payid <=" + payid + ""));
            Payout.PBV = string.Format("{0:f}", objDUT.GetScalar("select sum(pbv) from member_payout where regno=" + row["regno"] + " and payid>=" + prevpayid + " and payid <=" + payid + ""));
            //Payout.bmoincome = string.Format("{0:f}", row["bmoincome"]);
            Payout.carFund = string.Format("{0:f}", row["LockCarFund"]);
            Payout.houseFund = string.Format("{0:f}", row["LockHouseFund"]);
            Payout.leadershipincome = string.Format("{0:f}", row["leadershipIncome"]);
            Payout.Rank = objDUT.GetScalar("select designame+' ('+cast(slab as varchar)+'%)' from slabrates where levels=" + Convert.ToInt32(row["lvlid"]) + "").ToString();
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
    public List<PayoutDeatils> memberstatuslist()
    {
        sdr = null;

        string st = null;
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();
        st = @"select m.loginid,fullname=(m.fname+' '+isnull(m.lname,'')),m.mempan,m.mobile,m.emailid,
pancardstatus=( case when (select count(*) from member_kyc where kycpartid=2 and regno=m.regno)>0 then (select statusname from member_kyc  where kycpartid=2 and regno=m.regno) else 'Pending' end),
account_details_status=(case when (select count(*) from member_kyc where kycpartid=5 and regno=m.regno)>0 then (select statusname from member_kyc where kycpartid=5 and regno=m.regno) else 'Pending' end),
identity_status=(case when (select count(*) from member_kyc where kycpartid=4 and regno=m.regno)>0 then (select statusname from member_kyc where kycpartid=4 and regno=m.regno) else 'Pending' end),
Address_status=(case when (select count(*) from member_kyc where kycpartid=3 and regno=m.regno)>0 then (select statusname from member_kyc where kycpartid=3 and regno=m.regno) else 'Pending'end),
kyc_form_status=(case when (select count(*) from member_kyc where kycpartid=1 and regno=m.regno)>0 then (select statusname from member_kyc where kycpartid=1 and regno=m.regno) else 'Pending'end),
Payout_eligible=(select Status from vwpayoutrelease where regno=m.regno)
 from member_master m  where m.regno>2";

        DataTable dt = objDUT.GetDataTable(st);
     
        foreach (DataRow row in dt.Rows)
        {
            PayoutDeatils Payout = new PayoutDeatils();
            Payout.Loginid = row["loginid"].ToString();
            Payout.fullName = row["fullname"].ToString();
            Payout.paidpv = row["mempan"].ToString();
            Payout.payid = row["pancardstatus"].ToString(); // pan card status
            Payout.PCLB = row["account_details_status"].ToString(); // account status
            Payout.pclbincome = row["identity_status"].ToString(); // id proof status
            Payout.PCLBusername = row["Address_status"].ToString(); // Address_status
            Payout.qualifiedSTATUS = row["kyc_form_status"].ToString();//  Kyc form status
            Payout.RLB = row["Payout_eligible"].ToString(); //Payout eligible
            Payout.SLB = row["mobile"].ToString(); // mobile no
            Payout.RLBusername = row["emailid"].ToString(); // email id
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
      public List<string> GetAutoCompletestate(string statename)
      {
          sdr = null;
          List<string> result = new List<string>();
          sdr = objDUT.GetDataReader("select statename,sid from state where sactive=1 and  statename like '%" + statename + "%' ");
          if (sdr.HasRows)
          {
              while (sdr.Read())
              {
                  result.Add(sdr["statename"].ToString());
              }
          }
          else
          {
              result.Add("Invalid State Name");
          }
          sdr.Close();
          sdr.Dispose();
          return result;
      }
      // district bind
      [WebMethod]
      public List<string> GetAutoCompletedistrict(string district, string statename)
      {
          sdr = null;
          List<string> result = new List<string>();
          string sid = objDUT.GetScalar("select sid from state where statename='" + statename + "'").ToString();
          sdr = objDUT.GetDataReader("select top 30 distname,Distid from district where active=1 and sid=" + sid + " and  distname like '%" + district + "%' ");
          if (sdr.HasRows)
          {
              while (sdr.Read())
              {
                  result.Add(sdr["distname"].ToString());
              }
          }
          else
          {
              result.Add("Invalid District Name");
          }
          sdr.Close();
          sdr.Dispose();
          return result;
      }

      [WebMethod]
      public List<string> GetAutoCompleteCity(string city, string district)
      {
          sdr = null;
          List<string> result = new List<string>();
          string districtid = objDUT.GetScalar("select distid from district where distname='" + district + "'").ToString();
          sdr = objDUT.GetDataReader("select top 30 cityname,ctid from city where active=1 and distid=" + districtid + " and  cityname like '%" + city + "%' ");
          if (sdr.HasRows)
          {
              while (sdr.Read())
              {
                  result.Add(sdr["cityname"].ToString());
              }
          }
          else
          {
              result.Add("Invalid City Name");
          }
          sdr.Close();
          sdr.Dispose();
          return result;
      }

      [WebMethod]
      public List<string> GetAutoCompletepincode(string city)
      {
          sdr = null;
          List<string> result = new List<string>();
          string ctid = objDUT.GetScalar("select ctid from city where cityname='" + city + "'").ToString();
          sdr = objDUT.GetDataReader("select pincode from city where active=1 and ctid=" + ctid + " ");
          if (sdr.HasRows)
          {
              while (sdr.Read())
              {     
                  result.Add(sdr["pincode"].ToString());
              }
          }
          else
          {
              result.Add("Invalid Pin Code");
          }
          sdr.Close();
          sdr.Dispose();
          return result;
      }

      [WebMethod]
      public List<branchinfo> updatepancard(string pancard)
      {                                                 
          List<branchinfo> CityList = new List<branchinfo>();
          try
          {                      
              int pancardcount = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_kyc where kycpartid=2 and docuniqueno='" + pancard + "'"));
              if (pancardcount > 0)
              {
                  sdr = objDUT.GetDataReader("select isnull(replace(docImage,'~','..'),'../img/noimage.jpg') as docImage , maximum=isnull((select maximum from multiple_pancard where pancard='" + pancard + "'),0), used=isnull((select used from multiple_pancard where pancard='" + pancard + "'),0) from member_kyc where kycpartid=2 and docuniqueno='" + pancard + "' ");

                  while (sdr.Read())
                  {
                      branchinfo dist = new branchinfo();

                      dist.bankID = Convert.ToInt32(sdr["maximum"].ToString());
                      dist.bank_id = Convert.ToInt32(sdr["used"].ToString());
                      dist.bankname = sdr["docImage"].ToString();
                      // dist.CID = Convert.ToInt32(sdr["CID"].ToString());



                      CityList.Add(dist);
                  }
              }



          }
          catch (Exception ex)
          {
          }
          return CityList;
      }
      // payout business


      [WebMethod]
      public List<PayoutDeatils> getpayoutbusiness(int payid, int pbusniess, string pgs, string pgscond, string desig)
      {
          sdr = null;

          string st = null;
          List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();
          if (pgscond == "=<")
              pgscond = "<=";
          if (pgscond == "=>")
              pgscond = ">=";

          if (payid > 0 && pbusniess == 1)
          {
              // all

              st = "select * from vw_BusinessReportPayoutWise where payid='" + payid + "' and regno>2";

          }
          else if (payid > 0 && pbusniess == 2)
          {
              // with purchasing
              st = "select * from vw_BusinessReportPayoutWise where payid='" + payid + "' and pv>0 and regno>2";

          }
          else
          {
              // nopurasching
              st = "select * from vw_BusinessReportPayoutWise where payid='" + payid + "' and pv=0 and regno>2";
          }

          if (pgs != "" && pgscond != "0")
          {
              st = st + " and  pgsv " + pgscond + " " + pgs + "";
          }

          if (desig != "0" && desig != "-1")
          {
              st = st + " and LVLID=   " + desig + "";
          }

          DataTable dt = objDUT.GetDataTable(st);
          foreach (DataRow row in dt.Rows)
          {
              PayoutDeatils Payout = new PayoutDeatils();
              Payout.regno = Convert.ToInt32(row["regno"].ToString());
              Payout.Loginid = row["loginid"].ToString();
              // loginid,name, ocity, ostate,spusername,spname,totalamount,pv,ps,tgs,pgs,cgs,qd,qdline,totaincome,mobile
              Payout.fullName = row["name"].ToString();
              Payout.ELB = row["rank"].ToString();
              Payout.qualifiedSTATUS = row["spusername"].ToString(); // spusername
              Payout.qualifiedDLeg = row["spname"].ToString(); // spname
              //Payout.chairmanGFPoint = row["ostate"].ToString(); //ostate
              //Payout.Yepbrate = row["ocity"].ToString(); // ocity
              Payout.Mobile = row["mobile"].ToString(); // mobile
              Payout.singleLegIncome = string.Format("{0:f}", row["totalamount"]); // totalamount
              Payout.llpv = string.Format("{0:f}", row["PS"]);
              Payout.PVIncome = string.Format("{0:f}", row["PGS"]);
              Payout.lpv = string.Format("{0:f}", row["TGS"]);
              Payout.CALB = string.Format("{0:f}", row["CGS"]);
              Payout.netpayble = row["qd"].ToString();
              //Payout.travelBonus = string.Format("{0:0}", row["qdline"]);
              Payout.totalincome = string.Format("{0:f}", row["totaincome"]); 

              PayoutList.Add(Payout);
          }

          return PayoutList;
      }





      [WebMethod]
      public List<PayoutSummaryMIS> getPayoutSummaryMIS12(string payoutno)
      {

          List<PayoutSummaryMIS> PayoutSummaryMIS2 = new List<PayoutSummaryMIS>();

          //try
          //{

          SqlParameter[] param = new SqlParameter[1];
          param[0] = new SqlParameter("@payoutno", SqlDbType.Int);
          param[0].Value = payoutno;

          DataTable dt = objDUT.GetDataTableSP(param, "sp_GetMisPayoutReport");
          foreach (DataRow row in dt.Rows)
          {
              PayoutSummaryMIS Payout_Summary = new PayoutSummaryMIS();
              //-------------c/f

              Payout_Summary.activecf = row["beforkyc"].ToString();
              Payout_Summary.blockcf = row["payoutnokyc"].ToString();
              Payout_Summary.unverifiedcf = row["totalkyc"].ToString();
              Payout_Summary.VirtualLinkedcf = row["befordist"].ToString();
              Payout_Summary.Totalcf = row["payoutnodist"].ToString();
              Payout_Summary.activenew = row["totaldist"].ToString();
              Payout_Summary.blocknew = row["beforblock"].ToString();
              Payout_Summary.unverifiednew = row["payoutblock"].ToString();
              Payout_Summary.VirtualLinkednew = row["totalblock"].ToString();
              ///---------------------
              Payout_Summary.Totalnew = string.Format("{0:f}",row["ABV_C"]).ToString();
              Payout_Summary.activet =string.Format("{0:f}", row["payoutnoamt"]).ToString();
              Payout_Summary.blockT = string.Format("{0:f}", row["totalamt"]).ToString();
              Payout_Summary.unverifiedT =string.Format("{0:f}",  row["RBV_C"]).ToString();
              Payout_Summary.VirtualLinkedT = string.Format("{0:f}", row["payoutnoBV"]).ToString();
              Payout_Summary.TotalT = string.Format("{0:f}", row["totalBV"]).ToString();
              //--------------------
              ///---------------------
              Payout_Summary.ABV_P = string.Format("{0:f}", row["ABV_P"]).ToString();
              Payout_Summary.RBV_P = string.Format("{0:f}", row["RBV_P"]).ToString();
              Payout_Summary.ABV_C = string.Format("{0:f}", row["ABV_C"]).ToString();
              Payout_Summary.RBV_C = string.Format("{0:f}", row["RBV_C"]).ToString();
              Payout_Summary.activationtotal = string.Format("{0:f}", row["activationtotal"]).ToString();
              Payout_Summary.repurchasetotal = string.Format("{0:f}", row["repurchasetotal"]).ToString();
              //--------------------
              Payout_Summary.withstarCf = string.Format("{0:f}", row["lastpayoutdistbv"]).ToString();
              Payout_Summary.withOUTstarCf = string.Format("{0:f}", row["payoutnodistbv"]).ToString();
              Payout_Summary.Totalpromotercf = string.Format("{0:f}", row["totaldistbv"]).ToString();

              Payout_Summary.withstarNew = string.Format("{0:f}", row["lastpayoutdist"]).ToString();
              Payout_Summary.withOUTstarNew = string.Format("{0:f}", row["payoutdist"]).ToString();
              Payout_Summary.TotalpromoterNew = string.Format("{0:f}", row["totdist"]).ToString();

              Payout_Summary.withstarT = string.Format("{0:f}", row["lastpayoutsaved"]).ToString();
              Payout_Summary.withOUTstarT = string.Format("{0:f}", row["payoutnosaved"]).ToString();
              Payout_Summary.TotalpromoterT = string.Format("{0:f}", row["totalsaved"]).ToString();
              //------------------
              Payout_Summary.savedactiavtionbuffer_p = string.Format("{0:f}", row["savedactiavtionbuffer_p"]).ToString();
              Payout_Summary.savedactiavtionbuffer_C = string.Format("{0:f}", row["savedactiavtionbuffer_C"]).ToString();
              Payout_Summary.Savedactivationbuffertotal = string.Format("{0:f}", row["Savedactivationbuffertotal"]).ToString();
              //------------------
              Payout_Summary.MonthlyRep_P = string.Format("{0:f}", row["MonthlyRep_P"]).ToString();
              Payout_Summary.Monthlyrep_c = string.Format("{0:f}", row["Monthlyrep_c"]).ToString();
              //
              Payout_Summary.Monthlyrep_total = string.Format("{0:f}", row["Monthlyrep_total"]).ToString();
              //----------------------
              Payout_Summary.starbywishcf = string.Format("{0:f}", row["fundFOB"]).ToString();
              Payout_Summary.staroncreditcf = string.Format("{0:f}", row["pointFOB"]).ToString();
              Payout_Summary.starautocf = string.Format("{0:f}", row["achieverFOB"]).ToString();
              Payout_Summary.Maturestarcf = string.Format("{0:f}", row["rateFOB"]).ToString();
              Payout_Summary.starbywishnew = string.Format("{0:f}", row["AmountFOB"]).ToString();
              Payout_Summary.staroncreditnew = row["SavedFOB"].ToString();
              Payout_Summary.starautonew = string.Format("{0:f}", row["statusFOB"]).ToString();

              Payout_Summary.maturedstarnew = string.Format("{0:f}", row["fundAPB"]).ToString();
              Payout_Summary.starbywishT = string.Format("{0:f}", row["pointAPB"]).ToString();
              Payout_Summary.staroncreditT = string.Format("{0:f}", row["AchieverAPB"]).ToString();
              Payout_Summary.starautoT = string.Format("{0:f}", row["RateAPB"]).ToString();
              Payout_Summary.maturedstarT = string.Format("{0:f}", row["AmountAPB"]).ToString();
              Payout_Summary.Activemerchantcf = string.Format("{0:f}", row["savedAPB"]).ToString();
              Payout_Summary.UConfirmCF = string.Format("{0:f}", row["statusAPB"]).ToString();
              //-----------------------

              Payout_Summary.blockmercahntcf = string.Format("{0:f}", row["fundDAB"]).ToString();
              Payout_Summary.totalmerchantcf = string.Format("{0:f}", row["pointDAB"]).ToString();
              Payout_Summary.Activemerchantnew = string.Format("{0:f}", row["achieverDAB"]).ToString();
              Payout_Summary.UConfirmew = string.Format("{0:f}", row["rateDAB"]).ToString();
              Payout_Summary.blockmercahntnew = string.Format("{0:f}", row["AmountDAB"]).ToString();
              Payout_Summary.totalmerchantnew = string.Format("{0:f}", row["SavedDAB"]).ToString();
              Payout_Summary.ActivemerchantT = string.Format("{0:f}", row["statusDAB"]).ToString();
              //-------------------
              Payout_Summary.UConfirT = string.Format("{0:f}", row["fundDB"]).ToString();
              Payout_Summary.blockmercahntT = string.Format("{0:f}", row["pointDB"]).ToString();
              Payout_Summary.totalmerchantT = string.Format("{0:f}", row["AchieverDB"]).ToString();
              Payout_Summary.reactivecf = string.Format("{0:f}", row["RateDB"]).ToString();
              Payout_Summary.reactivenew = string.Format("{0:f}", row["AmountDB"]).ToString();
              Payout_Summary.reactivet = string.Format("{0:f}", row["SavedDB"]).ToString();
              Payout_Summary.Ideacf = string.Format("{0:f}", row["statusDB"]).ToString();
              //--------
              Payout_Summary.Loyaltycf = string.Format("{0:f}", row["lastpayouttds10"]).ToString();
              Payout_Summary.Totalbuscf = string.Format("{0:f}", row["payoutnotds10"]).ToString();
              Payout_Summary.Cashcf = string.Format("{0:f}", row["totaltds10"]).ToString();
              Payout_Summary.LRPcf = string.Format("{0:f}", row["lastpayouttds20"]).ToString();
              Payout_Summary.Monthlycf = string.Format("{0:f}", row["payoutnotds20"]).ToString();
              Payout_Summary.Margincf = string.Format("{0:f}", row["totaltds20"]).ToString();
              //-------------
              Payout_Summary.Companycf = string.Format("{0:f}", row["lastpayoutHC50"]).ToString();
              Payout_Summary.Ideanew = string.Format("{0:f}", row["payoutnnoHC50"]).ToString();
              Payout_Summary.Loyaltynew = string.Format("{0:f}", row["totalHC50"]).ToString();
              Payout_Summary.Totalbusnew = string.Format("{0:f}", row["lastpayoutHC100"]).ToString();
              Payout_Summary.Cashnew = string.Format("{0:f}", row["payoutnnoHC100"]).ToString();
              Payout_Summary.LRPnew = string.Format("{0:f}", row["totalHC100"]).ToString();
              //-----------
              Payout_Summary.Monthlynew = string.Format("{0:f}", row["lastpayoutALA"]).ToString();
              Payout_Summary.Marginnew = string.Format("{0:f}", row["payoutnoALA"]).ToString();
              Payout_Summary.Companynew = row["totalALA"].ToString();
              //--------------------
              Payout_Summary.Ideat = string.Format("{0:f}", row["lastpayoutlocked"]).ToString();
              Payout_Summary.Loyaltyt = string.Format("{0:f}", row["payoutnolocked"]).ToString();
              Payout_Summary.Totalt = string.Format("{0:f}", row["totallocked"]).ToString();
              Payout_Summary.Casht = string.Format("{0:f}", row["lastpayoutunlocked"]).ToString();
              Payout_Summary.LRPt = string.Format("{0:f}", row["payoutnounlocked"]).ToString();
              Payout_Summary.Monthlyt = string.Format("{0:f}", row["totalunlocked"]).ToString();

              // new fund 

              Payout_Summary.fundship = string.Format("{0:f}", row["fundship"]).ToString();
              Payout_Summary.pointship = string.Format("{0:f}", row["pointship"]).ToString();
              Payout_Summary.Achievership = string.Format("{0:f}", row["Achievership"]).ToString();

              Payout_Summary.h_fund = string.Format("{0:f}", row["housefunds"]).ToString();
              Payout_Summary.h_funda = string.Format("{0:f}", row["houseacheivers"]).ToString();
              Payout_Summary.h_fundamount = string.Format("{0:f}", row["houseincomes"]).ToString();
              Payout_Summary.h_fundsaved = string.Format("{0:f}", row["savehousefunds"]).ToString();

              Payout_Summary.c_fund = string.Format("{0:f}", row["carfunds"]).ToString();
              Payout_Summary.c_funda = string.Format("{0:f}", row["carfundacheiverss"]).ToString();
              Payout_Summary.c_fundamount = string.Format("{0:f}", row["carfundamounts"]).ToString();
              Payout_Summary.c_fundsaved = string.Format("{0:f}", row["savecarfunds"]).ToString();


              Payout_Summary.t_fund = string.Format("{0:f}", row["tourfunds"]).ToString();
              Payout_Summary.t_funda = string.Format("{0:f}", row["tfundacheivers"]).ToString();
              Payout_Summary.t_fundamount = string.Format("{0:f}", row["tfundamount"]).ToString();
              Payout_Summary.t_fundsaved = string.Format("{0:f}", row["tfundsaved"]).ToString();


              Payout_Summary.r_fund = string.Format("{0:f}", row["royfund"]).ToString();
              Payout_Summary.r_funda = string.Format("{0:f}", row["royfundacheivers"]).ToString();
              Payout_Summary.r_fundamount = string.Format("{0:f}", row["royfundamount"]).ToString();
              Payout_Summary.r_fundsaved = string.Format("{0:f}", row["royfundsave"]).ToString();


              Payout_Summary.Rateship = string.Format("{0:f}", row["Rateship"]).ToString();
              Payout_Summary.Amountship = string.Format("{0:f}", row["Amountship"]).ToString();
              Payout_Summary.Savedship = string.Format("{0:f}", row["Savedship"]).ToString();
              Payout_Summary.statusship = string.Format("{0:f}", row["statusship"]).ToString();
              // travel fund 
              Payout_Summary.fundTravel = string.Format("{0:f}", row["fundTravel"]).ToString();
              Payout_Summary.pointTravel = string.Format("{0:f}", row["pointTravel"]).ToString();
              Payout_Summary.AchieverTravel = string.Format("{0:f}", row["AchieverTravel"]).ToString();
              Payout_Summary.RateTravel = string.Format("{0:f}", row["RateTravel"]).ToString();
              Payout_Summary.AmountTravel = string.Format("{0:f}", row["AmountTravel"]).ToString();
              Payout_Summary.SavedTravel = string.Format("{0:f}", row["SavedTravel"]).ToString();
              Payout_Summary.statusTravel = string.Format("{0:f}", row["statusTravel"]).ToString();
              // YEP Fund 
              Payout_Summary.fundYEP = string.Format("{0:f}", row["fundYEP"]).ToString();
              Payout_Summary.pointYEP = string.Format("{0:f}", row["pointYEP"]).ToString();
              Payout_Summary.AchieverYEP = string.Format("{0:f}", row["AchieverYEP"]).ToString();
              Payout_Summary.RateYEP = string.Format("{0:f}", row["RateYEP"]).ToString();
              Payout_Summary.AmountYEP = string.Format("{0:f}", row["AmountYEP"]).ToString();
              Payout_Summary.SavedYEP = string.Format("{0:f}", row["SavedYEP"]).ToString();
              Payout_Summary.statusYEP = string.Format("{0:f}", row["statusYEP"]).ToString();
              // Car Fund 
              Payout_Summary.fundCar = string.Format("{0:f}", row["fundCar"]).ToString();
              Payout_Summary.pointCar = string.Format("{0:f}", row["pointCar"]).ToString();
              Payout_Summary.AchieverCar = string.Format("{0:f}", row["AchieverCar"]).ToString();
              Payout_Summary.RateCar = string.Format("{0:f}", row["RateCar"]).ToString();
              Payout_Summary.AmountCar = string.Format("{0:f}", row["AmountCar"]).ToString();
              Payout_Summary.SavedCar = string.Format("{0:f}", row["SavedCar"]).ToString();
              Payout_Summary.statusCar = string.Format("{0:f}", row["statusCar"]).ToString();

              // House Fund 
              Payout_Summary.fundHouse = string.Format("{0:f}", row["fundHouse"]).ToString();
              Payout_Summary.pointHouse = string.Format("{0:f}", row["pointHouse"]).ToString();
              Payout_Summary.AchieverHouse = string.Format("{0:f}", row["AchieverHouse"]).ToString();
              Payout_Summary.RateHouse = string.Format("{0:f}", row["RateHouse"]).ToString();
              Payout_Summary.AmountHouse = string.Format("{0:f}", row["AmountHouse"]).ToString();
              Payout_Summary.SavedHouse = string.Format("{0:f}", row["SavedHouse"]).ToString();
              Payout_Summary.statusHouse = string.Format("{0:f}", row["statusHouse"]).ToString();
              // CGRC 
              Payout_Summary.fundCGRC = string.Format("{0:f}", row["fundCGRC"]).ToString();
              Payout_Summary.pointCGRC = string.Format("{0:f}", row["pointCGRC"]).ToString();
              Payout_Summary.AchieverCGRC = string.Format("{0:f}", row["AchieverCGRC"]).ToString();
              Payout_Summary.RateCGRC = string.Format("{0:f}", row["RateCGRC"]).ToString();
              Payout_Summary.AmountCGRC = string.Format("{0:f}", row["AmountCGRC"]).ToString();
              Payout_Summary.SavedCGRC = string.Format("{0:f}", row["SavedCGRC"]).ToString();
              Payout_Summary.statusCGRC = string.Format("{0:f}", row["statusCGRC"]).ToString();
              // Designation count
              // declare @  int, @  int, @Executive  int, @  int, @  int, @  int, @  int, @  int, @  int
              //declare @  int, @  int, @  int, @  int, @  int

              Payout_Summary.Member = row["Member"].ToString();
              Payout_Summary.Consultant = row["Consultant"].ToString();
              Payout_Summary.Executive = row["Executive"].ToString();
              Payout_Summary.SrExecutive = row["SrExecutive"].ToString();
              Payout_Summary.Manager = row["Manager"].ToString();
              Payout_Summary.AsstDirector = row["AsstDirector"].ToString();
              Payout_Summary.Director = row["Director"].ToString();
              Payout_Summary.SaphireDirector = row["SaphireDirector"].ToString();
              Payout_Summary.RubyDirector = row["RubyDirector"].ToString();
              Payout_Summary.EmeraldDirector = row["EmeraldDirector"].ToString();
              Payout_Summary.DiamondDirector = row["DiamondDirector"].ToString();
              Payout_Summary.CrownDirector = row["CrownDirector"].ToString();
              Payout_Summary.SrCrown = row["SrCrown"].ToString();
              Payout_Summary.PresidentialCrown = row["PresidentialCrown"].ToString();
              Payout_Summary.WAB_C = string.Format("{0:f}", (Convert.ToDecimal(row["payoutnodistbv"].ToString()) + Convert.ToDecimal(row["payoutdist"].ToString()) + Convert.ToDecimal(row["payoutnosaved"].ToString()))).ToString();
              Payout_Summary.WAB_P = string.Format("{0:f}", (Convert.ToDecimal(row["lastpayoutdistbv"].ToString()) + Convert.ToDecimal(row["lastpayoutsaved"].ToString()) + Convert.ToDecimal(row["lastpayoutdist"].ToString()))).ToString();
              Payout_Summary.WAB_T = string.Format("{0:f}", (Convert.ToDecimal(Payout_Summary.Totalpromotercf) + Convert.ToDecimal(Payout_Summary.TotalpromoterNew) + Convert.ToDecimal(Payout_Summary.TotalpromoterT))).ToString();
              Payout_Summary.ABV_binary = row["ABV_binary"].ToString();
              Payout_Summary.binaryIncome = row["binaryIncome"].ToString();


            PayoutSummaryMIS2.Add(Payout_Summary);
          }

          return PayoutSummaryMIS2;
      }
      [WebMethod]
      public List<TDS> Get_tdsReports(string username, int payid)
      {
          string regno1 = objUT.GetRegNo(username).ToString();

          List<TDS> TDS_details = new List<TDS>();
          SqlParameter[] param = new SqlParameter[2];
          param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 50);
          param[0].Value = regno1;
          param[1] = new SqlParameter("@payid", SqlDbType.Int);
          param[1].Value = payid;
          sdr = objDUT.GetDataReaderSP(param, "Sp_GetTDSreport");
          while (sdr.Read())
          {
              TDS TDS_Report = new TDS();
              TDS_Report.Payid = sdr.GetInt32(0);
              TDS_Report.transdate = sdr.GetString(1);
              TDS_Report.total = sdr.GetDecimal(2);
              TDS_Report.tds = Convert.ToDecimal(sdr.GetDecimal(3));
              TDS_Report.tdsRate = Convert.ToDouble(sdr.GetDecimal(4));
              TDS_details.Add(TDS_Report);
          }
          return TDS_details;
      }
}
