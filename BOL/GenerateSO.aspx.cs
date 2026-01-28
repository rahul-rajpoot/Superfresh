using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class LOC_GenerateSO : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        datepicker.Value = IndianTime.GetIndianTime().AddDays(-14).ToString("dd/MM/yyy");


        datepicker1.Value = IndianTime.GetIndianTime().ToString("dd/MM/yyy");
    }
}