using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.StubHelpers;

public partial class BOA_list_voucher : System.Web.UI.Page
{
    string[] regnoA;
    string[] amountA;
    string regno = "";
    string amount = "";
    int totalno = 0;
    double totalamount = 0;
    double netpayble = 0;
    int check = 0;
    int payid = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        Session["totalmember"] = "0";
        errorDiv.Visible = false;
    }
    protected void btnpayment_Click(object sender, EventArgs e)
    {
        regno = Session["totalregno"].ToString();
        amount = Session["totalamount"].ToString();


        regnoA = regno.Split(',');
        amountA = amount.Split(',');
        if (regnoA.Length > 0)
        {

            totalno = Convert.ToInt32(regnoA.Length) - 1;
            if (amountA.Length > 0)
            {
                for (int i = 0; i < amountA.Length; i++)
                {
                    if (amountA[i].ToString() != "")
                    {
                        if (Convert.ToDouble(amountA[i].ToString()) > 0)
                        {
                            check++;
                            totalamount = totalamount + Convert.ToDouble(amountA[i].ToString());
                            netpayble = netpayble + Convert.ToDouble(amountA[i].ToString());
                        }
                    }
                }
            }
        }
        Session["TotalA"] = totalamount.ToString();
        Session["TotalN"] = netpayble.ToString();
        Session["TotalNo"] = check.ToString();
        if (totalno == 0)
        {
            Response.Redirect("PayoutPayment.aspx");
        }
        if (Request.Form[ddlpayout.UniqueID] == null)
        {
            payid = 0;
        }
        else
        {
            payid = Convert.ToInt16(Request.Form[ddlpayout.UniqueID]);
        }
        if (check > 0)
        {
            Response.Redirect("PaymentRelease.aspx?payid=" + payid + "");
        }
        else
        {
            errorDiv.Visible = true;
            lblmsg.Text = "There is no member have to release income due to not complete KYC FORM";
            return;
        }

    }
    protected void lnkshow_Click(object sender, EventArgs e)
    {
        Response.Redirect("Payoutpaymentdetails.aspx");
    }
}