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
using System.Text;
using System.IO;
using System.Text.RegularExpressions;
using System.Globalization;

public partial class BOA_Productorderinvoice : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    int i = 0, j = 0;
    double totalbv = 0, gwTotal, gdTotal, t1, t2, bvtot, tax1 = 0;
    double totabam = 0;
    double totalbv1 = 0, gwTotal1, gdTotal1, t11, t21, bvtot1, tax11 = 0;
    double totabam1 = 0;
    int reg = 0;
    int reg1 = 0;
    NumberToEnglish ne = new NumberToEnglish();

    protected void Page_Load(object sender, EventArgs e)
    {

        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        if (Request.QueryString.Count < 0)
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            try
            {
                reg = Convert.ToInt32(objDUT.GetScalar("Select regno from product_order where mpoid='" + Request.QueryString[0].ToString() + "'"));
                reg1 = Convert.ToInt32(objDUT.GetScalar("Select slid from product_order where  mpoid='" + Request.QueryString[0].ToString() + "'"));
                if (reg1 != 0)
                {
                    Tr3.Visible = false;

                }
                else
                {

                    Tr3.Visible = true;
                }
                getmeberdetails(reg);
                getupgradedetails(reg);
                bindmember();
            }
            catch (Exception ex)
            {
                Response.Write(ex.Message);
            }
        }
    }

    protected string Getno1()
    {
        ++i;
        return i.ToString();
    }
    protected string Getno()
    {
        ++j;
        return j.ToString();
    }
    protected void getmeberdetails(int reg)
    {
        string details = "select name=fname+' '+lname, randomid, loginid, ostate,ocity,address from member_master where regno=" + reg + " and active=1";
        DataTable dt = objDUT.GetDataTable(details);
        if (dt.Rows.Count > 0)
        {
            lblcustomername.Text = "Dear, " + dt.Rows[0]["name"].ToString();


        }
    }
    protected void getupgradedetails(int reg)
    {

        DataTable upgarededetails = objDUT.GetDataTable("select ct.categoryname,pordis=isnull(po.productdispatch,0),c.catalogname,po.totalamount,regno,po.orderno,po.orderdate,invno1=isnull(po.invno,'N/A'),invdate,ta=pod.totalamount,pod.mrp,paymentmode,paymentdate,refno,bankname,totalbv,totalquantity,pod.bv,pod.quantity from product_order po,product_order_details pod,category ct,catalog c where po.mpoid=pod.mpoid and pod.categoryid=ct.categoryid and pod.catalogid=c.catalogid and po.mpoid=" + Request.QueryString[0].ToString() + "");
        if (upgarededetails.Rows.Count > 0)
        {
            if (upgarededetails.Rows[0]["invno1"].ToString() == "N/A")
            {


            }
            else
            {


            }
            lblinvoiceNo.Text = upgarededetails.Rows[0]["orderno"].ToString();

            if (upgarededetails.Rows[0]["orderdate"].ToString() != "")
            {

                lblinvoicedate.Text = string.Format("{0:dd/MM/yyyy}", upgarededetails.Rows[0]["orderdate"]);
            }
            else
            {

                lblinvoicedate.Text = "N/A";
            }

            //  lblorderno.Text = upgarededetails.Rows[0]["orderno"].ToString();

            // lblmop.Text = upgarededetails.Rows[0]["paymentmode"].ToString();

            if (Convert.ToInt32(upgarededetails.Rows[0]["pordis"].ToString()) > 0)
            {
                DataTable dtdispatch = objDUT.GetDataTable("select dispatcheddate,mode=isnull(dispatchedmode,'N/A'),awb_no,courierName from product_dispatch where mpoid=" + Request.QueryString[0].ToString() + "");
                if (dtdispatch.Rows[0]["dispatcheddate"].ToString() != "")
                {
                    //lbldispatchdate.Text = string.Format("{0:dd/MM/yyyy}", dtdispatch.Rows[0]["dispatcheddate"]);

                    //Label3.Text = dtdispatch.Rows[0]["mode"].ToString();
                }
                else
                {
                    //lbldispatchdate.Text = "N/A";

                    //Label3.Text = "N/A";// dtdispatch.Rows[0]["mode"].ToString();
                }
            }
            else
            {
                //lbldispatchdate.Text = "N/A";

                //Label3.Text = "N/A";// dtdispatch.Rows[0]["mode"].ToString();
            }
            //lblbankname.Text = upgarededetails.Rows[0]["bankname"].ToString();
            //lblref.Text = upgarededetails.Rows[0]["refno"].ToString();

            GridView1.DataSource = upgarededetails;
            GridView1.DataBind();
        }
        else
        {


            GridView1.DataSource = null;
            GridView1.DataBind();
        }
    }
    protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            decimal q, x, tax, t, dp;
            Label lblqty1 = (Label)e.Row.FindControl("lbltotBV");
            x = Convert.ToDecimal(lblqty1.Text);
            lblqty1.Text = string.Format("{0:f}", x);
            Label lblW = (Label)e.Row.FindControl("lblqty");
            double wTotal = Convert.ToDouble(lblW.Text);
            x = x * Convert.ToDecimal(wTotal);
            gwTotal = gwTotal + wTotal;
            Label lblD = (Label)e.Row.FindControl("lblDepaosit");
            double dTotal = Convert.ToDouble(lblD.Text);
            gdTotal = gdTotal + dTotal;
            Label lbltotbv = (Label)e.Row.FindControl("lbltotBV");
            bvtot = bvtot + Convert.ToDouble(lbltotbv.Text);
        }
        if (e.Row.RowType == DataControlRowType.Footer)
        {
            decimal shippingamt = Convert.ToDecimal(objDUT.GetScalar("select shipCharge from product_order where mpoid=" + Request.QueryString[0].ToString() + ""));
            decimal taxrate = Convert.ToDecimal(objDUT.GetScalar("select TaxRate from product_order where mpoid=" + Request.QueryString[0].ToString() + ""));
            decimal taxamount = Convert.ToDecimal(objDUT.GetScalar("select TaxAmt from product_order where mpoid=" + Request.QueryString[0].ToString() + ""));
            Label lblTD = (Label)e.Row.FindControl("lbltotalamount");
            lblTD.Text = String.Format("{0:f}", Convert.ToDecimal(gdTotal) - taxamount);

        }
    }
    protected void btinvoice_Click(object sender, EventArgs e)
    {

    }
    protected void Label1_Click(object sender, EventArgs e)
    {

    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            decimal q, x, tax, t, dp;
            Label lblqty1 = (Label)e.Row.FindControl("lbltotBV");
            x = Convert.ToDecimal(lblqty1.Text);
            lblqty1.Text = string.Format("{0:f}", x);
            Label lblW = (Label)e.Row.FindControl("lblqty");
            double wTotal = Convert.ToDouble(lblW.Text);
            x = x * Convert.ToDecimal(wTotal);
            gwTotal1 = gwTotal1 + wTotal;
            Label lblD = (Label)e.Row.FindControl("lblDepaosit");
            double dTotal = Convert.ToDouble(lblD.Text);
            gdTotal1 = gdTotal1 + dTotal;
            Label lbltotbv = (Label)e.Row.FindControl("lbltotBV");
            bvtot = bvtot + Convert.ToDouble(lbltotbv.Text);
        }
        if (e.Row.RowType == DataControlRowType.Footer)
        {
            decimal shippingamt = Convert.ToDecimal(objDUT.GetScalar("select shipCharge from product_order where mpoid=" + Request.QueryString[0].ToString() + ""));
            decimal taxrate = Convert.ToDecimal(objDUT.GetScalar("select TaxRate from product_order where mpoid=" + Request.QueryString[0].ToString() + ""));
            decimal taxamount = Convert.ToDecimal(objDUT.GetScalar("select TaxAmt from product_order where mpoid=" + Request.QueryString[0].ToString() + ""));
            Label lblTD = (Label)e.Row.FindControl("lbltotalamount");
            lbltotalpayment.Text = String.Format("{0:f}", Convert.ToDecimal(gdTotal1) - taxamount);
            lblshipping.Text = string.Format("{0:f}", shippingamt);
            lbltaxrate.Text = string.Format("{0:f}", taxrate);
            lbltaxamount.Text = string.Format("{0:f}", taxamount);
            lbltotalamount.Text = string.Format("{0:f}", Convert.ToDecimal(gdTotal1) + shippingamt);
            // lblAmtWOrd.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lbltotalamount.Text.Trim()).ToString())));
        }
    }


    protected void bindmember()
    {
        DataTable dt = objDUT.GetDataTable("select fname +' ' + isnull(lname,'') as nsme ,address, isnull(ocity,'') as ocity,isnull(ocountry,'') as ocountry,pincode,mobile from member_master where regno=(select top 1 regno from product_order where mpoid='" + Request.QueryString[0].ToString() + "')");
        if (dt.Rows.Count > 0)
        {
            string address = dt.Rows[0]["address"].ToString() + "<br/> ";
            lblamecust.Text = dt.Rows[0]["nsme"].ToString();

            if (dt.Rows[0]["ocountry"].ToString() == "")
            {
                address += dt.Rows[0]["ocity"].ToString() + "<br/> " + dt.Rows[0]["ocountry"].ToString() + "-" + dt.Rows[0]["pincode"].ToString();
            }
            else
            {
                address += dt.Rows[0]["ocity"].ToString() + "- " + dt.Rows[0]["pincode"].ToString();
            }
            lbladdress.Text = address;
            lblmobileno.Text = dt.Rows[0]["mobile"].ToString();
        }
    }
}