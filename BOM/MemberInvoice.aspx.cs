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

public partial class sftware_AdminPanel_MemberInvoice : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    int i = 0, j = 0;
    double totalbv = 0, gwTotal, gdTotal, t1, t2, bvtot, tax1 = 0;
    double totabam = 0;
    double totalbv1 = 0, gwTotal1, gdTotal1, t11, t21, bvtot1, tax11 = 0;
    double totabam1 = 0;
    NumberToEnglish ne = new NumberToEnglish();
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        if (!IsPostBack)
        {
            try
            {
                getmeberdetails();
                getupgradedetails();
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
    protected void getmeberdetails()
    {
        string details = "select name=fname+' '+lname, randomid,emailID, loginid,pincode,Distname, ostate,ocity,address, mobile from member_master where regno=" + objDUT.GetScalar("select regno from product_order where mpoid=" + Request.QueryString[0].ToString() + "") + " and active=1";
        DataTable dt = objDUT.GetDataTable(details);
        if (dt.Rows.Count > 0)
        {
            lblcustomername.Text = dt.Rows[0]["name"].ToString();
            lblcustomername1.Text = dt.Rows[0]["name"].ToString();
            lbladdress.Text = dt.Rows[0]["address"].ToString() + dt.Rows[0]["ocity"].ToString();
            //lbladdress1.Text = dt.Rows[0]["address"].ToString() + dt.Rows[0]["ocity"].ToString() + "<br>" + dt.Rows[0]["ostate"].ToString() + "-" + dt.Rows[0]["pincode"].ToString();
            lbladdress1.Text = dt.Rows[0]["address"].ToString() + dt.Rows[0]["ocity"].ToString();
            lbldist.Text = dt.Rows[0]["Distname"].ToString() + "-" + dt.Rows[0]["pincode"].ToString();
            lblsate.Text = dt.Rows[0]["ostate"].ToString();
            lblmobile.Text = dt.Rows[0]["mobile"].ToString();
            lblstate1.Text = dt.Rows[0]["ostate"].ToString();
            lblmobile1.Text = dt.Rows[0]["mobile"].ToString();
            lbldist1.Text = dt.Rows[0]["Distname"].ToString() + "-" + dt.Rows[0]["pincode"].ToString();
        }
    }
    protected void getupgradedetails()
    {
        DataTable upgarededetails = objDUT.GetDataTable("select ct.categoryname,pordis=isnull(po.productdispatch,0),po.totalamount,regno,po.orderno,po.orderdate,invno1=isnull(po.invno,'N/A'),invdate,ta=pod.totalamount,pod.mrp,paymentmode,paymentdate,refno,bankname,totalbv,totalquantity,pod.bv,pod.quantity from product_order po,product_order_details pod,category ct where po.mpoid=pod.mpoid and pod.categoryid=ct.categoryid and po.mpoid=" + Request.QueryString[0].ToString() + "");
        if (upgarededetails.Rows.Count > 0)
        {
            if (upgarededetails.Rows[0]["invno1"].ToString() == "N/A")
            {
                challan.Visible = false;
                saleionvoice.Visible = true;
            }
            else
            {
                saleionvoice.Visible = false;
                challan.Visible = true;
            }
            lblinvoiceNo.Text = upgarededetails.Rows[0]["invno1"].ToString();
            lblinvoiceno1.Text = upgarededetails.Rows[0]["invno1"].ToString();
            if (upgarededetails.Rows[0]["invdate"].ToString() != "")
            {
                lblinvoicedate1.Text = string.Format("{0:dd/MM/yyyy}", upgarededetails.Rows[0]["invdate"]);
                lblinvoicedate.Text = string.Format("{0:dd/MM/yyyy}", upgarededetails.Rows[0]["invdate"]);
            }
            else
            {
                lblinvoicedate1.Text = "N/A";
                lblinvoicedate.Text = "N/A";
            }

            lblorderno.Text = upgarededetails.Rows[0]["orderno"].ToString();
            lblorderno1.Text = upgarededetails.Rows[0]["orderno"].ToString();
            lblmop.Text = upgarededetails.Rows[0]["paymentmode"].ToString();
            lblmod1.Text = upgarededetails.Rows[0]["paymentmode"].ToString();
            if (Convert.ToInt32(upgarededetails.Rows[0]["pordis"].ToString()) > 0)
            {
                DataTable dtdispatch = objDUT.GetDataTable("select dispatcheddate,mode=isnull(dispatchedmode,'N/A'),awb_no,courierName from product_dispatch where mpoid=" + Request.QueryString[0].ToString() + "");
                if (dtdispatch.Rows[0]["dispatcheddate"].ToString() != "")
                {
                    lbldispatchdate.Text = string.Format("{0:dd/MM/yyyy}", dtdispatch.Rows[0]["dispatcheddate"]);
                    lbldispatchdate1.Text = string.Format("{0:dd/MM/yyyy}", dtdispatch.Rows[0]["dispatcheddate"]);
                    Label1.Text = dtdispatch.Rows[0]["mode"].ToString();
                    Label3.Text = dtdispatch.Rows[0]["mode"].ToString();
                }
                else
                {
                    lbldispatchdate.Text = "N/A";
                    lbldispatchdate1.Text = "N/A";
                    Label1.Text = "N/A";// dtdispatch.Rows[0]["mode"].ToString();
                    Label3.Text = "N/A";// dtdispatch.Rows[0]["mode"].ToString();
                }
            }
            else
            {
                lbldispatchdate.Text = "N/A";
                lbldispatchdate1.Text = "N/A";
                Label1.Text = "N/A";// dtdispatch.Rows[0]["mode"].ToString();
                Label3.Text = "N/A";// dtdispatch.Rows[0]["mode"].ToString();
            }
            //lblbankname.Text = upgarededetails.Rows[0]["bankname"].ToString();
            //lblref.Text = upgarededetails.Rows[0]["refno"].ToString();
            GridView2.DataSource = upgarededetails;
            GridView2.DataBind();
            GridView1.DataSource = upgarededetails;
            GridView1.DataBind();
        }
        else
        {
            saleionvoice.Visible = false;
            challan.Visible = false;
            GridView2.DataSource = null;
            GridView2.DataBind();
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
            Label lblTD = (Label)e.Row.FindControl("lbltotalamount");
            lblTD.Text = String.Format("{0:f}", gdTotal);
            lbAmtWords1.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lblTD.Text.Trim()).ToString())));
        }
    }
    protected void btinvoice_Click(object sender, EventArgs e)
    {
        challan.Visible = true;
    }
    protected void Label1_Click(object sender, EventArgs e)
    {
        challan.Visible = true;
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
            Label lblTD = (Label)e.Row.FindControl("lbltotalamount");
            lblTD.Text = String.Format("{0:f}", gdTotal);
            lblAmtWOrd.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lblTD.Text.Trim()).ToString())));
        }
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}