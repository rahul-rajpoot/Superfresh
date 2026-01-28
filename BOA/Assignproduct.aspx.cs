using AjaxControlToolkit;
using System;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;
using System.Data.SqlClient;
using System.Configuration;
public partial class BOA_Default2 : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    DataUtility objDUT = new DataUtility();
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            //bindcat();
            Proname.Items.Insert(0, "---SELECT PRODUCT---");
        }
    }

    protected void ddlcountry_SelectedIndexChanged(object sender, EventArgs e)
    {
        bindpro();
    }
    //public void bindcat()
    //{



    //    DataTable dtstate = objDUT.GetDataTable("select categoryid,categoryname from category where parentid=0 and Active=1");
    //    if (dtstate.Rows.Count > 0)
    //    {
    //        catname.DataSource = dtstate;
    //        catname.DataTextField = "categoryname";
    //        catname.DataValueField = "categoryid";
    //        catname.DataBind();
    //    }
    //    catname.Items.Insert(0, "---SELECT CATEGORY---");
        








    //}
    //protected void catname_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    bindpro();
    //}

    public void bindpro()
    {

        string a = ddlcountry.SelectedItem.ToString();

        if (a != "")
        {
            Proname.Enabled = true;
            error.Text = "";
            int catid = Convert.ToInt32(ddlcountry.SelectedValue);
            DataTable dtproduct = objDUT.GetDataTable("select Pid, Pname from product_master where categoryid<>" + catid + "");
            if (dtproduct.Rows.Count > 0)
            {
                Proname.DataSource = dtproduct;
                Proname.DataTextField = "Pname";
                Proname.DataValueField = "Pid";
                Proname.DataBind();
            }
            Proname.Items.Insert(0, "---SELECT PRODUCT---");



        }
        else
        {
            Proname.Enabled = false;
            error.Text = "Please Select Some Category";

            textpro();
        }
       
    }

    public void textpro()
    {
        Proname.Items.Insert(0, "---SELECT PRODUCT---");
    }

    protected void Unnamed_ServerClick(object sender, EventArgs e)
    {
        string rr = Proname.SelectedItem.ToString();

        if(rr=="---SELECT PRODUCT---")
        {
            error.Text = "Please Select Product";
            return;
        }
        int name = Convert.ToInt32(objdut.GetScalar("select count(Pname) from product_master where Pname='" + Proname.SelectedItem + "' and categoryid=" + ddlcountry.SelectedValue + "").ToString());

        

        if (name > 0)
        {
            error.Text = "Product Already Present In This Category";
            return;
        }
        else
        {
            DataTable dt = objDUT.GetDataTable("select * from product_master where pid=" + Proname.SelectedValue + "");

            int count = Convert.ToInt32(objdut.GetScalar("select max(pid) from product_master"));

            int a = Convert.ToInt32(dt.Rows[0]["Pid"].ToString());
            int b = Convert.ToInt32(dt.Rows[0]["CatalogId"]);
            int c = Convert.ToInt32(dt.Rows[0]["CategoryId"].ToString());
            string d = dt.Rows[0]["PCode"].ToString();
            String BARCODE = dt.Rows[0]["BARCODE"].ToString();
            string f = dt.Rows[0]["PName"].ToString();
            String g = dt.Rows[0]["shortdesc"].ToString();



            string h = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["DP"].ToString()));
            String i = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["BV"].ToString()));
            string j = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["MRP"].ToString()));
            String k = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["Netprofit"].ToString()));
            string l = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["Directdiscount"].ToString()));
            String m = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["Companydiscount"].ToString()));



            //bit
            string n = dt.Rows[0]["pActive"].ToString();

            //int
            int o = Convert.ToInt32(dt.Rows[0]["companyapproved"].ToString());
            //bit
            string p = dt.Rows[0]["IsDelete"].ToString();

            //money
            String q = null; //String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["Actualcost"].ToString()));
            string r = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["expenseRate"].ToString()));
            String s = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["Dmargin"].ToString()));
            string t = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["HandlingCost"].ToString()));


            //int
            int u = Convert.ToInt32(dt.Rows[0]["Brandid"].ToString());


            //varchar
            string v = dt.Rows[0]["new_product"].ToString();
            String w = null;//dt.Rows[0]["views"].ToString();
            string x = dt.Rows[0]["Featured"].ToString();

            //bigint
            long y = Convert.ToInt64(dt.Rows[0]["Slid"].ToString());
            long z = Convert.ToInt64(dt.Rows[0]["approvedby"].ToString());

            //datetime
            String approveddate = null;//dt.Rows[0]["approveddate"].ToString();
            string pEntryDate = dt.Rows[0]["pEntryDate"].ToString();

            //int
            int Max_qty = Convert.ToInt32(dt.Rows[0]["Max_qty"].ToString());
            int Min_qty = Convert.ToInt32(dt.Rows[0]["Min_qty"].ToString());
            int Avr_qty = Convert.ToInt32(dt.Rows[0]["Avr_qty"].ToString());
            int Reorder_qty = Convert.ToInt32(dt.Rows[0]["Reorder_qty"].ToString());
            int UsedForCombo = Convert.ToInt32(dt.Rows[0]["UsedForCombo"].ToString());
            int PDP_Max_qty = Convert.ToInt32(dt.Rows[0]["PDP_Max_qty"].ToString());
            int PDP_Min_qty = Convert.ToInt32(dt.Rows[0]["PDP_Min_qty"].ToString());
            int PDP_Avr_qty = Convert.ToInt32(dt.Rows[0]["PDP_Avr_qty"].ToString());
            int PDP_Reorder_qty = Convert.ToInt32(dt.Rows[0]["PDP_Reorder_qty"].ToString());
            int ExpiryBased = Convert.ToInt32(dt.Rows[0]["ExpiryBased"].ToString());
            int ManufBasedBARCODE = Convert.ToInt32(dt.Rows[0]["ManufBasedBARCODE"].ToString());
            int Usedascombo = Convert.ToInt32(dt.Rows[0]["Usedascombo"].ToString());
            int PTCID = Convert.ToInt32(dt.Rows[0]["PTCID"].ToString());
            int Goodstype = Convert.ToInt32(dt.Rows[0]["Goodstype"].ToString());

            //varchar
            String productURL = dt.Rows[0]["productURL"].ToString();

            //int
            int max_Quantity = Convert.ToInt32(dt.Rows[0]["max_Quantity"].ToString());
            int min_Quantity = Convert.ToInt32(dt.Rows[0]["min_Quantity"].ToString());
            int reOrder_Quantity = Convert.ToInt32(dt.Rows[0]["reOrder_Quantity"].ToString());
            int avg_Quantity = Convert.ToInt32(dt.Rows[0]["avg_Quantity"].ToString());

            //bit
            string trackinventory = dt.Rows[0]["trackinventory"].ToString();

            //money
            String seller_price = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["seller_price"].ToString()));
            string company_price = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["company_price"].ToString()));
            String offered_price = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["offered_price"].ToString()));

            //datetime
            string offeredend_date = dt.Rows[0]["offeredend_date"].ToString();
            String Offeredstat_date = dt.Rows[0]["Offeredstat_date"].ToString();

            //bit
            string outstockPurchase = dt.Rows[0]["outstockPurchase"].ToString();
            //int
            String HOT_product = dt.Rows[0]["HOT_product"].ToString();
            string Comodity_ID = dt.Rows[0]["Comodity_ID"].ToString();

            //money
            String DCommission = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["DCommission"].ToString()));
            //int
            int Comboid = Convert.ToInt32(dt.Rows[0]["Comboid"].ToString());
            //money
            String TaxRate = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["TaxRate"].ToString()));

            //varchar
            string HsnCode = dt.Rows[0]["HsnCode"].ToString();
            string pdesc = null;// dt.Rows[0]["pdesc"].ToString();




            string insert = "insert into product_master values(" + b + "," + Convert.ToInt32(ddlcountry.SelectedValue) + ",'" + d + "','" + BARCODE + "','" + f + "','" + g + "','" + h + "','" + i + "','" + j + "','" + k + "','" + l + "','" + m + "','" + n + "'," + o + ",'" + p + "','" + q + "','" + r + "','" + s + "','" + t + "'," + u + ",'" + v + "','" + w + "','" + x + "'," + y + "," + z + ",'" + approveddate + "','" + pEntryDate + "'," + Max_qty + "," + Min_qty + "," + Avr_qty + "," + Reorder_qty + "," + UsedForCombo + "," + PDP_Max_qty + "," + PDP_Min_qty + "," + PDP_Avr_qty + "," + PDP_Reorder_qty + "," + ExpiryBased + "," + ManufBasedBARCODE + "," + Usedascombo + "," + PTCID + "," + Goodstype + ",'" + productURL + "'," + max_Quantity + "," + min_Quantity + "," + reOrder_Quantity + "," + avg_Quantity + ",'" + trackinventory + "','" + seller_price + "','" + company_price + "','" + offered_price + "','" + offeredend_date + "','" + Offeredstat_date + "','" + outstockPurchase + "'," + HOT_product + "," + Comodity_ID + ",'" + DCommission + "'," + Comboid + ",'" + TaxRate + "','" + HsnCode + "','" + pdesc + "')";
            SqlCommand cmd = new SqlCommand(insert, con);
            con.Open();
            int value = cmd.ExecuteNonQuery();

            con.Close();

            if (value > 0)
            {
                insertproductimage_master();
            }
        }
    }

    public void insertproductimage_master()
    {
        DataTable dt = objDUT.GetDataTable("select * from productimage_master where pid=" + Proname.SelectedValue + "");
        int count = Convert.ToInt32(objdut.GetScalar("select max(pid) from product_master"));

        string imgname = dt.Rows[0]["imgname"].ToString();
        String imgurl = dt.Rows[0]["imgurl"].ToString();

        string defaultimg = dt.Rows[0]["defaultimg"].ToString();
        string isactive = dt.Rows[0]["isactive"].ToString();
        string isdelete = dt.Rows[0]["isdeleted"].ToString();
        string createdon = dt.Rows[0]["createdon"].ToString();
        string insert = "insert into productimage_master values(" + count + ",'" + imgname + "','" + imgurl + "','" + defaultimg + "','" + isactive + "','" + isdelete + "','" + createdon + "')";
        SqlCommand cmd = new SqlCommand(insert, con);
        con.Open();
        int value = cmd.ExecuteNonQuery();

        con.Close();

        if (value > 0)
        {
            insercategory_product();
        }

    }

    public void insercategory_product()
    {
        int count = Convert.ToInt32(objdut.GetScalar("select max(pid) from product_master"));

        string insert = "insert into category_product values(" + Convert.ToInt32(ddlcountry.SelectedValue) + "," + count + ",'true')";
        SqlCommand cmd = new SqlCommand(insert, con);
        con.Open();
        int value = cmd.ExecuteNonQuery();

        if (value > 0)
        {
            error.Text = "Product Add successful";
        }

        con.Close();

    }
    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlcountryServices(string knownCategoryValues, string category)
    {
        DataUtility objDut = new DataUtility();
        DataTable countrydt = new DataTable();
        string strcountry = "select categoryid,categoryname from category where parentid=0 and Active=1";
        countrydt = objDut.GetDataTable(strcountry);
        List<CascadingDropDownNameValue> country = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in countrydt.Rows)
        {
            string CountryID = dr["categoryid"].ToString();
            string CountryName = dr["categoryname"].ToString();
            country.Add(new CascadingDropDownNameValue(CountryName, CountryID));
        }
        return country.ToArray();
    }
 
}
