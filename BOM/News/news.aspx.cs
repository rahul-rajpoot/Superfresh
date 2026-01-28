using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;

public partial class Visitor_News_news : System.Web.UI.Page
{
    DataTable dt;
    StringBuilder strb;
    DataUtility objDUT = new DataUtility();
    Literal ltrtext;
    protected void Page_Load(object sender, EventArgs e)
    {
        ltrtext = new Literal();
        string SqlQuery = "select e.news, Convert(varchar ,Newsdate) as 'datetime', ('../../'+cm.profileimage) as 'profileimage', cm.ComName from eventnews e, company_master cm where e.display in (0,1,2)  and e.activeflag=1 and cm.companyid=1 order by e.Newsdate desc";
        dt = objDUT.GetDataTable(SqlQuery);
        strb = new StringBuilder();

        for (int i = 0; i < dt.Rows.Count ; i++)
        {

            strb.Append(@"
                    <li class='news-item'>
                    <table cellpadding='4'>
                    <tr>
                    <td rowspan='2' style='padding-right:10px'><img src=" + dt.Rows[i]["profileimage"].ToString() + @" width='60' class='img-circle' /></td>
                    <td> 
                    " + dt.Rows[i]["news"].ToString() + @"                    
                    </td>
                    </tr>
                    <tr><td><small>Posted Date :- " + dt.Rows[i]["datetime"].ToString() + @" 
                    <br/>By : " + dt.Rows[i]["ComName"].ToString() + @"</small>
                   </td>
                    </tr>
                    </table>
                    </li>
                    ");
        }
        ltrtext.Text = strb.ToString();
        PlaceHolder_newsli.Controls.Add(ltrtext);
    }
}