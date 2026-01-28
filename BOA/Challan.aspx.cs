using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class BOA_Challan : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataTable _datatable = new DataTable();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                ViewState["MPOID"] = objDUT.GetScalar(" Select MPOID from Product_Order where orderno='" + Request.QueryString[0] + "' ");

            }
            else
            {
                Response.Redirect("ProductOrder.aspx");
            }


       
            CompanyDetails();
            FillData();
            BindInvoiceRepeater1();
        }


        
        
        




    }


    public void CompanyDetails()
    {

        string billing_Query = "Select Caption , Default_value from Company_settings where Active=1";
        DataTable Billing_datatable = objDUT.GetDataTable(billing_Query);

        lblname.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='CompanyName'");
        lbladdress.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Address'");
 
        lblpincode.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='PinCode'");
        lblcity.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='City'");
        lblstate.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='State'");
        P_Mobile.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Mobile'");
        com_phone.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Phone'");
    }

    private void FillData()
    {
        try
        {
            lblAmountpaid.Text = Session["A_CurrencySymbol"].ToString() + " " + string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select sum(DP)   * " + Convert.ToDouble(Session["A_CurrencyRate"].ToString()) + " as 'DP'   from product_order_Details  where mpoid='" + ViewState["MPOID"].ToString() + "' group by mpoid")));
            _datatable = objDUT.GetDataTable(@"   Select po.OrderNO ,  Convert(varchar, Datepart(dd,po.OrderDate))+' '+ left ( Convert(varchar ,datename(mm,po.OrderDate)),3) + ' '+ Convert(varchar,year(po.OrderDate)) as 'OrderDate'
    ,  Convert(varchar, Datepart(dd,po.InvDate))+' '+ left ( Convert(varchar ,datename(mm,po.InvDate)),3) + ' '+ Convert(varchar,year(po.InvDate)) as 'InvoiceDate'
    , po.InvNo  , Upper(left(po.scity,3))+'/'+Upper(left(po.sstate,3))+'('+mm.pincode+')' as 'ShipTo'
    , mm.Title+' '+mm.fName +''+isnull(mm.lname , '') as 'Fullname' , po.sphone ,mm.CountryID  , mm.mobile , isnull(mm.phone , '## #####') as 'phone'
     FROM Product_Order po , member_master mm where po.MPOID='" + ViewState["MPOID"].ToString() + "' and mm.regno   = po.regno");
            lblorderNO.Text = _datatable.Rows[0]["OrderNO"].ToString();
            lblorderDate.Text = _datatable.Rows[0]["OrderDate"].ToString();
            lblinvoiceno.Text = _datatable.Rows[0]["InvNo"].ToString();
            lblinvoicedate.Text = _datatable.Rows[0]["InvoiceDate"].ToString();
            lblshipto.Text = _datatable.Rows[0]["ShipTo"].ToString();
            lblfullname.Text = _datatable.Rows[0]["Fullname"].ToString();
            lblphone1.Text = "+"+_datatable.Rows[0]["CountryID"].ToString() + " " + _datatable.Rows[0]["sphone"].ToString();
            lblphone2.Text = "+" + _datatable.Rows[0]["CountryID"].ToString() + " " + _datatable.Rows[0]["mobile"].ToString();
            lblphoneno.Text = _datatable.Rows[0]["phone"].ToString();
            lblshipmentvalue.Text = lblAmountpaid.Text;
            lblTotalAmountPaid.Text = lblAmountpaid.Text;
        }
        catch (Exception excep)
        {

        }
        finally
            {
                _datatable.Dispose();
            }



 
    }
    private void BindInvoiceRepeater1()
    {
        try
        {
            _datatable = objDUT.GetDataTable(@"Select  upper(pm.pcode)+' - '+ pm.pname+'('+case pm.PType when'A' then 'Autoship' when 'R' then 'Repurchase' end +')' as 'ProductDetails' , pm.pname as 'Item', pm.pdesc as 'Description', pod.DP * " + Convert.ToDouble(Session["A_CurrencyRate"].ToString()) + "  as 'unitCost', pod.Quantity as 'Quantity' , pod.TotalAmount * " + Convert.ToDouble(Session["A_CurrencyRate"].ToString()) + " as 'Subtotal' from product_order_Details pod  left outer join product_master pm on pod.productid = pm.pid  where mpoid='" + ViewState["MPOID"].ToString() + "' ");
            InvoiceRepeater1.DataSource = _datatable;
            InvoiceRepeater1.DataBind();
            Repeater2.DataSource = _datatable;
            Repeater2.DataBind();
        }
        catch (Exception exc)
        {
        }
        finally
        {
            _datatable.Dispose();
        }
        
        
    }
 

}