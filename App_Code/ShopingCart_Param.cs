using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for ShopingCart_Param
/// </summary>
public class ShopingCart_Param
{
	public ShopingCart_Param()
	{
		//
		// TODO: Add constructor logic here
		//
	}
}
public class SCCategory_param
{
    private string _categoryid = string.Empty;
    public string categoryid {
        get
        {
            return _categoryid;
        }
        set
        {
            _categoryid = value;
        }
    }

    private string _catalogid = string.Empty;
    public string catalogid {
        get
        {
            return _catalogid;
        }
        set
        {
            _catalogid = value;
        }
    }

    private string _categoryname = string.Empty;
    public string categoryname
    {
        get
        {
            return _categoryname;
        }
        set
        {
            _categoryname = value;
        }
    }

    private string _Active = string.Empty;
    public string Active {
        get
        {
            return _Active;
        }
        set
        {
            _Active = value;
        }
    }

    private string _onHome = string.Empty;
    public string onHome
    {
        get
        {
            return _onHome;
        }
        set
        {
            _onHome = value;
        }
    }
}

public class SCProduct_param
{
    private string _slid = string.Empty;
    public string querytype { get; set; }

    public string slid
    {
        get
        {
            return _slid;
        }
        set
        {
            _slid = value;
        }
    }

    private string _size = string.Empty;

    public string size
    {
        get
        {
            return _size;
        }
        set
        {
            _size = value;
        }
    }

    private string _Gtotal = string.Empty;

    public string Gtotal
    {
        get
        {
            return _Gtotal;
        }
        set
        {
            _Gtotal = value;
        }
    }

    private string _Total = string.Empty; 

    public string Total
    {
        get
        {
            return _Total;
        }
        set
        {
            _Total = value;
        }
    }

    private string _Shipid = string.Empty;

    public string Shipid
    {
        get
        {
            return _Shipid;
        }
        set
        {
            _Shipid = value;
        }
    }

    private string _Discount = string.Empty;

    public string Discount
    {
        get
        {
            return _Discount;
        }
        set
        {
            _Discount = value;
        }
    }


    private string _checkmanid = string.Empty;

    public string checkmanid
    {
        get
        {
            return _checkmanid;
        }
        set
        {
            _checkmanid = value;
        }
    }

    private string _subid = string.Empty;

    public string subid
    {
        get
        {
            return _subid;
        }
        set
        {
            _subid = value;
        }
    }


    private string _Qty = string.Empty;

    public string Qty
    {
        get
        {
            return _Qty;
        }
        set
        {
            _Qty = value;
        }
    }
    
    
    private string _ProductID = string.Empty;

    public string ProductID
    {
        get
        {
            return _ProductID;
        }
        set
        {
            _ProductID = value;
        }
    }

    private string _OrderBy = string.Empty;
    public string OrderBy
    {
        get
        {
            return _OrderBy;
        }
        set
        {
            _OrderBy = value;
        }
    }
    private string _CategoryName = string.Empty;
    public string CategoryName
    {
        get
        {
            return _CategoryName;
        }
        set
        {
            _CategoryName = value;
        }
    }
    private string _CategoryID = string.Empty;
    public string CategoryID
    {
        get
        {
            return _CategoryID;
        }
        set
        {
            _CategoryID = value;
        }
    }

    private string _SubCategoryID = string.Empty;
    public string SubCategoryID
    {
        get
        {
            return _SubCategoryID;
        }
        set
        {
            _SubCategoryID = value;
        }
    }
    private string _SubCategoryName = string.Empty;
    public string SubCategoryName
    {
        get
        {
            return _SubCategoryName;
        }
        set
        {
            _SubCategoryName = value;
        }
    }


    private string _PageIndex = string.Empty;
    public string PageIndex
    {
        get
        {
            return _PageIndex;
        }
        set
        {
            _PageIndex = value;
        }
    }
    private string _PageSize = string.Empty;
    public string PageSize
    {
        get
        {
            return _PageSize;
        }
        set
        {
            _PageSize = value;
        }
    }
    private string _new_product = string.Empty;
    public string new_product
    {
        get
        {
            return _new_product;
        }
        set
        {
            _new_product = value;
        }
    }
}