using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class UserControls_OrderDetails : System.Web.UI.UserControl
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                string query = @"
select po.brid,Cust.custemail,Cust.custname,Cust.CustId,Cust.SubID,po.orderdate,po.IPADD,po.refno,po.paymentmode,po.orderno,po.invdate,po.paymentdate,po.regno ,PO.baddress,po.Saddress,po.custid,Smail=po.Semail,Bmail=po.billemail,(po.SName)as Sname,(po.BName)as Bname,Sphone=po.SPhone,Bphone=po.bilPhone,SPincode=po.spincode,Bpincode=po.bpincode,
po.totalquantity from  product_order po ,Customer_master Cust 
where  po.billemail=Cust.custemail and po.mpoid='" + Request.QueryString[0].ToString() + "'";
                DataTable dt = objDUT.GetDataTable(query);
                if (dt.Rows.Count > 0)
                {
                    lblorderno.Text = dt.Rows[0]["OrderNo"].ToString();
                    lblorderdate.Text = dt.Rows[0]["orderdate"].ToString();
                    //Billing Address
                    lblbillingAdress1.Text = dt.Rows[0]["Bname"].ToString();
                    lblbillingAdress2.Text = dt.Rows[0]["Bmail"].ToString();
                    lblbillingAdress3.Text = dt.Rows[0]["baddress"].ToString();
                    //Shipping Address
                    lblshippingAdress1.Text = dt.Rows[0]["Sname"].ToString();
                    lblshippingAdress2.Text = dt.Rows[0]["Smail"].ToString();
                    lblshippingAdress3.Text = dt.Rows[0]["Saddress"].ToString();
                    //Payment Details
                    lblpaydate.Text = dt.Rows[0]["paymentdate"].ToString();
                    lblpaymode.Text = dt.Rows[0]["paymentmode"].ToString();
                    lblrefno.Text = dt.Rows[0]["refno"].ToString();
                    lblIPaddress.Text = dt.Rows[0]["IPADD"].ToString();
                    // Customer Details
                    lblDIDCID.Text = "CID" + dt.Rows[0]["CustId"].ToString();
                    lblemailid.Text = dt.Rows[0]["custemail"].ToString();
                    lblname.Text = dt.Rows[0]["custname"].ToString();
                    lblmobile.Text = dt.Rows[0]["Sphone"].ToString();
                }
            }
        }
    }
}