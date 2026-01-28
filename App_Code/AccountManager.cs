using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

/// <summary>
/// Summary description for AccountManager
/// </summary>
public class AccountManager
{
    DataUtility objut = new DataUtility();
    
    public string CAID { get; set; }
    public string Account { get; set; }
    public string AccountName { get; set; }
    public string PartyName { get; set; }
    public string TrDate { get; set; }
    public string AID { get; set; }
    public string PartyID { get; set; }
    public string Head { get; set; }
    public string Particulars { get; set; }
    public string Credit { get; set; }
    public string Debit { get; set; }
    public string Status { get; set; }
     
    public List<AccountManager> GetBillDetails(Int64 AID, Int64 partyID, string fromdate, string todate, string head)
    {

        DataTable DtPdetails = new DataTable();
        SqlDataReader sdr;
        string SearchSt = "", SearchStA = "";
        SearchSt = "Select * from ViewTransactionHistory where AID>0";
        SearchStA = "Select Sum(debit)-sum(Credit) from ViewTransactionHistory where AID>0";
        string SearchDR = "Select sum(Debit) from ViewTransactionHistory where AID>0";
        string SearchCR = "Select sum(Credit) from ViewTransactionHistory where AID>0";
        List<AccountManager> objlist = new List<AccountManager>();
        try
        {
            if (AID != 0)
            {
                SearchSt = SearchSt + " and AID=" + AID + "";
                SearchStA = SearchStA + " and AID=" + AID + "";
                SearchDR = SearchDR + " and AID=" + AID + "";
                SearchCR = SearchCR + " and AID=" + AID + "";
            }

            if (partyID > 0)
            {
                if (partyID == 1)
                {
                    SearchSt = SearchSt + " and PartyID in (Select BRID from Branch_master where Franchisee=2 union all Select BRID from Branch_master where brid=1)";
                    SearchStA = SearchStA + " and PartyID in (Select BRID from Branch_master where Franchisee=2 union all Select BRID from Branch_master where brid=1)";
                    SearchDR = SearchDR + " and PartyID in (Select BRID from Branch_master where Franchisee=2 union all Select BRID from Branch_master where brid=1)";
                    SearchCR = SearchCR + " and PartyID in (Select BRID from Branch_master where Franchisee=2 union all Select BRID from Branch_master where brid=1)";
                }
                else
                {

                    if (AID == 1 || Convert.ToInt32(objut.GetScalar("select Franchisee from Branch_master where BRID=" + AID + "")) == 2)
                    {
                        SearchSt = SearchSt + " and PartyID=(select VID from Vendor_master where vid=" + partyID + ") and Account='Vendor'";
                        SearchStA = SearchStA + " and PartyID=(select VID from Vendor_master where vid=" + partyID + ") and Account='Vendor'";
                        SearchDR = SearchDR + "  and PartyID=(select VID from Vendor_master where vid=" + partyID + ") and Account='Vendor'";
                        SearchCR = SearchCR + "  and PartyID=(select VID from Vendor_master where vid=" + partyID + ") and Account='Vendor'";
                    }
                    else
                    {
                        SearchSt = SearchSt + " and PartyID=" + partyID + " and Account<>'Vendor'";
                        SearchStA = SearchStA + " and PartyID=" + partyID + "and Account<>'Vendor' ";
                        SearchDR = SearchDR + "  and PartyID=" + partyID + " and Account<>'Vendor'";
                        SearchCR = SearchCR + " and PartyID=" + partyID + " and Account<>'Vendor'";
                    }

                }


            }
            else
            {
                SearchSt = SearchSt + " and AID=" + AID + "";
                SearchStA = SearchStA + " and  AID=" + AID + "";
                SearchDR = SearchDR + "  and AID=" + AID + "";
                SearchCR = SearchCR + " and AID=" + AID + "";
            }


            if (fromdate != "")
            {
                SearchSt = SearchSt + " and trDate>='" + dateformat(fromdate) + "'";
                SearchStA = SearchStA + " and trDate>='" + dateformat(fromdate) + "'";
                SearchDR = SearchDR + "  and trDate>='" + dateformat(fromdate) + "'";
                SearchCR = SearchCR + " and trDate>='" + dateformat(fromdate) + "'";

            }
            if (todate != "")
            {
                SearchSt = SearchSt + " and trDate<='" + dateformat(todate).AddDays(1) + "'";
                SearchStA = SearchStA + " and trDate<='" + dateformat(todate).AddDays(1) + "'";
                SearchDR = SearchDR + "  and trDate<='" + dateformat(todate).AddDays(1) + "'";
                SearchCR = SearchCR + " and trDate<='" + dateformat(todate).AddDays(1) + "'";
            }

            if (head != "")
            {
                SearchSt = SearchSt + " and Head='" + head + "'";
                SearchStA = SearchStA + " and Head='" + head + "'";
                SearchDR = SearchDR + "  and Head='" + head + "'";
                SearchCR = SearchCR + " and Head='" + head + "'";
            }

            SearchSt = SearchSt + " order by CAID desc";
            sdr = objut.GetDataReader(SearchSt);
            while (sdr.Read())
            {
                AccountManager obj = new AccountManager();
                obj.CAID = sdr["CAID"].ToString();
                obj.Account = sdr["Account"].ToString();
                obj.AccountName = sdr["AccountName"].ToString();
                obj.PartyName = sdr["PartyName"].ToString();
                obj.TrDate = string.Format("{0:dd/MM/yyyy}", sdr["TrDate"]);
                obj.AID = sdr["AID"].ToString();
                obj.PartyID = sdr["PartyID"].ToString();
                obj.Head = sdr["Head"].ToString();
                obj.Particulars = sdr["Particulars"].ToString();
                obj.Credit = string.Format("{0:f}", sdr["Credit"]);
                obj.Debit = string.Format("{0:f}", sdr["Debit"]);
                obj.Status = sdr["Status"].ToString();

                objlist.Add(obj);
            }
            sdr.Close();
            sdr.Dispose();
            
        }
        catch (Exception ex)
        {

        }
        return objlist;
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    public static DataTable GetPartyNPartyListDropDown(Int64 BRID,string GetType,int PartyTypeID)
    {
        DataUtility DTutility =new  DataUtility();
        string SPName = "get_PartyValue_API";
        SqlParameter[] param = new SqlParameter[3];
        param[0] = new SqlParameter("@BRID", SqlDbType.BigInt);
        param[0].Value = BRID;
        param[1] = new SqlParameter("@getType", SqlDbType.VarChar, 50);
        param[1].Value = GetType;
        param[2] = new SqlParameter("@PartyType", SqlDbType.Int);
        param[2].Value = PartyTypeID;
        DataTable DT = DTutility.GetDataTableSP(param, SPName);
        return DT;
    }
}