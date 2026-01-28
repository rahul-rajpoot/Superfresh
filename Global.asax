  <%@ Application Language="C#"%>
<%@ Import Namespace="System.Web.Routing" %>
<%@ Import Namespace="System.RouteConfig" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Data" %>
<script RunAt="server">

    DataUtility objDUT = new DataUtility();

    void Application_Start(object sender, EventArgs e)
    {
        // Code that runs on application startup
        //  RouteConfig.RegisterRoutes(System.Web.Routing.RouteTable.Routes);   
        RegisterRoutes(RouteTable.Routes);

    }
    void RegisterRoutes(RouteCollection routes)
    {
        // Register a route for Categories/All
        //     routes.MapPageRoute(
        //   "All Product",      // Route name
        //   "AllProduct/{primid}",      // Route  
        //   "~/AllProduct.aspx" // Web page to handle route
        //);



        routes.MapPageRoute(
  "TermCondition",      // Route name
  "Term-And-Condition",      // Route  
  "~/TermCondition.aspx" // Web page to handle route
);

        routes.MapPageRoute(
          "Product",      // Route name
          "product{pid}",      // Route  
          "~/ProductDetail.aspx" // Web page to handle route
       );

    }


    void Application_End(object sender, EventArgs e)
    {
        //  Code that runs on application shutdown

    }

    void Application_Error(object sender, EventArgs e)
    {
        // Code that runs when an unhandled error occurs

    }

    void Session_Start(object sender, EventArgs e)
    {
        // Code that runs when a new session is started
        // Global Data Save in Application Object for user Can get  Application Data in over all Project 
        /*
         * Example Company details like :-  Logo , Address , Time etc. which contain Company Setting.
         * Example Use :- 
         * string logoUrl = Application["Com_loo"].tostring();
         */
        SetCompanyDetails();
    }

    void Session_End(object sender, EventArgs e)
    {
        // Code that runs when a session ends. 
        // Note: The Session_End event is raised only when the sessionstate mode
        // is set to InProc in the Web.config file. If session mode is set to StateServer 
        // or SQLServer, the event is not raised.

    }

    void SetCompanyDetails()
    {
        Session["CurrencySymbol"] = "₹";
        DataTable _datatable;
        _datatable = objDUT.GetDataTable("Select * from  Company_Settings");
        DataView datview = new DataView(_datatable);
        datview.RowFilter = "caption = 'Currency_masterID'";
        Application["Com_CurrencyID"] = datview[0]["Default_Value"].ToString();

        datview.RowFilter = "caption = 'Default Currency CountryID'";
        Application["Com_CuntryID"] = datview[0]["Default_Value"].ToString();

        datview.RowFilter = "caption = 'Company Logo'";
        Application["Com_logo"] = datview[0]["Default_Value"].ToString();

        datview.RowFilter = "caption = 'CompanyName'";
        Application["Com_name"] = datview[0]["Default_Value"].ToString();

        //******  All information Save in  Seting Class 

        #region Company Settings

        CompanySettings settings = new CompanySettings();
        datview.RowFilter = "caption = 'CompanyName'";
        settings.CompanyName = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Email'";
        settings.Company_Email = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Mobile'";
        settings.Company_Mobile = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Phone'";
        settings.Company_Phone = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Website'";
        settings.Company_Website = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Logo'";
        settings.Company_Logo = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Logo For Print Welcome Latter'";
        settings.Company_Logo_For_Print_Welcome_Latter = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Default Currency'";
        settings.Default_Currency = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Time Zone'";
        settings.Time_Zone = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Sender Email'";
        settings.Sender_Email = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Sender Email Port'";
        settings.Sender_Email_Port = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Sender Email SMTP'";
        settings.Sender_Email_SMTP = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'SMS URL'";
        settings.SMS_URL = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'SMS User Name'";
        settings.SMS_User_Name = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'SMS Password'";
        settings.SMS_Password = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'SMS Sender ID'";
        settings.SMS_Sender_ID = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Comopany Pan No'";
        settings.Comopany_Pan_No = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Tin No'";
        settings.Company_Tin_No = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Service Number'";
        settings.Company_Service_Number = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Vat Number'";
        settings.Company_Vat_Number = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Fax Number'";
        settings.Company_Fax_Number = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Sender Email Password'";
        settings.Sender_Email_Password = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Company Address'";
        settings.Company_Address = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Country'";
        settings.Country = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'SuperAdmin'";
        settings.SuperAdmin = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Landmark'";
        settings.Landmark = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'PinCode'";
        settings.PinCode = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'City'";
        settings.City = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'State'";
        settings.State = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Default Currency CountryID'";
        settings.Default_Currency_CountryID = datview[0]["Default_Value"].ToString();
        datview.RowFilter = "caption = 'Currency_masterID'";
        settings.Currency_masterID = datview[0]["Default_Value"].ToString();
        datview.Dispose();
        _datatable.Dispose();
        Session["CompanySettings"] = settings;


        #endregion

    }

</script>
