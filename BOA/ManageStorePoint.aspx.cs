using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_ManageStorePoints2 : System.Web.UI.Page
{
    private int i = 0, iD = 0, stid = 0;
    private string couid;
    private DataUtility objDUT = new DataUtility();
    private SqlDataReader sdr;
    private SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    private DataUtility_Service objDUT_Service = new DataUtility_Service();
    private SqlCommand com = new SqlCommand();
    private int roleID;
    private String err;
    private SqlTransaction trans1, trans2;
    private int result1, result2, finalResult;
    private DataTable dtMEM = new DataTable();

    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"];

        if (Session["RoleID"] != null)
        {
            roleID = int.Parse(Session["RoleID"].ToString());
        }
        else
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                if (Request.QueryString[0] == "0")
                {
                    TRParent.Visible = true;
                    trontinno.Visible = true;
                    radlogid.SelectedValue = "0";
                    ViewState["franchisee"] = "0";
                    lbcode.Text = "Branch Code";
                    manageHeading.Text = "Manage Branch";
                    lblpointname.Text = "Branch Name";
                    txtcreval.Enabled = true;
                }
                if (Request.QueryString[0] == "1")
                {
                    txtcommission.Enabled = true;
                   // ddFranchisee.Enabled = false;
                    TRParent.Visible = true;
                    trontinno.Visible = true;
                    radlogid.SelectedValue = "1";
                    ViewState["franchisee"] = "1";
                    lbcode.Text = "Franchisee Code";
                    manageHeading.Text = "Manage Franchisee";
                    lblpointname.Text = "Franchisee Name";
                    txtcreval.Enabled = true;
                    F1.Visible = false;
                    F2.Visible = false;
                    F3.Visible = false;
                }
                if (Request.QueryString[0] == "2")
                {
                    txtcommission.Enabled = false;
                    txtbillingValue.Enabled = false;
                    TRParent.Visible = false;
                    trontinno.Visible = false;
                    radlogid.SelectedValue = "2";
                    ViewState["franchisee"] = "2";
                    lbcode.Text = "Warehouse Code";
                    manageHeading.Text = "Manage Warehouse";
                    lblpointname.Text = "Warehouse Name";
                    txtcreval.Enabled = false;
                }
                if (Request.QueryString[0] == "3")
                {
                    txtcommission.Enabled = false;
                    TRParent.Visible = false;
                    trontinno.Visible = false;
                    radlogid.SelectedValue = "3";
                    ViewState["franchisee"] = "3";
                    lbcode.Text = "CNF Code";
                    manageHeading.Text = "Manage CNF";
                    lblpointname.Text = "CNF Name";
                    txtcreval.Enabled = true;
                }
                if (Request.QueryString[0] == "4")
                {
                    txtcommission.Enabled = true;
                  //  ddFranchisee.Enabled = false;
                    TRParent.Visible = true;
                    trontinno.Visible = false;
                    radlogid.SelectedValue = "4";
                    ViewState["franchisee"] = "4";
                    lbcode.Text = "Mini Franchisee Code";
                    manageHeading.Text = "Manage Mini Franchisee";
                    lblpointname.Text = "Mini Franchisee";
                    txtcreval.Enabled = true;
                }
            }
            else
            {
                Response.Redirect("~/BOA/managestorepoint.aspx?id=Branch");
            }
            bindCNF(0);
            FIELDSET1.Visible = false;
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            bindCountry();
            bindLoccalbasket();
            BindData(this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());
            btCreate.Focus();
        }
    }

    protected void bindCNF(int id)
    {
        string query = "";
        if (id > 0)
        {
            query = " Select BRID, BrName=Brname+' ('+Brcode+')' from branch_master where Franchisee=3 and BrActive=1 and isnull(ParentID,0)=0 and brid='" + id + "' order by Brname";
        }
        else
        {
            query = "Select BRID, BrName=Brname+' ('+Brcode+')' from branch_master where Franchisee=3 and BrActive=1 and isnull(ParentID,0)=0 order by Brname";
        }

        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddCNF.DataSource = dt;
            ddCNF.DataValueField = "BRID";
            ddCNF.DataTextField = "BrName";
            ddCNF.DataBind();
        }
        ddCNF.Items.Insert(0, new ListItem("-- CNF --", "0"));
        /****/
        int fran = 0;// Convert.ToInt32(ddCNF.SelectedValue);
        bindfranchisee(fran);
    }

    private string tinno = Guid.NewGuid().ToString();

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
        ddlcountry.Items.Insert(0, new ListItem("--Country--", "0"));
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
            //ddlcity.DataSource = dtcity;
            //ddlcity.DataTextField = "cityname";
            //ddlcity.DataValueField = "ctid";
            //ddlcity.DataBind();
            //ddlcity.Items.Insert(0, new ListItem("--City--"));
        }
    }

    protected void BindData(string pSize, string cPage)
    {
        string procedurename = "Usp_BranchDetails";
        SqlParameter[] input = new SqlParameter[2];
        input[0] = new SqlParameter("@BrId", SqlDbType.BigInt);
        input[0].Value = Convert.ToInt64(0);
        input[1] = new SqlParameter("@franchise", SqlDbType.BigInt);
        input[1].Value = Convert.ToInt64(ViewState["franchisee"]);

        DataTable ds = objDUT.GetDataTableSP(input, procedurename);
        //DataSet ds = objDUT.GetDataSet(q);
        //this.ViewState["q"] = q;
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

            //------Enable ------------

            //imgFirst.Enabled = !objPds.IsFirstPage;
            //imgPre.Enabled = !objPds.IsFirstPage;
            //imgLast.Enabled = !objPds.IsLastPage;
            //imgNext.Enabled = !objPds.IsLastPage;

            //-----------------------

            //ImageButton2.Visible = true;
            StateGrid.DataSource = ds;
            StateGrid.DataBind();
            GridView1.DataSource = ds;
            GridView1.DataBind();
            lblStatus.Text = "";
        }
        else
        {
            //ImageButton2.Visible = false;
            StateGrid.Visible = false;
            GridView1.Visible = false;
            lblMsg.Text = "Record Not Available";
            lblStatus.Text = "";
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
        if (radlogid.SelectedValue == "4" || radlogid.SelectedValue == "1")
        {
            if (ddCNF.SelectedValue == "0")
            {
                lblMsg.Text = "Please select MSS/DSS !";
                ddCNF.Focus();
                return false;
            }
            //if (ddFranchisee.Enabled == true)
            //{
            //    if (ddFranchisee.SelectedIndex == 0)
            //    {
            //        lblMsg.Text = "Please select Franchisee!";
            //        ddFranchisee.Focus();
            //        return false;
            //    }
            //}
        }
        if (txtBrCode.Text.Trim() == "")
        {
            lblMsg.Text = "Enter Mini Franchisee Code!";
            txtBrCode.Focus();
            return false;
        }
        if (txtstoreName.Text == "")
        {
            lblMsg.Text = "Enter Mini Franchisee Name!";
            txtstoreName.Focus();
            return false;
        }
        if (txtcontctperson.Text == "")
        {
            lblMsg.Text = "Enter Contact Person Name!";
            txtcontctperson.Focus();
            return false;
        }
        if (txtAddress.Text == "")
        {
            lblMsg.Text = "Please Enter Address!";
            txtAddress.Focus();
            return false;
        }

        if (ddlcountry.SelectedIndex <= 0)
        {
            lblMsg.Text = "Select Country!";
            ddlcountry.Focus();
            return false;
        }
        if (ddlstate.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Province!";
            ddlstate.Focus();
            return false;
        }
        //if (ddldistrict.SelectedIndex == 0)
        //{
        //    lblMsg.Text = "Select District!";
        //    ddldistrict.Focus();
        //    return false;
        //}
        //if (ddlcity.SelectedIndex == 0)
        //{
        //    lblMsg.Text = "Select City!";
        //    ddlcity.Focus();
        //    return false;
        //}

        if (txtbxpincode.Text.Trim() == "")
        {
            lblMsg.Text = "Please Enter valid zip code !";
            txtbxpincode.Focus();
            return false;
        }
        if (txtmobile.Text.Trim() == "")
        {
            lblMsg.Text = "Please enter mobile no.!";
            txtmobile.Focus();
            return false;
        }
        if (txtmobile.Text.Trim().Length < 10)
        {
            lblMsg.Text = "Please valid mobile no.!";
            txtmobile.Focus();
            return false;
        }

        if (radlogid.SelectedValue.Trim() == "3")
        {
            if (txttinno.Text.Trim() == "")
            {
                lblMsg.Text = "Please enter GST No";
                txttinno.Focus();
                return false;
            }
            if (txttinno.Text.Trim() == "0")
            {
                lblMsg.Text = "Enter valid GST No";
                txttinno.Focus();
                return false;
            }
        }
        if (txtcreval.Text.Trim() == "")
        {
            lblMsg.Text = "Please Enter Credit Value!";
            txtcreval.Focus();
            return false;
        }
        int Rval = 0;
        if (radlogid.SelectedValue.Trim() == "1")
        {
            Rval = 1;
        }
        if (radlogid.SelectedValue.Trim() == "3")
        {
            Rval = 1;
        }
        if (radlogid.SelectedValue.Trim() == "2")
        {
            Rval = 2;
        }
        if (Rval == 0)
        {
            if (txtcommission.Text.Trim() == "")
            {
                lblMsg.Text = "Please enter delivery commission!";
                txtcommission.Focus();
                return false;
            }
            //else if (Convert.ToDouble(txtcommission.Text.Trim()) <= 0)
            //{
            //    //lblMsg.Text = "Delivery commission should be greater then 0!";
            //    //txtcommission.Focus();
            //    //return false;
            //}
            else
            {
                if (Convert.ToDecimal(txtcommission.Text.Trim()) >= 100)
                {
                    lblMsg.Text = "Delivery commission must be less than 100!";
                    txtcommission.Focus();
                    return false;
                }
            }
        }
        if (Rval != 2)
        {
            if (txtbillingValue.Text.Trim() == "")
            {
                lblMsg.Text = "Please enter billing value!";
                txtbillingValue.Focus();
                return false;
            }
        }
        if (txtrefID.Text == "" || txtrefID.Text == "0")
        {
            txtrefID.Text = "N/A";
            hiddRegno.Value = "0";
        }
        else
        {
            dtMEM = objDUT_Service.GetDataTable("select Name=mm.fname+mm.lname,mm.regno from member_master mm, member_login ml where mm.regno=ml.regno and mm.active=1 and ml.loginid='" + txtrefID.Text + "'");
            if (dtMEM.Rows.Count > 0)
            {
            }
            else
            {
                lblMsg.Text = "Invalid ID";
                txtrefID.Focus();
                return false;
            }
        }

        lblMsg.Text = "";
        lblMsg.ForeColor = System.Drawing.Color.Green;
        return true;
    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

    protected void btSave_Click(object sender, EventArgs e)
    {
        if (txtBrCode.Text.Trim() == "")
        {
            lblMsg.Text = "Enter Logistics Code !!";
        }
        else
        {
            string quer = "Select count(BrCode) from Branch_master where BrCode='" + txtBrCode.Text + "'";
            int Code = Convert.ToInt32(objDUT.GetScalar(quer).ToString());
            if (Code > 0)
            {
                lblMsg.Text = "Store point code already exist !!";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }
        }
        if (validateentries())
        {
            string strsql = "Usp_Branchmaster";

            string ddd = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            SqlParameter[] createbranch = new SqlParameter[30];
            createbranch[0] = new SqlParameter("@BrCode", SqlDbType.VarChar, 50);
            createbranch[0].Value = txtBrCode.Text.ToUpper().Trim();
            createbranch[1] = new SqlParameter("@BrName", SqlDbType.VarChar, 100);
            createbranch[1].Value = txtstoreName.Text.Trim(); ;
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
            createbranch[6] = new SqlParameter("@districtid", SqlDbType.Int);
            if (ddldistrict.SelectedIndex <= 0)
            {
                createbranch[6].Value = 7;
            }
            else
            {
                createbranch[6].Value = Convert.ToInt32(ddldistrict.SelectedValue);
            }
            createbranch[7] = new SqlParameter("@cityid", SqlDbType.Int);
            if (ddlcity.Text == "")
            {
                createbranch[7].Value = 0;
            }
            else
            {
                createbranch[7].Value = 0;// Convert.ToInt32(ddlcity.SelectedValue);
            }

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
            if (radlogid.SelectedValue == "")
            {
                createbranch[13].Value = 0;
            }
            else
            {
                createbranch[13].Value = Convert.ToInt16(radlogid.SelectedValue.ToString());
            }
            //createbranch[13] = new SqlParameter("@Franchisee", SqlDbType.Int);

            createbranch[14] = new SqlParameter("@isActive", SqlDbType.Bit);
            if (RadioButtonList1.SelectedIndex > -1)
            {
                createbranch[14].Value = Convert.ToInt16(RadioButtonList1.SelectedValue);
            }
            else
            {
                createbranch[14].Value = 1;
            }

            createbranch[15] = new SqlParameter("@isdeleted", SqlDbType.Bit);
            createbranch[15].Value = 0;
            createbranch[16] = new SqlParameter("@reportname", SqlDbType.VarChar, 20);
            createbranch[16].Value = "Insert";

            createbranch[17] = new SqlParameter("@TIN", SqlDbType.VarChar, 100);
            createbranch[17].Value = txttinno.Text.Trim();

            createbranch[18] = new SqlParameter("@intResult", SqlDbType.Int);
            createbranch[18].Direction = ParameterDirection.Output;
            createbranch[19] = new SqlParameter("@LBWid", SqlDbType.BigInt);

            if (chklbw.Checked == true)
            {
                createbranch[19].Value = Convert.ToInt64(ddllbw.SelectedValue);
            }
            else
            {
                createbranch[19].Value = 0;
            }

            createbranch[20] = new SqlParameter("@CreditValue", SqlDbType.Money, 0);
            createbranch[20].Value = txtcreval.Text.Trim();

            createbranch[21] = new SqlParameter("@ParentID", SqlDbType.BigInt);
            createbranch[23] = new SqlParameter("@OffLineMode", SqlDbType.BigInt);
            if (radlogid.SelectedValue == "3")
            {
                createbranch[21].Value = 0;
                createbranch[23].Value = 1;
            }
            else if (radlogid.SelectedValue == "1")
            {
                createbranch[21].Value = Convert.ToInt64(ddCNF.SelectedValue);
                createbranch[23].Value = 1;
            }
            else if (radlogid.SelectedValue == "4")
            {
                createbranch[23].Value = 0;
                if (ddCNF.SelectedIndex > 0)
                    createbranch[21].Value = Convert.ToInt64(ddCNF.SelectedValue);
                if (ddFranchisee.SelectedIndex > 0)
                    createbranch[21].Value = Convert.ToInt64(ddFranchisee.SelectedValue);
            }
            else if (radlogid.SelectedValue == "0")
            {
                createbranch[21].Value = Convert.ToInt64(ddFranchisee.SelectedValue);
                createbranch[23].Value = 0;
            }
            createbranch[22] = new SqlParameter("@commission", SqlDbType.Money, 0);
            createbranch[22].Value = txtcommission.Text.Trim();
            createbranch[24] = new SqlParameter("@BillingValues", SqlDbType.Money, 0);
            createbranch[24].Value = txtbillingValue.Text.Trim();
            createbranch[25] = new SqlParameter("@Refregno", SqlDbType.BigInt, 0);
            createbranch[25].Value = hiddRegno.Value;
            if (txtRefstartDate.Text != "")
            {
                createbranch[26] = new SqlParameter("@RefstartDate", SqlDbType.DateTime);
                createbranch[26].Value = dateformat(txtRefstartDate.Text);
            }
            else
            {
                createbranch[26] = new SqlParameter("@RefstartDate", SqlDbType.DateTime);
                createbranch[26].Value = IndianTime.GetIndianTime();// dateformat(IndianTime.GetIndianTime().ToString());
            }
            if (txtRefendDate.Text != "")
            {
                createbranch[27] = new SqlParameter("@RefendDate", SqlDbType.DateTime);
                createbranch[27].Value = dateformat(txtRefendDate.Text);
            }
            else
            {
                createbranch[27] = new SqlParameter("@RefendDate", SqlDbType.DateTime);
                createbranch[27].Value = IndianTime.GetIndianTime();// IndianTime.GetIndianTime();
            }
            createbranch[28] = new SqlParameter("@password", SqlDbType.VarChar, 50);
            createbranch[28].Value = txtpasword.Text;
            createbranch[29] = new SqlParameter("@oCity", SqlDbType.VarChar, 100);
            createbranch[29].Value = ddlcity.Text.Trim();
            int result1 = objDUT.ExecuteSqlSP(createbranch, strsql);
            if (result1 > 0)
            {
                //FIELDSET1.Visible = false;
                if (radlogid.SelectedValue == "0")
                {
                }
                else if (radlogid.SelectedValue == "1")
                {
                    lblMsg.Text = "Franchisee Created Succesfully !!";
                }
                else if (radlogid.SelectedValue == "3")
                {
                    lblMsg.Text = "CNF Created Succesfully !!";
                }
                else if (radlogid.SelectedValue == "4")
                {
                    lblMsg.Text = "Mini Franchisee Created Succesfully !!";
                }
                else if (radlogid.SelectedValue == "2")
                {
                    lblMsg.Text = "Warehouse Created Succesfully !!";
                }
                else
                {
                    lblMsg.Text = "Branch Created Succesfully !!";
                }

                lblMsg.ForeColor = System.Drawing.Color.Green;
                //ClientScript.RegisterStartupScript(this.GetType(), "HideLabel", "<script type=\"text/javascript\">setTimeout(\"document.getElementById('" + lblMsg.ClientID + "').style.display='none'\",5000)</script>");
                Refresh();
                btSave.Enabled = false;
                btCreate.Enabled = true;
                btCreate.Visible = true;
                lblStatus.Text = "";
            }
            else
            {
                trans1.Rollback();
                lblMsg.Text = "Please Retry";
                lblStatus.Text = "";
            }
            BindData(this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());
        }
        ClientScript.RegisterStartupScript(this.GetType(), "HideLabel", "<script type=\"text/javascript\">setTimeout(\"document.getElementById('" + lblMsg.ClientID + "').style.display='none'\",5000)</script>");
    }

    protected void Refresh()
    {
        ddCNF.SelectedIndex = 0;
        try
        {
            ddFranchisee.SelectedIndex = 0;
        }
        catch
        {
        }

        txtBrCode.Text = "";
        txtstoreName.Text = "";
        txtcontctperson.Text = "";
        txtAddress.Text = "";
        ddlstate.SelectedIndex = 0;
        ddldistrict.Items.Clear();
        ddldistrict.Items.Insert(0, new ListItem("---- District ----", "0"));
        ddlcity.Text = "";
        //ddlcity.Items.Insert(0, new ListItem("---- City ----", "0"));
        txtbxpincode.Text = "";
        txtphone.Text = "";
        txtmobile.Text = "";
        txtfax.Text = "";
        txtemail.Text = "";
        txttinno.Text = "";
        txtcreval.Text = "";
        txtcommission.Text = "";
        txtrefID.Text = "0";
        txtrefname.Text = "";
        txtRefstartDate.Text = "";
        txtRefendDate.Text = "";
    }

    protected void Button3_Click(object sender, EventArgs e)
    {
        radlogid.Enabled = false;
        try
        {
            if (validateentries())
            {
                int branchid = Convert.ToInt32(ViewState["brid"].ToString());
                string strsql = "Usp_Branchmaster";

                SqlParameter[] createbranch = new SqlParameter[30];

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
                if (ddlcity.Text == "")
                {
                    createbranch[6].Value = 0;
                }
                else
                {
                    createbranch[6].Value = 0;// Convert.ToInt32(ddlcity.SelectedValue);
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
                if (radlogid.SelectedValue == "")
                {
                    createbranch[12].Value = 0;
                }
                else
                {
                    createbranch[12].Value = Convert.ToInt16(radlogid.SelectedValue.ToString());
                }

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
                    createbranch[19].Value = 7;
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
                createbranch[21] = new SqlParameter("@CreditValue", SqlDbType.Money, 0);
                createbranch[21].Value = txtcreval.Text.Trim();

                createbranch[22] = new SqlParameter("@ParentID", SqlDbType.BigInt);

                createbranch[23] = new SqlParameter("@OffLineMode", SqlDbType.BigInt);
                if (radlogid.SelectedValue == "3")
                {
                    createbranch[22].Value = 0;
                    createbranch[23].Value = 1;
                }
                else if (radlogid.SelectedValue == "1")
                {
                    createbranch[22].Value = Convert.ToInt64(ddCNF.SelectedValue);
                    createbranch[23].Value = 0;
                }
                else if (radlogid.SelectedValue == "4")
                {
                    createbranch[23].Value = 0;
                    if (ddCNF.SelectedIndex > 0)
                        createbranch[22].Value = Convert.ToInt64(ddCNF.SelectedValue);
                    if (ddFranchisee.SelectedIndex > 0)
                        createbranch[22].Value = Convert.ToInt64(ddFranchisee.SelectedValue);
                }
                else if (radlogid.SelectedValue == "0")
                {
                    createbranch[22].Value = Convert.ToInt64(0);
                    createbranch[23].Value = 0;
                }

                createbranch[24] = new SqlParameter("@commission", SqlDbType.Money, 0);
                createbranch[24].Value = txtcommission.Text.Trim();
                createbranch[25] = new SqlParameter("@BillingValues", SqlDbType.Money, 0);
                createbranch[25].Value = txtbillingValue.Text.Trim();
                createbranch[26] = new SqlParameter("@password", SqlDbType.VarChar, 50);
                createbranch[26].Value = txtpasword.Text;
                if (txtRefstartDate.Text != "")
                {
                    createbranch[27] = new SqlParameter("@RefstartDate", SqlDbType.DateTime);
                    createbranch[27].Value = dateformat(txtRefstartDate.Text);
                }
                else
                {
                    createbranch[27] = new SqlParameter("@RefstartDate", SqlDbType.DateTime);
                    createbranch[27].Value = IndianTime.GetIndianTime().ToString();
                }
                if (txtRefendDate.Text != "")
                {
                    createbranch[28] = new SqlParameter("@RefendDate", SqlDbType.DateTime);
                    createbranch[28].Value = dateformat(txtRefendDate.Text);
                }
                else
                {
                    createbranch[28] = new SqlParameter("@RefendDate", SqlDbType.DateTime);
                    createbranch[28].Value = IndianTime.GetIndianTime();
                }

                createbranch[29] = new SqlParameter("@oCity", SqlDbType.VarChar,100);
                createbranch[29].Value = ddlcity.Text.Trim();


                int result1 = objDUT.ExecuteSqlSP(createbranch, strsql);

                try
                {
                    if (result1 > 0)
                    {
                        FIELDSET1.Visible = false;
                        if (radlogid.SelectedValue == "0")
                        {
                        }
                        else if (radlogid.SelectedValue == "1")
                        {
                            lblMsg.Text = "CNF Updated Succesfully !!";
                        }
                        else if (radlogid.SelectedValue == "3")
                        {
                            lblMsg.Text = "MSS/DSS Updated Succesfully !!";
                        }
                        else if (radlogid.SelectedValue == "4")
                        {
                            lblMsg.Text = "Record Updated Succesfully !!";
                        }
                        else if (radlogid.SelectedValue == "2")
                        {
                            lblMsg.Text = "WareHouse Updated Succesfully !!";
                        }
                        else
                        {
                            lblMsg.Text = "Branch Updated Succesfully !!";
                        }

                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        ClientScript.RegisterStartupScript(this.GetType(), "HideLabel", "<script type=\"text/javascript\">setTimeout(\"document.getElementById('" + lblMsg.ClientID + "').style.display='none'\",5000)</script>");
                        btCreate.Visible = true;
                        btCreate.Enabled = true;
                    }
                    else
                    {
                        lblMsg.Text = "Please Retry";
                        lblStatus.Text = "";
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
                BindData(this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());
            }
        }
        catch (Exception ex)
        {
            lblMsg.Text = ex.Message;
        }
    }

    protected void Button4_Click(object sender, EventArgs e)
    {
        txtAddress.Text = "";
        txtbxpincode.Text = "";
        txtcontctperson.Text = "";
        txtemail.Text = "";
        txtfax.Text = "";
        txtmobile.Text = "";
        txtphone.Text = "";
        txtstoreName.Text = "";
        lblStatus.Text = "";
        lblMsg.Text = "";
        ddlcountry.SelectedIndex = 0;
        btCreate.Visible = true;
        btCreate.Enabled = true;
        FIELDSET1.Visible = false;
        btSave.Enabled = true;
        Refresh();
    }

    protected string Getno()
    {
        ++i;
        return i.ToString();
    }

    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        string cName = e.CommandName.ToString();

        int branchid = Convert.ToInt32(e.CommandArgument.ToString());
        if (cName == "Edit")
        {
            bindCNF(12);
            txtBrCode.Enabled = false;
            btCreate.Visible = false;
            FIELDSET1.Visible = true;
            radlogid.Enabled = false;
            lblStatus.Text = "Updation";
            btSave.Visible = false;
            btUpdate.Visible = true;
            btCreate.Enabled = false;

            //==================

            try
            {
                this.ViewState["brid"] = branchid;
                lblMsg.Text = "";
                string procedurename = "Usp_BranchDetails";
                SqlParameter[] input = new SqlParameter[2];
                input[0] = new SqlParameter("@brid", SqlDbType.BigInt);
                input[0].Value = Convert.ToInt64(branchid);
                input[1] = new SqlParameter("@franchise", SqlDbType.BigInt);
                input[1].Value = Convert.ToInt64(0);
                DataTable ds = objDUT.GetDataTableSP(input, procedurename);
                if (ds.Rows.Count > 0)
                {
                    //ddCNF.Enabled = false;
                    //ddFranchisee.Enabled = false;

                    if (radlogid.SelectedValue == "1")
                    {
                        if (radlogid.SelectedValue == "1")
                        {
                            ddCNF.SelectedValue = ds.Rows[0]["parentid"].ToString();
                        }
                        else
                        { ddCNF.SelectedValue = ds.Rows[0]["MparentId"].ToString(); }

                        if (Convert.ToString(Request.QueryString[0]) == "4")
                        {
                            bindfranchisee(Convert.ToInt32(ds.Rows[0]["MparentId"].ToString()));
                        }
                    }
                    else if (radlogid.SelectedValue != "1")
                    {
                        if (Convert.ToInt32(ds.Rows[0]["MparentId"].ToString()) > 0)
                        {
                            bindfranchisee(Convert.ToInt32(ds.Rows[0]["MparentId"].ToString()));
                            //ddFranchisee.SelectedValue = ds.Rows[0]["parentid"].ToString();
                            bindfranchisee(Convert.ToInt32(ds.Rows[0]["MparentId"].ToString()));
                            bindCNF(Convert.ToInt32(ds.Rows[0]["MparentId"].ToString()));
                            //ddCNF.SelectedValue = ds.Rows[0]["MparentId"].ToString();
                        }
                        else
                        {
                            bindCNF(Convert.ToInt32(ds.Rows[0]["parentid"].ToString()));
                        }
                    }

                    txtcommission.Text = String.Format("{0:f}", Convert.ToDouble(ds.Rows[0]["Commission"].ToString()));
                    txtbillingValue.Text = String.Format("{0:f}", Convert.ToDouble(ds.Rows[0]["BillingValues"].ToString()));
                    txtcreval.Text = String.Format("{0:f}", Convert.ToDouble(ds.Rows[0]["CreditValue"].ToString()));
                    txtBrCode.Text = ds.Rows[0]["BrCode"].ToString();
                    txtstoreName.Text = ds.Rows[0]["BrName"].ToString();
                    txtphone.Text = ds.Rows[0]["LandLineNo"].ToString();
                    txtmobile.Text = ds.Rows[0]["mobileNo"].ToString();
                    txtfax.Text = ds.Rows[0]["fax"].ToString();
                    txtemail.Text = ds.Rows[0]["emailid"].ToString();
                    txtcontctperson.Text = ds.Rows[0]["contactperson"].ToString();
                    txtbxpincode.Text = ds.Rows[0]["pincode"].ToString();
                    txtAddress.Text = ds.Rows[0]["braddress"].ToString();
                    txtpasword.Text = ds.Rows[0]["password"].ToString();
                    //if (ds.Rows[0]["RefLoginID"]!="")
                    //{
                    //    txtrefID.Text = ds.Rows[0]["RefLoginID"].ToString();
                    //}
                    //else
                    //{
                       txtrefID.Text = "0";
                    //}

                    //txtRefstartDate.Text =string.Format("{0:dd/MM/yyyy}", ds.Rows[0]["RefstartDate"]);
                    //txtRefendDate.Text =string.Format("{0:dd/MM/yyyy}", ds.Rows[0]["RefendDate"]);
                    txtRefendDate.Enabled = false;
                    txtRefstartDate.Enabled = false;

                    //dtMEM = objDUT_Service.GetDataTable("select Name=mm.fname+mm.lname,mm.regno,ml.loginid from member_master mm, member_login ml where mm.regno=ml.regno and mm.active=1 and mm.regno='" + ds.Rows[0]["Refregno"].ToString() + "'");
                    //if (dtMEM.Rows.Count > 0)
                    //{
                    //    txtrefname.Text = dtMEM.Rows[0]["Name"].ToString();
                    //    txtrefID.Enabled = false;

                    //    txtcounter.Text = Convert.ToInt32(objDUT.GetScalar("select count(*) from branch_master where refregno='" + ds.Rows[0]["Refregno"] + "'")).ToString();
                    //}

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
                    ddldistrict.SelectedValue = "0";// ds.Rows[0]["distid"].ToString();

                    // int distid = Convert.ToInt32(ds.Rows[0]["distid"].ToString());
                    // bindCity(distid);

                    ddlcity.Text = ds.Rows[0]["cityName"].ToString();

                    //radlogid.SelectedValue = ds.Rows[0]["Franchisee"].ToString();

                    string status = ds.Rows[0]["bractive"].ToString();
                    if (status.ToLower() == "active")
                    {
                        RadioButtonList1.SelectedIndex = 0;
                    }
                    else
                    {
                        RadioButtonList1.SelectedIndex = 1;
                    }
                    if (Convert.ToInt32(ds.Rows[0]["LBWID"].ToString()) > 0)
                    {
                        chklbw.Checked = true;
                        ddllbw.SelectedValue = ds.Rows[0]["LBWID"].ToString();
                        ddllbw.Enabled = true;
                    }
                }
            }
            catch
            { }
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
                lblStatus.Text = ex.Message;
            }
        }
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

    //protected void ddlcity_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    if (ddlcity.SelectedIndex > 0)
    //    {
    //        txtbxpincode.Text = Convert.ToString(objDUT.GetScalar("select pincode from city where ctid=" + ddlcity.SelectedValue + ""));
    //        txtbxpincode.Focus();
    //    }
    //}

    protected void ddlcountry_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlcountry.SelectedIndex > 0)
        {
            int cid = Convert.ToInt32(ddlcountry.SelectedValue);
            bindstate(cid);
        }
    }

    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        if (GridView1.Rows.Count > 0)
        {
            string filename = "StorePointDetails.xls";
            GridViewExportUtil.Export(filename, GridView1);
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        //ClientScript.RegisterStartupScript(this.GetType(), "HideLabel", "<script type=\"text/javascript\">setTimeout(\"document.getElementById('" + lblMsg.ClientID + "').style.display='none'\",5000)</script>");
        FIELDSET1.Visible = true;
        btCreate.Enabled = false;
        btCreate.Visible = false;
        radlogid.Enabled = false;
        btUpdate.Visible = false;
        ddlcountry.SelectedValue = "96";
        bindstate(96);
        lblStatus.Text = "Add New";
        lblMsg.Text = "";
        btSave.Visible = true;
    }

    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        //if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        //{
        //    Label lblrefid = (Label)e.Item.FindControl("lblrefid");
        //    HiddenField hidregno=(HiddenField)e.Item.FindControl("hidregno");

        //    //if(Convert.ToInt32(hidregno.Value)>0)
        //    //{
        //    //    string RefName = objDUT_Service.GetScalar("select loginid from member_login where regno='" + hidregno.Value + "'").ToString();
        //    //    lblrefid.Text = RefName;
        //    //}

        //}
    }

    protected void radlogid_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (radlogid.SelectedValue == "0")
        {
            lbcode.Text = "Branch";
            lblpointname.Text = "Branch Name";
            trontinno.Visible = true;
        }
        else if (radlogid.SelectedValue == "1")
        {
            lbcode.Text = "CNF";
            lblpointname.Text = "CNF Name";
            trontinno.Visible = true;
        }
        else if (radlogid.SelectedValue == "3")
        {
            lbcode.Text = "MSS/DSS";
            lblpointname.Text = "MSS/DSS Name";
            trontinno.Visible = true;
        }
        else if (radlogid.SelectedValue == "4")
        {
            lbcode.Text = "Stock Point";
            lblpointname.Text = "Stock Point";
            trontinno.Visible = true;
        }
        else
        {
            lbcode.Text = "WareHouse";
            lblpointname.Text = "Warehouse Name";
            trontinno.Visible = true;
        }
    }

    protected void ddCNF_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddCNF.SelectedIndex > 0)
        {
            if (radlogid.SelectedValue == "0" || radlogid.SelectedValue == "4")
            {
                int fran = Convert.ToInt32(ddCNF.SelectedValue);
                bindfranchisee(fran);
            }
        }
    }

    protected void bindfranchisee(int q)
    {
        string query = "Select BRID, BrName=Brname+' ('+Brcode+')' from branch_master where Franchisee=1 and BrActive=1 and ParentID=" + q + " order by Brname";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddFranchisee.Items.Clear();
            ddFranchisee.DataSource = dt;
            ddFranchisee.DataValueField = "BRID";
            ddFranchisee.DataTextField = "BrName";
            ddFranchisee.DataBind();
            ddFranchisee.Items.Insert(0, new ListItem("-- Franchisee --", "0"));
            //ddFranchisee.SelectedValue = "15";
        }
        else
        {
            dt.Dispose();
            ddFranchisee.DataSource = dt;
            ddFranchisee.DataBind();
            ddFranchisee.Items.Insert(0, new ListItem("-- Franchisee --", "0"));
           // ddFranchisee.SelectedValue = "15";
        }
    }

    protected void txtrefID_TextChanged(object sender, EventArgs e)
    {
        dtMEM = objDUT_Service.GetDataTable("select Name=mm.fname+mm.lname,mm.regno from member_master mm, member_login ml where mm.regno=ml.regno and mm.active=1 and ml.loginid='" + txtrefID.Text + "'");
        if (dtMEM.Rows.Count > 0)
        {
            txtrefname.Text = dtMEM.Rows[0]["Name"].ToString();
            hiddRegno.Value = dtMEM.Rows[0]["regno"].ToString();
            txtcounter.Text = objDUT.GetScalar("select count(*) from branch_master where Refregno='" + hiddRegno.Value + "'").ToString();
        }
        else
        {
            lblMsg.Text = "Invalid ID";
            txtrefID.Focus();
            return;
        }
    }

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> Getmember(string prefixText, int count)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString_Services"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                //string cmdText = "select top 10 regno,loginid from member_login where active=1  and loginid like @SearchText + '%' order by loginid";
                string str = "select top 10 ml.regno,ml.loginid,Name=mm.fname+'('+mm.lname+')' from member_login ml,member_master mm where mm.regno=ml.regno and ml.active=1  and ml.loginid like @SearchText + '%' order by ml.loginid";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                cmd.CommandText = str;
                cmd.Connection = conn;
                conn.Open();
                List<string> memberList = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        memberList.Add(sdr["loginid"].ToString());
                    }
                }
                conn.Close();
                return memberList;
            }
        }
    }
}