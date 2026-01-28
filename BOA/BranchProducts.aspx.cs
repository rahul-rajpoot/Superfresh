using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;
using System.Text;
using System.Data;
using System.Data.Sql;
public partial class BOA_Brand : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        
        StringBuilder strb = new StringBuilder();
        StringBuilder strb1 = new StringBuilder();
        DataTable _dt = objDUT.GetDataTable("SElect  pname,pid from product_master where pactive>0 order by pid");
        if (_dt.Rows.Count > 0)
        {
            strb.Append(@"<thead>");
            strb.Append(@"<tr role='row'>");
            strb.Append(@"<th>Branch Name</th>");
            for (int i = 0; i < _dt.Rows.Count; i++)
            {
               
                strb.Append(@"<th>"+_dt.Rows[i]["pname"]+"</th>");
               
            }
            strb.Append(@"</tr>");
            strb.Append(@"</thead>");
            lithead.Text = strb.ToString();
        }
        DataTable _dt11 = objDUT.GetDataTable("Select name=brname+' ('+brcode+')',brid from branch_master where franchisee in(0,4) and bractive=1");
        if (_dt11.Rows.Count > 0)
        {
            for (int k = 0; k < _dt11.Rows.Count; k++)
            {
                DataTable _dt1 = objDUT.GetDataTable("SElect pname,pid from product_master where pactive>0 order by pid");
                if (_dt1.Rows.Count > 0)
                {
                    strb1.Append(@"<tr>");
                    strb1.Append(@"<td><strong>" + _dt11.Rows[k]["name"] + "</strong></td>");
                    for (int j = 0; j < _dt1.Rows.Count; j++)
                    {
                        try
                        {
                            strb1.Append(@"<td>" + getSellerData.getInventory(Convert.ToInt32(_dt11.Rows[k]["brid"]), Convert.ToInt32(_dt1.Rows[j]["pid"]), "QuantityInStock") + "</td>");
                        }
                        catch
                        {
                            strb1.Append(@"<td>0</td>");
                        }
                       
                    }
                    strb1.Append(@"</tr>");
                }
            }
        }
        DataTable _dt12 = objDUT.GetDataTable("SElect pid from product_master where pactive>0 order by pid");
        if (_dt12.Rows.Count > 0)
        {
            strb1.Append(@"<tr>");
            strb1.Append(@"<td><strong>Total</strong></td>");
            for (int j = 0; j < _dt12.Rows.Count; j++)
            {
                
                    strb1.Append(@"<td>" + getSellerData.getInventory(0, Convert.ToInt32(_dt12.Rows[j]["pid"]), "Total") + "</td>");
               

            }
            strb1.Append(@"</tr>");
        }

        Literal1.Text = strb1.ToString();

    }
 
   
}