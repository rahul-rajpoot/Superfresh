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
using System.Collections.Specialized;
using System.IO;
using System.Configuration;

public partial class BOA_comboProduct : System.Web.UI.Page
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
        SqlCommand cmd = new SqlCommand("[usp_Combo_get]", con);
        cmd.CommandType = CommandType.StoredProcedure;
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);
        con.Close();
        if (ds.Tables[0].Rows.Count > 0)
        {
            ddlpackage.DataValueField = "pid";
            ddlpackage.DataTextField = "pName";
            ddlpackage.DataSource = ds;
            ddlpackage.DataBind();
            ddlpackage.Items.Insert(0, new ListItem("--Select Combo--", "0"));
        }
    }

    public void Fill_product()
    {
        con.Open();
        SqlCommand cmd = new SqlCommand("usp_ComboProduct_get", con);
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
        string spName = "usp_Comboproduct_insert";
        SqlParameter[] parram = new SqlParameter[11];

        parram[0] = new SqlParameter("@coid", SqlDbType.Int, 4);
        parram[0].Value = Convert.ToInt32(ddlpackage.SelectedValue);
        parram[1] = new SqlParameter("@catid", SqlDbType.Int);
        parram[1].Value = 2;
        parram[2] = new SqlParameter("@pid", SqlDbType.Int);
        parram[2].Value = Convert.ToInt32(ddlproduct.SelectedValue);
        parram[3] = new SqlParameter("@qty", SqlDbType.Int);
        parram[3].Value = Convert.ToInt32(txtquant.Text);
        parram[4] = new SqlParameter("@BV", SqlDbType.Decimal);
        parram[4].Value = Convert.ToDecimal(txtBV.Text.Trim());
        parram[5] = new SqlParameter("@DP", SqlDbType.Decimal);
        parram[5].Value = Convert.ToDecimal(txtDP.Text.Trim());
        parram[6] = new SqlParameter("@active", SqlDbType.Int);
        if(rd1.Checked)
            parram[6].Value = 1;
        else
            parram[6].Value = 0;
        parram[7] = new SqlParameter("@optional", SqlDbType.Int);
        if (chB.Checked)
            parram[7].Value = 1;
        else
            parram[7].Value = 0;

        parram[8] = new SqlParameter("@intResult", SqlDbType.Int);
        parram[8].Direction = ParameterDirection.Output;
        parram[9] = new SqlParameter("@description", SqlDbType.VarChar,500);
        parram[9].Value = txtCond.Text.Trim();
        parram[10] = new SqlParameter("@oQTY", SqlDbType.Int);
        parram[10].Value = Convert.ToInt32(ddlQty.SelectedValue);


        int Result = objdut.ExecuteSqlSP(parram, spName);
        errorDiv.Style.Add("display", "");
        if(Result==0)
            lblerror.Text = "<span class='alert alert-success'>Product Added Successfully</span>";
        else if(Result==1)
            lblerror.Text = "<span class='alert alert-warning'>Price is more than combo price</span>";
        else if (Result == 2)
            lblerror.Text = "<span class='alert alert-warning'>BV is more than combo price</span>";
        
    }

    public void clear()
    {
        
        txtquant.Text = "";
        ddlpackage.SelectedValue = "0";
        ddlproduct.SelectedValue = "0";
        ddlQty.SelectedIndex=0;

    }

    protected void btCancel_Click(object sender, EventArgs e)
    {
        clear();
    }

    protected void ddlproduct_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlproduct.SelectedIndex > 0)
        {
            DataTable dt = objdut.GetDataTable("select MRP, DP, BV from product_master where pid='"+ ddlproduct.SelectedValue +"'");
            lblPDP.Text = String.Format("{0:f}",Convert.ToDouble(dt.Rows[0][1].ToString()));
            lblPMRP.Text = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0][0].ToString()));
            lblPBV.Text = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0][2].ToString()));
        }
    }

    protected void ddlpackage_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlpackage.SelectedIndex > 0)
        {
            DataTable dt = objdut.GetDataTable("select MRP, DP, BV from product_master where pid='" + ddlpackage.SelectedValue + "'");
            lblCDP.Text = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0][1].ToString()));
            lblCMRP.Text = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0][0].ToString()));
            lblCBV.Text = String.Format("{0:f}", Convert.ToDouble(dt.Rows[0][2].ToString()));
        }
    }
}