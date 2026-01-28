using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;
public partial class BOA_Brand : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            topRow();
        }
    }
    protected void topRow()
    {


       // lblTotalAmount.Text = string.Format("{0:f}", objDUT.GetScalar("select isnull(sum(TotalAmount),0) from product_order where status=1 "));
       // lblTotalAmount.Text = lblTotalAmount._ConvertCurrency();


       // lblAmountDistributed.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(Sum(Credit),0) from Member_Account where trStatus=1")));
        


    }
}