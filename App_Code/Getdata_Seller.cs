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
using Currency;

/// <summary>
/// Summary description for Getdata_Seller
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
[System.Web.Script.Services.ScriptService]
public class Getdata_Seller : System.Web.Services.WebService {


    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    SqlDataReader sdr;
    DateTime Test;
    public Getdata_Seller () {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2].ToString());
    }

    /// <summary>
    /// Calender Picker Values Seprate into From and To in Number Format 
    /// Ex:- July 8, 2014 - August 6, 2014 
    /// From => 07/08/2014
    /// To => 08/08/2014
    /// </summary>
    /// <param name="date">string</param>
    /// <returns>Array</returns>
    /// <example>[0]= From </example>
    ///  <example>[1]= To </example>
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

    [WebMethod]
    public List<ProductOrderToday> geVoucherSoping(string loginid)
    {
        sdr = null;
        string st = null;
        st = " select  top 5 isnull(catalogimage,'../CompanyImages/0.jpg') as catalogimage,  me, '1000' as gbp,((1000*me/100)*20/100) as lrp, ((1000*me/100)*50/100) as cashback from category c inner join catalog cg on cg.catalogid=c.categoryid order by categoryid desc ";
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday listv = new ProductOrderToday();
                listv.GBP = string.Format("{0:f}", sdr["gbp"]);
                listv.LRP = string.Format("{0:f}", sdr["lrp"]);
                listv.Icon = sdr["catalogimage"].ToString();
                listv.CashBack = string.Format("{0:f}", sdr["cashback"]);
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
    public List<ProductOrderToday> geLoyileltySoping(string loginid)
    {
        sdr = null;
        string st = null;

        st = "  select  top 4  profileimage, '1000' as gbp,((1000*msp/100)*20/100) as lrp, ((1000*msp/100)*50/100) as cashback from merchant_master where isnull(block,0)=0 order by mid desc ";
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday listv = new ProductOrderToday();
                listv.GBP = string.Format("{0:f}", sdr["gbp"]);
                listv.LRP = string.Format("{0:f}", sdr["lrp"]);
                //listv.orderno = sdr["name"].ToString();
                listv.Icon = sdr["profileimage"].ToString();
                listv.CashBack = string.Format("{0:f}", sdr["cashback"]);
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

    [WebMethod(EnableSession = true)]
    public List<AutoShip_Message> AutoSAhipPopup(string regno)
    {

        List<AutoShip_Message> AutoshipMsgList = new List<AutoShip_Message>();
        string Discriptionstatus = Utility.GetAutoshipStatus(Convert.ToInt64(regno), "Balance");

        AutoShip_Message autoshipItem = new AutoShip_Message();
        if (Discriptionstatus == "0")
        {
            autoshipItem.viewstatus = "0";
        }
        else
        {
            autoshipItem.viewstatus = "1";
        }
        double Total_amount = Convert.ToDouble(objDUT.GetScalar("Select isnull(Limits,0) from Settings where sid=31 and Caption='AutoShip'"));
        double Purchase_amount = 0.0;
        try
        {
            Purchase_amount = Convert.ToDouble(objDUT.GetScalar("Select    isnull(Sum(TotalAmount),0) as 'PurchaseAmount'   from product_Order   where Status=1 and PaymentStatus=1 and regno='" + regno + "'    group by regno ,   datepart(mm,orderdate), datepart(yy,orderdate)     having datepart(mm,orderdate) = datepart(mm,getdate()) and datepart(yy,orderdate) =  datepart(yy,getdate())"));
        }
        catch (Exception excep)
        {
            Purchase_amount = 0.0;
        }
        string img = Convert.ToString(objDUT.GetScalar("sELECT ProfileImage   FROM Member_master where regno='" + regno + "'"));
        autoshipItem.MemPic = img;
        autoshipItem.Discription = @"" + Discriptionstatus + "<br/><strong><u>Purchase Amount</u> : " + Currency.CurrencySettings._CurrencySymbol() + "&nbsp;" + string.Format("{0:f}", CurrencySettings._ConvertCurrency(Purchase_amount)) + "</strong> <br/><strong><u>Remaining  Amount</u> : " + CurrencySettings._CurrencySymbol() + " &nbsp;" + string.Format("{0:f}", CurrencySettings._ConvertCurrency(Total_amount - Purchase_amount)) + "</strong>  <br/><a href='AutoShipProductList.aspx' style='color:#ccc'>Purchase Product</a>";
        AutoshipMsgList.Add(autoshipItem);
        return AutoshipMsgList;
    }

    [WebMethod]
    public List<Req_MemberDetail> TransactionBalance(string RequestID, string fromdate, string todate, string wallettype, string transactintype)
    {
        List<Req_MemberDetail> reqmemevoucherlist = new List<Req_MemberDetail>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[5];
            param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 50);
            param[0].Value = RequestID;
            param[1] = new SqlParameter("@fromdate", SqlDbType.VarChar, 50);
            if (fromdate == "")
            {
                param[1].Value = fromdate;
            }
            else
            {
                param[1].Value = DateFormat(fromdate);
            }
            param[2] = new SqlParameter("@todate", SqlDbType.VarChar, 50);
            if (todate == "")
            {
                param[2].Value = todate;
            }
            else
            {
                param[2].Value = DateFormat(todate);
            }
            param[3] = new SqlParameter("@wallettype", SqlDbType.VarChar, 50);
            param[3].Value = wallettype;
            param[4] = new SqlParameter("@transactintype", SqlDbType.VarChar, 50);
            param[4].Value = transactintype;
            sdr = objDUT.GetDataReaderSP(param, "Sp_getbalance");
            while (sdr.Read())
            {
                Req_MemberDetail MemRequestedEvoucher = new Req_MemberDetail();

                MemRequestedEvoucher.name = string.Format("{0:f}", Convert.ToDouble(sdr["cf"].ToString()));
                MemRequestedEvoucher.noepin = string.Format("{0:f}", Convert.ToDouble(sdr["netBal"].ToString()));
                MemRequestedEvoucher.price = string.Format("{0:f}", Convert.ToDouble(sdr["credit"].ToString()));
                MemRequestedEvoucher.amount = string.Format("{0:f}", Convert.ToDouble(sdr["debit"].ToString()));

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
    public List<Catalog> GetCatalog(string catalogid)
    {

        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catalogid == "0")
        {
            Query = "  select catalogid,catalogname from catalog where Active=1 order by catalogname asc";
        }
        else
        {
            Query = "  select catalogid,catalogname from catalog where Active=1 and catalogid='" + catalogid + "' order by catalogname asc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Int32.Parse(sdr["catalogid"].ToString());
            catalogitem.catalogname = sdr["catalogname"].ToString();
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }




    [WebMethod]
    public List<Catalog> GetCategory( string catlogname)
    {

        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catlogname == "0")
        {
            Query = "  select categoryid,categoryname from category where Active=1 order by categoryname asc";
        }
        else
        {
            Query = " select  categoryname,categoryid from category c, catalog ct where c.categoryid=ct.catalogid and c.Active=1   and CATALOGNAME like '%" + catlogname + "%'";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Int32.Parse(sdr["categoryid"].ToString());
            catalogitem.catalogname = sdr["categoryname"].ToString();
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }

    [WebMethod]
    public List<string> GetAutoMerchantList(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader(" select  catalogname from catalog where Active=1 and catalogname LIKE '%" + username + "%' order by catalogname asc");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["catalogname"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Merchant Id !!");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }

    [WebMethod]
    public List<Catalog> GetCategorygpblrpcbp(string catlogname, string categoryid)
    {

        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catlogname == "0")
        {
            Query = "  select categoryid,categoryname from category where Active=1 order by categoryname asc";
        }
        else
        {
            Query = "select  '1000' as gbp , (1000*c.me/100)*cbrp/100 as cbrp , (1000*c.me/100)*lrp/100 as lrp from category c ,  catalog ct where c.catalogid=ct.catalogid and ct.catalogname='" + catlogname + "' and  c.categoryid=" + categoryid + "  and ct.active=1";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.changestatus = string.Format("{0:f}",sdr["gbp"]  );
            catalogitem.catalogname = string.Format("{0:f}" ,sdr["cbrp"]) ;
            catalogitem.catStatus =  string.Format("{0:f}" ,sdr["lrp"] );
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }


    [WebMethod]
    public List<Catalog> getResellerdetails(string catlogname, string categoryid)
    {

        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catlogname == "0")
        {
            Query = "  select categoryid,categoryname from category where Active=1 order by categoryname asc";
        }
        else
        {
            Query = "select fname from member_master where MemCode='" + catlogname + "' and fname<>''  and active=1";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.changestatus = sdr["fname"].ToString();
           
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }

    [WebMethod]
    public List<string> GetAutoReselerList(string username, string regno)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select top 10 MemCode from member_master where (MemCode LIKE '%" + username + "%' or loginid like '%" + username + "%')  and regno<>" + regno + " and regno>2 ");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["MemCode"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Customer Id !!");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }



    [WebMethod]
    public List<ProductOrderToday> getProductOrderToday(string loginid, string DateYear, string DateMonth, string orderno, string status, string Invoice, string datefrom, string dateto)
    {
        sdr = null;
        string st = null;
        if (DateYear == "-1")
        {
            DateYear = "";

        }
        if (DateMonth == "-1")
        {
            DateMonth = "";

        }

        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            if (status == "0")
            {
                st = "select pot.totalquantity, Mname=M.lName, pot.mpoid,pot.regno,pot.OrderNo,pot.invno,pot.invdate,pot.orderdate,pot.totalamount as GBP,isnull(pot.LRP,0.00) as lrp, isnull( pot.CashBack,0.00) as CashBack from Product_order pot,member_master M where pot.regno=M.regno and pot.slid='" + loginid + "' ";
            }
            else
            {

                st = "select pot.totalquantity,Mname=M.lName, pot.mpoid,pot.regno,pot.OrderNo,pot.invno,pot.invdate,pot.orderdate,pot.totalamount as GBP,isnull(pot.LRP,0.00) as lrp, isnull( pot.CashBack,0.00) as CashBack from Product_order pot,member_master M where pot.regno=M.regno and pot.slid='" + loginid + "' ";
            }
            if (orderno != "")
            {
                st = st + " and pot.orderno='" + orderno + "' ";
            }
            if (Invoice != "")
            {
                st = st + " and pot.invno='" + Invoice + "' ";
            }
            if (DateYear != "")
            {
                st = st + " and DATEPART(YYYY,pot.invdate)='" + DateYear + "' ";
            }
            if (DateMonth != "")
            {
                st = st + " and pot.payid='" + DateMonth + "' ";
            }
            if (datefrom != "")
            {
                st = st + " and  pot.invdate >='" + dateformat(datefrom) + "' ";
            }
            if (dateto != "")
            {
                st = st + " and  pot.invdate <= '" + dateformat(dateto) + "'  ";
            }
            st = st + " order by pot.mpoid desc ";

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday listv = new ProductOrderToday();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["Mname"].ToString();
                listv.orderno = sdr["orderno"].ToString();
                listv.GBP = string.Format("{0:f}", sdr["GBP"]);
                listv.CashBack = string.Format("{0:f}", sdr["CashBack"]);
                listv.orderdate = string.Format("{0:dd/MM/yyyy}", sdr["orderdate"]);
                listv.LRP = string.Format("{0:f}", sdr["LRP"]);
                listv.noofitems = Convert.ToInt32(sdr["totalquantity"]);
                listv.Paydate = string.Format("{0:dd/MM/yyyy}", sdr["invdate"]);
                // listv.Activeclass = sdr["status"].ToString();
                // listv.oActive = sdr["orderstatus"].ToString();
                listv.Invoice = sdr["invno"].ToString();
                //listv.Activeclass = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                // listv.Packname = Convert.ToInt32(sdr["s"].ToString()) == 1 ? "success" : "warning";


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
    public List<ProductOrderToday> getProductOrderTodaresseller(string loginid, string DateYear, string DateMonth, string orderno, string status, string Invoice, string datefrom, string dateto)
    {
        sdr = null;
        string st = null;
        if (DateYear == "-1")
        {
            DateYear = "";

        }
        if (DateMonth == "-1")
        {
            DateMonth = "";

        }

        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            if (status == "0")
            {
                st = "select pot.totalquantity, Mname=MemCode,(select MemCode  from member_master where regno=pot.slid )  as Snaes, pot.mpoid,pot.regno,pot.OrderNo,pot.invno,pot.invdate,pot.orderdate,pot.totalamount as GBP,isnull(pot.LRP,0.00) as lrp, isnull( pot.CashBack,0.00) as CashBack from Product_order pot,member_master M where pot.regno=M.regno and pot.slid<>0 ";
            }
            else
            {

                st = "select pot.totalquantity,Mname=M.lName, (select MemCode  from member_master where regno=pot.slid )  as Snaes, pot.mpoid,pot.regno,pot.OrderNo,pot.invno,pot.invdate,pot.orderdate,pot.totalamount as GBP,isnull(pot.LRP,0.00) as lrp, isnull( pot.CashBack,0.00) as CashBack from Product_order pot,member_master M where pot.regno=M.regno and pot.slid<>0 ";
            }
            if (orderno != "")
            {
                st = st + " and pot.orderno='" + orderno + "' ";
            }
            if (Invoice != "")
            {
                st = st + " and pot.invno='" + Invoice + "' ";
            }
            if (DateYear != "")
            {
                st = st + " and DATEPART(YYYY,pot.invdate)='" + DateYear + "' ";
            }
            if (DateMonth != "")
            {
                st = st + " and pot.payid='" + DateMonth + "' ";
            }
            if (datefrom != "")
            {
                st = st + " and  pot.invdate >='" + dateformat(datefrom) + "' ";
            }
            if (dateto != "")
            {
                st = st + " and  pot.invdate <= '" + dateformat(dateto) + "'  ";
            }
            st = st + " order by pot.mpoid desc ";

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday listv = new ProductOrderToday();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["Mname"].ToString();
                listv.Activeclass = sdr["Snaes"].ToString();
                listv.orderno = sdr["orderno"].ToString();
                listv.GBP = string.Format("{0:f}", sdr["GBP"]);
                listv.CashBack = string.Format("{0:f}", sdr["CashBack"]);
                listv.orderdate = string.Format("{0:dd/MM/yyyy}", sdr["orderdate"]);
                listv.LRP = string.Format("{0:f}", sdr["LRP"]);
                listv.noofitems = Convert.ToInt32(sdr["totalquantity"]);
                listv.Paydate = string.Format("{0:dd/MM/yyyy}", sdr["invdate"]);
                // listv.Activeclass = sdr["status"].ToString();
                // listv.oActive = sdr["orderstatus"].ToString();
                listv.Invoice = sdr["invno"].ToString();
                //listv.Activeclass = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                // listv.Packname = Convert.ToInt32(sdr["s"].ToString()) == 1 ? "success" : "warning";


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
    public List<inventorylist> getInventlist(string Company, string Category, string dinomation, string value, string condition,string resellerID)
    {
        List<inventorylist> MemberSearchlist = new List<inventorylist>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[7];
            param[0] = new SqlParameter("@catalogid", SqlDbType.Int);
            param[0].Value = Convert.ToInt32(Company);
            param[1] = new SqlParameter("@categoryid", SqlDbType.Int);
            param[1].Value = Convert.ToInt32(Category);
            param[2] = new SqlParameter("@dinomination", SqlDbType.Money);
            param[2].Value = Convert.ToDouble(dinomation);
            param[3] = new SqlParameter("@value", SqlDbType.Int);
            param[3].Value = Convert.ToInt32(value);
            param[4] = new SqlParameter("@type", SqlDbType.VarChar, 30);
            param[4].Value = "query";
            param[5] = new SqlParameter("@condition", SqlDbType.Int);
            param[5].Value = Convert.ToInt32(condition);
            param[6] = new SqlParameter("@resellerID", SqlDbType.BigInt, 8);
            param[6].Value = Convert.ToInt64(resellerID);
            sdr = objDUT.GetDataReaderSP(param, "sp_getResellerinventory");
            while (sdr.Read())
            {
                inventorylist invtry = new inventorylist();
                invtry.mpid = Convert.ToInt32(sdr["imid"].ToString());
                invtry.catalogname = sdr["catalogname"].ToString();
                invtry.categoryname = sdr["categoryname"].ToString();
                invtry.Totalvaue = string.Format("{0:0}", sdr["totalvalue"]);
                invtry.deliverypending = sdr["deliverypending"].ToString();
                invtry.dinomation = Convert.ToDouble(sdr["Dinomination"].ToString());
                invtry.stockvalue = Convert.ToInt32(string.Format("{0:0}",sdr["qtyinstock"]));
                invtry.ordervalue = Convert.ToInt32(string.Format("{0:0}",sdr["qtyonorder"]));
                invtry.inhandvalue = Convert.ToInt32(string.Format("{0:0}",sdr["qtyinhand"]));

                MemberSearchlist.Add(invtry);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
            LogException.WriteToLog(exce);
        }
        return MemberSearchlist;
    }
    [WebMethod]
    public List<inventorylist> GetDinomation(int pmid)
    {
        sdr = null;
        string Query = null;
        List<inventorylist> Lotlist = new List<inventorylist>();
        if (pmid <= 0)
        {
            Query = "select distinct dinomination from inventory_master";
        }
        else
        {
            Query = "select distinct dinomination from inventory_master where imid=" + pmid + "";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            inventorylist LotItem = new inventorylist();
            LotItem.mpid = Convert.ToInt32(string.Format("{0:0}",sdr["dinomination"]));
            LotItem.dinomation = Convert.ToDouble(sdr["dinomination"].ToString());
            Lotlist.Add(LotItem);
        }
        return Lotlist;
    }
}
