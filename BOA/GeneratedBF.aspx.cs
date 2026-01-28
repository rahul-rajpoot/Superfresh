using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_GeneratedBF : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            datepicker.Value = IndianTime.GetIndianTime().AddDays(-14).ToString("dd/MM/yyy");


            datepicker1.Value = IndianTime.GetIndianTime().ToString("dd/MM/yyy");
        }
    }
}