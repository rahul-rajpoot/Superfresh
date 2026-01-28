using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;

public partial class BOA_PrintWork : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
	try
        {
		Label1.Text = Request.QueryString[0].ToString();
        }
        catch (Exception excep)
        {
            
        }
	
        if (!IsPostBack)
        {
            string logo_img = (String)objDUT.GetScalar("select com_logo from company_setting where compid=1");
            logo.ImageUrl = logo_img;
            CompanyDetails();

        }

    }



     public void CompanyDetails()
    {

        string billing_Query = "Select Caption , Default_value from Company_settings where Active=1";
        DataTable Billing_datatable = objDUT.GetDataTable(billing_Query);

        lblname.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='CompanyName'");
        lbladdress.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Address'");
 
        lblpincode.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='PinCode'");
        lblcity.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='City'");
        lblstate.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='State'");
        P_Mobile.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Mobile'");
        com_phone.Text = (string)objDUT.GetScalar("Select  Default_value from Company_settings where Active=1 and Caption='Company Phone'");
    }}