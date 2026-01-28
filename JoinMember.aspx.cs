using SmartSoft.QueryStringEncryption;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class newJoinMember : System.Web.UI.Page
{
    StringBuilder strBuild = new StringBuilder();
    DataUtility objDUT = new DataUtility();
    Utility ObjUT = new Utility();
    long longSregNo;
    long reg;
    SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.AppSettings["ConnectionString"].ToString());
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
    Settings objSetting = new Settings();
    JoinStep1 objJDS1 = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        
        if (Session["tmcondation"] == null)
        {
            Server.Transfer("TermCondition.aspx");

        }
        LtrMsg.Text = @"<strong>Sorry, </strong> Please Select Placement On.";
        int UnderMaStatus = objSetting.CheckUnderMaintanance();
        if (UnderMaStatus > 0)
        {
            Server.Transfer("Stopwesite.htm");

        }
        if (!Page.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                RefralDetailsFill();
            }
            else
            {
                try
                {
                    if (Session["SPRegNo"] != null)
                    {
                        objJDS1 = new JoinStep1();
                        objJDS1.SopnRegno =Convert.ToInt64(Session["SPRegNo"].ToString());

                        objJDS1.SponsorUsername = objDUT.GetScalar("Select Loginid from member_master where regno='"+ Session["SPRegNo"].ToString() + "'").ToString();
                        objJDS1.PlacementOn = 0;
                        objJDS1.EpinNo = "";

                        Session["evoucherno"] = "";

                        objJDS1.EpinCode = "";
                        objJDS1.brid = 0;

                        Session["Epin"] = "";
                        Session["JoinStep1"] = objJDS1;

                        string query = "Select  fname+' '+lname from Member_master where regno='" + Session["SPRegNo"].ToString() + "' and active=1 ";
                        string loginid = Convert.ToString(objDUT.GetScalar(query));
                        LBLSPONSORNAME.Text = loginid;
                        objJDS1.Sponsorname = loginid;

                        //Response.Redirect("JoinMember_Details.aspx");
                    }

                    if (Session["JoinStep1"] != null)
                    {
                       
						objJDS1 = (JoinStep1)Session["JoinStep1"];
                        txt_sponsor_username.Text = objJDS1.SponsorUsername;
                        
                        LBLSPONSORNAME.Text= objJDS1.Sponsorname;
                        
                        txt_evoucherno.Text = objJDS1.EpinNo;
                        txt_evouchercode.Text = objJDS1.EpinCode;
                        ddlpside.SelectedValue = objJDS1.parentSide.ToString();
                        ddlpside.Enabled = false;
                        Session["i_Side"] = objJDS1.PlacementOn.ToString();
						
                    }

                    if (Session["Mloginid"] != null && Session["JoinStep1"] == null)
                    {
                        txt_sponsor_username.Text = Session["Mloginid"].ToString();
                        string query = "Select  fname+' '+lname from Member_master where loginid='" + Session["Mloginid"] + "' and active=1 ";
                        string loginid = Convert.ToString(objDUT.GetScalar(query));
                        LBLSPONSORNAME.Text = loginid;
                        txt_evoucherno.Text = "";
                        txt_evouchercode.Text = "";
                    }
                    else
                    {
                        if (Session["epinNumber"] != null)
                        {
                            txt_evoucherno.Text = Session["epinNumber"].ToString();
                        }

                    }
                }
                catch
                {
                    txt_sponsor_username.Text = "";
                    txt_evoucherno.Text = "";
                    txt_evouchercode.Text = "";
                }
            }
        }
    }
    private void RefralDetailsFill()
    {
          
        try
        {
            txt_sponsor_username.Text = Encryption64.Decrypt(HttpUtility.UrlDecode(Request.QueryString[0].ToString()),"2").ToString();
            if (Session["Mloginid"] != null)
            {
                string query = "Select  fname+' '+lname from Member_master where loginid='" + Session["Mloginid"] + "' and active=1 ";
                string loginid = Convert.ToString(objDUT.GetScalar(query));                
            }
            txt_evoucherno.Text = Encryption64.Decrypt(HttpUtility.UrlDecode(Request.QueryString[1].ToString()), "2").ToString();
            txt_evouchercode.Text = Encryption64.Decrypt(HttpUtility.UrlDecode(Request.QueryString[2].ToString()), "2").ToString();
        }
        catch
        {
            txt_sponsor_username.Text = "";
            txt_evoucherno.Text = "";
            txt_evouchercode.Text = "";
        }
    }

    protected void Submit_Click(object sender, EventArgs e)
    {
        Evoucher_no = txt_evoucherno.Text;
        Evoucher_code = txt_evouchercode.Text;
        Sponsor_username = txt_sponsor_username.Text;


        long sponser_regno = Convert.ToInt64(objDUT.GetScalar("select regno from member_master where (loginID='" + txt_sponsor_username.Text.Trim() + "' or randomID='" + txt_sponsor_username.Text.Trim() + "')").ToString());
        Session["Susername"] = txt_sponsor_username.Text.Trim();

        //long parent_regno = Convert.ToInt64(objDUT.GetScalar("select regno from member_master where (loginID='" + txtplaceid.Text.Trim() + "' or randomID='" + txtplaceid.Text.Trim() + "')").ToString());
        //Session["Pusername"] = txtplaceid.Text.Trim();

        string side = ddlpside.SelectedValue;
        if(side=="0")
        {
            side = "L";
        }
        else
        {
            side = "R";
        }
        
        Session["S_side"] = side;
        
        Validate(Sponsor_username, Evoucher_no, "");

        if (Message == "")
        {
            
            objJDS1 = new JoinStep1();
            objJDS1.SopnRegno = Convert.ToInt64(objDUT.GetScalar("select regno from member_master where (loginID='" + txt_sponsor_username.Text.Trim() + "' or randomID='" + txt_sponsor_username.Text.Trim() + "')").ToString());
            objJDS1.SponsorUsername = txt_sponsor_username.Text.Trim();

            //objJDS1.parentRegNo = Convert.ToInt64(objDUT.GetScalar("select regno from member_master where (loginID='" + txtplaceid.Text.Trim() + "' or randomID='" + txtplaceid.Text.Trim() + "')").ToString());
            //objJDS1.parentName = txtParentName.Text.Trim();
            //objJDS1.parentLogin = txtplaceid.Text.Trim();

            objJDS1.PlacementOn = Convert.ToInt32(ddlpside.SelectedValue.ToString());
            objJDS1.EpinNo = txt_evoucherno.Text.Trim();

            Session["evoucherno"] = txt_evoucherno.Text.Trim();

            objJDS1.EpinCode = txt_evouchercode.Text.Trim();
            objJDS1.brid = 0;

            Session["Epin"] = txt_evoucherno.Text;
            Session["JoinStep1"] = objJDS1;

            Response.Redirect("JoinMember_Details.aspx");
        }

    }
    
    protected DateTime dateformat1(string str)
    {
        string[] str1;
        str1 = str.Split('/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

    private void SetErrror(string errortext)
    {
        // div_msg.Visible = false;
        div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error : </strong>" + Message;
        div_error.Attributes.Add("class", "alert alert-error");
        // div_error.Visible = true;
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

    public void Validate(string userid, string evoucherno, string parent)
    {
        int sponsor_limits = 0;
        sponsor_limits = Convert.ToInt32(objDUT.GetScalar("select limits from settings where caption='Companyid'"));

        if (Sponsor_username.Trim() == string.Empty)
        {
            txt_sponsor_username.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.Fill_SponserName);
            SetErrror(Message);
            return;
        }
        if (ddlpside.SelectedValue == "-1")
        {

            Message = "Sorry, Please Select Placement On.";
            SetErrror(Message);
            return;
        }
        

        if (objDUT.IsExist("Select Count(loginid) from member_Master  where (loginid='" + userid.Trim() + "'  or randomid='" + userid.Trim() + "') and regno>=" + sponsor_limits + "") == false)
        {
            txt_sponsor_username.Focus();
            Message = "Sorry, Please enter valid sponsor username";
            SetErrror(Message);
            return;
        }

        //int Pcnt = Convert.ToInt32(objDUT.GetScalar("Select count(*) from member_Master where (loginid='" + parent.Trim() + "'  or randomid='" + parent.ToString() + "')").ToString());
        //if (Pcnt == 0)
        //{
        //    txtplaceid.Focus();
        //    Message = "Sorry, Enter valid parent username";
        //    SetErrror(Message);
        //    return;
        //}

        //if (userid != parent)
        //{
        //    SqlParameter[] p = new SqlParameter[3];
        //    p[0] = new SqlParameter("@pcode", DbType.Int64);
        //    p[0].Value = Convert.ToInt64(objDUT.GetScalar("Select RegNo from member_Master where (loginid='" + parent.Trim() + "'  or randomid='" + parent.ToString() + "')").ToString());
        //    p[1] = new SqlParameter("@spcode", DbType.Int64);
        //    p[1].Value = Convert.ToInt64(objDUT.GetScalar("Select RegNo from member_Master where (loginid='" + userid.Trim() + "'  or randomid='" + userid.ToString() + "')").ToString());
        //    p[2] = new SqlParameter("@intResult", DbType.Int32);
        //    p[2].Direction = ParameterDirection.Output;
        //    int returnValue = objDUT.ExecuteSqlSP(p, "sp_checkinTreeM");
        //    if (returnValue == 0)
        //    {
        //        Message = "Sorry, Parent is not in Sponsor Tree";
        //        SetErrror(Message);
        //        return;
        //    }
        //}
        /*
        if (Evoucher_no.Trim() == string.Empty)
        {
            txt_evoucherno.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.Valid_EvoucherNo);
            SetErrror(Message);
            return;
        }
        int c = Convert.ToInt32(objDUT.GetScalar("select count(*) from epin_master where epinNumber='"+ Evoucher_no.Trim() + "' and regno=0 and sepinid>0 and kid=1 and eactive=1").ToString());
        if (c<=0)
        {
            txt_evoucherno.Focus();
            Message = "Sorry, " + MSG.Show(MsgType.Valid_EvoucherNo);
            SetErrror(Message);
            return;
        }*/
    }
    
    protected void Cancel_Click(object sender, EventArgs e)
    {
        try
        {
            Session.Remove("JoinStep1");
            Session.Remove("JoinStep2");
            Response.Redirect("index.aspx");
        }
        catch
        {
        }
    }

    protected void Reset_ButtonClick(object sender, EventArgs e)
    {
        txt_sponsor_username.Text = "";
        Session.Remove("JoinStep1");
        Response.Redirect("JoinMember.aspx");
    }

    protected void ddlnoSP_SelectedIndexChanged(object sender, EventArgs e)
    {
        objJDS1 = new JoinStep1();
        objJDS1.SopnRegno =2;

        SqlParameter[] p = new SqlParameter[2];
        p[0] = new SqlParameter("@mRegNo", DbType.Int64);
        p[0].Value = Convert.ToInt64(objJDS1.SopnRegno);
        p[1] = new SqlParameter("@intResult", DbType.Int32);
        p[1].Direction = ParameterDirection.Output;
        int returnValue = objDUT.ExecuteSqlSP(p, "usp_updateIntroPos");


        objJDS1.SponsorUsername = "startid";
        Session["Susername"] = "startid";
        objJDS1.PlacementOn = Convert.ToInt32(ddlpside.SelectedValue.ToString());
        objJDS1.EpinNo = txt_evoucherno.Text.Trim();

        Session["evoucherno"] = txt_evoucherno.Text.Trim();

        objJDS1.EpinCode = txt_evouchercode.Text.Trim();
        objJDS1.brid = 0;

        Session["Epin"] = txt_evoucherno.Text;
        Session["JoinStep1"] = objJDS1;

        Response.Redirect("JoinMember_Details.aspx");

    }

}