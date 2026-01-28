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
using SmartSoft.QueryStringEncryption;


/// <summary>
/// Summary description for PayoutPayment
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
[System.Web.Script.Services.ScriptService]
public class PayoutPayment : System.Web.Services.WebService
{
    DataUtility objDUT = new DataUtility();

    Utility objUT = new Utility();
    SqlDataReader sdr;
    public PayoutPayment()
    {
        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

    [WebMethod]
    public List<string> GetAutoCompleteuser(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select Top 10 loginid   from member_master where active=1 and loginid LIKE '%" + username + "%'  ");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["loginid"].ToString());
            }
        }
        else
        {
            result.Add("Invalid User Name");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }
    [WebMethod]
    public List<Memberdetail> PayoutPaymentFee(string loginid, string payid, string balance, string release, string type, string totalbalance, string bank)
    {
        List<Memberdetail> GetList = new List<Memberdetail>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[7];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@type", SqlDbType.Int, 4);
            param[1].Value = Convert.ToInt32(type);
            param[2] = new SqlParameter("@balance", SqlDbType.Money);
            if (balance == "0")
            {
                param[2].Value = Convert.ToDouble(0);
            }
            else
            {
                param[2].Value = Convert.ToDouble(balance);
            }
            param[3] = new SqlParameter("@maxrelease", SqlDbType.Money);
            if (release == "0")
            {
                param[3].Value = Convert.ToDouble(0);
            }
            else
            {
                param[3].Value = Convert.ToDouble(release);
            }
            param[4] = new SqlParameter("@payid", SqlDbType.Int, 4);
            if (payid == "0")
            {
                param[4].Value = Convert.ToInt32(0);
            }
            else
            {
                param[4].Value = Convert.ToInt32(payid);
            }
            param[5] = new SqlParameter("@totalbal", SqlDbType.Money);
            if (totalbalance == "0")
            {
                param[5].Value = Convert.ToInt32(0);
            }
            else
            {
                param[5].Value = Convert.ToDouble(totalbalance);
            }
            param[6] = new SqlParameter("@bankname", SqlDbType.VarChar, 50);
            if (bank == "")
            {
                param[6].Value = "";
            }
            else
            {
                param[6].Value = bank;
            }
            sdr = objDUT.GetDataReaderSP(param, "Sp_GetActualBallance");
            while (sdr.Read())
            {
                Memberdetail list = new Memberdetail();
                list.regno = sdr["regno"].ToString();
                list.Username = sdr["loginid"].ToString();
                list.Name = sdr["Name"].ToString();
                list.mempan = sdr["mempan"].ToString();
                list.Address = sdr["address"].ToString();
                list.bankname = sdr["corebank"].ToString();
                list.accountno = sdr["accountno"].ToString();
                list.ifsccode = sdr["ifsccode"].ToString();
                list.CurrentBalance = string.Format("{0:f}", sdr["Total"]);
                list.ReleaseAmt = string.Format("{0:f}", sdr["released"]);
                GetList.Add(list);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
            LogException.WriteToLog(exce);
        }
        return GetList;
    }
    [WebMethod]
    public List<Payout> GetPayoutnotpaid()
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select payid,pay=(cast(payid as varchar)+'->'+convert(varchar(10),payfrom,103)+'-'+convert(varchar(10),payTo,103)) from payout where isnull(paidpayout,0)=0 order by payid desc";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["pay"].ToString();
                Payout.payid = Convert.ToInt32(sdr["payid"].ToString());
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
    public List<Payout> Getddlbank()
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select  bank_id,bankname from bank where isactive=1 order by bankname";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["bankname"].ToString();
                Payout.payid = Convert.ToInt32(sdr["bank_id"].ToString());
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
    [WebMethod(EnableSession = true)]
    public string setRegnoAmt(string regno, string amt)
    {
        Session["totalregno"] = regno;
        Session["totalamount"] = amt;
        return "Yes";
    }

    [WebMethod]
    public List<payoutdetails> getPayoutpaymentlist(int payid)
    {
        sdr = null;
        string st = null;

        List<payoutdetails> Requestlist = new List<payoutdetails>();
        try
        {
            if (payid > 0)
            {
                st = "Select *,p=isnull(lot_status,0),status=case when lot_status=1 then 'Setteled' else 'Pending' end from Paymentlot_master where lid=" + payid + " order by lid desc";
            }
            else
            {
                st = "Select *,p=isnull(lot_status,0),status=case when lot_status=1 then 'Setteled' else 'Pending' end from Paymentlot_master order by lid desc";
            }
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                payoutdetails listv = new payoutdetails();
                listv.lid = Convert.ToInt32(sdr["lid"].ToString());
                listv.batchno = string.Format("{0:0}", sdr["LotNo"]);
                listv.noofmember = sdr["M_count"].ToString();
                if (sdr["LotStartDate"].ToString() == "")
                {
                    listv.batchdate = "N/A";
                }
                else
                {
                    listv.batchdate = Convert.ToDateTime(sdr["LotStartDate"]).ToString("dd/MM/yyyy");// sdr["LotStartDate"].ToString();
                }
                if (sdr["LotConfirmDate"].ToString() == "")
                {
                    listv.batchconfdate = "N/A";
                }
                else
                {
                    listv.batchconfdate = Convert.ToDateTime(sdr["LotConfirmDate"]).ToString("dd/MM/yyyy");//sdr["LotConfirmDate"].ToString();
                }
                if (sdr["TransactionDate"].ToString() == "")
                {
                    listv.transdate = "N/A";
                }
                else
                {
                    listv.transdate = Convert.ToDateTime(sdr["TransactionDate"]).ToString("dd/MM/yyyy");//sdr["LotConfirmDate"].ToString();
                }
                listv.paymentmode = sdr["paymentMode"].ToString();
                listv.bankname = sdr["BankName"].ToString();
                listv.refno = sdr["RefNo"].ToString();
                listv.netpayable = string.Format("{0:f}", sdr["Amount"]);
                listv.export = sdr["lid"].ToString();
                listv.Activeclasss = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                listv.paysettlement = sdr["status"].ToString();
                listv.lotstatus = Convert.ToInt32(sdr["lot_status"]);
                Requestlist.Add(listv);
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
        return Requestlist;
    }

    [WebMethod]
    public List<payoutdetails> getPayoutlist(int payid)
    {
        sdr = null;
        string st = null;
        List<payoutdetails> Requestlist = new List<payoutdetails>();
        try
        {
            if (payid > 0)
            {
                st = "select mp.*,m.corebank,m.accountno,m.branchcode,m.ifsccode,stdate=case when isnull(convert(varchar,mp.lotstartdate,103),'')='' or isnull(convert(varchar,mp.lotstartdate,103),'NULL')='' then isnull(convert(varchar,mp.lotstartdate,103),'N/A') else isnull(convert(varchar,mp.lotstartdate,103),'N/A') end,confirmdate=case when isnull(convert(varchar,mp.lotconfirmdate,103),'')='' or isnull(convert(varchar,mp.lotconfirmdate,103),'NULL')='' then isnull(convert(varchar,mp.lotconfirmdate,103),'N/A') else isnull(convert(varchar,mp.lotconfirmdate,103),'N/A') end ,total=(case when (select isnull(sum(credit),0) from member_account where trstatus=1 and transtype<>'Return' and regno=mp.regno)-(select isnull(sum(debit),0) from member_account where trstatus in(0,1) and regno=mp.regno)>0 then (select isnull(sum(credit),0) from member_account where trstatus=1 and transtype<>'Return' and regno=mp.regno)-(select isnull(sum(debit),0) from member_account where trstatus in(0,1) and regno=mp.regno) else 0 end),status=case when mp.status=1 then 'Transfered' when mp.status=2 then 'Return' else 'Pending' end,m.loginid,name=m.fname+' '+isnull(m.lname,''),mob=isnull(m.mobile,'') from member_payment mp,member_master m where mp.regno=m.regno and mp.lid=" + payid + " order by mp.regno desc";
            }
            else
            {
                st = "select mp.*,m.corebank,m.accountno,m.branchcode,m.ifsccode,status=case when mp.status=1 then 'Transfered' when mp.status=2 then 'Return' else 'Pending' end,m.loginid,name=m.fname+' '+isnull(m.lname,''),mob=isnull(m.mobile,''),stdate=case when isnull(convert(varchar,mp.lotstartdate,103),'')='' or isnull(convert(varchar,mp.lotstartdate,103),'NULL')='' then isnull(convert(varchar,mp.lotstartdate,103),'N/A') else isnull(convert(varchar,mp.lotstartdate,103),'N/A') end,confirmdate=case when isnull(convert(varchar,mp.lotconfirmdate,103),'')='' or isnull(convert(varchar,mp.lotconfirmdate,103),'NULL')='' then isnull(convert(varchar,mp.lotconfirmdate,103),'N/A') else isnull(convert(varchar,mp.lotconfirmdate,103),'N/A') end,total=(case when (select isnull(sum(credit),0) from member_account where trstatus=1 and transtype<>'Return' and regno=mp.regno)-(select isnull(sum(debit),0) from member_account where trstatus in(0,1) and regno=mp.regno)>0 then (select isnull(sum(credit),0) from member_account where trstatus=1 and transtype<>'Return' and regno=mp.regno)-(select isnull(sum(debit),0) from member_account where trstatus in(0,1) and regno=mp.regno) else 0 end) from member_payment mp,member_master m where mp.regno=m.regno order by mp.regno desc";
            }
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                payoutdetails listv = new payoutdetails();
                listv.lid = Convert.ToInt32(sdr["lid"].ToString());
                listv.regno = Convert.ToInt32(sdr["regno"].ToString());
                listv.loginid = sdr["loginid"].ToString();
                listv.name = sdr["name"].ToString();
                listv.mobile = sdr["mob"].ToString();
                listv.noofmember = sdr["M_count"].ToString();
                listv.batchdate = sdr["stdate"].ToString();
                listv.batchconfdate = sdr["confirmdate"].ToString();
                listv.paymentmode = sdr["paymentMode"].ToString();
                listv.bankname = sdr["corebank"].ToString();
                listv.accountno = sdr["accountno"].ToString();
                listv.branchcode = sdr["branchcode"].ToString();
                listv.ifsccode = sdr["ifsccode"].ToString();
                listv.refno = sdr["RefNo"].ToString();
                listv.netpayable = string.Format("{0:f}", sdr["Amount"]);
                listv.totalamont = string.Format("{0:f}", sdr["total"]);
                listv.export = sdr["lid"].ToString();
                listv.paysettlement = sdr["status"].ToString();
                Requestlist.Add(listv);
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
        return Requestlist;
    }
    [WebMethod]
    public string getpayconfirm(int payid, string regno, string amt)
    {
        string returnValue = string.Empty;
        try
        {
            SqlParameter[] p = new SqlParameter[4];
            p[0] = new SqlParameter("@regno", SqlDbType.VarChar, -1);
            p[0].Value = regno;
            p[1] = new SqlParameter("@amount", SqlDbType.VarChar, -1);
            p[1].Value = amt;
            p[2] = new SqlParameter("@lid", SqlDbType.Int, 4);
            p[2].Value = payid;
            p[3] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[3].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(p, "sp_lotpaymentconfirm").ToString();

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
    public string updatepaymenttransactionno(int lid, string transactionno, string transactiondate, string remark)
    {
        string returnValue = string.Empty;
        try
        {
            SqlParameter[] p = new SqlParameter[5];
            p[0] = new SqlParameter("@transactionno", SqlDbType.VarChar, 100);
            p[0].Value = transactionno;
            p[1] = new SqlParameter("@remark", SqlDbType.VarChar, 1000);
            p[1].Value = remark;
            p[2] = new SqlParameter("@transactiondate", SqlDbType.VarChar, 50);
            p[2].Value = gDate(transactiondate);
            p[3] = new SqlParameter("@lid", SqlDbType.Int, 4);
            p[3].Value = lid;
            p[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[4].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(p, "sp_updatetransactionno").ToString();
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
    protected DateTime gDate(string d)
    {
        string[] s = d.Split('/');
        DateTime dd = Convert.ToDateTime(s[1] + "/" + s[0] + "/" + s[2]);
        return dd;
    }
    [WebMethod]
    public int Checkpaymentmode(string lid)
    {
        int res = 1;
        try
        {
            string mode = Convert.ToString(objDUT.GetScalar("Select paymentmode from paymentlot_master where lid='" + lid + "'"));
            if (mode == "Bank Transfer")
            {
                res = 0;
            }
            else
            {
                res = 1;
            }
        }
        catch (Exception excep)
        {
            res = 1;
        }
        return res;
    }

    // Manage bank for compnay
    //[WebMethod]
    //public List<Catalog> GetBankdetails(int bankid, int cid, int comBank)
    //{
    //    sdr = null;
    //    string Query = null;
    //    List<Catalog> cataloglist = new List<Catalog>();
        
    //    Query = "select branch_name,ifsc_code,account_no,bank_id,address, bankname, status=(case when isactive=1 then 'Active' else 'Inactive' end), Compnaybank=(case when com_bank_status=1 then 'Yes' else 'No' end) from bank where isactive in (1,0)  and isDeleted=0";
    //    if (bankid > 0)
    //    {
    //        Query = Query+ " and bank_id='" + bankid + "'";
    //    }
    //    if (cid > 0)
    //    {
    //        Query = Query + " and CID='" + cid + "'";
    //    }
    //    if (comBank > 0)
    //    {
    //        Query = Query + " and com_bank_status='" + comBank + "'";
    //    }

    //    sdr = objDUT.GetDataReader(Query);
    //    while (sdr.Read())
    //    {
    //        Catalog catalogitem = new Catalog();
    //        catalogitem.catalogid = Convert.ToInt32(sdr["bank_id"].ToString());
    //        catalogitem.catalogname = sdr["bankname"].ToString(); // bank name
    //        catalogitem.ertualcbrplrp = sdr["branch_name"].ToString();// branch name
    //        catalogitem.catimage = sdr["account_no"].ToString();// account no
    //        catalogitem.Icon = sdr["ifsc_code"].ToString();// ifsxc code
    //        catalogitem.changestatus = sdr["address"].ToString(); // adreesss
    //        catalogitem.catStatus = sdr["Compnaybank"].ToString(); // company bank status
    //        catalogitem.Activeclass = sdr["status"].ToString();// Is active

    //        catalogitem.vtype = sdr["bank_id"].ToString();// Is active
    //        cataloglist.Add(catalogitem);
    //    }
    //    return cataloglist;
    //}
    //------------------------for checkin New Add bank------------------------

    [WebMethod]
    public List<Catalog> GetBankdetails(int bankid)
    {
        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (bankid > 0)
        {
            Query = "select branch_name,ifsc_code,account_no,bank_id,address, bankname, status=(case when isactive=1 then 'Active' else 'Inactive' end), Compnaybank=(case when com_bank_status=1 then 'Yes' else 'No' end) from bank where isactive in (1)  and isDeleted=0";
        }
        else
        {
            //  Query = "select catalogid,catalogname,catalogimage,'Pactive'=(CASE WHEN Active =1 THEN 'Active' WHEN  Active =0 THEN 'Deactive' END),'Icon' = (CASE WHEN Active=1 THEN 'icon-remove' WHEN Active =0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN Active=1 THEN 'Deactivate' WHEN Active=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN Active=1 THEN 'success' WHEN Active=0 THEN 'warning' END),type=(case when vouchertype=1 then 'Physical' when vouchertype=2 then 'Card Base' when vouchertype=3 then 'Electronics' end)  from catalog order by catalogid desc";
            Query = "select branch_name,ifsc_code,account_no,bank_id,address, bankname, status=(case when isactive=1 then 'Active' else 'Inactive' end), Compnaybank=(case when com_bank_status=1 then 'Yes' else 'No' end) from bank where isactive in (1)  and isDeleted=0";
        }

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Convert.ToInt32(sdr["bank_id"].ToString());
            catalogitem.catalogname = sdr["bankname"].ToString(); // bank name
            catalogitem.ertualcbrplrp = sdr["branch_name"].ToString();// branch name
            catalogitem.catimage = sdr["account_no"].ToString();// account no
            catalogitem.Icon = sdr["ifsc_code"].ToString();// ifsxc code
            catalogitem.changestatus = sdr["address"].ToString(); // adreesss
            catalogitem.catStatus = sdr["Compnaybank"].ToString(); // company bank status
            catalogitem.Activeclass = sdr["status"].ToString();// Is active

            catalogitem.vtype = sdr["bank_id"].ToString();// Is active
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }

    [WebMethod]
    public int checkbankname(string bankname)
    {
        int res = 1;
        try
        {
            res = Convert.ToInt32(objDUT.GetScalar("Select count(*) from bank where bankname='" + bankname + "'  "));
        }
        catch (Exception excep)
        {
            res = 1;
        }
        return res;
    }

    [WebMethod]
    public int Addnewbank(string bankname, string branchname, string ifcs, string accountno, string address, string status, string compankChecked, string query, int bank_id)
    {

        SqlParameter[] param = new SqlParameter[10];
        param[0] = new SqlParameter("@bank_id", SqlDbType.Int);
        param[0].Value = bank_id;
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = query;
        param[3] = new SqlParameter("@bankname", SqlDbType.VarChar, 100);
        param[3].Value = bankname;
        param[4] = new SqlParameter("@isActive", SqlDbType.Bit);
        param[4].Value = Convert.ToBoolean(status);
        param[5] = new SqlParameter("@com_bank_status", SqlDbType.Bit);
        param[5].Value = Convert.ToBoolean(compankChecked);

        //branch_name=@branch_name, account_no=@account_no,ifsc_code= @ifsc_code,address= @address
        if (branchname != "")
        {
            param[6] = new SqlParameter("@branch_name", SqlDbType.VarChar, 100);
            param[6].Value = branchname;
        }
        else
        {
            param[6] = new SqlParameter("@branch_name", SqlDbType.VarChar, 100);
            param[6].Value = " ";
        }
        if (accountno != "")
        {
            param[7] = new SqlParameter("@account_no", SqlDbType.VarChar, 100);
            param[7].Value = accountno;
        }
        else
        {
            param[7] = new SqlParameter("@account_no", SqlDbType.VarChar, 100);
            param[7].Value = "0";
        }
        if (ifcs != "")
        {
            param[8] = new SqlParameter("@ifsc_code", SqlDbType.VarChar, 100);
            param[8].Value = ifcs;
        }
        else
        {
            param[8] = new SqlParameter("@ifsc_code", SqlDbType.VarChar, 100);
            param[8].Value = "";
        }
        if (address != "")
        {
            param[9] = new SqlParameter("@address", SqlDbType.VarChar, 100);
            param[9].Value = address;
        }
        else
        {
            param[9] = new SqlParameter("@address", SqlDbType.VarChar, 100);
            param[9].Value = "";
        }
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageBank");
        return res;
    }

    [WebMethod]
    public int Deletebank(int bank_id)
    {

        SqlParameter[] param = new SqlParameter[10];
        param[0] = new SqlParameter("@bank_id", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(bank_id);
        
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = "Delete";
        param[3] = new SqlParameter("@bankname", SqlDbType.VarChar, 100);
        param[3].Value = "";
        param[4] = new SqlParameter("@isActive", SqlDbType.Bit);
        param[4].Value = Convert.ToBoolean(false);
        param[5] = new SqlParameter("@com_bank_status", SqlDbType.Bit);
        param[5].Value = Convert.ToBoolean(false);
        
        param[6] = new SqlParameter("@branch_name", SqlDbType.VarChar, 100);
        param[6].Value = " ";
        
        param[7] = new SqlParameter("@account_no", SqlDbType.VarChar, 100);
        param[7].Value = "0";
                param[8] = new SqlParameter("@ifsc_code", SqlDbType.VarChar, 100);
        param[8].Value = "";
        
        param[9] = new SqlParameter("@address", SqlDbType.VarChar, 100);
        param[9].Value = "";
        
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageBank");
        return res;
    }


    [WebMethod]
    public List<Payout> Getddlcombank()
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select  bank_id,bankname from bank where isactive=1 and com_bank_status=1 order by bankname";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["bankname"].ToString();
                Payout.payid = Convert.ToInt32(sdr["bank_id"].ToString());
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
    public List<Memberdetail> GrahakBalance(string condition, string amount)
    {
        List<Memberdetail> GetList = new List<Memberdetail>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[2];
            param[0] = new SqlParameter("@condition", SqlDbType.VarChar, 100);
            param[0].Value = condition;
            param[1] = new SqlParameter("@balance", SqlDbType.Money);
            if (amount == "0")
            {
                param[1].Value = Convert.ToDouble(0);
            }
            else
            {
                param[1].Value = Convert.ToDouble(amount);
            }
            sdr = objDUT.GetDataReaderSP(param, "Sp_GrahakBalance");
            while (sdr.Read())
            {
                Memberdetail list = new Memberdetail();
                list.regno = sdr["regno"].ToString();
                list.Username = sdr["loginid"].ToString();
                list.Name = sdr["Name"].ToString();
                list.mempan = sdr["mempan"].ToString();
                list.Address = sdr["address"].ToString();
                list.CurrentBalance = string.Format("{0:f}", sdr["Total"]);
                list.Spousername = sdr["spname"].ToString();
                list.ReleaseAmt = string.Format("{0:f}", sdr["ledger"]);
                list.Sponame = string.Format("{0:f}", sdr["released"]);
                GetList.Add(list);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
            LogException.WriteToLog(exce);
        }
        return GetList;
    }
    [WebMethod]
    public int UpdateSelectedrerrenceno(string regno, string refno, string lid)
    {
        string query = "update member_payment set refno='" + refno + "' where lid='" + lid + "' and regno='" + regno + "'";
        int res = objDUT.ExecuteSql(query);
        return res;
    }
    [WebMethod]
    public List<payoutStatement> BindstPayoutReceived(int regno, string refno, string solddate_from, string solddate_to, string type)
    {
        sdr = null;
        string Query = null;
        if (solddate_from != "")
        {
            try
            {
                string[] a1 = solddate_from.Split('/');

                solddate_from = a1[0] + "/" + a1[1] + "/" + a1[2];

            }
            catch (Exception)
            {

                string[] a1 = solddate_from.Split('-');

                solddate_from = a1[0] + "-" + a1[1] + "-" + a1[2];

            }
            
        }
        if (solddate_to != "")
        {
            try
            {
                
            string[] a2 = solddate_to.Split('/');

            solddate_to = a2[0] + "/" + a2[1] + "/" + a2[2];
            }
            catch (Exception)
            {
                

            string[] a2 = solddate_to.Split('-');

            solddate_to = a2[0] + "-" + a2[1] + "-" + a2[2];
            }
        }
        List<payoutStatement> cataloglist = new List<payoutStatement>();

        Query = "select regno,isnull(convert(varchar(25),lotstartdate,103),'N/A') as paydate, isnull(bank_name,'N/A') as paybank,isnull(paymentMode, 'N/A') as paymode, isnull(refno,'N/A') as refno, isnull(amount,'0.0') as amount, status=case when status=0 then 'InProcess' when status=1 then 'Paid'else 'Rejected' end from member_payment where regno=" + regno + " ";

        if (type != "")
        {
            Query = Query + " and status='" + type + "'";
        }
        if (solddate_from != "")
        {
            Query = Query + " and convert(varchar(100), lotstartdate,103)>='" + solddate_from + "'";
        }
        if (solddate_to != "")
        {
            Query = Query + " and convert(varchar(100), lotstartdate,103)<='" + solddate_to + "'";
        }
        if (refno != "")
        {
            Query = Query + " and refno='" + refno + "'";
        }

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            payoutStatement centrelist = new payoutStatement();

            centrelist.regNo = sdr["regno"].ToString().ToString();
            centrelist.payFrom = sdr["paydate"].ToString(); //Pay Date
            centrelist.lockhouse = sdr["paymode"].ToString(); // Payment Mode
            centrelist.paidPV = sdr["paybank"].ToString(); // Bank Name
            centrelist.Name = sdr["refno"].ToString(); //  Refno 
            centrelist.pvIncome = string.Format("{0:f}", sdr["amount"]); // Amount
            centrelist.totalLeft = sdr["status"].ToString();

            cataloglist.Add(centrelist);
        }
        return cataloglist;
    }
    /// <summary>
    /// Pupose  : Get All  Payout Requested Member and Tranfer Amount
    /// Page : RequestedPayout
    /// </summary>
    /// <param name="loginid"></param>
    /// <param name="date"></param>
    /// <param name="status"></param>
    /// <returns></returns>
    [WebMethod]
    public List<RequestedPayout> PayoutPaidSummary(string loginid, string solddate_from, string solddate_to, string status)
    {

        if (solddate_from == "")
        {
            solddate_from = "";
            solddate_to = "";
        }
        else
        {
            //string[] date = DateFormat(solddate_from);
            solddate_from = DateFormat1(solddate_from).ToString(); //date[0];
            solddate_to = DateFormat1(solddate_to).ToString(); //date[1];
        }

        List<RequestedPayout> requestedpayout = new List<RequestedPayout>();
        //try
        //{
            sdr = null;
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@Req_date_from", SqlDbType.VarChar, 50);
            param[1].Value = solddate_from;
            param[2] = new SqlParameter("@Req_date_to", SqlDbType.VarChar, 50);
            param[2].Value = solddate_to;
            param[3] = new SqlParameter("@status", SqlDbType.VarChar, 50);
            param[3].Value = status;
            sdr = objDUT.GetDataReaderSP(param, "sp_payoutPaidSummary");
            while (sdr.Read())
            {
                RequestedPayout requested = new RequestedPayout();
                requested.Requesteddate = Convert.ToDateTime(sdr["transDate"]).ToString("dd/MM/yyyy");
                requested.Amount = string.Format("{0:f}", Convert.ToDouble(sdr["tramount"].ToString()));
                requestedpayout.Add(requested);
            }
            sdr.Dispose();

        //}
        //catch (Exception exce)
        //{
        //}
        return requestedpayout;
    }
    /// <summary>
    /// Pupose  : Get All  Payout Requested Member and Tranfer Amount
    /// Page : RequestedPayout
    /// </summary>
    /// <param name="loginid"></param>
    /// <param name="date"></param>
    /// <param name="status"></param>
    /// <returns></returns>
    [WebMethod]
    public List<RequestedPayout> PayoutPaidDetailed(string loginid, string solddate_from, string solddate_to, string status)
    {

        if (solddate_from == "")
        {
            solddate_from = "";
            solddate_to = "";
        }
        else
        {
            //string[] date = DateFormat(solddate_from);
            solddate_from = DateFormat1(solddate_from).ToString(); //date[0];
            solddate_to = DateFormat1(solddate_to).ToString(); //date[1];
        }

        List<RequestedPayout> requestedpayout = new List<RequestedPayout>();
        //try
        //{
        sdr = null;
        SqlParameter[] param = new SqlParameter[4];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = loginid;
        param[1] = new SqlParameter("@Req_date_from", SqlDbType.VarChar, 50);
        param[1].Value = solddate_from;
        param[2] = new SqlParameter("@Req_date_to", SqlDbType.VarChar, 50);
        param[2].Value = solddate_to;
        param[3] = new SqlParameter("@status", SqlDbType.VarChar, 50);
        param[3].Value = status;
        sdr = objDUT.GetDataReaderSP(param, "sp_payoutPaidDetailed");
        while (sdr.Read())
        {
            RequestedPayout requested = new RequestedPayout();
            requested.Requesteddate = Convert.ToDateTime(sdr["transDate"]).ToString("dd/MM/yyyy");
            requested.Amount = string.Format("{0:f}", Convert.ToDouble(sdr["Grossamount"].ToString()));
            requested.username = sdr["LoginID"].ToString();
            requested.netAmount = string.Format("{0:f}", Convert.ToDouble(sdr["NetAmount"].ToString()));
            requested.tdsRate = string.Format("{0:f}", Convert.ToDouble(sdr["tdsRate"].ToString()));
            requested.tdsAmount = string.Format("{0:f}", Convert.ToDouble(sdr["tdsAmount"].ToString()));
            requested.handlingrate = string.Format("{0:f}", Convert.ToDouble(sdr["handlingrate"].ToString()));
            requested.handlingcharge = string.Format("{0:f}", Convert.ToDouble(sdr["handlingcharge"].ToString()));
            requested.StatusCode = sdr["payMode"].ToString();

            requestedpayout.Add(requested);
        }
        sdr.Dispose();

        //}
        //catch (Exception exce)
        //{
        //}
        return requestedpayout;
    }

    public string[] DateFormat(string date)
    {
        string[] From_To_Date = new string[2];
        try
        {
            int Month = 0; string Day = null; string year = null;
            string completedate = date.Trim();
            string[] FromandTo = completedate.Split('-');
            for (int i = 0; i < FromandTo.Length; i++)
            {

                string[] ss = FromandTo[i].Split(' ');
                for (int j = 0; j < ss.Length; j++)
                {
                    if (i == 0)
                    {
                        Month = DateTime.ParseExact(ss[0], "MMMM", System.Globalization.CultureInfo.InvariantCulture).Month;
                        Day = ss[1].ToString();
                        int index1 = ss[1].IndexOf(',');
                        if (index1 != -1)
                        {
                            Day = ss[1].Remove(index1, 1);
                            Day = (Convert.ToInt32(Day) + 1).ToString();
                        }
                        year = ss[2].ToString();
                        From_To_Date[i] = Convert.ToString(Month) + "/" + Day + "/" + year;
                    }

                    if (i == 1)
                    {
                        Month = DateTime.ParseExact(ss[1], "MMMM", System.Globalization.CultureInfo.InvariantCulture).Month;
                        Day = ss[2].ToString();
                        int index1 = ss[2].IndexOf(',');
                        if (index1 != -1)
                        {
                            Day = ss[2].Remove(index1, 1);
                            Day = (Convert.ToInt32(Day) + 1).ToString();
                        }
                        year = ss[3].ToString();
                        From_To_Date[i] = Convert.ToString(Month) + "/" + Day + "/" + year;
                    }

                }


            }
        }
        catch (Exception excep)
        {
            From_To_Date[0] = "";
            From_To_Date[1] = "";
        }

        return From_To_Date;
    }
    protected DateTime DateFormat1(string str)
    {
        string[] str1;
        str1 = str.Split('/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
}
