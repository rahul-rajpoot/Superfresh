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

public partial class testimonial : System.Web.UI.Page
{
    StringBuilder strtestimonial = new StringBuilder();
    DataUtility objDUT = new DataUtility();
    Utility objut = new Utility();


    protected void Page_Load(object sender, EventArgs e)
    {

        if (!Page.IsPostBack)
        {

            completetestimonial();
        }
    }

    public void completetestimonial()
    {
        try
        {
            DataTable dttest = objDUT.GetDataTable("select TID,images,testimonialheading ,description,name,address from [testimonial] where activeflag =1");
            if (dttest.Rows.Count > 0)
            {
                for (int i = 0; i < dttest.Rows.Count; i++)
                {
                    strtestimonial.Append(@"<div class='about-optima-text'><div class='testimonial'><img src='" + dttest.Rows[i]["images"] + "' alt='Avatar' style='width:90px'><p><span><a href='testimonialdetail.aspx?TID=" + dttest.Rows[i]["TID"] + "'>" + dttest.Rows[i]["testimonialheading"] + "</a></span></p><p>" + dttest.Rows[i]["description"] + "</p><p><span>" + dttest.Rows[i]["name"] + ", " + dttest.Rows[i]["address"] + "</span></p></div></div>");


                }
            }
            cmpltestimonial.Text = strtestimonial.ToString();
        }


        catch (Exception ex)
        {

            Response.Write(ex.Message);
        }

    }
}