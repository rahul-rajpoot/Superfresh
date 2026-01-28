using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.IO;

public partial class test : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    SMS sms = new SMS();
    CompanySettings comSettings;

    string ComLogo, Comname, ComNoreply, ComEpass, ComSenderPort, BodyMessage, Subject, Headermessage;
    SendMail objSent = new SendMail();

    protected void Page_Load(object sender, EventArgs e)
    {
  //      long regno = 3;
  //      comSettings = Session["CompanySettings"] as CompanySettings;
  //      DataTable dtComailsetting = new DataTable();
  //      dtComailsetting = objDUT.GetDataTable("select * from company_mail_settings where caption='Joining Mail' and active=1");
  //      if (dtComailsetting.Rows.Count > 0)
  //      {
            
  //          Comname = comSettings.CompanyName;
  //          ComNoreply = dtComailsetting.Rows[0]["SenderEmailID"].ToString();
  //          ComEpass = dtComailsetting.Rows[0]["SenderPassword"].ToString();
  //          ComLogo = comSettings.Company_Logo;
  //          ComSenderPort = dtComailsetting.Rows[0]["Sender_SMTP"].ToString();
  //          BodyMessage = dtComailsetting.Rows[0]["Body_Message"].ToString();
  //          Subject = dtComailsetting.Rows[0]["Subject"].ToString();
  //          Headermessage = dtComailsetting.Rows[0]["Header_message"].ToString();
  //      }
  //      else
  //      {
  //          Comname = comSettings.CompanyName;
  //          ComNoreply = comSettings.Sender_Email;
  //          ComEpass = comSettings.Sender_Email_Password;
  //          ComLogo = comSettings.Company_Logo;
  //          ComSenderPort = comSettings.Sender_Email_SMTP;
  //      }
  //      objSent.SendWelcomeMail(regno, ComLogo, Comname, ComNoreply, ComEpass, ComSenderPort, BodyMessage, Subject, Headermessage);

		//string msg = "Welcome to Aplus Mart You have been registered with us.  Username: startid  and Password: 123456 Thank You.!";
	//	SendSMS("9311363703", msg);

    }
	public string SendSMS(string mobileNO, string txtmsg)
    {

         try
        {
			//={0}&text={1}&route=2
            objDUT.ExecuteSql("insert into SMS_Record (Mobile,Text) values ('" + mobileNO + "','" + txtmsg + "')");
			int i = Convert.ToInt32(objDUT.GetScalar("select max(id) from SMS_Record where Mobile='"+ mobileNO +"'").ToString());
            string uid = "aplusv";
            string pwd = "aplusv";
            string gsmsenderid = "APLUSV";
            string cdmasenderid = ""; //txtcdmasenderid.Text.Trim();
            string mob = mobileNO.Trim();
            string msg = txtmsg.Trim();
            string strRequest = "user=" + uid + "&password=" + pwd + "&senderid=" + gsmsenderid + "&channel=TRANS&DCS=0&flashsms=0&number=91" + mob + "&text=" + System.Web.HttpUtility.UrlDecode(msg) + "&route=2";
            string url = "http://94.130.251.12/api/mt/SendSMS?";
            //StreamWriter myWriter = null;
			
			//Response.Write(url + strRequest+"<br>AA<br>");


            WebRequest request = HttpWebRequest.Create(url + strRequest);
            WebResponse response = request.GetResponse();
            StreamReader reader = new StreamReader(response.GetResponseStream());
            string urlText = reader.ReadToEnd();
            return urlText;
                //Response.Write(urlText);

                //HttpWebRequest objRequest = (HttpWebRequest)WebRequest.Create(url + strRequest);
                //    objRequest.Method = "POST";
                //    objRequest.ContentLength = strRequest.Length;
                //    objRequest.ContentType = "application/x-www-form-urlencoded";
                //    myWriter = new StreamWriter(objRequest.GetRequestStream());
                //    objDUT.ExecuteSql("update SMS_Record set Status=1 where id='" + i + "'");
                //     myWriter.Write(strRequest);
                //    myWriter.Close();
                //    HttpWebResponse objResponse = (HttpWebResponse)objRequest.GetResponse();
                //    using (StreamReader sr = new StreamReader(objResponse.GetResponseStream()))
                //    {
                //        Result_FromSMS = sr.ReadToEnd();
                //        sr.Close();
                //    }
                //Response.Write(Result_FromSMS);
                //return Result_FromSMS;

            }
          catch (System.Exception ex)
          {
              return ex.Message;
          }
     
    }


    protected void bt_Click(object sender, EventArgs e)
    {
        if (txt1.Text == "")
        {
            lbl1.Text = "Enter order no";
            return;
        }
        Session["mpoid"] = txt1.Text;// "2585";
        Response.Redirect("Payment/BillDesk/PayRequest.aspx");
    }
}