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

public partial class video : System.Web.UI.Page
{
    SqlDataReader sdr = null;
    DataUtility objDUT = new DataUtility();
    StringBuilder strvideourl = new StringBuilder();
    long id = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString.Count > 0)
        {
            id = Convert.ToInt64(Request.QueryString[0].ToString());
        }
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count <= 0)
            {
                Response.Redirect("index.aspx");
            }
            videourl();


        }
    }


    public void videourl()
    {
        DataTable dturl = objDUT.GetDataTable("select GID,videourl,name from gallery where CID=" + id + " and activeflag=1 and videourl!='undefined' order by GID desc");
        if(dturl.Rows.Count>0)
        {
            for (int i=0; i<dturl.Rows.Count;i++)
            {
                strvideourl.Append(@"<div class='col-md-3'> 
            <div class='border-black'>
            <div class='border-red'>
            <iframe src=" + dturl.Rows[i]["videourl"] + " ></iframe><span>" + dturl.Rows[i]["name"] + " </span></div></div></div>");
            }
        }

        urllink.Text = strvideourl.ToString();
    }


}