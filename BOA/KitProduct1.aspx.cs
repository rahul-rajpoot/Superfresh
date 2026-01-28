using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using AjaxControlToolkit;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Specialized;

public partial class BOA_KitProduct : System.Web.UI.Page
{
    SqlDataReader sdr;
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
      
    }
    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlCatalogServices(string knownCategoryValues, string category)
    {
        DataUtility objDut = new DataUtility();
        DataTable catalogdt = new DataTable();
        string strcatalog = "select * from catalog where active=1";
        catalogdt = objDut.GetDataTable(strcatalog);
        List<CascadingDropDownNameValue> catalog = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in catalogdt.Rows)
        {
            string catalogid = dr["catalogid"].ToString();
            string catalogname = dr["catalogname"].ToString();
            catalog.Add(new CascadingDropDownNameValue(catalogname, catalogid));
        }
        return catalog.ToArray();
    }

    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public List<Category> GetCategory(Category_param category)
    {

         sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        if (category.categoryid <= 0)
        {
            Query = "  select cid , Catname from category where Active=1 order by Catname asc";
        }
        else
        {
            Query = "  select cid , Catname from category where Active=1 and cid='" + category.categoryid + "' order by Catname asc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Category categoryitem = new Category();
            categoryitem.categoryid = Int32.Parse(sdr["cid"].ToString());
            categoryitem.catname = sdr["Catname"].ToString();
            categorylist.Add(categoryitem);
        }
        return categorylist;
    }
   
}