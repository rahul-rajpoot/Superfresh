using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using ShoppingCart;
using System.Globalization;
using System.Resources;
using System.Threading;

public partial class BOA_upgradeAccount : System.Web.UI.Page
{
    long lngRegNo;
    int payid, result1 = 0;
    DataUtility objDUT = new DataUtility();
    Utility oobj = new Utility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["ADID"] == null)
        {
            Response.Redirect("login.aspx");
        }

        if (!IsPostBack)
        {
            int countpaynumber = Convert.ToInt32(objDUT.GetScalar("select confpayno from member_master where regno='" + Session["MaxReg"] + "'"));
            if (countpaynumber > 0)
            {
                if (Convert.ToInt32(objDUT.GetScalar("select max (rkid) from  recharge_transaction where regno='" + Session["MaxReg"].ToString() + "'")) > 1)
                {
                    btnstep2.Enabled = false;
                    selkit.Attributes.Add("disabled", "disabled");
                    selpaymode.Attributes.Add("disabled", "disabled");
                }
            }

        }
    }

 
    protected void btnstep2_Click(object sender, EventArgs e)
    {
        if (selpaymode.Value == "0")
        {
            
        }
        else if (selpaymode.Value == "1")
        {
            Session["Akid"] = kid.Value;
            Response.Redirect("Epin_upgrade.aspx");
        }
        else if (selpaymode.Value == "2")
        {
        }
        else if (selpaymode.Value == "3")
        {
            Session["payment_amt"] = Session["dp"];
            Session["paymenttype"] = "Upgrade";
            PlaceComboOrder();
            
        }
        else
        {
        }
    }

    protected void UpgradeData(object sender, EventArgs e)
    {
        string kitid = kid.Value;
        Session["kid"] = kitid;
        

        //try
        //{
        //        List<Product> productList = new List<Product>();

        //        DataTable dt = objDUT.GetDataTable("Select pm.pid,pm.pname,pm.dp,pm.bv from product_master pm  where pm.iscombo='" + Convert.ToInt32(kitid) + "' and pactive=1 ");
        //        Product plist = new Product();
        //        plist.ProductID = Convert.ToInt32(dt.Rows[0]["pid"]);
        //        plist.ProductName = dt.Rows[0]["pname"].ToString();
        //        plist.Price = Convert.ToInt32(dt.Rows[0]["dp"]);
        //        plist.Quantity = 1;
        //        productList.Add(plist);
        //        Session["dp"] = Convert.ToInt32(dt.Rows[0]["dp"]);
        //        Session["bv"] = Convert.ToInt32(dt.Rows[0]["bv"]);

        //        DataTable dtkit = objDUT.GetDataTable("Select pm.pid,pm.pname,kp.quntity  from product_master pm,kit_product kp where pm.pid=kp.pid and kp.comboid='" + Convert.ToInt32(ddlCombo) + "'  ");

        //        for (int i = 0; i < dtkit.Rows.Count; i++)
        //        {
        //            if (lblkitproduct.InnerText == "" || lblkitproduct.InnerText == null)
        //            {
        //                lblkitproduct.InnerText = dtkit.Rows[i]["pname"].ToString() + "(" + dtkit.Rows[i]["quntity"].ToString() + ")";
        //            }
        //            else
        //            {
        //                lblkitproduct.InnerText = lblkitproduct.InnerText + ",  " + dtkit.Rows[i]["pname"].ToString() + "(" + dtkit.Rows[i]["quntity"].ToString() + ")";
        //            }

        //            Product product = new Product();
        //            product.ProductID = Convert.ToInt32(dtkit.Rows[i]["pid"]);
        //            product.Quantity = Convert.ToInt32(dtkit.Rows[i]["quntity"]);
        //            product.ProductName = dtkit.Rows[i]["pname"].ToString();
        //            product.Price = 0;
        //            productList.Add(product);


        //        }
        //        Session["ProductList"] = productList;

        //    }
        //}
        //catch (Exception ex)
        //{
            
        //}
       
    }
        
         protected void PlaceComboOrder()
        {
        try
        {
            string paymode = "Payment Gateway";

            if (Convert.ToInt16(objDUT.GetScalar("select limits from settings where caption='UnderMaintenance'")) != 0)
            {
                return;
            }
            else
            {
                DataTable tds = objDUT.GetDataTable("select * from member_master where regno='" + Convert.ToInt64(Session["MaxReg"]) + "'");

                int intresult = 0;// objProductManagement.SaveProductInformation((List<Product>)Session["ProductList"], Convert.ToInt64(Session["MaxReg"]), Convert.ToDecimal(Session["dp"]), Convert.ToDecimal(Session["dp"]), paymode, "", "", 0, 0,Request.UserHostAddress.ToString(), Convert.ToDecimal(Session["bv"]), 1, 0, 1, tds.Rows[0]["ostate"].ToString(), tds.Rows[0]["ocity"].ToString(), tds.Rows[0]["address"].ToString(), tds.Rows[0]["mobile"].ToString(), "Product", "", Convert.ToInt32(Session["kid"]), 0, 0, Convert.ToDouble(0), "", "", "", "", "","", "0");


                if (intresult > 0)
                {
                    Session["OrderNo"] = intresult.ToString();
                    Response.Redirect("~/Paypal/CheckoutStart.aspx");
                }
                else
                {
                    lblMsg.Text = GetGlobalResourceObject("Resources","Something_Went_Wrong_Kindly_Check_the_Evoucher_and_Try_again").ToString();
                    lblMsg.Visible = true;
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }
        }
        catch(Exception ex)
        {
            lblMsg.Text = ex.Message;
            lblMsg.Visible = true;
            
        }
           
    }
   

}