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
/// Summary description for KYCPartStatus
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
[System.Web.Script.Services.ScriptService]
public class KYCPartStatus : System.Web.Services.WebService
{
    DataUtility objDUT = new DataUtility();

    Utility objUT = new Utility();
    SqlDataReader sdr;
    SMS sms = new SMS();
    public KYCPartStatus()
    {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }
    protected DateTime gDate(string d)
    {
        string[] s = d.Split('/');
        DateTime dd = Convert.ToDateTime(s[1] + "/" + s[0] + "/" + s[2]);
        return dd;
    }
    [WebMethod]
    public List<Payout> GetKYCPart()
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select partname,partid from KYC_Part_Master where isactive=1 order by partid";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["partname"].ToString();
                Payout.payid = Convert.ToInt32(sdr["partid"].ToString());
                PayoutList.Add(Payout);
            }
            sdr.Dispose();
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
    public List<Payout> GetKYCStatus()
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select Statusname,DSID from document_status where active=1 order by DSID";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["Statusname"].ToString();
                Payout.payid = Convert.ToInt32(sdr["DSID"].ToString());
                PayoutList.Add(Payout);
            }
            sdr.Dispose();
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
    public List<Payout> GetKYCStatus1()
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select Statusname,DSID from document_status where active=1 and dsid in(1,2) order by DSID";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["Statusname"].ToString();
                Payout.payid = Convert.ToInt32(sdr["DSID"].ToString());
                PayoutList.Add(Payout);
            }
            sdr.Dispose();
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
    public List<ListVoucher> ListOfmember(string kycpartid, string kycstatusid, string loginid, string fromdate, string todate, string incentive, string confirmmember)
    {
        if(kycpartid=="-- Select ---")
        {
            kycpartid="0";
        }
        if(kycstatusid=="-- Select ---")
        {
            kycstatusid = "0";
        }
        List<ListVoucher> EvoucherList = new List<ListVoucher>();
        sdr = null;
        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@kyctype", SqlDbType.Int, 4);
        param[0].Value = Convert.ToInt32(kycpartid);
        param[1] = new SqlParameter("@status", SqlDbType.Int, 4);
        param[1].Value = Convert.ToInt32(kycstatusid);
        param[2] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[2].Value = loginid;
        param[3] = new SqlParameter("@fromdate", SqlDbType.VarChar, 50);
        param[3].Value = gDate(fromdate);
        param[4] = new SqlParameter("@todate", SqlDbType.VarChar, 50);
        param[4].Value = gDate(todate);
        param[5] = new SqlParameter("@confirmMember", SqlDbType.Int, 4);
        param[5].Value = Convert.ToInt32(confirmmember);
        param[6] = new SqlParameter("@incentiveReleased", SqlDbType.Int, 4);
        param[6].Value = Convert.ToInt32(incentive);
        sdr = objDUT.GetDataReaderSP(param, "sp_memberKYCstatus");
        while (sdr.Read())
        {
            ListVoucher listv = new ListVoucher();
            listv.epinNumber = sdr["regno"].ToString();
            listv.epincode = sdr["kycpartid"].ToString();
            listv.kitType = sdr["kycpart"].ToString();
            listv.SoldTo = sdr["name"].ToString();
           
            listv.SName = sdr["loginid"].ToString();
            listv.kitCode = sdr["cstatus"].ToString();
            listv.LinkTo = sdr["statusid"].ToString();
          
            EvoucherList.Add(listv);
        }
        sdr.Close();
        sdr.Dispose();
        return EvoucherList;
    }

}
