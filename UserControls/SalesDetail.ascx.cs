using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class UserControls_SalesDetail : System.Web.UI.UserControl
{
    DataUtility objDUT = new DataUtility();
    long lngIntroRegNo;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            try
            {
                string TodaysSales = objDUT.GetScalar("select dbo.GetSalesAmount('Todaysale')").ToString();
                string[] spldateTODAY = TodaysSales.Split('@');
                Labeldalysale.Text = " Rs." + string.Format("{0:f}", spldateTODAY[0]);
                today.Attributes["title"] = spldateTODAY[1].ToString();


                string CurrentWeek = objDUT.GetScalar("select dbo.GetSalesAmount('CurrentWeek')").ToString();
                string[] spldateCurrentWeek = CurrentWeek.Split('@');
                currentweek.Attributes["title"] = spldateCurrentWeek[1].ToString();
                lblweeklysale1.Text = " Rs." + string.Format("{0:f}", spldateCurrentWeek[0]);

                string CurrentMonth = objDUT.GetScalar("select dbo.GetSalesAmount('CurrnetMonth')").ToString();
                string[] spldateCurrentMonth = CurrentMonth.Split('@');
                currentmonth.Attributes["title"] = spldateCurrentMonth[1].ToString();
                lblCurrentmonthlysale1.Text = " Rs." + string.Format("{0:f}", spldateCurrentMonth[0]);

                string PreviousMonth = objDUT.GetScalar("select dbo.GetSalesAmount('PreviousMonth')").ToString();
                string[] spldatePreviousMonth = PreviousMonth.Split('@');
                lbllastmonthlysale1.Text = " Rs." + string.Format("{0:f}", spldatePreviousMonth[0]);
                preMonth.Attributes["title"] = spldatePreviousMonth[1].ToString();
               
            }
            catch
            { 
            
            }
        }
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected String dateformatstring(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return (str1[0] + "/" + str1[1] + "/" + str1[2]).ToString();
    }
}