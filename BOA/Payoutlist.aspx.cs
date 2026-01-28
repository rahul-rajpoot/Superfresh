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
    // int regno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        Session["totalmember"] = "0";
    }
    protected void btnpayment_Click(object sender, EventArgs e)
    {
        regno = Session["totalregno"].ToString();
        amount = Session["totalamount"].ToString();
        regnoA = regno.Split(',');
        amountA = amount.Split(',');
        if (regnoA.Length > 0)
        {
          
            totalno = Convert.ToInt32(regnoA.Length)-1;
            if (amountA.Length > 0)
            {
                for (int i = 0; i < amountA.Length; i++)
                {
                    if (amountA[i].ToString() != "")
                    {
                        totalamount = totalamount + Convert.ToDouble(amountA[i].ToString());
                        netpayble = netpayble + Convert.ToDouble(amountA[i].ToString());
                    }
                }
            }
        }
        Session["TotalA"] = totalamount.ToString();
        Session["TotalN"] = netpayble.ToString();
        Session["TotalNo"] = totalno.ToString();
        if (totalno == 0)
        {
            Response.Redirect("PayoutPayment.aspx");
        }
        Response.Redirect("PaymentRelease.aspx");


    }
}