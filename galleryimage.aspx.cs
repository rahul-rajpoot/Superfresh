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


public partial class galleryimage : System.Web.UI.Page
{
    SqlDataReader sdr = null;
    DataUtility objDUT = new DataUtility();
    StringBuilder strimg = new StringBuilder();
   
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
            galleryimg();


        }
    }

    public void galleryimg()
    {

        DataTable dtgalimg = objDUT.GetDataTable("select images,name,categoryname from gallery where CID=" + id + " and activeflag=1 and images!='null' order by GID desc");

        if (dtgalimg.Rows.Count > 0)
        {
            for (int i = 0; i < dtgalimg.Rows.Count; i++)
            {
                strimg.Append(@"<div class='col-md-3'> 
            <div class='border-black'>
            <div class='border-red'>
            <a class='example-image-link' href='" + dtgalimg.Rows[i]["images"] + "'  data-lightbox='example-set' data-title='" + dtgalimg.Rows[i]["name"] +"'> <img class='example-image' src='" + dtgalimg.Rows[i]["images"] + "'> </a> <h1>" + dtgalimg.Rows[i]["name"] + "</h1><span>" + dtgalimg.Rows[i]["categoryname"] + "</span></div></div></div>");




            }

        }
        galimg.Text = strimg.ToString();
    }



}