using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Web.Script.Services;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Script.Serialization;

public partial class UserControls_ComboFilter : System.Web.UI.UserControl
{
    DataUtility objDUT = new DataUtility();
    DataTable dt = new DataTable();

    string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRootProduct"];


    DataRow dr;
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!IsPostBack)
        {
            filterfill();


            combonamefill();

            combomrpfill();

          
            brandfill();

            create();

            colorfill();

        }
    }

    public void filterfill()
    {

        ViewState["category"] = Page.RouteData.Values["catid"] == null ? "All locales" : Page.RouteData.Values["catid"].ToString();

        ViewState["catname"] = Page.RouteData.Values["catname"] == null ? "All locales" : Page.RouteData.Values["catname"].ToString();

        ViewState["catname"] = ViewState["catname"].ToString().Replace("-", " ");

        ViewState["catchild"] = Page.RouteData.Values["subcatid"] == null ? "All locales" : Page.RouteData.Values["subcatid"].ToString();

        ViewState["subcatname"] = Page.RouteData.Values["subcatname"] == null ? "All locales" : Page.RouteData.Values["subcatname"].ToString();

        ViewState["subcatname"] = ViewState["subcatname"].ToString().Replace("-", " ");

        ViewState["subcatchildname"] = Page.RouteData.Values["subcatchildname"] == null ? "All locales" : Page.RouteData.Values["subcatchildname"].ToString();

        ViewState["subcatchildname"] = ViewState["subcatchildname"].ToString().Replace("-", " ");

        ViewState["grandchild"] = Page.RouteData.Values["subcatchildid"] == null ? "All locales" : Page.RouteData.Values["subcatchildid"].ToString();

        ViewState["color"] = Page.RouteData.Values["colorname"] == null ? "All locales" : Page.RouteData.Values["colorname"].ToString();

        ViewState["brand"] = Page.RouteData.Values["brandname"] == null ? "All locales" : Page.RouteData.Values["brandname"].ToString();


        categoryfill();

        brandfill();

        //if (ViewState["grandchild"].ToString()!="All locales"&& ViewState["color"].ToString() == "All locales" && ViewState["brand"].ToString() == "All locales")
        //{

        //    categoryfill();
        //}

        //if (ViewState["grandchild"].ToString() != "All locales" && ViewState["brand"].ToString() != "All locales" && ViewState["color"].ToString() == "All locales")
        //{

        //    categoryfill();

        //    brandfill();


        //}




    }

    public void categoryfill()
    {
    }

    public void combonamefill()
    {

        string query="select coid,name,url='"+webRoot+"'+'ComboProduct'+'/'+replace(replace(name,' ','-'),'+','-')+'@'+cast(coid as varchar(50)) from Combo_master where isactive=1 and isdeleted=0  order by name asc";

        DataSet ds=objDUT.GetDataSet(query);

        combonamerepeater.DataSource = ds;
        combonamerepeater.DataBind();

       
    }

    public void combomrpfill()
    {

        string query="select coid,name,cast(mrp as decimal(18,2)) as mrp from Combo_master where isactive=1 and isdeleted=0  order by name asc";

        DataSet ds=objDUT.GetDataSet(query);

        combomrprepeater.DataSource = ds;
        combomrprepeater.DataBind();


    }


    //public void categoryfill()
    //{


    //   

    //    dl.tablename = "MenueParent";

    //      DataSet ds=objDUT.GetDataSet(query);

    //    ds = dl.SelectCode();

    //   categoryrepeater.DataSource = ds;
    //   categoryrepeater.DataBind();

    //    //DataSet dspbrand1 = new DataSet();
    //    //SqlDataAdapter dapbrand1 = new SqlDataAdapter();
    //    //con.Open();
    //    ////da = new SqlDataAdapter("SELECT  top 48 id, Pfor, Image1, Pcotegry, Pricing, pbrand, NewPrice, Off1, Pcolor, Pmaterial  FROM productPostingTable ORDER BY id desc", con);
    //    //dapbrand1 = new SqlDataAdapter("select * from MenueParent", con);
    //    //dapbrand1.Fill(dspbrand1);
    //    //categorydatalist.DataSource = dspbrand1;
    //    //categorydatalist.DataBind();

    //    //// childcategory();
    //    //con.Close();
    //}

    //public void childcategory()
    //{
    //    for (int i = 0; i <categoryrepeater.Items.Count; i++)
    //    {
    //        // string subcatid = menuds11.Tables[0].Rows[i]["subcategory"].ToString();
    //        //  Button but =categoryrepeater.Items[i].FindControl("productforbut") as Button;


    //        Repeater lbl1 =categoryrepeater.Items[i].FindControl("categoryrepeater") as Repeater;



    //        //  cmd.CommandText = "Select * from adminsubcatcontent where subcatid  ='1' ";



    //        con.Open();
    //        DataTable dt = new DataTable();
    //        SqlDataAdapter ad = new SqlDataAdapter("Select distinct * from menuechild where parentid='" + ViewState["catfor"] + "'", con);
    //        ad.Fill(dt);

    //        con.Close();
    //        lbl1.DataSource = dt;
    //        lbl1.DataBind();



    //    }


    //}


    //public void subcatfill()
    //{
    //    foreach (RepeaterItem dli incategoryrepeater.Items)
    //    {

    //       Label plbl = dli.FindControl("pchcklbl") as Label;

    //        ViewState["catfor"] = plbl.Text.ToString();

    //       Repeater rpt = dli.FindControl("categoryrepeater") as Repeater;

    //        // childcategory();

    //        con.Open();
    //        DataTable dt = new DataTable();


    //        // SqlDataAdapter ad = new SqlDataAdapter("Select distinct Pcotegry from productPostingTable where Pfor='" + ViewState["catfor"] + "'", con);

    //        SqlDataAdapter ad = new SqlDataAdapter("Select  * from menuechild  where parentid='" + ViewState["catfor"] + "'", con);
    //        ad.Fill(dt);

    //        con.Close();

    //        rpt.DataSource = dt;
    //        rpt.DataBind();
    //    }
    //}





    protected void categoryrepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        Repeater subcatrpt, subcatchildrpt;

        foreach(RepeaterItem dli in categoryrepeater.Items)
        {
            subcatrpt = dli.FindControl("categoryrepeater") as Repeater;

            foreach(RepeaterItem subcatrepetaer in subcatrpt.Items)
            {
                subcatchildrpt = subcatrepetaer.FindControl("subcatrepeater") as Repeater;


                subcatchildrpt.Visible = false;

            }



        }


        if(e.CommandName.Equals("show"))
        {

            Repeater rpt2 = e.Item.FindControl("subcatrepeater") as Repeater;


            if(rpt2.Visible == false)
            {
                rpt2.Visible = true;
            }
            else if(rpt2.Visible == true)
            {
                rpt2.Visible = false;
            }

            ViewState["childid"] = e.CommandArgument.ToString();

            ViewState["subcatname"] = ((Button)e.CommandSource).Text.ToString();

            ViewState["subcatname"] = (ViewState["subcatname"].ToString().Replace(" ", "-")).Trim();

            string query="";

            DataSet ds=objDUT.GetDataSet(query);


            rpt2.DataSource = ds;
            rpt2.DataBind();


        }


    }

    protected void subcatrepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if(e.CommandName.Equals("search"))
        {


            string cat = ViewState["catfor"].ToString();

            string catchild = e.CommandArgument.ToString();


            ViewState["category"] = ViewState["catfor"].ToString();

            ViewState["catchild"] = ViewState["childid"].ToString();

            ViewState["grandchild"] = e.CommandArgument.ToString();

            ViewState["subcatchildname"] = ((Button)e.CommandSource).Text.ToString();

            ViewState["subcatchildname"] = (ViewState["subcatchildname"].ToString().Replace(" ", "-")).Trim();

            //ViewState["color"] = Request.QueryString["color"];

            //ViewState["brand"] = Request.QueryString["brand"];


            ViewState["brand"] = Page.RouteData.Values["brandname"] == null ? "All locales" : Page.RouteData.Values["brandname"].ToString();

            ViewState["color"] = Page.RouteData.Values["colorname"] == null ? "All locales" : Page.RouteData.Values["colorname"].ToString();


            if(ViewState["color"] != "All locales" && ViewState["brand"] == "All locales")
            {

                Response.RedirectToRoute("categorywithsubcatandchildandcolor", new { catname = ViewState["catname"], catid = ViewState["category"], subcatname = ViewState["subcatname"], subcatid = ViewState["catchild"], subcatchildname = ViewState["subcatchildname"], subcatchildid = ViewState["grandchild"], colorname = ViewState["color"] });

                //Response.Redirect("AllProduct.aspx?category=" + ViewState["category"] + "&&catchild=" + ViewState["catchild"] + "&&grandchild=" + ViewState["grandchild"] + "&&color=" + ViewState["color"] + "");

            }

            else if(ViewState["brand"] != "All locales" && ViewState["color"] == "All locales")
            {
                Response.RedirectToRoute("categorywithsubcatandchildandbrand", new { catname = ViewState["catname"], catid = ViewState["category"], subcatname = ViewState["subcatname"], subcatid = ViewState["catchild"], subcatchildname = ViewState["subcatchildname"], subcatchildid = ViewState["grandchild"], brandname = ViewState["brand"] });

                // Response.Redirect("AllProduct.aspx?category=" + ViewState["category"] + "&&catchild=" + ViewState["catchild"] + "&&grandchild=" + ViewState["grandchild"] + "&&brand=" + ViewState["brand"] + "");
            }

            else if(ViewState["color"] != "All locales" && ViewState["brand"] != "All locales")
            {

                Response.RedirectToRoute("categorywithsubcatandchildandbrandandcolor", new { catname = ViewState["catname"], catid = ViewState["category"], subcatname = ViewState["subcatname"], subcatid = ViewState["catchild"], subcatchildname = ViewState["subcatchildname"], subcatchildid = ViewState["grandchild"], brandname = ViewState["brand"], colorname = ViewState["color"] });

                //Response.Redirect("AllProduct.aspx?category=" + ViewState["category"] + "&&catchild=" + ViewState["catchild"] + "&&grandchild=" + ViewState["grandchild"] + "&&brand=" + ViewState["brand"] + "&&color=" + ViewState["color"] + "");
            }

            else
            {

                Response.RedirectToRoute("categorywithsubcatandchild", new { catname = ViewState["catname"], catid = ViewState["category"], subcatname = ViewState["subcatname"], subcatid = ViewState["catchild"], subcatchildname = ViewState["subcatchildname"], subcatchildid = ViewState["grandchild"] });

                // Response.Redirect("AllProduct.aspx?category=" + ViewState["category"] + "&&catchild=" + ViewState["catchild"] + "&&grandchild=" + ViewState["grandchild"] + "");

            }


        }

    }

    public void brandfill()
    {
        string[] abc = { "Red", "Black" };

        string query="select bm.brandname,bm.brandid,pm.brandid from product_master as pm,brand_master as bm where bm.brandid=pm.brandid and bm.active=1 group by bm.brandname, bm.brandid,pm.brandid   order by bm.brandname ";

        DataSet ds=objDUT.GetDataSet(query);


        brandrepeater.DataSource =ds;

        brandrepeater.DataBind();

        for(int b = 0; b < brandrepeater.Items.Count; b++)
        {

            Label brandbutid = brandrepeater.Items[b].FindControl("brandbutid") as Label;


            if(brandbutid.Text.ToString() == ViewState["brand"].ToString())
            {

                Panel i2 = brandrepeater.Items[b].FindControl("i2") as Panel;
                i2.BackColor = System.Drawing.ColorTranslator.FromHtml("#2da5da");
                i2.BorderColor = System.Drawing.ColorTranslator.FromHtml("#e5e5e5");

            }


        }

    }


    public void create()
    {
        dt.Columns.Add("color", typeof(string));

        ViewState["generaltable2"] = dt;
    }

    protected void Addnewrow2()
    {
        dt = (DataTable)ViewState["generaltable2"];


        string[] abc = { "Red", "Green", "Maroon", "Yellow", "Brown", "whitesmoke", "Gray", "SkyBlue", "Aquamarine", "bisque", "darkmagenta", "Silver", "chartreuse", "Pink", "Black", "Gold", "Blue", "darkorange" };


        string[] newabc = abc;

        for(int i = 0; i < newabc.Length; i++)
        {
            dr = dt.NewRow();

            dr["color"] = newabc[i].ToString();

            // dr["color"] = "Black";

            dt.Rows.Add(dr);
        }



        colorrepeater.DataSource = dt;
        colorrepeater.DataBind();




    }

    public void colorfill()
    {
        string[] abc = { "a", "b", "v", "f" };

        Addnewrow2();

        //Datalayer dl = new Datalayer();

        // colorrepeater.DataSource = dl.getproductcolor();
        //colorrepeater.DataBind();
    }


    protected void brandrepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        string brand = e.CommandArgument.ToString();

        ViewState["brand"] = e.CommandArgument.ToString();

        ViewState["brand"] = (ViewState["brand"].ToString().Replace(" ", "-")).Trim();

        //ViewState["category"] = Request.QueryString["category"];

        //ViewState["catchild"] = Request.QueryString["catchild"];

        //ViewState["grandchild"] = Request.QueryString["grandchild"];

        //ViewState["color"] = Request.QueryString["color"];


        ViewState["category"] = Page.RouteData.Values["catid"] == null ? "All locales" : Page.RouteData.Values["catid"].ToString();

        ViewState["catname"] = Page.RouteData.Values["catname"] == null ? "All locales" : Page.RouteData.Values["catname"].ToString();

        ViewState["catchild"] = Page.RouteData.Values["subcatid"] == null ? "All locales" : Page.RouteData.Values["subcatid"].ToString();

        ViewState["subcatname"] = Page.RouteData.Values["subcatname"] == null ? "All locales" : Page.RouteData.Values["subcatname"].ToString();

        ViewState["subcatchildname"] = Page.RouteData.Values["subcatchildname"] == null ? "All locales" : Page.RouteData.Values["subcatchildname"].ToString();

        ViewState["grandchild"] = Page.RouteData.Values["subcatchildid"] == null ? "All locales" : Page.RouteData.Values["subcatchildid"].ToString();

        ViewState["color"] = Page.RouteData.Values["colorname"] == null ? "All locales" : Page.RouteData.Values["colorname"].ToString();



        if(ViewState["grandchild"] != "All locales" && ViewState["color"] == "All locales")
        {

            string vab = ViewState["grandchild"].ToString();

            string csc = ViewState["brand"].ToString();

            Response.RedirectToRoute("categorywithsubcatandchildandbrand", new { catname = ViewState["catname"], catid = ViewState["category"], subcatname = ViewState["subcatname"], subcatid = ViewState["catchild"], subcatchildname = ViewState["subcatchildname"], subcatchildid = ViewState["grandchild"], brandname = ViewState["brand"] });

            // Response.Redirect("AllProduct.aspx?category=" + ViewState["category"] + "&&catchild=" + ViewState["catchild"] + "&&grandchild=" + ViewState["grandchild"] + "&&brand=" + ViewState["brand"] + "");
        }

        else if(ViewState["grandchild"] != "All locales" && ViewState["color"] != "All locales")
        {
            Response.RedirectToRoute("categorywithsubcatandchildandbrandandcolor", new { catname = ViewState["catname"], catid = ViewState["category"], subcatname = ViewState["subcatname"], subcatid = ViewState["catchild"], subcatchildname = ViewState["subcatchildname"], subcatchildid = ViewState["grandchild"], brandname = ViewState["brand"], colorname = ViewState["color"] });

            // Response.Redirect("AllProduct.aspx?category=" + ViewState["category"] + "&&catchild=" + ViewState["catchild"] + "&&grandchild=" + ViewState["grandchild"] + "&&brand=" + ViewState["brand"] + "&&color=" + ViewState["color"] + "");
        }

        else if(ViewState["category"] == "All locales" && ViewState["grandchild"] == "All locales" && ViewState["color"] != "All locales")
        {

            Response.RedirectToRoute("brandandcolor", new { brandname = ViewState["brand"], colorname = ViewState["color"] });

            // Response.Redirect("AllProduct.aspx?brand=" + ViewState["brand"] + "&&color=" + ViewState["color"] + "");
        }

        else if(ViewState["category"] != "All locales" && ViewState["color"].ToString() == "All locales" && ViewState["grandchild"] == "All locales")
        {

            Response.RedirectToRoute("categorywithbrand", new { catname = ViewState["catname"], catid = ViewState["category"], brandname = ViewState["brand"] });

            // Response.Redirect("AllProduct.aspx?brand=" + ViewState["brand"] + "&&color=" + ViewState["color"] + "");
        }


        else if(ViewState["category"] != "All locales" && ViewState["grandchild"] == "All locales" && ViewState["color"] != "All locales")
        {

            Response.RedirectToRoute("categorywithbrandandcolor", new { catname = ViewState["catname"], catid = ViewState["category"], brandname = ViewState["brand"], colorname = ViewState["color"] });

            // Response.Redirect("AllProduct.aspx?brand=" + ViewState["brand"] + "&&color=" + ViewState["color"] + "");
        }


        else
        {

            Response.RedirectToRoute("brand", new { brandname = ViewState["brand"] });

            //Response.Redirect("AllProduct.aspx?brand=" + ViewState["brand"] + "");
        }



    }


    protected void colorrepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

        string color = e.CommandArgument.ToString();

        ViewState["color"] = e.CommandArgument.ToString();

        ViewState["color"] = (ViewState["color"].ToString().Replace(" ", "-")).Trim();

        //ViewState["category"] = Request.QueryString["category"];

        //ViewState["catchild"] = Request.QueryString["catchild"];

        //ViewState["grandchild"] = Request.QueryString["grandchild"];

        //ViewState["brand"] = Request.QueryString["brand"];

        ViewState["category"] = Page.RouteData.Values["catid"] == null ? "All locales" : Page.RouteData.Values["catid"].ToString();

        ViewState["catname"] = Page.RouteData.Values["catname"] == null ? "All locales" : Page.RouteData.Values["catname"].ToString();

        ViewState["catchild"] = Page.RouteData.Values["subcatid"] == null ? "All locales" : Page.RouteData.Values["subcatid"].ToString();

        ViewState["subcatname"] = Page.RouteData.Values["subcatname"] == null ? "All locales" : Page.RouteData.Values["subcatname"].ToString();

        ViewState["subcatchildname"] = Page.RouteData.Values["subcatchildname"] == null ? "All locales" : Page.RouteData.Values["subcatchildname"].ToString();

        ViewState["grandchild"] = Page.RouteData.Values["subcatchildid"] == null ? "All locales" : Page.RouteData.Values["subcatchildid"].ToString();

        ViewState["brand"] = Page.RouteData.Values["brandname"] == null ? "All locales" : Page.RouteData.Values["brandname"].ToString();

        if(ViewState["grandchild"] != "All locales" && ViewState["brand"] == "All locales")
        {

            Response.RedirectToRoute("categorywithsubcatandchildandcolor", new { catname = ViewState["catname"], catid = ViewState["category"], subcatname = ViewState["subcatname"], subcatid = ViewState["catchild"], subcatchildname = ViewState["subcatchildname"], subcatchildid = ViewState["grandchild"], colorname = ViewState["color"] });

            // Response.Redirect("AllProduct.aspx?category=" + ViewState["category"] + "&&catchild=" + ViewState["catchild"] + "&&grandchild=" + ViewState["grandchild"] + "&&color=" + ViewState["color"] + "");
        }

        else if(ViewState["grandchild"] != "All locales" && ViewState["brand"] != "All locales")
        {
            Response.RedirectToRoute("categorywithsubcatandchildandbrandandcolor", new { catname = ViewState["catname"], catid = ViewState["category"], subcatname = ViewState["subcatname"], subcatid = ViewState["catchild"], subcatchildname = ViewState["subcatchildname"], subcatchildid = ViewState["grandchild"], brandname = ViewState["brand"], colorname = ViewState["color"] });

            // Response.Redirect("AllProduct.aspx?category=" + ViewState["category"] + "&&catchild=" + ViewState["catchild"] + "&&grandchild=" + ViewState["grandchild"] + "&&brand=" + ViewState["brand"] + "&&color=" + ViewState["color"] + "");
        }

        else if(ViewState["category"] == "All locales" &&  ViewState["grandchild"] == "All locales" && ViewState["brand"] != "All locales")
        {

            Response.RedirectToRoute("brandandcolor", new { brandname = ViewState["brand"], colorname = ViewState["color"] });

            //  Response.Redirect("AllProduct.aspx?brand=" + ViewState["brand"] + "&&color=" + ViewState["color"] + "");
        }

        else if(ViewState["category"] != "All locales" && ViewState["grandchild"] == "All locales" && ViewState["brand"] == "All locales")
        {

            Response.RedirectToRoute("categorywithcolor", new { catname = ViewState["catname"], catid = ViewState["category"], colorname = ViewState["color"] });

            // Response.Redirect("AllProduct.aspx?brand=" + ViewState["brand"] + "&&color=" + ViewState["color"] + "");
        }


        else if(ViewState["category"] != "All locales" && ViewState["grandchild"] == "All locales" && ViewState["brand"] != "All locales")
        {

            Response.RedirectToRoute("categorywithbrandandcolor", new { catname = ViewState["catname"], catid = ViewState["category"], brandname = ViewState["brand"], colorname = ViewState["color"] });

            // Response.Redirect("AllProduct.aspx?brand=" + ViewState["brand"] + "&&color=" + ViewState["color"] + "");
        }

        else
        {
            Response.RedirectToRoute("color", new { colorname = ViewState["color"] });

            // Response.Redirect("AllProduct.aspx?color=" + color + "");
        }
    }

    protected void findbrandbut_Click(object sender, EventArgs e)
    {

    }
    protected void findcolorbut_Click(object sender, EventArgs e)
    {

    }
}