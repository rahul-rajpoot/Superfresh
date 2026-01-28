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
/// Summary description for getdatatdsreport
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
[System.Web.Script.Services.ScriptService]
public class getdatatdsreport : System.Web.Services.WebService {


    DataUtility objDUT = new DataUtility();

    Utility objUT = new Utility();
    SqlDataReader sdr;
   
    public getdatatdsreport () {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

    [WebMethod]
    public List<Tdsparameter> Getfinencialdate(string regno)
    {
        
        string strquery = "";
        DataTable dt;
        string[] fromdates, todates;
        List<Tdsparameter> Requestlist = new List<Tdsparameter>();
        try
        {

          // int fpayid = Convert.ToInt32(objDUT.GetScalar("select top 1 startpayid from financial_year where isactive=1 order by fyid desc"));


            int check = Convert.ToInt32(objDUT.GetScalar("select count(tdsid) from tdssummary"));


            if (check == 0)
            {



                dt = objDUT.GetDataTable("select payto from  payout where payid='1'");
                foreach (DataRow row in dt.Rows)
                {

                    Tdsparameter tdslist = new Tdsparameter();

                    fromdates = row["payto"].ToString().Split('/');
                    todates = fromdates[2].Split(' ');
                    tdslist.Paydate = fromdates[1] + "/" + fromdates[0] + "/" + todates[0];


                    Requestlist.Add(tdslist);
                }
            }
            else
            { 
             dt = objDUT.GetDataTable("select  TODATE   from tdssummary ORDER BY TDSID DESC");
                foreach (DataRow row in dt.Rows)
                {

                    Tdsparameter tdslist = new Tdsparameter();

                    fromdates = row["TODATE"].ToString().Split('/');
                    todates = fromdates[2].Split(' ');
                    tdslist.Paydate = fromdates[1] + "/" + fromdates[0] + "/" + todates[0];


                    Requestlist.Add(tdslist);
                }
            }
            
             
        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }


    [WebMethod]
    public List<Tdsparameter> Gettdsreport(string regno, string type, string payid, string fromdat, string todate)
    {
        string strquery = "";
        DataTable dt;
        string[] fromdates, todates;
        List<Tdsparameter> Requestlist = new List<Tdsparameter>();
        try
        {
            if (regno == "")
            {
                regno = "0";
            }
            if (payid == "-1")
            {
                payid = "0";
            }
            if (fromdat == "")
            {
                fromdat = " ";
                todate = "";
            }
            if (fromdat != "" && todate != "")
            {
                fromdates = fromdat.Split('/');
                todates = todate.Split('/');
                fromdat = fromdates[1] + "-" + fromdates[0] + "-" + fromdates[2];
                todate = todates[1] + "-" + todates[0] + "-" + todates[2];

            }

            //int check = Convert.ToInt32(objDUT.GetScalar("select count(tdsid) from tdssummary where FROMDATE>='" + fromdat + "' and todate<='" + todate + "' "));
            //if (check > 0)
            //{
                if (fromdat != "" && todate != "")
                {
                    strquery = "select mm.loginid, mm.mempan, count(mm.mempan)as noofmem ,sum(mp.totalincome) as totalincome, sum( ma.debit)  as dts  ,ma.tdsrate from member_master mm inner join  member_payout mp on mm.regno=mp.regno inner join payout p on mp.payid=p.payid inner join  member_account ma on mm.regno=ma.regno  where (mm.mempan<>'' or mm.mempan !=null) and ma.transtype='TDS' and ma.trstatus=1  ";

                    strquery += "and p.paydate>='" + fromdat + "' and p.paydate<='" + todate + "' and ma.transdate>='" + fromdat + "' and ma.transdate<='" + todate + "'";
                    strquery += " group by  mm.mempan,ma.tdsrate,mm.loginid";
                    dt = objDUT.GetDataTable(strquery);
                    foreach (DataRow row in dt.Rows)
                    {

                        Tdsparameter tdslist = new Tdsparameter();
                        tdslist.panno = row["mempan"].ToString();
                        tdslist.Username = row["loginid"].ToString();
                        tdslist.totalamount = row["totalincome"].ToString();
                        tdslist.totaltds = string.Format("{0:f}", row["dts"]);
                        tdslist.tdsrate = string.Format("{0:f}", row["tdsrate"]);
                        tdslist.noofpan = row["noofmem"].ToString();
                        Requestlist.Add(tdslist);
                    }
                }
            //}
            else
            { 
            
            
            }
           
           
        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }


    [WebMethod]
    public List<Tdsparameter> GettdsSummaryreport(string regno, string type, string payid, string fromdat, string todate)
    {
        string strquery = "";
        DataTable dt;
        string[] fromdates, todates;
        List<Tdsparameter> Requestlist = new List<Tdsparameter>();
        try
        {
            if (regno == "")
            {
                regno = "0";
            }
            if (payid == "-1")
            {
                payid = "0";
            }
            if (fromdat == "")
            {
                fromdat = " ";
                todate = "";
            }
            if (fromdat != "" && todate != "")
            {
                fromdates = fromdat.Split('/');
                todates = todate.Split('/');
                fromdat = fromdates[1] + "-" + fromdates[0] + "-" + fromdates[2];
                todate = todates[1] + "-" + todates[0] + "-" + todates[2];

            }

            //int check = Convert.ToInt32(objDUT.GetScalar("select count(tdsid) from tdssummary where FROMDATE>='" + fromdat + "' and todate<='" + todate + "' "));
            //if (check > 0)
            //{
            strquery = "select tds.mempan,tds.totalamount,tds.tdsrate,tds.nomofmem,tds.tdsamount,ts.createdate,ts.tdsfilerefno,ts.tdsfiledate from tdssummary_details tds inner join  tdssummary ts on tds.tdsid=ts.tdsid where  tds.mempan<>''  ";

            if (fromdat != "" && todate != "" )
            {
              strquery += "   and  ts.createdate>='" + fromdat + "' and ts.createdate<='" + todate + "'";
            }

             if (regno!="0" )
            {
              strquery += "    and tds.tdsid<='" + regno + "'";
            }
              strquery += "  order by tds.tdsid";
                dt = objDUT.GetDataTable(strquery);
                foreach (DataRow row in dt.Rows)
                {

                    Tdsparameter tdslist = new Tdsparameter();
                    tdslist.panno = row["mempan"].ToString();
                    tdslist.totalamount = row["totalamount"].ToString();
                    tdslist.totaltds = string.Format("{0:f}", row["tdsamount"]);
                    tdslist.tdsrate = string.Format("{0:f}", row["tdsrate"]);
                    tdslist.noofpan = row["nomofmem"].ToString();
                    tdslist.tdsfinerate = row["tdsfilerefno"].ToString();
                    tdslist.Gendate = Convert.ToDateTime(row["createdate"]).ToString("dd/MM/yyyy");
                    if (row["tdsfiledate"] != DBNull.Value)
                    {
                        tdslist.Paydate = Convert.ToDateTime(row["tdsfiledate"]).ToString("dd/MM/yyyy");
                    }
                    else {
                        tdslist.Paydate = "";
                    }
                    Requestlist.Add(tdslist);
                }
            
            //}
            


        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }

    [WebMethod]
    public List<Tdsparameter> GettdsPayreport(string regno, string type, string payid, string fromdat, string todate)
    {
        string strquery = "";
        DataTable dt;
        string[] fromdates, todates;
        List<Tdsparameter> Requestlist = new List<Tdsparameter>();
        try
        {
            if (regno == "")
            {
                regno = "0";
            }
            if (payid == "-1")
            {
                payid = "0";
            }
            if (fromdat == "")
            {
                fromdat = " ";
                todate = "";
            }
            if (fromdat != "" && todate != "")
            {
                fromdates = fromdat.Split('/');
                todates = todate.Split('/');
                fromdat = fromdates[1] + "-" + fromdates[0] + "-" + fromdates[2];
                todate = todates[1] + "-" + todates[0] + "-" + todates[2];

            }

            //int check = Convert.ToInt32(objDUT.GetScalar("select count(tdsid) from tdssummary where FROMDATE>='" + fromdat + "' and todate<='" + todate + "' "));
            //if (check > 0)
            //{
            //if (fromdat != "" && todate != "")
            //{
            strquery = " select tdsid,createdate,fromdate,todate,totalaccmamount,totaltdspay,tdsfilerefno,  tdsfiledate  ,noofmem from  tdssummary ";

            if (Convert.ToInt32( regno )> 0)
            { 
            
                strquery +="  where tdsid='"+regno+"'";
            }
                
                dt = objDUT.GetDataTable(strquery);
                foreach (DataRow row in dt.Rows)
                {

                    Tdsparameter tdslist = new Tdsparameter();
                    tdslist.panno = row["tdsid"].ToString();
                    tdslist.totalamount = string.Format("{0:f}", row["totalaccmamount"]);
                    tdslist.totaltds = string.Format("{0:f}", row["totaltdspay"]);
                   
                    tdslist.noofpan =  row["noofmem"].ToString();
                    tdslist.Gendate = Convert.ToDateTime( row["createdate"]).ToString("dd/MM/yyyy");
                    tdslist.Fromdate = Convert.ToDateTime(row["fromdate"]).ToString("dd/MM/yyyy");
                    tdslist.Todate = Convert.ToDateTime(row["todate"]).ToString("dd/MM/yyyy");
                    tdslist.tdsfinerate = row["tdsfilerefno"].ToString();
                    if (row["tdsfiledate"] == DBNull.Value)
                    {
                        tdslist.Paydate = "";
                    }
                    else
                    {
                        tdslist.Paydate = Convert.ToDateTime(row["tdsfiledate"]).ToString("dd/MM/yyyy");
                    }
                    Requestlist.Add(tdslist);
                }
            //}
            ////}
            //else
            //{


            //}


        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }


    [WebMethod]
    public int inserttds(string tdsdid, string type, string payid, string fromdat, string todate)
    {
        int returnValue = 0;
        string[] fromdates, todates;
        fromdates = fromdat.Split('/');
        todates = todate.Split('/');
        fromdat = fromdates[1] + "-" + fromdates[0] + "-" + fromdates[2];
        todate = todates[1] + "-" + todates[0] + "-" + todates[2];

        try
        {
            SqlParameter[] p = new SqlParameter[4];
            p[0] = new SqlParameter("@tdsdid", SqlDbType.BigInt);
            p[0].Value = Convert.ToInt64(tdsdid);
            p[1] = new SqlParameter("@Fromdate", SqlDbType.NVarChar,20);
            p[1].Value = fromdat;
            p[2] = new SqlParameter("@todate", SqlDbType.NVarChar,20);
            p[2].Value = todate;
            p[3] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[3].Direction = ParameterDirection.Output;
            returnValue = Convert.ToInt32(objDUT.ExecuteSqlSP(p, "sp_InserttdsSummary").ToString());
            if (returnValue == 1)
            {

            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;
    }


    [WebMethod]
    public int Updatetds(string tdsdid, string type, string payid, string fromdat, string todate)
    {
        int returnValue = 0;
        string[] fromdates, todates;
     
        todates = todate.Split('/');
        
        todate = todates[1] + "-" + todates[0] + "-" + todates[2];
        
        try
        {
            SqlParameter[] p = new SqlParameter[4];
            p[0] = new SqlParameter("@tdsid", SqlDbType.BigInt);
            p[0].Value = Convert.ToInt64(tdsdid);
            p[1] = new SqlParameter("@filerefno", SqlDbType.NVarChar, 20);
            p[1].Value = fromdat;
            p[2] = new SqlParameter("@filedate", SqlDbType.NVarChar, 20);
            p[2].Value = todate;
            p[3] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[3].Direction = ParameterDirection.Output;
            returnValue = Convert.ToInt32(objDUT.ExecuteSqlSP(p, "sp_updatetdssummary").ToString());
            if (returnValue == 1)
            {

            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;
    }
}
