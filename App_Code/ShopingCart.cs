using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for ShopingCart
/// </summary>
public class ShopingCart
{
    public ShopingCart()
    {
        //
        // TODO: Add constructor logic here
        //
    }
}

[Serializable]
public partial class SCCategory
{
    public string categoryid { get; set; }
    public string catalogid { get; set; }
    public string categoryname { get; set; }
    public string Active { get; set; }
    public string onHome { get; set; }
    public string NoofProduct { get; set; }
}

[Serializable]
public partial class SCSubcategory
{
    public string scid { get; set; }
    public string cid { get; set; }
    public string scatcode { get; set; }
    public string scatname { get; set; }
    public string sdesc { get; set; }
    public string active { get; set; }
    public string onHome { get; set; }
    public string NoofProduct { get; set; }
    public string catvisiblestatus { get; set; }
    public HtmlString displaymenu { get; set; }
}

[Serializable]
public partial class SCproduct
{
    public string shipingcharge { get; set; }
    public string totamt { get; set; }

    public string size { get; set; }
    public string totalbv { get; set; }
    public string GrandTotal { get; set; }
    public string RelatedProductcategoryname { get; set; }
    public string pid { get; set; }
    public string Pcat { get; set; }
    public string pCode { get; set; }
    public string pName { get; set; }
    public string pDesc { get; set; }
    public string Pimage { get; set; }
    public string dp { get; set; }
    public string bv { get; set; }
    public string mrp { get; set; }
    public string netprofit { get; set; }
    public string directdiscount { get; set; }
    public string puc { get; set; }
    public string pActive { get; set; }
    public string barcode { get; set; }
    public string actualcost { get; set; }
    public string expenseRate { get; set; }
    public string TaxRate { get; set; }
    public string TaxAmount { get; set; }
    public string NonTaxAmount { get; set; }
    public string Point { get; set; }
    public string Dmargin { get; set; }
    public string handlingCost { get; set; }
    public string total_Quantity { get; set; }
    public string Inprocess_Quantity { get; set; }
    public string Dispatch_Quantity { get; set; }
    public string totalquantity { get; set; }
    public string quantityondemand { get; set; }
    public string scid { get; set; }
    public string brandid { get; set; }
    public string catalogid { get; set; }
    public string subcat { get; set; }
    public string new_product { get; set; }
    public string views { get; set; }
    public string shortdesc { get; set; }
    public string featured { get; set; }
    public string slid { get; set; }
    public string companyapproved { get; set; }
    public string companydiscount { get; set; }
    public string approvedby { get; set; }
    public string approveddate { get; set; }
    public string regdate { get; set; }
    public string custId { get; set; }
    public string checkmanid { get; set; }
    public string cid { get; set; }
    public string scatcode { get; set; }
    public string scatname { get; set; }
    public string sdesc { get; set; }
    public string active { get; set; }

    public string categoryid { get; set; }

    public string categoryname { get; set; }
    public string Active { get; set; }
    public string onHome { get; set; }
    public string imgid { get; set; }

    public string imgname { get; set; }
    public string imgurl { get; set; }
    public string defaultimg { get; set; }
    public string isactive { get; set; }
    public string isdeleted { get; set; }
    public string createdon { get; set; }
    public string productnameupdated { get; set; }
    public string data { get; set; }
    public Int64 pageCount { get; set; }
}


[Serializable]
public partial class SCSubcategoryImages
{
    public string scid { get; set; }
    public string ImageUrl { get; set; }
    public string productid { get; set; }
    public string imgnname { get; set; }

}



[Serializable]
public partial class SizeFilter
{
    public string productid { get; set; }
    public string subcatID { get; set; }
    public string SizeName { get; set; }
    public string SizeID { get; set; }
    public string Noofproduct { get; set; }

}

[Serializable]
public partial class BrandFilter
{
    public string productid { get; set; }
    public string subcatID { get; set; }
    public string BrandName { get; set; }
    public string BrandID { get; set; }
    public string Noofproduct { get; set; }

}


[Serializable]
public partial class ColorFilter
{
    public string productid { get; set; }
    public string subcatID { get; set; }
    public string ColorName { get; set; }
    public byte[] ColorImage { get; set; }
    public string ColorID { get; set; }
    public string Noofproduct { get; set; }

}

[Serializable]
public partial class DiscountFilter
{
    public string productid { get; set; }
    public string subcatID { get; set; }
    public string DiscountRate { get; set; }
    public string Noofproduct { get; set; }

}


[Serializable]
public partial class CartItem
{
    public string ProductID { get; set; }
    public string Quantity { get; set; }
    public string CookiesID { get; set; }
    public string Regno { get; set; }
    public string Emailid { get; set; }
    public string IP { get; set; }
    public string type { get; set; }
}

[Serializable]
public partial class CartDetails
{
    public string ProductID { get; set; }
    public string CookiesID { get; set; }
    public string Regno { get; set; }
    public string Emailid { get; set; }
    public Int32 TotalItem { get; set; }
    public Int32 TotalSubItem { get; set; }
    public Decimal PayableAmt { get; set; }
    public Decimal ShipmentAmt { get; set; }
    public Decimal Totaldp { get; set; }
    public Decimal Amount { get; set; }
    public Decimal Totalamount { get; set; }
    public Decimal TotalBv { get; set; }
}

[Serializable]
public partial class ProductInfo
{
    public string ProductID { get; set; }
    public string ColorId { get; set; }
    public string SizeID { get; set; }
}