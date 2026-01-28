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

public partial class UserControl_SideFilter : System.Web.UI.UserControl
{
    DataUtility objDUT = new DataUtility();



    string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRootProduct"];
    DataTable dt = new DataTable();

    DataRow dr;
    string query="";
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!IsPostBack)
        {
            filterfill();


         //   categoryfill();

            brandfill();

            create();

            colorfill();

        }
    }

    public void filterfill()
    {

        ViewState["primid"] = Page.RouteData.Values["primid"] == null ? "All locales" : Page.RouteData.Values["primid"].ToString();

        ViewState["primname"] = Page.RouteData.Values["primname"] == null ? "All locales" : Page.RouteData.Values["primname"].ToString();

        ViewState["Attid"] = Page.RouteData.Values["Attid"] == null ? "All locales" : Page.RouteData.Values["Attid"].ToString();
        ViewState["Attname"] = Page.RouteData.Values["Attname"] == null ? "All locales" : Page.RouteData.Values["Attname"].ToString();

        ViewState["subcatid"] = Page.RouteData.Values["subcatid"] == null ? "All locales" : Page.RouteData.Values["subcatid"].ToString();

        ViewState["subcatname"] = Page.RouteData.Values["subcatname"] == null ? "All locales" : Page.RouteData.Values["subcatname"].ToString();

        ViewState["brand"] = Page.RouteData.Values["brandname"] == null ? "All locales" : Page.RouteData.Values["brandname"].ToString();

        ViewState["color"] = Page.RouteData.Values["colorname"] == null ? "All locales" : Page.RouteData.Values["colorname"].ToString();



        if(ViewState["primid"].ToString() == "All locales" && ViewState["subcatid"] == "All locales" && ViewState["Attid"] == "All locales" && ViewState["brand"] == "All locales" && ViewState["color"] == "All locales")
        {

        }

        else if(ViewState["primid"].ToString() != "All locales" && ViewState["subcatid"] == "All locales" && ViewState["Attid"] == "All locales" && ViewState["brand"] == "All locales" && ViewState["color"] == "All locales")
        {
            string[] primarray=(ViewState["primid"].ToString().Split('@'));

            if(primarray.Length>1)
            {

                ViewState["primid"]=Convert.ToInt64(primarray[1].ToString());

                ViewState["primname"]=primarray[0].ToString();
            }

            else
            {
                ViewState["primid"]=ViewState["primid"].ToString();
            }


            string catid = ViewState["primid"].ToString();

            categoryfill(catid);

           


        }

         else if(ViewState["primid"] != "All locales" && ViewState["subcatid"] != "All locales" && ViewState["Attid"] != "All locales" && ViewState["color"] == "All locales" && ViewState["brand"] == "All locales")
            {
                string[] primarray=(ViewState["primid"].ToString().Split('@'));

                ViewState["primid"]=Convert.ToInt64(primarray[1].ToString());

                ViewState["primname"]=primarray[0].ToString();

                string[] grouparray=(ViewState["Attid"].ToString().Split('@'));

                ViewState["Attid"]=Convert.ToInt64(grouparray[1].ToString());

                ViewState["Attname"]=grouparray[0].ToString();


                string[] subarray=(ViewState["subcatid"].ToString().Split('@'));

                ViewState["subcatid"]=Convert.ToInt64(subarray[1].ToString());

                ViewState["subcatname"]=subarray[0].ToString();

                string catid = ViewState["primid"].ToString();

                categoryfill(catid);

             



            }

            else if(ViewState["color"] != "All locales" && ViewState["primid"] == "All locales" && ViewState["subcatid"] == "All locales" && ViewState["Attid"] == "All locales" && ViewState["brand"] == "All locales")
            {

                

            }


            else if(ViewState["color"] != "All locales" && ViewState["primid"] != "All locales" && ViewState["subcatid"] == "All locales" && ViewState["Attid"] == "All locales" && ViewState["brand"] == "All locales")
            {

                

            }

            else if(ViewState["color"] != "All locales" && ViewState["primid"] != "All locales" && ViewState["subcatid"] != "All locales" && ViewState["Attid"] != "All locales" && ViewState["brand"] == "All locales")
            {
               
            }

            else if(ViewState["brand"] != "All locales" && ViewState["primid"] == "All locales" && ViewState["subcatid"] == "All locales" && ViewState["Attid"] == "All locales" && ViewState["color"] == "All locales")
            {

                

            }

            else if(ViewState["brand"] != "All locales" && ViewState["primid"] != "All locales" && ViewState["subcatid"] == "All locales" && ViewState["Attid"] == "All locales" && ViewState["color"] == "All locales")
            {


            }

            else if(ViewState["brand"] != "All locales" && ViewState["color"] != "All locales" && ViewState["primid"] == "All locales" && ViewState["subcatid"] == "All locales" && ViewState["Attid"] == "All locales")
            {

               

            }

            else if(ViewState["brand"] != "All locales" && ViewState["color"] != "All locales" && ViewState["primid"] != "All locales" && ViewState["subcatid"] == "All locales" && ViewState["Attid"] == "All locales")
            {

              

            }





            else if(ViewState["brand"] != "All locales" && ViewState["primid"] != "All locales" && ViewState["subcatid"] != "All locales" && ViewState["Attid"] != "All locales" && ViewState["color"] == "All locales")
            {

               
            }

            else if(ViewState["brand"] != "All locales" && ViewState["primid"] != "All locales" && ViewState["subcatid"] != "All locales" && ViewState["Attid"] != "All locales" && ViewState["color"] != "All locales")
            {

                

            }

        else
        {
            
        }


    }

    

    public void categoryfill(string catid)
    {
        int primaryid=Convert.ToInt32(catid);

        string primaryname=ViewState["primname"].ToString();

        primaryname=primaryname.Replace('&','-');
        primaryname=primaryname.Replace('/', '-');
        primaryname=primaryname.Replace('+', '-');
        primaryname=primaryname.Replace(' ', '-');

        string query3=@"select gam.attName as groupname,gam.attid as groupid,subcategory=case when c.parentid!=0 then c.categoryname end,subcategoryid=case when c.parentid!=0 then c.categoryid end,categoryid=case when c.parentid !=0 and c.categoryid!=0 then c.parentid end  from Category_attribute as ca ,category as c,attribute_master as gam where ca.attid=gam.attid and ca.categoryid=c.categoryid ";

        DataTable dtall=objDUT.GetDataTable(query3);


        DataRow[] drmain=dtall.Select("categoryid='"+primaryid+"'");

        DataTable dtmain=new DataTable();

        if(drmain.Length>0)
        {
            dtmain=drmain.CopyToDataTable();

            DataTable dt=dtmain.AsEnumerable().GroupBy(r => r.Field<string>("groupname")).Select(g => g.First()).CopyToDataTable();

            if(dt.Rows.Count>0)
            {
                grouprepeater.DataSource=dt;
                grouprepeater.DataBind();

                for(int sc=0; sc<dt.Rows.Count; sc++)
                {
                    Repeater subcatrepeater=grouprepeater.Items[sc].FindControl("subcatrepeater") as Repeater;

                    //string SUbquery="select CAtegoryName,CategoryID from category where active=1  and parentid="+dt.Rows[sc]["categoryID"].ToString()+" ";
                    //DataTable dtv=objDUT.GetDataTable(SUbquery);

                    string groupid=dt.Rows[sc]["groupid"].ToString();

                    string groupname=dt.Rows[sc]["groupname"].ToString();

                    groupname=groupname.Replace('&', '-');
                    groupname=groupname.Replace('/', '-');
                    groupname=groupname.Replace('+', '-');

                    groupname=groupname.Replace(' ', '-');
                    //  DataRow[] drsubcat=dtall.Select("categoryid='"+primaryid+"' and groupid='"+mcid+"'");

                    string query4=@"select gam.attName as groupname,gam.attid as groupid,subcategory=case when c.parentid!=0 then c.categoryname end,subcategoryid=case when c.parentid!=0 then c.categoryid end,categoryid=case when c.parentid !=0 and c.categoryid!=0 then c.parentid end,url='"+webRoot+"'+'AllProduct/'+'"+primaryname.ToString()+'@'+primaryid.ToString()+"'+'/'+'"+groupname+"'+'@'+'"+groupid+"'+'/'+(case when c.categoryid !=0 then c.categoryname end)+'@'+cast(case when c.categoryid !=0 and c.categoryid!=0 then c.categoryid end as varchar(20) )  from Category_attribute as ca ,category as c,attribute_master as gam where ca.attid=gam.attid and ca.categoryid=c.categoryid";

                    DataTable dtall2=objDUT.GetDataTable(query4);

                    DataRow[] drsubcat=dtall2.Select("groupid='"+groupid+"'and categoryid='"+primaryid+"' ");

                    DataTable dtsubcat2=drsubcat.CopyToDataTable();

                    DataTable subcat=dtsubcat2.AsEnumerable().GroupBy(r => r.Field<string>("subcategory")).Select(g => g.First()).CopyToDataTable();



                    if(subcat.Rows.Count>0)
                    {
                        subcatrepeater.DataSource=subcat;
                        subcatrepeater.DataBind();
                    }
                    else
                    {
                    }
                }
            }
        }

        else
        {
            DataRow[] drmain2=dtall.Select("categoryid='"+primaryid+"'");

            if(drmain2.Length>0)
            {

                dtmain=drmain2.CopyToDataTable();

                DataTable dt=dtmain.AsEnumerable().GroupBy(r => r.Field<string>("groupname")).Select(g => g.First()).CopyToDataTable();

                if(dt.Rows.Count>0)
                {
                    grouprepeater.DataSource=dt;
                    grouprepeater.DataBind();

                    for(int sc=0; sc<dt.Rows.Count; sc++)
                    {

                        Repeater subcatrepeater=grouprepeater.Items[sc].FindControl("subcatrepeater") as Repeater;

                        string groupid=dt.Rows[sc]["groupid"].ToString();

                        string groupname=dt.Rows[sc]["groupname"].ToString();

                        //  DataRow[] drsubcat=dtall.Select("categoryid='"+primaryid+"' and groupid='"+mcid+"'");

                        string query4=@"select gam.attName as groupname,gam.attid as groupid,subcategory=case when c.parentid!=0 then c.categoryname end,subcategoryid=case when c.parentid!=0 then c.categoryid end,categoryid=case when c.parentid !=0 and c.categoryid!=0 then c.parentid end,url='"+webRoot+"'+'AllProduct/'+'"+primaryname.ToString()+'@'+primaryid.ToString()+"'+'/'+'"+groupname+"'+'@'+'"+groupid+"'+'/'+(case when c.categoryid !=0 then c.categoryname end)+'@'+cast(case when c.categoryid !=0 and c.categoryid!=0 then c.categoryid end as varchar(20) )  from Category_attribute as ca ,category as c,attribute_master as gam where ca.attid=gam.attid and ca.categoryid=c.categoryid";

                        DataTable dtall2=objDUT.GetDataTable(query4);

                        DataRow[] drsubcat=dtall2.Select("groupid='"+groupid+"'and categoryid='"+primaryid+"' ");

                        DataTable dtsubcat2=drsubcat.CopyToDataTable();

                        DataTable subcat=dtsubcat2.AsEnumerable().GroupBy(r => r.Field<string>("subcategory")).Select(g => g.First()).CopyToDataTable();



                        if(subcat.Rows.Count>0)
                        {
                            subcatrepeater.DataSource=subcat;
                            subcatrepeater.DataBind();
                        }
                        else
                        {
                        }
                    }
                }
            }
        }

    }


    public void categoryfill()
    {

        string query="select categoryid,categoryname,parentid from Category where active=1 and parentID=0 and  inNavigation=1 order by categoryname asc";

        DataSet ds=objDUT.GetDataSet(query);

        grouprepeater.DataSource = ds;
        grouprepeater.DataBind();

        for(int p = 0; p <grouprepeater.Items.Count; p++)
        {
            string categoryid=ds.Tables[0].Rows[p]["categoryid"].ToString();

            Repeater subcatrepeater =grouprepeater.Items[p].FindControl("subcatrepeater") as Repeater;

            string query2="select categoryid,categoryname,parentid from Category where active=1  and parentid='"+categoryid+"' order by categoryname asc";

            DataSet ds2=objDUT.GetDataSet(query2);

            subcatrepeater.DataSource = ds2;
            subcatrepeater.DataBind();


        }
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

        foreach(RepeaterItem dli in grouprepeater.Items)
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