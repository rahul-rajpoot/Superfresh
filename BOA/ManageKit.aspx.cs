using System;
using System.Data;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class BOA_ManageKit : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        fillrep();
    }

    protected void fillrep()
    { 
     string st = "select * from kit_master where kitactive=1 order by kid";
     DataTable dt = objdut.GetDataTable(st);
     if (dt.Rows.Count > 0)
     {
//         RepNew.DataSource = dt;
  //       RepNew.DataBind();
     }
    }
}