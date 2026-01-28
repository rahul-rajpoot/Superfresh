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
/// Summary description for GetPool
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
[System.Web.Script.Services.ScriptService]
public class GetPool : System.Web.Services.WebService
{
    DataUtility objDUT = new DataUtility();

    Utility objUT = new Utility();
    SqlDataReader sdr;
    public GetPool()
    {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

    [WebMethod(EnableSession = true)]
    public List<Pooldata> GetPooldata(string pooltype)
    {
        List<Pooldata> Pool_data = new List<Pooldata>();
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@regno", SqlDbType.BigInt);
        if (Session["MaxReg"] != null)
        {
            param[0].Value = Convert.ToInt64(Session["MaxReg"]);
        }
        else
        {
            param[0].Value = 0;
        }
        param[1] = new SqlParameter("@pooltype", SqlDbType.BigInt);
        param[1].Value = Convert.ToInt32(pooltype);

        sdr = objDUT.GetDataReaderSP(param, "usp_getStarCycle");
        while (sdr.Read())
        {
            Pooldata Pool_list = new Pooldata();
            Pool_list.starid = sdr["starid"].ToString();
            Pool_list.loginid = sdr["loginid"].ToString();
            Pool_list.entry_date = string.Format("{0:dd/MM/yyyy}", sdr["EntryDate"]);
            Pool_list.entry_type = sdr["entrytype"].ToString();
            Pool_list.point = sdr["PoolName"].ToString();
            Pool_list.Credit = string.Format("{0:f0}", sdr["point"]);
            Pool_list.ExpiryDate = sdr["MatureDate"].ToString();
            Pool_list.entry_bydpin = sdr["Entrybydpin"].ToString();
            Pool_list.Poolstatus = sdr["poolstatus"].ToString();
            Pool_list.Stars = sdr["Stars"].ToString();
            Pool_list.path = sdr["pathUse"].ToString();
            Pool_data.Add(Pool_list);
        }
        sdr.Close();
        sdr.Dispose();
        return Pool_data;
    }
    [WebMethod(EnableSession = true)]
    public List<Pooldata> GetPooldata1(string pooltype)
    {
        List<Pooldata> Pool_data = new List<Pooldata>();
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@regno", SqlDbType.BigInt);

        param[0].Value = 0;

        param[1] = new SqlParameter("@pooltype", SqlDbType.BigInt);
        param[1].Value = Convert.ToInt32(pooltype);

        sdr = objDUT.GetDataReaderSP(param, "usp_getStarCycle");
        while (sdr.Read())
        {
            Pooldata Pool_list = new Pooldata();
            Pool_list.starid = sdr["starid"].ToString();
            Pool_list.loginid = sdr["loginid"].ToString();
            Pool_list.entry_date = sdr["EntryDate"].ToString();
            Pool_list.entry_type = sdr["entrytype"].ToString();
            Pool_list.Pool_name = sdr["PoolName"].ToString();
            Pool_list.Poolstatus = sdr["poolstatus"].ToString();
            Pool_list.Stars = sdr["Stars"].ToString();
            Pool_list.path = sdr["pathUse"].ToString();
            Pool_data.Add(Pool_list);
        }
        sdr.Close();
        sdr.Dispose();
        return Pool_data;
    }
    [WebMethod]
    public long Getregnocardno(string cardno)
    {
        long regno = 0;
        Utility obJUT = new Utility();
        if (cardno != "")
        {
            regno = Convert.ToInt64(objUT.GetRegistrationNo(cardno));
            //return regno;
        }
        return regno;
    }



    [WebMethod]
    public List<Req_MemberDetail> GetLevelDepath(long regno)
    {
        List<Req_MemberDetail> reqmemevoucherlist = new List<Req_MemberDetail>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@mRegno", SqlDbType.BigInt);
            param[0].Value = Convert.ToInt64(regno);
            DataTable dt = objDUT.GetDataTableSP(param, "sp_leveldepth");
            //  sdr = objDUT.GetDataReaderSP(param, "sp_leveldepth");
            // while (sdr.Read())
            if (dt.Rows.Count > 0)
            {
                for (int i = 1; i < 8; i++)
                {
                    Req_MemberDetail MemRequestedEvoucher = new Req_MemberDetail();

                    MemRequestedEvoucher.name = i.ToString();


                    reqmemevoucherlist.Add(MemRequestedEvoucher);
                }
                // sdr.Dispose();

            }
        }
        catch (Exception exce)
        {
        }
        return reqmemevoucherlist;
    }

    [WebMethod]
    public List<Category> GetLISTpool(string regno, int gereration)
    {
        long regno1 = Convert.ToInt64(objUT.GetRegistrationNo(regno));
        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@Mregno", SqlDbType.BigInt);
        param[0].Value = Convert.ToInt64(regno1);
        param[1] = new SqlParameter("@generation", SqlDbType.Int);
        param[1].Value = gereration;
        sdr = objDUT.GetDataReaderSP(param, "Sp_getMaturityStatus");
        while (sdr.Read())
        {
            Category categoryItem = new Category();
            categoryItem.catalogid = sdr["ideacardno"].ToString();
            categoryItem.ComName = sdr["tatpoolup"].ToString();
            categoryItem.catcode = sdr["tatpooldown"].ToString();
            categoryItem.catdiscount = Convert.ToDouble(sdr["tatcommonup"]);
            categoryItem.catdesc = sdr["tatcommondown"].ToString();
            categoryItem.fulldescription = sdr["tatpersonalup"].ToString();
            categoryItem.Icon = sdr["tatpersonaldown"].ToString();
            categoryItem.catStatus = string.Format("{0:f}", sdr["totalcim1"]);
            categoryItem.Activeclass = string.Format("{0:f}", sdr["totalcim2"]);
            categoryItem.catname = string.Format("{0:f}", sdr["totalcim3"]);
            categoryItem.catlrp = Convert.ToDouble(string.Format("{0:f}", sdr["levelperidrate1"]));
            categoryItem.catSA = string.Format("{0:f}", sdr["levelperidrate2"]);
            categoryItem.changestatus = string.Format("{0:f}", sdr["levelperidrate3"]);
            categoryItem.shippingamt = string.Format("{0:f}", sdr["ppm"]);
            categorylist.Add(categoryItem);
        }
        sdr.Close();
        sdr.Dispose();
        return categorylist;
    }



    [WebMethod]
    public List<Category> BindCountroll(string mloginid)
    {
        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = mloginid;
        sdr = objDUT.GetDataReaderSP(param, "Sp_MemberDetails");
        while (sdr.Read())
        {
            Category categoryItem = new Category();
            categoryItem.ComName = sdr["Username"].ToString();
            categoryItem.catcode = sdr["Name"].ToString();
            categoryItem.catname = Convert.ToDateTime(sdr["DOJ"].ToString()).ToString("dd/MM/yyyy");
            categoryItem.Activeclass = "No Designation";
            categoryItem.Icon = sdr["SpoUsername"].ToString();
            categoryItem.changestatus = sdr["Sponsorname"].ToString();
            categorylist.Add(categoryItem);
        }
        sdr.Close();
        sdr.Dispose();
        return categorylist;
    }


    [WebMethod]
    public List<Category> GetLISTEntrypool(int regno, int pooltype)
    {
        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        if (regno > 0)
        {

            if (pooltype == 1)
            {
                Query = "select pool='EP',isnull(convert(varchar(100), maturedate,103),'N/A') as MatureDate,regno,mcm.Starid,mcm.loginid,convert(varchar,Entrydate,103) as EntryDate,star=(select isnull(sum(tlcount),0) from member_level_star where starid=mcm.starid),sprp=(select isnull(sum(tlincome),0) from member_level_star where starid=mcm.starid) from member_cycle_master mcm join member_pool mp on mp.starid=mcm.starid where mcm.regno=" + regno + " and mp.poolstatus=1";
            }
            if (pooltype == 2)
            {
                Query = "select pool='CP',isnull(convert(varchar(100), maturedate,103),'N/A') as MatureDate,regno,mcm.Starid,mcm.loginid,convert(varchar,Entrydate,103) as EntryDate,star=(select isnull(sum(tlcount),0) from member_level_star_common where starid=mcm.starid),sprp=(select isnull(sum(tlincome),0) from member_level_star_common where starid=mcm.starid) from member_cycle_master mcm join member_pool_common mpc on mpc.starid=mcm.starid where mcm.regno=" + regno + " and mpc.poolstatus=1";
            }
            if (pooltype == 3)
            {
                Query = "select pool='PP',isnull(convert(varchar(100), maturedate,103),'N/A') as MatureDate,regno,mcm.Starid,mcm.loginid,convert(varchar,Entrydate,103) as EntryDate,star=(select isnull(sum(tlcount),0) from member_level_star_personal where starid=mcm.starid),sprp=(select isnull(sum(tlincome),0) from member_level_star_personal where starid=mcm.starid) from member_cycle_master mcm join member_pool_personal mp on mp.starid=mcm.starid where mcm.regno=" + regno + " and mp.poolstatus=1";
            }
        }
        else
        {
            Query = "select regno,mcm.Starid,mcm.loginid,convert(varchar,Entrydate,103) as EntryDate,star=(select max(tlcount) from member_level_star_personal where starid=mcm.starid),sprp=(select isnull(sum(credit),0) from member_account where starid=mcm.starid and transtype='levelincomeStar') from member_cycle_master mcm join member_pool_personal mp on mp.starid=mcm.starid where mcm.regno=" + regno + " and mp.poolstatus=1";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Category categoryItem = new Category();
            categoryItem.catalogid = sdr["regno"].ToString();
            categoryItem.ComName = sdr["Starid"].ToString();
            categoryItem.catcode = sdr["loginid"].ToString();
            categoryItem.changestatus = sdr["pool"].ToString();
            categoryItem.catname = sdr["EntryDate"].ToString();
            categoryItem.Activeclass = sdr["star"].ToString();
            categoryItem.Icon = string.Format("{0:f}", sdr["SPRP"]);
            categoryItem.shippingamt = sdr["MatureDate"].ToString();
            categorylist.Add(categoryItem);
        }
        sdr.Close();
        sdr.Dispose();
        return categorylist;
    }
    [WebMethod]
    public List<Category> GetPoolType(string regno)
    {
        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 50);
        param[0].Value = regno;
        sdr = objDUT.GetDataReaderSP(param, "sp_getpooltype");
        while (sdr.Read())
        {

            Category categoryItem = new Category();
            categoryItem.ComName = sdr["ID"].ToString();
            categoryItem.catcode = sdr["PoolType"].ToString();
            categorylist.Add(categoryItem);
        }
        sdr.Close();
        sdr.Dispose();
        return categorylist;
    }
    [WebMethod]
    public int CheckValidPromoter(string cardno)
    {
        int b = Convert.ToInt32(objDUT.GetScalar("select counter=count(*) from member_master where (loginid='" + cardno + "' or MemCode='" + cardno + "') and isnull(ispromoter,0)=1"));
        return b;
    }

    public class Pooldata
    {
        public string starid { get; set; }
        public string loginid { get; set; }
        public string entry_date { get; set; }
        public string entry_type { get; set; }
        public string Pool_name { get; set; }
        public string Poolstatus { get; set; }
        public string Stars { get; set; }
        public string path { get; set; }
        public string point { get; set; }
        public string ExpiryDate { get; set; }
        public string entry_bydpin { get; set; }
        public string Credit { get; set; }
    }

}
