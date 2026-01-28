using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.IO;

public partial class Newsevents : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    SqlConnection cnn = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        newsevents.Text = "Welcome To Noni Biotech Pvt. ltd.";
        //DataTable news = objDUT.GetDataTable("select top 1 News from eventNews where newsactive=1 and type='p' order by newsid desc");
        //if (news.Rows.Count == 0)
        //{
        //    newsevents.Text = "Coming Soon.....";
        //}
        //else
        //{
        //    newsevents.Text = news.Rows[0][0].ToString();
        //}
    }
}