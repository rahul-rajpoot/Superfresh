using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;

using System.Text;

public partial class BOA_InventoryReport : System.Web.UI.Page
{
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    //[WebMethod(EnableSession = true)]
    public static List<string> GetPname(string prefixText)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection();

        con.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
        con.Open();
        SqlCommand cmd = new SqlCommand();

        //string ddcate= ddlcategory.se
        cmd = new SqlCommand("select Pname from Product_master where PActive=1 and  replace(Pname,'''','') like @Pname+'%' ", con);
        cmd.Parameters.AddWithValue("@Pname", prefixText.Replace("'",""));
        //  cmd.Parameters.AddWithValue("@pidin", prefixText);
        SqlDataAdapter adp = new SqlDataAdapter(cmd);
        adp.Fill(dt);
        List<string> Pname = new List<string>();
        for (int i = 0; i < dt.Rows.Count; i++)
        {
            Pname.Add(dt.Rows[i]["Pname"].ToString());
        }
        return Pname;
    }


   

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
          
            datepicker.Value =IndianTime.GetIndianTime().AddDays(-14).ToString("dd/MM/yyy");
            
            
           datepicker1.Value = IndianTime.GetIndianTime().ToString("dd/MM/yyy");
        }
    }
}