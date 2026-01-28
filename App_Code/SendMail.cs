using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Net;

using System.Net.Mail;
using System.Text;

/// <summary>
/// To Send Mail
/// </summary>
public  class SendMail 
{
    CompanySettings objCom = new CompanySettings();
    
   

    public SendMail()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    /// <summary>
    /// if you want to mail in to more than one recipent in TO account use ',' as a seperator
    ///  if you want to mail in to more than one recipent in CC account use ',' as a seperator
    ///  if you want to mail in to more than one recipent in BCC account use ',' as a seperator
    /// </summary>
    /// <param name="from"></param>
    /// <param name="to"></param>
    /// <param name="cc"></param>
    /// <param name="bcc"></param>
    /// <param name="subject"></param>
    /// <param name="body"></param>
    /// <returns></returns>
    public static string Send(string from, string to, string cc, string bcc, string subject, string body)
    {
		DataUtility objDUT = new DataUtility();
		string host = (objDUT.GetScalar("select default_value from company_settings where caption='Sender Email SMTP'").ToString());
		string username = (objDUT.GetScalar("select default_value  from Company_settings where caption='Sender Email'").ToString());
		string pass = (objDUT.GetScalar("select default_value from company_settings where caption='Sender Email Password'").ToString());
		
		string comImage = (objDUT.GetScalar("select default_value from company_settings where caption='Company Logo'").ToString());
		string comName = (objDUT.GetScalar("select default_value from company_settings where caption='CompanyName'").ToString());
		
		
        string strret = "";
        System.Net.Mail.MailMessage MyMailMessage = new System.Net.Mail.MailMessage();
        MyMailMessage.Subject = subject;
        MyMailMessage.Body = body;
        MyMailMessage.From = new MailAddress(from);

        if (to != "")
        {
            string[] toMailid = to.Split(new char[] { ',' });
            for (int i = 0; i < toMailid.Length; i++)
            {

                MyMailMessage.To.Add(toMailid[i]);
            }
        }
        if (cc != "")
        {
            string[] ccMailid = cc.Split(new char[] { ',' });
            for (int i = 0; i < ccMailid.Length; i++)
            {

                MyMailMessage.CC.Add(ccMailid[i]);
            }
        }
		
        if (bcc != "")
        {
            string[] bccMailid = bcc.Split(new char[] { ',' });
            for (int i = 0; i < bccMailid.Length; i++)
            {

                MyMailMessage.Bcc.Add(bccMailid[i]);
            }
        }

        System.Net.Mail.MailAddress ad = new System.Net.Mail.MailAddress(from);
        MyMailMessage.ReplyTo = ad;
        MyMailMessage.IsBodyHtml = true;

        System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(username, pass);
        System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(host);
        mailClient.UseDefaultCredentials = false;
        mailClient.Credentials = mailAuthentication;

        
        try
        {
            mailClient.Send(MyMailMessage);
            return strret;
        }
        catch (System.Exception ex)
        {
            strret = ex.Message.ToString();
            return strret;
        }
       
    }
    
    public static void Email(string mailid, string memcode, string username, string Loginid, string pass, string trpass)
    {
        DataUtility objDUT = new DataUtility();
        try
        {
			
			string host = (objDUT.GetScalar("select default_value from company_settings where caption='Sender Email SMTP'").ToString());
			string senderEmail = (objDUT.GetScalar("select default_value  from Company_settings where caption='Sender Email'").ToString());
			string senderPass = (objDUT.GetScalar("select default_value from company_settings where caption='Sender Email Password'").ToString());
			
			string comImage = (objDUT.GetScalar("select default_value from company_settings where caption='Company Logo'").ToString());
			string comName = (objDUT.GetScalar("select default_value from company_settings where caption='CompanyName'").ToString());
			
		
			
            string Enloginid = mailid;
            StringBuilder sb = new StringBuilder();
            sb.Append("<table style='font-family:Verdana;font-size:9pt; border:solid 1px #48433D' width='68%'>");
            sb.Append("<tr><td colspan='5'>&nbsp;</td></tr>");
            sb.Append("<tr><td colspan='5' text-align='Left'><img src='" + comImage+ "' style='height:auto; width:80px;'/></td></tr>");
            sb.Append("<tr><td colspan='5'>&nbsp;</td></tr>");
			sb.Append("<tr><td colspan='5'>Dear " + username + ",</td></tr>");
			sb.Append("<tr><td colspan='5'>&nbsp;</td></tr>");
            sb.Append("<tr><td colspan='5'><strong>Following is your credentials:</strong><br/></td></tr>");
            sb.Append("<tr><td colspan='5'>&nbsp;</td></tr>");
            sb.Append("<tr><td colspan='2'><strong>Email Id</strong></td><td colspan='3'>" + mailid + "</td></tr>");
            sb.Append("<tr><td colspan='2'><strong>Name</strong></td><td colspan='3'>" + username + "</td></tr>");
            sb.Append("<tr><td colspan='2'><strong>User Name</strong></td><td colspan='3'>" + Loginid + "</td></tr>");
            sb.Append("<tr><td colspan='2'><strong>Password</strong></td><td colspan='3'>" + pass + "</td></tr>");
            sb.Append("<tr><td colspan='5' >&nbsp;</td></tr>");
            sb.Append("<tr><td colspan='5' >" + "" + "</td></tr>");
            sb.Append("<tr><td colspan='5' >&nbsp;</td></tr>");
            sb.Append("<tr><td colspan='5' >Regards,</td></tr>");
            sb.Append("<tr><td colspan='5'>"+ comName +"<br/></td></tr>");
            sb.Append("<tr><td colspan='5'></td></tr>");
            sb.Append("</table>");
            if (mailid != string.Empty)
            {
                MailMessage Email = new MailMessage(senderEmail, mailid);
                Email.IsBodyHtml = true;
                Email.Subject = "Password recovery "+ comName;
                Email.Body = sb.ToString();
                Email.To.Add(mailid);			
				
				System.Net.NetworkCredential webmail = new System.Net.NetworkCredential(senderEmail, senderPass);
                System.Net.Mail.SmtpClient ms = new SmtpClient(host);
                ms.Credentials = webmail;
                ms.Send(Email);			
                
                objDUT.ExecuteSql("Update Forget_PasswordMail set mailtext='Sent' where Emailid='"+mailid+"'");
				
            }
            else
            {

            }
        }
        catch (Exception ex)
        {
            objDUT.ExecuteSql("Update Forget_PasswordMail set mailtext='"+ ex.Message +"' where Emailid='" + mailid + "'");
        }
    }

    public static void SendOTP(string emailid,string name,string OTP)
    {
        try
        {
			DataUtility objDUT = new DataUtility();
			string host = (objDUT.GetScalar("select default_value from company_settings where caption='Sender Email SMTP'").ToString());
			string senderEmail = (objDUT.GetScalar("select default_value  from Company_settings where caption='Sender Email'").ToString());
			string senderPass = (objDUT.GetScalar("select default_value from company_settings where caption='Sender Email Password'").ToString());
			
			string comImage = (objDUT.GetScalar("select default_value from company_settings where caption='Company Logo'").ToString());
			string comName = (objDUT.GetScalar("select default_value from company_settings where caption='CompanyName'").ToString());
			
			
			
            StringBuilder sb = new StringBuilder();
            sb.Append("<table style='font-family:Verdana;font-size:9pt; border:solid 1px #48433D; background-color : #F0EDED;' width='68%'>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append("&nbsp;</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'>Dear Mr/Mrs " + name + ",</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Greetings from "+ comName +" Team this is further to your attempt for purchasing please find below your OTP password for redeem your card.</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'><strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;OTP PASSWORD:</strong>" + OTP + "<br/></td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append("&nbsp;</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5' >We assure our  best services to our esteemed customers.</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5' >&nbsp;</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5' >&nbsp;</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'><br/>Thanks...</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'><br/>"+ comName +"<br/></td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'></td>");
            sb.Append("</tr>");
            sb.Append("</table>");
            if (emailid != string.Empty)
            {


                MailMessage Email = new MailMessage(senderEmail, emailid);
                Email.IsBodyHtml = true;
                Email.Subject = "Welcome to "+ comName;
                Email.Body = sb.ToString();
                Email.To.Add(emailid);
                System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(senderEmail, senderPass);
                System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(host);
                mailClient.UseDefaultCredentials = false;
                mailClient.Credentials = mailAuthentication;
                mailClient.EnableSsl = true;
                mailClient.Port = 465;
                mailClient.Send(Email);
            }
            else
            {

            }
        }
        catch (Exception ex)
        {

        }
    }

    public static void SendOTPwithemail(string emailid, string name, string OTP, string mobileno, string amount)
    {
        try
        {
			DataUtility objDUT = new DataUtility();
			string host = (objDUT.GetScalar("select default_value from company_settings where caption='Sender Email SMTP'").ToString());
			string senderEmail = (objDUT.GetScalar("select default_value  from Company_settings where caption='Sender Email'").ToString());
			string senderPass = (objDUT.GetScalar("select default_value from company_settings where caption='Sender Email Password'").ToString());
			
			string comImage = (objDUT.GetScalar("select default_value from company_settings where caption='Company Logo'").ToString());
			string comName = (objDUT.GetScalar("select default_value from company_settings where caption='CompanyName'").ToString());

            StringBuilder sb = new StringBuilder();
            sb.Append("<table style='font-family:Verdana; font-size:9pt; border:solid 1px #48433D; background-color : #F0EDED;' width='68%' >");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append("<img src='"+ comImage +"' alt='Idea Rewards Card' width='200' height='90' /></td></td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'></td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'></td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'>Dear Mr/Mrs " + name + ",</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;The One Time Passcode to complete your transaction of " + amount + "RP is " + OTP + "</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append("&nbsp;</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5' >&nbsp;</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5' >We assure our  best services to our esteemed customers.</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5' >&nbsp;</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'><br/>Thanks...<br/>"+ comName +"</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'></td>");
            sb.Append("</tr>");
            sb.Append("</table>");
            if (emailid != string.Empty)
            {
                MailMessage Email = new MailMessage(senderEmail, emailid);
                Email.IsBodyHtml = true;
                Email.Subject = "Welcome to "+ comName;
                Email.Body = sb.ToString();
                Email.To.Add(emailid);
                System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(senderEmail, senderPass);
                System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(host);
                mailClient.UseDefaultCredentials = false;
                mailClient.Credentials = mailAuthentication;
                mailClient.EnableSsl = true;
                mailClient.Port = 465;
                mailClient.Send(Email);
                
            }
            else
            {

            }
        }
        catch (Exception ex)
        {

        }
    }

    public  void SendWelcomeMail(Int64 regno, string ComLogo, string Comname, string ComNoreply,string NoPass,string ComsednderPort, string BodyMessage, string Subject, string Headermessage)
    {
         
        //try
        //{
			DataUtility objDUT = new DataUtility();
			
            String ToEmail, TOC;
            // TOC = objDUT.GetScalar("Select TCDetails from TermsCondition").ToString();
            DataTable dtM = objDUT.GetDataTable("Select mm.loginid,ml.Password,transpassword=ml.epassword,isnull(mm.Emailid,'') as Emailid,mm.regdate,(isnull(mm.fname,'')+' '+isnull(mm.lName,'')) as name From member_Master mm, member_login ml where mm.regno=ml.regno and mm.regno='" + regno + "'");
            ToEmail = dtM.Rows[0]["Emailid"].ToString();
            if (ToEmail != "")
            {
                String SBody;
                SBody = "<table width='65%' border='0' cellspacing='0' cellpadding='0' style='Padding-Left:15px;border-right: #4DBCD2 1px solid; border-top: #4DBCD2 1px solid;font-size: 15px; border-left: #4DBCD2 1px solid; width: 100%; border-bottom: #4DBCD2 1px solid'>";
                SBody += "<tr><td colspan='3' align='left'><br><img src='" + ComLogo+ "' style='height:auto; width:80px;'/><br><br></td></tr>";
                SBody += "<tr><td  align='Left' colspan='3'><br/>Dear " + dtM.Rows[0]["Name"].ToString() + ", <br/><br/>Congratulation !<br/><br/></ td ></ tr > ";
                SBody += "<tr><td  align='Left' colspan='3'>Greetings from "+ Comname +"! We appreciate the steps you have taken to grow personally & professionally.</ td ></ tr > ";
                SBody += "<tr><td>&nbsp;<br></td></tr>";
                SBody += "<tr><td  align='Left' colspan='3'>Login to your account by using the details below:</ td ></ tr > ";
                SBody += "<tr><td>&nbsp;<br></td></tr>";
                SBody += "<tr><td  align='Left' colspan='3'>Your login details:</ td ></ tr > ";
				SBody += "<tr><td>&nbsp;<br></td></tr>";
                SBody += "<tr><td  align='Left' colspan='3'><strong>Username: </strong>" + dtM.Rows[0]["loginid"].ToString() + "</td></tr>";
                SBody += "<tr><td  align='Left' colspan='3'><strong>Password: </strong>" + dtM.Rows[0]["password"].ToString() + "</td></tr>";
                SBody += "<tr><td  align='Left' colspan='3'><strong>Your Pin: </strong>" + dtM.Rows[0]["transpassword"].ToString() + "</td></tr>";
                SBody += "<tr><td>&nbsp;<br></td></tr>";
                //SBody += "<tr><td  align='Left' colspan='3'><a href='https://www.shisu.in/' target='_blank'>Click here to view website</a> </td></tr>";
				SBody += "<tr><td>&nbsp;<br></td></tr>";
                //------------------
                SBody += "<tr><td  align='Left'>Regards,</td></tr>";
                SBody += "<tr><td  align='Left'>Team "+ Comname +",<br/><strong>Transforming lives</strong></ td></tr>";
                

				SBody += "<tr><td>&nbsp;<br></td></tr>";
                //----------------------------------           
                SBody += "</table>";

                //--------------New Code
                System.Net.Mail.MailMessage Email;
                Email = new System.Net.Mail.MailMessage(ComNoreply, ToEmail);
                Email.IsBodyHtml = true;
                Email.Subject = "Welcome to "+Comname;
                Email.Priority = System.Net.Mail.MailPriority.High;
                System.Net.Mail.MailAddress ad = new MailAddress(ComNoreply);
                Email.Bcc.Add(ad);
                Email.Body = SBody;
                System.Net.NetworkCredential webmail = new System.Net.NetworkCredential(ComNoreply, NoPass);
                System.Net.Mail.SmtpClient ms = new SmtpClient(ComsednderPort);
                ms.Credentials = webmail;
                //ms.EnableSsl = true;
                //ms.Port = 587;// 465;
                ms.Send(Email);
                
            }
       //}
       // catch (Exception ex)
       // {
            
       // }
    }


    public static void SendDepositMail(string OrderID)
    {
        DataUtility objCom = new DataUtility();
        string Sendermail = "", SenderMailPassWord = "", SenderSMTP = "", CompanyName = "", Companylogo = "";

        Sendermail = objCom.GetScalar("Select Default_Value from Company_settings where caption='Sender Email'").ToString();
        SenderMailPassWord = objCom.GetScalar("Select Default_Value from Company_settings where caption='Sender Email Password'").ToString();
        SenderSMTP = objCom.GetScalar("Select Default_Value from Company_settings where caption='Sender Email SMTP'").ToString();
        CompanyName = objCom.GetScalar("Select Default_Value from Company_settings where caption='CompanyName'").ToString();
        Companylogo = objCom.GetScalar("Select Default_Value from Company_settings where caption='Company Logo'").ToString();
        try
        {
            DataTable DTOrderDetails = objCom.GetDataTable("Select K.Kitcode,(O.amountusd-O.ActivationFee) as 'kitprice',K.ActivationFee,K.NoOfDays,K.returnPer,O.coinlabel,O.Amount,O.amountusd,O.CoinName,O.Create_time,O.box,O.UserID from BTC_PATMENT O, Kit_Master K where O.kitId=K.kid and O.OrderId=" + OrderID + " ");
            if (DTOrderDetails.Rows.Count > 0)
            {
                string emailid = DTOrderDetails.Rows[0]["box"].ToString();

                String SBody;
                SBody = "<table width='100%' border='0' cellspacing='0' cellpadding='0' style='Padding-Left:15px;border-right: #4DBCD2 1px solid; border-top: #4DBCD2 1px solid;font-size: 15px; border-left: #4DBCD2 1px solid; width: 100%; border-bottom: #4DBCD2 1px solid'>";
                SBody += "<tr><td colspan='4' align='left' style='background-image:url(" + Companylogo + "); height:120px; width:150px; background-repeat:no-repeat;'></td></br></tr>";
                SBody += "<tr><td colspan='3' align='right'>Date: " + DTOrderDetails.Rows[0]["Create_time"].ToString() + "</td></tr>";
                SBody += "<tr><td colspan='4' align='Left'><strong>Dear " + DTOrderDetails.Rows[0]["UserID"].ToString() + ",</strong></td></tr>";

                SBody += "<tr><td  colspan='4' align='left'><br>Package Details:</br></td></tr>";

                SBody += "</br><tr><td  colspan='4' align='left'><strong>Package: " + DTOrderDetails.Rows[0]["Kitcode"].ToString() + "</strong></td></tr>";
                SBody += "<tr><td colspan='4' align='left'><strong>Price: $ " + string.Format("{0:f}", DTOrderDetails.Rows[0]["kitprice"]) + "</strong></td></tr>";
//                SBody += "<tr><td colspan='4' align='Left'><strong>Activation Fee: $ " + string.Format("{0:f}", DTOrderDetails.Rows[0]["ActivationFee"]) + "</strong></td></tr>";
                SBody += "<tr><td colspan='4' align='left'><strong>Total Amount: $ " + string.Format("{0:f}", DTOrderDetails.Rows[0]["AmountUSD"]) + "</strong></td></tr>";
                SBody += "<tr><td  colspan='4' align='Left'><strong>Payment Amount: " + DTOrderDetails.Rows[0]["coinlabel"].ToString() + string.Format("{0:N8}", DTOrderDetails.Rows[0]["Amount"]) + "</strong></td></tr>";
  //              SBody += "<tr><td colspan='4' align='left'><strong>Tenure: " + DTOrderDetails.Rows[0]["NoOfDays"].ToString() + " Days</strong></td></tr>";
    //            SBody += "<tr><td colspan='4'  align='Left'><strong>Daily Profit: " + string.Format("{0:f}", DTOrderDetails.Rows[0]["returnPer"]) + " %</strong></td></tr>";

                SBody += "<tr><td colspan='4' align='Left'><br>Looking forward to your continuous support and financial freedom.<br></td></tr>";
                SBody += "<tr><td colspan='4' align='left' >Best Regards,</td></tr>";
                SBody += "<tr><td colspan='4' align='left' >" + CompanyName + "</td></tr>";

                SBody += "<tr><td colspan='4'>&nbsp;<br></td></tr></table>";
                //------------------

                if (emailid != string.Empty)
                {
                    MailMessage Email = new MailMessage(Sendermail, emailid);
                    Email.IsBodyHtml = true;
                    Email.Subject = "Investment Confirmation";
                    Email.Body = SBody.ToString();
                    Email.To.Add(emailid);
                    System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(Sendermail, SenderMailPassWord);
                    System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(SenderSMTP);
                    mailClient.UseDefaultCredentials = false;
                    mailClient.Credentials = mailAuthentication;
                    mailClient.EnableSsl = true;
                    mailClient.Port = 465;
                    mailClient.Send(Email);
                }
                else
                {

                }
            }
        }
        catch (Exception ex)
        {

        }
    }

    public static void SendEnquiryMail(string Name, string email, string mobile, string message)
    {
        DataUtility objCom = new DataUtility();
        string Sendermail = "", SenderMailPassWord = "", SenderSMTP = "", CompanyName = "", Companylogo = "";

        Sendermail = objCom.GetScalar("Select Default_Value from Company_settings where caption='Sender Email'").ToString();
        SenderMailPassWord = objCom.GetScalar("Select Default_Value from Company_settings where caption='Sender Email Password'").ToString();
        SenderSMTP = objCom.GetScalar("Select Default_Value from Company_settings where caption='Sender Email SMTP'").ToString();
        CompanyName = objCom.GetScalar("Select Default_Value from Company_settings where caption='CompanyName'").ToString();
        Companylogo = objCom.GetScalar("Select Default_Value from Company_settings where caption='Company Logo'").ToString();
        try
        {
            
                String SBody;
                SBody = "<table width='100%' border='0' cellspacing='0' cellpadding='0' style='Padding-Left:15px;border-right: #4DBCD2 1px solid; border-top: #4DBCD2 1px solid;font-size: 15px; border-left: #4DBCD2 1px solid; width: 100%; border-bottom: #4DBCD2 1px solid'>";
                SBody += "<tr><td colspan='4' align='left' style='background-image:url(" + Companylogo + "); height:120px; width:150px; background-repeat:no-repeat;'></td></br></tr>";
                SBody += "<tr><td colspan='3' align='right'>Date: " + DateTime.Now + "</td></tr>";
                SBody += "<tr><td colspan='4' align='Left'><strong>Dear support team,</strong></td></tr>";

                SBody += "<tr><td  colspan='4' align='left'><br>Enquiry Details:</br></td></tr>";

                SBody += "</br><tr><td  colspan='4' align='left'><strong>Name: " + Name + "</strong></td></tr>";
                SBody += "<tr><td colspan='4' align='left'><strong>Email: " + email + "</strong></td></tr>";
                SBody += "<tr><td colspan='4' align='left'><strong>Mobile: " + mobile + "</strong></td></tr>";
                SBody += "<tr><td  colspan='4' align='Left'><strong>Message: " + message + "</strong></td></tr>";
                
                SBody += "<tr><td colspan='4' align='Left'><br><br></td></tr>";
                
                SBody += "<tr><td colspan='4'>&nbsp;<br></td></tr></table>";
            //------------------

            if (email != string.Empty)
            {
                MailMessage Email = new MailMessage(Sendermail, "devendra@alpssoftech.com");
                Email.IsBodyHtml = true;
                Email.Subject = "Emquiry Details";
                Email.Body = SBody.ToString();
                Email.To.Add(email);
                System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(Sendermail, SenderMailPassWord);
                System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(SenderSMTP);
                mailClient.UseDefaultCredentials = false;
                mailClient.Credentials = mailAuthentication;
                mailClient.Send(Email);
            }
        }
        catch (Exception ex)
        {
            
        }
    }


}