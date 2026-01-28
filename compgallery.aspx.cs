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

public partial class compgallery : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    StringBuilder strimg = new StringBuilder();
   

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            galleryimg();
        }
    }

    public void galleryimg()
    {

        DataTable dtgalimg = objDUT.GetDataTable("select cid,images,name,categoryname from gallery where activeflag=1 and images!='null' and gid in(select min(gid)   from gallery group by cid) order by gid desc ");

        if (dtgalimg.Rows.Count > 0)
        {
            for (int i = 0; i < dtgalimg.Rows.Count; i++)
            {
                strimg.Append(@"<div class='col-md-3'> 
            <div class='border-black'>
            <div class='border-red'>
            <a class='example-image-link' href='galleryimage.aspx?id=" + dtgalimg.Rows[i]["cid"] + "'  data-title=" + dtgalimg.Rows[i]["name"] + "><img class='example-image' src='" + dtgalimg.Rows[i]["images"] + "'> </a> <h1>" + dtgalimg.Rows[i]["name"] + "</h1><span>" + dtgalimg.Rows[i]["categoryname"] + "</span></div></div></div>");




            }

        }
        galimg.Text = strimg.ToString();
    }

}