using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Configuration;

public partial class BO_LProduct : System.Web.UI.Page
{

    //___________________product List__________________________

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod(EnableSession = true)]
    //public static List<string> getproductList(string prefixText, int count, string contextKey,string catid,string subcatid)
    public static List<string> getproductList(string prefixText, int count, string contextKey)
    {
        List<string> productnames = new List<string>();


        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select p.pid,p.pname,p.barcode,p.pcode from product_master p   where  p.pActive=1 and p.Pname like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
              
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        productnames.Add(sdr["pname"].ToString());
                    }
                }

            }
        }
        return productnames;
    }


    //_________________webmethod_____________________

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> GetSKUNOList(string prefixText, int count, string contextKey)
    {
        using (SqlConnection conn = new SqlConnection())
        {
           
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                // string cmdText = "select (p.pcode+' (MRP: '+cast(p.Mrp as varchar)+'/-)') as 'pcode' from product_master p join Store_Inventory_master s on p.pid=s.pid where p.pcode like @SearchText + '%'";
                string cmdText = "select p.pid,p.pname,p.barcode,p.pcode from product_master p   where  p.pActive=1 and p.Pname like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);                
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> customers = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        customers.Add(sdr["pcode"].ToString());
                    }
                }
                conn.Close();
                return customers;
            }
        }
    }





    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["BFID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
       
        if (!IsPostBack)
        {
            bindcategory();
           // HD_BrWHID.Value = objdut.GetScalar("select LBWid from branch_master where brid=" + Session["BFID"].ToString() + "").ToString();
            trGridHead.Visible = true;
            trGridbind.Visible = true;
            imageexcel.Visible = false;
            StateGrid.DataSource = null;
            trGridbind.Visible = false;

           // bind_Commo();
        }
        if (Session["pageRefresh"] != null)
        {
            if (Session["refresh"].ToString() == "pageRefresh")
            {
              //  lblMsg.Text = "Product is received in your inventory!";
               // lblMsg.ForeColor = System.Drawing.Color.Green;
               // Session["refresh"] = "nganba";
            }
        }
    }


    protected void bindcategory()
    {
        DataTable dtD = getSellerData.GetCategory(0);
        if (dtD.Rows.Count > 0)
        {
            ddlcategory.DataSource = dtD;
            ddlcategory.DataTextField = "CategoryName";
            ddlcategory.DataValueField = "CategoryID";
           
            ddlcategory.DataBind();
        }
        ddlcategory.Items.Insert(0, new ListItem("Select Category"));
       
    }





    protected void bingGrid()
    {
        string query;
        query = "select * from search_product1 where pactive in (1)";
        if (ddlcategory.SelectedIndex > 0)
        {
            query += " and categoryid='" + ddlcategory.SelectedValue + "'";
        }
        if (txtsku.Text.Trim() != "")
        {
            query += " and pcode='" + txtsku.Text.Trim() + "'";
        }
        if (txtpname.Text.Trim() != "")
        {
            query += " and pname like '%" + txtpname.Text.Trim() + "%'";
        }
        query += " order by pname";
        DataTable dt_Gr = objdut.GetDataTable(query);
        if (dt_Gr.Rows.Count > 0)
        {
            imageexcel.Visible = true;
            trGridbind.Visible = true;
            StateGrid.DataSource = dt_Gr;
            StateGrid.DataBind();
            lblresult.Text = "";
        }
        else
        {
            imageexcel.Visible = false;
            trGridbind.Visible = false;
            lblresult.Text = "There is no record !";
            StateGrid.DataSource = null;
            StateGrid.DataBind();
        }
    }


    protected void btnSearch_Click(object sender, ImageClickEventArgs e)
    {
        bingGrid();

    }

    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        string query;
        query = "select 'Sl. No.'=Row_number() over(order by pid) 'SKU No.'=pcode,'Product Name'=Pname,MRP,DP,BV from search_product1 where pactive in (1)";
        if (ddlcategory.SelectedIndex > 0)
        {
            query += " and categoryid='" + ddlcategory.SelectedValue + "'";
        }
        if (txtsku.Text.Trim() != "")
        {
            query += " and pcode='" + txtsku.Text.Trim() + "'";
        }
        if (txtpname.Text.Trim() != "")
        {
            query += " and pname like '%" + txtpname.Text.Trim() + "%'";
        }
        query += " order by pname";
        using (SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString()))
        {
            using (SqlCommand cmd = new SqlCommand(query))
            {
                using (SqlDataAdapter sda = new SqlDataAdapter())
                {
                    cmd.Connection = con;
                    sda.SelectCommand = cmd;
                    using (DataTable dt = new DataTable())
                    {
                        sda.Fill(dt);

                        //Build the CSV file data as a Comma separated string.
                        string csv = string.Empty;

                        foreach (DataColumn column in dt.Columns)
                        {
                            //Add the Header row for CSV file.
                            csv += column.ColumnName + ',';
                        }

                        //Add new line.
                        csv += "\r\n";

                        foreach (DataRow row in dt.Rows)
                        {
                            foreach (DataColumn column in dt.Columns)
                            {
                                //Add the Data rows.
                                csv += row[column.ColumnName].ToString().Replace(",", ";") + ',';
                            }

                            //Add new line.
                            csv += "\r\n";
                        }

                        //Download the CSV file.
                        Response.Clear();
                        Response.Buffer = true;
                        Response.AddHeader("content-disposition", "attachment;filename=ProductList.csv");
                        Response.Charset = "";
                        Response.ContentType = "application/text";
                        Response.Output.Write(csv);
                        Response.Flush();
                        Response.End();
                    }
                }
            }
        }



    }
    protected void reset_Click(object sender, ImageClickEventArgs e)
    {
        ddlcategory.SelectedIndex = 0;
        txtsku.Text = "";
        txtpname.Text = "";
        trGridbind.Visible = false;
        imageexcel.Visible = false;
    }
    protected void bindproductgrid(Int64 Catids, string proName, string SearchBARCODE)
    {
        string str = "";
        str = "select * from search_product1 where pactive in (1,0)";
        if (Catids > 0)
        {
            str += " and categoryid='" + Catids + "'";
        }

        if (proName != null || proName != "")
        {
            str += " and pname LIKE '%" + proName.Trim() + "%'";
        }
        if (SearchBARCODE != "")
        {
            str += " and pcode ='" + SearchBARCODE + "'";
        }
        str += " order by pname ";
        DataTable dtt = objdut.GetDataTable(str);

        if (dtt.Rows.Count > 0)
        {
            StateGrid.DataSource = dtt;
            StateGrid.DataBind();
            imageexcel.Visible = true;
        }
        else
        {
            StateGrid.DataSource = null;
            StateGrid.DataBind();
            imageexcel.Visible = false;
            lblresult.Text = "There is No Product";
            lblresult.ForeColor = System.Drawing.Color.Red;
        }
    }
}