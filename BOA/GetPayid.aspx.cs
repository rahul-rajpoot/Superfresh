using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_GetPayIDs : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString.Count > 0)
        {
            if (Request.QueryString[0] == "WP")
            {
                lblMain.Text = "Weekly Payout Report";
                lblSubMain.Text = "Weekly Payout Report";
                lblPageHead.Text = "Weekly Payout Report";
            }
            if (Request.QueryString[0] == "SPS")
            {
                lblMain.Text = "Payout Statement";
                lblSubMain.Text = "Payout Statement";
                lblPageHead.Text = "Payout Statement";
            }
            if (Request.QueryString[0] == "PD")
            {
                lblMain.Text = "Payout Deduction";
                lblSubMain.Text = "Payout Deduction";
                lblPageHead.Text = "Payout Deduction";
            }
            if (Request.QueryString[0] == "TDSR")
            {
                lblMain.Text = "TDS Deduction";
                lblSubMain.Text = "TDS Deduction";
                lblPageHead.Text = "TDS Deduction";
            }
            if (Request.QueryString[0] == "TE")
            {
                lblMain.Text = "Top Earner";
                lblSubMain.Text = "Top Earner";
                lblPageHead.Text = "Top Earner";
            }
        }
        else
        {
            lblMain.Text = "Payout Statement";
            lblSubMain.Text = "Payout Statement";
            lblPageHead.Text = "Payout Statement";
        }

    }
}