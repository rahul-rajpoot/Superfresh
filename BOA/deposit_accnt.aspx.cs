using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Data.SqlClient;

public partial class BOA_deposit_accnt : System.Web.UI.Page
{
   
    protected void Page_Load(object sender, EventArgs e)
    {
        txt_currentbal.Text =String.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"]), 4));
    }
  
}
 
 