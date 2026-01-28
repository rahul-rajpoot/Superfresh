using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class UserControls_FeatureProduct : System.Web.UI.UserControl
{
    DataUtility objdut = new DataUtility();
    string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRootProduct"];
    MemberUser member = new MemberUser();
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            if (Session["MaxReg"] != "")
            {
                fillkit();
            }
            else
            {

            }
        }
    }
    protected void fillkit()
    {
        string str = "select pm.pid, replace( pm.pname,'.','|')+'@'+cast(pm.pid as varchar) as pname, pm.pcode,pm.mrp, pm.dp,pm.pdesc, isnull(pf.imgurl,'N/A') as imgurl from product_master pm left outer join productimage_master pf on pm.pid = pf.pid where pm.pid>0 and pf.defaultimg=1 and pm.companyapproved = 1 and pm.featured=1 and pm.pactive=1 order by pm.pid desc";
        DataTable dt = objdut.GetDataTable(str);
        if (dt.Rows.Count > 0)
        {
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }
        else
        {

        }
    }
}