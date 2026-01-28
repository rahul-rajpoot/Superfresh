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
            if (Session["MaxReg"] == null)
            {
                Session["MaxReg"] = "0";
            }
         
                webroot = ConfigurationManager.AppSettings["webRoot"].ToString();
                CryptoKey = ConfigurationManager.AppSettings["CryptoKey"].ToString();
                bind_menu_data();
 
        }
    }
    public void bind_menu_data()
    {

        string table = "";
        DataTable sdr = null;
        int avaible = 0, BRID = 2;
        string soldtext = "";
        string Carttext = "";
        string Pricetext = "";
        List<SCproduct> productlist = new List<SCproduct>();
        //try
        //{
        SqlParameter[] param = new SqlParameter[3];

        param[0] = new SqlParameter("@currency", SqlDbType.Money);
        param[0].Value = 1;

        param[1] = new SqlParameter("@pid", SqlDbType.VarChar, 100);
        param[1].Value = 0;
        param[2] = new SqlParameter("@query", SqlDbType.VarChar, 100);
        param[2].Value = "FeaturedProduct";
        sdr = objDUT.GetDataTableSP(param, "SP_GET_Featured_PRODUCT");
        for (int i = 0; i <= sdr.Rows.Count; i++)
        {
            if (i < sdr.Rows.Count)
            {
                avaible = getSellerData.getInventory(BRID, Convert.ToInt32(sdr.Rows[i]["Pid"]), "QuantityInStock");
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

                //pramcat[0] = new SqlParameter("@pid", SqlDbType.VarChar, 100);
                //pramcat[0].Value = product.pid;
                //dt = objDUT.GetDataTableSP(pramcat, "Sp_getProductCategoryname");
                //product.RelatedProductcategoryname = dt.Rows[0]["categoryname"].ToString();
                //productlist.Add(product);

               
                //table += "<div class='item centerBoxContentsNew centeredContent back wow fadeInUp animated' style='height:350px;'";
                //table += "      data-wow-duration='2s'>";
                //table += "     <div class='product'>";
                //table += "     <span class='featured-box'><i class='fa fa-fire'></i>Featured</span>  <a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "'>";
                //table += "    <img src='" + Convert.ToString(sdr.Rows[i]["ImageURL"]) + "' alt='' style='height:225px;'";
                //table += "        title='' width='300' height='300' /></a>";
                //table += " <div class='product_cart'>";
                //table += "     <a class='add-to-cart product_cart_image' data-original-title='Add to Cart' href='#cartdetailspopup' data-toggle='modal'  onclick='Cart_anchortag_Click_Addproduct(" + Convert.ToInt64(product.pid) + @",1)'>";
                //table += "     </a></a><a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "' data-original-title='View Detail' data-toggle='tooltip' class='addtocompare'";
                //table += "           href='#'></a>";
                //table += " </div>";
                //table += "  </div>";
                //table += " <div class='product-name-desc'>";
                //table += "   <div class='product_name'>";
                //table += "     <a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "'>" + Convert.ToString(sdr.Rows[i]["pname"]) + " </a>";
                //table += " </div>";
                //table += " <div class='product_price'>";
                //table += "    <div class='single_price'>";
                //table += "         रु " + Convert.ToString(sdr.Rows[i]["DP"]) + "</div>";
                //table += "  </div>";
                //table += " </div>";
                //table += " </div>";
                pramcat[0] = new SqlParameter("@pid", SqlDbType.VarChar, 100);
                pramcat[0].Value = product.pid;
                dt = objDUT.GetDataTableSP(pramcat, "Sp_getProductCategoryname");
                product.RelatedProductcategoryname = dt.Rows[0]["categoryname"].ToString();
                soldtext = avaible > 0 ? " <span class='new-box'><i class='fa fa-bolt'></i>New</span>" : "<span class='sold-box'><i class='fa fa-ban'></i>Sold Out</span>";
              //  Carttext = avaible > 0 ? "<a class='add-to-cart product_cart_image' data-original-title='Add to Cart' href='#cartdetailspopup' data-toggle='modal'  onclick='Cart_anchortag_Click_Addproduct(" + Convert.ToInt64(product.pid) + @",1)'> </a></a><a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "' data-original-title='View Detail' data-toggle='tooltip' class='addtocompare'  href='#'></a>" : "<a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "' data-original-title='View Detail' data-toggle='tooltip' class='addtocompare'  href='#'></a>";
                if (Convert.ToInt32(Session["MaxReg"]) > 0)
                {
                    Carttext = avaible > 0 ? "<a class='add-to-cart product_cart_image' data-original-title='Add to Cart' href='#cartdetailspopup' data-toggle='modal'  onclick='Cart_anchortag_Click_Addproduct(" + Convert.ToInt64(product.pid) + @",1)'> </a></a><a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "' data-original-title='View Detail' data-toggle='tooltip' class='addtocompare'  href='#'></a>" : "<a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "' data-original-title='View Detail' data-toggle='tooltip' class='addtocompare'  href='#'></a>";
                }
                else
                {
                    Carttext = avaible > 0 ? "<a class='add-to-cart product_cart_image' data-original-title='Add to Cart' href='http://tjewels.alpsoftech.com/signin.aspx' onclick='Cart_anchortag_Click_Addproduct(" + Convert.ToInt64(product.pid) + @",1)'> </a></a><a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "' data-original-title='View Detail' data-toggle='tooltip' class='addtocompare'  href='#'></a>" : "<a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "' data-original-title='View Detail' data-toggle='tooltip' class='addtocompare'  href='#'></a>";
                }
                Pricetext = Convert.ToInt32(Session["MaxReg"]) > 0 ? "<div class='product_price'><span class='normalprice'>रु " + Convert.ToString(sdr.Rows[i]["mrp"]) + " </span><span class='productSpecialPrice'>रु " + Convert.ToString(sdr.Rows[i]["DP"]) + "</span></div><div class='product_price'><span class='productPriceDiscount'>BP: " + Convert.ToString(sdr.Rows[i]["bv"]) + "</span></div>" : "<div class='single_price'> रु " + Convert.ToString(sdr.Rows[i]["mrp"]) + "</div>";
                table += "<div class='item centerBoxContentsNew centeredContent back wow fadeInUp animated' style='height:350px;'";
                table += "      data-wow-duration='2s'>";
                table += "     <div class='product'>";
                table += soldtext;
                table += "  <a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "'>  <img src='" + Convert.ToString(sdr.Rows[i]["ImageURL"]) + "' alt='' style='height:225px;'";
                table += "        title='' width='300' height='300' /></a>";
                table += " <div class='product_cart'>" + Carttext + "</div>";

                table += "  </div>";
                table += " <div class='product-name-desc'>";
                table += "   <div class='product_name'>";
                table += "     <a href='Details/" + Convert.ToString(sdr.Rows[i]["ProductName"]) + "'>" + Convert.ToString(sdr.Rows[i]["pname"]) + " </a>";
                table += " </div>";
                table += " <div class='product_price'>";
                table += Pricetext;

                table += "  </div>";
                table += " </div>";
                table += " </div>";





              

            }
        }
        Literal_caption.Text = table.ToString();
    }
}

