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
/// Summary description for getdata
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 


[System.Web.Script.Services.ScriptService]
public class ecomerce : System.Web.Services.WebService
{
    DataUtility objDUT = new DataUtility();

    Utility objUT = new Utility();
    SqlDataReader sdr;
    SMS sms = new SMS();

    public ecomerce()
    {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

    [WebMethod]
    public List<Catalog> GetCatalogList5th(int catalogid)
    {
        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catalogid <= 0)
        {
            Query = "select c.categoryname,c.categoryid,imgurl=replace(imgurl,'~','..') from category c,categoryimage_master cm where c.categoryid=cm.cid and c.Active=1 and c.paircategory=1 order by categoryid asc ";
        }

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Convert.ToInt32(sdr["categoryid"].ToString());
            catalogitem.catalogname = sdr["categoryname"].ToString();
            catalogitem.catimage = sdr["imgurl"].ToString() == "" ? "../categoryimage/no-image-available-picture-coming-450w-349150493.jpg" : sdr["imgurl"].ToString();
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }

    [WebMethod]
    public List<Catalog> GetProduct5th(int catalogid)
    {
        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catalogid > 0)
        {
            Query = "select distinct pm.pid,pm.pname,pim.imgurl,pm.categoryid from product_master pm,productimage_master pim where pm.categoryid=" + catalogid + " and pm.pid=pim.pid and pim.defaultimg=1 and pm.pactive=1 order by pm.pid desc";
        }

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Convert.ToInt32(sdr["pid"].ToString());
            catalogitem.catalogname = sdr["pname"].ToString();
            catalogitem.catimage = sdr["imgurl"].ToString();
            catalogitem.catStatus = sdr["categoryid"].ToString();
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }

    [WebMethod]
    public List<Catalog> GetCatalogListreward(int catalogid)
    {
        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catalogid <= 0)
        {
            Query = "select c.categoryname,c.categoryid,imgurl=replace(imgurl,'~','..') from category c,categoryimage_master cm where c.categoryid=cm.cid and c.Active=1 and c.rewardCat=1 order by categoryid asc ";
        }

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Convert.ToInt32(sdr["categoryid"].ToString());
            catalogitem.catalogname = sdr["categoryname"].ToString();
            catalogitem.catimage = sdr["imgurl"].ToString() == "" ? "../categoryimage/no-image-available-picture-coming-450w-349150493.jpg" : sdr["imgurl"].ToString();
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }

    [WebMethod]
    public List<Catalog> GetProductreward(int catalogid)
    {
        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catalogid > 0)
        {
            Query = "select distinct pm.pid,pm.pname,pim.imgurl,pm.categoryid from product_master pm,productimage_master pim where pm.categoryid=" + catalogid + " and pm.pid=pim.pid and pim.defaultimg=1 and pm.pactive=1 order by pm.pid desc";
        }

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Convert.ToInt32(sdr["pid"].ToString());
            catalogitem.catalogname = sdr["pname"].ToString();
            catalogitem.catimage = sdr["imgurl"].ToString();
            catalogitem.catStatus = sdr["categoryid"].ToString();
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }

    [WebMethod]
    public List<ProductOrderToday> GetBranchListAll(string BRID)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        //try
        //{
            string st = "";
            if (Convert.ToInt32(BRID) > 0)
            {
                st = "select b.brid,b.brname,d.StateName,b.ContactPerson,b.mobileno,b.tin,b.braddress,b.emailid from Branch_master b, State d where b.sid = d.sid and b.bractive = 1 and franchisee=4 and onlinestore = 0 and b.brid=" + BRID + " and  b.bractive=1 order by b.brname asc";
            }
            else
            {
                st = "select b.brid,b.brname,d.StateName,b.ContactPerson,b.mobileno,b.tin,b.braddress,b.emailid from Branch_master b, State d where b.sid = d.sid and b.bractive = 1 and franchisee=4 and onlinestore = 0 order by b.brname asc";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.Username = sdr["brid"].ToString();
                mail.Icon = sdr["brname"].ToString();
                mail.Activeclass = sdr["ContactPerson"].ToString();
                mail.changestatus = sdr["braddress"].ToString();
                mail.Invoice = sdr["mobileno"].ToString();
                mail.gp2 = sdr["stateName"].ToString();
                mail.GBP = sdr["tin"].ToString();
                mail.gp1 = sdr["emailid"].ToString();
                Requestlist.Add(mail);
            }
        //}
        //catch (Exception ex)
        //{

        //}
        return Requestlist;
    }

}
