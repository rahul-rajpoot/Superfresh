using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using System.Web.Caching;
using System.Data.SqlClient;
using System.Configuration;
using SmartSoft.QueryStringEncryption;

public partial class ShopingCart_UserControl_HomeContent_CategoryExpandUserControl : System.Web.UI.UserControl
{
    int count = 0;
    int count2 = 0;
    int countprimary = 0;
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    DataUtility objDUT = new DataUtility();
    StringBuilder objstr = new StringBuilder();
    string arrow = string.Empty;
    string CryptoKey = ConfigurationManager.AppSettings["CryptoKey"].ToString();
    string Webroot = ConfigurationManager.AppSettings["webRoot"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        StringBuilder Strb = new StringBuilder();
        if (Page.IsPostBack == false)
        {
            try
            {
                objstr = objstr.Remove(0, objstr.Length);
                string str;
                string strsql1 = "select categoryid,categoryname,('Category/'+caturl+'/'+cast(categoryid as varchar) )as url from category where active=1 and parentid=0 and inNavigation=1  order by categoryid asc";
                DataSet ds = new DataSet();
                SqlDataAdapter da = new SqlDataAdapter(strsql1, con);
                da.Fill(ds);
                DataTable dtvalid = ds.Tables[0];
                if (dtvalid.Rows.Count > 0)
                {

                    BuildTree(ds.Tables[0]);
                }
                else
                {
                    objstr = objstr.Append(0);
                }

                sidebarContainer2.Text = objstr.ToString();
            }
            catch (Exception excep)
            {

            }
        }
    }
    public void BuildTree(DataTable dt)
    {

        objstr.Append("<ul   class='level1'>");

        foreach (DataRow dr in dt.Rows)
        {
            //if (count != 0)
            //{
            //    objstr.Append("</li>");
            //}

            TreeNode tn = new TreeNode();
            if (dt != null)
            {
                count = count = 1;
                if (Convert.ToInt32(objDUT.GetScalar("select count(*) from category where parentid='" + dr["categoryid"] + "' ")) > 0)
                {
                    objstr.Append("  <li class='submenu' ><a href='"+Webroot+"/" + dr["url"].ToString() + "' onclick='return getvalue(" + dr["categoryid"].ToString() + ");'><span>" + dr["categoryname"].ToString() + "</span></a> ");
                }
                else
                {
                    objstr.Append("  <li  ><a href='"+Webroot +"/" + dr["url"].ToString() + "' onclick='return getvalue(" + dr["categoryid"].ToString() + ");'><span>" + dr["categoryname"].ToString() + "</span></a> ");
                }



            }
            if (Convert.ToInt32(objDUT.GetScalar("select count(*) from category where parentid='" + dr["categoryid"] + "' ")) > 0)
            {
                PopulateSubLevel(dr["categoryid"].ToString());
            }
        }
        objstr.Append("  <li  ><a href='http://tjewels.alpsoftech.com/Category/Combo/00' onclick='return getvalue();'><span>All Combo</span></a> ");
        objstr.Append("</ul>");
        //sidebarContainer.InnerHtml = objstr.ToString();
    }
    private void PopulateSubLevel(string parentid)
    {
        countprimary = 0;
        string strsql2 = "select categoryid,categoryname,('Category/'+caturl+'/'+cast(categoryid as varchar) )as url from category where active=1 and inNavigation=1 and parentid in(" + parentid + ") order by categoryid asc ";
        DataSet ds1 = new DataSet();
        SqlDataAdapter da = new SqlDataAdapter(strsql2, con);
        da.Fill(ds1);
        DataTable dt1 = ds1.Tables[0];
        if (dt1.Rows.Count > 0)
        {

            objstr.Append("<ul class='level2'  >");
            countprimary = 1;
        }
        else
        {
            if (count != 1)
            {
                objstr.Append("</li></ul></li>");
            }
        }
        foreach (DataRow dr in ds1.Tables[0].Rows)
        {
            count2 = 0;

            if (dt1 != null)
            {
                count2 = count2 + 1;
                if (Convert.ToInt32(objDUT.GetScalar("select count(*) from category where parentid='" + dr["categoryid"] + "' ")) > 0)
                {
                    objstr.Append("<li class='submenu' ><a  href=' " + Webroot + "/" + dr["url"].ToString() + "' onclick='return getvalue(" + dr["categoryid"].ToString() + ");'>" + dr["categoryname"].ToString() + "</a>");
                }
                else
                {
                    objstr.Append("  <li  ><a href='" + Webroot + "/" + dr["url"].ToString() + "' onclick='return getvalue(" + dr["categoryid"].ToString() + ");'><span>" + dr["categoryname"].ToString() + "</span></a> ");

                }
            }
            if (Convert.ToInt32(objDUT.GetScalar("select count(*) from category where parentid='" + dr["categoryid"] + "' ")) > 0)
            {
                PopulateSubSubLevel(dr["categoryid"].ToString());
            }
        }
        if (count != 1)
        {
            objstr.Append("</ul></li>");
        }
        else
        {
            if (countprimary != 0)
            {
                objstr.Append("</li></ul></li>");
                countprimary = 0;
            }
            else
            {
                objstr.Append("</li>");
            }
        }
    }
    private void PopulateSubSubLevel(string parentid)
    {
        countprimary = 1;
        string strsql2 = "select categoryid,categoryname ,('Category/'+caturl+'/'+cast(categoryid as varchar) )as url from category where active=1 and inNavigation=1 and parentid in(" + parentid + ") order by categoryid asc ";
        DataSet ds1 = new DataSet();
        SqlDataAdapter da = new SqlDataAdapter(strsql2, con);
        da.Fill(ds1);

        DataTable td2 = ds1.Tables[0];
        if (td2.Rows.Count > 0)
        {
            count = count + 1;
            count2 = count2 + 1;
            objstr.Append("<ul  class='level3'  >");

        }
        else
        {
            if (count2 != 1)
            {
                objstr.Append("</li></ul></li>");
            }



        }

        foreach (DataRow dr in ds1.Tables[0].Rows)
        {


            if (td2 != null)
            {

                objstr.Append("<li ><a  href='" + Webroot + "/" + dr["url"].ToString() + "' onclick='return getvalue(" + dr["categoryid"].ToString() + ");'>" + dr["categoryname"].ToString() + "</a></li>");

            }

            if (Convert.ToInt32(objDUT.GetScalar("select count(*) from category where parentid='" + dr["categoryid"] + "' ")) > 0)
            {
                PopulateSubSubLevel(dr["categoryid"].ToString());
            }
        }



        objstr.Append("</ul></li>");
    }

}