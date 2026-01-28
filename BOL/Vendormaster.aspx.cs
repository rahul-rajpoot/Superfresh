using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.IO;

public partial class sftware_Admin_Vendormaster : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    SqlConnection cnn = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlCommand cmd = new SqlCommand();
    SqlCommand cmd1;
    bool active;
    int i = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        string url = Request.Url.ToString();
        if (Session["User"] == null)
        {
            Response.Redirect("~/login.aspx?redirectUrl=" + url);
        }

        if (!IsPostBack)
        {
           
            this.ViewState["ps"] = 50;
            this.ViewState["_CurrentPage"] = 1;
         //   tbcreate.Visible = false;
            FillGrid();
            binddrop();
            binddrop1();

        }

    }
    protected void FillGrid()
    {

        string Q = @"select CreatedName=case when vm.createdby=0 then 'Super Admin' else br.brname+'('+br.brcode+')' end, vm.vid,isnull(vm.vTIN,'N/A') as vTIN, vm.vName,vm.contactperson, vm.oAddress,vm.opincode,vm.omobile,vm.ophone,vm.ofax,vm.oemail,vm.website,vm.caddress,vm.cpincode,vm.cmobile,vm.cphone,VActive=case when vm.isActive=1 then 'Active' else 'Deactive' end ,ocountryname=c.countryname,ostatename=s.statename,ocityname=ci.cityname,ccountryname=c1.countryname,cstatename=s1.statename,ccityname=ci1.cityname from 
                    vendor_master vm left outer join branch_master br on vm.createdby=br.brid,state s, city ci,country c,state s1, city ci1,country c1   where vm.ocid=c.cid and vm.osid=s.sid and vm.octid=ci.ctid and vm.ocid=c1.cid and vm.csid=s1.sid and vm.cctid=ci1.ctid order by vm.vid desc";
        DataTable dtVG = objDUT.GetDataTable(Q);
        if (dtVG.Rows.Count > 0)
        {
            StateGrid.DataSource = dtVG;
            StateGrid.DataBind();
            GridView1.DataSource = dtVG;
            GridView1.DataBind();
            tbcreate.Visible = true;
        }
        else
        {
            lblMsg.Text = "Record is not available !!";
            lblMsg.ForeColor = System.Drawing.Color.Red;
        }
    }
    protected void Button1_Click(object sender, ImageClickEventArgs e)
    {
       // tbcreate.Visible = true;
        productC.Visible = true;
        btUpdate.Visible = false;
        tbcreate.Visible = false;
        btSave.Visible = true;
        clear();
        binddrop();
        binddrop1();
    }
    protected void binddrop()
    {
        string SCountry = "select * from country where cActive=1 order by countryname ";
        DataTable dtC = objDUT.GetDataTable(SCountry);
        ddlcountry.DataSource = dtC;
        ddlcountry.DataTextField = "countryname";
        ddlcountry.DataValueField = "CID";
        ddlcountry.DataBind();
        ddlcountry.Items.Insert(0, "---Select Country---");
        ddlcountry.SelectedValue = "96";
        bindState(96);
    
    }
  
    protected void ddlcountry_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlcountry.SelectedIndex > 0)
        {
            bindState(Convert.ToInt32(ddlcountry.SelectedValue));
        }
    }  
    protected void bindState(int CID)
    {
        string SState = "select SID,Statename from state where CID=" + CID + " order by Statename";
        DataTable dtS = objDUT.GetDataTable(SState);
        ddlstate.DataSource = dtS;
        ddlstate.DataTextField = "Statename";
        ddlstate.DataValueField = "SID";
        ddlstate.DataBind();
        ddlstate.Items.Insert(0, "---Select State---");

    }
    private void binddistrict(int sid)
    {
        string query = "select distid,distname from district where active=1 and sid=" + ddlstate.SelectedValue + " order by distname";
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
    protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlstate.SelectedIndex > 0)
        {
            binddistrict(Convert.ToInt32(ddlstate.SelectedValue));
        }
    }
   
    protected void ddlcity_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlcity.SelectedIndex > 0)
        {
            txtpincode.Text = Convert.ToString(objDUT.GetScalar("select pincode from city where ctid="+ddlcity.SelectedValue+""));
        }
    }
    protected void ddldistrict_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddldistrict.SelectedIndex > 0)
        {
            bindCity(Convert.ToInt32(ddldistrict.SelectedValue));
        }
    }
    protected void bindCity(int SID)
    {
        string SState = "select CTID,Cityname from city where distid=" + SID + " order by Cityname";
        DataTable dtS = objDUT.GetDataTable(SState);
        ddlcity.DataSource = dtS;
        ddlcity.DataTextField = "Cityname";
        ddlcity.DataValueField = "CTID";
        ddlcity.DataBind();
        ddlcity.Items.Insert(0, "---Select City---");

    }

    protected void binddrop1()
    {
        string SCountry = "select * from country where cActive=1 order by countryname ";
        DataTable dtC = objDUT.GetDataTable(SCountry);
        ddlCCountry.DataSource = dtC;
        ddlCCountry.DataTextField = "countryname";
        ddlCCountry.DataValueField = "CID";
        ddlCCountry.DataBind();
        ddlCCountry.Items.Insert(0, "---Select Country---");
        ddlCCountry.SelectedValue = "96";
        bindState1(96);
    }
    protected void ddlCCountry_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlCCountry.SelectedIndex > 0)
        {
            bindState1(Convert.ToInt32(ddlCCountry.SelectedValue));
        }
    }
    protected void bindState1(int CID)
    {
        string SState = "select SID,Statename from state where sActive=1 and CID=" + CID + "";
        DataTable dtS = objDUT.GetDataTable(SState);
        ddlCState.DataSource = dtS;
        ddlCState.DataTextField = "Statename";
        ddlCState.DataValueField = "SID";
        ddlCState.DataBind();
        ddlCState.Items.Insert(0, "---Select State---");

    }
    protected void binddistrict1(int sid)
    {
        string SState = "select distid,distname from district where Active=1 and sid=" + sid + " order by distname";
        DataTable dtS = objDUT.GetDataTable(SState);
        ddlcdistrict.DataSource = dtS;
        ddlcdistrict.DataTextField = "distname";
        ddlcdistrict.DataValueField = "distid";
        ddlcdistrict.DataBind();
        ddlcdistrict.Items.Insert(0, "---Select District---");

    }
    protected void ddlCState_SelectedIndexChanged1(object sender, EventArgs e)
    {
        if (ddlCState.SelectedIndex > 0)
        {
            binddistrict1(Convert.ToInt32(ddlCState.SelectedValue));
            //bindCity1(Convert.ToInt32(ddlCState.SelectedValue));
        }

    }
    protected void ddlCCity_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlCCity.SelectedIndex > 0)
        {
            txtCpincode.Text = Convert.ToString(objDUT.GetScalar("select pincode from city where ctid=" + ddlCCity.SelectedValue + ""));
        }

    }
    protected void ddlcdistrict_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlcdistrict.SelectedIndex > 0)
        {
            //binddistrict1(Convert.ToInt32(ddlCState.SelectedValue));
            bindCity1(Convert.ToInt32(ddlcdistrict.SelectedValue));
        }

    }     
    protected void bindCity1(int SID)
    {
        string SState = "select CTID,Cityname from city where distid=" + SID + " order by cityname";
        DataTable dtS = objDUT.GetDataTable(SState);
        ddlCCity.DataSource = dtS;
        ddlCCity.DataTextField = "Cityname";
        ddlCCity.DataValueField = "CTID";
        ddlCCity.DataBind();
        ddlCCity.Items.Insert(0, "---Select City---");

    }

    protected void btSave_Click(object sender, ImageClickEventArgs e)
    {
        if (!Validate())
        {
            return;
        }
        SqlParameter[] arrParam = new SqlParameter[26];

        arrParam[0] = new SqlParameter("@Name", SqlDbType.VarChar, 200);
        arrParam[0].Value = txtvendorname.Text.Trim();

        arrParam[1] = new SqlParameter("@website", SqlDbType.VarChar, 200);
        arrParam[1].Value = txtwebsite.Text.Trim();

        arrParam[2] = new SqlParameter("@mobile", SqlDbType.VarChar, 20);
        arrParam[2].Value = txtmobile.Text.Trim();


        arrParam[3] = new SqlParameter("@ophone", SqlDbType.VarChar, 200);
        arrParam[3].Value = txtphoneno.Text.Trim();


        arrParam[4] = new SqlParameter("@emailid", SqlDbType.VarChar, 50);
        arrParam[4].Value = txtemail.Text.Trim();

        arrParam[5] = new SqlParameter("@Querytype", SqlDbType.VarChar, 20);
        arrParam[5].Value = "Save";

        arrParam[6] = new SqlParameter("@faxno", SqlDbType.VarChar, 20);
        arrParam[6].Value = txtfaxno.Text.Trim();

        arrParam[7] = new SqlParameter("@VID", SqlDbType.Int);
        arrParam[7].Value = 0;

        arrParam[8] = new SqlParameter("@pincode", SqlDbType.VarChar, 20);
        arrParam[8].Value = txtpincode.Text.Trim();

        arrParam[9] = new SqlParameter("@CID", SqlDbType.Int);
        arrParam[9].Value = Convert.ToInt32(ddlcountry.SelectedValue);

        arrParam[10] = new SqlParameter("@SID", SqlDbType.Int);
        arrParam[10].Value = Convert.ToInt32(ddlstate.SelectedValue);

        arrParam[11] = new SqlParameter("@CTID", SqlDbType.Int);
        arrParam[11].Value = Convert.ToInt32(ddlcity.SelectedValue);

        arrParam[12] = new SqlParameter("@oaddress", SqlDbType.VarChar, 500);
        arrParam[12].Value = txtoffaddress.Text;

        arrParam[13] = new SqlParameter("@ConctactP", SqlDbType.VarChar, 100);
        arrParam[13].Value = txtcperson.Text.Trim();

        arrParam[14] = new SqlParameter("@Cmobile", SqlDbType.VarChar, 20);
        arrParam[14].Value = txtCmobile.Text.Trim();

        arrParam[15] = new SqlParameter("@Cphone", SqlDbType.VarChar, 100);
        arrParam[15].Value = txtCPhone.Text.Trim();

        arrParam[16] = new SqlParameter("@intResult", SqlDbType.Int);
        arrParam[16].Direction = ParameterDirection.Output;

        arrParam[17] = new SqlParameter("@CAddress", SqlDbType.VarChar, 1000);
        arrParam[17].Value = txtCAddress.Text.Trim();

        arrParam[18] = new SqlParameter("@Cpincode", SqlDbType.VarChar, 50);
        arrParam[18].Value = txtCpincode.Text.Trim();

        arrParam[19] = new SqlParameter("@CCID", SqlDbType.Int);
        arrParam[19].Value = Convert.ToInt32(ddlCCountry.SelectedValue);

        arrParam[20] = new SqlParameter("@CSID", SqlDbType.Int);
        arrParam[20].Value = Convert.ToInt32(ddlCState.SelectedValue);

        arrParam[21] = new SqlParameter("@CCTID", SqlDbType.Int);
        arrParam[21].Value = Convert.ToInt32(ddlCCity.SelectedValue);

        arrParam[22] = new SqlParameter("@Active", SqlDbType.Int);
        if (rdblist.SelectedValue =="1")
        {
            arrParam[22].Value = 1;
        }
        else
        {
            arrParam[22].Value = 0;
        }
        arrParam[23] = new SqlParameter("@distID", SqlDbType.Int);
        arrParam[23].Value = Convert.ToInt32(ddldistrict.SelectedValue);
        arrParam[24] = new SqlParameter("@CdistID", SqlDbType.Int);
        arrParam[24].Value = Convert.ToInt32(ddlcdistrict.SelectedValue);
        arrParam[25] = new SqlParameter("@TIN", SqlDbType.VarChar,100);
        arrParam[25].Value =txttin.Text.Trim();

        int intResult = objDUT.ExecuteSqlSP(arrParam, "sp_saveVendor");
        if (intResult > 0)
        {
            clear();
            
            lblMsg.Text = "Vendor created successfuly.";
            ClientScript.RegisterStartupScript(this.GetType(), "HideLabel", "<script type=\"text/javascript\">setTimeout(\"document.getElementById('" + lblMsg.ClientID + "').style.display='none'\",5000)</script>");
           
            FillGrid();
            binddrop();
            
        }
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
    public static bool isEmail(string inputEmail)
    {
        const string expression = @"^([a-zA-Z0-9_\-\.]+)@((\[[0-9]{1,3}" +
                                  @"\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\" +
                                  @".)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$";

        Regex regex = new Regex(expression);
        return regex.IsMatch(inputEmail);
    }

    protected bool isValidPan(string pan)
    {
        if (pan.Length < 10 || pan.Length > 10)
        {
            return false;
        }
        else
        {
            string str5 = pan.Substring(0, 5);
            string num = pan.Substring(5, 4);
            string str12 = pan.Substring(9, 1);
            if (IsNumeric(str5) || !IsNumeric(num) || IsNumeric(str12))
                return false;
            else
                return true;
        }
    }


    protected bool Validate()
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;

        if (txtvendorname.Text == "")
        {
            lblMsg.Text = "Enter Vendor Name !";
            txtvendorname.Focus();
            
            return false;
        }
        if (txtcperson.Text == "")
        {
            lblMsg.Text = "Enter Contact Name !";
            txtcperson.Focus();
            return false;
        }
        if (txtoffaddress.Text == "")
        {
            lblMsg.Text = "Enter Office Address !";
            txtoffaddress.Focus();
            return false;
        }
       
        if (txtemail.Text != "")
        {
            if (!isEmail(txtemail.Text))
            {
                lblMsg.Text = "Enter valid Official Email !";
                txtemail.Focus();
                return false;

            }
        }
        if (ddlcountry.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Country !";
            ddlcountry.Focus();
            return false;
        }
        if (ddlstate.SelectedIndex == 0)
        {
            lblMsg.Text = "Select State !";
            ddlstate.Focus();
            return false;
        }
        if (ddldistrict.SelectedIndex == 0)
        {
            lblMsg.Text = "Select District !";
            ddldistrict.Focus();
            return false;
        }
        if (ddlcity.SelectedIndex == 0)
        {
            lblMsg.Text = "Select City !";
            ddlcity.Focus();
            return false;
        }
        if (txtmobile.Text.Trim() == "")
        {
            lblMsg.Text = "Enter MObile No. !";
            txtmobile.Focus();
            return false;
        }
        if (txtpincode.Text == "")
        {
            lblMsg.Text = "Enter Pin Code !";
            txtpincode.Focus();
            return false;
        }
        if (txtpincode.Text != "")
        {
            if (!IsNumeric(txtpincode.Text))
            {
                lblMsg.Text = "Please Enter valid Pincode !";
                txtpincode.Focus();
                return false;
            }
        }
       
        if (txtfaxno.Text != "")
        {
            if (!IsNumeric(txtfaxno.Text))
            {
                lblMsg.Text = "Enter Valid Fax No.!!";
                txtfaxno.Focus();
                return false;

            }
        }
        if (txtCAddress.Text == "")
        {
            lblMsg.Text = "Enter Company Address !!";
            txtCAddress.Focus();
            return false;
        }

        if (ddlCCountry.SelectedIndex == 0)
        {
            lblMsg.Text = "Please Select Country!!";
            ddlCCountry.Focus();
            return false;
        }
        if (ddlCState.SelectedIndex == 0)
        {
            lblMsg.Text = "Please Select State!!";
            ddlCState.Focus();
            return false;
        }
        if (ddlcdistrict.SelectedIndex == 0)
        {
            lblMsg.Text = "Please Select District !!";
            ddlCState.Focus();
            return false;
        }
        if (ddlCCity.SelectedIndex == 0)
        {
            lblMsg.Text = "Please Select City!!";
            ddlCCity.Focus();
            return false;
        }
             
        if (txtCmobile.Text == "")
        {
            lblMsg.Text = "Enter Company Mobile No. !";
            txtCmobile.Focus();
            return false;
        }
        if (txtCmobile.Text != "")
        {
            if (!IsNumeric(txtCmobile.Text))
            {
                lblMsg.Text = "Plese Enter Valid Mobile No. !";
                txtCmobile.Focus();
                return false;
            }
        }
       
        if (txtCPhone.Text != "")
        {
            if (!IsNumeric(txtCPhone.Text))
            {
                lblMsg.Text = "Plese Enter Valid Phone No. !";
                txtCPhone.Focus();
                return false;
            }
        }

         
        lblMsg.ForeColor = System.Drawing.Color.Green;
        return true;
    }

    protected void btnUpdate_Click(object sender, ImageClickEventArgs e)
    {
        if (!Validate())
        {
            return;
        }
        SqlParameter[] arrParam = new SqlParameter[26];

        arrParam[0] = new SqlParameter("@Name", SqlDbType.VarChar, 200);
        arrParam[0].Value = txtvendorname.Text;

        arrParam[1] = new SqlParameter("@website", SqlDbType.VarChar, 200);
        arrParam[1].Value = txtwebsite.Text;

        arrParam[2] = new SqlParameter("@mobile", SqlDbType.VarChar, 20);
        arrParam[2].Value = txtmobile.Text;


        arrParam[3] = new SqlParameter("@ophone", SqlDbType.VarChar, 200);
        arrParam[3].Value = txtphoneno.Text;


        arrParam[4] = new SqlParameter("@emailid", SqlDbType.VarChar, 20);
        arrParam[4].Value = txtemail.Text;

        arrParam[5] = new SqlParameter("@Querytype", SqlDbType.VarChar, 20);
        arrParam[5].Value = "Update";

        arrParam[6] = new SqlParameter("@faxno", SqlDbType.VarChar, 20);
        arrParam[6].Value = txtfaxno.Text.Trim();

        arrParam[7] = new SqlParameter("@VID", SqlDbType.Int);
        arrParam[7].Value = ViewState["VID"];

        arrParam[8] = new SqlParameter("@pincode", SqlDbType.VarChar, 20);
        arrParam[8].Value = txtpincode.Text.Trim();

        arrParam[9] = new SqlParameter("@CID", SqlDbType.Int);
        arrParam[9].Value = Convert.ToInt32(ddlcountry.SelectedValue);

        arrParam[10] = new SqlParameter("@SID", SqlDbType.Int);
        arrParam[10].Value = Convert.ToInt32(ddlstate.SelectedValue);

        arrParam[11] = new SqlParameter("@CTID", SqlDbType.Int);
        arrParam[11].Value = Convert.ToInt32(ddlcity.SelectedValue);

        arrParam[12] = new SqlParameter("@oaddress", SqlDbType.VarChar, 500);
        arrParam[12].Value = txtoffaddress.Text;

        arrParam[13] = new SqlParameter("@ConctactP", SqlDbType.VarChar, 100);
        arrParam[13].Value = txtcperson.Text;

        arrParam[14] = new SqlParameter("@Cmobile", SqlDbType.VarChar, 20);
        arrParam[14].Value = txtCmobile.Text.Trim();

        arrParam[15] = new SqlParameter("@Cphone", SqlDbType.VarChar, 100);
        arrParam[15].Value = txtCPhone.Text;

        arrParam[16] = new SqlParameter("@intResult", SqlDbType.Int);
        arrParam[16].Direction = ParameterDirection.Output;

        arrParam[17] = new SqlParameter("@CAddress", SqlDbType.VarChar, 1000);
        arrParam[17].Value = txtCAddress.Text;

        arrParam[18] = new SqlParameter("@Cpincode", SqlDbType.VarChar, 50);
        arrParam[18].Value = txtCpincode.Text;

        arrParam[19] = new SqlParameter("@CCID", SqlDbType.Int);
        arrParam[19].Value = Convert.ToInt32(ddlCCountry.SelectedValue);

        arrParam[20] = new SqlParameter("@CSID", SqlDbType.Int);
        arrParam[20].Value = Convert.ToInt32(ddlCState.SelectedValue);

        arrParam[21] = new SqlParameter("@CCTID", SqlDbType.Int);
        arrParam[21].Value = Convert.ToInt32(ddlCCity.SelectedValue);

        arrParam[22] = new SqlParameter("@Active", SqlDbType.Int);

        if (rdblist.SelectedValue== "1")
        {
            arrParam[22].Value = 1;
        }
        else
        {
            arrParam[22].Value = 0;
        }
        arrParam[23] = new SqlParameter("@distID", SqlDbType.Int);
        arrParam[23].Value = Convert.ToInt32(ddldistrict.SelectedValue);
        arrParam[24] = new SqlParameter("@CdistID", SqlDbType.Int);
        arrParam[24].Value = Convert.ToInt32(ddlcdistrict.SelectedValue);
        arrParam[25] = new SqlParameter("@TIN", SqlDbType.Int);
        arrParam[25].Value = txttin.Text.Trim();

        int intResult = objDUT.ExecuteSqlSP(arrParam, "sp_saveVendor");
        if (intResult > 0)
        {
            
            lblMsg.Text = "Vendor Detail's Updated Successfuly.";
            btUpdate.Enabled = false;
            ClientScript.RegisterStartupScript(this.GetType(), "HideLabel", "<script type=\"text/javascript\">setTimeout(\"document.getElementById('" + lblMsg.ClientID + "').style.display='none'\",5000)</script>");
           
            FillGrid();
            binddrop();
        }
    }

    protected void btnCancel_Click(object sender, ImageClickEventArgs e)
    {
        clear();
        btUpdate.Enabled = true;
        btSave.Enabled = true;
        productC.Visible = false;
        tbcreate.Visible = true;
    }   
    protected void btCreate_Click(object sender, EventArgs e)
    {
        tbcreate.Visible = true;
        btUpdate.Visible = false;
        btSave.Enabled = true;
        btUpdate.Enabled = true;
    }     
    protected void startgrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {

    }
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Edit")
        {
            productC.Visible = true;
            lblMsg.Text = "";
            tbcreate.Visible = false;
            ViewState["VID"] = e.CommandArgument.ToString();
            string editdetails = "select * from vendor_master where VID=" + e.CommandArgument.ToString() + "";
            DataTable dtdetaisl = objDUT.GetDataTable(editdetails);
            if (dtdetaisl.Rows.Count > 0)
            {
                txtvendorname.Text = dtdetaisl.Rows[0]["vName"].ToString();
                txtwebsite.Text = dtdetaisl.Rows[0]["website"].ToString();
                txtpincode.Text = dtdetaisl.Rows[0]["Opincode"].ToString();
                txtphoneno.Text = dtdetaisl.Rows[0]["ophone"].ToString();
                txtemail.Text = dtdetaisl.Rows[0]["oemail"].ToString();
                txtmobile.Text = dtdetaisl.Rows[0]["omobile"].ToString();
                txtfaxno.Text = dtdetaisl.Rows[0]["ofax"].ToString();
                txtoffaddress.Text = dtdetaisl.Rows[0]["oaddress"].ToString();
                ddlcountry.SelectedValue = dtdetaisl.Rows[0]["oCID"].ToString();
                bindState(Convert.ToInt32(dtdetaisl.Rows[0]["oCID"]));
                ddlstate.SelectedValue = dtdetaisl.Rows[0]["oSID"].ToString();
                binddistrict(Convert.ToInt32(dtdetaisl.Rows[0]["oSID"]));
                ddldistrict.SelectedValue = dtdetaisl.Rows[0]["distID"].ToString();
                bindCity(Convert.ToInt32(dtdetaisl.Rows[0]["distID"].ToString()));
                ddlcity.SelectedValue = dtdetaisl.Rows[0]["oCTID"].ToString();

                txtcperson.Text = dtdetaisl.Rows[0]["contactPerson"].ToString();
                txtCmobile.Text = dtdetaisl.Rows[0]["Cmobile"].ToString();
                txtCPhone.Text = dtdetaisl.Rows[0]["cphone"].ToString();
                txtCAddress.Text = dtdetaisl.Rows[0]["Caddress"].ToString();
                txtCpincode.Text = dtdetaisl.Rows[0]["cpincode"].ToString();
                ddlCCountry.SelectedValue = dtdetaisl.Rows[0]["cCID"].ToString();
                bindState1(Convert.ToInt32(dtdetaisl.Rows[0]["cCID"]));
                ddlCState.SelectedValue = dtdetaisl.Rows[0]["cSID"].ToString();
                binddistrict1(Convert.ToInt32(dtdetaisl.Rows[0]["cSID"]));
                ddlcdistrict.SelectedValue = dtdetaisl.Rows[0]["CdistID"].ToString();

                txttin.Text = dtdetaisl.Rows[0]["vTIN"].ToString();

                bindCity1(Convert.ToInt32(dtdetaisl.Rows[0]["CdistID"].ToString()));
                ddlCCity.SelectedValue = dtdetaisl.Rows[0]["cCTID"].ToString();
                if (Convert.ToInt32(dtdetaisl.Rows[0]["isActive"]) == 1)
                {
                    rdblist.SelectedValue = "1";
                }
                else
                    rdblist.SelectedValue = "0";
               // tbcreate.Visible = false;
                btSave.Visible = false;
                btUpdate.Visible = true;

            }
        }
    }
    private void clear()
    {
        lblMsg.Text = "";
        lblStatus.Text = "";
        txtCAddress.Text = "";
        txtCmobile.Text = "";
        txtcperson.Text = "";
        txtCPhone.Text = "";
        txtCpincode.Text = "";
        txtemail.Text = "";
        txtfaxno.Text = "";
        txtmobile.Text = "";
        txtoffaddress.Text = "";
        txtphoneno.Text = "";
        txtpincode.Text = "";
        txtvendorname.Text = "";
        txtwebsite.Text = "";
        ddlCCountry.SelectedIndex = 0;
        ddlcountry.SelectedIndex = 0;
    }
    protected string Getno()
    {
        i = i + 1;
       return i.ToString();

    }

    private void ExportGridView()
    {

        string attachment = "attachment; filename=Vendordetails.xls";

        Response.ClearContent();

        Response.AddHeader("content-disposition", attachment);

        Response.ContentType = "application/ms-excel";

        StringWriter sw = new StringWriter();

        HtmlTextWriter htw = new HtmlTextWriter(sw);

        // Create a form to contain the grid

        HtmlForm frm = new HtmlForm();

        GridView1.Parent.Controls.Add(frm);

        frm.Attributes["runat"] = "server";

        frm.Controls.Add(GridView1);



        frm.RenderControl(htw);
        Response.Write(sw.ToString());

        Response.End();

    }
    private void PrepareGridViewForExport(Control gv)
    {

        Label lb = new Label();

        Literal l = new Literal();

        string name = String.Empty;

        for (int i = 0; i < gv.Controls.Count; i++)
        {

            if (gv.Controls[i].GetType() == typeof(Label))
            {

                l.Text = (gv.Controls[i] as Label).Text;

                gv.Controls.Remove(gv.Controls[i]);

                gv.Controls.AddAt(i, l);

            }
            if (gv.Controls[i].HasControls())
            {

                PrepareGridViewForExport(gv.Controls[i]);

            }

        }

    }
    private void ExportView()
    {
        string attachment = "attachment; filename=Vendordetails.xls";

        Response.ClearContent();

        Response.AddHeader("content-disposition", attachment);

        Response.ContentType = "application/ms-excel";

        StringWriter sw = new StringWriter();

        HtmlTextWriter htw = new HtmlTextWriter(sw);


        // Create a form to contain the grid

        HtmlForm frm = new HtmlForm();

        GridView1.Parent.Controls.Add(frm);

        frm.Attributes["runat"] = "server";

        frm.Controls.Add(GridView1);
        frm.RenderControl(htw);
        Response.Write(sw.ToString());

        Response.End();

    }
    private void PrepareForExport(Control gv)
    {
        Label lb = new Label();

        Literal l = new Literal();

        string name = String.Empty;

        for (int i = 0; i < gv.Controls.Count; i++)
        {

            if (gv.Controls[i].GetType() == typeof(Label))
            {

                l.Text = (gv.Controls[i] as Label).Text;

                gv.Controls.Remove(gv.Controls[i]);

                gv.Controls.AddAt(i, l);

            }
            if (gv.Controls[i].HasControls())
            {

                PrepareForExport(gv.Controls[i]);

            }

        }
    }

  
    //private void ExportGridView()
    //{
    //    string attachment = "attachment; filename=Vendormaster.xls";

    //    Response.ClearContent();

    //    Response.AddHeader("content-disposition", attachment);

    //    Response.ContentType = "application/ms-excel";

    //    StringWriter sw = new StringWriter();

    //    HtmlTextWriter htw = new HtmlTextWriter(sw);
    //    // Create a form to contain the grid

    //    HtmlForm frm = new HtmlForm();

    //    GridView1.Parent.Controls.Add(frm);

    //    frm.Attributes["runat"] = "server";

    //    frm.Controls.Add(GridView1);
    //    frm.RenderControl(htw);

    //    Response.Write(sw.ToString());

    //    Response.End();
    //}
    //private void PrepareGridViewForExport(Control gv)
    //{
    //    Label lb = new Label();

    //    Literal l = new Literal();

    //    string name = String.Empty;

    //    for (int i = 0; i < gv.Controls.Count; i++)
    //    {
    //        if (gv.Controls[i].GetType() == typeof(Label))
    //        {
    //            l.Text = (gv.Controls[i] as Label).Text;

    //            gv.Controls.Remove(gv.Controls[i]);

    //            gv.Controls.AddAt(i, l);
    //        }
    //        if (gv.Controls[i].HasControls())
    //        {
    //            PrepareGridViewForExport(gv.Controls[i]);
    //        }
    //    }
    //}
    //private void PrepareForExport(Control gv)
    //{
    //    Label lb = new Label();
    //    Literal l = new Literal();
    //    string name = String.Empty;

    //    for (int i = 0; i < gv.Controls.Count; i++)
    //    {
    //        if (gv.Controls[i].GetType() == typeof(Label))
    //        {
    //            l.Text = (gv.Controls[i] as Label).Text;
    //            gv.Controls.Remove(gv.Controls[i]);
    //            gv.Controls.AddAt(i, l);
    //        }
    //        if (gv.Controls[i].HasControls())
    //        {
    //            PrepareForExport(gv.Controls[i]);
    //        }
    //    }
    //}
  
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        if (StateGrid.Items.Count > 0)
        {
            PrepareGridViewForExport(GridView1);
            ExportGridView();
        }
        else
        {
        }
    }
}