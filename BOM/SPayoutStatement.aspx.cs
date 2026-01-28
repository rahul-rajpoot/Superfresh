using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI.HtmlControls;
using System.IO;
using System.Configuration;
using SmartSoft.QueryStringEncryption;
public partial class BOM_newSpayoutstatement : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty, maxregCookies = string.Empty;
    public string webRoot = ConfigurationManager.AppSettings["webRoot"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        string logo_img = (String)objDUT.GetScalar("select com_logo from company_setting where compid=1");
        logo.ImageUrl = logo_img;
    }
}