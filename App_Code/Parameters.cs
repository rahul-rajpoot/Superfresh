using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Parameters
/// </summary>
public class Parameters
{
    public Parameters()
    {
        //
        // TODO: Add constructor logic here
        //
    }
}
#region Message Parameters
public class Message_Param
{
    private string _PageIndex;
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
    private string _PageSize;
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
    private string _Loginid;
    public string Loginid
    {
        get
        {
            return _Loginid;
        }
        set
        {
            _Loginid = value;
        }
    }
    private string _regno;
    public string Regno
    {
        get
        {
            return _regno;
        }
        set
        {
            _regno = value;
        }
    }

}
#endregion

#region Invoice Parameters
public class Invoice_Param
{
    private long _TransactionNo;
    public long TransactionNo
    {
        get
        {
            return _TransactionNo;
        }
        set
        {
            _TransactionNo = value;
        }

    }
}
#endregion

#region Evoucher request Parameters
public class Request_Param
{
    private string _RefRegNo = string.Empty;
    public string RefRegNo
    {
        get
        {
            return _RefRegNo;
        }
        set
        {
            _RefRegNo = value;
        }
    }
    private string _kid = string.Empty;
    public string kid
    {
        get
        {
            return _kid;
        }
        set
        {
            _kid = value;
        }
    }
    private string _SEQty = string.Empty;
    public string SEQty
    {
        get
        {
            return _SEQty;
        }
        set
        {
            _SEQty = value;
        }
    }
    private string _paymode = string.Empty;
    public string paymode
    {
        get
        {
            return _paymode;
        }
        set
        {
            _paymode = value;
        }
    }
    private string _refNo = string.Empty;
    public string refNo
    {
        get
        {
            return _refNo;
        }
        set
        {
            _refNo = value;
        }
    }
    private string _bankName = string.Empty;
    public string bankName
    {
        get
        {
            return _bankName;
        }
        set
        {
            _bankName = value;
        }
    }
    private string _comment = string.Empty;
    public string comment
    {
        get
        {
            return _comment;
        }
        set
        {
            _comment = value;
        }
    }

    private string _vatRates = string.Empty;
    public string vatRates
    {
        get
        {
            return _vatRates;
        }
        set
        {
            _vatRates = value;
        }
    }
    private string _vatAmount = string.Empty;
    public string vatAmount
    {
        get
        {
            return _vatAmount;
        }
        set
        {
            _vatAmount = value;
        }
    }

    private string _disc = string.Empty;
    public string disc
    {
        get
        {
            return _disc;
        }
        set
        {
            _disc = value;
        }
    }
    private string _shipingRate = string.Empty;
    public string shipingRate
    {
        get
        {
            return _shipingRate;
        }
        set
        {
            _shipingRate = value;
        }
    }
    private string _shipAmount = string.Empty;
    public string shipAmount
    {
        get
        {
            return _shipAmount;
        }
        set
        {
            _shipAmount = value;
        }
    }
    private string _netAmount = string.Empty;
    public string netAmount
    {
        get
        {
            return _netAmount;
        }
        set
        {
            _netAmount = value;
        }
    }
    private string _RLinkTo = string.Empty;
    public string RLinkTo
    {
        get
        {
            return _RLinkTo;
        }
        set
        {
            _RLinkTo = value;
        }
    }
    private string _SecurityPIN = string.Empty;
    public string SecurityPIN
    {
        get
        {
            return _SecurityPIN;
        }
        set
        {
            _SecurityPIN = value;
        }
    }
    private string _shiprateType = string.Empty;
    public string shiprateType
    {
        get
        {
            return _shiprateType;
        }
        set
        {
            _shiprateType = value;
        }
    }
}
#endregion

#region Bank Details Parameters
public class Bank_Param
{

    private string _Bankname = string.Empty;
    public string Bankname
    {
        get
        {
            return _Bankname;
        }
        set
        {
            _Bankname = value;
        }
    }
    private string _Branchcode = string.Empty;
    public string Branchcode
    {
        get
        {
            return _Branchcode;
        }
        set
        {
            _Branchcode = value;
        }
    }
    private string _ifsccode = string.Empty;
    public string ifsccode
    {
        get
        {
            return _ifsccode;
        }
        set
        {
            _ifsccode = value;
        }
    }
    private string _Branchname = string.Empty;
    public string Branchname
    {
        get
        {
            return _Branchname;
        }
        set
        {
            _Branchname = value;
        }
    }
    private string _accountno = string.Empty;
    public string accountno
    {
        get
        {
            return _accountno;
        }
        set
        {
            _accountno = value;
        }
    }
    private string _accountholdername = string.Empty;
    public string accountholdername
    {
        get
        {
            return _accountholdername;
        }
        set
        {
            _accountholdername = value;
        }
    }
    private string _accountType = string.Empty;
    public string accountType
    {
        get
        {
            return _accountType;
        }
        set
        {
            _accountType = value;
        }
    }
    private string _BankAddress = string.Empty;
    public string BankAddress
    {
        get
        {
            return _BankAddress;
        }
        set
        {
            _BankAddress = value;
        }
    }
    private string _regno = string.Empty;
    public string regno
    {
        get
        {
            return _regno;
        }
        set
        {
            _regno = value;
        }
    }

}
#endregion

#region Payout Request
public class PayoutReq_parma
{
    private string _mRegNo = string.Empty;
    public string mRegNo
    {
        get
        {
            return _mRegNo;
        }
        set
        {
            _mRegNo = value;
        }
    }
    private string _Amount = string.Empty;
    public string Amount
    {
        get
        {
            return _Amount;
        }
        set
        {
            _Amount = value;
        }
    }
    private string _BankName = string.Empty;
    public string BankName
    {
        get
        {
            return _BankName;
        }
        set
        {
            _BankName = value;
        }
    }
    private string _swiftCode = string.Empty;
    public string swiftCode
    {
        get
        {
            return _swiftCode;
        }
        set
        {
            _swiftCode = value;
        }
    }
    private string _accountName = string.Empty;
    public string accountName
    {
        get
        {
            return _accountName;
        }
        set
        {
            _accountName = value;
        }
    }
    private string _accountNumber = string.Empty;
    public string accountNumber
    {
        get
        {
            return _accountNumber;
        }
        set
        {
            _accountNumber = value;
        }
    }
    private string _accountType = string.Empty;
    public string accountType
    {
        get
        {
            return _accountType;
        }
        set
        {
            _accountType = value;
        }
    }
    private string _branch = string.Empty;
    public string branch
    {
        get
        {
            return _branch;
        }
        set
        {
            _branch = value;
        }
    }
    private string _ip = string.Empty;
    public string ip
    {
        get
        {
            return _ip;
        }
        set
        {
            _ip = value;
        }
    }
    private string _branchcode = string.Empty;
    public string branchcode
    {
        get
        {
            return _branchcode;
        }
        set
        {
            _branchcode = value;
        }
    }
    private string _ifsccode = string.Empty;
    public string ifsccode
    {
        get
        {
            return _ifsccode;
        }
        set
        {
            _ifsccode = value;
        }
    }

}
#endregion


#region mailbox
public class message_parma
{
    private string _adminstrator = string.Empty;
    public string adminstrator
    {
        get
        {
            return _adminstrator;
        }
        set
        {
            _adminstrator = value;
        }
    }
    private string _Member = string.Empty;
    public string Member
    {
        get
        {
            return _Member;
        }
        set
        {
            _Member = value;
        }
    }
    private string _from = string.Empty;
    public string from
    {
        get
        {
            return _from;
        }
        set
        {
            _from = value;
        }
    }
    private string _to = string.Empty;
    public string to
    {
        get
        {
            return _to;
        }
        set
        {
            _to = value;
        }
    }
    private string _subject = string.Empty;
    public string subject
    {
        get
        {
            return _subject;
        }
        set
        {
            _subject = value;
        }
    }
    private string _messagetype = string.Empty;
    public string messagetype
    {
        get
        {
            return _messagetype;
        }
        set
        {
            _messagetype = value;
        }
    }
    private string _message = string.Empty;
    public string message
    {
        get
        {
            return _message;
        }
        set
        {
            _message = value;
        }
    }
    private string _toall = string.Empty;
    public string toall
    {
        get
        {
            return _toall;
        }
        set
        {
            _toall = value;
        }
    }
    private string _fromRegno = string.Empty;
    public string fromRegno
    {
        get
        {
            return _fromRegno;
        }
        set
        {
            _fromRegno = value;
        }
    }
    private string _adminid = string.Empty;
    public string adminid
    {
        get
        {
            return _adminid;
        }
        set
        {
            _adminid = value;
        }
    }
    private string _QuertType = string.Empty;
    public string QuertType
    {
        get
        {
            return _QuertType;
        }
        set
        {
            _QuertType = value;
        }
    }
}
#endregion
#region /*  City_Param  */
public class City_Param
{
    private string _CID = string.Empty;
    public string CID
    {
        get
        {
            return _CID;
        }
        set
        {
            _CID = value;
        }
    }
    private string _SID = string.Empty;
    public string SID
    {
        get
        {
            return _SID;
        }
        set
        {
            _SID = value;
        }
    }
    private string _stateName = string.Empty;
    public string stateName
    {
        get
        {
            return _stateName;
        }
        set
        {
            _stateName = value;
        }
    }


    private string _distID = string.Empty;
    public string distID
    {
        get
        {
            return _distID;
        }
        set
        {
            _distID = value;
        }
    }


    private string _CTID = string.Empty;
    public string CTID
    {
        get
        {
            return _CTID;
        }
        set
        {
            _CTID = value;
        }
    }


    private string _cityName = string.Empty;
    public string cityName
    {
        get
        {
            return _cityName;
        }
        set
        {
            _cityName = value;
        }
    }




    private string _Active = string.Empty;
    public string Active
    {
        get
        {
            return _Active;
        }
        set
        {
            _Active = value;
        }
    }

    private string _Querytype = string.Empty;
    public string Querytype
    {
        get
        {
            return _Querytype;
        }
        set
        {
            _Querytype = value;
        }
    }

    private string _intResult = string.Empty;
    public string intResult
    {
        get
        {
            return _intResult;
        }
        set
        {
            _intResult = value;
        }
    }


    private string _Pincode = string.Empty;
    public string Pincode
    {
        get
        {
            return _Pincode;
        }
        set
        {
            _Pincode = value;
        }
    }




}
#endregion
#region /*  state_Param  */
public class state_Param
{
    private string _CID = string.Empty;
    public string CID
    {
        get
        {
            return _CID;
        }
        set
        {
            _CID = value;
        }
    }
    private string _SID = string.Empty;
    public string SID
    {
        get
        {
            return _SID;
        }
        set
        {
            _SID = value;
        }
    }
    private string _stateName = string.Empty;
    public string stateName
    {
        get
        {
            return _stateName;
        }
        set
        {
            _stateName = value;
        }
    }
    private string _Active = string.Empty;
    public string Active
    {
        get
        {
            return _Active;
        }
        set
        {
            _Active = value;
        }
    }

    private string _Querytype = string.Empty;
    public string Querytype
    {
        get
        {
            return _Querytype;
        }
        set
        {
            _Querytype = value;
        }
    }

    private string _intResult = string.Empty;
    public string intResult
    {
        get
        {
            return _intResult;
        }
        set
        {
            _intResult = value;
        }
    }



}
#endregion
#region /*  District_Param  */
public class District_Param
{
    private string _CID = string.Empty;
    public string CID
    {
        get
        {
            return _CID;
        }
        set
        {
            _CID = value;
        }
    }
    private string _SID = string.Empty;
    public string SID
    {
        get
        {
            return _SID;
        }
        set
        {
            _SID = value;
        }
    }
    private string _stateName = string.Empty;
    public string stateName
    {
        get
        {
            return _stateName;
        }
        set
        {
            _stateName = value;
        }
    }


    private string _distID = string.Empty;
    public string distID
    {
        get
        {
            return _distID;
        }
        set
        {
            _distID = value;
        }
    }


    private string _DistName = string.Empty;
    public string DistName
    {
        get
        {
            return _DistName;
        }
        set
        {
            _DistName = value;
        }
    }
    private string _Active = string.Empty;
    public string Active
    {
        get
        {
            return _Active;
        }
        set
        {
            _Active = value;
        }
    }

    private string _Querytype = string.Empty;
    public string Querytype
    {
        get
        {
            return _Querytype;
        }
        set
        {
            _Querytype = value;
        }
    }

    private string _intResult = string.Empty;
    public string intResult
    {
        get
        {
            return _intResult;
        }
        set
        {
            _intResult = value;
        }
    }



}
#endregion
#region /*  Product_param  */
public class Product_param
{
    private string _pid;
    public string pid
    {
        get
        {
            return _pid;
        }
        set
        {
            _pid = value;
        }
    }
    private string _QueryType;
    public string QueryType
    {
        get
        {
            return _QueryType;
        }
        set
        {
            _QueryType = value;
        }
    }

    private int _productid = 0;
    public int Productid
    {
        get
        {
            return _productid;
        }
        set
        {
            _productid = value;
        }
    }
    private string _pName;
    public string pName
    {
        get
        {
            return _pName;
        }
        set
        {
            _pName = value;
        }
    }
    private string _pcat;
    public string pcat
    {
        get
        {
            return _pcat;
        }
        set
        {
            _pcat = value;
        }
    }

    private string _pcode;
    public string pcode
    {
        get
        {
            return _pcode;
        }
        set
        {
            _pcode = value;
        }
    }

    private string _total_Quantity;
    public string total_Quantity
    {
        get
        {
            return _total_Quantity;
        }
        set
        {
            _total_Quantity = value;
        }
    }

    private string _mrp;
    public string mrp
    {
        get
        {
            return _mrp;
        }
        set
        {
            _mrp = value;
        }
    }

    private string _dp;
    public string dp
    {
        get
        {
            return _dp;
        }
        set
        {
            _dp = value;
        }
    }

    private string _imgpath;
    public string imgpath
    {
        get
        {
            return _imgpath;
        }
        set
        {
            _imgpath = value;
        }
    }
    private string _pdesc;
    public string pdesc
    {
        get
        {
            return _pdesc;
        }
        set
        {
            _pdesc = value;
        }
    }

    private string _pactive;
    public string pactive
    {
        get
        {
            return _pactive;
        }
        set
        {
            _pactive = value;
        }
    }

}
#endregion
#region /*  AutoShipProduct_param  */
public class AutoShipProduct_param
{

    private string _type;
    public string type
    {
        get
        {
            return _type;
        }
        set
        {
            _type = value;
        }
    }
    private string _pdesc;
    public string pdesc
    {
        get
        {
            return _pdesc;
        }
        set
        {
            _pdesc = value;
        }
    }
    private string _pcode;
    public string pcode
    {
        get
        {
            return _pcode;
        }
        set
        {
            _pcode = value;
        }
    }

    private string _cid;
    public string cid
    {
        get
        {
            return _cid;
        }
        set
        {
            _cid = value;
        }
    }

    private string _pid;
    public string pid
    {
        get
        {
            return _pid;
        }
        set
        {
            _pid = value;
        }
    }

    private string _pname;
    public string pname
    {
        get
        {
            return _pname;
        }
        set
        {
            _pname = value;
        }
    }

    private string _total_Quantity;
    public string total_Quantity
    {
        get
        {
            return _total_Quantity;
        }
        set
        {
            _total_Quantity = value;
        }
    }

    private string _mrp;
    public string mrp
    {
        get
        {
            return _mrp;
        }
        set
        {
            _mrp = value;
        }
    }


    private string _dp;
    public string dp
    {
        get
        {
            return _dp;
        }
        set
        {
            _dp = value;
        }
    }

    private string _imgpath;
    public string imgpath
    {
        get
        {
            return _imgpath;
        }
        set
        {
            _imgpath = value;
        }
    }


    private string _Catname;
    public string Catname
    {
        get
        {
            return _Catname;
        }
        set
        {
            _Catname = value;
        }
    }

    private string _totalCost;
    public string totalCost
    {
        get
        {
            return _totalCost;
        }
        set
        {
            _totalCost = value;
        }
    }
}
#endregion
#region /*  ProductOrder_Param  */
public class ProductOrder_param
{
    private string _regno = string.Empty;
    public string regno
    {
        get
        {
            return _regno;
        }
        set
        {
            _regno = value;
        }
    }
    private string _username = string.Empty;
    public string username
    {
        get
        {
            return _username;
        }
        set
        {
            _username = value;
        }
    }
    private string _name = string.Empty;
    public string name
    {
        get
        {
            return _name;
        }
        set
        {
            _name = value;
        }
    }
    private string _orderdate_F = string.Empty;
    public string orderdate_F
    {
        get
        {
            return _orderdate_F;
        }
        set
        {
            _orderdate_F = value;
        }
    }
    private string _orderdate_T = string.Empty;
    public string orderdate_T
    {
        get
        {
            return _orderdate_T;
        }
        set
        {
            _orderdate_T = value;
        }
    }
    private string _orderno = string.Empty;
    public string orderno
    {
        get
        {
            return _orderno;
        }
        set
        {
            _orderno = value;
        }
    }
    private string _paymentdate_F = string.Empty;
    public string paymentdate_F
    {
        get
        {
            return _paymentdate_F;
        }
        set
        {
            _paymentdate_F = value;
        }
    }
    private string _paymentdate_T = string.Empty;
    public string paymentdate_T
    {
        get
        {
            return _paymentdate_T;
        }
        set
        {
            _paymentdate_T = value;
        }
    }
    private string _paymode = string.Empty;
    public string paymode
    {
        get
        {
            return _paymode;
        }
        set
        {
            _paymode = value;
        }
    }
    private string _totalamount_S = string.Empty;
    public string totalamount_S
    {
        get
        {
            return _totalamount_S;
        }
        set
        {
            _totalamount_S = value;
        }
    }
    private string _totalamount_E = string.Empty;
    public string totalamount_E
    {
        get
        {
            return _totalamount_E;
        }
        set
        {
            _totalamount_E = value;
        }
    }
    private string _paymentstatus = string.Empty;
    public string paymentstatus
    {
        get
        {
            return _paymentstatus;
        }
        set
        {
            _paymentstatus = value;
        }
    }
    private string _ordertype = string.Empty;
    public string ordertype
    {
        get
        {
            return _ordertype;
        }
        set
        {
            _ordertype = value;
        }
    }

    private string _orderstatus = string.Empty;
    public string orderstatus
    {
        get
        {
            return _orderstatus;
        }
        set
        {
            _orderstatus = value;
        }
    }
    private string _invno = string.Empty;
    public string invno
    {
        get
        {
            return _invno;
        }
        set
        {
            _invno = value;
        }
    }

}
#endregion
#region Transewallet
public class tranewallet_param
{



    private string _fregno;
    public string fromregno
    {
        get
        {
            return _fregno;
        }
        set
        {
            _fregno = value;
        }
    }

    private string _toregno;
    public string toregno
    {
        get
        {
            return _toregno;
        }
        set
        {
            _toregno = value;
        }
    }



    private string _remark;
    public string remark
    {
        get
        {
            return _remark;
        }
        set
        {
            _remark = value;
        }
    }

    private string _amt;
    public string amt
    {
        get
        {
            return _amt;
        }
        set
        {
            _amt = value;
        }
    }

}
#endregion
//-----------------------------New Add--------------------------
#region Catalog
public class Catalog_param
{
    private int _catalogid;
    public int catalogid
    {
        get
        {
            return _catalogid;
        }
        set
        {
            _catalogid = value;
        }
    }
    private string _cid;
    public string cid
    {
        get
        {
            return _cid;
        }
        set
        {
            _cid = value;
        }
    }
    private string _catalogname;
    public string catalogname
    {
        get
        {
            return _catalogname;
        }
        set
        {
            _catalogname = value;
        }
    }
    private bool _catStatus;
    public bool catStatus
    {
        get
        {
            return _catStatus;
        }
        set
        {
            _catStatus = value;
        }
    }
    private string _Querytype;
    public string Querytype
    {
        get
        {
            return _Querytype;
        }
        set
        {
            _Querytype = value;
        }
    }

    private int _selctedval;
    public int selctedval
    {
        get
        {
            return _selctedval;
        }
        set
        {
            _selctedval = value;
        }
    }


    public object catalogstatus { get; set; }
}
#endregion
#region category
public class Category_param
{

    private int _pid;
    public int pid
    {
        get
        {
            return _pid;
        }
        set
        {
            _pid = value;
        }
    }
    private string _shippchargtype;
    public string shippchargtype
    {
        get
        {
            return _shippchargtype;
        }
        set
        {
            _shippchargtype = value;
        }
    }
    private string _shippingamt;
    public string shippingamt
    {
        get
        {
            return _shippingamt;
        }
        set
        {
            _shippingamt = value;
        }
    }
    private int _categoryid;
    public int categoryid
    {
        get
        {
            return _categoryid;
        }
        set
        {
            _categoryid = value;
        }
    }
    private string _catcode;
    public string catcode
    {
        get
        {
            return _catcode;
        }
        set
        {
            _catcode = value;
        }
    }
    private string _catname;
    public string catname
    {
        get
        {
            return _catname;
        }
        set
        {
            _catname = value;
        }
    }
    private string _catdesc;
    public string catdesc
    {
        get
        {
            return _catdesc;
        }
        set
        {
            _catdesc = value;
        }
    }
    private int _catStatus;
    public int catStatus
    {
        get
        {
            return _catStatus;
        }
        set
        {
            _catStatus = value;
        }
    }


    private string _Querytype;
    public string Querytype
    {
        get
        {
            return _Querytype;
        }
        set
        {
            _Querytype = value;
        }
    }

    private string _cid;
    public string cid
    {
        get
        {
            return _cid;
        }
        set
        {
            _cid = value;
        }
    }
    private int _catalogid;
    public int catalogid
    {
        get
        {
            return _catalogid;
        }
        set
        {
            _catalogid = value;
        }
    }
    private int _VatApplicable;
    public int VatApplicable
    {
        get
        {
            return _VatApplicable;
        }
        set
        {
            _VatApplicable = value;
        }
    }
    private double _comdiscount;
    public double comdiscount
    {
        get
        {
            return _comdiscount;
        }
        set
        {
            _comdiscount = value;
        }
    }
    private double _CBRP;
    public double CBRP
    {
        get
        {
            return _CBRP;
        }
        set
        {
            _CBRP = value;
        }
    }
    private double _MB;
    public double MB
    {
        get
        {
            return _MB;
        }
        set
        {
            _MB = value;
        }
    }
    private double _LRP;
    public double LRP
    {
        get
        {
            return _LRP;
        }
        set
        {
            _LRP = value;
        }
    }
    private double _discount;
    public double discount
    {
        get
        {
            return _discount;
        }
        set
        {
            _discount = value;
        }
    }

    private string _description;
    public string description
    {
        get
        {
            return _description;
        }
        set
        {
            _description = value;
        }
    }
    private double _me;
    public double me
    {
        get
        {
            return _me;
        }
        set
        {
            _me = value;
        }
    }
    private string _shippingApply;
    public string shippingApply
    {
        get
        {
            return _shippingApply;
        }
        set
        {
            _shippingApply = value;
        }
    }
    private string _vouchertype;
    public string vouchertype
    {
        get
        {
            return _vouchertype;
        }
        set
        {
            _vouchertype = value;
        }
    }
    private string _Active;
    public string Active
    {
        get
        {
            return _Active;
        }
        set
        {
            _Active = value;
        }
    }
    private string _onHome;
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

    private string _ActiveLS;
    public string ActiveLS
    {
        get
        {
            return _ActiveLS;
        }
        set
        {
            _ActiveLS = value;
        }
    }

    private string _Activepair;
    public string Activepair
    {
        get
        {
            return _Activepair;
        }
        set
        {
            _Activepair = value;
        }
    }







    private string _url;
    public string url
    {
        get
        {
            return _url;
        }
        set
        {
            _url = value;
        }
    }
    private string _margin;
    public string margin
    {
        get
        {
            return _margin;
        }
        set
        {
            _margin = value;
        }
    }

    private string _handling;
    public string handling
    {
        get
        {
            return _handling;
        }
        set
        {
            _handling = value;
        }
    }

    private string _shipping;
    public string shipping
    {
        get
        {
            return _shipping;
        }
        set
        {
            _shipping = value;
        }
    } 
    private string _subscription;
    public string subscription
    {
        get
        {
            return _subscription;
        }
        set
        {
            _subscription = value;
        }
    }
    private string _CatType;
    public string CatType
    {
        get
        {
            return _CatType;
        }
        set
        {
            _CatType = value;
        }
    }


    private string _Smenu;
    public string Smenu
    {
        get
        {
            return _Smenu;
        }
        set
        {
            _Smenu = value;
        }
    }

    public string slid { get; set; }


    public int fcatid { get; set; }

    public int savepid { get; set; }
}
#endregion

#region/*image master */
public class image_master
{//brandid brandname active description images 

    private string _Querytype;
    public string Querytype
    {
        get
        {
            return _Querytype;
        }
        set
        {
            _Querytype = value;
        }
    }
    private string _imgid;
    public string imgid
    {
        get
        {
            return _imgid;
        }
        set
        {
            _imgid = value;
        }
    }
    private string _imgidsA;
    public string imgidsA
    {
        get
        {
            return _imgidsA;
        }
        set
        {
            _imgidsA = value;
        }
    }
    private string _imgidsB;
    public string imgidsB
    {
        get
        {
            return _imgidsB;
        }
        set
        {
            _imgidsB = value;
        }
    }
    private string _imgidsC;
    public string imgidsC
    {
        get
        {
            return _imgidsC;
        }
        set
        {
            _imgidsC = value;
        }
    }
    private string _imgidsD;
    public string imgidsD
    {
        get
        {
            return _imgidsD;
        }
        set
        {
            _imgidsD = value;
        }
    }
    private string _imgidsE;
    public string imgidsE
    {
        get
        {
            return _imgidsE;
        }
        set
        {
            _imgidsE = value;
        }
    }
    private string _imgname;
    public string imgname
    {
        get
        {
            return _imgname;
        }
        set
        {
            _imgname = value;
        }
    }
    private string _imgurl;
    public string imgurl
    {
        get
        {
            return _imgurl;
        }
        set
        {
            _imgurl = value;
        }
    }
    private string _pid;
    public string pid
    {
        get
        {
            return _pid;
        }
        set
        {
            _pid = value;
        }
    }
}
#endregion

#region country
public class country_Param
{
    private int _countryid;
    public int countryid
    {
        get
        {
            return _countryid;
        }
        set
        {
            _countryid = value;
        }
    }
    private string __countryname;
    public string countryname
    {
        get
        {
            return __countryname;
        }
        set
        {
            __countryname = value;
        }
    }
}
#endregion

#region State
public class state_param
{
    private int _stateid;
    public int stateid
    {
        get
        {
            return _stateid;
        }
        set
        {
            _stateid = value;
        }
    }
    private int _cidd;
    public int cidd
    {
        get
        {
            return _cidd;
        }
        set
        {
            _cidd = value;
        }
    }
    private string _statename;
    public string statename
    {
        get
        {
            return _statename;
        }
        set
        {
            _statename = value;
        }
    }

}
#endregion

#region district
public class district_param
{
    private int _districtid;
    public int districtid
    {
        get
        {
            return _districtid;
        }
        set
        {
            _districtid = value;
        }
    }
    private string _distname;
    public string distname
    {
        get
        {
            return _distname;
        }
        set
        {
            _distname = value;
        }
    }
    private int _stateid;
    public int stateid
    {
        get
        {
            return _stateid;
        }
        set
        {
            _stateid = value;
        }
    }
}
#endregion

#region city
public class city_param
{
    private int _cityid;
    public int cityid
    {
        get
        {
            return _cityid;
        }
        set
        {
            _cityid = value;
        }
    }
    private string _cityname;
    public string cityname
    {
        get
        {
            return _cityname;
        }
        set
        {
            _cityname = value;
        }
    }
    private int _districtid;
    public int districtid
    {
        get
        {
            return _districtid;
        }
        set
        {
            _districtid = value;
        }
    }
}
#endregion
