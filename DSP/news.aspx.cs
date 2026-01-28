using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class BO_news : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {          
            BindGrid();
        }
    }
    protected void BindGrid()
    {
        DataTable dt;
        dt = objDUT.GetDataTable("Select news From eventNews where newsactive=1 order by newsid desc");
        GridCity.DataSource = dt;
        GridCity.DataBind();
    }
}