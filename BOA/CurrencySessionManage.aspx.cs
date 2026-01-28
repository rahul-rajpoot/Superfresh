using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;

public partial class BOM_SessionManage : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        //try
        //{
            if (Request.QueryString.Count > 0)
            {
                String CMID = Request.QueryString[0].ToString();
                string CountryID = Request.QueryString[1].ToString();
                Session["A_CurrencySymbol"] = AdminCurrencySettings.GetSymbol(CMID);
                Session["A_CurrencyCode"] = AdminCurrencySettings.GetCurrencyCode(CMID);
                Session["A_CurrencyRate"] = AdminCurrencySettings.GetRate(CountryID);
                HttpContext.Current.Session.Add("A_CurrencySymbol_Context", Session["A_CurrencySymbol"]);
                HttpContext.Current.Session.Add("A_CurrencyRate_Context", Session["A_CurrencyRate"]);
                Response.Redirect(Request.UrlReferrer.ToString());
            }
            else
            {
                string currency_masID = Convert.ToInt32(objDUT.GetScalar("Select Default_Value from Company_settings where comid=32")).ToString();
                string CountryID = Convert.ToInt32(objDUT.GetScalar("Select Default_Value from Company_settings where comid=31")).ToString();
                Session["A_CurrencySymbol"] = AdminCurrencySettings.GetSymbol(currency_masID);
                Session["A_CurrencyCode"] = AdminCurrencySettings.GetCurrencyCode(currency_masID);
                Session["A_CurrencyRate"] = AdminCurrencySettings.GetRate(CountryID);
                Response.Redirect("Default.aspx");
            }
        //}
        //catch (Exception excep)
        //{
        //    string currency_masID = Convert.ToInt32(objDUT.GetScalar("Select Default_Value from Company_settings where comid=32")).ToString();
        //    string CountryID = Convert.ToInt32(objDUT.GetScalar("Select Default_Value from Company_settings where comid=31")).ToString();
        //    Session["CurrencySymbol"] = CurrencySettings.GetSymbol(currency_masID);
        //    Session["CurrencyCode"] = CurrencySettings.GetCurrencyCode(currency_masID);
        //    Session["CurrencyRate"] = CurrencySettings.GetRate(CountryID);
        //    Response.Redirect("Default.aspx");
        //}
        
    }
}