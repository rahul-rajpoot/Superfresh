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
        routes.MapPageRoute(
     "All-Product",      // Route name
     "AllProduct",      // Route  
     "~/AllProduct.aspx" // Web page to handle route
  );

        routes.MapPageRoute(
      "Check-out",      // Route name
      "Checkout",      // Route  
      "~/Checkout.aspx" // Web page to handle route
   );

        routes.MapPageRoute(
     "default",      // Route name
     "Home",      // Route  
     "~/index.aspx" // Web page to handle route
  );

        routes.MapPageRoute(
    "noni",      // Route name
    "noni",      // Route  
    "~/noni.aspx" // Web page to handle route
 );

        routes.MapPageRoute(
    "about",      // Route name
    "about",      // Route  
    "~/about.aspx" // Web page to handle route
 );
        routes.MapPageRoute(
    "chairman",      // Route name
    "chairman",      // Route  
    "~/chairman.aspx" // Web page to handle route
 );

        routes.MapPageRoute(
"Healthindialab",      // Route name
"Healthindialab",      // Route  
"~/Health-india-lab.aspx" // Web page to handle route
);
        routes.MapPageRoute(
    "socialresponsibilty",      // Route name
    "socialresponsibilty",      // Route  
    "~/social-responsibilty.aspx" // Web page to handle route
 );

        routes.MapPageRoute(
  "cultivation",      // Route name
  "cultivation",      // Route  
  "~/cultivation.aspx" // Web page to handle route
);
        routes.MapPageRoute(
    "worldnoniresearch",      // Route name
    "worldnoniresearch",      // Route  
    "~/world-noni-research.aspx" // Web page to handle route
 );



        routes.MapPageRoute(
       "research",      // Route name
       "research",      // Route  
       "~/research.aspx" // Web page to handle route
    );

        routes.MapPageRoute(
  "privacy",      // Route name
  "privacy",      // Route  
  "~/privacy.aspx" // Web page to handle route
);

        routes.MapPageRoute(
  "refund",      // Route name
  "refund",      // Route  
  "~/refund.aspx" // Web page to handle route
);

        routes.MapPageRoute(
  "return",      // Route name
  "return",      // Route  
  "~/returrnpolicy.aspx" // Web page to handle route
);

        routes.MapPageRoute(
  "delivery",      // Route name
  "delivery",      // Route  
  "~/delivery.aspx" // Web page to handle route
);



        routes.MapPageRoute(
   "contactus",      // Route name
   "ContactUs",      // Route  
   "~/ContactUs.aspx" // Web page to handle route
);

        routes.MapPageRoute(
 "terms",      // Route name
 "terms",      // Route  
 "~/terms.aspx" // Web page to handle route
);

   
        routes.MapPageRoute(
        "cart",      // Route name
        "Cart",      // Route  
        "~/cart.aspx" // Web page to handle route
     );
        routes.MapPageRoute(
     "All Product2",      // Route name
     "AllProduct/{primid}/{Attid}/{subcatid}",      // Route  
     "~/AllProduct.aspx" // Web page to handle route
  );

        routes.MapPageRoute(
      "Product",      // Route name
      "{pid}",      // Route  
      "~/ProductDetail.aspx" // Web page to handle route
   );

        routes.MapPageRoute(
     "Combo",      // Route name
     "ComboProduct/{coid}",      // Route  
     "~/ComboProduct.aspx" // Web page to handle route
  );

        routes.MapPageRoute(
  "Combodetail",      // Route name
  "Combo/{comid}",      // Route  
  "~/ComboDetail.aspx" // Web page to handle route
);
        // Register a route for Categories/All
        routes.MapPageRoute(
      "All Categories",      // Route name
      "Category/{subcategory}",      // Route  
      "~/subCategory.aspx" // Web page to handle route
   );



        routes.MapPageRoute(
    "Products List",      // Route name
     "Category/Product/{subcategory}",     // Route  
    "~/productlist.aspx" // Web page to handle route
 );




        routes.MapPageRoute(
            "Product List",      // Route name
             "Category/Products/{subcategory}",  // Route URL
          "~/Products.aspx"    // Web page to handle route
         );


        // Route to handle Categories/{CategoryName}.
        // The {*CategoryName} instructs the route to match all content after the first slash, which is needed b/c some category names contain a slash, as in the category "Meat/Produce"
        // See http://forums.asp.net/p/1417546/3131024.aspx for more information

        // Register a route for Products/{ProductName}
        routes.MapPageRoute(
           "View Product",           // Route name
           "Product/{*ProductName}", // Route URL
           "~/productdetail.aspx"      // Web page to handle route
        );
        routes.MapPageRoute(
         "SearchResult",           // Route name
         "Search-Result", // Route URL
         "~/SearchResult.aspx"      // Web page to handle route
      );
        routes.MapPageRoute(
        "Search Result",           // Route names
        "Product", // Route URL
        "~/productlist.aspx"      // Web page to handle route
     );

        routes.MapPageRoute(
         "ADDTOWISHLIST",           // Route name
         "Add To Wish List/{*ProductName}", // Route URL
         "~/mlogin.aspx"      // Web page to handle route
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
        DataTable _datatable;
        _datatable = objDUT.GetDataTable("Select * from  Company_Settings");
        DataView datview = new DataView(_datatable);
        datview.RowFilter = "caption = 'Currency_masterID'";
        Application["Com_CurrencyID"] = datview[0]["Default_Value"].ToString();

        datview.RowFilter = "caption = 'Default Currency CountryID'";
        Application["Com_CuntryID"] = datview[0]["Default_Value"].ToString();

        datview.RowFilter = "caption = 'Company Logo'";
        Application["Com_logo"] = datview[0]["Default_Value"].ToString();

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
