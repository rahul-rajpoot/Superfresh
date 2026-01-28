using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Net;
using System.IO;

/// <summary>
/// Summary description for SMS
/// </summary>
public class SMS
{
    DataUtility objDUT = new DataUtility();
    public SMS()
    {
        //
        // TODO: Add constructor logic here
        //
    }


    public string SendSMS(string mobileNO, string txtmsg)
    {


        try
        {
            //={0}&text={1}&route=2
            objDUT.ExecuteSql("insert into SMS_Record (Mobile,Text) values ('" + mobileNO + "','" + txtmsg + "')");
            int i = Convert.ToInt32(objDUT.GetScalar("select max(id) from SMS_Record where Mobile='" + mobileNO + "'").ToString());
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

}