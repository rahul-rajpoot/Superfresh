using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using System.Web.Caching;
using System.Data.SqlClient;
 
public partial class BOA_UserControl_Verticalmenu : System.Web.UI.UserControl
{
    int mpaid = 0;
    string paid = "";
    DataUtility objDUT = new DataUtility();
    string arrow = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            try
            {
                
                //paid =objDUT.GetScalar("select url from tblmenu where url='" + HttpContext.Current.Request.RawUrl.ToString().Replace("/BOA/", "") + "' and isactive=1 and associatedto=10101").ToString();
                //mpaid = Convert.ToInt32(objDUT.GetScalar("select isnull(parentid,0) from tblmenu where url='" + HttpContext.Current.Request.RawUrl.ToString().Replace("/BOA/", "") + "' and isactive=1 and associatedto=10101"));

                if (HttpContext.Current.Request.UrlReferrer.Segments[3].ToString() == "login.aspx")
                {
                    GetMenudata();
                }
                else
                {
                    vertical_menu.InnerHtml = Session["menuContent"].ToString();
                }
            }
            catch (Exception Excep)
            {
                GetMenudata();
            }
        }
    }

    protected void GetMenudata()
    {
        StringBuilder objstr = new StringBuilder();
        List<MenuParant> objpmenu = new List<MenuParant>();
        List<MenuChild> objcmenu = new List<MenuChild>();
        objpmenu = GetParantMenu();
        objcmenu = GetChildMenu();
        objstr.Append("<ul >");
        foreach (MenuParant _pitem in objpmenu)
        {
            var check_child = objcmenu.Where(m => m.PairantId == _pitem.Id).ToList();
            arrow = check_child.Count > 0 ? "menu-item-has-children" : "";

            //<li class="menu-item-has-children"><a href="javascript:;" class=""><i class="fa fa-user"></i><span class="menu-title">Masters</span></a>
           // objstr.Append("<li class='" + arrow + "'><a href='" + _pitem.Url + "' class=''><i class='" + _pitem.Icon + "'></i><span class='menu-title'>" + _pitem.MenuName + "<span class='" + arrow + "'></span></span></a>");
            //objstr.Append("<li  class='has-sub'><a href='" + _pitem.Url + "' class=''> <span class='icon-box'> <i class='" + _pitem.Icon + "'></i></span>" + _pitem.MenuName + "<span class='" + arrow + "'></span></a>");

            if (mpaid == _pitem.Id)
                objstr.Append("<li id=" + _pitem.Id + "  class='" + arrow + " active'><a href='" + _pitem.Url + "'><i class='" + _pitem.Icon + "'></i><span class='menu-title'>" + _pitem.MenuName + "<span class='" + arrow + "'></span></span></a>");
            else
                objstr.Append("<li id=" + _pitem.Id + "  class='" + arrow + "'><a href='" + _pitem.Url + "'><i class='" + _pitem.Icon + "'></i><span class='menu-title'>" + _pitem.MenuName + "<span class='" + arrow + "'></span></span></a>");
            
            var childitem = objcmenu.Where(m => m.PairantId == _pitem.Id).ToList();
            if (childitem.Count > 0)
            {
                    objstr.Append("<ul>");
                foreach (var _citem in childitem)
                {
                  
                    if (paid == _citem.ChildUrl)
                        objstr.Append("<li style='background-color:#f9f9f9;' id=" + _citem.id + "><a href='" + _citem.ChildUrl + "'>" + _citem.ChildName + "</a></li>");
                    else
                        objstr.Append("<li id=" + _citem.id + "><a href='" + _citem.ChildUrl + "'>" + _citem.ChildName + "</a></li>");
                }
                objstr.Append("</ul>");
            }
            objstr.Append("</li>");
        }
        objstr.Append("</ul>");
        Session["menuContent"] = objstr.ToString();
        vertical_menu.InnerHtml = objstr.ToString();

    }
    public List<MenuParant> GetParantMenu()
    {
        List<MenuParant> _parentmenulist = new List<MenuParant>();
        DataTable _objdt = new DataTable();
        try
        {
            /*  
             * "When Sql Cache Dependencies Enable Successfully then Use it"
            if (Cache["Parent_tblmenulist"] != null)
            {
                _objdt = (DataTable)Cache["Parent_tblmenulist"];
               
            }
            else
            { */
            string querystring = " Select tb.id, tb.title , isnull(tb.url,'javascript:;') as 'Url' ,tb.icon  from tblUserModule tum left outer join tblmenu tb on tum.moduleid = tb.id Where  tb.isactive=1 and tb.Isdeleted=0 and tum.isactive=1 and tum.Isdeleted=0 and  tb.parentid is null and tum.userid='" + Session["ADID"].ToString() + "'  order by tb.displayorder asc";
                _objdt = objDUT.GetDataTable(querystring);
                /* SqlCacheDependency accept Database name which database name defines with in SqlCacheDependency Database and 
                 * second parameter  Contain Table which table Enabled  SqlCacheDependency 
                
               // SqlCacheDependency dependency = new SqlCacheDependency("alps_awesome", "tblmenu");
               // Cache.Insert("Parent_tblmenulist", _objdt, dependency);*/
             //}
            if (_objdt.Rows.Count > 0)
            {
                for (int ctr = 0; ctr < _objdt.Rows.Count; ctr++)
                {
                    MenuParant _parentmenu = new MenuParant();
                    _parentmenu.Id = Int32.Parse(_objdt.Rows[ctr]["ID"].ToString());
                    _parentmenu.MenuName = _objdt.Rows[ctr]["title"].ToString();
                    _parentmenu.Url = _objdt.Rows[ctr]["url"].ToString();
                    _parentmenu.Icon = _objdt.Rows[ctr]["Icon"].ToString();
                    _parentmenulist.Add(_parentmenu);
                }
            }
        }
        catch (Exception excep){
            Cache.Remove("Parent_tblmenulist");
            _objdt.Dispose();
        }
         
        return _parentmenulist;
    }
    public List<MenuChild> GetChildMenu()
    {
        List<MenuChild> _childmenulist = new List<MenuChild>();
        DataTable _objdt = new DataTable();
        try
        {
              /*  
             * "When Sql Cache Dependencies Enable Successfully then Use it"
            if (Cache["Child_tblmenulist"] != null)
            {
                _objdt = (DataTable)Cache["Child_tblmenulist"];
              
            }
            else
            { */
            string querystring = "Select tb.id,tb.parentid,tb.title,tb.url from tblUserModule tum left outer join tblmenu tb on tum.moduleid = tb.id Where tb.parentid is not  null and   tb.isactive=1 and tb.Isdeleted=0 and tum.isactive=1 and tum.Isdeleted=0 and tum.userid='" + Session["ADID"].ToString() + "'  order by tb.displayorder  asc";
                _objdt = objDUT.GetDataTable(querystring);
                /* SqlCacheDependency accept Database name which database name defines with in SqlCacheDependency Database and 
              * second parameter  Contain Table which table Enabled  SqlCacheDependency 
            
                SqlCacheDependency dependency = new SqlCacheDependency("alps_awesome", "tblmenu");
                Cache.Insert("Child_tblmenulist", _objdt, dependency); */
                // }
            if (_objdt.Rows.Count > 0)
            {
                for (int ctr = 0; ctr < _objdt.Rows.Count; ctr++)
                {
                    MenuChild _childmenu = new MenuChild();
                    _childmenu.id= Int32.Parse(_objdt.Rows[ctr]["id"].ToString());
                    _childmenu.PairantId = Int32.Parse(_objdt.Rows[ctr]["parentid"].ToString());
                    _childmenu.ChildName = _objdt.Rows[ctr]["title"].ToString();
                    _childmenu.ChildUrl = _objdt.Rows[ctr]["url"].ToString();
                    _childmenulist.Add(_childmenu);

                }
            }
        }
        catch (Exception excep) {
            Cache.Remove("Child_tblmenulist");
            _objdt.Dispose();
        }
       
        return _childmenulist;
    }
}
