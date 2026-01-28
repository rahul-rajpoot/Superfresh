using System;
using System.Data;
using System.Drawing;

public partial class Payment_Depositpay : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    long OrderID = 0;
    string amount = string.Empty, email = string.Empty, userid = string.Empty, status_url = string.Empty, qrcode_url = string.Empty;
    Decimal fee = 0, netAmount = 0;
    decimal OrderAmnt = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (Session["mpoid"] != null)
            {
                DataTable _dt = objdut.GetDataTable("select o.OrderNo,o.AppRegDate, op.*  from product_order o, Online_payment op where o.mpoid=op.Mpoid and op.Mpoid=" + Session["mpoid"] + "");
                if (_dt.Rows.Count > 0)
                {

                    successdiv.Visible = true;
                    if (_dt.Rows[0]["Paymentstatus"].ToString() == "300" && _dt.Rows[0]["transaction_error_type"].ToString() == "success")
                    {
                        Label2.Text = "Success !! Your Transaction Completed Successfully!";
                        Label2.ForeColor = Color.Green;
                    }
                    else
                    {
                        Label2.Text = "Oops !! Transaction failed, if your amount debited then contact admin";
                        Label2.ForeColor = Color.Red;
                    }
                    lblOrder.Text = _dt.Rows[0]["OrderNo"].ToString();
                    lblamount.Text = string.Format("{0:f}", _dt.Rows[0]["returnAmount"].ToString());
                    lbltrID.Text = _dt.Rows[0]["order_id"].ToString();
                    lblPayDate.Text = string.Format("{0:dd-MM-yyyy}", _dt.Rows[0]["AppRegDate"].ToString());
                    lblMode.Text = _dt.Rows[0]["payment_method_type"].ToString();
                }
            }
            else {
                Response.Redirect("~/index.aspx");
            }
    }
        catch
        {

        }
    }
}