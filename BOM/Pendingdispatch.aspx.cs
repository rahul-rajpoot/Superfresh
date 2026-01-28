using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class BOA_Pendingdispatch : System.Web.UI.Page
{
    DataTable dt;
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {

            if (Request.QueryString.Count > 0)
            {
                string SqlQuery = "Select pd.DispatchedMode , convert(date , pd.Dispatcheddate , 113) as 'Dispatcheddate' , isnull(pd.CourierName,'') as 'CourierName' ,pd.AWB_No , pd.DispatchedRemark from Product_Dispatch pd join Product_order po on po.OrderNo = pd.OrderNO where po.MPOID=" + Request.QueryString[0].ToString();
                dt = objDUT.GetDataTable(SqlQuery);
                lbldispatchmode.Text = dt.Rows[0]["DispatchedMode"].ToString();
                lbldispatchdate.Text = Convert.ToDateTime(dt.Rows[0]["Dispatcheddate"]).ToString("dd/MM/yyyy");
                lblCouriername.Text = dt.Rows[0]["CourierName"].ToString();
                lblAWBNo.Text = dt.Rows[0]["AWB_No"].ToString();
                lblRemark.Text = dt.Rows[0]["DispatchedRemark"].ToString();
                dt.Dispose();

            }
        }
        catch
        {
            dt.Dispose();

            lbldispatchmode.Text = lbldispatchdate.Text = lblCouriername.Text = lblAWBNo.Text = "N/A";
                
        }
    }
}