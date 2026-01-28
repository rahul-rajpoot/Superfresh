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
using Currency;

public partial class BOA_ProductInvoice : System.Web.UI.Page
{

    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
        
            if (!IsPostBack)
            {
                Bindlabel();
                bindgrid();
            }
        }
        catch (Exception excep)
        {
            Response.Redirect("ProductOrderReport.aspx");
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


           string str = "select mm.title+''+ mm.fname +' '+isnull(mm.lname,'')  as 'Name',mm.address,mm.LandMark,mm.mobile,mm.oCity,mm.oState,mm.pinCode  from member_master mm  where mm.regNo='" + Session["MaxReg"].ToString() + "'"; 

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
        DataTable order_dtt = objDUT.GetDataTable("Select mpoid  , Orderno , Orderdate , totalamount * " + Convert.ToDouble(Session["CurrencyRate"].ToString()) + " as 'totalamount' , status  from Product_order where   orderno = '" + Request.QueryString[0].ToString() + "'");
        if (order_dtt.Rows.Count > 0)
        {
            lblinvo.Text = order_dtt.Rows[0]["Orderno"].ToString();
            lblinvodate.Text = order_dtt.Rows[0]["Orderdate"].ToString();
            ViewState["orderid"] = order_dtt.Rows[0]["mpoid"].ToString();
            ViewState["totalamount"] = order_dtt.Rows[0]["totalamount"].ToString();
            lblinvstatus.Text = order_dtt.Rows[0]["status"].ToString() == "1" ? "Confirmed" : "Pendding";
            mchallanancher.HRef = "Mchallan.aspx?id=" + order_dtt.Rows[0]["Orderno"].ToString();
        }
        order_dtt.Dispose();
    }

    protected void bindgrid()
    {
        string str = " Select  pm.mrp * " + Convert.ToDouble(Session["CurrencyRate"].ToString()) + " as Mrp, pm.dp * " + Convert.ToDouble(Session["CurrencyRate"].ToString()) + " as 'DP' , pm.pname , pm.pdesc , pod.Quantity , pod.totalamount * " + Convert.ToDouble(Session["CurrencyRate"].ToString()) + " as 'totalamount' from Product_order_details pod  , Product_master pm where pod.mpoid='" + ViewState["orderid"] + "' and pm.pid= pod.Productid";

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