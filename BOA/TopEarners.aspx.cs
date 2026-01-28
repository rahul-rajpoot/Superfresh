using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_TopEarners : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                lblPayout.Text = objDUT.GetScalar("Select (cast(spayid as varchar)+' :- ('+cast(convert(date,spayfromDate,103) as varchar)+' - '+cast(convert(date,spaytoDate,103) as varchar)+')') as pay from payout_settlement where spayid='" + Request.QueryString[0].ToString() + "'").ToString();
                string[] str;
                str = lblPayout.Text.Split(':');

                hdfPayoutno.Value = str[0];
            }
            else
                Response.Redirect("getpayids.aspx?id=TE");
        }
    }
}