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
using System.ServiceModel;
using System.Web.Services;
using SmartSoft.QueryStringEncryption;
public partial class UserControl_FooterContent_Footer : System.Web.UI.UserControl
{
    DataUtility objDUT = new DataUtility();
    string CryptoKey;
    string webroot;
    StringBuilder strb;
    StringBuilder strb1;
    StringBuilder strb2;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
         
                webroot = ConfigurationManager.AppSettings["webRoot"].ToString();
                CryptoKey = ConfigurationManager.AppSettings["CryptoKey"].ToString();
                bind_menu_data();
 
        }
    }
    public void bind_menu_data()
    {
        string table = "<div class='wrapper'><div class='sideBoxContentItem'>";
        DataTable sdr = null;
        List<SCproduct> productlist = new List<SCproduct>();
        //try
        //{
        SqlParameter[] param = new SqlParameter[3];

        param[0] = new SqlParameter("@currency", SqlDbType.Money);
        param[0].Value = 1;

        param[1] = new SqlParameter("@pid", SqlDbType.VarChar, 100);
        param[1].Value = 0;
        param[2] = new SqlParameter("@query", SqlDbType.VarChar, 100);
        param[2].Value = "Combo";
        sdr = objDUT.GetDataTableSP(param, "SP_GET_Featured_PRODUCT");
        for (int i = 0; i <= 2; i++)
        {
            if (i < sdr.Rows.Count)
            {
                SCproduct product = new SCproduct();
                product.pid = Convert.ToString(sdr.Rows[i]["Pid"]);
                product.pName = Convert.ToString(sdr.Rows[i]["Pname"]);
                product.productnameupdated = Convert.ToString(sdr.Rows[i]["ProductName"]);
                product.pCode = Convert.ToString(sdr.Rows[i]["ProductCode"]);
                product.dp = Convert.ToString(sdr.Rows[i]["DP"]);
                product.pDesc = Convert.ToString(sdr.Rows[i]["Description"]);
                product.new_product = Convert.ToString(sdr.Rows[i]["new_product"]);
                product.imgurl = Convert.ToString(sdr.Rows[i]["ImageURL"]);
                DataTable dt = new DataTable();
                SqlParameter[] pramcat = new SqlParameter[1];

                pramcat[0] = new SqlParameter("@pid", SqlDbType.VarChar, 100);
                pramcat[0].Value = product.pid;
                dt = objDUT.GetDataTableSP(pramcat, "Sp_getProductCategoryname");
                product.RelatedProductcategoryname = dt.Rows[0]["categoryname"].ToString();
                productlist.Add(product);


                table += "<div class='sidebox_content'><div class='product_sideboximage'><img src='"+webroot +"/" + Convert.ToString(sdr.Rows[i]["ImageURL"]) + "' alt=''";
                table += " width='100' height='100' style='position: relative' onmouseover='showtrail('" + Convert.ToString(sdr.Rows[i]["ImageURL"]) + "','',100,100,300,300,this,0,0,100,100);'";
                table += "onmouseout='hidetrail();' /></div>";
                table += " <div class='product_sideboxname'>";
                table += " <a href='ComboDetails/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "'>Product Name</a>";
                table += " <div class='sidebox_price'>";
                table += " <span class='normalprice'>रु " + Convert.ToString(sdr.Rows[i]["mrp"]) + " </span><span class='productSpecialPrice'>रु " + Convert.ToString(sdr.Rows[i]["DP"]) + "</span><span";
                table += " class='productPriceDiscount'>-50%</span></div>";
                table += " </div>";
                table += " </div>";
            }
        }
        table += " </div></div>";
        Combo.Text = table.ToString();
    }
}

