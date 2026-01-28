using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using Currency;

public partial class BOA_CwalletSummary : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;
    long team_size = 0;
    DataTable dtt;
    protected void Page_Load(object sender, EventArgs e)
    {


        DataTable dt = objDUT.GetDataTable("select * from accounthead_master where ahid>2 and ahid<=13");
        if (dt.Rows.Count > 0)
        {


            txtmpayout1.InnerHtml = dt.Rows[0][1].ToString();
            txtmpayout2.InnerHtml = dt.Rows[1][1].ToString();
            txtmpayout3.InnerHtml = dt.Rows[2][1].ToString();
            txtmpayout4.InnerHtml = dt.Rows[3][1].ToString();
            txtmpayout5.InnerHtml = dt.Rows[4][1].ToString();
            txtmpayout6.InnerHtml = dt.Rows[5][1].ToString();
            txtmpayout7.InnerHtml = dt.Rows[6][1].ToString();
            txtmpayout8.InnerHtml = dt.Rows[7][1].ToString();
            txtmpayout9.InnerHtml = dt.Rows[8][1].ToString();
            txtmpayout10.InnerHtml = dt.Rows[9][1].ToString();
            txtmpayout11.InnerHtml = dt.Rows[10][1].ToString();

        }

    }
}