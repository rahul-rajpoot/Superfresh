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
using System.Web.SessionState;
using System.Text;
using System.Net.Mail;
using System.Configuration;
using System.Xml;
using System.Web.UI;
using System.Web.UI.HtmlControls;

/// <summary>
/// Summary description for Cart
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line.
[System.Web.Script.Services.ScriptService]
public class Cart : System.Web.Services.WebService
{
    private DataUtility objDUT = new DataUtility();
    private Utility objUT = new Utility();
    private SqlConnection cnn = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    private SqlCommand cmd;
    private SqlDataReader sdr;
    private string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRoot"];

    public Cart()
    {
        //Uncomment the following line if using designed components
        //InitializeComponent();
    }

    //[WebMethod(EnableSession = true)]
    //public string GetComboProductListUserControl(Combo combolist)
    //{
    //    if (Session["Combo"] != null)
    //    {
    //        Session.Remove("Combo");
    //    }
    //    Session["Combo"] = combolist;
    //    Page page = new Page();
    //    UserControl control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/HomeContent/ComboProduct.ascx");
    //    HtmlForm form = new HtmlForm();
    //    form.Controls.Add(control);
    //    page.Controls.Add(form);
    //    StringWriter writer = new StringWriter();
    //    HttpContext.Current.Server.Execute(page, writer, false);
    //    return writer.ToString();
    //}

    //[WebMethod(EnableSession = true)]
    //public string GetSubscriptionLoginUserControl(Customer _customer)
    //{
    //    if (Session["loginsubid"] != null)
    //    {
    //        Session.Remove("loginsubid");
    //    }
    //    Session["loginsubid"] = _customer.subid;
    //    UserControl control;
    //    Page page = new Page();
    //    control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/SubscriptionLogin/ShopppersLogin.ascx");
    //    if (Convert.ToInt32(_customer.subid) == 1)
    //    {
    //        Customer customer = new Customer();
    //        customer.Custid = 0;
    //        customer.custName = "Guest";
    //        customer.custEmail = "";
    //        customer.custMobile = "";
    //        customer.custPassword = "";
    //        customer.subid = 1;
    //        customer.CustomerGroupID = 0;
    //        customer.SubscriptionName = "SHOPPPERS";
    //        Session["Customer"] = customer;
    //        control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/SubscriptionLogin/ShopppersLogin.ascx");
    //    }
    //    if (Convert.ToInt32(_customer.subid) == 2)
    //    {
    //        control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/SubscriptionLogin/GrahakPowerLogin.ascx");
    //    }
    //    if (Convert.ToInt32(_customer.subid) == 3)
    //    {
    //        Customer customer = new Customer();
    //        customer.Custid = 0;
    //        customer.custName = "Guest";
    //        customer.custEmail = "";
    //        customer.custMobile = "";
    //        customer.custPassword = "";
    //        customer.subid = 3;
    //        customer.CustomerGroupID = 0;
    //        customer.SubscriptionName = "WeeIndia";
    //        Session["Customer"] = customer;
    //        control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/SubscriptionLogin/WeeIndiaLogin.ascx");
    //    }
    //       if (Convert.ToInt32(_customer.subid) == 4)
    //    {
    //        Customer customer = new Customer();
    //        customer.Custid = 0;
    //        customer.custName = "Guest";
    //        customer.custEmail = "";
    //        customer.custMobile = "";
    //        customer.custPassword = "";
    //        customer.subid = 4;
    //        customer.CustomerGroupID = 0;
    //        customer.SubscriptionName = "STTVenture";
    //        Session["Customer"] = customer;
    //        control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/SubscriptionLogin/SttVentureLogin.ascx");
    //    }
    //       if (Convert.ToInt32(_customer.subid) == 5)
    //       {
    //           Customer customer = new Customer();
    //           customer.Custid = 0;
    //           customer.custName = "Guest";
    //           customer.custEmail = "";
    //           customer.custMobile = "";
    //           customer.custPassword = "";
    //           customer.subid = 5;
    //           customer.CustomerGroupID = 0;
    //           customer.SubscriptionName = "DreamIndia Subscriber";
    //           Session["Customer"] = customer;
    //           control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/SubscriptionLogin/DreamIndiaLogin.ascx");
    //       }
    //    HtmlForm form = new HtmlForm();
    //    form.Controls.Add(control);
    //    page.Controls.Add(form);
    //    StringWriter writer = new StringWriter();
    //    HttpContext.Current.Server.Execute(page, writer, false);
    //    return writer.ToString();
    //}

    //[WebMethod(EnableSession = true)]
    //public string GetComboListUserControl(Combo combolist)
    //{
    //    if (Session["Combo"] != null)
    //    {
    //        Session.Remove("Combo");
    //    }
    //    Session["Combo"] = combolist;
    //    Page page = new Page();
    //    UserControl control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/HomeContent/combo.ascx");

    //    page.Controls.Add(control);
    //    StringWriter writer = new StringWriter();
    //    HttpContext.Current.Server.Execute(page, writer, false);
    //    return writer.ToString();
    //}

    //[WebMethod(EnableSession = true)]
    //public string GetComboListUserControl2(Combo combolist)
    //{
    //    if(Session["Combo"] != null)
    //    {
    //        Session.Remove("Combo");
    //    }
    //    Session["Combo"] = combolist;
    //    Page page = new Page();
    //    UserControl control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/HomeContent/combo1.ascx");

    //    page.Controls.Add(control);
    //    StringWriter writer = new StringWriter();
    //    HttpContext.Current.Server.Execute(page, writer, false);
    //    return writer.ToString();
    //}

    [WebMethod(EnableSession = true)]
    public string GetUserControl()
    {
        Page page = new Page();
        UserControl control = (UserControl)page.LoadControl("~/UserControl/UserCart.ascx");
        HtmlForm form = new HtmlForm();
        form.Controls.Add(control);
        page.Controls.Add(form);
        StringWriter writer = new StringWriter();
        HttpContext.Current.Server.Execute(page, writer, false);
        return writer.ToString();
    }

    [WebMethod(EnableSession = true)]
    public string GetPriceList(ProductInfo pinfo)
    {
        Session["ProductInfo"] = pinfo;
        Page page = new Page();
        UserControl control = (UserControl)page.LoadControl("~/UserControl/PriceListUserControl.ascx");
        HtmlForm form = new HtmlForm();
        form.Controls.Add(control);
        page.Controls.Add(form);
        StringWriter writer = new StringWriter();
        HttpContext.Current.Server.Execute(page, writer, false);
        return writer.ToString();
    }

    //[WebMethod(EnableSession = true)]
    //public string GetShortDescription(ProductInfo pinfo)
    //{
    //    Session["ProductInfo"] = pinfo;
    //    Page page = new Page();
    //    UserControl control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/ProductDetails/ShortDescriptionUserControl.ascx");
    //    HtmlForm form = new HtmlForm();
    //    form.Controls.Add(control);
    //    page.Controls.Add(form);
    //    StringWriter writer = new StringWriter();
    //    HttpContext.Current.Server.Execute(page, writer, false);
    //    return writer.ToString();
    //}
    [WebMethod(EnableSession = true)]
    public string GetFancyImagesList(ProductInfo pinfo)
    {
        Session["ProductInfo"] = pinfo;
        Page page = new Page();
        UserControl control = (UserControl)page.LoadControl("~/UserControl/FancyImagesUserControl.ascx");
        HtmlForm form = new HtmlForm();
        form.Controls.Add(control);
        page.Controls.Add(form);
        StringWriter writer = new StringWriter();
        HttpContext.Current.Server.Execute(page, writer, false);
        return writer.ToString();
    }

    //[WebMethod(EnableSession = true)]
    //public string CartButtonInvenToryStatusUpdate_UserControlGet(ProductInfo pinfo)
    //{
    //    Session["ProductInfo"] = pinfo;
    //    Page page = new Page();
    //    UserControl control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/ProductDetails/CartButtonStatusInventoryUserControl.ascx");
    //    HtmlForm form = new HtmlForm();
    //    form.Controls.Add(control);
    //    page.Controls.Add(form);
    //    StringWriter writer = new StringWriter();
    //    HttpContext.Current.Server.Execute(page, writer, false);
    //    return writer.ToString();
    //}

    [WebMethod(EnableSession = true)]
    public string GetUserControlWithAddcart(CartItem items)
    {
        AddItemsCart(items);
        Page page = new Page();
        UserControl control = (UserControl)page.LoadControl("~/UserControl/UserCart.ascx");
        HtmlForm form = new HtmlForm();
        form.Controls.Add(control);
        page.Controls.Add(form);
        StringWriter writer = new StringWriter();
        HttpContext.Current.Server.Execute(page, writer, false);
        return writer.ToString();
    }

    [WebMethod(EnableSession = true)]
    public string GetUserControlWithAddcartCombo(CartItem items)
    {
        Session["Combo_pid"] = items.ProductID;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@Comboid", SqlDbType.Int);
        param[0].Value = items.ProductID;
        DataTable dt1 = objDUT.GetDataTableSP(param, "Sp_getAllProductByCombo");
        for (int i = 0; i < dt1.Rows.Count; i++)
        {
            CartItem items2 = new CartItem();
            items2.ProductID = dt1.Rows[i]["pid"].ToString();
            items2.Quantity = (Convert.ToInt32(dt1.Rows[i]["quantity"].ToString()) * Convert.ToInt32(items.Quantity)).ToString();
            items2.CookiesID = items.CookiesID;
            items2.Regno = items.Regno;
            AddItemsCart(items2);
        }
        Session["Combo_pid"] = null;
        Page page = new Page();
        UserControl control = (UserControl)page.LoadControl("~/UserControl/UserCart.ascx");
        HtmlForm form = new HtmlForm();
        form.Controls.Add(control);
        page.Controls.Add(form);
        StringWriter writer = new StringWriter();
        HttpContext.Current.Server.Execute(page, writer, false);
        return writer.ToString();
    }
    [WebMethod(Description = "Get Cart List ", EnableSession = true)]
    public List<SCproduct> Getcartlist(SCProduct_param proparam)
    {
        DataTable sdr = null;
        List<SCproduct> productlist = new List<SCproduct>();
        try
        {
            SqlParameter[] param = new SqlParameter[8];

            param[0] = new SqlParameter("@currency", SqlDbType.Money);
            param[0].Value = 1;
            param[1] = new SqlParameter("@QueryType", SqlDbType.VarChar, 100);
            param[1].Value = proparam.querytype;
            param[2] = new SqlParameter("@pid", SqlDbType.BigInt);
            param[2].Value = Convert.ToInt64(proparam.ProductID);
            param[3] = new SqlParameter("@checkmanid", SqlDbType.Int);
            param[3].Value = Convert.ToInt32(proparam.checkmanid);
            param[4] = new SqlParameter("@subid", SqlDbType.Int);
            param[4].Value = Convert.ToInt32(proparam.subid.Trim());
            param[5] = new SqlParameter("@Qty", SqlDbType.Int);
            param[5].Value = Convert.ToInt32(proparam.Qty.Trim());
            param[6] = new SqlParameter("@slid", SqlDbType.BigInt);
            param[6].Value = Convert.ToInt64(proparam.slid.Trim()); ;
            param[7] = new SqlParameter("@size", SqlDbType.VarChar, 100);
            param[7].Value = proparam.size;
            sdr = objDUT.GetDataTableSP(param, "sp_addVAlueinCart");
            if (proparam.querytype == "AddCart")
            {
                if (sdr.Rows.Count > 0)
                {
                    SCproduct product = new SCproduct();
                    //product.checkmanid = EncryptQueryString(sdr.Rows[0]["checkmanid"].ToString());
                    product.checkmanid = sdr.Rows[0]["checkmanid"].ToString();
                    productlist.Add(product);
                }
            }
            else
            {
                for (int i = 0; i <= sdr.Rows.Count; i++)
                {
                    if (i < sdr.Rows.Count)
                    {
                        // pid,image,pcode,pname,mprice,rprice,qty,shipcharge,totamount,checkmanid
                        SCproduct product = new SCproduct();
                        product.pid = Convert.ToString(sdr.Rows[i]["Pid"]);
                        product.quantityondemand = Convert.ToString(sdr.Rows[i]["qty"]);
                        product.checkmanid = Convert.ToString(sdr.Rows[i]["checkmanid"]);
                        product.pName = Convert.ToString(sdr.Rows[i]["pname"]);
                        product.mrp = String.Format("{0:f}", sdr.Rows[i]["mprice"]);
                        product.shipingcharge = String.Format("{0:f}", sdr.Rows[i]["shipcharge"]);
                        product.totamt = String.Format("{0:f}", sdr.Rows[i]["totamount"]);
                        product.pCode = Convert.ToString(sdr.Rows[i]["pcode"]);
                        product.dp = String.Format("{0:f}", sdr.Rows[i]["rprice"]);
                        product.bv = String.Format("{0:f}", sdr.Rows[i]["bv"]);
                        product.totalbv = String.Format("{0:f}", sdr.Rows[i]["totalbv"]);
                        product.size = String.Format("{0:f}", sdr.Rows[i]["size"]);
                        product.companydiscount = String.Format("{0:f}", sdr.Rows[i]["discount"]);
                        product.GrandTotal = String.Format("{0:f}", sdr.Rows[i]["gtotal"]);
                        product.imgurl = Convert.ToString(sdr.Rows[i]["image"]);

                        productlist.Add(product);
                    }
                }
            }

        }
        catch (Exception excep)
        {

        }
        return productlist;
    }

    public int AddItemsCart(CartItem items)
    {
        Int64 productid = 0, cookiesid = 0, regno = 0;
        Int32 quantity = 0;
        Int64.TryParse(items.ProductID, out productid);
        Int32.TryParse(items.Quantity, out quantity);
        
        if (HttpContext.Current.Request.Cookies["CartInfo"] != null)
        {
            HttpCookie cartcookies = HttpContext.Current.Request.Cookies["CartInfo"];
            Int64.TryParse(cartcookies["CookiesID"], out cookiesid);
        }
        //else { 
        //    Int64.TryParse(items.CookiesID, out cookiesid); 
        //}

        Int64.TryParse(items.Regno, out regno);
        SqlParameter[] param = new SqlParameter[10];
        param[0] = new SqlParameter("@pid", SqlDbType.BigInt);
        param[0].Value = productid;
        param[1] = new SqlParameter("@Qty", SqlDbType.Int);
        param[1].Value = quantity;
        param[2] = new SqlParameter("@CookiesID", SqlDbType.BigInt);
        param[2].Value = cookiesid;
        param[3] = new SqlParameter("@Regno", SqlDbType.BigInt);
        param[3].Value = regno;
        param[4] = new SqlParameter("@Emailid", SqlDbType.VarChar, 100);
        param[4].Value = items.Emailid;
        param[5] = new SqlParameter("@IP", SqlDbType.VarChar, 100);
        param[5].Value = items.IP;
        param[6] = new SqlParameter("@intResult", SqlDbType.Int);
        param[6].Direction = ParameterDirection.Output;
        param[7] = new SqlParameter("@intCookiesID", SqlDbType.BigInt);
        param[7].Direction = ParameterDirection.Output;
        param[8] = new SqlParameter("@type", SqlDbType.VarChar, 50);
        param[8].Value = items.type == null ? "" : items.type;
        param[9] = new SqlParameter("@subid", SqlDbType.Int);
        if (Session["Combo_pid"] != null)
            param[9].Value = Convert.ToInt32(Session["Combo_pid"]);
        else
            param[9].Value = 0;
        if (cnn == null)
        {
            cnn = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        }
        if (cnn.State == ConnectionState.Closed)
        {
            cnn.Close();
            cnn.Open();
            cmd = new SqlCommand();
            cmd.Connection = cnn;
        }

        cmd = new SqlCommand();
        cmd.Connection = cnn;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.CommandText = "sp_cartmanage";
        cmd.CommandTimeout = 18000;
        for (int i = 0; i < param.Length; i++)
        {
            cmd.Parameters.Add(param[i]);
        }
        cmd.ExecuteNonQuery();
        int intResult = Int32.Parse(cmd.Parameters["@intResult"].Value.ToString());
        Int64 intCookiesID = Int32.Parse(cmd.Parameters["@intCookiesID"].Value.ToString());
        if (cnn.State == ConnectionState.Open)
        {
            cnn.Close();
        }

        if (cnn != null)
        {
            cnn.Dispose();
            // Initialize Connection object with null.
            cnn = null;
        }
        //cnn = null;
        if (intResult == 1 || intResult == 5)
        {
            ManageCookies(intCookiesID <= 0 ? cookiesid : intCookiesID);
        }
        return intResult;
    }

    public Int64 ManageCookies(Int64 cookiesid)
    {
        DataTable dt;
        if (objDUT.IsExist("Select count(1) from Cart_user  where CookiesID =" + cookiesid + "") == false)
        {
            HttpCookie Cookies = HttpContext.Current.Request.Cookies["CartInfo"];
            dt = objUT.Convert_JSON_To_DataTable(Cookies["CartTable"]);
            int CartUserResult = objDUT.ExecuteSql("insert into Cart_user (CookiesID) values (" + cookiesid + ")");
            if (CartUserResult > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    SqlParameter[] param = new SqlParameter[5];
                    param[0] = new SqlParameter("@pid", SqlDbType.BigInt);
                    param[0].Value = dt.Rows[i]["pid"];
                    param[1] = new SqlParameter("@Qty", SqlDbType.Int);
                    param[1].Value = dt.Rows[i]["Qty"];
                    param[2] = new SqlParameter("@CookiesID", SqlDbType.BigInt);
                    param[2].Value = cookiesid;
                    param[3] = new SqlParameter("@intCookiesID", SqlDbType.BigInt);
                    param[3].Direction = ParameterDirection.Output;
                    param[4] = new SqlParameter("@intResult", SqlDbType.BigInt);
                    param[4].Direction = ParameterDirection.Output;
                    int res = objDUT.ExecuteSqlSP(param, "sp_cartmanage");
                }
            }
            else
            {
                HttpCookie myCookie = HttpContext.Current.Request.Cookies["CartInfo"];
                myCookie.Expires = DateTime.Now.AddDays(-1d);
                HttpContext.Current.Response.Cookies.Add(myCookie);
            }
        }
        dt = objDUT.GetDataTable("Select * from Cart_product where cuid = (Select Cuid from Cart_user  where CookiesID =" + cookiesid + " )");
        HttpCookie cookies = new HttpCookie("CartInfo");
        cookies.Values["CartTable"] = objUT.Convert_DataTable_To_JSON(dt);
        cookies.Values["CookiesID"] = cookiesid.ToString();
        cookies.Values["CreateDate"] = DateTime.Now.ToString();
        cookies.Expires = DateTime.UtcNow.AddMonths(1);
        HttpContext.Current.Response.Cookies.Add(cookies);
        return cookiesid;
    }

    [WebMethod(EnableSession = true)]
    public string GetProductcolrOnSize(ProductInfo pinfo)
    {
        JavaScriptSerializer js = new JavaScriptSerializer();
        StringBuilder ColorText = new StringBuilder();
        string ProductID = pinfo.ProductID;
        string SizeID = pinfo.SizeID;
        DataTable _datatapl2 = objDUT.GetDataTable("select PM.pid,PSM.colorname,psm.Colorcode,pm.colorid from product_color_master PSM,product_master PM where PSM.colorid=PM.colorid and PM.product_Group=" + ProductID + " and PM.sizeid=" + SizeID + " and PM.Pactive>0");
        if (_datatapl2.Rows.Count > 0)
        {
            ColorText.Append("<div class='filter-box'><span class='filter-label'>Select Color</span><div class='row'>");
            for (int i = 0; i < _datatapl2.Rows.Count; i++)
            {
                long avaible = getSellerData.getInventory(2, Convert.ToInt32(_datatapl2.Rows[i]["pid"]), "QuantityInStock");
                if (avaible <= 0)
                {
                    //ColorText.Append("<a id='C" + i + "' href='javascript:;' title='Out of Stock' class='filter-color-box Outofstock' onclick='UpdateAllDetailsByPid(" + _datatapl2.Rows[i]["pid"] + ")' style='background-color:" + _datatapl2.Rows[i]["Colorcode"] + "'></a>");
                    ColorText.Append("<a id='C" + i + "' href='javascript:;' title='Out of Stock' class='filter-color-box Outofstock' style='background-color:" + _datatapl2.Rows[i]["Colorcode"] + "'></a>");
                }
                else
                {
                    ColorText.Append("<a id='C" + i + "' href='javascript:;' class='filter-color-box' onclick='UpdateAllDetailsByPid(" + _datatapl2.Rows[i]["pid"] + ")' style='background-color:" + _datatapl2.Rows[i]["Colorcode"] + "'></a>");
                }
            }
            ColorText.Append("</div></div>");
        }
        return Convert.ToString(ColorText);
    }

    [WebMethod(EnableSession = true)]
    public string GETcartbutton(ProductInfo pinfo)
    {
        JavaScriptSerializer js = new JavaScriptSerializer();
        StringBuilder ColorText = new StringBuilder();
        string ProductID = pinfo.ProductID;

        long avaible = getSellerData.getInventory(2, Convert.ToInt32(ProductID), "QuantityInStock");
        long iscombo = Convert.ToInt64(objDUT.GetScalar("select Usedascombo from product_master where pid=" + ProductID + ""));
        if (avaible <= 0)
        {
            ColorText.Append(@"<div class='product-action-content clearfix'><span><i class='fa fa-minus' onClick='javascript:;'></i></span><input id='txtCounting' type='text' disabled='disabled' class='product-amount-input' value='1'><span><i class='fa fa-plus' onClick='javascript:;'></i></span> <a href='javascript:;' onclick='javascript:;'  title='Product is out of stock' class='btn btn-custom-6 min-width-md' disabled='disabled'>Out of stock</a><a href='javascript:;' onclick='javascript:window.history.back(-1);return false;' title='Continue Shopping' class='btn-continue btn btn-success min-width-md'>Continue Shopping</a></div>");
        }
        else
        {
            if (iscombo > 0)
                ColorText.Append(@"<div class='product-action-content clearfix'><span style='cursor: pointer;'><i class='fa fa-minus' onClick='Subs()'></i></span><input id='txtCounting' type='text' disabled='disabled' class='product-amount-input' value='1'><span style='cursor: pointer;'><i class='fa fa-plus' onClick='Add()'></i></span> <a href='javascript:;' onclick='ComboProduct()'  title='Add to Cart' class='btn btn-custom-6 min-width-md'>Add to Cart</a><a href='javascript:;' onclick='javascript:window.history.back(-1);return false;' title='Continue Shopping' class=' btn-continue btn btn-success min-width-md' >Continue Shopping</a></div>");
            else
                ColorText.Append(@"<div class='product-action-content clearfix'><span style='cursor: pointer;'><i class='fa fa-minus' onClick='Subs()'></i></span><input type='text' id='txtCounting' disabled='disabled' class='product-amount-input' value='1'><span style='cursor: pointer;'><i class='fa fa-plus' onClick='Add()'></i></span> <a href='javascript:;' onclick='SingleProduct()'  title='Add to Cart' class='btn btn-custom-6 min-width-md'>Add to Cart</a><a href='javascript:;' onclick='javascript:window.history.back(-1);return false;' title='Continue Shopping' class='btn-continue btn btn-success min-width-md' >Continue Shopping</a></div>");
        }
        return Convert.ToString(ColorText);
    }

    //private DataTable Executesp_getSelectionBoxDetails(string pid, string type, string productsize)
    //{
    //    DataTable _datatableExec = null;
    //    SqlParameter[] param = new SqlParameter[3];
    //    param[0] = new SqlParameter("@type", SqlDbType.VarChar, 100);
    //    param[0].Value = type;
    //    param[1] = new SqlParameter("@pid", SqlDbType.BigInt);
    //    param[1].Value = pid;
    //    param[2] = new SqlParameter("@productsize", SqlDbType.BigInt);
    //    param[2].Value = productsize;
    //    _datatableExec = objDUT.GetDataTableSP(param, "sp_getSelectionBoxDetails");
    //    return _datatableExec;
    //}
    //private DataTable Executesp_getSelectionBoxDetails2(string pid, string type, string productsize)
    //{
    //    DataTable _datatableExec = null;
    //    SqlParameter[] param = new SqlParameter[3];
    //    param[0] = new SqlParameter("@type", SqlDbType.VarChar, 100);
    //    param[0].Value = type;
    //    param[1] = new SqlParameter("@pid", SqlDbType.BigInt);
    //    param[1].Value = pid;
    //    param[2] = new SqlParameter("@productsize", SqlDbType.BigInt);
    //    param[2].Value = productsize;
    //    _datatableExec = objDUT.GetDataTableSP(param, "sp_getVaient");
    //    return _datatableExec;
    //}

    // [WebMethod(EnableSession = true)]
    //public List<string> useravailibility(string email)
    //{
    //    sdr = null;
    //    List<string> result = new List<string>();
    //    sdr = objDUT.GetDataReader("select custEmail from customer_master where custEmail='" + email + "' and subid=" + ((Customer)Session["Customer"]).subid + "");
    //    if (sdr.HasRows)
    //    {
    //        while (sdr.Read())
    //        {
    //            result.Add(sdr["custEmail"].ToString());
    //        }
    //    }
    //    else
    //    {
    //        result.Add("");
    //    }
    //    sdr.Close();
    //    sdr.Dispose();

    //    return result;
    //}

    //[WebMethod]
    //public List<Customer> Getcustomerdetails(Customer customer)
    //{
    //    sdr = null;
    //    string Query = null;
    //    List<Customer> Custdetails = new List<Customer>();
    //    SqlParameter[] param = new SqlParameter[1];
    //    param[0] = new SqlParameter("@addressbookid", SqlDbType.Int);
    //    param[0].Value = customer.addressid;

    //    sdr = objDUT.GetDataReaderSP(param, "[Sp_getdetail_checkout]");
    //    while (sdr.Read())
    //    {
    //        Customer cust = new Customer();
    //        cust.addressid = sdr["addbookid"].ToString();
    //        cust.Custid = Convert.ToInt32(sdr["custid"].ToString());
    //       // cust.custEmail = sdr["custemail"].ToString();
    //        cust.custName = sdr["name"].ToString();
    //        cust.custMobile = sdr["mobile"].ToString();
    //       // cust.custPassword = sdr["custpassword"].ToString();
    //        cust.custcontary = sdr["countryname"].ToString();
    //        cust.custstate = sdr["statename"].ToString();
    //        //cust.custdistrict = sdr["custdistrict"].ToString();
    //        cust.custcity = sdr["cityname"].ToString();
    //        cust.custzip = sdr["pincode"].ToString();
    //        cust.custlandmark = sdr["landmark"].ToString();
    //        cust.custaddress = sdr["address"].ToString();

    //        Custdetails.Add(cust);
    //    }
    //    return Custdetails;
    //}
    //*********************check password of user*********************//
    //[WebMethod(EnableSession = true)]
    //public string CheckOldPassword(string loginid, string oldpassword)
    //{
    //    string status = "false";
    //    try
    //    {
    //        string query = "Select custpassword from customer_master  where custemail='" + loginid + "' and  custpassword='" + oldpassword + "' and subid=" + ((Customer)Session["Customer"]).subid + "";

    //        string oldpass = Convert.ToString(objDUT.GetScalar(query));
    //        if (oldpass.Length > 0)
    //        {
    //            status = "true";
    //        }
    //        else
    //        {
    //            status = "false";
    //        }
    //    }
    //    catch (Exception excep)
    //    {
    //        status = "false";
    //    }

    //    return status;
    //}

    //[WebMethod(EnableSession = true)]
    //public int savemember(Customer member)
    //{
    //    SqlParameter[] param = new SqlParameter[4];
    //    param[0] = new SqlParameter("@subid", SqlDbType.VarChar, 4);
    //    param[0].Value = ((Customer)Session["Customer"]).subid;
    //    param[1] = new SqlParameter("@intResult", SqlDbType.Int);
    //    param[1].Direction = ParameterDirection.Output;
    //    param[2] = new SqlParameter("@custemail", SqlDbType.NVarChar, -1);
    //    param[2].Value = member.custEmail;
    //    param[3] = new SqlParameter("@custpassword", SqlDbType.NVarChar, -1);
    //    param[3].Value = member.custPassword;

    //    int res = objDUT.ExecuteSqlSP(param, "add_customer");
    //    return res;
    //}

    // [WebMethod(EnableSession = true)]
    //public List<Customer> Getcustomeraddress_details(Customer customer)
    //{
    //    sdr = null;
    //    List<Customer> Custaddressdetails = new List<Customer>();
    //    sdr = objDUT.GetDataReader("select isnull(cab.defaultaddress,0) as defaultaddress, isnull(cm.custid,0) as custid,isnull(cab.addbookid,0) as addbookid,aa.caption as caption,cab.name as name,cab.countryname as countryname,cab.statename as statename,cab.cityname as cityname,cab.pincode as pincode,cab.address as address, cab.mobile as mobile from Customer_AddressBoook cab right outer join customer_master cm on cab.custid=cm.custid left outer join addressattribute aa on cab.addresstype=aa.aaid where cm.custemail='" + ((Customer)Session["Customer"]).custEmail + "' and subid=" + ((Customer)Session["Customer"]).subid + "and ThiredPartyLoginID='" + ((Customer)Session["Customer"]).userid + "' order by cab.defaultaddress desc");
    //    while (sdr.Read())
    //    {
    //        Customer cust = new Customer();
    //        cust.defaultaddress = Convert.ToInt32(sdr["defaultaddress"].ToString());
    //        cust.Custid = Convert.ToInt64(sdr["custid"].ToString());

    //        cust.addressid = sdr["addbookid"].ToString();
    //        cust.caption = sdr["caption"].ToString();
    //        cust.custName = sdr["name"].ToString();
    //        cust.custcontary = sdr["countryname"].ToString();
    //        cust.custstate = sdr["statename"].ToString();
    //        cust.custcity = sdr["cityname"].ToString();
    //        cust.custzip = sdr["pincode"].ToString();
    //        cust.custaddress = sdr["address"].ToString();
    //        cust.custMobile = sdr["mobile"].ToString();
    //        Custaddressdetails.Add(cust);
    //        Session["custid"] = cust.Custid;
    //    }
    //    return Custaddressdetails;
    //}

    //[WebMethod]
    //public int SaveCustomer_details(Customer member)
    //{
    //    SqlParameter[] param = new SqlParameter[12];
    //    param[0] = new SqlParameter("@custid", SqlDbType.BigInt);
    //    param[0].Value = member.Custid;
    //    param[1] = new SqlParameter("@intResult", SqlDbType.Int);
    //    param[1].Direction = ParameterDirection.Output;
    //    param[2] = new SqlParameter("@custname", SqlDbType.VarChar, 250);
    //    param[2].Value = member.custName;
    //    param[3] = new SqlParameter("@custpincode", SqlDbType.VarChar, 250);
    //    param[3].Value = member.custzip;
    //    param[4] = new SqlParameter("@custaddress", SqlDbType.VarChar, -1);
    //    param[4].Value = member.custaddress;
    //    param[5] = new SqlParameter("@custlandmark", SqlDbType.VarChar, 250);
    //    param[5].Value = member.custlandmark;
    //    param[6] = new SqlParameter("@custcity", SqlDbType.VarChar, 250);
    //    param[6].Value = member.custcity;
    //    param[7] = new SqlParameter("@custstate", SqlDbType.VarChar, 250);
    //    param[7].Value = member.custstate;
    //    param[8] = new SqlParameter("@custmobile", SqlDbType.VarChar, 250);
    //    param[8].Value = member.custMobile;
    //    param[9] = new SqlParameter("@addbookid", SqlDbType.Int);
    //    param[9].Value = member.addressid;
    //    param[10] = new SqlParameter("@Querytype", SqlDbType.VarChar, -1);
    //    param[10].Value = member.Querytype;
    //    param[11] = new SqlParameter("@addresstype", SqlDbType.Int);
    //    param[11].Value = member.addresstype;

    //    int res = objDUT.ExecuteSqlSP(param, "sp_savecustomer_details");
    //    return res;
    //}

    //[WebMethod(EnableSession = true, CacheDuration = 2000)]
    //public string GetUserCurrentStatus()
    //{
    //    Page page = new Page();
    //    UserControl control = (UserControl)page.LoadControl("~/ShopingCart/UserControl/Index/CurrentStatusUserControl_master.ascx");
    //    HtmlForm form = new HtmlForm();
    //    form.Controls.Add(control);
    //    page.Controls.Add(form);
    //    StringWriter writer = new StringWriter();
    //    HttpContext.Current.Server.Execute(page, writer, false);
    //    return writer.ToString();
    //}

    //Created by vikram
    //reason:  For serach combo list
    //page: combolist.aspx
    //[WebMethod]
    //public List<string> searchmerchantlist(string ComboName)
    //{
    //    List<string> result = new List<string>();

    //    sdr = objDUT.GetDataReader("select filterkeyword from combo_master where isactive=1 and filterkeyword like '%" + ComboName + "%'");
    //    while (sdr.Read())
    //    {
    //        result.Add(sdr["filterkeyword"].ToString());
    //    }
    //    sdr.Close();
    //    sdr.Dispose();

    //    return result;
    //}

    //*************add to wishlist******************//

    //[WebMethod(EnableSession = true)]
    //public string GetUserControlWithAddtowishlist_product(CartItem items)
    //{
    //    string status = "false";

    //    if (((Customer)Session["Customer"]) != null)
    //    {
    //        if (((Customer)Session["Customer"]).Custid > 0)
    //        {
    //            if (!objDUT.IsExist("Select Count(1) from Wishlist where Customerid="+ ((Customer)Session["Customer"]).Custid +" and pid="+ items.ProductID +""))
    //            {
    //                int wishresult = objDUT.ExecuteSql("insert into Wishlist (Customerid , pid ) values (" + ((Customer)Session["Customer"]).Custid + "," + items.ProductID + ")");

    //                if (wishresult > 0)
    //                {
    //                    status = "true";
    //                }
    //            }
    //        }

    //    }

    //    return status;
    //}

    //****************Send contact message "*******************//

    //[WebMethod(EnableSession = true)]
    //public int sendcontactmessage(Mail Mail)
    //{
    //    SqlParameter[] param = new SqlParameter[5];
    //    param[0] = new SqlParameter("@name", SqlDbType.VarChar, 100);
    //    param[0].Value = Mail.Name;
    //    param[1] = new SqlParameter("@intResult", SqlDbType.Int);
    //    param[1].Direction = ParameterDirection.Output;
    //    param[2] = new SqlParameter("@Mobile", SqlDbType.VarChar, 20);
    //    param[2].Value = Mail.Mobile;
    //    param[3] = new SqlParameter("@Description", SqlDbType.VarChar, -1);
    //    param[3].Value = Mail.Message;
    //    param[4] = new SqlParameter("@Emailid", SqlDbType.VarChar, 50);
    //    param[4].Value = Mail.mailid;
    //    int res = objDUT.ExecuteSqlSP(param, "sp_Contactinfo");
    //    if (res > 0)
    //    {
    //        SendMail.Email(Mail.mailid, Mail.Name, Mail.Mobile, Mail.Message);
    //    }
    //    return res;

    //}

    //[WebMethod(EnableSession = true)]
    //public string Add_cartcolorsize(ProductInfo items)
    //{
    //    ProductInfo Size_color = new ProductInfo();
    //    Size_color.ProductID = "00";
    //    Size_color.ColorId = items.ColorId;
    //    Size_color.SizeID = items.SizeID;
    //    Session["Att_variants"] = Size_color;
    //    return "ok";
    //}
    [WebMethod]
    public List<string> removeproducts(string checkid, string pid)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("delete from Pcartdetail where pid='" + pid + "' and CheckManid='" + checkid + "'");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add("remove");
            }
        }
        else
        {
            result.Add("Invalid Username");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }
    [WebMethod(Description = "Get All Product Acording your Scroll", EnableSession = true)]
    public List<SCproduct> GETALLProductListingIndexWise(SCProduct_param proparam)
    {
        string bv = "";
        //if (objDUT.IsExist("Select len(Caption) from Pricecaption   where id=11 and subid=" + Convert.ToInt32(((Customer)(Session["Customer"])).subid) + ""))
        //{
        //    bv = "<img src='" + Convert.ToString(objDUT.GetScalar("Select Caption from Pricecaption   where id=11 and subid=" + Convert.ToInt32(((Customer)(Session["Customer"])).subid) + "")) + "' style='height: 15px;'>";
        //}
        //else
        //{
        //    bv = Convert.ToString(objDUT.GetScalar("Select Caption from Pricecaption   where id=6 and subid=" + Convert.ToInt32(((Customer)(Session["Customer"])).subid) + ""));
        //}
        //string CurrencyCode = Session["CurrencyCode"].ToString();
        string CurrencySym = "रु";
        // string CurrencyRate = Session["CurrencyRate"].ToString();
        sdr = null;
        int i = 0;
        List<SCproduct> productlist = new List<SCproduct>();

        // Session["Attributeid"] = proparam.attribute.Replace("-", ",");
        // Session["Attributeid"] = objDUT.GetScalar("select STUFF(( SELECT ',' + da.item from dbo.SplitStrings('" + Session["Attributeid"].ToString() + "',',') da join dbo.SplitStrings('" + proparam.attribute.Replace("-", ",") + "',',') db on da.item=db.item   FOR  XML PATH('')), 1, 1, '') AS XYList ");
        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@PageIndex", SqlDbType.Int);
        param[0].Value = proparam.PageIndex;
        param[1] = new SqlParameter("@PageSize", SqlDbType.Int);
        param[1].Value = 24;
        param[2] = new SqlParameter("@currency", SqlDbType.Money);
        param[2].Value = 1;
        param[3] = new SqlParameter("@QueryType", SqlDbType.VarChar, 100);
        param[3].Value = proparam.CategoryName;
        param[4] = new SqlParameter("@catid", SqlDbType.VarChar, 100);
        param[4].Value = proparam.ProductID;
        param[5] = new SqlParameter("@subid", SqlDbType.Int);
        param[5].Value = 1;
        param[6] = new SqlParameter("@Attribute", SqlDbType.VarChar, -1);
        param[6].Value = proparam.SubCategoryName;
        sdr = objDUT.GetDataReaderSP(param, "SP_GETALLPRODUCT_NEW");

        while (sdr.Read())
        {
            string availability = "";
            SCproduct product = new SCproduct();
            product.pid = Convert.ToString(sdr["Pid"]);
            product.pName = Convert.ToString(sdr["Pname"]);
            product.productnameupdated = Convert.ToString(sdr["ProductName"]);
            product.pCode = Convert.ToString(sdr["ProductCode"]);
            product.dp = string.Format("{0:f}", sdr["DP"]).ToString();
            product.mrp = string.Format("{0:f}", sdr["MRP"]).ToString();
            product.Point = string.Format("{0:f}", sdr["Point"]).ToString();
            product.pDesc = Convert.ToString(sdr["Description"]);
            product.imgurl = Convert.ToString(sdr["ImageURL2"]);
            //long avaible = getSellerData.getInventory(2, Convert.ToInt32(product.pid), "QuantityInStock");
            //availability = avaible > 0 ? "<button type='button' class='btn btn-cart' onclick='Cart_anchortag_Click_Addproduct(" + product.pid + ",1)'>add to cart</button>" : "<button type='button' class='btn btn-cart'>OUT OF STOCK</button>";
            int x = 1;
            if (Convert.ToInt32(proparam.PageSize) <= 0)
            {
                product.data = @"<div class='col-md-3'>                    
                                    <div class='swiper-slide product-wrap'>
                                        <div class='product product-simple text-center'>
                                            
                                            <figure class='product-media'>
                                                <a href=" + product.imgurl + @">
                                                    <img src=" + product.imgurl + @" alt='Product' width='330' height='338' />
                                                </a>
                                                <div class='product-action-vertical'>
                                                    <a href='#' class='btn-product-icon btn-wishlist w-icon-heart'
                                                        title='Add to wishlist'></a>                                                    
                                                </div>
                                                <div class='product-action'>
                                                    <a href='Product-detail.aspx?id=" + product.pid + @"' class='btn-product btn-quickview'
                                                        title='Quick View'>View Details</a>
                                                </div>
                                            </figure>
                                            <div class='product-details'>
                                                <h4 class='product-name'><a href='#'>" + product.pName + @"</a></h4>
                                                <div class='product-pa-wrapper'>
                                                    <div class='product-price'>
                                                        <ins class='new-price'>" + CurrencySym + "" + product.dp + @"</ins>
                                                    </div>
                                                    <div class='product-action'>
                                                        <a href='#'
                                                            class='btn-cart btn-product btn btn-icon-right btn-link btn-underline' onclick='Addtocart(" + product.pid + @","+ x +@");'>Add To Cart</a>
                                                    </div>
                                                </div>
                                            </div>
                                            </div>
                                        </div>
                                    </div>";
            }
            productlist.Add(product);
        }
        sdr.Close();
        sdr.Dispose();
        //<p>" + product.pDesc + @"</p>
		// </div>
                     //<div class='course-btn'  style='margin-top: 10px;'>
        return productlist;
    }


    [WebMethod(EnableSession = true)]
    public string CartButtonInvenToryStatusUpdate_cartitem(string pid)
    {
        string item = "0";
        try
        {
            item = ((CartDetails)Session["CartDetails"]).TotalSubItem.ToString();
        }
        catch
        {
            item = "0";
        }
        return item;
 
    }
    [WebMethod(Description = "Get All Product Acording your Scroll", EnableSession = true)]
    public List<SCproduct> GETNewProduct(SCProduct_param proparam)
    {
        string bv = "";        
        string CurrencySym = "रु";
        sdr = null;
        int i = 0;
        List<SCproduct> productlist = new List<SCproduct>();

        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@PageIndex", SqlDbType.Int);
        param[0].Value = proparam.PageIndex;
        param[1] = new SqlParameter("@PageSize", SqlDbType.Int);
        param[1].Value = 24;
        param[2] = new SqlParameter("@currency", SqlDbType.Money);
        param[2].Value = 1;
        param[3] = new SqlParameter("@QueryType", SqlDbType.VarChar, 100);
        param[3].Value = proparam.CategoryName;
        param[4] = new SqlParameter("@catid", SqlDbType.VarChar, 100);
        param[4].Value = proparam.ProductID;
        param[5] = new SqlParameter("@subid", SqlDbType.Int);
        param[5].Value = 1;
        param[6] = new SqlParameter("@Attribute", SqlDbType.VarChar, -1);
        param[6].Value = proparam.SubCategoryName;
        sdr = objDUT.GetDataReaderSP(param, "SP_GETALLPRODUCT_NEW");

        while (sdr.Read())
        {
            string availability = "";
            SCproduct product = new SCproduct();
            product.pid = Convert.ToString(sdr["Pid"]);
            product.pName = Convert.ToString(sdr["Pname"]);
            product.productnameupdated = Convert.ToString(sdr["ProductName"]);
            product.pCode = Convert.ToString(sdr["ProductCode"]);
            product.dp = string.Format("{0:f}", sdr["DP"]).ToString();
            product.mrp = string.Format("{0:f}", sdr["MRP"]).ToString();
            product.Point = string.Format("{0:f}", sdr["Point"]).ToString();
            product.pDesc = Convert.ToString(sdr["Description"]);
            product.imgurl = Convert.ToString(sdr["ImageURL2"]);

            if (Convert.ToInt32(proparam.PageSize) <= 0)
            {
                product.data = @"<div class='product-item'>                    
                                <figure class='product-thumb'>
                                    <a href=" + product.imgurl + @" data-rel='prettyPhoto[gal]' class='hoverbutton global-radius'><i class='flaticon-unlink'></i>
                                        <img src=" + product.imgurl + @" alt='' class='img-responsive img-rounded'>
                                    </a>
                                </figure>
					            <div class='product-caption'>
                                     <p class='product-name'>" + product.pName + @"</p>
                                     <div class='price-box'>
                                        <span class='price-old'><del>" + CurrencySym + "" + product.mrp + @"</del></span>						                        
						            <span class='price-regular'>" + CurrencySym + "" + product.dp + @"</span>						                        
					            </div>                            
                            </div>                    
                        </div>";
            }
            productlist.Add(product);
        }
        sdr.Close();
        sdr.Dispose();

        return productlist;
    }


}