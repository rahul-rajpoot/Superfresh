using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Data.SqlClient;
using System.Web.UI.HtmlControls;
using System.Text.RegularExpressions;

public partial class BO_MyProfile : System.Web.UI.Page
{
    int i = 0, iD = 0, stid = 0;
    string couid;
    DataUtility objDUT = new DataUtility();
    SqlDataReader sdr;
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlCommand com = new SqlCommand();
    int roleID;
    String err;
    SqlTransaction trans1, trans2;
    int result1, result2, finalResult;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"];

        if (Session["BFID"] != null)
        {
            
        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {

                if (Request.QueryString[0] == "0")
                {
                    trontinno.Visible = true;
                    radlogid.SelectedValue = "0";
                    ViewState["franchisee"] = "0";
                    lbcode.Text = "PDP-Branch";
                    manageHeading.Text = "Manage PDP-Branch";
                    lblpointname.Text = "PDP-Branch Name";
                    // btCreate.Enabled = false;
                }
                if (Request.QueryString[0] == "1")
                {
                    trontinno.Visible = true;
                    radlogid.SelectedValue = "1";
                    ViewState["franchisee"] = "1";
                    lbcode.Text = "PDP-Franchise";
                    manageHeading.Text = "Manage PDP-Franchise";
                    lblpointname.Text = "PDP-Franchise Name";
                }
                
            }
            else
            {
                Response.Redirect("Default.aspx");
            }
            manageHeading.Text = "Manage my profile";
            FIELDSET1.Visible = false;
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            bindCountry();
            bindLoccalbasket();
            bindDetails();
             
        }
    }
    protected void bindDetails()
    {
        txtBrCode.Enabled = false;
      
        FIELDSET1.Visible = true;
        radlogid.Enabled = false;
        
   
        btUpdate.Visible = true;
   
        //==================

        //try
        //{


        this.ViewState["brid"] = Session["BFID"];
        lblMsg.Text = "";
        string procedurename = "Usp_BranchDetails";
        SqlParameter[] input = new SqlParameter[2];
        input[0] = new SqlParameter("@brid", SqlDbType.BigInt);
        input[0].Value = Convert.ToInt64(Session["BFID"]);
        input[1] = new SqlParameter("@franchise", SqlDbType.BigInt);
        input[1].Value = Convert.ToInt64(0);
        DataTable ds = objDUT.GetDataTableSP(input, procedurename);
        if (ds.Rows.Count > 0)
        {
            //if (Convert.ToInt32(ds.Rows[0]["Franchisee"].ToString()) != 2)
            //{
            //    trontinno.Visible = true;
            //}
            //else
            //{
            //    trontinno.Visible = false;
            //}


            txtBrCode.Text = ds.Rows[0]["BrCode"].ToString();
            txtstoreName.Text = ds.Rows[0]["BrName"].ToString();
            txtphone.Text = ds.Rows[0]["LandLineNo"].ToString();
            txtmobile.Text = ds.Rows[0]["mobileNo"].ToString();
            txtfax.Text = ds.Rows[0]["fax"].ToString();
            txtemail.Text = ds.Rows[0]["emailid"].ToString();
            txtcontctperson.Text = ds.Rows[0]["contactperson"].ToString();
            txtbxpincode.Text = ds.Rows[0]["pincode"].ToString();
            txtAddress.Text = ds.Rows[0]["braddress"].ToString();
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

            //int count = 0;
            //count = Convert.ToInt32("select count(*) from district where distid = "+(ds.Rows[0]["ctid"].ToString())+");
            ddldistrict.SelectedValue = ds.Rows[0]["distid"].ToString();
            if (ddldistrict.SelectedIndex > 0)
            {
                int distid = Convert.ToInt32(ddldistrict.SelectedValue);
                bindCity(distid);
            }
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
            if (Convert.ToInt32(ds.Rows[0]["LBWID"].ToString()) > 0)
            {
                chklbw.Checked = true;
                ddllbw.SelectedValue = ds.Rows[0]["LBWID"].ToString();
                ddllbw.Enabled = false;
            }
        }
    }
    private void bindstate(int cid)
    {
        string query = "select sid,statename from state where cid=" + cid + " order by statename";
        DataTable dtstate = objDUT.GetDataTable(query);
        if (dtstate.Rows.Count > 0)
        {
            ddlstate.DataSource = dtstate;
            ddlstate.DataTextField = "statename";
            ddlstate.DataValueField = "sid";
            ddlstate.DataBind();
            ddlstate.Items.Insert(0, new ListItem("--State--"));
        }
    }
    private void bindCity(int sid)
    {
        string query = "Select ctid,cityname from city where distid=" + sid + " order by cityname ";
        DataTable dtcity = objDUT.GetDataTable(query);
        if (dtcity.Rows.Count > 0)
        {
            ddlcity.DataSource = dtcity;
            ddlcity.DataTextField = "cityname";
            ddlcity.DataValueField = "ctid";
            ddlcity.DataBind();
            ddlcity.Items.Insert(0, new ListItem("--City--"));
        }
    }



    private void binddistrict(int sid)
    {
        string query = "select distid,distname from district where active=1 and sid=" + ddlstate.SelectedValue + "";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddldistrict.DataSource = dt;
            ddldistrict.DataTextField = "distname";
            ddldistrict.DataValueField = "distid";
            ddldistrict.DataBind();
            ddldistrict.Items.Insert(0, new ListItem("--District--"));


        }
    }
    private void bindCountry()
    {
        string query = "select Cid,Countryname from country where cactive=1";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddlcountry.DataSource = dt;
            ddlcountry.DataTextField = "Countryname";
            ddlcountry.DataValueField = "Cid";
            ddlcountry.DataBind();
            ddlcountry.Items.Insert(0, new ListItem("--Country--"));


        }
    }

    private void bindLoccalbasket()
    {
        string query = "select b.brid,brname=b.brname+' ('+s.statename+')' from branch_master b,state s where b.franchisee=2 and b.sid=s.sid order by brname";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddllbw.DataSource = dt;
            ddllbw.DataTextField = "brname";
            ddllbw.DataValueField = "brid";
            ddllbw.DataBind();
            ddllbw.Items.Insert(0, new ListItem("--Warehouse--"));


        }
    }
  



    public int CurrentPage
    {
        get
        {
            // look for current page in ViewState
            object o = this.ViewState["_CurrentPage"];
            if (o == null)
                return 0; // default page index of 0
            else
                return (int)o;
        }

        set
        {
            this.ViewState["_CurrentPage"] = value;
        }
    }
    public static bool isEmail(string inputEmail)
    {


        const string expression = @"^([a-zA-Z0-9_\-\.]+)@((\[[0-9]{1,3}" +
                                  @"\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\" +
                                  @".)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$";

        Regex regex = new Regex(expression);
        return regex.IsMatch(inputEmail);
    }

    protected bool IsNumeric(string sText)
    {
        string ValidChars = "0123456789";
        bool IsNumber = true;
        string Char = "";


        for (int i = 0; i < sText.Length && IsNumber == true; i++)
        {
            Char = sText.Substring(i, 1);
            if (ValidChars.IndexOf(Char) == -1)
            {
                IsNumber = false;
            }
        }

        return IsNumber;

    }

    protected bool validateentries()
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;

        if (txtstoreName.Text == "")
        {
            lblMsg.Text = "Enter Store Point Name!!";
            txtstoreName.Focus();
            return false;
        }
        if (txtcontctperson.Text == "")
        {
            lblMsg.Text = "Enter Contact Person Name!!";
            txtcontctperson.Focus();
            return false;
        }
        if (txtAddress.Text == "")
        {
            lblMsg.Text = "Please Enter Address!!";
            txtAddress.Focus();
            return false;
        }


        if (ddlcountry.SelectedIndex <= 0)
        {
            lblMsg.Text = "Select Country";
            ddlcountry.Focus();
            return false;
        }
        if (ddlstate.SelectedIndex <= 0)
        {
            lblMsg.Text = "Select State";
            ddlstate.Focus();
            return false;
        }
        if (ddlcity.SelectedIndex <= 0)
        {
            lblMsg.Text = "Select City";
            ddlcity.Focus();
            return false;
        }

        if (txtbxpincode.Text != "")
        {
            if (!IsNumeric(txtbxpincode.Text))
            {
                lblMsg.Text = "Please Enter Valid Pin Code!!";
                txtbxpincode.Focus();
                return false;
            }

        }
        if (txtmobile.Text != "")
        {
            if (!IsNumeric(txtmobile.Text))
            {
                lblMsg.Text = "Please Enter Valid Mobile No.!!";
                txtmobile.Focus();
                return false;
            }

        }

        lblMsg.Text = "";
        lblMsg.ForeColor = System.Drawing.Color.Green;
        return true;
    }



    protected void Button3_Click(object sender, ImageClickEventArgs e)
    {
        radlogid.Enabled = false;
        try
        {
            if (validateentries())
            {

                int branchid = Convert.ToInt32(ViewState["brid"].ToString());
                string strsql = "Usp_Branchmaster";

                SqlParameter[] createbranch = new SqlParameter[21];

                createbranch[0] = new SqlParameter("@BrCode", SqlDbType.VarChar, 50);
                createbranch[0].Value = txtBrCode.Text.ToUpper().Trim();
                createbranch[1] = new SqlParameter("@BrName", SqlDbType.VarChar, 100);
                createbranch[1].Value = txtstoreName.Text; ;
                createbranch[2] = new SqlParameter("@Contactperson", SqlDbType.VarChar, 100);
                createbranch[2].Value = txtcontctperson.Text.Trim();
                createbranch[3] = new SqlParameter("@address", SqlDbType.VarChar, 500);
                createbranch[3].Value = txtAddress.Text.Trim();
                createbranch[4] = new SqlParameter("@countryid", SqlDbType.Int);
                if (ddlcountry.SelectedIndex <= 0)
                {
                    createbranch[4].Value = 0;
                }
                else
                {
                    createbranch[4].Value = Convert.ToInt32(ddlcountry.SelectedValue);
                }
                createbranch[5] = new SqlParameter("@stateid", SqlDbType.Int);
                if (ddlstate.SelectedIndex <= 0)
                {
                    createbranch[5].Value = 0;
                }
                else
                {
                    createbranch[5].Value = Convert.ToInt32(ddlstate.SelectedValue);
                }
                createbranch[6] = new SqlParameter("@cityid", SqlDbType.Int);
                if (ddlcity.SelectedIndex <= 0)
                {
                    createbranch[6].Value = 0;
                }
                else
                {
                    createbranch[6].Value = Convert.ToInt32(ddlcity.SelectedValue);
                }
                createbranch[7] = new SqlParameter("@pincode", SqlDbType.VarChar, 50);
                if (txtbxpincode.Text == "")
                {
                    createbranch[7].Value = " ";
                }
                else
                {
                    createbranch[7].Value = txtbxpincode.Text;
                }
                createbranch[8] = new SqlParameter("@mobile", SqlDbType.VarChar, 50);
                if (txtmobile.Text == "")
                {
                    createbranch[8].Value = " ";
                }
                else
                {
                    createbranch[8].Value = txtmobile.Text;
                }
                createbranch[9] = new SqlParameter("@phone", SqlDbType.VarChar, 50);
                if (txtphone.Text == "")
                {
                    createbranch[9].Value = " ";
                }
                else
                {
                    createbranch[9].Value = txtphone.Text.Trim();
                }
                createbranch[10] = new SqlParameter("@fax", SqlDbType.VarChar, 50);
                if (txtfax.Text == "")
                {
                    createbranch[10].Value = " ";
                }
                else
                {
                    createbranch[10].Value = txtfax.Text.Trim();
                }
                createbranch[11] = new SqlParameter("@emailid", SqlDbType.VarChar, 50);
                if (txtemail.Text == "")
                {
                    createbranch[11].Value = "";
                }
                else
                {
                    createbranch[11].Value = txtemail.Text.Trim();
                }
                createbranch[12] = new SqlParameter("@Franchisee", SqlDbType.Int);
                createbranch[12].Value = Convert.ToInt16(radlogid.SelectedValue.ToString());

                createbranch[13] = new SqlParameter("@isActive", SqlDbType.Bit);
                if (RadioButtonList1.SelectedIndex > -1)
                {
                    createbranch[13].Value = Convert.ToInt16(RadioButtonList1.SelectedValue);
                }
                else
                {
                    createbranch[13].Value = 1;
                }

                createbranch[14] = new SqlParameter("@isdeleted", SqlDbType.Bit);
                createbranch[14].Value = 0;
                createbranch[15] = new SqlParameter("@reportname", SqlDbType.VarChar, 20);
                createbranch[15].Value = "Update";
                createbranch[16] = new SqlParameter("@intResult", SqlDbType.Int);
                createbranch[16].Direction = ParameterDirection.Output;
                createbranch[17] = new SqlParameter("@brid", SqlDbType.Int);
                createbranch[17].Value = branchid;
                createbranch[18] = new SqlParameter("@TIN", SqlDbType.VarChar, 100);
                createbranch[18].Value = txttinno.Text.Trim();
                createbranch[19] = new SqlParameter("@districtid", SqlDbType.Int);
                if (ddldistrict.SelectedIndex <= 0)
                {
                    createbranch[19].Value = 0;
                }
                else
                {
                    createbranch[19].Value = Convert.ToInt32(ddldistrict.SelectedValue);
                }

                createbranch[20] = new SqlParameter("@LBWid", SqlDbType.BigInt);

                if (chklbw.Checked == true)
                {

                    createbranch[20].Value = Convert.ToInt64(ddllbw.SelectedValue);
                }
                else
                {
                    createbranch[20].Value = 0;
                }

                int result1 = objDUT.ExecuteSqlSP(createbranch, strsql);

                try
                {
                    if (result1 > 0)
                    {
                        FIELDSET1.Visible = false;
                        if (radlogid.SelectedValue == "0")
                        {
                            lblMsg.Text = "Branch Updated Succesfully !!";
                        }
                        else if (radlogid.SelectedValue == "1")
                        {
                            lblMsg.Text = "Franchise Updated Succesfully !!";

                        }
                        else
                        {
                            lblMsg.Text = "WareHouse Updated Succesfully !!";

                        }
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        ClientScript.RegisterStartupScript(this.GetType(), "HideLabel", "<script type=\"text/javascript\">setTimeout(\"document.getElementById('" + lblMsg.ClientID + "').style.display='none'\",5000)</script>");
                       
                    }
                    else
                    {

                        lblMsg.Text = "Please Retry";
                        
                    }
                }
                catch
                {
                    lblMsg.Text = "Some Error. Please Retry After Some Time";
                }
                finally
                {
                    con.Close();
                }
                 
            }

        }
        catch (Exception ex)
        {
            lblMsg.Text = ex.Message;
        }

    }
    protected void Button4_Click(object sender, ImageClickEventArgs e)
    {    //ImageButton2.Visible = true;
        txtAddress.Text = "";
        txtbxpincode.Text = "";
        txtcontctperson.Text = "";
        txtemail.Text = "";
        txtfax.Text = "";
        txtmobile.Text = "";
        txtphone.Text = "";
        txtstoreName.Text = "";

        lblMsg.Text = "";
        ddlcountry.SelectedIndex = 0;


        FIELDSET1.Visible = false;



    }


    protected string Getno()
    {
        ++i;
        return i.ToString();

    }


    public int CurrentPageD
    {
        get
        {
            // look for current page in ViewState
            object o = this.ViewState["_CurrentPageD"];
            if (o == null)
                return 0; // default page index of 0
            else
                return (int)o;
        }

        set
        {
            this.ViewState["_CurrentPageD"] = value;
        }
    }

    protected string Getno1()
    {
        ++iD;
        return iD.ToString();

    }

    protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlstate.SelectedIndex > 0)
        {
            int stateid = Convert.ToInt32(ddlstate.SelectedValue);
            binddistrict(stateid);
            //ddldistrict.Focus();
        }
    }

    protected void ddldistrict_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddldistrict.SelectedIndex > 0)
        {
            int stateid = Convert.ToInt32(ddldistrict.SelectedValue);
            bindCity(stateid);
            ddldistrict.Focus();
        }

    }

    protected void ddlcity_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtbxpincode.Text = Convert.ToString(objDUT.GetScalar("select pincode from city where ctid=" + ddlcity.SelectedValue + ""));
        txtbxpincode.Focus();
    }
    protected void ddlcountry_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlcountry.SelectedIndex > 0)
        {
            int cid = Convert.ToInt32(ddlcountry.SelectedValue);
            bindstate(cid);
        }
    }


    protected void Button1_Click(object sender, ImageClickEventArgs e)
    {
        FIELDSET1.Visible = true;

        radlogid.Enabled = false;
        btUpdate.Visible = false;
        ddlcountry.SelectedValue = "96";
        bindstate(96);

        lblMsg.Text = "";

        txtBrCode.Focus();


    }

   
}