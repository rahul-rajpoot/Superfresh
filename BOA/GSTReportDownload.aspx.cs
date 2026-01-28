using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class BOA_GSTReportDownload : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            SqlParameter[] param = new SqlParameter[3];
            param[0] = new SqlParameter("@qMonth", SqlDbType.Int);
            param[0].Value = Request.QueryString[0];
            param[1] = new SqlParameter("@qYear", SqlDbType.VarChar, 5);
            param[1].Value = Request.QueryString[1];
            param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
            param[2].Value = "GetTax";

            DataTable dt = objDUT.GetDataTableSP(param, "Sp_getGSTTaxDetails");

            GridView1.DataSource = dt;
            GridView1.DataBind();

            if (GridView1.Rows.Count > 0)
            {
                string filename = "GSTReport_"+ Request.QueryString[0] + "_"+ Request.QueryString[1] + ".xls";
                GridViewExportUtil.Export(filename, GridView1);
                lbMsg.Text = "Download Completed, close this tab";
            }
            else
            {
                lbMsg.Text = "No Report For Download (Please Select Search Criteria)";
                return;

            }

        }
    }
}