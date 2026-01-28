using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Web.Services;


public partial class BOA_gstmaster : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!IsPostBack)
        {
            //bindgrd();
        }
    }

    public void bindgrd()
    {
        //string str = "select * from GSTCommodity_master order by gstid desc  ";
        //DataTable dt = objDUT.GetDataTable(str);
        //if (dt.Rows.Count > 0)
        //{
        //    rpt.DataSource = dt;
        //    rpt.DataBind();
        //}
        //else
        //{
        //    rpt.DataSource = null;

        //}
    }

}