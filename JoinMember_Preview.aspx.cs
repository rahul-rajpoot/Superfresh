using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class newJoinMember_Preview : System.Web.UI.Page
{
    StringBuilder strBuild = new StringBuilder();
    DataUtility objDUT = new DataUtility();
    Utility ObjUT = new Utility();
    JoinStep1 objJDS1 = null;
    JoinStep2 objJDS2 = null;

    long longSregNo;
    long reg;
    int submitbuttonstatus = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        int UnderMaStatus = Convert.ToInt32(objDUT.GetScalar("Select LIMITS from Settings where  caption='UnderMaintenance'"));
        if (UnderMaStatus > 0)
        {
            Server.Transfer("Stopwesite.htm");
        }
        if (Session["JoinStep1"] == null || Session["JoinStep2"] == null)
        {
            Message = "Registration session timed out";
            SetErrror(Message);
            Response.Redirect("JoinMember.aspx");
        }
        if (Session["JoinStep1"] != null || Session["JoinStep2"] != null)
        {
            objJDS1 = (JoinStep1)Session["JoinStep1"];
            objJDS2 = (JoinStep2)Session["JoinStep2"];           
        }
        Fill_Data();
    }
    protected DateTime dateformat1(string str)
    {

        string[] str1;

        str1 = str.Split('/');

        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);

    }

    private void Fill_Data()
    {
        //try
        //{
            objJDS1 = (JoinStep1)Session["JoinStep1"];
            objJDS2 = (JoinStep2)Session["JoinStep2"];
            //Response.Write(objJDS1.brid);
            /*
         *  Sponsor Details
         */

            ViewState["DepthM"] = Convert.ToInt32(objDUT.GetScalar("select depthsM+1 from member_master where  loginid='" + objJDS1.SponsorUsername + "'"));

            lblsponsorname.Text = objJDS1.SponsorUsername;
            sname.Text = Session["sname"].ToString();
            sside.Text = (objJDS1.PlacementOn == 0 ? "Left" : "Right");

           // pname.Text = Convert.ToString(objDUT.GetScalar("select  (title + ' ' +fname+ ' ' + lname) as name,* from member_master where loginID='" + objJDS1.parentLogin + "'"));
            //pname.Text = objJDS1.parentName;
//            puser.Text= objJDS1.parentLogin;
  //          ParentSide.Text = (objJDS1.parentSide == 0 ? "Left" : "Right");
            
            /*
             * Personal Details Added
             * Validation
             */

            associatetype.Text = objJDS2.joinas;
            //lblpackage.Text = objJDS2.package;
            lblpanno.Text = objJDS2.package;
            lblfname.Text = objJDS2.tilte + " " + objJDS2.First_name;
            lblMName.Text = objJDS2.Middle_name;
            lbllname.Text = objJDS2.last_name;
            lblgender.Text = objJDS2.gender == 1 ? "Male" : objJDS2.gender == 0 ? "Female" : objJDS2.gender == 2 ? "Association" : "";
            lblfh.Text = objJDS2.fatherHusband;
            lblfhcaption.Text = objJDS2.gender == 2 ? "Contact Person" : "Father/Husband";
            //lblnamecaption.Text = objJDS2.gender == 2 ? "Company Name" : "Name";
            lbldob.Text = Convert.ToDateTime(objJDS2.dateofbirth).ToString("dd/MM/yyyy");
            lblmobilecode.Text = objJDS2.country_Code_mobile;       
            lblmobile.Text = objJDS2.country_Code_mobile + " - " + objJDS2.mobile_no;
            lblemail.Text = objJDS2.email_id;
            lblPan.Text = objJDS2.Panno.ToUpper();

            /*
           * Address Details Added
           * Validation
           */

            lblcountry.Text = objJDS2.countryname;
            lblstate.Text = objJDS2.statename;
           // lblDistrict.Text = objJDS2.districtname;
            lblcity.Text = objJDS2.cityname;
            lbladdress.Text = objJDS2.address.Replace("'", "");
            // lbllandmark.Text = objJDS2.landmark;
            lblpin.Text = objJDS2.pincode;
            lblnomnieename.Text = objJDS2.NomnieeName;
            lblnomnieeRelation.Text = objJDS2.NomnieeRelations;


            /*
            * Login Details Added
            * Validation
            */

            lblusername.Text = objJDS2.username;
            lblpassword.Text = objJDS2.password;
            lbltransactioncode.Text = objJDS2.transactioncode;
            lblquestion.Text = objJDS2.QuestionName;
            lblanswer.Text = objJDS2.Answer;

            /*
            * Bank Details Added
            * Validation
            */



            lblbankname.Text = objJDS2.Bankname;
            lblbranchcode.Text = objJDS2.Branchcode;
            lblifsc.Text = objJDS2.ifsccode;
            lblaccount.Text = objJDS2.accountnumber;
            lblbankaddress.Text = objJDS2.bankaddress.Replace("'", "");
            lblcardno.Text = objJDS2.cardno;
            lblcardname.Text = objJDS2.cardname;
            lblvalidto.Text = objJDS2.CardValidTo;
            lblcvvcno.Text = objJDS2.cvvno;
        //}
        //catch (Exception excep)
        //{
        //    Message = "Registration Session Expired";
        //    SetErrror(Message);
        //}

    }
    protected void Submit_Click(object sender, EventArgs e)
    {

        Save();
		


    }
    public void Save()
    {
        if (Session["JoinStep1"] == null || Session["JoinStep2"] == null)
        {
            Message = "Registration Session Expired";
            SetErrror(Message);
            Submit_Button.Disabled = false;
            return;
        }
        else
        {
            Submit_Button.Disabled = true;
        }

        //try
        //{
        
            //long Regno = Convert.ToInt64(objDUT.GetScalar("Select regno from Member_master where loginID='" + Sponsor_username + "'"));
            //string kid = "";
            //if (Session["evoucherno"].ToString() != "Cash")
            //{
            //    try
            //    {
            //        kid = objDUT.GetScalar("select kid from Epin_master where epinNumber='" + Session["evoucherno"].ToString() + "'").ToString();
            //    }
            //    catch
            //    {
            //        kid = "1";
            //    }
            //}
            //else
            //{
            //    kid = "1";
            //}
            //Settings obj = new Settings();
            //int UnderMaStatus = obj.CheckUnderMaintanance();
            //if (UnderMaStatus > 0)
            //{
            //    Server.Transfer("Stopwesite.htm");
            //    return;
            //}


            int No_of_trigger = 1;
            if (No_of_trigger == 1)
            {
                int P_regno = 0;// Convert.ToInt32(objDUT.GetScalar("select regno from member_master where loginid='" + Session["Pusername"].ToString() + "'").ToString());
                string date = DateTime.Now.ToString("MM/dd/yyyy");
                string strSPInsert = "sp_InsertNetwork";

                SqlParameter[] objMemInsert = new SqlParameter[51];

                objMemInsert[0] = new SqlParameter("@introRegNo", SqlDbType.BigInt, 8);
                objMemInsert[0].Value = objJDS1.SopnRegno;


                objMemInsert[1] = new SqlParameter("@introSide", SqlDbType.Char, 1);
                objMemInsert[1].Value = objJDS1.PlacementOn == 0 ? "L" : "R".ToString();

                objMemInsert[2] = new SqlParameter("@title", SqlDbType.VarChar, 10);
                objMemInsert[2].Value = objJDS2.tilte;

                objMemInsert[3] = new SqlParameter("@fName", SqlDbType.VarChar, 50);
                objMemInsert[3].Value = objJDS2.First_name;

                objMemInsert[4] = new SqlParameter("@lName", SqlDbType.VarChar, 50);
                objMemInsert[4].Value = objJDS2.last_name;

                objMemInsert[5] = new SqlParameter("@gender", SqlDbType.Bit);
                objMemInsert[5].Value = objJDS2.gender;


                objMemInsert[6] = new SqlParameter("@dob", SqlDbType.VarChar, 50);
                objMemInsert[6].Value = objJDS2.dateofbirth;

                objMemInsert[7] = new SqlParameter("@payMode", SqlDbType.VarChar, 50);
                objMemInsert[7].Value = "Cash";

                objMemInsert[8] = new SqlParameter("@address", SqlDbType.VarChar, 100);
                objMemInsert[8].Value = lbladdress.Text;

                objMemInsert[9] = new SqlParameter("@sid", SqlDbType.Int, 4);
            objMemInsert[9].Value = objJDS2.stateid;

                objMemInsert[10] = new SqlParameter("@DistId", SqlDbType.Int, 4);
                objMemInsert[10].Value = objJDS2.districtid;


                objMemInsert[11] = new SqlParameter("@pinCode", SqlDbType.VarChar, 6);
                objMemInsert[11].Value = lblpin.Text;


                objMemInsert[12] = new SqlParameter("@mobile", SqlDbType.VarChar, 50);
                objMemInsert[12].Value = objJDS2.mobile_no;



                objMemInsert[13] = new SqlParameter("@email", SqlDbType.VarChar, 50);
                objMemInsert[13].Value = objJDS2.email_id;

                objMemInsert[14] = new SqlParameter("@panNo", SqlDbType.VarChar, 10);
                objMemInsert[14].Value = objJDS2.Panno;

                objMemInsert[15] = new SqlParameter("@chk_dft_Ref_no", SqlDbType.VarChar, 50);
                objMemInsert[15].Value = Session["evoucherno"].ToString();

                objMemInsert[16] = new SqlParameter("@kcode", SqlDbType.Int, 4);
                objMemInsert[16].Value = objJDS2.packageid;

                objMemInsert[17] = new SqlParameter("@NomineeName", SqlDbType.VarChar, 100);
                objMemInsert[17].Value = lblnomnieename.Text;

                objMemInsert[18] = new SqlParameter("@NominiRel", SqlDbType.VarChar, 100);
                objMemInsert[18].Value = lblnomnieeRelation.Text;

                objMemInsert[19] = new SqlParameter("@txtusername", SqlDbType.VarChar, 50);
                objMemInsert[19].Value = lblusername.Text;

                objMemInsert[20] = new SqlParameter("@txtpwd", SqlDbType.VarChar, 100);
                objMemInsert[20].Value = objJDS2.password;

                objMemInsert[21] = new SqlParameter("@security_question", SqlDbType.Int, 4);
                objMemInsert[21].Value = objJDS2.Question;

                objMemInsert[22] = new SqlParameter("@security_ans", SqlDbType.VarChar, 250);
                objMemInsert[22].Value = objJDS2.Answer;

                objMemInsert[23] = new SqlParameter("@AcHolderName", SqlDbType.VarChar, 50);
                objMemInsert[23].Value = objJDS2.NameonAccount;

                objMemInsert[24] = new SqlParameter("@CoreBank", SqlDbType.VarChar, 200);
                objMemInsert[24].Value = objJDS2.Bankname;


                objMemInsert[25] = new SqlParameter("@AccountNo", SqlDbType.VarChar, 20);
                objMemInsert[25].Value = objJDS2.accountnumber;

                objMemInsert[26] = new SqlParameter("@bankbranch", SqlDbType.VarChar, 100);

                objMemInsert[26].Value = objJDS2.Branchcode;

                objMemInsert[27] = new SqlParameter("@ifsc", SqlDbType.VarChar, 50);
                objMemInsert[27].Value = objJDS2.ifsccode;


                objMemInsert[28] = new SqlParameter("@statename", SqlDbType.VarChar, 250);
                objMemInsert[28].Value = objJDS2.statename;

                objMemInsert[29] = new SqlParameter("@ocity", SqlDbType.VarChar, 250);
                objMemInsert[29].Value = objJDS2.cityname;

                objMemInsert[30] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                objMemInsert[30].Direction = ParameterDirection.Output;

                objMemInsert[31] = new SqlParameter("@Pcode", SqlDbType.BigInt, 8);
                objMemInsert[31].Value = Convert.ToInt32(objJDS1.parentRegNo);//  

                objMemInsert[32] = new SqlParameter("@fatherName", SqlDbType.VarChar, 50);
                objMemInsert[32].Value = objJDS2.fatherHusband;//Session["fathername"].ToString();

                objMemInsert[33] = new SqlParameter("@landmark", SqlDbType.VarChar, 100);
                objMemInsert[33].Value = objJDS2.landmark;

                objMemInsert[34] = new SqlParameter("@joinas", SqlDbType.VarChar, 50);
                objMemInsert[34].Value = objJDS2.joinas;

                objMemInsert[35] = new SqlParameter("@cid ", SqlDbType.Int, 4);
                objMemInsert[35].Value = objJDS2.countryid;

                objMemInsert[36] = new SqlParameter("@distname ", SqlDbType.VarChar, 100);
                objMemInsert[36].Value = objJDS2.districtname;

                objMemInsert[37] = new SqlParameter("@bankaddress ", SqlDbType.VarChar, 100);
                objMemInsert[37].Value = objJDS2.bankaddress;

                objMemInsert[38] = new SqlParameter("@MaxregNo", SqlDbType.BigInt);
                objMemInsert[38].Direction = ParameterDirection.Output;
				
                objMemInsert[39] = new SqlParameter("@depths", SqlDbType.Int, 4);
                objMemInsert[39].Value = ViewState["DepthM"];
				
                objMemInsert[40] = new SqlParameter("@ctid ", SqlDbType.Int, 4);
                objMemInsert[40].Value = objJDS2.cityid;
				
                objMemInsert[41] = new SqlParameter("@maxpayno ", SqlDbType.Int, 4);
                objMemInsert[41].Value = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0)+1 from payout ").ToString());
				
                objMemInsert[42] = new SqlParameter("@ddlpackage ", SqlDbType.VarChar, 20);
                objMemInsert[42].Value = "RegKit"; //objJDS2.package;


                objMemInsert[43] = new SqlParameter("@packageid ", SqlDbType.Int, 4);
                objMemInsert[43].Value = objJDS2.packageid;

                objMemInsert[44] = new SqlParameter("@parentregnob ", SqlDbType.Int, 4);
				objMemInsert[44].Value = 0;
                //objMemInsert[44].Value = Convert.ToInt64(objJDS1.parentRegNo);

                objMemInsert[45] = new SqlParameter("@parentsideb ", SqlDbType.Char, 4);
                objMemInsert[45].Value = (objJDS1.parentSide == 0 ? "L" : "R");

                objMemInsert[46] = new SqlParameter("@MobileCode", SqlDbType.VarChar, 50);
                objMemInsert[46].Value = lblmobilecode.Text;

                objMemInsert[47] = new SqlParameter("@brid", SqlDbType.Int);
                objMemInsert[47].Value = 0;// Convert.ToInt32(objJDS1.brid);
				
				objMemInsert[48] = new SqlParameter("@SecurityCode", SqlDbType.VarChar,25);
                objMemInsert[48].Value = objJDS2.transactioncode;
            
                objMemInsert[49] = new SqlParameter("@parentregnoM", SqlDbType.BigInt);
                objMemInsert[49].Value = objJDS1.parentRegNo;

                objMemInsert[50] = new SqlParameter("@MName", SqlDbType.VarChar,50);
                objMemInsert[50].Value = objJDS2.Middle_name;

            //foreach (SqlParameter p in objMemInsert)
            //{
            //    Response.Write(p.ParameterName + "=" + p.Value + "<br/>");
            //}

            //return;

                int intResult = objDUT.ExecuteSqlSP(objMemInsert, strSPInsert);

                if (intResult > 0 && Convert.ToInt64(objMemInsert[38].Value) != 0)
                {
                //UserInfo _Userinfo = new UserInfo();
                //_Userinfo.name = objJDS2.First_name + " " + objJDS2.last_name;
                //_Userinfo.email = objJDS2.email_id;
                //_Userinfo.phone = objJDS2.mobile_no;
                //_Userinfo.zip = objJDS2.pincode;
                //_Userinfo.phone = objJDS2.mobile_no;
                //_Userinfo.country = objJDS2.countryname;
                //_Userinfo.city = objJDS2.cityname;
                //_Userinfo.state = objJDS2.districtname;
                //Session["Userinfo"] = _Userinfo;
                //objDUT.ExecuteSql("Insert into payment_Response (Transid,Ordertype) values('REG-"+intResult + "','Registration')");
               // Response.Redirect("Joining_payment_options.aspx?handler=" + intResult + "");



                
                Session["MaxRegA"] = lblusername.Text;
                div_msg.InnerHtml = "<button data-dismiss='alert' class='close'>×</button> Welcome, you have successfully join.";
                div_msg.Attributes.Add("class", "alert alert-success");
                div_msg.Visible = true;
                div_error.Visible = false;

                Response.Redirect("Welcome.aspx?welcom=letter");
                
            }
            else
                {
                    if (intResult == 0)
                    {
                        div_msg.Visible = false;
                        div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error : Epin is already used.</strong>";
                        div_error.Attributes.Add("class", "alert alert-error");
                        div_error.Visible = true;
                    }
                }
            }
            else
            {

                div_msg.Visible = false;
                div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error : </strong>" + Message;
                div_error.Attributes.Add("class", "alert alert-error");
                div_error.Visible = true;

            }

        //}
        //catch (Exception ex)
        //{
        //    div_msg.Visible = false;
        //    div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error: </strong> Session Expired OR KYC Pin is already used, please try again.";
        //    div_error.Attributes.Add("class", "alert alert-error");
        //    div_error.Visible = true;
        //}
    }

    protected void Sendsmsfdgdfgfd(long regno)
    {
        try
        {
            DataTable dt = objDUT.GetDataTable("select ml.loginid,ml.password,isnull(mm.mobile,'0000000000') as mobile from member_login ml, member_master mm  where ml.regno=" + regno);
            string Msg = " Congratulation! Welcome to Grahak Power. Your Username is " + dt.Rows[0]["loginid"].ToString() + " and Password is " + dt.Rows[0]["password"].ToString() + "  .";
            int sendsms = ObjUT.InsertSmsDetail(Session["MaxRegA"].ToString(), Msg, "Send");

        }
        catch (Exception ex)
        {
            div_msg.Visible = false;
            div_error.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>SMS Error : </strong>" + Message;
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

    protected void sendEmail(long Maxregno)
    {
        try
        {
            Session["Maxregno"] = Maxregno.ToString();
            reg = Convert.ToInt64(Session["Maxregno"].ToString());

            String ToEmail, TOC;
            // TOC = objDUT.GetScalar("Select TCDetails from TermsCondition").ToString();
            DataTable dtM = objDUT.GetDataTable("Select mm.loginid,ml.Password,ml.transpassword,isnull(mm.Emailid,'') as Emailid,mm.regdate,(isnull(mm.fname,'')+' '+isnull(mm.lName,'')) as name From member_Master mm, member_login ml where mm.regno=ml.regno and mm.regno='" + reg + "'");
            ToEmail = dtM.Rows[0]["Emailid"].ToString();
            if (ToEmail != "")
            {
                String SBody;
                SBody = "<table width='65%' border='0' cellspacing='0' cellpadding='0' style='Padding-Left:15px;border-right: #4DBCD2 1px solid; border-top: #4DBCD2 1px solid;font-size: 15px; border-left: #4DBCD2 1px solid; width: 100%; border-bottom: #4DBCD2 1px solid'>";
                SBody += "<tr><td colspan='3' align='left' style='background-image:url(http://grahakpower.com/img/logo.png); height:120px; width:150px; background-repeat:no-repeat;'><br><br><br></td></tr>";
                SBody += "<tr><td  align='Left'>Dear " + dtM.Rows[0]["Name"].ToString() + "</td><td colspan='2' align='Right'>Date: " + DateTime.Now.ToString("dd/MM/yyyy") + "<br><br><br></td></tr>";
                //SBody += "<tr><td colspan='3' align='Left'>Our best in class product line and compensation plan will help you achieve that you have always desired for you and your loved ones. It World offers you a platform of unmatched potential to earn never before incomes.<br></td></tr>";
                SBody += "<tr><td colspan='3' align='Left'><br>Please find under mentioned your login details for your ready reference. Please store this email for future reference.<br></td></tr>";
                SBody += "<tr><td colspan='3' align='left' >&nbsp;</td></tr>";
                SBody += "<tr><td align='Left' width='20%'>User Name</td><td align='Center' Width='1%'>:</td><td align='Left'>" + dtM.Rows[0]["loginid"].ToString() + "</td></tr>";
                SBody += "<tr><td>&nbsp;<br></td></tr>";
                SBody += "<tr><td align='Left' width='20%'>Password</td><td align='Center' Width='1%'>:</td><td align='Left'>" + dtM.Rows[0]["password"].ToString() + "</td></tr>";
                SBody += "<tr><td>&nbsp;<br></td></tr>";
                SBody += "<tr><td align='Left' width='20%'>Security Password</td><td align='Center' Width='1%'>:</td><td align='Left'>" + dtM.Rows[0]["transpassword"].ToString() + "</td></tr>";
                SBody += "<tr><td>&nbsp;<br></td></tr>";
                //------------------
                SBody += "<tr><td colspan='3' align='Left'>Also ensure that you change your password after first usage to avoid any potential misuse. Marketing tools provided in members area will help you establish your business network, moreover we will keep on sending you industry expert’s tips on regular intervals to help you best plan your business.<br></td></tr>";
                SBody += "<tr><td colspan='3' align='Left'><br>Please note that in order to receive your incentives from the pay plan of the Company, you need to provide your PAN details.<br><br></td></tr>";
                SBody += "<tr><td colspan='3' align='Left'>With such a wonderful opportunity and an excellent product there is no stopping you. Trust in yourself and conquer the world.<br><br></td></tr>";

                SBody += "<tr><td  align='Left'>Warm Regards</td></tr>";
                SBody += "<tr><td colspan='3' align='Left'><br> Grahak Power<br></td></tr>";
                //----------------------------------           
                SBody += "</table>";

                //--------------New Code
                System.Net.Mail.MailMessage Email;
                Email = new System.Net.Mail.MailMessage("noreply@alpssoftech.us", ToEmail);
                Email.IsBodyHtml = true;
                Email.Subject = "Welcome to Vardaan Life  ";
                Email.Priority = System.Net.Mail.MailPriority.High;
                //System.Net.Mail.MailAddress ad = new MailAddress("saam@alpssoftech.com");
                //Email.Bcc.Add(ad);
                Email.Body = SBody;
                System.Net.NetworkCredential webmail = new System.Net.NetworkCredential("noreply@alpssoftech.us", "alps456&*");
                System.Net.Mail.SmtpClient ms = new SmtpClient("mail.alpssoftech.us");
                ms.Credentials = webmail;
                ms.Send(Email);
                // Response.Write("mail sent");
            }
        }
        catch (Exception ex)
        {
            // Response.Write(ex.Message);
        }

    }

    protected void Cancel_Click(object sender, EventArgs e)
    {
        Session.Remove("JoinStep1");
        Session.Remove("JoinStep2");
        Response.Redirect("index.html");
    }
    protected void Update_Click(object sender, EventArgs e)
    {
        Response.Redirect("JoinMember_Details.aspx");
    }

}