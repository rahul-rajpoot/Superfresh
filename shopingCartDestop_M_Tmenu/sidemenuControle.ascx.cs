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
 

public partial class shopingCartDestop_M_Tmenu_sidemenuControle : System.Web.UI.UserControl
{
    int count = 0;
    int count2 = 0;
    int countprimary = 0;
    string webRootcart = System.Configuration.ConfigurationManager.AppSettings["webRoot"];
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    DataUtility objDUT = new DataUtility();
    StringBuilder objstr = new StringBuilder();
    string arrow = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            try
            {

                string strsql1 = "select top 10 categoryid,categoryname,displayorderinmenu,('Catgory/'+caturl+'/'+cast(categoryid as varchar) )as url from category where active=1 and ( parentid=0 ) and inNavigation=1   and displayorderinmenu=0  order by displayorderinmenu asc";
                DataSet ds = new DataSet();
                SqlDataAdapter da = new SqlDataAdapter(strsql1, con);
                da.Fill(ds);


                BuildTree(ds.Tables[0]);
                //GetMenudata();
            }
            catch (Exception excep)
            {

            }
        }
    }
    public void BuildTree(DataTable dt)
    {


        objstr.Append("<ul>");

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

                objstr.Append("<li class='has-sub' ><a class='level-top' href='" + dr["url"].ToString() + "' onclick='return getvalue(" + dr["categoryid"].ToString() + ");'><span>" + dr["categoryname"].ToString() + "</span></a> ");




            }
            PopulateSubLevel(dr["categoryid"].ToString());
        }
        objstr.Append("</ul>");
        objstr.Append("<ul class='sf-menu sf-js-enabled sf-arrows' id='nav1'>");
        objstr.Append(" <li class='level0 nav-1 first level-top parent' ><center><a href='" + webRootcart + "viewallproduct.aspx' onclick='return getvalue();'><span><b>View All</b></span></a></center></li> ");
        objstr.Append("</ul>");
        //objstr.Append(sere);
        sidebarContainer.InnerHtml = objstr.ToString();
    }
    private void PopulateSubLevel(string parentid)
    {
        countprimary = 0;
        //string strsql2 = "select categoryid,categoryname,('Catgory/'+caturl+'/'+cast(categoryid as varchar) )as url from category where active=1 and inNavigation=1 and onHome=1  and parentid in(" + parentid + ") order by categoryid asc ";
        string strsql2 = "select top 5 categoryid,categoryname,('Catgory/'+caturl+'/'+cast(categoryid as varchar) )as url from category where active=1 and parentid in(" + parentid + ") and inNavigation=1  order by categoryname asc";
        
        DataSet ds1 = new DataSet();
        SqlDataAdapter da = new SqlDataAdapter(strsql2, con);
        da.Fill(ds1);
        DataTable dt1 = ds1.Tables[0];
        if (dt1.Rows.Count > 0)
        {

            objstr.Append("   <ul>");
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

                objstr.Append("<li class='current'><a  href='" + dr["url"].ToString() + "' onclick='return getvalue(" + dr["categoryid"].ToString() + ");'>" + dr["categoryname"].ToString() + "</a>");
            }

         PopulateSubSubLevel(dr["categoryid"].ToString());
        }
        if (count != 1)
        {
            objstr.Append("</li></ul></li>");
        }
        else
        {
            if (countprimary != 0)
            {
                objstr.Append("</li></ul>");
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
      //  string strsql2 = "select categoryid,categoryname,('Catgory/'+caturl+'/'+cast(categoryid as varchar) )as url from category where active=1 and inNavigation=1 and onHome=1 and parentid in(" + parentid + ") order by categoryid asc ";
        string strsql2 = "select top 5 categoryid,categoryname,('Catgory/'+caturl+'/'+cast(categoryid as varchar) )as url from category where active=1 and parentid in(" + parentid + ") and inNavigation=1  order by categoryname asc";
        DataSet ds1 = new DataSet();
        SqlDataAdapter da = new SqlDataAdapter(strsql2, con);
        da.Fill(ds1);

        DataTable td2 = ds1.Tables[0];
        if (td2.Rows.Count > 0)
        {
            count = count + 1;
            count2 = count2 + 1;
            objstr.Append("   <ul>");

        }
        else
        {
            if (count2 != 1)
            {
                objstr.Append("</li></ul>");
            }



        }

        foreach (DataRow dr in ds1.Tables[0].Rows)
        {


            if (td2 != null)
            {
                objstr.Append("<li class='current'><a  href='" + dr["url"].ToString() + "' onclick='return getvalue(" + dr["categoryid"].ToString() + ");'>" + dr["categoryname"].ToString() + "</a>");

            }

            PopulateSubSubLevel(dr["categoryid"].ToString());
        }

    }
}