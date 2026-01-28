using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Product
/// </summary>
namespace ShoppingCart
{
    public class Product : IDisposable
    {
        public int ProductID { get; set; }
        public int Quantity { get; set; }

        public void Dispose()
        {
            Dispose(true);
            GC.SuppressFinalize(this);
        }
        protected virtual void Dispose(bool disposing)
        {
            if (!(disposing))
            {
                return;
            }
        }

    }
}

namespace Shopping
{
    public class Product : IDisposable
    {
        public int productid { get; set; }
        public int categoryid { get; set; }
        public int Quantity { get; set; }
        public Double MRP { get; set; }
        public Double DP { get; set; }
        public Double Amount { get; set; }
        public Double BV { get; set; }
        public Double sc { get; set; }

        public void Dispose()
        {
            Dispose(true);
            GC.SuppressFinalize(this);
        }
        protected virtual void Dispose(bool disposing)
        {
            if (!(disposing))
            {
                return;
            }
        }

    }
}


#region /* Product_master   */
public class Product_Master
{
    public string optional
    {
        get;
        set;
    }
    public string optionText
    {
        get;
        set;
    }
    public string avg_quantity
    {
        get;
        set;
    }
    public string min_qty
    {
        get;
        set;
    }

    public string max_qty
    {
        get;
        set;
    }
    public string reorder_qty
    {
        get;
        set;
    }

    public string stringfid
    {
        get;
        set;
    }
    public int fid
    {
        get;
        set;
    }
    public string featuredvalue { get; set; }
    public string fcatname
    { get; set; }
    public int fcatid
    {
        get;
        set;
    }

    public int slid { get; set; }

    public string pShoDesc { get; set; }
    public int brandid { get; set; }
    public double companydiscount { get; set; }
    public string productURL { get; set; }
    public string HSnNo { get; set; }
    public string pid { get; set; }
    public string Pcat { get; set; }
    public string pCode { get; set; }
    public string pName { get; set; }
    public string pDesc { get; set; }
    public string Pimage { get; set; }
    public string ImgPath { get; set; }
    public double dp { get; set; }
    public double bv { get; set; }
    public double mrp { get; set; }
    public double netprofit { get; set; }
    public double directdiscount { get; set; }
    public string puc { get; set; }
    public string pActive { get; set; }
    public string barcode { get; set; }
    public double actualcost { get; set; }
    public double expenseRate { get; set; }
    public double TaxRate { get; set; }
    public double TaxAmount { get; set; }
    public double NonTaxAmount { get; set; }
    public double Dmargin { get; set; }
    public double handlingCost { get; set; }
    public double Retail_discount { get; set; }
    public double tCost_bt { get; set; }
    public double tCost_at { get; set; }
    public double distribution_amt { get; set; }
    public int total_Quantity { get; set; }
    public int Inprocess_Quantity { get; set; }
    public int Dispatch_Quantity { get; set; }
    public int totalquantity { get; set; }
    public int quantityondemand { get; set; }
    public string scid { get; set; }
    public string Ciseen { get; set; }
    public double eligible_income { get; set; }
    public string CategoryName { get; set; }
    public string Activeclass { get; set; }
    public double totalAmount { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
    public string PcatID { get; set; }
    public int categoryid { get; set; }

    public string statusIcon { get; set; }
    public string statusText { get; set; }

    public string Approved { get; set; }

    public double seller_price { get; set; }
    public double offered_price { get; set; }

    public string totamt { get; set; }
    public string activeclass { get; set; }
    public string productType { get; set; }
    public string orderstatus { get; set; }
    public string orderactiveclass { get; set; }

    public double company_price { get; set; }
    public string Offeredstat_date { get; set; }
    public string offeredend_date { get; set; }
    public string Trackinventory { get; set; }
    public string PprodOutofstock { get; set; }
    public string Bar_code { get; set; }
    public string price { get; set; }
    public string xmlValue { get; set; }
    public string Querytype { get; set; }
    public string PSName { get; set; }

    public string asCombo { get; set; }


    public double cart_margin { get; set; }

    public double handling { get; set; }

    public double shipping { get; set; }

    public double me { get; set; }

    public double subscription { get; set; }

    public double Discount { get; set; }

    public int PTCID { get; set; }

    public int Comodity_ID { get; set; }
    public double CourierCharge { get; set; }



    public double DCommission { get; set; }


}
#endregion


#region /* Product_Add in differnet Catgory   */
public class catProduct_Master
{

    public string avg_quantity
    {
        get;
        set;
    }
    public string min_qty
    {
        get;
        set;
    }

    public string max_qty
    {
        get;
        set;
    }
    public string reorder_qty
    {
        get;
        set;
    }




    public string productURL { get; set; }

    public string pName { get; set; }

    public string pShoDesc { get; set; }

    public string pCode { get; set; }
}
#endregion

#region /* Product_Order   */
public class Product_Order
{
    public string UserName { get; set; }
    public string Name { get; set; }
    public string MPOID { get; set; }
    public string brid { get; set; }
    public string regNo { get; set; }
    public string OrderNo { get; set; }
    public string OrderDate { get; set; }
    public string invNo { get; set; }
    public string invDate { get; set; }
    public double TotalAmount { get; set; }
    public string AppRegDate { get; set; }
    public string Status { get; set; }
    public string paymentmode { get; set; }
    public string paymentdate { get; set; }
    public string refno { get; set; }
    public string purpose { get; set; }
    public string bankname { get; set; }
    public string uniquecode { get; set; }
    public string AppComment { get; set; }
    public string ADID { get; set; }
    public string IPADD { get; set; }
    public string dispatchmode { get; set; }
    public string nameofservice { get; set; }
    public string trackingno { get; set; }
    public string dispatchdate { get; set; }
    public string dispatchComment { get; set; }
    public string dispatchentrydate { get; set; }
    public string productdispatch { get; set; }
    public double ewallpayment { get; set; }
    public double Discount { get; set; }
    public string paymentStatus { get; set; }
    public double shipCharge { get; set; }
    public double TaxAmt { get; set; }
    public double TaxRate { get; set; }
    public double totalDP { get; set; }
    public string payid { get; set; }
    public double DiscountPer { get; set; }
    public string totalquantity { get; set; }
    public double totalbv { get; set; }
    public string SPhone { get; set; }
    public string Saddress { get; set; }
    public string scity { get; set; }
    public string sstate { get; set; }
    public double AutoDiscount { get; set; }
    public string memname { get; set; }
    public string baddress { get; set; }
    public string bcity { get; set; }
    public string bstate { get; set; }
    public string shippingmode { get; set; }
    public string totamt { get; set; }
    public string activeclass { get; set; }
    public string productType { get; set; }
    public string orderstatus { get; set; }
    public string orderactiveclass { get; set; }
    public string merchant { get; set; }
    public string customer { get; set; }
    public string gbp { get; set; }
    public string lrp { get; set; }
    public string cashback { get; set; }
}
#endregion

#region /* AutoShip_Message   */
public class AutoShip_Message
{
    public string MemPic { get; set; }
    public string Discription { get; set; }
    public string Remaining { get; set; }
    public string PurchaseAmt { get; set; }
    public string viewstatus { get; set; }
}
#endregion

#region request_epin
public class ActionRequestlist
{
    private int _Package;
    public int Package
    {
        get
        {
            return _Package;
        }
        set
        {
            _Package = value;
        }
    }
    private string _Packname;
    public string Packname
    {
        get
        {
            return _Packname;
        }
        set
        {
            _Packname = value;
        }
    }
    private string _RefNo;
    public string RefNo
    {
        get
        {
            return _RefNo;
        }
        set
        {
            _RefNo = value;
        }
    }

    private int _Reqno;
    public int Reqno
    {
        get
        {
            return _Reqno;
        }
        set
        {
            _Reqno = value;
        }
    }

    private string _Username;
    public string Username
    {
        get
        {
            return _Username;
        }
        set
        {
            _Username = value;
        }
    }
    private string _Reqdate;
    public string Reqdate
    {
        get
        {
            return _Reqdate;
        }
        set
        {
            _Reqdate = value;
        }
    }
    private string _MOP;
    public string MOP
    {
        get
        {
            return _MOP;
        }
        set
        {
            _MOP = value;
        }
    }
    private string _BankName;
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
    private string _Amount;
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
    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }

}
#endregion


#region Activation_Details
public class Activatondetails
{
    private int _regno;
    public int regno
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
    private int _reqid;
    public int reqid
    {
        get
        {
            return _reqid;
        }
        set
        {
            _reqid = value;
        }
    }
    private string _Reqdate;
    public string Reqdate
    {
        get
        {
            return _Reqdate;
        }
        set
        {
            _Reqdate = value;
        }
    }
    private int _kID;
    public int kID
    {
        get
        {
            return _kID;
        }
        set
        {
            _kID = value;
        }
    }

    private string _kitCode;
    public string kitCode
    {
        get
        {
            return _kitCode;
        }
        set
        {
            _kitCode = value;
        }
    }
    private string _kitproduct;
    public string kitproduct
    {
        get
        {
            return _kitproduct;
        }
        set
        {
            _kitproduct = value;
        }
    }

    private string _kitPrice;
    public string kitPrice
    {
        get
        {
            return _kitPrice;
        }
        set
        {
            _kitPrice = value;
        }
    }
    private string _kitbv;
    public string kitbv
    {
        get
        {
            return _kitbv;
        }
        set
        {
            _kitbv = value;
        }
    }
    private string _kitPV;
    public string kitPV
    {
        get
        {
            return _kitPV;
        }
        set
        {
            _kitPV = value;
        }
    }
    private string _kitDesc;
    public string kitDesc
    {
        get
        {
            return _kitDesc;
        }
        set
        {
            _kitDesc = value;
        }
    }
    private string _kitcode;
    public string kitcode
    {
        get
        {
            return _kitcode;
        }
        set
        {
            _kitcode = value;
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
    private string _fullName;
    public string fullName
    {
        get
        {
            return _fullName;
        }
        set
        {
            _fullName = value;
        }
    }
    private string _sponsername;
    public string sponsername
    {
        get
        {
            return _sponsername;
        }
        set
        {
            _sponsername = value;
        }
    }

    private string _oCountry;
    public string oCountry
    {
        get
        {
            return _oCountry;
        }
        set
        {
            _oCountry = value;
        }
    }
    private string _oState;
    public string oState
    {
        get
        {
            return _oState;
        }
        set
        {
            _oState = value;
        }
    }
    private string _oCity;
    public string oCity
    {
        get
        {
            return _oCity;
        }
        set
        {
            _oCity = value;
        }
    }
    private string _address;
    public string address
    {
        get
        {
            return _address;
        }
        set
        {
            _address = value;
        }
    }
    private string _MOP;
    public string MOP
    {
        get
        {
            return _MOP;
        }
        set
        {
            _MOP = value;
        }
    }
    private string _RefNo;
    public string RefNo
    {
        get
        {
            return _RefNo;
        }
        set
        {
            _RefNo = value;
        }
    }
    private string _BankName;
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
    private string _Amount;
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
    private int _invoiceno;
    public int invoiceno
    {
        get
        {
            return _invoiceno;
        }
        set
        {
            _invoiceno = value;
        }
    }
    private string _DOA;
    public string DOA
    {
        get
        {
            return _DOA;
        }
        set
        {
            _DOA = value;
        }
    }
    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }

}
#endregion
#region Activation_Details
public class DisandDeliveryDetails
{
    private int _regno;
    public int regno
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
    private int _MPID;
    public int MPID
    {
        get
        {
            return _MPID;
        }
        set
        {
            _MPID = value;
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

    private string _Orderate;
    public string Orderdate
    {
        get
        {
            return _Orderate;
        }
        set
        {
            _Orderate = value;
        }
    }
    private string _Dispatchdate;
    public string Dispatchdate
    {
        get
        {
            return _Dispatchdate;
        }
        set
        {
            _Dispatchdate = value;
        }
    }
    private string _Deliverydate;
    public string Deliverydate
    {
        get
        {
            return _Deliverydate;
        }
        set
        {
            _Deliverydate = value;
        }
    }

    private string _invoiceno;
    public string invoiceno
    {
        get
        {
            return _invoiceno;
        }
        set
        {
            _invoiceno = value;
        }
    }
    private string _DispatchedStatus;
    public string DispatchedStatus
    {
        get
        {
            return _DispatchedStatus;
        }
        set
        {
            _DispatchedStatus = value;
        }
    }
    private string _DeliveryStatus;
    public string DeliveryStatus
    {
        get
        {
            return _DeliveryStatus;
        }
        set
        {
            _DeliveryStatus = value;
        }
    }
    private string _Recievedby;
    public string Recievedby
    {
        get
        {
            return _Recievedby;
        }
        set
        {
            _Recievedby = value;
        }
    }
    private string _CarierMode;
    public string CarierMode
    {
        get
        {
            return _CarierMode;
        }
        set
        {
            _CarierMode = value;
        }
    }
    private string _CarierName;
    public string CarierName
    {
        get
        {
            return _CarierName;
        }
        set
        {
            _CarierName = value;
        }
    }

    private string _CarierAWB;
    public string CarierAWB
    {
        get
        {
            return _CarierAWB;
        }
        set
        {
            _CarierAWB = value;
        }
    }
    private string _DispatchedRemark;
    public string DispatchedRemark
    {
        get
        {
            return _DispatchedRemark;
        }
        set
        {
            _DispatchedRemark = value;
        }
    }
    private string _DeliveryRemark;
    public string DeliveryRemark
    {
        get
        {
            return _DeliveryRemark;
        }
        set
        {
            _DeliveryRemark = value;
        }
    }

    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }

}
#endregion
#region Activation_Details1
public class Activatondetails1
{
    private int _regno;
    public int regno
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
    private int _reqid;
    public int reqid
    {
        get
        {
            return _reqid;
        }
        set
        {
            _reqid = value;
        }
    }
    private string _Reqdate;
    public string Reqdate
    {
        get
        {
            return _Reqdate;
        }
        set
        {
            _Reqdate = value;
        }
    }
    private int _kID;
    public int kID
    {
        get
        {
            return _kID;
        }
        set
        {
            _kID = value;
        }
    }

    private string _kitcode;
    public string kitcode
    {
        get
        {
            return _kitcode;
        }
        set
        {
            _kitcode = value;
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
    private string _fullName;
    public string fullName
    {
        get
        {
            return _fullName;
        }
        set
        {
            _fullName = value;
        }
    }
    private string _sponsername;
    public string sponsername
    {
        get
        {
            return _sponsername;
        }
        set
        {
            _sponsername = value;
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

    private string _pin;
    public string pin
    {
        get
        {
            return _pin;
        }
        set
        {
            _pin = value;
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
    private string _DOR;
    public string DOR
    {
        get
        {
            return _DOR;
        }
        set
        {
            _DOR = value;
        }
    }

    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }

}
#endregion

#region Activation_Details2
public class Activatondetails2
{
    private int _regno1;
    public int regno1
    {
        get
        {
            return _regno1;
        }
        set
        {
            _regno1 = value;
        }
    }
    private int _reqid1;
    public int reqid1
    {
        get
        {
            return _reqid1;
        }
        set
        {
            _reqid1 = value;
        }
    }
    private string _Reqdate1;
    public string Reqdate1
    {
        get
        {
            return _Reqdate1;
        }
        set
        {
            _Reqdate1 = value;
        }
    }
    private int _kID1;
    public int kID1
    {
        get
        {
            return _kID1;
        }
        set
        {
            _kID1 = value;
        }
    }

    private string _kitcode1;
    public string kitcode1
    {
        get
        {
            return _kitcode1;
        }
        set
        {
            _kitcode1 = value;
        }
    }

    private string _Loginid1;
    public string Loginid1
    {
        get
        {
            return _Loginid1;
        }
        set
        {
            _Loginid1 = value;
        }
    }
    private string _sponsername1;
    public string sponsername1
    {
        get
        {
            return _sponsername1;
        }
        set
        {
            _sponsername1 = value;
        }
    }


    private string _Active1;
    public string Active1
    {
        get
        {
            return _Active1;
        }
        set
        {
            _Active1 = value;
        }
    }


    private string _description1;
    public string description1
    {
        get
        {
            return _description1;
        }
        set
        {
            _description1 = value;
        }
    }
    private string _DOA1;
    public string DOA1
    {
        get
        {
            return _DOA1;
        }
        set
        {
            _DOA1 = value;
        }
    }
    private string _kitprice1;
    public string kitprice1
    {
        get
        {
            return _kitprice1;
        }
        set
        {
            _kitprice1 = value;
        }
    }


    private string _kitpv1;
    public string kitpv1
    {
        get
        {
            return _kitpv1;
        }
        set
        {
            _kitpv1 = value;
        }
    }
    private string _kitproducts1;
    public string kitproducts1
    {
        get
        {
            return _kitproducts1;
        }
        set
        {
            _kitproducts1 = value;
        }
    }

    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }

}
#endregion

#region PayoutIncomeDetails
public class PayoutDeatils
{
    private int _regno;
    public int regno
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
    private string _silverClubIncome;
    public string silverClubIncome
    {
        get
        {
            return _silverClubIncome;
        }
        set
        {
            _silverClubIncome = value;
        }
    }
    
    private string _llpv;
    public string llpv
    {
        get
        {
            return _llpv;
        }
        set
        {
            _llpv = value;
        }
    }
    private string _CFlpv;
    public string CFlpv
    {
        get
        {
            return _CFlpv;
        }
        set
        {
            _CFlpv = value;
        }
    }
    private string _CFRpv;
    public string CFRpv
    {
        get
        {
            return _lpv;
        }
        set
        {
            _lpv = value;
        }
    }

    private string _GoldClubIncome;
    public string GoldClubIncome
    {
        get
        {
            return _GoldClubIncome;
        }
        set
        {
            _GoldClubIncome = value;
        }
    }

    private string _PlatinumClubIncome;
    public string PlatinumClubIncome
    {
        get
        {
            return _PlatinumClubIncome;
        }
        set
        {
            _PlatinumClubIncome = value;
        }
    }
 
    private string _payid;
    public string payid
    {
        get
        {
            return _payid;
        }
        set
        {
            _payid = value;
        }
    }
    private string _userid;
    public string userid
    {
        get
        {
            return _userid;
        }
        set
        {
            _userid = value;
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

    private string _fullName;
    public string fullName
    {
        get
        {
            return _fullName;
        }
        set
        {
            _fullName = value;
        }
    }

    private string _lpv;
    public string lpv
    {
        get
        {
            return _lpv;
        }
        set
        {
            _lpv = value;
        }
    }

    private string _rpv;
    public string rpv
    {
        get
        {
            return _rpv;
        }
        set
        {
            _rpv = value;
        }
    }
    private string _APVR;
    public string APVR
    {
        get
        {
            return _APVR;
        }
        set
        {
            _APVR = value;
        }
    }
    private string _BPVR;
    public string BPVR
    {
        get
        {
            return _BPVR;
        }
        set
        {
            _BPVR = value;
        }
    }

    private string _paidpv;
    public string paidpv
    {
        get
        {
            return _paidpv;
        }
        set
        {
            _paidpv = value;
        }
    }

    private string _diamondClubBonus;
    public string diamondClubBonus
    {
        get
        {
            return _diamondClubBonus;
        }
        set
        {
            _diamondClubBonus = value;
        }
    }
 
    private string _totalincome;
    public string totalincome
    {
        get
        {
            return _totalincome;
        }
        set
        {
            _totalincome = value;
        }
    }

    private string _diamondOverridingIncome;
    public string diamondOverridingIncome
    {
        get
        {
            return _diamondOverridingIncome;
        }
        set
        {
            _diamondOverridingIncome = value;
        }
    }

    private string _DirectIncome;
    public string DirectIncome
    {
        get
        {
            return _DirectIncome;
        }
        set
        {
            _DirectIncome = value;
        }
    }

    private string _PVIncome;
    public string PVIncome
    {
        get
        {
            return _PVIncome;
        }
        set
        {
            _PVIncome = value;
        }
    }

    private string _conflside;
    public string conflside
    {
        get
        {
            return _conflside;
        }
        set
        {
            _conflside = value;
        }
    }
    private string _confrside;
    public string confrside
    {
        get
        {
            return _confrside;
        }
        set
        {
            _confrside = value;
        }
    }
    private string _Mobile;
    public string Mobile
    {
        get
        {
            return _Mobile;
        }
        set
        {
            _Mobile = value;
        }
    }
  
    private string _netpayble;
    public string netpayble
    {
        get
        {
            return _netpayble;
        }
        set
        {
            _netpayble = value;
        }
    }
  
    private string _tds;
    public string tds
    {
        get
        {
            return _tds;
        }
        set
        {
            _tds = value;
        }
    }
 
    private string _processingcharge;
    public string processingcharge
    {
        get
        {
            return _processingcharge;
        }
        set
        {
            _processingcharge = value;
        }
    }
  
    private string _RepurchaseIncome;
    public string RepurchaseIncome
    {
        get
        {
            return _RepurchaseIncome;
        }
        set
        {
            _RepurchaseIncome = value;
        }
    }
    
    private string _pPoint;
    public string pPoint
    {
        get
        {
            return _pPoint;
        }
        set
        {
            _pPoint = value;
        }
    }
    private string _gPoint;
    public string gPoint
    {
        get
        {
            return _gPoint;
        }
        set
        {
            _gPoint = value;
        }
    }

    private string _PBV;
    public string PBV
    {
        get
        {
            return _PBV;
        }
        set
        {
            _PBV = value;
        }
    }
    
    private string _TBV;
    public string TBV
    {
        get
        {
            return _TBV;
        }
        set
        {
            _TBV = value;
        }
    }

    private string _leadershipincome;
    public string leadershipincome
    {
        get
        {
            return _leadershipincome;
        }
        set
        {
            _leadershipincome = value;
        }
    }
    private string _GBV;
    public string GBV
    {
        get
        {
            return _GBV;
        }
        set
        {
            _GBV = value;
        }
    }
    private string _Rank;
    public string Rank
    {
        get
        {
            return _Rank;
        }
        set
        {
            _Rank = value;
        }
    }
    private string _carFund;
    public string carFund
    {
        get
        {
            return _carFund;
        }
        set
        {
            _carFund = value;
        }
    }
    
    private string _carfundRate;
    public string carfundRate
    {
        get
        {
            return _carfundRate;
        }
        set
        {
            _carfundRate = value;
        }
    }

    private string _houseFund;
    public string houseFund
    {
        get
        {
            return _houseFund;
        }
        set
        {
            _houseFund = value;
        }
    }

    private string _housefundRate;
    public string housefundRate
    {
        get
        {
            return _housefundRate;
        }
        set
        {
            _housefundRate = value;
        }
    }

    private string _qualifiedDLeg;
    public string qualifiedDLeg
    {
        get
        {
            return _qualifiedDLeg;
        }
        set
        {
            _qualifiedDLeg = value;
        }

    }
    private string _qualifiedSTATUS;
    public string qualifiedSTATUS
    {
        get
        {
            return _qualifiedSTATUS;
        }
        set
        {
            _qualifiedSTATUS = value;
        }

    }
    private string _slbamount;
    public string slbamount
    {
        get
        {
            return _slbamount;
        }
        set
        {
            _slbamount = value;
        }

    }
    private string _slbincome;
    public string slbincome
    {
        get
        {
            return _slbincome;
        }
        set
        {
            _slbincome = value;
        }

    }
    private string _rlbamount;
    public string rlbamount
    {
        get
        {
            return _rlbamount;
        }
        set
        {
            _rlbamount = value;
        }

    }

    private string _rlbincome;
    public string rlbincome
    {
        get
        {
            return _rlbincome;
        }
        set
        {
            _rlbincome = value;
        }

    }
    private string _elbamount;
    public string elbamount
    {
        get
        {
            return _elbamount;
        }
        set
        {
            _elbamount = value;
        }

    }
    private string _elbincome;
    public string elbincome
    {
        get
        {
            return _elbincome;
        }
        set
        {
            _elbincome = value;
        }

    }
    private string _dlbamount;
    public string dlbamount
    {
        get
        {
            return _dlbamount;
        }
        set
        {
            _dlbamount = value;
        }

    }
    private string _dlbincome;
    public string dlbincome
    {
        get
        {
            return _dlbincome;
        }
        set
        {
            _dlbincome = value;
        }

    }
    private string _clbamount;
    public string clbamount
    {
        get
        {
            return _clbamount;
        }
        set
        {
            _clbamount = value;
        }

    }
    private string _clbincome;
    public string clbincome
    {
        get
        {
            return _clbincome;
        }
        set
        {
            _clbincome = value;
        }

    }
    private string _calbamount;
    public string calbamount
    {
        get
        {
            return _calbamount;
        }
        set
        {
            _calbamount = value;
        }

    }
    private string _calbincome;
    public string calbincome
    {
        get
        {
            return _calbincome;
        }
        set
        {
            _calbincome = value;
        }

    }
    private string _pclbamount;
    public string pclbamount
    {
        get
        {
            return _pclbamount;
        }
        set
        {
            _pclbamount = value;
        }

    }
    private string _pclbincome;
    public string pclbincome
    {
        get
        {
            return _pclbincome;
        }
        set
        {
            _pclbincome = value;
        }

    }
    private string _SLB;
    public string SLB
    {
        get
        {
            return _SLB;
        }
        set
        {
            _SLB = value;
        }

    }
    private string _RLB;
    public string RLB
    {
        get
        {
            return _RLB;
        }
        set
        {
            _RLB = value;
        }

    }
    private string _ELB;
    public string ELB
    {
        get
        {
            return _ELB;
        }
        set
        {
            _ELB = value;
        }

    }
    private string _DLB;
    public string DLB
    {
        get
        {
            return _DLB;
        }
        set
        {
            _DLB = value;
        }

    }
    private string _CLB;
    public string CLB
    {
        get
        {
            return _CLB;
        }
        set
        {
            _CLB = value;
        }

    }
    private string _CALB;
    public string CALB
    {
        get
        {
            return _CALB;
        }
        set
        {
            _CALB = value;
        }

    }
    private string _PCLB;
    public string PCLB
    {
        get
        {
            return _PCLB;
        }
        set
        {
            _PCLB = value;
        }

    }

    private string _SLBusername;
    public string SLBusername
    {
        get
        {
            return _SLBusername;
        }
        set
        {
            _SLBusername = value;
        }

    }
    private string _RLBusername;
    public string RLBusername
    {
        get
        {
            return _RLBusername;
        }
        set
        {
            _RLBusername = value;
        }

    }
    private string _ELBusername;
    public string ELBusername
    {
        get
        {
            return _ELBusername;
        }
        set
        {
            _ELBusername = value;
        }

    }
    private string _DLBusername;
    public string DLBusername
    {
        get
        {
            return _DLBusername;
        }
        set
        {
            _DLBusername = value;
        }

    }
    private string _CLBusername;
    public string CLBusername
    {
        get
        {
            return _CLBusername;
        }
        set
        {
            _CLBusername = value;
        }

    }
    private string _CALBusername;
    public string CALBusername
    {
        get
        {
            return _CALBusername;
        }
        set
        {
            _CALBusername = value;
        }

    }
    private string _PCLBusername;
    public string PCLBusername
    {
        get
        {
            return _PCLBusername;
        }
        set
        {
            _PCLBusername = value;
        }

    }
    private string _sbregno;
    public string sbregno
    {
        get
        {
            return _sbregno;
        }
        set
        {
            _sbregno = value;
        }

    }
    private string _rlbregno;
    public string rlbregno
    {
        get
        {
            return _rlbregno;
        }
        set
        {
            _rlbregno = value;
        }

    }
    private string _directincome;
    public string directincome
    {
        get
        {
            return _directincome;
        }
        set
        {
            _directincome = value;
        }

    }
    private string _uplineincome;
    public string uplineincome
    {
        get
        {
            return _uplineincome;
        }
        set
        {
            _uplineincome = value;
        }

    }
    private string _singlelegDed;
    public string singlelegDed
    {
        get
        {
            return _singlelegDed;
        }
        set
        {
            _singlelegDed = value;
        }

    }
    private string _singlelegroyalty;
        public string singlelegroyalty
    {
        get {
            return _singlelegroyalty;
        }
        set {
            _singlelegroyalty = value;
        }
    }
    private string _levelincome;
    public string levelincome
    {
        get
        {
            return _levelincome;
        }
        set
        {
            _levelincome = value;
        }

    }
    private string _matchingpv;
    public string matchingpv
    {
        get
        {
            return _matchingpv;
        }
        set
        {
            _matchingpv = value;
        }

    }
    private string _singleLegIncome;
    public string singleLegIncome
    {
        get
        {
            return _singleLegIncome;
        }
        set
        {
            _singleLegIncome = value;
        }

    }

    private string _state;
    public string state
    {
        get
        {
            return _state;
        }
        set
        {
            _state = value;
        }
    }


    private string _PAN;
    public string PAN
    {
        get
        {
            return _PAN;
        }
        set
        {
            _PAN = value;
        }
    }

    private string _Bank;
    public string Bank
    {
        get
        {
            return _Bank;
        }
        set
        {
            _Bank = value;
        }
    }

    private string _Ac;
    public string Ac
    {
        get
        {
            return _Ac;
        }
        set
        {
            _Ac = value;
        }
    }

    private string _IFSC;
    public string IFSC
    {
        get
        {
            return _IFSC;
        }
        set
        {
            _IFSC = value;
        }
    }
}
#endregion
#region Payout
public class Payout
{
    private int _payid;
    public int payid
    {
        get
        {
            return _payid;
        }
        set
        {
            _payid = value;
        }
    }
    private string _paydate;
    public string paydate
    {
        get
        {
            return _paydate;
        }
        set
        {
            _paydate = value;
        }
    }
    private string _payfrom;
    public string payfrom
    {
        get
        {
            return _payfrom;
        }
        set
        {
            _payfrom = value;
        }
    }
    private string _payto;
    public string payto
    {
        get
        {
            return _payto;
        }
        set
        {
            _payto = value;
        }
    }
    private string _pay;
    public string pay
    {
        get
        {
            return _pay;
        }
        set
        {
            _pay = value;
        }
    }
}
#endregion
#region IncomeDeatils
public class IncomeDeatails
{
    private int _regno;
    public int regno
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
    private string _BI;
    public string BI
    {
        get
        {
            return _BI;
        }
        set
        {
            _BI = value;
        }
    }
    private string _IR;
    public string IR
    {
        get
        {
            return _IR;
        }
        set
        {
            _IR = value;
        }
    }
    private string _SLI;
    public string SLI
    {
        get
        {
            return _SLI;
        }
        set
        {
            _SLI = value;
        }
    }
    private string _DEPOSIT;
    public string DEPOSIT
    {
        get
        {
            return _DEPOSIT;
        }
        set
        {
            _DEPOSIT = value;
        }
    }
    private string _TDS;
    public string TDS
    {
        get
        {
            return _TDS;
        }
        set
        {
            _TDS = value;
        }
    }
    private string _HC;
    public string HC
    {
        get
        {
            return _HC;
        }
        set
        {
            _HC = value;
        }
    }
    private string _Deduct;
    public string Deduct
    {
        get
        {
            return _Deduct;
        }
        set
        {
            _Deduct = value;
        }
    }
    private string _LI;
    public string LI
    {
        get
        {
            return _LI;
        }
        set
        {
            _LI = value;
        }
    }
    private string _Reward;
    public string Reward
    {
        get
        {
            return _Reward;
        }
        set
        {
            _Reward = value;
        }
    }
    private string _TotalIn;
    public string TotalIn
    {
        get
        {
            return _TotalIn;
        }
        set
        {
            _TotalIn = value;
        }
    }
    private string _TotalOut;
    public string TotalOut
    {
        get
        {
            return _TotalOut;
        }
        set
        {
            _TotalOut = value;
        }
    }
    private string _LockAmt;
    public string LockAmt
    {
        get
        {
            return _LockAmt;
        }
        set
        {
            _LockAmt = value;
        }
    }
    private string _TDSLock;
    public string TDSLock
    {
        get
        {
            return _TDSLock;
        }
        set
        {
            _TDSLock = value;
        }
    }
    private string _TOtalAvoil;
    public string TOtalAvoil
    {
        get
        {
            return _TOtalAvoil;
        }
        set
        {
            _TOtalAvoil = value;
        }
    }

    private string _SLD;
    public string SLD
    {
        get
        {
            return _SLD;
        }
        set
        {
            _SLD = value;
        }
    }

    private string _MI;
    public string MI
    {
        get
        {
            return _MI;
        }
        set
        {
            _MI = value;
        }
    }
    private string _LSLI;
    public string LSLI
    {
        get
        {
            return _LSLI;
        }
        set
        {
            _LSLI = value;
        }
    }
    private string _LHC;
    public string LHC
    {
        get
        {
            return _LHC;
        }
        set
        {
            _LHC = value;
        }
    }
    private string _totalledzerBal;
    public string totalledzerBal
    {
        get
        {
            return _totalledzerBal;
        }
        set
        {
            _totalledzerBal = value;
        }
    }
}
#endregion
#region Income
public class Income
{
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
    private string _Name;
    public string Name
    {
        get
        {
            return _Name;
        }
        set
        {
            _Name = value;
        }
    }
    private string _payid;
    public string payid
    {
        get
        {
            return _payid;
        }
        set
        {
            _payid = value;
        }
    }
    private string _Deduction;
    public string Deduction
    {
        get
        {
            return _Deduction;
        }
        set
        {
            _Deduction = value;
        }
    }
    private string _Income1;
    public string Income1
    {
        get
        {
            return _Income1;
        }
        set
        {
            _Income1 = value;
        }
    }
    private string _Date;
    public string Date
    {
        get
        {
            return _Date;
        }
        set
        {
            _Date = value;
        }
    }
    private string _Remark;
    public string Remark
    {
        get
        {
            return _Remark;
        }
        set
        {
            _Remark = value;
        }
    }
    private string _Status;
    public string Status
    {
        get
        {
            return _Status;
        }
        set
        {
            _Status = value;
        }
    }

}
#endregion
#region Memberdetail
public class Memberdetail
{
    private string _bankname;
    public string bankname
    {
        get
        {
            return _bankname;
        }
        set
        {
            _bankname = value;
        }
    }
    private string _accountno;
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
    private string _ifsccode;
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

    private string _Username;
    public string Username
    {
        get
        {
            return _Username;
        }
        set
        {
            _Username = value;
        }
    }
    private string _Name;
    public string Name
    {
        get
        {
            return _Name;
        }
        set
        {
            _Name = value;
        }
    }
    private string _Designation;
    public string Designation
    {
        get
        {
            return _Designation;
        }
        set
        {
            _Designation = value;
        }
    }
    private string _Deduction;
    public string Deduction
    {
        get
        {
            return _Deduction;
        }
        set
        {
            _Deduction = value;
        }
    }
    private string _Doj;
    public string Doj
    {
        get
        {
            return _Doj;
        }
        set
        {
            _Doj = value;
        }
    }
    private string _Spousername;
    public string Spousername
    {
        get
        {
            return _Spousername;
        }
        set
        {
            _Spousername = value;
        }
    }
    private string _Sponame;
    public string Sponame
    {
        get
        {
            return _Sponame;
        }
        set
        {
            _Sponame = value;
        }
    }
    private string _CurrentBalance;
    public string CurrentBalance
    {
        get
        {
            return _CurrentBalance;
        }
        set
        {
            _CurrentBalance = value;
        }
    }
    private string _ReleaseAmt;
    public string ReleaseAmt
    {
        get
        {
            return _ReleaseAmt;
        }
        set
        {
            _ReleaseAmt = value;
        }
    }
    private string _mempan;
    public string mempan
    {
        get
        {
            return _mempan;
        }
        set
        {
            _mempan = value;
        }
    }
    private string _Address;
    public string Address
    {
        get
        {
            return _Address;
        }
        set
        {
            _Address = value;
        }
    }
    private string _regno;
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
    private string _active;
    public string active
    {
        get
        {
            return _active;
        }
        set
        {
            _active = value;
        }
    }


}
#endregion
//-------------------NEw Add---------------
#region catalog
public class Catalog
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


    private string _catimage;
    public string catimage
    {
        get
        {
            return _catimage;
        }
        set
        {
            _catimage = value;
        }
    }
    private string _catStatus;
    public string catStatus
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

    private string _vtype;
    public string vtype
    {
        get
        {
            return _vtype;
        }
        set
        {
            _vtype = value;
        }
    }

    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
    public string ertualcbrplrp { get; set; }
    public string MRP { get; set; }
    public string DP { get; set; }
}
#endregion
#region Category
public class Category
{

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
    private string _catVT;
    public string catVT
    {
        get
        {
            return _catVT;
        }
        set
        {
            _catVT = value;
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
    private int _catVA;
    public int catVA
    {
        get
        {
            return _catVA;
        }
        set
        {
            _catVA = value;
        }
    }

    private string _catalogid;
    public string catalogid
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
    private string _catSA;
    public string catSA
    {
        get
        {
            return _catSA;
        }
        set
        {
            _catSA = value;
        }
    }
    private string _ComName;
    public string ComName
    {
        get
        {
            return _ComName;
        }
        set
        {
            _ComName = value;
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

    private double _catcomdiscount;
    public double catcomdiscount
    {
        get
        {
            return _catcomdiscount;
        }
        set
        {
            _catcomdiscount = value;
        }
    }
    private double _catcbrp;
    public double catcbrp
    {
        get
        {
            return _catcbrp;
        }
        set
        {
            _catcbrp = value;
        }
    }
    private double _catlrp;
    public double catlrp
    {
        get
        {
            return _catlrp;
        }
        set
        {
            _catlrp = value;
        }
    }
    private double _catMB;
    public double catMB
    {
        get
        {
            return _catMB;
        }
        set
        {
            _catMB = value;
        }
    }
    private double _catdiscount;
    public double catdiscount
    {
        get
        {
            return _catdiscount;
        }
        set
        {
            _catdiscount = value;
        }
    }
    private double _catme;
    public double catme
    {
        get
        {
            return _catme;
        }
        set
        {
            _catme = value;
        }
    }

    private string _catStatus;
    public string catStatus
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
    private string _fulldescription;
    public string fulldescription
    {
        get
        {
            return _fulldescription;
        }
        set
        {
            _fulldescription = value;
        }
    }


    private int _brandid;
    public int brandid
    {
        get
        {
            return _brandid;
        }
        set
        {
            _brandid = value;
        }
    }
    private string _brandname;
    public string brandname
    {
        get
        {
            return _brandname;
        }
        set
        {
            _brandname = value;
        }
    }


    private int _scid;
    public int scid
    {
        get
        {
            return _scid;
        }
        set
        {
            _scid = value;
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

    private string _scatname;
    public string scatname
    {
        get
        {
            return _scatname;
        }
        set
        {
            _scatname = value;
        }
    }
    private int _pcid;
    public int pcid
    {
        get
        {
            return _pcid;
        }
        set
        {
            _pcid = value;
        }
    }


    private string _OnHomeStatus;
    public string OnHomeStatus
    {
        get
        {
            return _OnHomeStatus;
        }
        set
        {
            _OnHomeStatus = value;
        }
    }


    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
    public string InNavigation { get; set; }
    public string caturl { get; set; }
   
    public string margin { get; set; }
    public string handling { get; set; }
    public string shipping { get; set; }
    public string ME { get; set; }
    public string subdiscount { get; set; }
    public string discount { get; set; }
    public string seller { get; set; }
    public string offer { get; set; }
    public string subscription { get; set; }
    public string Querytype { get; set; }
    public string pid { get; set; }
    public string mrp { get; set; }
    public string indivisualrate { get; set; }
    public string multipleproduct { get; set; }
    public string thPair { get; set; }
    public string lifeStyle { get; set; }
}
#endregion
#region/* featre_master */
public class featre_master
{//brandid brandname active description images 

    private string _fetCaption;
    public string fetCaption
    {
        get
        {
            return _fetCaption;
        }
        set
        {
            _fetCaption = value;
        }
    }
    private int _Fid;
    public int Fid
    {
        get
        {
            return _Fid;
        }
        set
        {
            _Fid = value;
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
    private int _fcatid;
    public int fcatid
    {
        get
        {
            return _fcatid;
        }
        set
        {
            _fcatid = value;
        }
    }
    private string _fcatname;
    public string fcatname
    {
        get
        {
            return _fcatname;
        }
        set
        {
            _fcatname = value;
        }
    }
    private string _fcatcode;
    public string fcatcode
    {
        get
        {
            return _fcatcode;
        }
        set
        {
            _fcatcode = value;
        }
    }
    private string _categoryname;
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
    private int _brandid;
    public int brandid
    {
        get
        {
            return _brandid;
        }
        set
        {
            _brandid = value;
        }
    }

    private string _brandname;
    public string brandname
    {
        get
        {
            return _brandname;
        }
        set
        {
            _brandname = value;
        }
    }
    private string _changestatus;
    public string changestatus
    {
        get
        {
            return _changestatus;
        }
        set
        {
            _changestatus = value;
        }
    }
    private string _Activeclass;
    public string Activeclass
    {
        get
        {
            return _Activeclass;
        }
        set
        {
            _Activeclass = value;
        }
    }
    private string _Icon;
    public string Icon
    {
        get
        {
            return _Icon;
        }
        set
        {
            _Icon = value;
        }
    }
    private string _active;
    public string active
    {
        get
        {
            return _active;
        }
        set
        {
            _active = value;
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
    private string _images;
    public string images
    {
        get
        {
            return _images;
        }
        set
        {
            _images = value;
        }
    }

}
#endregion

#region /* Product_master   */
public class saveitem
{

    public string savepid { get; set; }
}


#endregion
#region Lot
public class Lot
{
    private int _lid;
    public int lid
    {
        get
        {
            return _lid;
        }
        set
        {
            _lid = value;
        }
    }
    private string _category;
    public string category
    {
        get
        {
            return _category;
        }
        set
        {
            _category = value;
        }
    }
    private string _lottype;
    public string lottype
    {
        get
        {
            return _lottype;
        }
        set
        {
            _lottype = value;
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
    private string _denomination;
    public string denomination
    {
        get
        {
            return _denomination;
        }
        set
        {
            _denomination = value;
        }
    }
    private int _lotno;
    public int lotno
    {
        get
        {
            return _lotno;
        }
        set
        {
            _lotno = value;
        }
    }
    private string _lotstartdate;
    public string lotstartdate
    {
        get
        {
            return _lotstartdate;
        }
        set
        {
            _lotstartdate = value;
        }
    }
    private string _lotconfirmdate;
    public string lotconfirmdate
    {
        get
        {
            return _lotconfirmdate;
        }
        set
        {
            _lotconfirmdate = value;
        }
    }
    private int _Lotstatus;
    public int Lotstatus
    {
        get
        {
            return _Lotstatus;
        }
        set
        {
            _Lotstatus = value;
        }
    }
    private string _active;
    public string active
    {
        get
        {
            return _active;
        }
        set
        {
            _active = value;
        }
    }
    private int _noofrecord;
    public int noofrecord
    {
        get
        {
            return _noofrecord;
        }
        set
        {
            _noofrecord = value;
        }
    }
    private string _noofrecord1;
    public string noofrecord1
    {
        get
        {
            return _noofrecord1;
        }
        set
        {
            _noofrecord1 = value;
        }
    }
    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
}
#endregion


#region ProductEvoucher
public class ProductEvoucher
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
    private int _pcat;
    public int pcat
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
    private double _mrp;
    public double mrp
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
    private double _directdiscount;
    public double directdiscount
    {
        get
        {
            return _directdiscount;
        }
        set
        {
            _directdiscount = value;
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
    private string _lotconfirmdate;
    public string lotconfirmdate
    {
        get
        {
            return _lotconfirmdate;
        }
        set
        {
            _lotconfirmdate = value;
        }
    }

    private string _registeredby;
    public string registeredby
    {
        get
        {
            return _registeredby;
        }
        set
        {
            _registeredby = value;
        }
    }
    private string _categoryname;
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
    private int _lotno;
    public int lotno
    {
        get
        {
            return _lotno;
        }
        set
        {
            _lotno = value;
        }
    }

    private int _lotid;
    public int lotid
    {
        get
        {
            return _lotid;
        }
        set
        {
            _lotid = value;
        }
    }
    private int _soldto;
    public int soldto
    {
        get
        {
            return _soldto;
        }
        set
        {
            _soldto = value;
        }
    }
    private string _oactive;
    public string oactive
    {
        get
        {
            return _oactive;
        }
        set
        {
            _oactive = value;
        }
    }

    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
}
#endregion
#region pendingdispatch
public class pendingdispatch
{
    private string _cbv;
    public string cbv
    {
        get
        {
            return _cbv;
        }
        set
        {
            _cbv = value;
        }
    }

    private string _noofitem;
    public string noofitem
    {
        get
        {
            return _noofitem;
        }
        set
        {
            _noofitem = value;
        }
    }
    private string _fmbv;
    public string fmbv
    {
        get
        {
            return _fmbv;
        }
        set
        {
            _fmbv = value;
        }
    }
    private string _LRP;
    public string LRP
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
    private string _CashBack;
    public string CashBack
    {
        get
        {
            return _CashBack;
        }
        set
        {
            _CashBack = value;
        }
    }

    private string _TaxRate;
    public string TaxRate
    {
        get
        {
            return _TaxRate;
        }
        set
        {
            _TaxRate = value;
        }
    }

    private string _Taxamt;
    public string Taxamt
    {
        get
        {
            return _Taxamt;
        }
        set
        {
            _Taxamt = value;
        }
    }


    private int _mpoid;
    public int mpoid
    {
        get
        {
            return _mpoid;
        }
        set
        {
            _mpoid = value;
        }
    }
    private string _orderno;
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


    private string _Packname;
    public string Packname
    {
        get
        {
            return _Packname;
        }
        set
        {
            _Packname = value;
        }
    }
    private int _noofitems;
    public int noofitems
    {
        get
        {
            return _noofitems;
        }
        set
        {
            _noofitems = value;
        }
    }

    private int _Reqno;
    public int Reqno
    {
        get
        {
            return _Reqno;
        }
        set
        {
            _Reqno = value;
        }
    }
    private string _paymentmode;
    public string paymentmode
    {
        get
        {
            return _paymentmode;
        }
        set
        {
            _paymentmode = value;
        }
    }

    private string _Paydate;
    public string Paydate
    {
        get
        {
            return _Paydate;
        }
        set
        {
            _Paydate = value;
        }
    }
    private string _Bankname;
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
    private string _Refno;
    public string Refno
    {
        get
        {
            return _Refno;
        }
        set
        {
            _Refno = value;
        }
    }
    private string _DOA;
    public string DOA
    {
        get
        {
            return _DOA;
        }
        set
        {
            _DOA = value;
        }
    }

    private string _Delremark;
    public string Delremark
    {
        get
        {
            return _Delremark;
        }
        set
        {
            _Delremark = value;
        }
    }
    private string _receivedby;
    public string receivedby
    {
        get
        {
            return _receivedby;
        }
        set
        {
            _receivedby = value;
        }
    }
    private string _receivedon;
    public string receivedon
    {
        get
        {
            return _receivedon;
        }
        set
        {
            _receivedon = value;
        }
    }
    private string _deliverstatus;
    public string deliverstatus
    {
        get
        {
            return _deliverstatus;
        }
        set
        {
            _deliverstatus = value;
        }
    }


    private string _BV;
    public string BV
    {
        get
        {
            return _BV;
        }
        set
        {
            _BV = value;
        }
    }


    private string _dismode;
    public string dismode
    {
        get
        {
            return _dismode;
        }
        set
        {
            _dismode = value;
        }
    }

    private string _couriername;
    public string couriername
    {
        get
        {
            return _couriername;
        }
        set
        {
            _couriername = value;
        }
    }
    private string _Remark;
    public string Remark
    {
        get
        {
            return _Remark;
        }
        set
        {
            _Remark = value;
        }
    }
    private string _AWBNO;
    public string AWBNO
    {
        get
        {
            return _AWBNO;
        }
        set
        {
            _AWBNO = value;
        }
    }

    private string _disdate;
    public string disdate
    {
        get
        {
            return _disdate;
        }
        set
        {
            _disdate = value;
        }
    }

    private string _uid;
    public string uid
    {
        get
        {
            return _uid;
        }
        set
        {
            _uid = value;
        }
    }

    private string _uname;
    public string uname
    {
        get
        {
            return _uname;
        }
        set
        {
            _uname = value;
        }
    }

    private string _spid;
    public string spid
    {
        get
        {
            return _spid;
        }
        set
        {
            _spid = value;
        }
    }

    private string _sponsname;
    public string sponsname
    {
        get
        {
            return _sponsname;
        }
        set
        {
            _sponsname = value;
        }
    }

    private string _doj;
    public string doj
    {
        get
        {
            return _doj;
        }
        set
        {
            _doj = value;
        }
    }

    private string _DOC;
    public string DOC
    {
        get
        {
            return _DOC;
        }
        set
        {
            _DOC = value;
        }
    }
    private string _Username;
    public string Username
    {
        get
        {
            return _Username;
        }
        set
        {
            _Username = value;
        }
    }
    private string _orderdate;
    public string orderdate
    {
        get
        {
            return _orderdate;
        }
        set
        {
            _orderdate = value;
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
    private string _oActive;
    public string oActive
    {
        get
        {
            return _oActive;
        }
        set
        {
            _oActive = value;
        }
    }
    private int _pdid;
    public int pdid
    {
        get
        {
            return _pdid;
        }
        set
        {
            _pdid = value;
        }
    }

    private string _dispatchdate;
    public string dispatchdate
    {
        get
        {
            return _dispatchdate;
        }
        set
        {
            _dispatchdate = value;
        }
    }
    private string _invono;
    public string invono
    {
        get
        {
            return _invono;
        }
        set
        {
            _invono = value;
        }
    }


    private string _dispatchmode;
    public string dispatchmode
    {
        get
        {
            return _dispatchmode;
        }
        set
        {
            _dispatchmode = value;
        }
    }
    private string _Couriername;
    public string Couriername
    {
        get
        {
            return _Couriername;
        }
        set
        {
            _Couriername = value;
        }
    }
    private string _AWBNo;
    public string AWBNo
    {
        get
        {
            return _AWBNo;
        }
        set
        {
            _AWBNo = value;
        }
    }
    private string _dispatchstaus;
    public string dispatchstaus
    {
        get
        {
            return _dispatchstaus;
        }
        set
        {
            _dispatchstaus = value;
        }
    }
    private string _totalamount;
    public string totalamount
    {
        get
        {
            return _totalamount;
        }
        set
        {
            _totalamount = value;
        }
    }
    private string _bv;
    public string bv
    {
        get
        {
            return _bv;
        }
        set
        {
            _bv = value;
        }
    }

    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }

}
#region /* Kit_Product_Master   */
public class Kit_Product_Master
{


    public string avg_quantity
    {
        get;
        set;
    }
    public string min_qty
    {
        get;
        set;
    }

    public string max_qty
    {
        get;
        set;
    }
    public string reorder_qty
    {
        get;
        set;
    }

    public string stringfid
    {
        get;
        set;
    }
    public int fid
    {
        get;
        set;
    }
    public string featuredvalue { get; set; }
    public string fcatname
    { get; set; }
    public int fcatid
    {
        get;
        set;
    }

    public int Kid { get; set; }
    public int Kpid { get; set; }
    public string KitCode { get; set; }
    public int Quantity { get; set; }

    public int Comdid { get; set; }

    public string Companyname { get; set; }

    public string Pcode { get; set; }
    public string Pname { get; set; }

    public int catalogid { get; set; }
    public string categoryName { get; set; }
    public string Active { get; set; }
    public int catid { get; set; }


    public string catalog { get; set; }
    public string Size { get; set; }
    public string Color { get; set; }

    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }



    public int slid { get; set; }
    public int brandid { get; set; }
    public string featured { get; set; }
    public string newproduct { get; set; }
    public string pShoDesc { get; set; }
    public string Querytype { get; set; }
    public int categoryid { get; set; }
    public string PSName { get; set; }
    public string scatname { get; set; }
    public string pid { get; set; }
    private string _savepid;
    public string savepid { get { return _savepid; } set { _savepid = value; } }
    public string Pcat { get; set; }
    public string pCode { get; set; }
    public string pName { get; set; }
    public string pDesc { get; set; }
    public string Pimage { get; set; }
    public string ImgPath { get; set; }
    public double dp { get; set; }
    public double bv { get; set; }
    public double mrp { get; set; }
    public double netprofit { get; set; }
    public double directdiscount { get; set; }
    public double cart_margin { get; set; }
    public double handling { get; set; }
    public double shipping { get; set; }
    public double me { get; set; }
    public double subscription { get; set; }
    public double Discount { get; set; }
    public string puc { get; set; }
    public string pActive { get; set; }
    public string barcode { get; set; }
    public double companydiscount { get; set; }
    public double actualcost { get; set; }
    public double expenseRate { get; set; }
    public double TaxRate { get; set; }
    public double TaxAmount { get; set; }
    public double NonTaxAmount { get; set; }
    public double Dmargin { get; set; }
    public double handlingCost { get; set; }
    public double Retail_discount { get; set; }
    public double tCost_bt { get; set; }
    public double tCost_at { get; set; }
    public double distribution_amt { get; set; }
    public int total_Quantity { get; set; }
    public int Inprocess_Quantity { get; set; }
    public int Dispatch_Quantity { get; set; }
    public int totalquantity { get; set; }
    public int quantityondemand { get; set; }
    public int scid { get; set; }
    public string Ciseen { get; set; }
    public double eligible_income { get; set; }
    public string CategoryName { get; set; }

    public double totalAmount { get; set; }


    public string PcatID { get; set; }


    public string totamt { get; set; }
    public string activeclass { get; set; }
    public string productType { get; set; }
    public string orderstatus { get; set; }
    public string orderactiveclass { get; set; }
    public string Retail { get; set; }
    public string joining { get; set; }
    public string Autoship { get; set; }



    public string statusIcon { get; set; }
    public string statusText { get; set; }
    public string productURL { get; set; }
    public string Approved { get; set; }



    public double seller_price { get; set; }
    public double offered_price { get; set; }
    public double company_price { get; set; }
    public string Offeredstat_date { get; set; }
    public string offeredend_date { get; set; }
    public string Trackinventory { get; set; }
    public string PprodOutofstock { get; set; }
    public string Bar_code { get; set; }
    public string price { get; set; }
    public string xmlValue { get; set; }

}
#endregion
#endregion


#region pendingdispatch2
public class pendingdispatch2
{

    private string _LRP;
    public string LRP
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
    private string _CashBack;
    public string CashBack
    {
        get
        {
            return _CashBack;
        }
        set
        {
            _CashBack = value;
        }
    }

    private string _TaxRate;
    public string TaxRate
    {
        get
        {
            return _TaxRate;
        }
        set
        {
            _TaxRate = value;
        }
    }

    private string _Taxamt;
    public string Taxamt
    {
        get
        {
            return _Taxamt;
        }
        set
        {
            _Taxamt = value;
        }
    }





    private int _mpoid;
    public int mpoid
    {
        get
        {
            return _mpoid;
        }
        set
        {
            _mpoid = value;
        }
    }
    private string _orderno;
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


    private string _totalamount;
    public string totalamount
    {
        get
        {
            return _totalamount;
        }
        set
        {
            _totalamount = value;
        }
    }

    private string _Username;
    public string Username
    {
        get
        {
            return _Username;
        }
        set
        {
            _Username = value;
        }
    }
    private string _orderdate;
    public string orderdate
    {
        get
        {
            return _orderdate;
        }
        set
        {
            _orderdate = value;
        }
    }
    private string _paymentmode;
    public string paymentmode
    {
        get
        {
            return _paymentmode;
        }
        set
        {
            _paymentmode = value;
        }
    }

    private string _Paydate;
    public string Paydate
    {
        get
        {
            return _Paydate;
        }
        set
        {
            _Paydate = value;
        }
    }
    private string _Bankname;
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
    private string _Refno;
    public string Refno
    {
        get
        {
            return _Refno;
        }
        set
        {
            _Refno = value;
        }
    }
    private string _DOA;
    public string DOA
    {
        get
        {
            return _DOA;
        }
        set
        {
            _DOA = value;
        }
    }

    private string _Delremark;
    public string Delremark
    {
        get
        {
            return _Delremark;
        }
        set
        {
            _Delremark = value;
        }
    }
    private string _receivedby;
    public string receivedby
    {
        get
        {
            return _receivedby;
        }
        set
        {
            _receivedby = value;
        }
    }
    private string _receivedon;
    public string receivedon
    {
        get
        {
            return _receivedon;
        }
        set
        {
            _receivedon = value;
        }
    }
    private string _deliverstatus;
    public string deliverstatus
    {
        get
        {
            return _deliverstatus;
        }
        set
        {
            _deliverstatus = value;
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
    private string _oActive;
    public string oActive
    {
        get
        {
            return _oActive;
        }
        set
        {
            _oActive = value;
        }
    }
    private string _BV;
    public string BV
    {
        get
        {
            return _BV;
        }
        set
        {
            _BV = value;
        }
    }

    private int _pdid;
    public int pdid
    {
        get
        {
            return _pdid;
        }
        set
        {
            _pdid = value;
        }
    }
    private string _dismode;
    public string dismode
    {
        get
        {
            return _dismode;
        }
        set
        {
            _dismode = value;
        }
    }

    private string _couriername;
    public string couriername
    {
        get
        {
            return _couriername;
        }
        set
        {
            _couriername = value;
        }
    }
    private string _Remark;
    public string Remark
    {
        get
        {
            return _Remark;
        }
        set
        {
            _Remark = value;
        }
    }
    private string _AWBNO;
    public string AWBNO
    {
        get
        {
            return _AWBNO;
        }
        set
        {
            _AWBNO = value;
        }
    }

    private string _disdate;
    public string disdate
    {
        get
        {
            return _disdate;
        }
        set
        {
            _disdate = value;
        }
    }

    private string _uid;
    public string uid
    {
        get
        {
            return _uid;
        }
        set
        {
            _uid = value;
        }
    }

    private string _uname;
    public string uname
    {
        get
        {
            return _uname;
        }
        set
        {
            _uname = value;
        }
    }

    private string _spid;
    public string spid
    {
        get
        {
            return _spid;
        }
        set
        {
            _spid = value;
        }
    }

    private string _sponsname;
    public string sponsname
    {
        get
        {
            return _sponsname;
        }
        set
        {
            _sponsname = value;
        }
    }

    private string _doj;
    public string doj
    {
        get
        {
            return _doj;
        }
        set
        {
            _doj = value;
        }
    }

    private string _DOC;
    public string DOC
    {
        get
        {
            return _DOC;
        }
        set
        {
            _DOC = value;
        }
    }
    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }

}
#endregion

#region couriertype
public class couriertype
{
    private int _did;
    public int did
    {
        get
        {
            return _did;
        }
        set
        {
            _did = value;
        }
    }

    private int _courierid;
    public int courierid
    {
        get
        {
            return _courierid;
        }
        set
        {
            _courierid = value;
        }
    }

    private string _couriername;
    public string couriername
    {
        get
        {
            return _couriername;
        }
        set
        {
            _couriername = value;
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



    private string _courierStatus;
    public string courierStatus
    {
        get
        {
            return _courierStatus;
        }
        set
        {
            _courierStatus = value;
        }
    }
    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
}
#endregion
#region combolist
public class combolist
{
    private int _coid;
    public int coid
    {
        get
        {
            return _coid;
        }
        set
        {
            _coid = value;
        }
    }
    private int _codid;
    public int codid
    {
        get
        {
            return _codid;
        }
        set
        {
            _codid = value;
        }
    }

    private string _combocode;
    public string combocode
    {
        get
        {
            return _combocode;
        }
        set
        {
            _combocode = value;
        }
    }
    private string _comboname;
    public string comboname
    {
        get
        {
            return _comboname;
        }
        set
        {
            _comboname = value;
        }
    }
    private double _MRP;
    public double MRP
    {
        get
        {
            return _MRP;
        }
        set
        {
            _MRP = value;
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
    private double _profit;
    public double profit
    {
        get
        {
            return _profit;
        }
        set
        {
            _profit = value;
        }
    }
    private double _ME;
    public double ME
    {
        get
        {
            return _ME;
        }
        set
        {
            _ME = value;
        }
    }
    private string _discription;
    public string discription
    {
        get
        {
            return _discription;
        }
        set
        {
            _discription = value;
        }
    }
    private string _status;
    public string status
    {
        get
        {
            return _status;
        }
        set
        {
            _status = value;
        }
    }
    private string _image;
    public string image
    {
        get
        {
            return _image;
        }
        set
        {
            _image = value;
        }
    }
    private int _quantity;
    public int quantity
    {
        get
        {
            return _quantity;
        }
        set
        {
            _quantity = value;
        }
    }

    private double _Amount;
    public double Amount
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
    private double _BV;
    public double BV
    {
        get
        {
            return _BV;
        }
        set
        {
            _BV = value;
        }
    }

    private string _company;
    public string company
    {
        get
        {
            return _company;
        }
        set
        {
            _company = value;
        }
    }

    private string _category;
    public string category
    {
        get
        {
            return _category;
        }
        set
        {
            _category = value;
        }
    }
    private string _add1;
    public string add1
    {
        get
        {
            return _add1;
        }
        set
        {
            _add1 = value;
        }
    }

    private int _tempid;
    public int tempid
    {
        get
        {
            return _tempid;
        }
        set
        {
            _tempid = value;
        }
    }
    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
}
#endregion

#region pendingdispatch1
public class pendingdispatch1
{
    private int _mpoid;
    public int mpoid
    {
        get
        {
            return _mpoid;
        }
        set
        {
            _mpoid = value;
        }
    }
    private int _orderno;
    public int orderno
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

    private int _Package;
    public int Package
    {
        get
        {
            return _Package;
        }
        set
        {
            _Package = value;
        }
    }
    private string _Packname;
    public string Packname
    {
        get
        {
            return _Packname;
        }
        set
        {
            _Packname = value;
        }
    }
    private int _noofitems;
    public int noofitems
    {
        get
        {
            return _noofitems;
        }
        set
        {
            _noofitems = value;
        }
    }


    private string _orderdate;
    public string orderdate
    {
        get
        {
            return _orderdate;
        }
        set
        {
            _orderdate = value;
        }
    }

    private string _Companyname;
    public string Companyname
    {
        get
        {
            return _Companyname;
        }
        set
        {
            _Companyname = value;
        }
    }
    private string _Categoryname;
    public string Categoryname
    {
        get
        {
            return _Categoryname;
        }
        set
        {
            _Categoryname = value;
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
    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }

}
#endregion
#region pendingdispatch3
public class pendingdispatch3
{
    private int _mpoid;
    public int mpoid
    {
        get
        {
            return _mpoid;
        }
        set
        {
            _mpoid = value;
        }
    }
    private int _orderno;
    public int orderno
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

    private int _Package;
    public int Package
    {
        get
        {
            return _Package;
        }
        set
        {
            _Package = value;
        }
    }
    private string _Packname;
    public string Packname
    {
        get
        {
            return _Packname;
        }
        set
        {
            _Packname = value;
        }
    }
    private string _paymentmode;
    public string paymentmode
    {
        get
        {
            return _paymentmode;
        }
        set
        {
            _paymentmode = value;
        }
    }

    private string _Paydate;
    public string Paydate
    {
        get
        {
            return _Paydate;
        }
        set
        {
            _Paydate = value;
        }
    }
    private string _Bankname;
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
    private string _Refno;
    public string Refno
    {
        get
        {
            return _Refno;
        }
        set
        {
            _Refno = value;
        }
    }
    private string _Username;
    public string Username
    {
        get
        {
            return _Username;
        }
        set
        {
            _Username = value;
        }
    }
    private string _orderdate;
    public string orderdate
    {
        get
        {
            return _orderdate;
        }
        set
        {
            _orderdate = value;
        }
    }
    private string _DOA;
    public string DOA
    {
        get
        {
            return _DOA;
        }
        set
        {
            _DOA = value;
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
    private int _pdid;
    public int pdid
    {
        get
        {
            return _pdid;
        }
        set
        {
            _pdid = value;
        }
    }
    private string _invono;
    public string invono
    {
        get
        {
            return _invono;
        }
        set
        {
            _invono = value;
        }
    }
    private string _dispatchdate;
    public string dispatchdate
    {
        get
        {
            return _dispatchdate;
        }
        set
        {
            _dispatchdate = value;
        }
    }
    private string _dispatchmode;
    public string dispatchmode
    {
        get
        {
            return _dispatchmode;
        }
        set
        {
            _dispatchmode = value;
        }
    }
    private string _Couriername;
    public string Couriername
    {
        get
        {
            return _Couriername;
        }
        set
        {
            _Couriername = value;
        }
    }
    private string _AWBNo;
    public string AWBNo
    {
        get
        {
            return _AWBNo;
        }
        set
        {
            _AWBNo = value;
        }
    }
    private string _dispatchstaus;
    public string dispatchstaus
    {
        get
        {
            return _dispatchstaus;
        }
        set
        {
            _dispatchstaus = value;
        }
    }


    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }

}
#endregion
#region PayoutDeduct
public class PayoutDeduct
{
    private int _regno;
    public int regno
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

    private string _payid;
    public string payid
    {
        get
        {
            return _payid;
        }
        set
        {
            _payid = value;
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

    private string _fullName;
    public string fullName
    {
        get
        {
            return _fullName;
        }
        set
        {
            _fullName = value;
        }
    }

    private string _totalincome;
    public string totalincome
    {
        get
        {
            return _totalincome;
        }
        set
        {
            _totalincome = value;
        }
    }


    private string _DirectIncome;
    public string DirectIncome
    {
        get
        {
            return _DirectIncome;
        }
        set
        {
            _DirectIncome = value;
        }
    }
    private string _tdsrate;
    public string tdsrate
    {
        get
        {
            return _tdsrate;
        }
        set
        {
            _tdsrate = value;
        }
    }

    private string _tdsamount;
    public string tdsamount
    {
        get
        {
            return _tdsamount;
        }
        set
        {
            _tdsamount = value;
        }
    }
    private string _procesingrate;
    public string procesingrate
    {
        get
        {
            return _procesingrate;
        }
        set
        {
            _procesingrate = value;
        }
    }
    private string _procesingamount;
    public string procesingamount
    {
        get
        {
            return _procesingamount;
        }
        set
        {
            _procesingamount = value;
        }
    }
    private string _lockamount;
    public string lockamount
    {
        get
        {
            return _lockamount;
        }
        set
        {
            _lockamount = value;
        }
    }
    private string _totaldeduction;
    public string totaldeduction
    {
        get
        {
            return _totaldeduction;
        }
        set
        {
            _totaldeduction = value;
        }
    }
    private string _netpayable;
    public string netpayable
    {
        get
        {
            return _netpayable;
        }
        set
        {
            _netpayable = value;
        }
    }
    private string _sld;
    public string sld
    {
        get
        {
            return _sld;
        }
        set
        {
            _sld = value;
        }
    }
    private string _CGRC;
    public string CGRC
    {
        get
        {
            return _CGRC;
        }
        set
        {
            _CGRC = value;
        }
    }
    private string _YEP;
    public string YEP
    {
        get
        {
            return _YEP;
        }
        set
        {
            _YEP = value;
        }
    }
    private string _HF;
    public string HF
    {
        get
        {
            return _HF;
        }
        set
        {
            _HF = value;
        }
    }
    private string _CF;
    public string CF
    {
        get
        {
            return _CF;
        }
        set
        {
            _CF = value;
        }
    }
    private string _TF;
    public string TF
    {
        get
        {
            return _TF;
        }
        set
        {
            _TF = value;
        }
    }
}
#endregion
#region TDS
public class TDS
{
    private int _Payid;
    public int Payid
    {
        get
        {
            return _Payid;
        }
        set
        {
            _Payid = value;
        }
    }
    private string _Payid1;
    public string Payid1
    {
        get
        {
            return _Payid1;
        }
        set
        {
            _Payid1 = value;
        }
    }
    private string _panno;
    public string panno
    {
        get
        {
            return _panno;
        }
        set
        {
            _panno = value;
        }
    }
    private Decimal _total;
    public Decimal total
    {
        get
        {
            return _total;
        }
        set
        {
            _total = value;
        }
    }

    private double _tdsRate;
    public double tdsRate
    {
        get
        {
            return _tdsRate;
        }
        set
        {
            _tdsRate = value;
        }
    }

    private Decimal _tds;
    public Decimal tds
    {
        get
        {
            return _tds;
        }
        set
        {
            _tds = value;
        }
    }

    private string _transdate;
    public string transdate
    {
        get
        {
            return _transdate;
        }
        set
        {
            _transdate = value;
        }
    }
    private string _PayNo;
    public string PayNo
    {
        get
        {
            return _PayNo;
        }
        set
        {
            _PayNo = value;
        }
    }
    private string _loginid;
    public string loginid
    {
        get
        {
            return _loginid;
        }
        set
        {
            _loginid = value;
        }
    }

}

#endregion

#region inventorylist
public class inventorylist
{

    private string _Totalvaue;
    public string Totalvaue
    {
        get
        {
            return _Totalvaue;
        }
        set
        {
            _Totalvaue = value;
        }
    }
    private string _deliverypending;
    public string deliverypending
    {
        get
        {
            return _deliverypending;
        }
        set
        {
            _deliverypending = value;
        }
    }


    private int _mpid;
    public int mpid
    {
        get
        {
            return _mpid;
        }
        set
        {
            _mpid = value;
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

    private string _categoryid;
    public string categoryid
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
    private string _categoryname;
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


    private int _stockvalue;
    public int stockvalue
    {
        get
        {
            return _stockvalue;
        }
        set
        {
            _stockvalue = value;
        }
    }
    private int _ordervalue;
    public int ordervalue
    {
        get
        {
            return _ordervalue;
        }
        set
        {
            _ordervalue = value;
        }
    }

    private int _inhandvalue;
    public int inhandvalue
    {
        get
        {
            return _inhandvalue;
        }
        set
        {
            _inhandvalue = value;
        }
    }

    private double _dinomation;
    public double dinomation
    {
        get
        {
            return _dinomation;
        }
        set
        {
            _dinomation = value;
        }
    }

    private double _ReachargeValue;
    public double ReachargeValue
    {
        get
        {
            return _ReachargeValue;
        }
        set
        {
            _ReachargeValue = value;
        }
    }

    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
}
#endregion
#region payoutdetails
public class payoutdetails
{
    private string _Activeclasss;
    public string Activeclasss
    {
        get
        {
            return _Activeclasss;
        }
        set
        {
            _Activeclasss = value;
        }
    }
    private string _transdate;
    public string transdate
    {
        get
        {
            return _transdate;
        }
        set
        {
            _transdate = value;
        }
    }
    private int _lid;
    public int lid
    {
        get
        {
            return _lid;
        }
        set
        {
            _lid = value;
        }
    }

    private string _batchno;
    public string batchno
    {
        get
        {
            return _batchno;
        }
        set
        {
            _batchno = value;
        }
    }
    private string _noofmember;
    public string noofmember
    {
        get
        {
            return _noofmember;
        }
        set
        {
            _noofmember = value;
        }
    }

    private string _batchdate;
    public string batchdate
    {
        get
        {
            return _batchdate;
        }
        set
        {
            _batchdate = value;
        }
    }
    private string _batchconfdate;
    public string batchconfdate
    {
        get
        {
            return _batchconfdate;
        }
        set
        {
            _batchconfdate = value;
        }
    }
    private string _paymentmode;
    public string paymentmode
    {
        get
        {
            return _paymentmode;
        }
        set
        {
            _paymentmode = value;
        }
    }


    private string _bankname;
    public string bankname
    {
        get
        {
            return _bankname;
        }
        set
        {
            _bankname = value;
        }
    }
    private string _refno;
    public string refno
    {
        get
        {
            return _refno;
        }
        set
        {
            _refno = value;
        }
    }
    private string _netpayable;
    public string netpayable
    {
        get
        {
            return _netpayable;
        }
        set
        {
            _netpayable = value;
        }
    }

    private string _export;
    public string export
    {
        get
        {
            return _export;
        }
        set
        {
            _export = value;
        }
    }

    private string _paysettlement;
    public string paysettlement
    {
        get
        {
            return _paysettlement;
        }
        set
        {
            _paysettlement = value;
        }
    }
    private int _regno;
    public int regno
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
    private int _lotstatus;
    public int lotstatus
    {
        get
        {
            return _lotstatus;
        }
        set
        {
            _lotstatus = value;
        }
    }
    private string _loginid;
    public string loginid
    {
        get
        {
            return _loginid;
        }
        set
        {
            _loginid = value;
        }
    }
    private string _name;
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

    private string _mobile;
    public string mobile
    {
        get
        {
            return _mobile;
        }
        set
        {
            _mobile = value;
        }
    }
    private string _accountno;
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
    private string _branchcode;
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
    private string _ifsccode;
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
    private string _totalamont;
    public string totalamont
    {
        get
        {
            return _totalamont;
        }
        set
        {
            _totalamont = value;
        }
    }
    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
}
#endregion
#region Contest
public class Contest
{
    private string _loginid;
    public string loginid
    {
        get
        {
            return _loginid;
        }
        set
        {
            _loginid = value;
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
    private string _date = string.Empty;
    public string date
    {
        get
        {
            return _date;
        }
        set
        {
            _date = value;
        }
    }
    private string _left = string.Empty;
    public string left
    {
        get
        {
            return _left;
        }
        set
        {
            _left = value;
        }
    }
    private string _gbv = string.Empty;
    public string gbv
    {
        get
        {
            return _gbv;
        }
        set
        {
            _gbv = value;
        }
    }
    private string _rbv = string.Empty;
    public string rbv
    {
        get
        {
            return _rbv;
        }
        set
        {
            _rbv = value;
        }
    }
    private string _trbv = string.Empty;
    public string trbv
    {
        get
        {
            return _trbv;
        }
        set
        {
            _trbv = value;
        }
    }
    private string _right = string.Empty;
    public string right
    {
        get
        {
            return _right;
        }
        set
        {
            _right = value;
        }
    }
    private string _rp = string.Empty;
    public string rp
    {
        get
        {
            return _rp;
        }
        set
        {
            _rp = value;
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
}
#endregion
#region Merchant_Details
public class Merchant_Details
{
    private int _mid;
    public int mid
    {
        get
        {
            return _mid;
        }
        set
        {
            _mid = value;
        }
    }
    private string _name;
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
    private string _status;
    public string status
    {
        get
        {
            return _status;
        }
        set
        {
            _status = value;
        }
    }
    private string _emailid;
    public string emailid
    {
        get
        {
            return _emailid;
        }
        set
        {
            _emailid = value;
        }
    }
    private int _active;
    public int active
    {
        get
        {
            return _active;
        }
        set
        {
            _active = value;
        }
    }
    private int _Isblocked;
    public int Isblocked
    {
        get
        {
            return _Isblocked;
        }
        set
        {
            _Isblocked = value;
        }
    }
    private string _mobile;
    public string mobile
    {
        get
        {
            return _mobile;
        }
        set
        {
            _mobile = value;
        }
    }
    private string _BusinessName;
    public string BusinessName
    {
        get
        {
            return _BusinessName;
        }
        set
        {
            _BusinessName = value;
        }
    }
    private string _ZipCode;
    public string ZipCode
    {
        get
        {
            return _ZipCode;
        }
        set
        {
            _ZipCode = value;
        }
    }
    private string _Requested_date;
    public string Requested_date
    {
        get
        {
            return _Requested_date;
        }
        set
        {
            _Requested_date = value;
        }
    }
    private string _Activation_date;
    public string Activation_date
    {
        get
        {
            return _Activation_date;
        }
        set
        {
            _Activation_date = value;
        }
    }
    private string _City;
    public string City
    {
        get
        {
            return _City;
        }
        set
        {
            _City = value;
        }
    }
    private string _State;
    public string State
    {
        get
        {
            return _State;
        }
        set
        {
            _State = value;
        }
    }
    private string _Country;
    public string Country
    {
        get
        {
            return _Country;
        }
        set
        {
            _Country = value;
        }
    }

    private string _Comment;
    public string Comment
    {
        get
        {
            return _Comment;
        }
        set
        {
            _Comment = value;
        }
    }
    private string _MerchantId;
    public string MerchantId
    {
        get
        {
            return _MerchantId;
        }
        set
        {
            _Country = value;
        }
    }
    private string _pass;
    public string pass
    {
        get
        {
            return _pass;
        }
        set
        {
            _pass = value;
        }
    }
    private string _Address;
    public string Address
    {
        get
        {
            return _Address;
        }
        set
        {
            _Address = value;
        }
    }

    private string _Pincode;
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

    private decimal _CashBackdiscount;
    public decimal CashBackdiscount
    {
        get
        {
            return _CashBackdiscount;
        }
        set
        {
            _CashBackdiscount = value;
        }
    }

    private decimal _Rewardpoints;
    public decimal Rewardpoints
    {
        get
        {
            return _Rewardpoints;
        }
        set
        {
            _Rewardpoints = value;
        }
    }
    private int _ResultStatus;
    public int ResultStatus
    {
        get
        {
            return _ResultStatus;
        }
        set
        {
            _ResultStatus = value;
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
    private string _companyname;
    public string companyname
    {
        get
        {
            return _companyname;
        }
        set
        {
            _companyname = value;
        }
    }
}
#endregion
#region Scheme_Details
public class Scheme_Details
{
    private int _Lsmid;
    public int Lsmid
    {
        get
        {
            return _Lsmid;
        }
        set
        {
            _Lsmid = value;
        }
    }

    private string _Schemename;
    public string Schemename
    {
        get
        {
            return _Schemename;
        }
        set
        {
            _Schemename = value;
        }
    }

    private string _Fromdate;
    public string Fromdate
    {
        get
        {
            return _Fromdate;
        }
        set
        {
            _Fromdate = value;
        }
    }

    private string _Todate;
    public string Todate
    {
        get
        {
            return _Todate;
        }
        set
        {
            _Todate = value;
        }
    }

    private string _Createddate;
    public string Createddate
    {
        get
        {
            return _Createddate;
        }
        set
        {
            _Createddate = value;
        }
    }

    private string _UpdatedDate;
    public string UpdatedDate
    {
        get
        {
            return _UpdatedDate;
        }
        set
        {
            _UpdatedDate = value;
        }
    }

    private int _Active;
    public int Active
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

    private int _Isdeleted;
    public int Isdeleted
    {
        get
        {
            return _Isdeleted;
        }
        set
        {
            _Isdeleted = value;
        }
    }

    private int _Loyalitypercentage;
    public int Loyalitypercentage
    {
        get
        {
            return _Loyalitypercentage;
        }
        set
        {
            _Loyalitypercentage = value;
        }
    }

    private decimal _Amount;
    public decimal Amount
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

    private string _Description;
    public string Description
    {
        get
        {
            return _Description;
        }
        set
        {
            _Description = value;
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
}
#endregion
public class RewardO
{
    public string rlevelO { get; set; }
    public string targetpointO { get; set; }
    public string totaltargetpointO { get; set; }
    public string RPleftO { get; set; }
    public string RPrightO { get; set; }
    public string RpachivedO { get; set; }
    public string RpRemainingO { get; set; }
    public string RPtotalO { get; set; }
    public string RPdRemaininigO { get; set; }
    public string RPgiftO { get; set; }
    public string RPstatusO { get; set; }
    public string error { get; set; }
    public string colorclass { get; set; }

}
public class ReloadableTopupRequset
{
    public string TRID { get; set; }
    public string ReqID { get; set; }
    public string Regno { get; set; }
    public string RequestDate { get; set; }
    public string catalogid { get; set; }
    public string catalogname { get; set; }
    public string categoryid { get; set; }
    public string categoryname { get; set; }
    public string CardNo { get; set; }
    public string TopUpAmount { get; set; }
    public string TopupDate { get; set; }
    public string Isactive { get; set; }
    public string mpoid { get; set; }
}
#region ProductOrderToday
public class ProductOrderToday
{
    public string regno { get; set; }
    public string name { get; set; }
    public string DOC { get; set; }
    public string Sponsorid { get; set; }
    public string parentid { get; set; }
    public string DOA { get; set; }
    public string ocity { get; set; }
    public string Pv { get; set; }
    public string kitcode { get; set; }
    private string _states;
    public string states
    {
        get { return _states; }
        set { _states = value; }
    }
    private string _POrder;
    public string POrder
    {
        get
        {
            return _POrder;
        }
        set
        {
            _POrder = value;
        }
    }

    private string _gp1;
    public string gp1
    {
        get
        {
            return _gp1;
        }
        set
        {
            _gp1 = value;
        }
    }
    private string _gp2;
    public string gp2
    {
        get
        {
            return _gp2;
        }
        set
        {
            _gp2 = value;
        }
    }
    private string _gp3;
    public string gp3
    {
        get
        {
            return _gp3;
        }
        set
        {
            _gp3 = value;
        }
    }
    private string _gp4;
    public string gp4
    {
        get
        {
            return _gp4;
        }
        set
        {
            _gp4 = value;
        }
    }
    private string _gp5;
    public string gp5
    {
        get
        {
            return _gp5;
        }
        set
        {
            _gp5 = value;
        }
    }
    private string _ppm1;
    public string ppm1
    {
        get
        {
            return _ppm1;
        }
        set
        {
            _ppm1 = value;
        }
    }
    private string _ppm2;
    public string ppm2
    {
        get
        {
            return _ppm2;
        }
        set
        {
            _ppm2 = value;
        }
    }
    private string _ppm3;
    public string ppm3
    {
        get
        {
            return _ppm3;
        }
        set
        {
            _ppm3 = value;
        }
    }
    private string _ppm4;
    public string ppm4
    {
        get
        {
            return _ppm4;
        }
        set
        {
            _ppm4 = value;
        }
    }
    private string _ppm5;
    public string ppm5
    {
        get
        {
            return _ppm5;
        }
        set
        {
            _ppm5 = value;
        }
    }
    private string _Totavgp5;
    public string Totavgp5
    {
        get
        {
            return _Totavgp5;
        }
        set
        {
            _Totavgp5 = value;
        }
    }
    private string _totppms;
    public string totppms
    {
        get
        {
            return _totppms;
        }
        set
        {
            _totppms = value;
        }
    }

    private Int64 _mpoid;
    public Int64 mpoid
    {
        get
        {
            return _mpoid;
        }
        set
        {
            _mpoid = value;
        }
    }
    private string _Username;
    public string Username
    {
        get
        {
            return _Username;
        }
        set
        {
            _Username = value;
        }
    }

    private string _orderno;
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



    private int _noofitems;
    public int noofitems
    {
        get
        {
            return _noofitems;
        }
        set
        {
            _noofitems = value;
        }
    }

    private string _orderdate;
    public string orderdate
    {
        get
        {
            return _orderdate;
        }
        set
        {
            _orderdate = value;
        }
    }
    private string _Paydate;
    public string Paydate
    {
        get
        {
            return _Paydate;
        }
        set
        {
            _Paydate = value;
        }
    }
    private string _Invoice;
    public string Invoice
    {
        get
        {
            return _Invoice;
        }
        set
        {
            _Invoice = value;
        }
    }
    private string _GBP;
    public string GBP
    {
        get
        {
            return _GBP;
        }
        set
        {
            _GBP = value;
        }
    }
    private string _LRP;
    public string LRP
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

    private string _CashBack;
    public string CashBack
    {
        get
        {
            return _CashBack;
        }
        set
        {
            _CashBack = value;
        }
    }

    private string _TotavWallet;
    public string TotavWallet
    {
        get
        {
            return _TotavWallet;
        }
        set
        {
            _TotavWallet = value;
        }
    }

    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
    public string Directmem { get; set; }
    public string ActBv { get; set; }
    public string Repbv { get; set; }

}

#endregion
#region YearAndMonth
public class YearAndMonth
{
    private string _Year;
    public string Year
    {
        get
        {
            return _Year;
        }
        set
        {
            _Year = value;
        }
    }

    private string _Month;
    public string Month
    {
        get
        {
            return _Month;
        }
        set
        {
            _Month = value;
        }
    }
    private string _MonthID;
    public string MonthID
    {
        get
        {
            return _MonthID;
        }
        set
        {
            _MonthID = value;
        }
    }
}

#endregion

public class GetAllotCardStatuss
{
    public string EpinId { get; set; }
    public string SEPinId { get; set; }
    public string regno { get; set; }
    public string RefRegNo { get; set; }
    public string EpinNumber { get; set; }
    public string GDate { get; set; }
    public string eActive { get; set; }
    public string SEName { get; set; }
    public string RefFName { get; set; }
    public string SEDate { get; set; }
    public string randomid { get; set; }
    public string CuName { get; set; }
    public string ActivatedOn { get; set; }
    public string LinkRandoid { get; set; }

}
[Serializable]
public class customerbalance
{
    public string ideacardno { get; set; }
    public string name { get; set; }
    public string cf { get; set; }
    public string cbrp { get; set; }
    public string generation { get; set; }
    public string pp { get; set; }
    public string ppm { get; set; }
    public string debit { get; set; }
    public string balance { get; set; }
    public string others { get; set; }

}
public class profilesettings
{
    public string headername { get; set; }
    public string div_noSP { get; set; }
    public string sponserlbl { get; set; }
    public string display { get; set; }
    public string keyword { get; set; }
}
public class Productdata : IDisposable
{
    public int ProductID { get; set; }
    public int Quantity { get; set; }
    public string Size { get; set; }
    public string Color { get; set; }
    public string slid { get; set; }

    public int productid { get; set; }
    public int categoryid { get; set; }
   // public int Quantity { get; set; }
    public Double MRP { get; set; }
    public Double DP { get; set; }
    public Double Amount { get; set; }
    public Double BV { get; set; }
    public Double sc { get; set; }

    public void Dispose()
    {
        Dispose(true);
        GC.SuppressFinalize(this);
    }
    protected virtual void Dispose(bool disposing)
    {
        if (!(disposing))
        {
            return;
        }
    }

}

#region /*  branchinfo */
public class branchinfo
{
    private int _bankID;
    public int bankID
    {
        get
        {
            return _bankID;
        }
        set
        {
            _bankID = value;
        }
    }
    private long _bank_id;
    public long bank_id
    {
        get { return _bank_id; }
        set { _bank_id = value; }
    }
    private string _bankname = string.Empty;
    public string bankname
    {
        get
        {
            return _bankname;
        }
        set
        {
            _bankname = value;
        }
    }
    private int _CID;
    public int CID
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
    private int _SID;
    public int SID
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


    private int _distID;
    public int distID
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

    private string _distname = string.Empty;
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


    private int _CTID;
    public int CTID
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


    private string _IFCcode = string.Empty;
    public string IFCcode
    {
        get
        {
            return _IFCcode;
        }
        set
        {
            _IFCcode = value;
        }
    }
    private string _MICcode = string.Empty;
    public string MICcode
    {
        get
        {
            return _MICcode;
        }
        set
        {
            _MICcode = value;
        }
    }
    private string _bankcontact = string.Empty;
    public string bankcontact
    {
        get
        {
            return _bankcontact;
        }
        set
        {
            _bankcontact = value;
        }
    }
    private string _bankaddress = string.Empty;
    public string bankaddress
    {
        get
        {
            return _bankaddress;
        }
        set
        {
            _bankaddress = value;
        }
    }
    public string Activeclass { get; set; }
    public string changestatus { get; set; }
    public string Icon { get; set; }
    public string statusIcon { get; set; }
    public string statusText { get; set; }

}
#endregion
