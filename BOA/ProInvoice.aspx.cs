using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;

public partial class BOA_ProductInvoice : System.Web.UI.Page
{

    DataUtility objDUT = new DataUtility();
    double CurrencyRate = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        CurrencyRate = Convert.ToDouble(Session["A_CurrencyRate"]);
        if (!IsPostBack)
        {
            if (Request.QueryString.Count >  0)
            {
                ViewState["regno"] = objDUT.GetScalar(" Select regno from Product_Order where orderno='" + Request.QueryString[0] + "' ");
                ViewState["mpoid"] = objDUT.GetScalar(" Select mpoid from Product_Order where orderno='" + Request.QueryString[0] + "' ");
            }
            else
            {
                Response.Redirect("Default.aspx");
            }

            Bindlabel();
          
        }

    }
    public void Bindlabel()
    {

        string billing_Query = "Select Caption , Default_value from Company_settings where Active=1";
        DataTable Billing_datatable = objDUT.GetDataTable(billing_Query);

           lblname.Text =(string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='CompanyName'");
           lbladdress.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Address'");
          // lbllandmark.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Landmark'");
           lblpincode.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='PinCode'");
           lblcity.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='City'");
           lblstate.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='State'");
           P_Mobile.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Mobile'");
           com_phone.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Phone'");


           string str = "select mm.title+''+ mm.fname +' '+isnull(mm.lname,'')  as 'Name',mm.address,mm.LandMark,mm.mobile,mm.oCity,mm.oState,mm.pinCode  from member_master mm  where mm.regNo='" + ViewState["regno"] + "'"; 

        DataTable dtt = objDUT.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
         
            lblsname.Text = dtt.Rows[0]["Name"].ToString();
            lblsaddress.Text = dtt.Rows[0]["address"].ToString();
            lblslandm.Text = dtt.Rows[0]["LandMark"].ToString();
            lblspincode.Text = dtt.Rows[0]["pinCode"].ToString();
            lblscity.Text = dtt.Rows[0]["ocity"].ToString();
            lblsstate.Text = dtt.Rows[0]["ostate"].ToString();
            S_Mobile.Text = dtt.Rows[0]["mobile"].ToString();
            
        }
        dtt.Dispose();
        DataTable order_dtt = objDUT.GetDataTable("Select 'Order_type' = case Order_type  when 'R' then 'Repurchase Product' when 'A' then 'Autoship Product'   end  ,  'Status' = case status  when '1' then 'Confirmed' when '2' then 'Reject' when '0' then 'Pending' end  ,  'Paymentstatus' =  case paymentstatus  when '1' then 'Confirmed' when '2' then 'Reject' when '0' then 'Pending' end  ,  mpoid  , Orderno , Orderdate , totalamount * " + CurrencyRate + " as 'totalamount' , status  from Product_order where   mpoid = '" + ViewState["mpoid"] .ToString()+ "'");
        if (order_dtt.Rows.Count > 0)
        {
            lblinvo.Text = order_dtt.Rows[0]["Orderno"].ToString();
            lblinvodate.Text = order_dtt.Rows[0]["Orderdate"].ToString();
            ViewState["orderid"] = order_dtt.Rows[0]["mpoid"].ToString();
            ViewState["totalamount"] = order_dtt.Rows[0]["totalamount"].ToString();
            lblinvstatus.Text = order_dtt.Rows[0]["status"].ToString();
            lblpaystatus.Text = order_dtt.Rows[0]["paymentstatus"].ToString();
            protype.Text = order_dtt.Rows[0]["Order_type"].ToString();
            challanancher.HRef = "Challan.aspx?id=" + order_dtt.Rows[0]["Orderno"].ToString();
        }
        order_dtt.Dispose();
        bindgrid();
    }

    protected void bindgrid()
    {
        string str = " Select   pm.dp * " + CurrencyRate + " as 'DP'  ,pm.mrp * " + CurrencyRate + " as 'MRP', pm.pname , pm.pdesc , pod.Quantity , pod.totalamount * " + CurrencyRate + " as 'totalamount' from Product_order_details pod  , Product_master pm where pod.mpoid='" + ViewState["orderid"] + "' and pm.pid= pod.Productid";

        DataTable dtt = objDUT.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            repeater1.DataSource = dtt;
            repeater1.DataBind();
            repeater1.Visible = true;
        }

        else
        {

        }
        dtt.Dispose();
        lbl_TotalAmount.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalamount"].ToString()));
        lbl_discount.Text = "0.00";
        lbl_vat.Text = "0.00";
        lbl_grandtotal.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalamount"]));

    }
}