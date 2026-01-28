using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_GSTReport : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            hl1.NavigateUrl = "GSTReportDownload.aspx?M="+DateTime.Now.Month+"&Y="+DateTime.Now.Year;
        }
    }
}