using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class UserControl_Productsection2 : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!IsPostBack)
        {
            fillproductsectionslider();
            
        }
    }

    public void fillproductsectionslider()
    {
        string[] abc= { "Feature Products", "Latest Products" };

        productsectionrepeater.DataSource=abc;
        productsectionrepeater.DataBind();

        string[] slider= { "~/kavirrretailcssandjs/themes/images/ladies/1.jpg", "~/kavirrretailcssandjs/themes/images/ladies/2.jpg", "~/kavirrretailcssandjs/themes/images/ladies/3.jpg", "~/kavirrretailcssandjs/themes/images/ladies/4.jpg" };

        string[] slider2= { "~/kavirrretailcssandjs/themes/images/ladies/5.jpg", "~/kavirrretailcssandjs/themes/images/ladies/6.jpg", "~/kavirrretailcssandjs/themes/images/ladies/7.jpg", "~/kavirrretailcssandjs/themes/images/ladies/8.jpg" };

        for(int i= 0; i<productsectionrepeater.Items.Count; i++)
        {
            Repeater productsectionimagerepeater =productsectionrepeater.Items[i].FindControl("productsectionimagerepeater") as Repeater;

            productsectionimagerepeater.DataSource=slider;
            productsectionimagerepeater.DataBind();

            Repeater productsectionitemrepeater =productsectionrepeater.Items[i].FindControl("productsectionitemrepeater") as Repeater;

            string[] itemrepeaterrepeatvalue= { "1", "1", "1", "1", "1"};

            productsectionitemrepeater.DataSource=itemrepeaterrepeatvalue;
            productsectionitemrepeater.DataBind();

            for(int j= 0; j<productsectionitemrepeater.Items.Count; j++)
            {
                Repeater productsectionimagerepeater3 =productsectionitemrepeater.Items[j].FindControl("productsectionitemimagerepeater") as Repeater;

                productsectionimagerepeater3.DataSource=slider2;
                productsectionimagerepeater3.DataBind();


            }
        }

    }
}