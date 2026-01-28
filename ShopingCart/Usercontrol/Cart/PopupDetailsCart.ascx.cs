using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.HtmlControls;
using System.Text;
using System.Configuration;
using SmartSoft.QueryStringEncryption;

public partial class ShopingCart_UserControl_Cart_PopupDetailsCart : System.Web.UI.UserControl
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    StringBuilder stbl;
    SqlConnection cnn = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlCommand cmd;
    CartDetails crtdtls = new CartDetails();
    string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRoot"];
    string CryptoKey = ConfigurationManager.AppSettings["CryptoKey"].ToString();
    double ShipCharge = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            int pincode = 111111;
            if (Context.Request.Cookies["UserPinCode"] != null)

            { 
                pincode = Convert.ToInt32(Context.Request.Cookies["UserPinCode"].Value); }
            if (HttpContext.Current.Request.Cookies["CartInfo"] != null)
            {
                HttpCookie cartcookies = HttpContext.Current.Request.Cookies["CartInfo"];
                SqlParameter[] param = new SqlParameter[5];
                param[0] = new SqlParameter("@Regno", SqlDbType.BigInt);
                param[0].Value = 0;
                param[1] = new SqlParameter("@CookiesID", SqlDbType.BigInt);
                param[1].Value = cartcookies["CookiesID"];
                param[2] = new SqlParameter("@Cuid", SqlDbType.BigInt);
                param[2].Value = 0;
                param[3] = new SqlParameter("@subid", SqlDbType.BigInt);
                param[3].Value = 1;

                param[4] = new SqlParameter("@Pincode", SqlDbType.Int);
                param[4].Value = pincode;

                DataTable dts = objDUT.GetDataTableSP(param, "Sp_viewCart");
                Repeater1.DataSource = dts;
                Repeater1.DataBind();
                if (dts.Rows.Count > 0)
                {
                    Session["item"] = 1;

                }
                else
                {
                    Session["item"] = 0;

                }
                EmptyCart(dts.Rows.Count);
                GetCartDetails(cartcookies["CookiesID"]);
                /*
                 * Importent :- Put Ever Cart Details  from this Session["CartDetails"] not use Any Query or other things..
                 Show All Details In Label User Control Cart  Details
                 */
                UserControlCartBadge.Text = ((CartDetails)Session["CartDetails"]).TotalItem.ToString();

                lbluserControlCart_items.Text = UserControlCartBadge.Text;
                ShipCharge = Convert.ToDouble(((CartDetails)Session["CartDetails"]).ShipmentAmt);

                // ShipCharge = Convert.ToDouble(objDUT.GetScalar("select [dbo].[Get_shippingcharge_combo](" + Convert.ToInt64(cartcookies["CookiesID"].ToString()) + ")"));
              //  lblUserControlstatnderedShipCharge.Text = string.Format("{0:f}", objDUT.GetScalar("select [dbo].[GetStandarddeliverycharge](" + Convert.ToInt64(cartcookies["CookiesID"].ToString()) + ")")).ToString();
              //  lblUserControlShipCharge.Text = ShipCharge > 0 ? string.Format("{0:f}", ShipCharge) : "Apply";
                lblUserControlPayableAmt.Text = string.Format("{0:f}", ((CartDetails)Session["CartDetails"]).PayableAmt + Convert.ToDecimal(ShipCharge));
                //lbl_discountmrp.Text = string.Format("{0:f}", ((CartDetails)Session["CartDetails"]).Totalamount - ((CartDetails)Session["CartDetails"]).PayableAmt);
               // lbl_tax_mrp.Text = string.Format("{0:f}", ((CartDetails)Session["CartDetails"]).PayableAmt);
               // lbl_tax_subtotal.Text = string.Format("{0:f}", ((CartDetails)Session["CartDetails"]).Amount);

              lbl_point.Text = string.Format("{0:f}", ((CartDetails)Session["CartDetails"]).TotalBv);

                //lblUserControlShipCharge.Text = ShipCharge.ToString();
            }

        }
        catch
        {
            //  Response.Redirect("http://shopppers.com");
        }
    }

    private void EmptyCart(int Cartitem)
    {
        if (Cartitem <= 0)
        {
            Literal_headerTextCart.Text = "Shopping Cart is empty!";
            EmptyFooter.Visible = true;
            NonEmptyFooter.Visible = false;
            if (Session["CartTTOText"] == null)
            {
               // Literal_tto.Text = bind_ttosb().ToString();
            }
            else
            {
                // bind_tto();
               // Literal_tto.Text = bind_ttosb().ToString(); // Session["CartTTOText"].ToString();
            }
            if (Session["CartCategoryText"] == null)
            {
                // CartItems_DataBound();
            }
            else
            {
               // BindCategory(); // Literal_CartCategoryList.Text = Session["CartCategoryText"].ToString();
            }

        }
        else
        {
            EmptyFooter.Visible = false;
            NonEmptyFooter.Visible = true;
            Literal_headerTextCart.Text = "MY CART";
            string Bv = "";
            string caption = "";
            lbl_Bv1.Text = Bv;
            lbl_bv.Text = Bv;
            lbl_caption.Text = caption;
            Literal_CartTableFixesHeader.Text = @"
            <table class='shop_table cart table-hover table ' cellspacing='0' style='width:100%; margin-bottom:0px; border-bottom:1px solid #000;'> 
	        <thead class='' > 
		    <tr style='background-color: #f5f5f5;'>
			    <th class='product-thumbnail' style='width:15%; font-size:12px''> Product(s) </th>
			    <th class='product-name' style='width:20%; font-size:12px''> Description </th> 
			    <th class='product-price' style='width:10%; font-size:12px''> MRP (₱) </th> 
			    <th class='product-price' style='width:10%; font-size:12px''> DP (₱) </th> 
                 <th class='product-price' style='width:10%; font-size:12px; display:none''>BV</th>
 
			    <th class='product-quantity' style='width:5%; font-size:12px''> Quantity </th> 
           
          
			    <th class='product-remove' style='width:10%; font-size:12px''>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th> 
		    </tr> 
	        </thead> 
            </table>
            ";
        }
    }

    public void BindCategory()
    {
        StringBuilder strbCat = new StringBuilder();
        DataTable _datatable = objDUT.GetDataTableSP("sp_getcartCategory");
        strbCat.Append("<div class='adanced lists-Cog-2' style=' padding-left: 10px; '><p style=' text-align: center; '><strong>Browse Category</strong></p> <table style='width: 100%;'><tr> ");
        int x = 0;
        for (int j = 0; j < 4; j++)
        {
            strbCat.Append(" <td> <ul>");
            for (int i = 1; i < 7; i++)
            {
                strbCat.Append("  <li>" + _datatable.Rows[x]["categoryname"].ToString() + "</li>");
                x = x + 1;
            }
            strbCat.Append(" </td> </ul>");
        }
        strbCat.Append("</tr></table> </div>");
        Literal_CartCategoryList.Text = strbCat.ToString();
        _datatable.Dispose();
        Session["CartCategoryText"] = strbCat.ToString();
    }
    public void bind_tto()
    {
        StringBuilder strbCat2 = new StringBuilder();
        strbCat2.Append("<div class='adanced lists-Cog-2' style=' padding-left: 10px; '><p style=' text-align: center; '><strong>Today's Top Offers</strong></p> </div>");
        strbCat2.Append("<table><tr>");
        DataTable _datatable2 = objDUT.GetDataTableSP("sp_getcarttodayTopOffer");
        for (int i = 0; i < _datatable2.Rows.Count; i++)
        {
            strbCat2.Append(@"<td>
                            <img src='" + _datatable2.Rows[i]["imgurl"] + @"'  height='43' width='37' style='width: 100px;'>
                            </td>
                                <td style='text-align: left; font-size: 12px;'>  " + _datatable2.Rows[i]["pname"] + @"</td>
                            ");

        }

        strbCat2.Append("</tr></table>");
        Literal_tto.Text = strbCat2.ToString();
        Session["CartTTOText"] = strbCat2.ToString();
    }
    public StringBuilder bind_ttosb()
    {
        StringBuilder strbCat2 = new StringBuilder();
        strbCat2.Append("<div class='adanced lists-Cog-2' style=' padding-left: 10px; '><p style=' text-align: center; '><strong>Today's Top Offers</strong></p> </div>");
        strbCat2.Append("<table><tr>");
        DataTable _datatable2 = objDUT.GetDataTableSP("sp_getcarttodayTopOffer");
        for (int i = 0; i < _datatable2.Rows.Count; i++)
        {
            strbCat2.Append(@"<td>
                           <a href=" + webRoot + "Product/" + _datatable2.Rows[i]["producturl"].ToString() + "/SKU/" + _datatable2.Rows[i]["pcode"].ToString() + "/" + Encryption64.Encrypt(_datatable2.Rows[i]["pid"].ToString(), CryptoKey) + "> <img src='" + _datatable2.Rows[i]["imgurl"] + @"'  height='43' width='37' style='width: 100px;'></a>
                            </td>
                              <td style='text-align: left; font-size: 12px;'>  " + _datatable2.Rows[i]["pname"] + @"</td>
                            ");

        }

        strbCat2.Append("</tr></table>");
        Literal_tto.Text = strbCat2.ToString();
        return strbCat2;
    }

    protected void CartItems_DataBound(object sender, RepeaterItemEventArgs e)
    {
        int Qty = 0;
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Literal cartQty = e.Item.FindControl("Literal_CartQuantity") as Literal;
            Literal Literal_SavedAmount = e.Item.FindControl("Literal_SavedAmount") as Literal;
            HiddenField cartHiddenField_Quantity = e.Item.FindControl("cartHiddenField_Quantity") as HiddenField;
            HiddenField cartHiddenField_ProductID = e.Item.FindControl("cartHiddenField_ProductID") as HiddenField;
            HiddenField cartHiddenField_InStock = e.Item.FindControl("cartHiddenField_InStock") as HiddenField;
            HiddenField cartHiddenField_SavedAmt = e.Item.FindControl("cartHiddenField_SavedAmt") as HiddenField;
            HiddenField cartHiddenField_usedascombo = e.Item.FindControl("cartHiddenField_usedascombo") as HiddenField;
         // HiddenField HiddenField_IsDeliveredLocation = e.Item.FindControl("HiddenField_IsDeliveredLocation") as HiddenField;
            HiddenField HiddenField_URl = e.Item.FindControl("HiddenField_URl") as HiddenField;
            HiddenField HiddenField_productName = e.Item.FindControl("HiddenField_productName") as HiddenField;
            HiddenField HiddenField_skuno = e.Item.FindControl("HiddenField_skuno") as HiddenField;
            
            //Label Label_shipDetails = e.Item.FindControl("Label_shipDetails") as Label;
            Label lbl_deliveredlocation = e.Item.FindControl("lbl_deliveredlocation") as Label;
            Literal Literal_imagebadge = e.Item.FindControl("Literal_imagebadge") as Literal;
            Literal Literal_productName = e.Item.FindControl("Literal_productName") as Literal;
            Literal Literal_skuno = e.Item.FindControl("Literal_sku") as Literal;
            Literal cart_attribute = e.Item.FindControl("cart_attribute") as Literal;
            Literal remove_button = e.Item.FindControl("remove_button") as Literal;
 
            
            Repeater Repeater2 = (Repeater)e.Item.FindControl("Repeater2");
            Qty = Convert.ToInt32(cartHiddenField_Quantity.Value);
            stbl = new StringBuilder();
            //if (Convert.ToInt32(HiddenField_IsDeliveredLocation.Value) < 1 || Convert.ToInt32(HiddenField_IsDeliveredLocation.Value) > 1)
            //{
            //    Label_shipDetails.Visible = false;
            //    lbl_deliveredlocation.Visible = true;
            //    errorpinmessage.Visible = true;
            //}
           // if (Convert.ToInt64(cartHiddenField_usedascombo.Value) > 0 )
           // {
           //     remove_button.Visible = false;
           // stbl.Append("<div style=' width: 30px; height: 30px; position: absolute; background: #F5F5F5; border-radius: 5px; margin-left: 20px; margin-top: -5px; text-align: center; font-weight: bold; vertical-align: middle; '> " + Qty + " </div>");
           //// Label_shipDetails.Text = "Apply with in Combo not individual ";
           // Literal_imagebadge.Text = " <div class='rem' style=' width: 20px; height: 20px; position: absolute; background: #580000; border-radius: 50px; margin-left: 55px; margin-top: -5px; text-align:center; color:white'>c</div> ";

           // Literal_productName.Text = "<a  style='display: block;' > " + HiddenField_productName.Value.ToString() + "</a>  ";
           // Label_shipDetails.Visible = false;
            //}
            //else
            //{
            remove_button.Text = " <a href='#' onclick='RemoveProductfromCart(" + cartHiddenField_ProductID.Value + ")' class='removetocart'> <i class='fa fa-times'></i></a>";
            Literal_productName.Text = "<a >" + HiddenField_productName.Value.ToString() + " </a> ";
            Literal_skuno.Text = "<span style='color: #207288;font-size: 12px;'>SKU No. : " + HiddenField_skuno.Value + "</span>";
                cart_attribute.Text = "";
            stbl.Append(
                Int32.Parse(cartHiddenField_InStock.Value.ToString()) > 0 ?
                            @"  <select id='cartQuantityBox" + cartHiddenField_ProductID.Value + "'  style='width: 50px;'  onchange='CartItemDDLChange(" + cartHiddenField_ProductID.Value + @")'>
                            " +
                            BindSelectItem(Qty + 5, Qty)
                          // BindSelectItem(Convert.ToInt32(objDUT.GetScalar("select [dbo].[getqty](" + Convert.ToInt64(cartHiddenField_ProductID.Value) + ",'quantity')")), Qty)
                             + @"
                            </select>"
                         //  : " <img src='" + Application["WebRoot"] + "ShopingCart/img/cart-soldOut.png' style='background: rgba(255, 255, 255, 0.08); border: none; padding: 10px; width: 36px; box-shadow: none;' Alt='Sold Out' />"
                          : "<div style=' width: 30px; height: 30px; background: #F5F5F5; border-radius: 5px; margin-left: 20px; margin-top: -5px; text-align: center; font-weight: bold; vertical-align: middle; '> " + Qty + " </div>"
                );
        //}
            cartQty.Text = stbl.ToString();
            Literal_SavedAmount.Text = Convert.ToDecimal(cartHiddenField_SavedAmt.Value) > 0 ?
                " <span>" + string.Format("{0:f}", Convert.ToDecimal(cartHiddenField_SavedAmt.Value)) + "</span> "
            : "" ;
            
            //DataTable dt2 = objDUT.GetDataTable(" Select * from [dbo].[CartAttrubute] (" + cartHiddenField_ProductID.Value + ")");
            //Repeater2.DataSource = dt2;
            //Repeater2.DataBind();
        }
    }

    public string BindSelectItem(int length, int seletedval)
    {
        string Sval = "";
        string alltext = "";
        for (int j = 1; j <= length; j++)
       // for(int j = 1; j < 6; j++)
        {
            Sval = j == seletedval ? "selected='selected'" : "";
            alltext += " <option value='" + j + "' " + Sval + @">" + j + "</option>";
        }
        return alltext;

    }

    public void GetCartDetails(string CookiesID)
    {
        SqlParameter[] param = new SqlParameter[11];
        param[0] = new SqlParameter("@pid", SqlDbType.BigInt);
        param[0].Value = 0;
        param[1] = new SqlParameter("@CookiedID", SqlDbType.Int);
        param[1].Value = Int32.Parse(CookiesID);
        param[2] = new SqlParameter("@Regno", SqlDbType.BigInt);
        param[2].Value = 0;
        param[3] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
        param[3].Value = "";
        param[4] = new SqlParameter("@totalItem", SqlDbType.Int);
        param[4].Direction = ParameterDirection.Output;
        param[5] = new SqlParameter("@totalsubItem", SqlDbType.Int);
        param[5].Direction = ParameterDirection.Output;
        param[6] = new SqlParameter("@payableAmt", SqlDbType.Money);
        param[6].Direction = ParameterDirection.Output;
        param[7] = new SqlParameter("@ShipAmt", SqlDbType.Money);
        param[7].Direction = ParameterDirection.Output;
        param[8] = new SqlParameter("@Amount", SqlDbType.Money);
        param[8].Direction = ParameterDirection.Output;
        //param[9] = new SqlParameter("@dp", SqlDbType.Money);
        //param[9].Direction = ParameterDirection.Output;
        param[9] = new SqlParameter("@Totalamount", SqlDbType.Money);
        param[9].Direction = ParameterDirection.Output;
        param[10] = new SqlParameter("@totalbv", SqlDbType.Money);
        param[10].Direction = ParameterDirection.Output;
        cnn.Open();
        cmd = new SqlCommand();
        
        cmd.Connection = cnn;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.CommandText = "SP_CartDetails1";
        cmd.CommandTimeout = 18000;
        for (int i = 0; i < param.Length; i++)
        {
            cmd.Parameters.Add(param[i]);
        }
   
        cmd.ExecuteNonQuery();
        int totalItem = Int32.Parse(cmd.Parameters["@totalItem"].Value.ToString());
       // int totalsubItem = Int32.Parse(cmd.Parameters["@totalsubItem"].Value.ToString());
        Decimal payableAmt = Convert.ToDecimal(cmd.Parameters["@payableAmt"].Value.ToString());
        Decimal ShipAmt = Convert.ToDecimal(cmd.Parameters["@ShipAmt"].Value.ToString());
        Decimal Amount = Convert.ToDecimal(cmd.Parameters["@Amount"].Value.ToString());
        Decimal Totalbv = Convert.ToDecimal(cmd.Parameters["@totalbv"].Value.ToString());
        Decimal Totalamount = Convert.ToDecimal(cmd.Parameters["@Totalamount"].Value.ToString());
       
        cnn.Dispose();
        cnn = null;
        crtdtls.TotalItem = totalItem;
       // crtdtls.TotalSubItem = totalsubItem;
       // lblUserControltotalAmt.Text =  string.Format("{0:f}" ,  Convert.ToDouble(payableAmt.ToString())); 
        crtdtls.PayableAmt = payableAmt ;
        crtdtls.ShipmentAmt = ShipAmt;
        //if (crtdtls.ShipmentAmt == 0)
        //{
        //    crtdtls.ShipmentAmt = ShipAmt;
        //}
        crtdtls.Amount = Amount;
       // crtdtls.Totaldp = Totaldp;
       // crtdtls.Totalamount = Totalamount;
        crtdtls.TotalBv = Convert.ToDecimal(string.Format("{0:f}", Convert.ToDouble(Totalbv.ToString())));  //; Convert.ToDecimal(objDUT.GetScalar("select sum((dbo.UFN_getPoints(pid,1))*Qty) from cart_product where Combo_PID=0 and cuid=(Select cuid from Cart_User where CookiesID=" + Convert.ToInt64(CookiesID) + " )"));
      //  crtdtls.TotalBv = Convert.ToDecimal(objDUT.GetScalar("select [dbo].[Get_totalbv](" + Convert.ToInt64(CookiesID) + "," + Convert.ToInt32(((Customer)(Session["Customer"])).subid)+ ")")); 
        crtdtls.CookiesID = CookiesID;
        Session["CartDetails"] = crtdtls;
   
    }

}
