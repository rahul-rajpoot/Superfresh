using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class UserControl_HeaderMenu : System.Web.UI.UserControl
{

    DataUtility objdt=new DataUtility();

    string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRootProduct"];
     
    protected void Page_Load(object sender, EventArgs e)
    {
        //if(!IsPostBack)
        //{
            fillmenu();

            fillmoremenu();
       // }

    }

    public void fillmenu()
    {

        string catquery="select  top 4 categoryid,categoryname,url='"+webRoot+"'+'AllProduct/'+replace(replace(replace(categoryname,'#','-'),'&','-'),' ','-')+'@'+cast(categoryid as varchar(20)) from category where parentid=0  and categoryid!=0 and iNnavigation=1 and onhome=1 and displayorderonhome in(1,2,3,4) order by displayorderonhome ";
        DataTable dtprimary = objdt.GetDataTable(catquery);

        catrepeater.DataSource=dtprimary;
        catrepeater.DataBind();

        for(int c=0; c<dtprimary.Rows.Count; c++)
        {
            Repeater subcatrepeater=catrepeater.Items[c].FindControl("subcatrepeater") as Repeater;

            //string query="select CAtegoryName,CategoryID from category where active=1 and inNavigation=1 and parentid=0  ";

            //DataTable dt=objdt.GetDataTable(query);

            string primaryids=dtprimary.Rows[c]["categoryid"].ToString();

            string primaryname=dtprimary.Rows[c]["categoryname"].ToString();

            primaryname=primaryname.Replace('/','-');

            primaryname=primaryname.Replace('&', '-');

            primaryname=primaryname.Replace('#', '-');

            primaryname=primaryname.Replace(' ', '-');

            int primaryid=Convert.ToInt32(primaryids);

            string query3=@"select gam.attName as groupname,gam.attid as groupid,subcategory=case when c.parentid!=0 then c.categoryname end,subcategoryid=case when c.parentid!=0 then c.categoryid end,categoryid=case when c.parentid !=0 and c.categoryid!=0 then c.parentid end  from Category_attribute as ca ,category as c,attribute_master as gam where ca.attid=gam.attid and ca.categoryid=c.categoryid ";

            DataTable dtall=objdt.GetDataTable(query3);


            DataRow[] drmain=dtall.Select("categoryid='"+primaryid+"'");

            DataTable dtmain=new DataTable();

            if(drmain.Length>0)
            {               
                dtmain=drmain.CopyToDataTable();

                DataTable dt=dtmain.AsEnumerable().GroupBy(r => r.Field<string>("groupname")).Select(g => g.First()).CopyToDataTable();

                if(dt.Rows.Count>0)
                {
                    subcatrepeater.DataSource=dt;
                    subcatrepeater.DataBind();

                    for(int sc=0; sc<dt.Rows.Count; sc++)
                    {
                        Repeater subcatchildrepeater=subcatrepeater.Items[sc].FindControl("subcatchildrepeater") as Repeater;

                        //string SUbquery="select CAtegoryName,CategoryID from category where active=1  and parentid="+dt.Rows[sc]["categoryID"].ToString()+" ";
                        //DataTable dtv=objdt.GetDataTable(SUbquery);

                        string groupid=dt.Rows[sc]["groupid"].ToString();

                        string groupname=dt.Rows[sc]["groupname"].ToString();

                        groupname=groupname.Replace('/', '-');

                        groupname=groupname.Replace('&', '-');

                        groupname=groupname.Replace('#', '-');

                        groupname=groupname.Replace(' ', '-');

                        //  DataRow[] drsubcat=dtall.Select("categoryid='"+primaryid+"' and groupid='"+mcid+"'");

                        string query4=@"select gam.attName as groupname,gam.attid as groupid,subcategory=case when c.parentid!=0 then c.categoryname end,subcategoryid=case when c.parentid!=0 then c.categoryid end,categoryid=case when c.parentid !=0 and c.categoryid!=0 then c.parentid end,url='"+webRoot+"'+'AllProduct/'+'"+primaryname.ToString()+'@'+primaryid.ToString()+"'+'/'+'"+groupname+"'+'@'+'"+groupid+"'+'/'+(case when c.categoryid !=0 then c.categoryname end)+'@'+cast(case when c.categoryid !=0 and c.categoryid!=0 then c.categoryid end as varchar(20) )  from Category_attribute as ca ,category as c,attribute_master as gam where ca.attid=gam.attid and ca.categoryid=c.categoryid";

                        DataTable dtall2=objdt.GetDataTable(query4);

                        DataRow[] drsubcat=dtall2.Select("groupid='"+groupid+"'and categoryid='"+primaryid+"' ");

                        DataTable dtsubcat2=drsubcat.CopyToDataTable();

                        DataTable subcat=dtsubcat2.AsEnumerable().GroupBy(r => r.Field<string>("subcategory")).Select(g => g.First()).CopyToDataTable();



                        if(subcat.Rows.Count>0)
                        {
                            subcatchildrepeater.DataSource=subcat;
                            subcatchildrepeater.DataBind();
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
                        subcatrepeater.DataSource=dt;
                        subcatrepeater.DataBind();

                        for(int sc=0; sc<dt.Rows.Count; sc++)
                        {

                            Repeater subcatchildrepeater=subcatrepeater.Items[sc].FindControl("subcatchildrepeater") as Repeater;

                            string groupid=dt.Rows[sc]["groupid"].ToString();

                            string groupname=dt.Rows[sc]["groupname"].ToString();

                          
                         



                            //  DataRow[] drsubcat=dtall.Select("categoryid='"+primaryid+"' and groupid='"+mcid+"'");

                            string query4=@"select gam.attName as groupname,gam.attid as groupid,subcategory=case when c.parentid!=0 then c.categoryname end,subcategoryid=case when c.parentid!=0 then c.categoryid end,categoryid=case when c.parentid !=0 and c.categoryid!=0 then c.parentid end,url='"+webRoot+"'+'AllProduct/'+'"+primaryname.ToString()+'@'+primaryid.ToString()+"'+'/'+'"+groupname+"'+'@'+'"+groupid+"'+'/'+(case when c.categoryid !=0 then c.categoryname end)+'@'+cast(case when c.categoryid !=0 and c.categoryid!=0 then c.categoryid end as varchar(20) )  from Category_attribute as ca ,category as c,attribute_master as gam where ca.attid=gam.attid and ca.categoryid=c.categoryid";

                            DataTable dtall2=objdt.GetDataTable(query4);

                            DataRow[] drsubcat=dtall2.Select("groupid='"+groupid+"'and categoryid='"+primaryid+"' ");

                            DataTable dtsubcat2=drsubcat.CopyToDataTable();

                            DataTable subcat=dtsubcat2.AsEnumerable().GroupBy(r => r.Field<string>("subcategory")).Select(g => g.First()).CopyToDataTable();



                            if(subcat.Rows.Count>0)
                            {
                                subcatchildrepeater.DataSource=subcat;
                                subcatchildrepeater.DataBind();
                            }
                            else
                            {
                            }
                        }
                    }
                }
            }

            

           
        }
    }

    //public void fillmenu()
    //{
    //    //string[] abc= { "Men", "Women", "Kids", "Others" };

    //    string query3="select mc.id, mcm.mcname,mcm.mcid,c.categoryname,c.categoryid as categoryid,c2.categoryname as subcategory,c2.categoryid as subcategoryid from category as c, category  c2,MainCategoryWithOther as mc,MainCategory as mcm where mc.categoryid=c.categoryid and mc.subcategoryid=c2.categoryid  AND mc.mcid=mcm.mcid order by mcm.displayorder";
    //    DataTable dtall=objdt.GetDataTable(query3);

    // //   DataRow[] drmain=dtall.Select("", "group by mcname");


    //   DataTable dtprimary = dtall.AsEnumerable().GroupBy(r => r.Field<string>("categoryname")).Select(g => g.First()).CopyToDataTable();

    //   catrepeater.DataSource=dtprimary;
    //    catrepeater.DataBind();

    //    for(int c=0; c<dtprimary.Rows.Count; c++)
    //    {
    //        Repeater subcatrepeater=catrepeater.Items[c].FindControl("subcatrepeater") as Repeater;

    //        //string query="select CAtegoryName,CategoryID from category where active=1 and inNavigation=1 and parentid=0  ";

    //        //DataTable dt=objdt.GetDataTable(query);

    //        string primaryid=dtprimary.Rows[c]["categoryid"].ToString();

    //        DataRow[] drmain=dtall.Select("categoryid='"+primaryid+"'");

    //        DataTable dtmain=drmain.CopyToDataTable();

    //        DataTable dt=dtmain.AsEnumerable().GroupBy(r => r.Field<string>("mcname")).Select(g => g.First()).CopyToDataTable();

    //        if(dt.Rows.Count>0)
    //        {
    //            subcatrepeater.DataSource=dt;
    //            subcatrepeater.DataBind();

    //            for(int sc=0; sc<dt.Rows.Count; sc++)
    //            {
    //                Repeater subcatchildrepeater=subcatrepeater.Items[sc].FindControl("subcatchildrepeater") as Repeater;

    //                //string SUbquery="select CAtegoryName,CategoryID from category where active=1  and parentid="+dt.Rows[sc]["categoryID"].ToString()+" ";
    //                //DataTable dtv=objdt.GetDataTable(SUbquery);

    //                string mcid=dt.Rows[sc]["mcid"].ToString();

    //                DataRow[] drsubcat=dtall.Select("categoryid='"+primaryid+"' and mcid='"+mcid+"'");

    //                DataTable dtsubcat2=drsubcat.CopyToDataTable();

    //                DataTable subcat=dtsubcat2.AsEnumerable().GroupBy(r => r.Field<string>("subcategory")).Select(g => g.First()).CopyToDataTable();



    //                if(subcat.Rows.Count>0)
    //                {
    //                    subcatchildrepeater.DataSource=subcat;
    //                    subcatchildrepeater.DataBind();
    //                }
    //                else
    //                {
    //                }
    //            }
    //        }
    //    }
    //}

    public void fillmoremenu()
    {
        string catquery="select categoryid,categoryname,url='"+webRoot+"'+'AllProduct/'+replace(replace(replace(categoryname,'#','-'),'&','-'),' ','-')+'@'+cast(categoryid as varchar(20))  from category where parentid=0  and categoryid!=0 and iNnavigation=1 and active='1' and categoryid not in(select top 4 categoryid from category where parentid=0  and categoryid!=0 and iNnavigation=1 and displayorderonhome in(1,2,3,4) order by displayorderonhome)";
        DataTable dtprimary = objdt.GetDataTable(catquery);
        morecatrepeater.DataSource=dtprimary;
        morecatrepeater.DataBind();
    }
         
}