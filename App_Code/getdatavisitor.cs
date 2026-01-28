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
/// Summary description for getdatavisitor
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
 [System.Web.Script.Services.ScriptService]
public class getdatavisitor : System.Web.Services.WebService {

    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    SqlDataReader sdr;
    DateTime Test;
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
     
    //------------- Get account balance
    SqlCommand cmd = new SqlCommand();
   protected string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRoot"];

    public getdatavisitor () {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

    [WebMethod]
    public string HelloWorld() {
        return "Hello World";
    }

    [WebMethod]
    public List<Product_Master> GetAllProduct(string PID)
    {
      //  int productid=Convert.ToInt32(PID);

        string productid=PID;

        sdr = null;
        string Query = null;
        List<Product_Master> getallproductlist = new List<Product_Master>();
        if(productid =="0")
        {
            Query = "select  pm.pid, left(pm.pname,26)+'..' as pname,(replace(replace( pm.pname,'/','_'),'.','/-')+'@'+cast(pm.pid as varchar)) as prodname, pm.pcode,saveamt=cast(pm.mrp-pm.dp as decimal(18,2)),cast(pm.bv as decimal(18,2)) as bv,cast(pm.MRP as decimal(18,2)) as mrp,cast(DP as decimal(18,2))as DP ,pm.shortdesc, imgurl=('http://The  healthcares.alpssoftech.us/'+replace (replace(isnull((select pf.imgurl from productimage_master pf where pf.pid=pm.pid and pf.defaultimg=1) ,'images/no_image.png'),'~//','../'),'//','/')),url=replace(replace((pm.producturl),'/','_'),'.','_')+'@'+cast(pm.pid as varchar(20)) from product_master pm  where pm.pid>0  and pm.companyapproved = 1 and pm.pactive=1 ";
        }
        else
        {
            productid=productid.Replace('_', ',');

            Query = "select  pm.pid, pm.pname as pname,(replace(replace( pm.pname,'/','_'),'.','/-')+'@'+cast(pm.pid as varchar)) as prodname, pm.pcode,saveamt=cast(pm.mrp-pm.dp as decimal(18,2)),cast(pm.bv as decimal(18,2)) as bv,cast(pm.MRP as decimal(18,2)) as mrp,cast(DP as decimal(18,2))as DP ,pm.shortdesc, imgurl=('http://The  healthcares.alpssoftech.us/'+replace (replace(isnull((select pf.imgurl from productimage_master pf where pf.pid=pm.pid and pf.defaultimg=1) ,'images/no_image.png'),'~//','../'),'//','/')),url=replace(replace((pm.producturl),'/','_'),'.','_')+'@'+cast(pm.pid as varchar(20)) from product_master pm  where pm.pid>0  and pm.companyapproved = 1 and pm.pactive=1  and pm.pid in(" + productid + ") ";
        }

        Query+="order by newid()";

        sdr = objDUT.GetDataReader(Query);
        while(sdr.Read())
        {
            Product_Master getallproduct = new Product_Master();
            getallproduct.pid = sdr["pid"].ToString();
            getallproduct.Pimage =sdr["imgurl"].ToString();
            getallproduct.pName = sdr["pname"].ToString();
            getallproduct.price = sdr["DP"].ToString();
            getallproduct.mrp =Convert.ToDouble(sdr["mrp"].ToString());
            getallproduct.bv =Convert.ToDouble(sdr["bv"].ToString());

         //   int savevalue=Convert.ToInt32(sdr["mrp"].ToString())-Convert.ToInt32(sdr["DP"].ToString());
            getallproduct.offered_price=Convert.ToDouble(sdr["saveamt"].ToString());

            getallproduct.productURL=sdr["url"].ToString();
           
            getallproductlist.Add(getallproduct);
        }
        return getallproductlist;
    }

    [WebMethod]
    public int getInventory(int Brid, int Pid, String QueryType)
    {
        DataUtility objDUT = new DataUtility();

       int brid2 = Convert.ToInt32(objDUT.GetScalar("select brid from branch_master where onlinestore=1 and franchisee=0").ToString());

        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
       
        //------------- Get account balance
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = "Sp_GetInventory";
        cmd.Connection = con;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Brid", brid2);
        cmd.Parameters.AddWithValue("@Pid", Pid);
        cmd.Parameters.AddWithValue("@QueryType", QueryType);
        SqlParameter strP = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        strP.Direction = ParameterDirection.Output;
        cmd.Parameters.Add(strP);
        con.Open();
        SqlDataReader sdr = cmd.ExecuteReader();
        int Inventory = Convert.ToInt32(strP.Value.ToString());
        con.Close();
        return Inventory;
    }


   [WebMethod(EnableSession=true)]
    public int userlogin(string Username, string Pass)
    {

        string cPass="";
        string Query = "Select L.Regno , L.Password, L.loginid ,L.memcode, L.MemCode ,L.ePassword ,L.lastlogin ,L.Rlevel  From member_Login L, Member_master M  where M.regno=L.regno and (L.loginid=@loginid or M.MemCode=@loginid) and L.Password=@password and M.active=1 and isnull(isblocked,0)=1 ";
        cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = Query;
        cmd.Parameters.AddWithValue("@loginid", Username);
        cmd.Parameters.AddWithValue("@password", Pass);
        con.Open();
        sdr = cmd.ExecuteReader();
        if(sdr.HasRows)
        {
            while(sdr.Read())
            {
                MemberUser member = new MemberUser();

                string abc=sdr["Rlevel"].ToString();
                Session["VRLevel"] = sdr["Rlevel"].ToString();
                Session["VMaxReg"] = sdr["Regno"].ToString();
                Session["VMloginid"] = sdr["loginid"].ToString();
                Session["Vlastlogin"] = sdr["lastlogin"].ToString();
                cPass = sdr["Password"].ToString();

                member.lastLogin = sdr["lastlogin"].ToString();
                member.RandomID = sdr["MemCode"].ToString();
                member.MemCode = sdr["memcode"].ToString();
                member.Regno = Convert.ToInt64(Session["VMaxReg"].ToString());
                member.UserName = Session["VMloginid"].ToString();

                Session["Vmember"] = member;
                HttpContext.Current.Session["Vsa"] = Session["VMaxReg"];


            }

            if(cPass == Pass)
            {
                string str = "update member_login set lastlogin = '" + IndianTime.GetIndianTime() + "' where regno='" + Session["VMaxReg"].ToString() + "'";

                int maxreg=Convert.ToInt32(Session["VMaxReg"].ToString());

                return maxreg;

            }
            else
            {
                return 0;
            }
        }
        else
        {
            return 0;
        }


    }

  
    
}
