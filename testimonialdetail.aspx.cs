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

public partial class testimonialdetail : System.Web.UI.Page
{

    DataUtility objdut = new DataUtility();
    Utility obdut = new Utility();
    long TID = 0;
    StringBuilder strtestdetail = new StringBuilder();
    StringBuilder strdocuments = new StringBuilder();
    StringBuilder strvideo = new StringBuilder();
    protected void Page_Load(object sender, EventArgs e)
    {
        if(Request.QueryString.Count>0)
        {
            TID = Convert.ToInt32(Request.QueryString[0].ToString());
        }
        if(!Page.IsPostBack)
        {
            individualtest();
            documents();
            videotest();
        }
    }

    public void individualtest()
    {
        try
        {
            DataTable dttest = objdut.GetDataTable("select TID,images,testimonialheading ,description,name,address from [testimonial] where activeflag =1 and TID="+TID+"");
            if (dttest.Rows.Count > 0)
            {
                for (int i = 0; i < dttest.Rows.Count; i++)
                {
                    strtestdetail.Append(@"<img src='" + dttest.Rows[i]["images"] + "' alt='Avatar' style='width:90px'><p><span><a href='#'>" + dttest.Rows[i]["testimonialheading"] + "</a></span></p><p>" + dttest.Rows[i]["description"] + "</p><p><span>" + dttest.Rows[i]["name"] + ", " + dttest.Rows[i]["address"] + "</span></p>");


                }
            }
            testdetail.Text = strtestdetail.ToString();
        }


        catch (Exception ex)
        {

            Response.Write(ex.Message);
        }

    }

    public void documents()
    {
        try
        {
            DataTable dtdoc = objdut.GetDataTable("select imgid,documentname,documenturl from [document_image] where isactive =1 and defaultimg=1 and TID=" + TID + "");
            if (dtdoc.Rows.Count > 0)
            {
                for (int i = 0; i < dtdoc.Rows.Count; i++)
                {

                    strdocuments.Append(@"<div class='col-md-3'> <div class='border-black'><div class='border-red'><a class='example-image-link' href='" + dtdoc.Rows[i]["documenturl"] + "' data-lightbox='example-set'> <img class='example-image' src='" + dtdoc.Rows[i]["documenturl"] + "'/> </a></div></div></div>");


                }
            }
            else
            {

                strdocuments.Append(@"<span style='margin:26px 0; font-size:16px; display:block'> No Documents Available</span>");
            }
           
            docview.Text = strdocuments.ToString();
            
        }


        catch (Exception ex)
        {

            Response.Write(ex.Message);
        }

    }

    public void videotest()
    {
        try
        {
            DataTable dtvideo = objdut.GetDataTable("select videourl from [testimonial] where activeflag =1 and TID=" + TID + " and videourl!=null");
            if (dtvideo.Rows.Count > 0)
            {
                for (int i = 0; i < dtvideo.Rows.Count; i++)
                {

                  
                        strvideo.Append(@"<div class='video-testi'><iframe width='100%' height='400px' src='" + dtvideo.Rows[i]["videourl"] + "'  frameborder='0' allowfullscreen></iframe></div>");

                    
                }
            }
            else
            {

                strvideo.Append(@"<span style='margin:26px 0; font-size:16px; display:block'> No Video Available</span>");
            }
           

            testvideo.Text = strvideo.ToString();
        }


        catch (Exception ex)
        {

            Response.Write(ex.Message);
        }

    }
}