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
using AdminCurrency;
 
public partial class BOA_ConfirmPayment : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    string paymentmode = string.Empty;
    double CurrencyRate = 0 ;
    protected void Page_Load(object sender, EventArgs e)
    {
               CurrencyRate = Convert.ToDouble(Session["A_CurrencyRate"]);
        if (Request.QueryString.Count <= 0)
        {
            Response.Redirect("ProductOrder.aspx");
        }
        else
        {
            ViewState["OrderID"] = Request.QueryString.Count > 0 ? Request.QueryString[0].ToString() : "0";
        }

        paymentmode = Convert.ToString(objDUT.GetScalar("Select paymentmode from Product_order where mpoid = '" + ViewState["OrderID"] + "'"));
        ViewState["paymentmode"] = paymentmode;
        if (paymentmode == "0")
        {
            BankDetailsDiv.Visible = false;
            CardDetailsDiv.Visible = true;
        }
        else 
        {
            BankDetailsDiv.Visible = true;
            CardDetailsDiv.Visible = false;
        }
        if (!IsPostBack)
        {
            bindpaymentmode();
            bindgrid();
            Binddata();
        }

    }


    public void Binddata()
    {
        string query = "select  pd.accountno, po.bankname , po.refno , po.paymentmode , po.OrderNo,po.OrderDate, pd.modeOfPayment, pd.BankName,pd.paymentDate,pd.cvvNo,pd.cardNo,pd.NameonCard,pd.ValidTo from Product_order po join payment_Details pd on po.MPOID=pd.mpoid where po.mpoid='" + ViewState["OrderID"] + "'";
        DataTable dt = objDUT.GetDataTable(query);
        txtorderno.Text = dt.Rows[0]["OrderNo"].ToString();
        tblorderdate.Text = Convert.ToDateTime(dt.Rows[0]["OrderDate"].ToString()).ToShortDateString();
        txt_orderdate.Text = tblorderdate.Text;
        txt_orderno.Text = txtorderno.Text;
        txtbankName.Text = dt.Rows[0]["BankName"].ToString();
        txtrefno.Text = dt.Rows[0]["refNo"].ToString();
        ddlpaymentmode.SelectedItem.Text = dt.Rows[0]["paymentmode"].ToString();
        txtcarno.Text = dt.Rows[0]["cardNo"].ToString();
        txtadvalid.Text = dt.Rows[0]["ValidTo"].ToString();
        txtcdname.Text = dt.Rows[0]["NameonCard"].ToString();
        txtcvvno.Text = dt.Rows[0]["cvvNo"].ToString();
        txtpaymentDate.Text = dt.Rows[0]["paymentDate"].ToString();
        txt_payDateCard.Text = txtpaymentDate.Text; 
        txt_accountno.Text = dt.Rows[0]["accountno"].ToString();
    }

    protected void bindgrid()
    {
        string str = "Select  pm.dp * " + CurrencyRate + " as 'DP',  pm.mrp * " + CurrencyRate + "  as 'MRP', pm.pname , pod.Quantity , pod.totalamount * " + CurrencyRate + " as 'totalamount',pod.discount * " + CurrencyRate + " as 'discount' from Product_order_details pod  join  Product_master pm  on  pm.pid= pod.Productid where pod.mpoid = '" + ViewState["OrderID"] + "'";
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
        
    }


    private void bindpaymentmode()
    {
        DataTable dtCat = objDUT.GetDataTable("select * from Payment_mode");
        ddlpaymentmode.DataSource = dtCat;
        ddlpaymentmode.DataTextField = "PaymentMode";
        ddlpaymentmode.DataValueField = "payid";
        ddlpaymentmode.DataBind();

        ListItem li = new ListItem("--Select PaymentMode--", "0");
        ddlpaymentmode.Items.Insert(0, li);
 
    }
    protected void Cancel_Click(object sender, EventArgs e)
    {
        Response.Redirect("Default.aspx");
    }
    protected void GoBackOrderList(object sender, EventArgs e)
    {
        Response.Redirect("ProductOrder.aspx");
    }
    protected void OrderConfirm_Click(object sender, EventArgs e)
    {
        if (Validate() == true)
        {
            string strSPInsert = "USP_UpdatePayment ";

            SqlParameter[] objMemInsert = new SqlParameter[8];

            objMemInsert[0] = new SqlParameter("@MPOID", SqlDbType.BigInt, 8);
            objMemInsert[0].Value = Convert.ToInt64(Request.QueryString[0].ToString());

            objMemInsert[1] = new SqlParameter("@status", SqlDbType.Int, 4);
            objMemInsert[1].Value = Convert.ToInt32(ViewState["paymentmode"]) == 0 ? ddlorderstatus_card.SelectedValue.ToString() : ddlOrderStatus.SelectedValue.ToString();

            objMemInsert[2] = new SqlParameter("@paymentmode", SqlDbType.VarChar, 50);
            objMemInsert[2].Value = ddlpaymentmode.SelectedItem.Text;

            objMemInsert[3] = new SqlParameter("@paymentdate", SqlDbType.VarChar, 50);
            objMemInsert[3].Value = txtpaymentDate.Text;

            objMemInsert[4] = new SqlParameter("@bankname", SqlDbType.VarChar, 50);
            objMemInsert[4].Value = txtbankName.Text;

            objMemInsert[5] = new SqlParameter("@refno", SqlDbType.VarChar, 50);
            objMemInsert[5].Value = txtrefno.Text;
            objMemInsert[6] = new SqlParameter("@ADID", SqlDbType.Int, 4);
            objMemInsert[6].Value = Convert.ToInt32(Session["ADID"].ToString());
            objMemInsert[7] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            objMemInsert[7].Direction = ParameterDirection.Output;
            int intResult = objDUT.ExecuteSqlSP(objMemInsert, strSPInsert);
            if (intResult != 0)
            {
                successDiv.Visible = true;
                errorDiv.Visible = false;
                successDiv.InnerHtml = @"<button data-dismiss='alert' class='close'>×</button> Payment Confirmed Successfully !! ";
            }
            else
            {
                successDiv.Visible = false;
                errorDiv.Visible = true;
                errorDiv.InnerHtml = @"<button data-dismiss='alert' class='close'>×</button>  <strong>Failed , </strong>   Some problem in payment confirmation process !!";
            }
        
        }
    }
    string errormsg = "";
    private bool Validate()
    {
        bool res = false;
        if (Convert.ToInt32(ViewState["paymentmode"])  ==  0)
        {
            if (txt_orderno.Text.Length <= 0 || txt_orderno.Text == string.Empty)
            {
                errormsg += "Order no not found.</br>";

            }
            if (txt_orderdate.Text.Length <= 0 || txt_orderdate.Text == string.Empty)
            {
                errormsg += "Order Date not found.</br>";
            }
            if (txtcarno.Text.Length <= 0 || txtcarno.Text == string.Empty)
            {
                errormsg += "please Enter Card.</br>";
            }
            if (txtadvalid.Text.Length <= 0 || txtadvalid.Text == string.Empty)
            {
                errormsg += "please Enter ValidTo .</br>";
            }
            if (txtcdname.Text.Length <= 0 || txtcdname.Text == string.Empty)
            {
                errormsg += "please Enter Name on Card.</br>";
            }
            if (txtcvvno.Text.Length <= 0 || txtcvvno.Text == string.Empty)
            {
                errormsg += "please Enter CVV No.</br>";
            }
            if (errormsg != "")
            {
                successDiv.Visible = false;
                errorDiv.Visible = true;
                errorDiv.InnerHtml = @"<button data-dismiss='alert' class='close'>×</button>   <strong>Reqired , </strong> </br>" + errormsg;
                res = false;
            }
            else
            {
                errorDiv.Visible = false;
                errormsg = "";
                res = true;
            }
        }
        else
        {
            // 1 = CASH AND 4 =  EWALLET
            if (txtorderno.Text.Length <= 0 || txtorderno.Text == string.Empty)
            {
                errormsg += "Order no not found.</br>";

            }
            if (tblorderdate.Text.Length <= 0 || tblorderdate.Text == string.Empty)
            {
                errormsg += "Order Date not found.</br>";
            }
            if (ddlpaymentmode.SelectedItem.Text == "Cash" || ddlpaymentmode.SelectedItem.Text == "Ewallet")
            {
               
                if (errormsg != "")
                {
                    successDiv.Visible = false;
                    errorDiv.Visible = true;
                    errorDiv.InnerHtml = @"<button data-dismiss='alert' class='close'>×</button> <strong>Reqired , </strong> </br>" + errormsg;
                    res = false;
                }
                else
                {
                    errorDiv.Visible = false;
                    errormsg = "";
                    res = true;
                }
            }
            else
            {
               
                if (txtbankName.Text.Trim().Length <= 0 || txtbankName.Text == string.Empty)
                {
                    errormsg += "Please enter bank name.</br>";
                }

                if (txtpaymentDate.Text.Trim().Length <= 0 || txtpaymentDate.Text == string.Empty)
                {
                    errormsg += "Please enter payment date.</br>";
                }
                if (txtrefno.Text.Trim().Length <= 0 || txtrefno.Text == string.Empty)
                {
                    errormsg += "Please enter Refrence No.</br>";
                }
                if (errormsg != "")
                {
                    successDiv.Visible = false;
                    errorDiv.Visible = true;
                    errorDiv.InnerHtml = @"<button data-dismiss='alert' class='close'>×</button>  <strong>Reqired , </strong> </br>" + errormsg;
                    res = false;
                }
                else
                {
                    errorDiv.Visible = false;
                    errormsg = "";
                    res = true;
                }
            }

        }
        return res;
    }

    double GrandTotal = 0; 
    protected void repeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label Total = (Label)e.Item.FindControl("Total");
            GrandTotal = GrandTotal + Convert.ToDouble(Total.Text);
        }
        if (e.Item.ItemType == ListItemType.Footer)
        {
            Label lbltotalamt = (Label)e.Item.FindControl("lbltotalamt");
            lbltotalamt.Text =  string.Format("{0:f}", GrandTotal);

        }
      
    }
}