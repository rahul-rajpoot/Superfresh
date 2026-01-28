using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient ;
using System.Text.RegularExpressions;
using System.Net;
using System.IO;

public partial class BOASell_product : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            Session["AdminRepCart"] = null;
        }
       
    }
     


      
  
  
}
 
 