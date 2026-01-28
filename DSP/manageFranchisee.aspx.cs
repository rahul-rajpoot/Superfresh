using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class CNF_manageFranchisee : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["FRID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            bindCountry();
            ddlcountry.SelectedValue = "96";
            bindstate(96);

            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";

            BindData(this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());
        }
    }

    private void bindCountry()
    {
        ddlcountry.Items.Clear();
        string query = "select Cid,Countryname from country where cactive=1 order by Countryname";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddlcountry.DataSource = dt;
            ddlcountry.DataTextField = "Countryname";
            ddlcountry.DataValueField = "Cid";
            ddlcountry.DataBind();
        }
        ddlcountry.Items.Insert(0, new ListItem("--- Country ---", "0"));
        ddlstate.Items.Insert(0, new ListItem("--- State ---", "0"));
        ddldistrict.Items.Insert(0, new ListItem("--- District ---", "0"));
        ddlcity.Items.Insert(0, new ListItem("--- City ---", "0"));
    }
    private void bindstate(int cid)
    {
        ddlstate.Items.Clear();
        string query = "select sid,statename from state where cid=" + cid + " order by statename";
        DataTable dtstate = objDUT.GetDataTable(query);
        if (dtstate.Rows.Count > 0)
        {
            ddlstate.DataSource = dtstate;
            ddlstate.DataTextField = "statename";
            ddlstate.DataValueField = "sid";
            ddlstate.DataBind();
        }
        ddlstate.Items.Insert(0, new ListItem("--- State ---", "0"));
    }
    private void binddistrict(int sid)
    {
        ddldistrict.Items.Clear();
        string query = "select distid,distname from district where active=1 and sid='" + ddlstate.SelectedValue + "' order by distname";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddldistrict.DataSource = dt;
            ddldistrict.DataTextField = "distname";
            ddldistrict.DataValueField = "distid";
            ddldistrict.DataBind();
        }
        ddldistrict.Items.Insert(0, new ListItem("--- District ---", "0"));
    }
    private void bindCity(int sid)
    {
        ddlcity.Items.Clear();
        string query = "Select ctid,cityname from city where distid=" + sid + " order by cityname ";
        DataTable dtcity = objDUT.GetDataTable(query);
        if (dtcity.Rows.Count > 0)
        {
            ddlcity.DataSource = dtcity;
            ddlcity.DataTextField = "cityname";
            ddlcity.DataValueField = "ctid";
            ddlcity.DataBind();
        }
        ddlcity.Items.Insert(0, new ListItem("--- City ---", "0"));
    }

    protected void ddlcountry_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlcountry.SelectedIndex > 0)
        {
            bindstate(Convert.ToInt32(ddlcountry.SelectedValue));
        }
        else if (ddlcountry.SelectedIndex <= 0)
        {
            ddlstate.Items.Clear();
            ddlstate.Items.Insert(0, new ListItem("--- State ---", "0"));
        }
    }
    protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlstate.SelectedIndex > 0)
        {
            binddistrict(Convert.ToInt32(ddlstate.SelectedValue));
        }
        else if (ddlstate.SelectedIndex <= 0)
        {
            ddldistrict.Items.Clear();
            ddldistrict.Items.Insert(0, new ListItem("--- District ---", "0"));
        }
    }
    protected void ddldistrict_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddldistrict.SelectedIndex > 0)
        {
            bindCity(Convert.ToInt32(ddldistrict.SelectedValue));
        }
        else if (ddldistrict.SelectedIndex <= 0)
        {
            ddlcity.Items.Clear();
            ddlcity.Items.Insert(0, new ListItem("--- City ---", "0"));
        }
    }
    protected void ddlcity_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtbxpincode.Text = Convert.ToString(objDUT.GetScalar("select pincode from city where ctid='" + ddlcity.SelectedValue + "'"));
    }
    protected void Button3_Click(object sender, ImageClickEventArgs e)
    {
        if (!validatedata())
        {
            return;
        }
        else
        {
            SqlParameter[] createbranch = new SqlParameter[24];
            createbranch[0] = new SqlParameter("@BrCode", SqlDbType.VarChar, 50);
            createbranch[0].Value = txtfranchiseecode.Text.ToUpper().Trim();

            createbranch[1] = new SqlParameter("@BrName", SqlDbType.VarChar, 100);
            createbranch[1].Value = txtfranchiseename.Text.Trim();

            createbranch[2] = new SqlParameter("@Contactperson", SqlDbType.VarChar, 100);
            createbranch[2].Value = txtcontactperson.Text.Trim();

            createbranch[3] = new SqlParameter("@address", SqlDbType.VarChar, 500);
            createbranch[3].Value = txtaddress.Text.Trim();

            createbranch[4] = new SqlParameter("@countryid", SqlDbType.Int);
            createbranch[4].Value = Convert.ToInt32(ddlcountry.SelectedValue);

            createbranch[5] = new SqlParameter("@stateid", SqlDbType.Int);
            createbranch[5].Value = Convert.ToInt32(ddlstate.SelectedValue);

            createbranch[6] = new SqlParameter("@cityid", SqlDbType.Int);
            createbranch[6].Value = Convert.ToInt32(ddlcity.SelectedValue);

            createbranch[7] = new SqlParameter("@pincode", SqlDbType.VarChar, 50);
            createbranch[7].Value = txtbxpincode.Text;

            createbranch[8] = new SqlParameter("@mobile", SqlDbType.VarChar, 50);
            createbranch[8].Value = txtmobile.Text;

            createbranch[9] = new SqlParameter("@phone", SqlDbType.VarChar, 50);
            createbranch[9].Value = txtphone.Text.Trim();

            createbranch[10] = new SqlParameter("@fax", SqlDbType.VarChar, 50);
            createbranch[10].Value = txtfax.Text.Trim();

            createbranch[11] = new SqlParameter("@emailid", SqlDbType.VarChar, 50);
            createbranch[11].Value = txtemail.Text.Trim();

            createbranch[12] = new SqlParameter("@Franchisee", SqlDbType.Int);
            createbranch[12].Value = 4;

            createbranch[13] = new SqlParameter("@isActive", SqlDbType.Bit);
            createbranch[13].Value = Convert.ToInt16(RadioButtonList1.SelectedValue);

            createbranch[14] = new SqlParameter("@isdeleted", SqlDbType.Bit);
            createbranch[14].Value = 0;

            createbranch[15] = new SqlParameter("@reportname", SqlDbType.VarChar, 20);
            createbranch[15].Value = "Update";

            createbranch[16] = new SqlParameter("@intResult", SqlDbType.Int);
            createbranch[16].Direction = ParameterDirection.Output;

            createbranch[17] = new SqlParameter("@brid", SqlDbType.Int);
            createbranch[17].Value = Convert.ToInt32(Hf_brid.Value);

            createbranch[18] = new SqlParameter("@TIN", SqlDbType.VarChar, 100);
            createbranch[18].Value = txttinno.Text.Trim();

            createbranch[19] = new SqlParameter("@districtid", SqlDbType.Int);
            createbranch[19].Value = Convert.ToInt32(ddldistrict.SelectedValue);

            createbranch[20] = new SqlParameter("@CreditValue", SqlDbType.Money, 0);
            createbranch[20].Value = txtcreditvalue.Text.Trim();

            createbranch[21] = new SqlParameter("@ParentID", SqlDbType.BigInt);
            createbranch[21].Value = Convert.ToInt64(Session["FRID"]);

            createbranch[22] = new SqlParameter("@OffLineMode", SqlDbType.BigInt);
            createbranch[22].Value = 1;

            createbranch[23] = new SqlParameter("@commission", SqlDbType.Money, 0);
            createbranch[23].Value = txtcommission.Text.Trim();

            int result = objDUT.ExecuteSqlSP(createbranch, "Usp_Branchmaster");
            if (result > 0)
            {
                lblsmsg.Text = "Stock Point details successfully updated!";
                lblsmsg.ForeColor = System.Drawing.Color.Green;
                refresh();
                BindData(this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());
            }
        }
    }
    bool validatedata()
    {
        if (txtfranchiseename.Text.Trim() == "")
        {
            lblsmsg.Text = "Please enter Stock Point name!";
            txtfranchiseename.Focus();
            return false;
        }
        if (txtfranchiseecode.Text.Trim() == "")
        {
            lblsmsg.Text = "Please enter Stock Point code!";
            txtfranchiseecode.Focus();
            return false;
        }
        if (txtcontactperson.Text.Trim() == "")
        {
            lblsmsg.Text = "Please enter contact person!";
            txtcontactperson.Focus();
            return false;
        }
        if (txtaddress.Text.Trim() == "")
        {
            lblsmsg.Text = "Please enter address!";
            txtaddress.Focus();
            return false;
        }
        if (ddlcountry.SelectedIndex <= 0)
        {
            lblsmsg.Text = "Please select country!";
            ddlcountry.Focus();
            return false;
        }
        if (ddlstate.SelectedIndex <= 0)
        {
            lblsmsg.Text = "Please select state!";
            ddlstate.Focus();
            return false;
        }
        if (ddldistrict.SelectedIndex <= 0)
        {
            lblsmsg.Text = "Please select district!";
            ddldistrict.Focus();
            return false;
        }

        if (ddlcity.SelectedIndex <= 0)
        {
            lblsmsg.Text = "Please select city!";
            ddlcity.Focus();
            return false;
        }
        if (txtbxpincode.Text.Trim() == "")
        {
            lblsmsg.Text = "Please enter pin code!";
            txtbxpincode.Focus();
            return false;
        }
        if (txtmobile.Text.Trim() == "")
        {
            lblsmsg.Text = "Please enter mobile no.!";
            txtmobile.Focus();
            return false;
        }
        if (txtcreditvalue.Text.Trim() == "")
        {
            lblsmsg.Text = "Please enter credit value!";
            txtcreditvalue.Focus();
            return false;
        }
        if (Convert.ToDouble(txtcreditvalue.Text.Trim()) < 0)
        {
            lblsmsg.Text = "Enter valid credit value!";
            txtcreditvalue.Focus();
            return false;
        }
        if (txtcommission.Text.Trim()=="")
        {
            lblsmsg.Text = "Please enter delivery commission!";
            txtcommission.Focus();
            return false;
        }
        if (Convert.ToDouble(txtcommission.Text.Trim())<=0)
        {
            lblsmsg.Text = "Enter valid delivery commission!";
            txtcommission.Focus();
            return false;
        }

        return true;
    }
    protected void btSave_Click(object sender, ImageClickEventArgs e)
    {
        if (!validatedata())
        {
            return;
        }
        else
        {
            SqlParameter[] createbranch = new SqlParameter[23];
            createbranch[0] = new SqlParameter("@BrCode", SqlDbType.VarChar, 50);
            createbranch[0].Value = txtfranchiseecode.Text.ToUpper().Trim();
            createbranch[1] = new SqlParameter("@BrName", SqlDbType.VarChar, 100);
            createbranch[1].Value = txtfranchiseename.Text.Trim(); ;
            createbranch[2] = new SqlParameter("@Contactperson", SqlDbType.VarChar, 200);
            createbranch[2].Value = txtcontactperson.Text.Trim();
            createbranch[3] = new SqlParameter("@address", SqlDbType.VarChar, 500);
            createbranch[3].Value = txtaddress.Text.Trim();
            createbranch[4] = new SqlParameter("@countryid", SqlDbType.Int);
            createbranch[4].Value = Convert.ToInt32(ddlcountry.SelectedValue);
            createbranch[5] = new SqlParameter("@stateid", SqlDbType.Int);
            createbranch[5].Value = Convert.ToInt32(ddlstate.SelectedValue);
            createbranch[6] = new SqlParameter("@districtid", SqlDbType.Int);
            createbranch[6].Value = Convert.ToInt32(ddldistrict.SelectedValue);
            createbranch[7] = new SqlParameter("@cityid", SqlDbType.Int);
            createbranch[7].Value = Convert.ToInt32(ddlcity.SelectedValue);
            createbranch[8] = new SqlParameter("@pincode", SqlDbType.VarChar, 50);
            createbranch[8].Value = txtbxpincode.Text;
            createbranch[9] = new SqlParameter("@mobile", SqlDbType.VarChar, 50);
            createbranch[9].Value = txtmobile.Text;
            createbranch[10] = new SqlParameter("@phone", SqlDbType.VarChar, 50);
            createbranch[10].Value = txtphone.Text.Trim();
            createbranch[11] = new SqlParameter("@fax", SqlDbType.VarChar, 50);
            createbranch[11].Value = txtfax.Text.Trim();
            createbranch[12] = new SqlParameter("@emailid", SqlDbType.VarChar, 50);
            createbranch[12].Value = txtemail.Text.Trim();
            createbranch[13] = new SqlParameter("@Franchisee", SqlDbType.Int);
            createbranch[13].Value = 4;
            createbranch[14] = new SqlParameter("@isActive", SqlDbType.Bit);
            createbranch[14].Value = Convert.ToInt16(RadioButtonList1.SelectedValue);
            createbranch[15] = new SqlParameter("@isdeleted", SqlDbType.Bit);
            createbranch[15].Value = 0;
            createbranch[16] = new SqlParameter("@reportname", SqlDbType.VarChar, 20);
            createbranch[16].Value = "Insert";
            createbranch[17] = new SqlParameter("@TIN", SqlDbType.VarChar, 100);
            createbranch[17].Value = txttinno.Text.Trim();

            createbranch[18] = new SqlParameter("@intResult", SqlDbType.Int);
            createbranch[18].Direction = ParameterDirection.Output;

            createbranch[19] = new SqlParameter("@CreditValue", SqlDbType.Money, 0);
            createbranch[19].Value = txtcreditvalue.Text.Trim();

            createbranch[20] = new SqlParameter("@ParentID", SqlDbType.BigInt);
            createbranch[20].Value = Convert.ToInt64(Session["FRID"]);

            createbranch[21] = new SqlParameter("@commission", SqlDbType.Money, 0);
            createbranch[21].Value = txtcommission.Text.Trim();

            createbranch[22] = new SqlParameter("@OffLineMode", SqlDbType.BigInt);
            createbranch[22].Value = 1;

            int result = objDUT.ExecuteSqlSP(createbranch, "Usp_Branchmaster");
            if (result > 0)
            {
                lblsmsg.Text = "Stock Point Created Succesfully!";
                lblsmsg.ForeColor = System.Drawing.Color.Green;
                refresh();
                BindData(this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());
            }
        }
    }
    protected void refresh()
    {
        txtfranchiseename.Text = "";
        txtfranchiseecode.Text = "";
        txtcontactperson.Text = "";
        txtaddress.Text = "";
        ddlstate.SelectedIndex = 0;
        ddldistrict.Items.Clear();
        ddlcity.Items.Clear();
        txtbxpincode.Text = "";
        txtmobile.Text = "";
        txtphone.Text = "";
        txtfax.Text = "";
        txtemail.Text = "";
        txttinno.Text = "";
        txtcreditvalue.Text = "0";
        txtcommission.Text = "0";
    }
    protected void Button4_Click(object sender, ImageClickEventArgs e)
    {
        btCreate.Visible = true;
        FIELDSET1.Visible = false;
        btSave.Visible = true;
        btUpdate.Visible = false;
        refresh();
    }

    protected void BindData(string pSize, string cPage)
    {
        SqlParameter[] input = new SqlParameter[2];
        input[0] = new SqlParameter("@BrId", SqlDbType.Int);
        input[0].Value = 0;
        input[1] = new SqlParameter("@parentId", SqlDbType.Int);
        input[1].Value = Convert.ToInt32(Session["FRID"]);

        DataTable ds = objDUT.GetDataTableSP(input, "Usp_BranchDetails");

        if (ds.Rows.Count > 0)
        {

            //-----------------------------------
            // Populate the repeater control with the Items DataSet
            PagedDataSource objPds = new PagedDataSource();
            objPds.DataSource = ds.DefaultView;


            // Indicate that the data should be paged
            objPds.AllowPaging = true;


            // Set the number of items you wish to display per page

            objPds.PageSize = Convert.ToInt32(pSize);

            objPds.CurrentPageIndex = Convert.ToInt32(cPage) - 1;



            StateGrid.DataSource = ds;
            StateGrid.DataBind();
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
        else
        {
            StateGrid.Visible = false;
            GridView1.Visible = false;
            lblsmsg.Text = "Record Not Available";

        }
    }
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        string cName = e.CommandName.ToString();
        Hf_brid.Value = e.CommandArgument.ToString();
        int branchid = Convert.ToInt32(e.CommandArgument.ToString());

        if (cName == "Edit")
        {
            btCreate.Visible = false;
            FIELDSET1.Visible = true;
            btSave.Visible = false;
            btUpdate.Visible = true;


            //==================

            this.ViewState["brid"] = branchid;
            SqlParameter[] input = new SqlParameter[2];
            input[0] = new SqlParameter("@brid", SqlDbType.Int);
            input[0].Value = Convert.ToInt64(branchid);
            input[1] = new SqlParameter("@parentId", SqlDbType.Int);
            input[1].Value = Convert.ToInt32(Session["CNF"]);
            DataTable ds = objDUT.GetDataTableSP(input, "Usp_BranchDetails");
            if (ds.Rows.Count > 0)
            {

                txtcommission.Text = String.Format("{0:f}", Convert.ToDouble(ds.Rows[0]["Commission"].ToString()));
                txtcreditvalue.Text = String.Format("{0:f}", Convert.ToDouble(ds.Rows[0]["CreditValue"].ToString()));
                txtfranchiseecode.Text = ds.Rows[0]["BrCode"].ToString();
                txtfranchiseename.Text = ds.Rows[0]["BrName"].ToString();
                txtphone.Text = ds.Rows[0]["LandLineNo"].ToString();
                txtmobile.Text = ds.Rows[0]["mobileNo"].ToString();
                txtfax.Text = ds.Rows[0]["fax"].ToString();
                txtemail.Text = ds.Rows[0]["emailid"].ToString();
                txtcontactperson.Text = ds.Rows[0]["contactperson"].ToString();
                txtbxpincode.Text = ds.Rows[0]["pincode"].ToString();
                txtaddress.Text = ds.Rows[0]["braddress"].ToString();
                if (ds.Rows[0]["TIN"].ToString() == "N/A")
                    txttinno.Text = "";
                else
                    txttinno.Text = ds.Rows[0]["TIN"].ToString();
                ddlcountry.SelectedValue = ds.Rows[0]["cid"].ToString();
                if (ddlcountry.SelectedIndex > 0)
                {
                    int countrycode = Convert.ToInt32(ddlcountry.SelectedValue);
                    bindstate(countrycode);
                }
                ddlstate.SelectedValue = ds.Rows[0]["sid"].ToString();
                if (ddlstate.SelectedIndex > 0)
                {
                    int stateid = Convert.ToInt32(ddlstate.SelectedValue);
                    binddistrict(stateid);
                }
                ddldistrict.SelectedValue = ds.Rows[0]["distid"].ToString();

                int distid = Convert.ToInt32(ds.Rows[0]["distid"].ToString());
                bindCity(distid);

                ddlcity.SelectedValue = ds.Rows[0]["ctid"].ToString();





                //radlogid.SelectedValue = ds.Rows[0]["Franchisee"].ToString();


                string status = ds.Rows[0]["bractive"].ToString();
                if (status == "Actvie")
                {
                    RadioButtonList1.SelectedValue = Convert.ToString(1);
                }
                else
                {
                    RadioButtonList1.SelectedValue = Convert.ToString(0);
                }

            }


        }

        else if (branchid == 0)
        {
            //----------- Delete Record 

            try
            {
                if (this.ViewState["_asc"].ToString() == " ASC")
                {
                    this.ViewState["_asc"] = " DESC";
                }
                else
                {
                    this.ViewState["_asc"] = " ASC";
                }

                if (this.ViewState["_ascD"].ToString() == " ASC")
                {
                    this.ViewState["_ascD"] = " DESC";
                }
                else
                {
                    this.ViewState["_ascD"] = " ASC";
                }

                BindData(this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());
            }
            catch (Exception ex)
            {
                lblsmsg.Text = ex.Message;
            }
        }


    }
    protected void Button1_Click(object sender, ImageClickEventArgs e)
    {
        btCreate.Visible = false;
        FIELDSET1.Visible = true;
        btSave.Visible = true;
        btUpdate.Visible = false;
    }
}