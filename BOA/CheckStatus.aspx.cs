using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
    

public partial class BOA_CheckStatus : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!Page.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                CheckStatus();
            }
            else
            {
                Response.Redirect("ProductOrder.aspx");
            }
        }
    }
    private void CheckStatus()
    {
        
            string status = Convert.ToString(objDUT.GetScalar("Select mpoid from Product_Order where orderno='" + Request.QueryString[0] + "' and status=0 and paymentstatus=0"));
            int orderid;
            bool result = Int32.TryParse(status, out orderid);
            Server.Transfer(result == true ? "ConfirmPayment.aspx?id=" + orderid : "ProInvoice.aspx?id=" + Request.QueryString[0]);
    }
}