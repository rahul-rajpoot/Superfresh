using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_PaymentSummary : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            lblCap.Text = "Daily";
            lblValue.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select isnull(sum(debit),0) from member_account where Convert(date,Transdate,101)=Convert(date,'"+ DateTime.UtcNow.AddHours(8) +"',101)").ToString()));

        }
    }

    protected void ddlPayType_SelectedIndexChanged(object sender, EventArgs e)
    {

        if (ddlPayType.SelectedValue == "Daily")
        {
            lblCap.Text = "Daily";
            lblValue.Text =Session["A_CurrencySymbol"].ToString()+ String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select isnull(sum(debit),0) from member_account where Convert(date,Transdate,101)=Convert(date,'" + DateTime.UtcNow.AddHours(8) + "',101)").ToString()));
        }
        if (ddlPayType.SelectedValue == "Weekly")
        {
            lblCap.Text = "Weekly";
            lblValue.Text = Session["A_CurrencySymbol"].ToString() + String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select isnull(sum(debit),0) from member_account where Convert(date,Transdate,101)>=Dateadd(day,-7,Convert(date,'" + DateTime.UtcNow.AddHours(8) + "',101))").ToString()));
        }

        if (ddlPayType.SelectedValue == "Monthly")
        {
            lblCap.Text = "Monthly";
            lblValue.Text = Session["A_CurrencySymbol"].ToString() + String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select isnull(sum(debit),0) from member_account where Convert(date,Transdate,101)>=Dateadd(day,-7,Convert(date,'" + DateTime.UtcNow.AddMonths(-1) + "',101))").ToString()));
        }
        if (ddlPayType.SelectedValue == "Annual")
        {
            lblCap.Text = "Annual";
            lblValue.Text = Session["A_CurrencySymbol"].ToString() + String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select isnull(sum(debit),0) from member_account where Convert(date,Transdate,101)>=Dateadd(day,-7,Convert(date,'" + DateTime.UtcNow.AddYears(-1) + "',101))").ToString()));
        }
    }
}