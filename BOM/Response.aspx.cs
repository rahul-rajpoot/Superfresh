using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using SmartSoft.QueryStringEncryption;

    public partial class Response : System.Web.UI.Page
    {
        DataUtility objdut =new DataUtility();

    protected void Page_Load(object sender, EventArgs e)
    {
        lblMsg.Text = "Update your address to make order.";
    }
    }
