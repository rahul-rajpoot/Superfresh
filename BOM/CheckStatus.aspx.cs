using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
    

public partial class BOA_CheckStatus : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataTable dt = new DataTable();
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
        dt = objDUT.GetDataTable("Select orderno , mpoid , status , paymentstatus  from product_order where Orderno='"+Request.QueryString[0].ToString()+"' and regno='" + Session["MaxReg"].ToString() + "'");
        string OrderNo = dt.Rows[0]["orderno"].ToString();    
        string OrderID = dt.Rows[0]["mpoid"].ToString();
            int OrderStatus = Convert.ToInt32(dt.Rows[0]["status"].ToString());
            int PaymentStatus = Convert.ToInt32(dt.Rows[0]["paymentstatus"].ToString());
            if (OrderStatus == 1 && PaymentStatus == 1)
            {
                Server.Transfer("Invoice.aspx");
            }
            if (OrderStatus == 0 && PaymentStatus == 0)
            {
                Server.Transfer("Invoice.aspx");
            }



            //string status = Convert.ToString(objDUT.GetScalar("Select mpoid from Product_Order where orderno='" + Request.QueryString[0] + "' and status=0 and paymentstatus=0"));
            //int orderid;
            //bool result = Int32.TryParse(status, out orderid);
            //Server.Transfer(result == true ? "ConfirmPayment.aspx?id=" + orderid : "ProInvoice.aspx?id=" + Request.QueryString[0]);
    }
}