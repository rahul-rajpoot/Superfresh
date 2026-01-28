using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_getPayoutDeductionsweekLy : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                lblPayout.Text = objDUT.GetScalar("Select (cast(payid as varchar)+' :- ('+cast(convert(date,payfrom,103) as varchar)+' - '+cast(convert(date,payto,103) as varchar)+')') as pay from payout where payid='" + Request.QueryString[0].ToString() + "'").ToString();
                string[] str;
                str = lblPayout.Text.Split(':');

                hdfPayoutno.Value = str[0];
            }
            else
                Response.Redirect("getpayids.aspx?id=PD");
        }
    }
}