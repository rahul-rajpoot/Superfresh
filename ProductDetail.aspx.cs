using System;
using System.Web.UI;
using System.Data.SqlClient;
using System.Data;
using System.Text;
public partial class productdetail : System.Web.UI.Page
{
    SqlDataReader sdr = null;
    DataUtility objDUT = new DataUtility();
    long pid = 0;
    StringBuilder strproimgdetail = new StringBuilder();
    StringBuilder strprodetail = new StringBuilder();
    StringBuilder strprodescription = new StringBuilder();

    protected void Page_Load(object sender, EventArgs e)
    {
        if(Request.QueryString.Count>0)
        {
            pid = Convert.ToInt64(Request.QueryString[0].ToString());
        }
        if (Session["checkid"] == null)
        {
            Session["checkid"] = objDUT.GetScalar("select (isnull(max(checkmanid),1)+1) from Pcartdetail");
        }
        if (!Page.IsPostBack)
        {

            if (Request.QueryString.Count <= 0)
            {
                Response.Redirect("index.aspx");
            }
            productimgdetail();
            productdetailnew();
            productdescription();
        }
       
    }



    public void productimgdetail()
    {

        DataTable dtdetail = objDUT.GetDataTable("select imgurl,pid,imgid from productimage_master where defaultimg=1 and isactive=1 and  pid="+pid+"");

        if (dtdetail.Rows.Count > 0)
        {
            for (int i = 0; i < dtdetail.Rows.Count; i++)
            {
                strproimgdetail.Append(@"<div>
                                  
                                    <div class='tab-content'>
                                        <div  class='tab-pane fade in active'>
                                            <div class='simpleLens-big-image-container'><a class='simpleLens-lens-image' data-lens-image="+dtdetail.Rows[i]["imgurl"]+"><img alt='' src="+dtdetail.Rows[i]["imgurl"]+" class='simpleLens-big-image'></a></div></div></div></div>");


            }

        }
        proimgshow.Text = strproimgdetail.ToString();
    }


    public void productdetailnew()
    {
        int x = 0;
        DataTable dtcomdetail = objDUT.GetDataTable("select pid, PName, shortdesc, MRP, DP, BV  from product_master where pactive=1 and pid=" + pid + "");

        if (dtcomdetail.Rows.Count > 0)
        {
            for (int i = 0; i < dtcomdetail.Rows.Count; i++)
            {
                strprodetail.Append(@"<div class='cras'>
                                <div class='product-name'>
                                    <h1>" + dtcomdetail.Rows[i]["PName"] + "</h1></div>"+
									"<div class='pre-box'><span class='special-price'><i>MRP: </i><del>" + string.Format("{0:f}", dtcomdetail.Rows[i]["MRP"]) + "</del></span></div>" +
									"<div class='pre-box'><span class='special-price'><i>DP: </i>" + string.Format("{0:f}", dtcomdetail.Rows[i]["DP"]) + "</span></div>" +
                                    " <div class='input-content'><span><strong>BV: </strong>" + string.Format("{0:f}", dtcomdetail.Rows[i]["BV"]) + "</span></div>" +
                                    "<div class='add-to-box1'><div class='add-to-box add-to-box2'><div class='add-to-cart'><div class='input-content'><label for='qty'>Quantity:</label><input id='qty' class='qty-val' type='number' title='Qty' value='1' maxlength='12' name='qty'></div>" +
                                    " <br><a class='theme-btn btn-style-one' href='#' onclick='Addtocart(" + dtcomdetail.Rows[i]["pid"].ToString() + ","+ x +")'><span class='btn-title'>Add To Cart</span></a> </div></div></div></div><script src='ShopingCart/js/Plist.js' type='text/javascript'></script>");
                                        
                                    

            }

        }
        compdetail.Text = strprodetail.ToString();
    }



    public void productdescription()
    {

        DataTable dtdescription = objDUT.GetDataTable("select shortdesc from product_master where pactive=1 and pid=" + pid + "");

        if (dtdescription.Rows.Count > 0)
        {
            for (int i = 0; i < dtdescription.Rows.Count; i++)
            {
                strprodescription.Append(@" <div class='text'>
                               <ul class='nav nav-tabs' role='tablist'>
                                <li role='presentation' class='active'>
                                    <a href='#home' aria-controls='home' role='tab' data-toggle='tab'>Product Description</a></li></ul><div class='tab-content'><div role='tabpanel' class='tab-pane active' id='home'><p>" +dtdescription.Rows[i]["shortdesc"]+"</p></div></div></div>");



            }

        }
        prodescrip.Text = strprodescription.ToString();
    }



}