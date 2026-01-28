using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BO_undeamaintance : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        int OnlineStore = Convert.ToInt32(objDUT.GetScalar("select  isnull(Onlinestore,0) from Branch_master where BRID=" + Session["BFID"] + ""));
        if (OnlineStore > 0)
        {
            lblMessage.Text = "This branch is reserve for customer bill from customer panel bill!";
        }
           int settinglimits = Convert.ToInt32(objDUT.GetScalar("select isnull(limits,0) from settings where caption='BillingOFF'"));
           if (settinglimits > 0)
           {
               lblMessage.Text = "We are going to generate payout, please wait some minutes!";
           }
    }
}