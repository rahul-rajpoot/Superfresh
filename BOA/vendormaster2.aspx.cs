using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.Services;
using System.Data.SqlClient;
public partial class BOA_vendormaster2 : System.Web.UI.Page
{
    DataUtility objdata = new DataUtility();

    protected void Page_Load(object sender, EventArgs e)
    {

    }
    [WebMethod]
    public static int  insertdata(decimal vcost , decimal shipchrge, string  remark, string panme , int unit, decimal vprice , int vendor, decimal  comison )
    {


      
        DataUtility  objdut = new DataUtility();

            // SAVE VENDOR PRODUCT According to their settings
            int pid = Convert.ToInt32(objdut.GetScalar("select Pid from product_master where pname='" + panme  + "' and pActive=1").ToString());
            int Count = Convert.ToInt32(objdut.GetScalar("select count(*) from Vendor_Product_Master where pid=" + pid + " and vid=" + vendor + " ").ToString());
            if (0 > 0)
            {
               
                return 0;
            }
            else
            {
                double MRP = Convert.ToDouble(objdut.GetScalar("select MRp from product_master where pid=" + pid + "").ToString());
                string query = @"insert into Vendor_Product_Master(vid, catid, scid, pid,UID,vendorcost,handlingcharge,MRP,productname,DP,commission,remark,active) values (  " + vendor + ",0,0,  " + pid + " ," + unit + " ," + vcost + " , " + shipchrge + ", " + MRP + ",'" + panme + "',0," + comison + " ,'" + remark + "',1)";
                
                int Result = objdut.ExecuteSql(query);
                return 1;
            }                          
     
    }
    



    [WebMethod]
    public static List<vendordetails>  bindvendor()
    {
        DataUtility objdata = new DataUtility();
        List<vendordetails> lst = new List<vendordetails>();
        vendordetails objven = new vendordetails();

        string str = "select vid,vname from vendor_master ";
        DataTable dt = objdata.GetDataTable(str);

        objven.vid = dt.Rows[0]["vid"].ToString();
        objven.vname = dt.Rows[0]["vname"].ToString();
        lst.Add(objven);
        return lst;
     }


    [WebMethod]
    public static List<vendordetails> bindproduct(string product)
    {
        DataUtility objdata = new DataUtility();
        List<vendordetails> lst = new List<vendordetails>();
       

        string str = "select pname from product_master where pname like '%"+product+"%' ";
        DataTable dt = objdata.GetDataTable(str);
        if(dt.Rows.Count>0)
        {
            for(int i=0 ;i<dt.Rows.Count ;i++)
            {
                vendordetails objven = new vendordetails();
                objven.pname = dt.Rows[0]["pname"].ToString();
                lst.Add(objven);
            }
           
            return lst;
        }
        return lst; 
    }

    [WebMethod]
    public static List<string> GetAutoCompleteData2(string username)
    {
        DataUtility objDUT = new DataUtility();
        SqlDataReader sdr;
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select DISTINCT top 10  pname from product_master where pname like '%" + username + "%'  ");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["pname"].ToString());
            }
        }
        else
        {
            result.Add("Invalid product");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }
  

    //----commision---//
    [WebMethod]
    public static decimal bindcommision(decimal commission, decimal vcost)
    {
        DataUtility objdata = new DataUtility();
        List<vendordetails> lst = new List<vendordetails>();
        vendordetails objven = new vendordetails();
        decimal y = (commission * vcost) / 100;      
        return  y ;
    }
    //----shipcharge---//
    [WebMethod]
    public static decimal bindshipping(decimal vcost, decimal shipchrge)
    {    
        decimal ship = (vcost * shipchrge) / 100;
        return ship;

    }


    //---venderprice------//
    [WebMethod]
    public static decimal  vprice(decimal shipcharge, decimal vcost )
    {
        decimal ship = (vcost * shipcharge) / 100;
        decimal vendorprice = ship + vcost;
        return vendorprice;
     }

    [WebMethod]
    public static List<vendordetails>  unittype()
    {
        DataUtility objdata = new DataUtility();
        List<vendordetails> lst = new List<vendordetails>();
       

        string str = "select uid,u_code from unit_master  ";
        DataTable dt = objdata.GetDataTable(str);
        if(dt.Rows.Count>0)
        {
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                vendordetails objven = new vendordetails();
                objven.uid = dt.Rows[i]["uid"].ToString();
                objven.u_code = dt.Rows[i]["u_code"].ToString();
                lst.Add(objven);
                              
            }
           
        }

        return lst;


    }

    
}