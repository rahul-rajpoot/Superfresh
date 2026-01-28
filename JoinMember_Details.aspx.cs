using AjaxControlToolkit;
using System;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class newJoinMember_Details : System.Web.UI.Page
{
    StringBuilder strBuild = new StringBuilder();
    DataUtility objDUT = new DataUtility();
    Utility ObjUT = new Utility();
    JoinStep1 objJDS1 = null;
    JoinStep2 objJDS2 = null;

    long longSregNo;
    long reg;
    #region All Variables
    /*
      * Sponsor Details Added
      * Validation
      */
    string Sponsor_username = string.Empty;
    string placemnet_side = string.Empty;
    string Evoucher_no = string.Empty;
    string Evoucher_code = string.Empty;
    /*
   * Personal Details Added
   * Validation
   */

    string package = string.Empty;
    string tilte = string.Empty;
    string First_name = string.Empty;
    string last_name = string.Empty;
    string fatherHusband = string.Empty;
    string gender = string.Empty;
    string dateofbirth = string.Empty;
    string country_Code_mobile = string.Empty;
    string mobile_no = string.Empty;
    string email_id = string.Empty;

    /*
   * Address Details Added
   * Validation
   */

    string country = string.Empty;
    string state = string.Empty;
    string district = string.Empty;
    string city = string.Empty;
    string countryname = string.Empty;
    string statename = string.Empty;
    string districtname = string.Empty;
    string cityname = string.Empty;
    string address = string.Empty;
    string landmark = string.Empty;
    string pincode = string.Empty;
    /*
  * Login Details Added
  * Validation
  */


    string username = string.Empty;
    string password = string.Empty;
    string transactioncode = string.Empty;
    string Question = string.Empty;
    string Answer = string.Empty;


    /*
    * Bank Details Added
    * Validation
    */


    string Bankname = string.Empty;
    string Branchcode = string.Empty;
    string ifsccvode = string.Empty;
    string accountnumber = string.Empty;
    string bankaddress = string.Empty;
    string cardno = string.Empty;
    string cardname = string.Empty;
    string CardValidTo = string.Empty;
    string cvvno = string.Empty;


    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
       
        if (Session["JoinStep2"] != null)
        {
            objJDS2 = (JoinStep2)Session["JoinStep2"];

        }
        if (Session["JoinStep1"] != null)
        {
            Binddetails();
            objJDS1 = (JoinStep1)Session["JoinStep1"];
            SopnRegno.Value = objJDS1.SopnRegno.ToString();
            SponsorUsername.Value = objJDS1.SponsorUsername.ToString();
            PlacementOn.Value = objJDS1.PlacementOn.ToString();
            EpinNo.Value = objJDS1.EpinNo.ToString();
            EpinCode.Value = objJDS1.EpinCode.ToString();
            Message = "";
        }
        else
        {
            Cancel_Button.Disabled = true;
            Message = "Registration Session Expired";
            SetErrror(Message);


        }

        if (!Page.IsPostBack)
        {
          //  div_posatl1.Visible = false;

            if (Session["JoinStep2"] != null)
            {
                objJDS2 = (JoinStep2)Session["JoinStep2"];
               
                Fill_Data();
            }
        }

        if (!IsPostBack)
        {
                //string sponsor = Session["JoinStep2"].ToString();
                //GetSponsorDetails(sponsor);
                DataUtility objDut = new DataUtility();
                DataTable countrydt = new DataTable();
                string strcountry = "select cid,CountryName,('+'+ISDCode) as ISDCODE1, ISDCode  from country Where cactive=1 and isdCode<>'' order by ISDCode";
                countrydt = objDut.GetDataTable(strcountry);
                txtmobilecode.DataTextField = "ISDCODE1";
                txtmobilecode.DataValueField = "cid";
                txtmobilecode.DataSource = countrydt;
                txtmobilecode.DataBind();
                txtmobilecode.SelectedValue = "202";
                ddlcountry.SelectedValue = "202";                
            
                //DataTable dtPack=objDut.GetDataTable("select kid, kitcode from kit_master where kid=1 and kitActive=1 order by kid");
                //ddlpackage.DataTextField = "kitCode";
                //ddlpackage.DataValueField = "kid"; 
                //ddlpackage.DataSource = dtPack; 
                //ddlpackage.DataBind();
                //ddlpackage.Items.Insert(0,new ListItem("Select", "0"));

        }
        

    }

    public void Binddetails()
    {

        objJDS1 = (JoinStep1)Session["JoinStep1"];

        Susername.Value = objJDS1.SponsorUsername;
        Sname.Value = Convert.ToString(objDUT.GetScalar("select  (title + ' ' +fname+ ' ' + lname) as name,* from member_master where loginID='" + objJDS1.SponsorUsername + "'"));
        Sside.Value = (objJDS1.PlacementOn == 0 ? "Left" : "Right");

        Pusername.Value = objJDS1.parentLogin;
        Parentname.Value = objJDS1.parentName;
        ParentSide.Value = (objJDS1.parentSide == 0 ? "Left" : "Right");


        Parentname.Value = Convert.ToString(objDUT.GetScalar("select  (title + ' ' +fname+ ' ' + lname) as name,* from member_master where loginID='" + Session["Pusername"] + "'"));
        Session["sname"] = Sname.Value;
        Session["pname"] = Parentname.Value;
        //if(Session["Pside"]=="L")
        //{
        //    ParentSide.Value = "Left";

        //}
        //if (Session["Pside"] == "R")
        //{
        //    ParentSide.Value = "Right";
        //}
        //if (Session["S_side"].ToString().Trim() == "L")
        //{
        //    Sside.Value = "Left";
        //}
        //if (Session["S_side"].ToString().Trim() == "R")
        //{
        //    Sside.Value = "Right";
        //}



    }
    protected void sesson1()
    {

        objJDS1 = new JoinStep1();
        objJDS1.SopnRegno = Convert.ToInt32(SopnRegno.Value);
        objJDS1.SponsorUsername = SponsorUsername.Value;
		
        objJDS1.PlacementOn = Convert.ToInt32(PlacementOn.Value);
        objJDS1.EpinNo = EpinNo.Value;
        Session["evoucherno"] = EpinNo.Value;
        objJDS1.EpinCode = EpinCode.Value;
        //Session["JoinStep1"] = objJDS1;
    }

    protected void Submit_Click(object sender, EventArgs e)
    {

        if (ValidateE() == true)
        {
            try
            {
            sesson1();
            objJDS2 = new JoinStep2();

            /*
             * Personal Details Added
             * Validation
             */

            objJDS2.joinas = ddlmembertype.SelectedItem.Text;
            objJDS2.packageid = Convert.ToInt32(1);
            objJDS2.package = "RegKit";
            objJDS2.tilte = ddltitle.SelectedValue.ToString();
            objJDS2.First_name = txtfname.Text.Trim();
            objJDS2.Middle_name = txtMname.Text.Trim();
            objJDS2.last_name = txtlname.Text.Trim();
            objJDS2.gender = Convert.ToInt32(ddlgender.SelectedValue.ToString());
            objJDS2.fatherHusband = txtfh.Text.Trim();
            if (txtdob.Text.Trim() == "")
            {
                txtdob.Text = "01/01/1900";
            }
            objJDS2.dateofbirth = dateformat1(txtdob.Text.Trim());
            objJDS2.country_Code_mobile = txtmobilecode.SelectedItem.Text;
            objJDS2.mobile_no = txtmobile.Text.Trim();
            objJDS2.email_id = txtemail.Value.ToString();
            objJDS2.Panno = txtPAN.Value.Trim();


            /*
           * Address Details Added
           * Validation
           */


            objJDS2.packageid = 1;
            objJDS2.countryid = Convert.ToInt32(txtmobilecode.SelectedValue.ToString());
            objJDS2.stateid = Convert.ToInt32(ddlstate.SelectedValue.ToString());
            objJDS2.countryname = ddlcountry.SelectedItem.Text.ToString();
            objJDS2.statename =ddlstate.SelectedItem.Text.ToString(); //statesname.Text
            if (ddlcountry.SelectedValue == "96")
            {
                //objJDS2.districtid = Convert.ToInt32(ddlDsistrict.SelectedValue.ToString());
                //objJDS2.cityid = Convert.ToInt32(ddlcity.SelectedValue.ToString());
                //objJDS2.districtname = ddlDsistrict.SelectedItem.Text.ToString();
                objJDS2.cityname = txtCityName.Text; //ddlcity.SelectedItem.Text.ToString();
                    objJDS2.pincode = txtpostal.Text.Trim();
                }
            else
            {
                objJDS2.districtname = distname.Text;
                objJDS2.cityid = 0;
                objJDS2.districtid = 0;
                objJDS2.cityname = txtCityName.Text;
            }
            objJDS2.address = txtaddress.Text.Trim();
            objJDS2.landmark = txtlandmark.Text.Trim();
            if (ddlcountry.SelectedValue == "96")
            {
                objJDS2.pincode = txtpostal.Text.Trim();
            }
            else
            {
                objJDS2.pincode = txtpostal.Text.Trim();
            }

            objJDS2.NomnieeName = txtnomnieename.Value.Trim();
            objJDS2.NomnieeRelations = txtnomnieeRelation.Value.Trim();


            /*
            * Login Details Added
            * Validation
            */

            objJDS2.username = txt_sponsor_username.Text.Trim().Replace(" ", "");
            objJDS2.password = txtpassword.Text.Trim();
            objJDS2.transactioncode = txttransactioncode.Text.Trim();
            objJDS2.Question = Convert.ToInt32(0);
            objJDS2.QuestionName = "";
            objJDS2.Answer = "";


            /*
            * Bank Details Added
            * Validation
            */



            objJDS2.Bankname = txtbankname.SelectedItem.Text;
            objJDS2.cardno = txtbankname.SelectedValue.ToString();
            objJDS2.Branchcode = txtbranchcode.Text.Trim();
            objJDS2.ifsccode = txtifsccode.Text.Trim();
            objJDS2.accountnumber = txtaccountno.Text.Trim();
            objJDS2.bankaddress = txtbankaddress.Text.Trim();
            objJDS2.cardno = txtcardno.Text.Trim();
            objJDS2.cardname = txtcardname.Text.Trim();
            objJDS2.CardValidTo = txtvalidto.Text.Trim();
            objJDS2.cvvno = txtcvv.Text.Trim();
            objJDS2.NameonAccount = txtnoacc.Text.Trim();
            Session["JoinStep2"] = objJDS2;
            Response.Redirect("JoinMember_Preview.aspx");
            }
            catch (Exception excep)
            {
            //    Message = "Sorry,Data Not Saved Successfully.";
                SetErrror(Message);
            }

        }
        else
        {

            SetErrror(Message);
        }


    }

    private void Fill_Data()
    {
        try
        {
            objJDS2 = (JoinStep2)Session["JoinStep2"];

            /*
             * Personal Details Added
             * Validation
             */

          //  ddlpackage.SelectedValue = objJDS2.packageid.ToString();
            ddltitle.SelectedValue = objJDS2.tilte;
            txtfname.Text = objJDS2.First_name;
            txtlname.Text = objJDS2.last_name;
            ddlgender.SelectedValue = objJDS2.gender.ToString();
            txtfh.Text = objJDS2.fatherHusband;
            if ((objJDS2.dateofbirth).ToString("dd/MM/yyyy") == "01/01/1900")
            {
                txtdob.Text = "";
            }
            else
            {
                txtdob.Text = Convert.ToDateTime(objJDS2.dateofbirth).ToString("dd/MM/yyyy");
            }
            txtmobilecode.SelectedValue = objJDS2.countryid.ToString();
            txtmobile.Text = objJDS2.mobile_no;
            txtemail.Value = objJDS2.email_id;
            txtPAN.Value = objJDS2.Panno;

            /*
           * Address Details Added
           * Validation
           */



            ddlcountry.SelectedValue = objJDS2.countryid.ToString();
           ddlstate.SelectedValue = objJDS2.stateid.ToString();
        //    ddlDsistrict.SelectedValue = objJDS2.districtid.ToString();
          //  ddlcity.SelectedValue = objJDS2.cityid.ToString();
            //objJDS2.countryname = ddlcountry.SelectedItem.Text.ToString();
            //objJDS2.statename = ddlstate.SelectedItem.Text.ToString();
            //objJDS2.districtname = ddlDsistrict.SelectedItem.Text.ToString();
            //objJDS2.cityname = ddlcity.SelectedItem.Text.ToString();
            txtaddress.Text = objJDS2.address;
            txtlandmark.Text = objJDS2.landmark;
            if (ddlcountry.SelectedValue == "96")
            {
                // objJDS2.pincode = txtpincode.Text.Trim();
                txtpincode.Text = objJDS2.pincode;
            }
            else
            {
                //objJDS2.pincode = txtpostal.Text.Trim();
                txtpostal.Text = objJDS2.pincode;
            }

            txtnomnieename.Value = objJDS2.NomnieeName;
            txtnomnieeRelation.Value = objJDS2.NomnieeRelations;


            /*
            * Login Details Added
            * Validation
            */

            txt_sponsor_username.Text = objJDS2.username;
            txtpassword.Text = objJDS2.password;
            txttransactioncode.Text = objJDS2.transactioncode;
            ddlquestion.SelectedValue = objJDS2.Question.ToString();
            txtanswer.Text = objJDS2.Answer;


            /*
            * Bank Details Added
            * Validation
            */



            // txtbankname.Text = objJDS2.Bankname;
            txtbranchcode.Text = objJDS2.Branchcode;
            txtifsccode.Text = objJDS2.ifsccode;
            txtaccountno.Text = objJDS2.accountnumber;
            txtbankaddress.Text = objJDS2.bankaddress;
            txtcardno.Text = objJDS2.cardno;
            txtcardname.Text = objJDS2.cardname;
            txtvalidto.Text = objJDS2.CardValidTo;
            txtcvv.Text = objJDS2.cvvno;
            Session["JoinStep2"] = objJDS2;

        }
        catch (Exception excep)
        {
            Message = "Sorry,Data Not Saved Successfully.";
            SetErrror(Message);
        }

    }


    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlcountryServices(string knownCategoryValues, string category)
    {
        DataUtility objDut = new DataUtility();
        DataTable countrydt = new DataTable();
        string strcountry = "select * from country Where cactive=1";
        countrydt = objDut.GetDataTable(strcountry);
        List<CascadingDropDownNameValue> country = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in countrydt.Rows)
        {
            string CountryID = dr["cid"].ToString();
            string CountryName = dr["CountryName"].ToString();
            country.Add(new CascadingDropDownNameValue(CountryName, CountryID));
        }

        return country.ToArray();
    }



    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlState2(string knownCategoryValues, string category)
    {
        int countryid;
        DataUtility objDut = new DataUtility();
        DataTable Statedt = new DataTable();

        StringDictionary countrydetails = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues);
        countryid = Convert.ToInt32(countrydetails["Country"]);
        string strSqlState = "select * from State where cid='" + countryid + "' and sActive=1 order by statename";
        Statedt = objDut.GetDataTable(strSqlState);
        List<CascadingDropDownNameValue> state = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in Statedt.Rows)
        {
            string StateID = dr["Sid"].ToString();
            string StateName = dr["Statename"].ToString();
            state.Add(new CascadingDropDownNameValue(StateName, StateID));
        }
        return state.ToArray();
    }



    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlDistrict(string knownCategoryValues, string category)
    {
        int stateid;
        StringDictionary statedetails = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues);
        stateid = Convert.ToInt32(statedetails["State"]);
        DataUtility objDut = new DataUtility();
        DataTable Citydt = new DataTable();
        Citydt = objDut.GetDataTable(" select Distid,Distname from District where Distname<>'Others' and sid=" + stateid + " and Active=1 order by Distname");
        List<CascadingDropDownNameValue> city = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in Citydt.Rows)
        {
            string Cityid = dr["Distid"].ToString();
            string Cityname = dr["Distname"].ToString();
            city.Add(new CascadingDropDownNameValue(Cityname, Cityid));
        }
        return city.ToArray();

    }




    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlCity2(string knownCategoryValues, string category)
    {
        int stateid;
        StringDictionary statedetails = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues);
        stateid = Convert.ToInt32(statedetails["District"]);
        DataUtility objDut = new DataUtility();
        DataTable Citydt = new DataTable();
        Citydt = objDut.GetDataTable("select ctid,cityname from city where cityname<>'Others' and Distid=" + stateid + " and Active=1 order by cityname");
        List<CascadingDropDownNameValue> city = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in Citydt.Rows)
        {
            string Cityid = dr["CTID"].ToString();
            string Cityname = dr["Cityname"].ToString();
            city.Add(new CascadingDropDownNameValue(Cityname, Cityid));
        }

        return city.ToArray();

    }

    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlquestionServices(string knownCategoryValues, string category)
    {
        DataUtility objDut = new DataUtility();
        DataTable Questiondt = new DataTable();
        string strQuestion = "Select * from Security_Question Where Qactive=1";
        Questiondt = objDut.GetDataTable(strQuestion);
        List<CascadingDropDownNameValue> question = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in Questiondt.Rows)
        {
            string QuestionID = dr["Qid"].ToString();
            string QuestionValues = dr["Question"].ToString();
            question.Add(new CascadingDropDownNameValue(QuestionValues, QuestionID));
        }
        return question.ToArray();
    }


    [WebMethod(EnableSession = true)]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlpackageServices(string knownCategoryValues, string category)
    {
        DataUtility objDut = new DataUtility();
        DataTable packagedt = new DataTable();
        string epin = HttpContext.Current.Session["Epin"].ToString();
        string strpackage = "select CONCAT(km.kitcode,'(',km.kitPV,') PV') as 'kitname',km.Kid from Kit_master km inner join epin_master em on km.Kid=em.kid  where km.kittype=0 and km.kitActive=1 and km.onlyAdmin=0 and em.EpinNumber='" + epin + "' order by kitBV";
        packagedt = objDut.GetDataTable(strpackage);
        List<CascadingDropDownNameValue> package = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in packagedt.Rows)
        {
            string packageID = dr["kid"].ToString();
            string packagevalues = string.Format("{0:f}", Convert.ToString(dr["kitname"].ToString()));
            package.Add(new CascadingDropDownNameValue(packagevalues, packageID));
        }
        return package.ToArray();
    }



    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlbanks(string knownCategoryValues, string category)
    {
        DataUtility objDut = new DataUtility();
        DataTable bankdt = new DataTable();
        string strbank = "Select bank_ID,bankName from bank Where IsActive=1";
        bankdt = objDut.GetDataTable(strbank);
        List<CascadingDropDownNameValue> bank = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in bankdt.Rows)
        {
            string bankID = dr["bank_ID"].ToString();
            string bankname = dr["bankName"].ToString();
            bank.Add(new CascadingDropDownNameValue(bankname, bankID));
        }
        return bank.ToArray();
    }


    protected DateTime dateformat1(string str)
    {

        string[] str1;

        str1 = str.Split('/');

        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);

    }
    public void Save()
    {

        long Regno = Convert.ToInt64(objDUT.GetScalar("Select regno from Member_master where loginID='" + Sponsor_username + "'"));
        string kid = objDUT.GetScalar("select kid from Epin_master where epinNumber='" + Evoucher_no + "'").ToString();



        int No_of_trigger = 1;
        if (No_of_trigger == 1)
        {
            string date = DateTime.Now.ToString("MM/dd/yyyy");
            string strSPInsert = "sp_InsertNetworkB";

            SqlParameter[] objMemInsert = new SqlParameter[49];

            objMemInsert[0] = new SqlParameter("@introRegNo", SqlDbType.Int, 4);
            objMemInsert[0].Value = Regno;


            objMemInsert[1] = new SqlParameter("@introSide", SqlDbType.Char, 1);
            objMemInsert[1].Value = placemnet_side;

            objMemInsert[2] = new SqlParameter("@Title", SqlDbType.VarChar, 10);
            objMemInsert[2].Value = tilte;

            objMemInsert[3] = new SqlParameter("@fName", SqlDbType.VarChar, 100);
            objMemInsert[3].Value = First_name;

            objMemInsert[4] = new SqlParameter("@lname", SqlDbType.VarChar, 100);
            objMemInsert[4].Value = last_name;

            // 0 - Male
            // 1 - Female
            int genval;
            genval = Int32.TryParse(gender, out genval) == false ? 2 : Convert.ToInt32(gender);

            objMemInsert[5] = new SqlParameter("@gender", SqlDbType.Int, 1);
            objMemInsert[5].Value = genval;

            objMemInsert[6] = new SqlParameter("@dob", SqlDbType.Date);
            objMemInsert[6].Value = dateformat1(dateofbirth);

            objMemInsert[7] = new SqlParameter("@payMode", SqlDbType.VarChar, 50);
            objMemInsert[7].Value = "E-Pin";

            objMemInsert[8] = new SqlParameter("@address", SqlDbType.VarChar, 100);
            objMemInsert[8].Value = address;

            objMemInsert[9] = new SqlParameter("@state", SqlDbType.Int, 4);


            objMemInsert[9].Value = 0;

            objMemInsert[10] = new SqlParameter("@city", SqlDbType.Int, 4);


            objMemInsert[10].Value = 0;


            objMemInsert[11] = new SqlParameter("@pinCode", SqlDbType.VarChar, 6);
            objMemInsert[11].Value = pincode;


            objMemInsert[12] = new SqlParameter("@mobile", SqlDbType.VarChar, 50);
            objMemInsert[12].Value = mobile_no;

            objMemInsert[13] = new SqlParameter("@email", SqlDbType.VarChar, 50);
            objMemInsert[13].Value = email_id;

            objMemInsert[14] = new SqlParameter("@PanNo", SqlDbType.VarChar, 10);
            objMemInsert[14].Value = "";

            objMemInsert[15] = new SqlParameter("@Refno", SqlDbType.VarChar, 50);
            objMemInsert[15].Value = Evoucher_no;

            objMemInsert[16] = new SqlParameter("@kcode", SqlDbType.Int, 8);
            objMemInsert[16].Value = kid;

            objMemInsert[17] = new SqlParameter("@NomineeName", SqlDbType.VarChar, 100);
            objMemInsert[17].Value = "";

            objMemInsert[18] = new SqlParameter("@NomineeRelation", SqlDbType.VarChar, 100);
            objMemInsert[18].Value = "";

            objMemInsert[19] = new SqlParameter("@LoginId", SqlDbType.VarChar, 50);
            objMemInsert[19].Value = "Empty";

            objMemInsert[20] = new SqlParameter("@pass", SqlDbType.VarChar, 100);
            objMemInsert[20].Value = password;

            objMemInsert[21] = new SqlParameter("@Firsts_Qid", SqlDbType.Int, 4);
            objMemInsert[21].Value = "0";

            objMemInsert[22] = new SqlParameter("@FirstS_ANS", SqlDbType.VarChar, 250);
            objMemInsert[22].Value = Answer;

            objMemInsert[23] = new SqlParameter("@NameOnAccount", SqlDbType.VarChar, 50);
            objMemInsert[23].Value = "";

            objMemInsert[24] = new SqlParameter("@Corebank", SqlDbType.VarChar, 200);
            objMemInsert[24].Value = "";


            objMemInsert[25] = new SqlParameter("@AccountNo", SqlDbType.VarChar, 20);
            objMemInsert[25].Value = accountnumber;

            objMemInsert[26] = new SqlParameter("@Branch", SqlDbType.VarChar, 50);

            objMemInsert[26].Value = Branchcode;

            objMemInsert[27] = new SqlParameter("@IFSCCode", SqlDbType.VarChar, 50);
            objMemInsert[27].Value = ifsccvode;


            objMemInsert[28] = new SqlParameter("@ostate", SqlDbType.VarChar, 250);
            objMemInsert[28].Value = ddlstate.SelectedValue;

            objMemInsert[29] = new SqlParameter("@ocity", SqlDbType.VarChar, 250);
            objMemInsert[29].Value = txtCityName.Text;

            objMemInsert[30] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            objMemInsert[30].Direction = ParameterDirection.Output;

            objMemInsert[31] = new SqlParameter("@Pcode", SqlDbType.Int, 4);
            objMemInsert[31].Value = Convert.ToInt32(0);

            objMemInsert[32] = new SqlParameter("@PSide", SqlDbType.Char, 1);
            objMemInsert[32].Value = "";

            objMemInsert[33] = new SqlParameter("@SecurityCode", SqlDbType.VarChar, 50);
            objMemInsert[33].Value = package;

            objMemInsert[34] = new SqlParameter("@fat_HusName", SqlDbType.VarChar, 50);
            objMemInsert[34].Value = fatherHusband;


            objMemInsert[35] = new SqlParameter("@Address2", SqlDbType.VarChar, 250);
            objMemInsert[35].Value = "";


            objMemInsert[36] = new SqlParameter("@District", SqlDbType.VarChar, 100);
            objMemInsert[36].Value = distname.Text;

            objMemInsert[37] = new SqlParameter("@landmark", SqlDbType.VarChar, 100);
            objMemInsert[37].Value = landmark;


            objMemInsert[38] = new SqlParameter("@statesim", SqlDbType.VarChar, 50);
            //  objMemInsert[38].Value = "Referal";  
            /*
             
            NOTE : -
                        if Send Statesim ="Referal then Sp_insertNetwork not update Regno in Epin_Master So i send Null 
             */
            objMemInsert[38].Value = " ";

            objMemInsert[39] = new SqlParameter("@nameonpan", SqlDbType.VarChar, 100);
            objMemInsert[39].Value = "";

            objMemInsert[40] = new SqlParameter("@joinas", SqlDbType.VarChar, 50);
            objMemInsert[40].Value = "";

            objMemInsert[41] = new SqlParameter("@FranchiseeID", SqlDbType.Int, 4);
            objMemInsert[41].Value = "0";

            objMemInsert[42] = new SqlParameter("@Pcollectby", SqlDbType.VarChar, 50);
            objMemInsert[42].Value = "";


            objMemInsert[43] = new SqlParameter("@SPID", SqlDbType.Int, 4);
            objMemInsert[43].Value = Convert.ToInt32(0);



            objMemInsert[44] = new SqlParameter("@CardNo", SqlDbType.VarChar, 50);
            objMemInsert[44].Value = cardno == null ? "" : cardno;


            objMemInsert[45] = new SqlParameter("@CardName", SqlDbType.VarChar, 50);
            objMemInsert[45].Value = cardname == null ? "" : cardname;



            objMemInsert[46] = new SqlParameter("@CardValidTo", SqlDbType.NVarChar);
            objMemInsert[46].Value = CardValidTo == null ? "" : CardValidTo;


            objMemInsert[47] = new SqlParameter("@CvvNo ", SqlDbType.VarChar, 3);
            objMemInsert[47].Value = cvvno == null ? "" : cvvno;
            objMemInsert[48] = new SqlParameter("@CountryID ", SqlDbType.Int, 4);
            objMemInsert[48].Value = country == null ? "96" : country;





            int intResult = objDUT.ExecuteSqlSP(objMemInsert, strSPInsert);


            if (intResult > 0)
            {
                long maxregno = Convert.ToInt64(objDUT.GetScalar("select max(regno) from member_master"));
                Session["MaxRegA"] = maxregno.ToString();
                SendMail send = new SendMail();
                //  send.WelcomeMailSend(maxregno);
                div_msg.InnerHtml = "<button data-dismiss='alert' class='close'>×</button> Welcome  <strong>" + tilte + " " + First_name + " " + last_name + " </strong> you have successfully join. ";
                div_msg.Attributes.Add("class", "alert alert-success");
                div_msg.Visible = true;
                div_error.Visible = false;
                Response.Redirect("~/welcome.aspx?welcom=letter");

            }
        }
        else
        {

            div_msg.Visible = false;
            div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error : </strong>" + Message;
            div_error.Attributes.Add("class", "alert alert-error");
            div_error.Visible = true;

        }
    }
    private void SetErrror(string errortext)
    {

        div_msg.Visible = false;
        div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error : </strong>" + Message;
        div_error.Attributes.Add("class", "alert alert-error");
        div_error.Visible = true;
    }
    string Message = "";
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
    public bool ValidateE()
    {
        int sponsor_limits = 0;
        sponsor_limits = Convert.ToInt32(objDUT.GetScalar("select limits from settings where caption='Companyid'"));
        bool result = false;
        /*
        if (String.IsNullOrWhiteSpace((txtemail.Value.Trim())))
        {
            txtemail.Focus();
            Message = "Sorry, Please Enter EmailID. !!";
            SetErrror(Message);
            result = false;
            return result;
        }
        */
        if (!isEmail(txtemail.Value.Trim()) && txtemail.Value.Trim().Length > 0)
        {
            txtemail.Focus();
            Message = "Sorry, Please Enter Valid EmailID. !!";
            SetErrror(Message);
            result = false;
            return result;
        }
        /*
        int countE = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where emailID='" + txtemail.Value.Trim() + "'").ToString());
        if (countE > 0)
        {
            txtemail.Focus();
            Message = "Sorry, You can have only 1 accounts with each Email";
            SetErrror(Message);
            result = false;
            return result;
        }
        */
        DateTime dobdt;

        //int packageid = Int32.TryParse(ddlpackage.SelectedValue, out packageid) == false ? 0 : Convert.ToInt32(ddlpackage.SelectedValue);
        //if (packageid < 2)
        //{
        //    ddlpackage.Focus();
        //    Message = "Sorry, Select Package";
        //    ddlpackage.Focus();
        //    SetErrror(Message);
        //    result = false;
        //    return result;
        //}
        if (ddltitle.SelectedValue == "")
        {
            ddltitle.Focus();
            Message = "Sorry,Please Select Title.";
            ddltitle.Focus();
            SetErrror(Message);
            result = false;
            return result;
        }

        if (String.IsNullOrWhiteSpace(txtfname.Text))
        {
            txtfname.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.Valid_FName);
            txtfname.Focus();
            SetErrror(Message);
            result = false;
            return result;
        }

        

       

        if (String.IsNullOrWhiteSpace(txtlname.Text))
        {
            txtlname.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.Valid_LName);
            SetErrror(Message);
            result = false;
            return result;
        }
        if (ddlgender.SelectedValue == "NULL")
        {
            ddlgender.Focus();
            Message = "Sorry,Please Select Gender.";
            ddltitle.Focus();
            SetErrror(Message);
            result = false;
            return result;
        }
        
        
        //if (String.IsNullOrWhiteSpace(txtdob.Text))
        //{
        //    txtdob.Focus();
        //    Message = "Sorry, " + MSG.Show(MsgType.Valid_DOB);
        //    SetErrror(Message);
        //    result = false;
        //    return result;
        //} 
        //else
        //{

        //    try
        //    {
        //        dobdt = dateformat1(txtdob.Text.Trim());
        //    }
        //    catch (Exception excep)
        //    {
        //        Message = "Sorry, " + MSG.Show(MsgType.Valid_DOB);
        //        SetErrror(Message);
        //        result = false;
        //        return result;
        //    }
        //}

        //int birth = Convert.ToInt32(objDUT.GetScalar("select datediff(YEAR,'" + dobdt + "',getdate())"));

        //if (birth < 18)
        //{
        //    Message = "Sorry, Age Should Be 18 Plus.";
        //    SetErrror(Message); 
        //    result = false;
        //    return result;
        //}
        //if (String.IsNullOrWhiteSpace(txtfh.Text))
        //{
        //    txtfh.Focus();
        //    Message = "Sorry, Please Enter Father/Husband Name.";
        //    SetErrror(Message);
        //    result = false;
        //    return result;
        //} 

        //if (ddlgender.SelectedIndex == -1)
        //{
        //    Message = "Sorry, " + MSG.Show(MsgType.Select_Gender);
        //    SetErrror(Message);
        //    result = false;
        //    return result;
        //}

        //if (String.IsNullOrWhiteSpace((txtmobilecode.SelectedValue)) || txtmobilecode.Text.Trim().Length < 2)
        //{
        //    txtmobilecode.Focus();
        //    Message = "Sorry, " + MSG.Show(MsgType.Fill_CountryCode);
        //    SetErrror(Message);
        //    result = false;
        //    return result;
        //}
        if (String.IsNullOrWhiteSpace((txtmobile.Text)) || txtmobile.Text.Trim().Length < 5)
        {
            txtmobile.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.Fill_MobNo);
            SetErrror(Message);
            result = false;
            return result;
        }

        int count = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where mobile='" + txtmobile.Text.Trim() + "'").ToString());
        if (count >0)
        {
            txtmobile.Focus();
            Message = "Sorry, You can have only 1 accounts with each mobile";
            SetErrror(Message);
            result = false;
            return result;
        }


        
        if (txtPAN.Value.Trim().Length > 0 && !isPan(txtPAN.Value.Trim()))
        {
            txtPAN.Focus();
            Message = "Sorry, Please Enter Valid Pan Card No. !!";
            SetErrror(Message);
            result = false;
            return result;
        }

        if (txtPAN.Value.Trim() != "")
        {
            int checkpanunique = Convert.ToInt32(objDUT.GetScalar(" select count(mempan) from member_master where mempan='" + txtPAN.Value.Trim() + "'"));
            if (checkpanunique > 0)
            {
                txtPAN.Focus();
                Message = "Sorry, Pan Card No. Already Exist !!";
                SetErrror(Message);
                result = false;
                return result;
            }
        }



        int Countryid = Int32.TryParse(ddlcountry.SelectedValue, out Countryid) == false ? 0 : Convert.ToInt32(ddlcountry.SelectedValue);
        if (Countryid <= 0)
        {
            ddlcountry.Focus();
            Message = "Sorry," + MSG.Show(MsgType.Valid_Country);
            SetErrror(Message);
            result = false;
            return result;
        }
        int stateid = Int32.TryParse(ddlstate.SelectedValue, out stateid) == false ? 0 : Convert.ToInt32(ddlstate.SelectedValue);
        if (stateid <= 0)
        {
            ddlstate.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.Valid_State);
            SetErrror(Message);
            result = false;
            return result;
        }
        if (ddlcountry.SelectedValue == "96")
        {

            //int Districtid = Int32.TryParse(ddlDsistrict.SelectedValue, out Districtid) == false ? 0 : Convert.ToInt32(ddlDsistrict.SelectedValue);
            //if (Districtid <= 0)
            //{
            //    ddlDsistrict.Focus();
            //    Message = "Sorry, Please Select District";
            //    SetErrror(Message);
            //    result = false;
            //    return result;
            //}
          //  int cityid = Int32.TryParse(ddlcity.SelectedValue, out cityid) == false ? 0 : Convert.ToInt32(ddlcity.SelectedValue);
            if (txtCityName.Text=="")
            {
                txtCityName.Focus();
                Message = "Sorry, " + MSG.Show(MsgType.Valid_City);
                SetErrror(Message);
                result = false;
                return result;
            }

            if (String.IsNullOrWhiteSpace((txtpostal.Text.Trim())))
            {
                txtpostal.Focus();
                Message = "Sorry, " + MSG.Show(MsgType.Fill_Pincode);
                SetErrror(Message);
                result = false;
                return result;
            }
            if (txtpostal.Text.Trim().Length != 6)
            {
                txtpincode.Focus();
                Message = "Sorry, Please Enter a Valid PIn Code ";
                SetErrror(Message);
                result = false;
                return result;
            }

        }
        else
        {
            //if (txtCityName.Text == "")
            //{
            //    txtCityName.Focus();
            //    Message = "Please Enter City Name!!!";
            //    SetErrror(Message);
            //    result = false;
            //    return result;

            //}
            //if (txtpostal.Text == "" || txtpostal.Text.Length < 5)
            //{
            //    txtpostal.Focus();
            //    Message = "Please Enter Valid PostalCode!!!";
            //    SetErrror(Message);
            //    result = false;
            //    return result;
            //}
        }
        //if (String.IsNullOrWhiteSpace((txtaddress.Text.Trim())))
        //{
        //    txtaddress.Focus();
        //    Message = "Sorry, " + MSG.Show(MsgType.Fill_Address);
        //    SetErrror(Message);
        //    result = false;
        //    return result;
        //}

        //if (txtaddress.Text.Trim().Trim().Length < 10)
        //{
        //    txtaddress.Focus();
        //    Message = "Sorry, Address shold be morethan 10 character ";
        //    SetErrror(Message);
        //    result = false;
        //    return result;
        //}
        //if (String.IsNullOrWhiteSpace((txtlandmark.Text.Trim())))
        //{
        //    txtlandmark.Focus();
        //    Message = "Sorry, Please Enter Landmark";
        //    SetErrror(Message);
        //    result = false;
        //    return result;
        //}



        //if (String.IsNullOrWhiteSpace(txtnomnieename.Value.Trim()))
        //{
        //    txtnomnieename.Focus();
        //    Message = "Sorry,Please Enter Nominee Name";
        //    SetErrror(Message);
        //    result = false;
        //    return result;
        //}
        //if (String.IsNullOrWhiteSpace(txtnomnieeRelation.Value.Trim()))
        //{
        //    txtnomnieeRelation.Focus();
        //    Message = "Sorry,Please Enter Nominee Relation";
        //    SetErrror(Message);
        //    result = false;
        //    return result;
        //}
        if (String.IsNullOrWhiteSpace(txt_sponsor_username.Text.Trim()))
        {
            txt_sponsor_username.Text = txtmobile.Text;
        }
            if (String.IsNullOrWhiteSpace(txt_sponsor_username.Text.Trim()))
        {

            txt_sponsor_username.Focus();
            Message = "Sorry, Please Enter User Name";
            txt_sponsor_username.Focus();
            SetErrror(Message);
            result = false;
            return result;
        }
        string query = "Select  count(loginid) from Member_master where loginid='" + txt_sponsor_username.Text.Trim() + "'  and regno>=" + sponsor_limits + "";
        string loginid = Convert.ToString(objDUT.GetScalar(query));
        if (Convert.ToInt32(loginid) > 0)
        {
            txtfname.Focus();
            Message = "Sorry, User Name already exist!!";
            txt_sponsor_username.Focus();
            SetErrror(Message);
            result = false;
            return result;
        }


        if (String.IsNullOrWhiteSpace(txtpassword.Text.Trim()))
        {
            txtpassword.Focus();
            Message = "Sorry," + MSG.Show(MsgType.Fill_Password);
            SetErrror(Message);
            result = false;
            return result;
        }
        if (txtpassword.Text.Trim().Length < 4)
        {
            txtpassword.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.Min_Password);
            SetErrror(Message);
            result = false;
            return result;
        }
        if (txtpassword.Text.Trim().IndexOf(' ') > -1)
        {
            txtpassword.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.spacenotallowpwd);
            SetErrror(Message);
            result = false;
            return result;
        }
        if (txtrepassword.Text.Trim() != txtpassword.Text.Trim())
        {
            txtrepassword.Focus();
            Message = "Sorry, Password Did not Match.";
            SetErrror(Message);
            result = false;
            return result;
        }

        if (String.IsNullOrWhiteSpace(txttransactioncode.Text))
        {
            txttransactioncode.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.Fill_Transactioncode);
            SetErrror(Message);
            result = false;
            return result;
        }
        if (txttransactioncode.Text.Trim().Length < 4)
        {
            txttransactioncode.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.Min_TransCode);
            SetErrror(Message);
            result = false;
            return result;
        }
        if (txtrepin.Text.Trim() != txttransactioncode.Text.Trim())
        {
            txtrepin.Focus();
            Message = "Sorry,Transaction Password Did not Match.";
            SetErrror(Message);
            result = false;
            return result;
        }
        // int questionid = Int32.TryParse(ddlquestion.SelectedValue, out cityid) == false ? 0 : Convert.ToInt32(ddlquestion.SelectedValue);




        if (txtbankname.Text.Trim().Length > 0 | txtbankname.Text.Trim().Length > 0 | txtbankname.Text.Trim().Length > 0 | txtbankname.Text.Trim().Length > 0)
        {
            //if (txtbankname.SelectedIndex==0)
            //{
            //    Message = "Sorry, " + MSG.Show(MsgType.Valid_BankName);
            //    SetErrror(Message);
            //    result = false;
            //    return result;
            //}
            //if (String.IsNullOrWhiteSpace(txtifsccode.Text))
            //{
            //    Message = "Sorry, " + MSG.Show(MsgType.Fill_IFSCCODE);
            //    SetErrror(Message);
            //    result = false;
            //    return result;
            //}
            if (String.IsNullOrWhiteSpace(txtaccountno.Text))
            {
                Message = "Sorry," + MSG.Show(MsgType.Fill_AccountNo);
                SetErrror(Message);
                result = false;
                return result;
            }
            if (String.IsNullOrWhiteSpace(txtbankaddress.Text))
            {
                Message = "Sorry, " + MSG.Show(MsgType.Fill_BankAddress);
                SetErrror(Message);
                result = false;
                return result;
            }
        }

        result = true;
        return result;




    }

    public static bool isEmail(string inputEmail)
    {
        string strRegex = @"^([a-zA-Z0-9_\-\.]+)@((\[[0-9]{1,3}" +
              @"\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\" +
              @".)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$";
        Regex re = new Regex(strRegex);
        if (re.IsMatch(inputEmail))
            return (true);
        else
            return (false);
    }

    public static bool isPan(string inputPan)
    {
        string strRegex = @"^([a-zA-Z]{5})(\d{4})([a-zA-Z]{1})$";
        Regex re = new Regex(strRegex);
        if (re.IsMatch(inputPan))
            return (true);
        else
            return (false);
    }
         
    protected void Cancel_Click(object sender, EventArgs e)
    {
        Session.Remove("JoinStep1");
        Session.Remove("JoinStep2");
        Response.Redirect("Index.aspx");
    }
    protected void Reset_ButtonClick(object sender, EventArgs e)
    {

        Session.Remove("JoinStep2");
        Response.Redirect("JoinMember_Details.aspx");
    }

    protected void Update_Click(object sender, EventArgs e)
    {
        Response.Redirect("JoinMember.aspx");
    }

    protected void ddlmembertype_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlmembertype.SelectedValue == "2")
        {
            ddlgender.Enabled = false;
            ddlgender.SelectedValue = "2";
            txtfh.Enabled = true;
            ddltitle.Visible = false;
            txtlname.Enabled = false;
            lblfname.Text = "Company Name";
            lname.InnerHtml = "<br/>";
            fhnameCaption1.InnerHtml = " Contact Person";
            txtlname.Visible = false;
        }
        else
        {
            txtlname.BorderColor = System.Drawing.Color.Gray;
            lname.InnerHtml = " Last Name";
            fhnameCaption1.InnerHtml = "Father's/Husband's Name";
            fhnameCaption1.Visible = true;
            txtfh.Enabled = true;
            ddltitle.Visible = true;
            txtlname.Enabled = true;
            lblfname.Text = "Name";
            ddlgender.Enabled = true;
        }
    }

    protected void ddlcountry_SelectedIndexChanged(object sender, EventArgs e)
    {

        int cid = Convert.ToInt32(ddlcountry.SelectedValue);
        txtmobilecode.Text = "+" + objDUT.GetScalar("select isdcode from country where cid=" + cid + "").ToString();
        if (cid != 96)
        {
            div1_pin.Visible = false;
            div_posatl1.Visible = true;
            div5.Visible = false;
            div6.Visible = false;
            div1_pan.Visible = false;
            divDistrict.Visible = false;
            divddlCity.Visible = false;
            divEnterCity.Visible = true;
           // email_validation.Visible = true;

        }
        else
        {
            div_posatl1.Visible = false;
            div1_pin.Visible = true;
            div5.Visible = true;
            div6.Visible = true;
            div1_pan.Visible = true;
            divDistrict.Visible = true;
            divddlCity.Visible = true;
            divEnterCity.Visible = false;
           // email_validation.Visible = false;

        }
        bind_state(cid);
    }
    public void bind_state(int cid)
    {
        //DataTable _dt = objDUT.GetDataTable("select * from state where cid=" + cid + " order by statename");
        //if (_dt.Rows.Count > 0)
        //{
        //    ddlstate.DataSource = _dt;
        //    ddlstate.DataValueField = "sid";
        //    ddlstate.DataTextField = "statename";
        //    ddlstate.DataBind();
        //    ddlstate.Items.Insert(0, new ListItem("--Select State--", "0"));
        //}
    }


   

}