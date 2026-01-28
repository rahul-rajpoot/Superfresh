using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Data.SqlClient;
using AjaxControlToolkit;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Specialized;
using System.IO;
using System.Configuration;

public partial class BOA_KitProduct : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"]);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Fill_package();
            Fill_product();
        }

    }


    DataTable _datatable = null;
    public void Fill_package()
    {
        con.Open();
        SqlCommand cmd = new SqlCommand("usp_package_get", con);
        cmd.CommandType = CommandType.StoredProcedure;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);
        con.Close();
        if (ds.Tables[0].Rows.Count > 0)
        {
            ddlpackage.DataValueField = "kid";
            ddlpackage.DataTextField = "kitCode";
            ddlpackage.DataSource = ds;
            ddlpackage.DataBind();
            ddlpackage.Items.Insert(0, new ListItem("--Select Package--", "0"));
        }
    }

    public void Fill_product()
    {
        con.Open();
        SqlCommand cmd = new SqlCommand("usp_product_get", con);
        cmd.CommandType = CommandType.StoredProcedure;
        //cmd.Parameters.AddWithValue("@categoryid", pp);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);
        con.Close();
        if (ds.Tables[0].Rows.Count > 0)
        {
            ddlproduct.DataValueField = "Pid";
            ddlproduct.DataTextField = "PName";
            ddlproduct.DataSource = ds;
            ddlproduct.DataBind();
            ddlproduct.Items.Insert(0, new ListItem("--Select Product--", "0"));
        }
    }


    protected void btSubmit_ServerClick(object sender, EventArgs e)
    {

       int c =Convert.ToInt32(objdut.GetScalar("select Count(*) from kit_product where kid='"+ ddlpackage.SelectedValue +"' and pid='"+ ddlproduct.SelectedValue +"' and package='"+ txtNoOfEpin.Text.Trim() +"'").ToString());

        if(c==0)
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("usp_kitproduct_insert", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@package", txtNoOfEpin.Text).ToString();
                cmd.Parameters.AddWithValue("@kid", ddlpackage.SelectedValue);
                cmd.Parameters.AddWithValue("@pid", ddlproduct.SelectedValue);
                cmd.Parameters.AddWithValue("@qty", txtquant.Text);
                cmd.Parameters.AddWithValue("@active", 1);
                cmd.ExecuteNonQuery();
                con.Close();
                //clear();
                errorDiv.Style.Add("display", "");
                lblerror.Text = "<span class='alert alert-success'>Product Added Successfully</span>";
                //errorDiv.InnerText = "Product Added Successfully";
            }

        else
        {
                errorDiv.Style.Add("display", "");
                lblerror.Text = "<span class='alert alert-danger'>This Product already exist in this Package</span>";
        }


    }


    public void clear()
    {
        txtNoOfEpin.Text = "";
        txtquant.Text = "";
        ddlpackage.SelectedValue = "0";
        ddlproduct.SelectedValue = "0";
    }


    
    protected void btCancel_Click(object sender, EventArgs e)
    {
        clear();

    }
}