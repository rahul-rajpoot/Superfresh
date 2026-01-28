using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using Currency;
using System.Text;
using System.IO;
using ShoppingCart;
using System.Security.Cryptography;
using System.Threading;

public partial class comvideo : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    StringBuilder strvideourl = new StringBuilder();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            compvideourl();
        }

    }

    public void compvideourl()
    {
        DataTable dturl = objDUT.GetDataTable("select GID,videourl=(REPLACE(videourl, 'https://youtu.be/', '')),name from gallery where activeflag=1 and display=0 order by GID desc");
        if (dturl.Rows.Count > 0)
        {
            for (int i = 0; i < dturl.Rows.Count; i++)
            {
                strvideourl.Append(@"<div class='col-md-3'> 
            <div class='border-black'>
            <div class='border-red'>
            <iframe src='https://www.youtube.com/embed/"+dturl.Rows[i]["videourl"] + @"'  allowfullscreen></iframe> 
            
            <span>"+dturl.Rows[i]["name"] + @"</span>
            </div>
            </div>
            </div>");
                
            }
        }

        urllink.Text = strvideourl.ToString();
    }
}