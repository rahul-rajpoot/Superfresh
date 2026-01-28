using System;
using System.Collections.Generic;
using System.Web;
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script;
using System.Runtime.Serialization.Json;
using System.Collections;
using AjaxControlToolkit;
using System.Collections.Specialized;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using System.Net.Mail;
using System.Net;
using System.Globalization;
using System.Web.SessionState;
using System.Text;
using System.Configuration;
using System.Xml;

using SmartSoft.QueryStringEncryption;

/// <summary>
/// Summary description for getdata
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 


[System.Web.Script.Services.ScriptService]
public class getdata : System.Web.Services.WebService
{


    DataUtility objDUT = new DataUtility();

    Utility objUT = new Utility();
    SqlDataReader sdr;
    SMS sms = new SMS();
    public getdata()
    {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }

    /// <summary>
    /// Calender Picker Values Seprate into From and To in Number Format 
    /// Ex:- July 8, 2014 - August 6, 2014 
    /// From => 07/08/2014
    /// To => 08/08/2014
    /// </summary>
    /// <param name="date">string</param>
    /// <returns>Array</returns>
    /// <example>[0]= From </example>
    ///  <example>[1]= To </example>
    public string[] DateFormat(string date)
    {
        string[] From_To_Date = new string[2];
        try
        {
            int Month = 0; string Day = null; string year = null;
            string completedate = date.Trim();
            string[] FromandTo = completedate.Split('-');
            for (int i = 0; i < FromandTo.Length; i++)
            {

                string[] ss = FromandTo[i].Split(' ');
                for (int j = 0; j < ss.Length; j++)
                {
                    if (i == 0)
                    {
                        Month = DateTime.ParseExact(ss[0], "MMMM", System.Globalization.CultureInfo.InvariantCulture).Month;
                        Day = ss[1].ToString();
                        int index1 = ss[1].IndexOf(',');
                        if (index1 != -1)
                        {
                            Day = ss[1].Remove(index1, 1);
                            Day = (Convert.ToInt32(Day) + 1).ToString();
                        }
                        year = ss[2].ToString();
                        From_To_Date[i] = Convert.ToString(Month) + "/" + Day + "/" + year;
                    }

                    if (i == 1)
                    {
                        Month = DateTime.ParseExact(ss[1], "MMMM", System.Globalization.CultureInfo.InvariantCulture).Month;
                        Day = ss[2].ToString();
                        int index1 = ss[2].IndexOf(',');
                        if (index1 != -1)
                        {
                            Day = ss[2].Remove(index1, 1);
                            Day = (Convert.ToInt32(Day) + 1).ToString();
                        }
                        year = ss[3].ToString();
                        From_To_Date[i] = Convert.ToString(Month) + "/" + Day + "/" + year;
                    }

                }


            }
        }
        catch (Exception excep)
        {
            From_To_Date[0] = "";
            From_To_Date[1] = "";
        }

        return From_To_Date;
    }
    protected DateTime DateFormat1(string str)
    {
        string[] str1;
        str1 = str.Split('/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }



    [WebMethod]
    public List<Payout> GetPayid(string YearMonthType, string YearString)
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select payid, pay=(cast(payid as varchar)+'->'+convert(varchar(10), payfrom,103)+'-'+convert(varchar(10),payTo,103)) from payout order by payid desc";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["pay"].ToString();
                Payout.payid = Convert.ToInt32(sdr["payid"].ToString());

                PayoutList.Add(Payout);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return PayoutList;
    }
    
    [WebMethod]
    public int Insertstate(state_Param proParam)
    {

        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@CID", SqlDbType.VarChar, 4);
        param[0].Value = proParam.CID;

        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;
        param[3] = new SqlParameter("@stateName", SqlDbType.VarChar, 250);
        param[3].Value = proParam.stateName;
        param[4] = new SqlParameter("@Active", SqlDbType.VarChar, 4);
        param[4].Value = proParam.Active;
        param[5] = new SqlParameter("@SID", SqlDbType.Int);
        param[5].Value = proParam.SID;
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageState");
        return res;
    }
    [WebMethod]
    public List<dispatchmode> getdispatchmode1(int did)
    {
        string query = string.Empty;
        List<dispatchmode> dmodeList = new List<dispatchmode>();
        try
        {
            query = "Select did,dmodename from dispatchmode where dactive=1 and did in(1,2,3)  ";
            if (did != 0)
            {
                query += " and kid='" + did + "' order by kittype asc ";
            }
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                dispatchmode kit = new dispatchmode();
                kit.did = Int32.Parse(sdr["did"].ToString());
                kit.dmode = sdr["dmodename"].ToString();
                dmodeList.Add(kit);
            }
        }
        catch (Exception ex)
        {
        }
        return dmodeList;
    }
    [WebMethod]
    public string StateCheck(string username, string countryID)
    {
        string status = "false";
        try
        {
            string query = "Select Count(Statename) from state where statename='" + username + "' and cid='" + countryID + "'";
            int loginid = Convert.ToInt32(objDUT.GetScalar(query));
            if (loginid <= 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    [WebMethod]
    public List<Mail> GetMailss(string regNo)
    {
        List<Mail> mailList = new List<Mail>();
        try
        {
            sdr = objDUT.GetDataReader(@"Select I.MsgID, I.MsgType, I.MsgSubject,M.LoginID,M1.Loginid,I.brID, Cast(I.msgDate as varchar),I.Message,I.ActiveFlag, I.seen from member_Inbox I, member_Master M, member_Master M1 where I.ToRegNo=" + regNo + " and I.fromRegNo=M.RegNo and I.toRegNo=M1.regNo");


            while (sdr.Read())
            {
                Mail mail = new Mail();
                mail.msgID = sdr.GetInt64(0);
                mail.msgType = sdr.GetString(1);
                mail.msgSubject = sdr.GetString(2);
                mail.fromRegNo = sdr.GetString(3);
                mail.toRegNo = sdr.GetString(4);
                mail.brid = sdr.GetInt32(5);
                mail.msgDate = sdr.GetString(6);
                mail.Message = sdr.GetString(7);
                mail.activeFlag = sdr.GetBoolean(8);
                mail.seen = sdr.GetBoolean(9);
                mailList.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return mailList;
    }
    /// <summary>
    /// Pupose : Get all Member_Message
    /// pages : mailbox.aspx
    /// </summary>
    /// <param name="PageIndex">int</param>
    /// <param name="PageSize">int</param>
    /// <returns></returns>
    /// 

    [WebMethod]
    public string UpdateCompanyMailSetting(int Comsid, string SenderMail, string SenderPassword, string SenderMailSMPT, string BodyMessage, string subject, string Headermessage, string QueryType)
    {
        string returnValue = string.Empty;
        try
        {
            int i = objDUT.ExecuteSql("Update  [company_mail_settings] set Body_Message='" + BodyMessage + "',SenderEmailId='" + SenderMail + "',SenderPassword='" + SenderPassword + "',Sender_SMTP='" + SenderMailSMPT + "',Subject='" + subject + "',Header_message='" + Headermessage + "' where Comsid=" + Comsid + "");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }
    

    [WebMethod]
    public List<MemberMail> GetMails(Message_Param message)
    {
        List<MemberMail> mailList = new List<MemberMail>();
        try
        {
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@PageIndex", SqlDbType.Int);
            param[0].Value = message.PageIndex;
            param[1] = new SqlParameter("@PageSize", SqlDbType.Int);
            param[1].Value = message.PageSize;
            param[2] = new SqlParameter("@loginid", SqlDbType.VarChar, 500);
            param[2].Value = message.Loginid;
            param[3] = new SqlParameter("@regno", SqlDbType.BigInt);
            param[3].Value = 0;
            sdr = objDUT.GetDataReaderSP(param, "SP_AdminMailbox");
            while (sdr.Read())
            {
                MemberMail mail = new MemberMail();
                mail.msgID = Convert.ToInt64(sdr["MsgID"].ToString());
                mail.msgType = sdr["MsgType"].ToString();
                mail.msgSubject = sdr["MsgSubject"].ToString();
                mail.fromRegNo = sdr["LoginID"].ToString();
                mail.toRegNo = sdr["LoginID"].ToString();
                mail.msgDate = sdr["Date"].ToString();
                mail.Message = sdr["Message"].ToString();
                mail.smalltext = sdr["Smalltext"].ToString();
                mail.seen = sdr["msgseen"].ToString();
                mail.Regno = sdr["FromRegNo"].ToString();
                mail.Attachments = sdr["MsgAttachments"].ToString();
                mailList.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return mailList;
    }


    [WebMethod]
    public string AddAnnouncement(int AnID, string AnnText,string view)
    {
        string returnValue = string.Empty;
        try
        {
            int i = objDUT.ExecuteSql("Insert into [eventNews] values('" + AnnText + "','" + DateTime.UtcNow.ToString() + "',1,'" + view + "')");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }

    [WebMethod]
    public string AddAnnouncement1(int AnID, string name,  string gender, string mobile, string companyname, string designation, string videourl,string address, string country, string state, string city, string pin, string AnnText, string view,string heading)
    {
       
        string returnValue = string.Empty;
        long imageid;
        long imagremove;
        try
        {
           
             imageid = Convert.ToInt64(objDUT.GetScalar("select max(TID) from testimonial"))+1;
             long i = objDUT.ExecuteSql("Insert into [testimonial] values('" + name + "','" + gender + "','+91'," + mobile + ",'" + companyname + "','" + designation + "',(select imgurl from testimonialimg where imgurlid='" + imageid + "'),'" + address + "','" + country + "','" + state + "','" + city + "','" + pin + "','" + AnnText + "','" + DateTime.UtcNow.ToString() + "',1,'" + view + "','" + heading + "','" + videourl + "',0)");
            returnValue = i.ToString();
            imagremove = Convert.ToInt64(objDUT.ExecuteSql("truncate table testimonialimg "));
        }
        catch
        {

        }
        return returnValue;
        
    }


    [WebMethod]
    public string Addcategory(int AnID, string categoryname)
    {

        string returnValue = string.Empty;
       // long imageid;
        try
        {

           // imageid = Convert.ToInt64(objDUT.GetScalar("select max(GID) from gallery")) + 1;
            int i = objDUT.ExecuteSql("Insert into [categoryname] (CreatedCategory,Date,activeFlag,DisPlay)values('" + categoryname + "',getdate(),1," + AnID + ")");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }
    

    [WebMethod]
    public string AddGallery(int AnID, string category, string name, string url)
    {

        string returnValue = string.Empty;
        long imageid;
        string catname;
        long gallerimag;
        string imgUrl = "";
       
        try
        {

            imgUrl = objDUT.GetScalar("select top 1 imgurl from galleryimg order by imgid desc").ToString();
            catname = objDUT.GetScalar("select createdcategory from categoryname where CID='" + category + "'").ToString();

            int i = objDUT.ExecuteSql("Insert into [gallery] (name,images,videourl,CID,activeflag,display,Date,categoryname) values('" + name + "','" + imgUrl + "','" + url + "','" + category + "',1,0,getdate(),'" + catname + "')");
            gallerimag = Convert.ToInt64(objDUT.ExecuteSql("truncate table galleryimg"));
            returnValue = i.ToString();
        }
        catch
        {
            //gallerimag = Convert.ToInt64(objDUT.ExecuteSql("truncate table galleryimg"));
        }
        return returnValue;
    }

    [WebMethod]
    public string AddNews(int NeID, string NewsText)
    {
        string returnValue = string.Empty;
        try
        {
            int i = objDUT.ExecuteSql("Insert into [News] values('" + NewsText + "','" + DateTime.UtcNow.ToString() + "',1,1)");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }

    [WebMethod]
    public List<Mail> GetAnnouncement(string annID)
    {

        List<Mail> mailList = new List<Mail>();
        try
        {
            if (annID == "")
            {

                sdr = objDUT.GetDataReader(@"Select Newsid, News, cast(NewsDate as varchar) as newDate, activeFlag, Display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'Announcment' when '1' then 'News' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end , 'ChangeStatuscolour' = case activeFlag when '1' then 'success' when '0' then 'warning' end ,'ChangeStatustext' = case activeFlag when '1' then 'Active' when '0' then 'Deactive' end    from [eventNews] where activeFlag in (1, 0) order by Newsid desc");
                //sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where activeFlag in (1, 0) order by Newsid desc");
               // sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='234569'");
            }
            else
            {

                sdr = objDUT.GetDataReader(@"Select Newsid, News, cast(NewsDate as varchar) as newDate, activeFlag, Display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'Announcment' when '1' then 'News' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end , 'ChangeStatuscolour' = case activeFlag when '1' then 'success' when '0' then 'warning' end ,'ChangeStatustext' = case activeFlag when '1' then 'Active' when '0' then 'Deactive' end    from [eventNews] where NewsID='" + annID + "'");
               // sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='" + annID + "'");
                //sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='234569'");
            }

            while (sdr.Read())
            {
                Mail mail = new Mail();
                mail.msgID = sdr.GetInt32(0);
                mail.Message = sdr.GetString(1);
                mail.msgDate = sdr.GetString(2);
                mail.activeFlag = sdr.GetBoolean(3);
                mail.display = sdr.GetInt32(4);
                mail.ChangeStatus = sdr.GetString(5);
                mail.DisplaySide = sdr.GetString(6);
                mail.StsIcon = sdr.GetString(7);
                mail.smalltext = sdr.GetString(8);
                mail.msgType = sdr.GetString(9);
                mailList.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return mailList;
    }


    [WebMethod]
    public List<Mail> Gettestimonial(string annID)
    {

        List<Mail> mailList = new List<Mail>();
        try
        {
            if (annID == "")
            {

				sdr = objDUT.GetDataReader(@"select TID, name,description,cast(Testdate as varchar) as Date,activeflag,display,'changestatus'=case activeflag when '1' then 'Deactivate' when '0' then 'Activate' end, 'DisplayView' = case Display when '0' then 'Testimonial' when '1' then 'Testimonial'  end, 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end,testimonialheading,address,gender,cast(mobileno as varchar)as mobileno,cast(publish as int)as publish,'Publishsta' = case publish when '1' then 'Publish' when '0' then 'Not Publish' end,'changestatustext'=case activeflag when '1' then 'Active' when '0' then 'Deactive' end from [testimonial] where activeflag in(1,0) order by TID desc");
               // sdr = objDUT.GetDataReader(@"select TID, name,description,cast(Testdate as varchar) as Date,activeflag,display,'changestatus'=case activeflag when '1' then 'Deactivate' when '0' then 'Activate' end, 'DisplayView' = case Display when '0' then 'Testimonial' when '1' then 'Testimonial'  end, 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end from [testimonial] where activeflag in(1,0) order by TID desc");
                //sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where activeFlag in (1, 0) order by Newsid desc");
                // sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='234569'");
            }
            else
            {
				sdr = objDUT.GetDataReader(@"select TID,name,description,cast(Testdate as varchar) as Date,activeflag,display,'changestatus'=case activeflag when '1' then 'Deactivate' when '0' then 'Activate' end,'DisplayView' = case Display when '0' then 'Testimonial' when '1' then 'Testimonial'  end, 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end,testimonialheading,address,gender,cast(mobileno as varchar)as mobileno,cast(publish as int)as publish,'Publishsta' = case publish when '1' then 'Publish' when '0' then 'Not Publish' end,'changestatustext'=case activeflag when '1' then 'Active' when '0' then 'Deactive' end  from [testimonial] where TID='" + annID + "'");
                //sdr = objDUT.GetDataReader(@"select TID,name,description,cast(Testdate as varchar) as Date,activeflag,display,'changestatus'=case activeflag when '1' then 'Deactivate' when '0' then 'Activate' end  from [testimonial] where TID='" + annID + "'");
                // sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='" + annID + "'");
                //sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='234569'");
            }

            while (sdr.Read())
            {
                Mail mail = new Mail();
               
                mail.msgID = sdr.GetInt32(0);
                mail.name = sdr.GetString(1);
                mail.Message = sdr.GetString(2);
                 mail.Date = sdr.GetString(3);
                 mail.activeFlag = sdr.GetBoolean(4);
                 mail.display = sdr.GetInt32(5);
                 mail.ChangeStatus = sdr.GetString(6);
                 mail.DisplaySide = sdr.GetString(7);
                 mail.StsIcon = sdr.GetString(8);
                 //mail.Message = sdr.GetString(8);
				 mail.testimonialheading = sdr.GetString(9);
                 mail.address = sdr.GetString(10);
                 mail.gender = sdr.GetString(11);
                 mail.mobile = sdr.GetString(12);
                 mail.publish = sdr.GetInt32(13);
                 mail.publishsta = sdr.GetString(14);
                mail.changestatustext = sdr.GetString(15);
                mailList.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return mailList;
    }
    //=====================================================================================================
    [WebMethod]
    public string updatetestimonialbyid(string annID,string name,string gender,string testimonialheading,string address,string message,int publish)
    {
        string returnValue = string.Empty;
        try
        {
            int i = objDUT.ExecuteSql("Update  [testimonial] set name='" + name + "',testimonialheading='" + testimonialheading + "',address='"+address+"',description='"+message+"',gender='"+gender+"',publish='"+publish+"'  where TID='" + annID + "'");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }




    //=====================================================================================================
    [WebMethod]
    public List<Mail> Gettestimonialatindex(string annID)
    {

        List<Mail> mailList = new List<Mail>();
        try
        {
            if (annID == "")
            {

                sdr = objDUT.GetDataReader(@"select TID,images ,description,cast(Testdate as varchar) as Date,name,address from [testimonial] where activeflag in(1,0) order by TID desc");
                //sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where activeFlag in (1, 0) order by Newsid desc");
                // sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='234569'");
            }
            else
            {

                sdr = objDUT.GetDataReader(@"select TID,images,description,cast(Testdate as varchar) as Date,name,address from [testimonial] where TID='" + annID + "'");
                // sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='" + annID + "'");
                //sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='234569'");
            }

            while (sdr.Read())
            {
                Mail mail = new Mail();
                mail.msgID = sdr.GetInt32(0);
                mail.images = sdr.GetString(1);
                mail.description = sdr.GetString(2);
                mail.Date = sdr.GetString(3);
                mail.name = sdr.GetString(4);
                mail.address = sdr.GetString(5);
               
                mailList.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return mailList;
    }


    [WebMethod]
    public List<Mail> Getgallery(string annID)
    {

        List<Mail> mailList = new List<Mail>();
        try
        {
            if (annID == "")
            {

                sdr = objDUT.GetDataReader(@"select GID, categoryname,name,cast(Date as varchar) as Date,activeflag,display,'changestatus'=case activeflag when '1' then 'Deactivate' when '0' then 'Activate' end, images, 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end,videourl=(REPLACE(videourl, 'https://youtu.be/', '')) from [gallery] where activeflag in(1,0) order by GID desc");
                //sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where activeFlag in (1, 0) order by Newsid desc");
                // sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='234569'");
            }
            else
            {

                sdr = objDUT.GetDataReader(@"select GID,categoryname,name,cast(Date as varchar) as Date,activeflag,display,'changestatus'=case activeflag when '1' then 'Deactivate' when '0' then 'Activate' end,images,videourl=(REPLACE(videourl, 'https://youtu.be/', ''))  from [gallery] where GID='" + annID + "'");
                // sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='" + annID + "'");
                //sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display , 'ChangeStatus' = case activeFlag when '1' then 'Deactivate' when '0' then 'Activate' end , 'DisplayView' = case Display when '0' then 'On Visitor Page' when '1' then 'On Home' when '2' then 'Both' end  , 'ChangeStatus' = case activeFlag when '1' then 'icon-remove' when '0' then 'icon-ok' end    from [eventNews] where    NewsID='234569'");
            }

            while (sdr.Read())
            {
                Mail mail = new Mail();
                mail.msgID = sdr.GetInt32(0);
                mail.createdcategory = sdr.GetString(1);
                mail.name = sdr.GetString(2);
                mail.Date = sdr.GetString(3);
                mail.activeFlag = sdr.GetBoolean(4);
                mail.display = sdr.GetInt32(5);
                mail.ChangeStatus = sdr.GetString(6);
                mail.DisplaySide = "../" + sdr.GetString(7);
                mail.StsIcon = sdr.GetString(8);
                mail.Message = sdr.GetString(9);
                mailList.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return mailList;
    }


    [WebMethod]
    public List<Mail> GetNews(string annID)
    {

        List<Mail> mailList = new List<Mail>();
        try
        {
            if (annID == "")
            {
                sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display  from [News] where activeFlag=1");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"Select NewsID, News, cast(newsDate as varchar) as newDate, activeFlag, display  from [News] where NewsID='" + annID + "'");
            }

            while (sdr.Read())
            {
                Mail mail = new Mail();
                mail.msgID = sdr.GetInt32(0);
                mail.Message = sdr.GetString(1);
                mail.msgDate = sdr.GetString(2);
                mail.activeFlag = sdr.GetBoolean(3);
                mail.display = sdr.GetInt32(4);
                mailList.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return mailList;
    }
    [WebMethod]
    public string DeleteAnnouncement(int AnID)
    {
        string returnValue = string.Empty;
        try
        {
            bool Current_status = (bool)objDUT.GetScalar("Select activeflag from eventNews where Newsid='" + AnID + "'");
            string Status = Current_status == true ? "0" : "1";
            int i = objDUT.ExecuteSql("Update [eventNews] set activeFlag='" + Status + "' where NewsID=" + AnID + "");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }


    [WebMethod]
    public string Deletetestimonial(int AnID)
    {
        string returnValue = string.Empty;
        try
        {
            bool Current_status = (bool)objDUT.GetScalar("Select activeflag from testimonial where TID='" + AnID + "'");
            string Status = Current_status == true ? "0" : "1";
            int i = objDUT.ExecuteSql("Update [testimonial] set activeFlag='" + Status + "' where TID=" + AnID + "");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }

    [WebMethod]
    public string Deletegallery(int AnID)
    {
        string returnValue = string.Empty;
        try
        {
            bool Current_status = (bool)objDUT.GetScalar("Select activeflag from gallery where GID='" + AnID + "'");
            string Status = Current_status == true ? "0" : "1";
            int i = objDUT.ExecuteSql("Update [gallery] set activeFlag='" + Status + "' where GID=" + AnID + "");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }



    [WebMethod]
    public string DeleteNews(int AnID)
    {
        string returnValue = string.Empty;
        try
        {
            int i = objDUT.ExecuteSql("Update [News] set activeFlag=0 where NewsID=" + AnID + "");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }
    [WebMethod]
    public string DeleteAnnouncement_new(int AnID)
    {
        string returnValue = string.Empty;
        try
        {
            //            Query = @"select *, (case when active=1 then 'Deactivate' else 'Activate' End )as Status,(case when active=1 then 'Active' else 'Not Active' End )as catstatus from Brand_master order by brandid";
            int i = objDUT.ExecuteSql("Delete from  [eventNews]  where Newsid=" + AnID + "");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }
    [WebMethod]
    public string DeleteBrand(int BrandID)
    {
        string returnValue = string.Empty;
        try
        {

            int i = objDUT.ExecuteSql("Delete from  [brand_master]  where brandid=" + BrandID + "");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }
    [WebMethod]
    public string Deletetestimonial_new(int AnID)
    {
        string returnValue = string.Empty;
        try
        {

            int i = objDUT.ExecuteSql("Delete from  [testimonial]  where TID=" + AnID + "");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }
    [WebMethod]
    public string Deletegallery_new(int AnID)
    {
        string returnValue = string.Empty;
        try
        {

            int i = objDUT.ExecuteSql("Delete from  [gallery]  where GID=" + AnID + "");
            returnValue = i.ToString();
        }
        catch
        {

        }
        return returnValue;
    }


    [WebMethod]
    public List<Epin> GetRawpin(string sePinID, string count)
    {

        List<Epin> epinList = new List<Epin>();
        //try
        //{
        if (sePinID == "0")
        {
            sdr = objDUT.GetDataReader(@"Select EPinid, EpinNumber, EpinCode, RegNo, sePinID, cast(gDate as varchar) as gDate, Kid  from Epin_Master where eActive=1 and sepinid=0");
        }
        else if (count == "0")
        {
            sdr = objDUT.GetDataReader(@"Select EPinid, EpinNumber, EpinCode, RegNo, sePinID, cast(gDate as varchar) as gDate, Kid  from Epin_Master where eActive=1 and SepinID=0 and regno=0");
        }
        else
        {
            sdr = objDUT.GetDataReader(@"Select top " + count + " EPinid, EpinNumber, EpinCode, RegNo, sePinID, cast(gDate as varchar) as gDate, Kid  from Epin_Master where eActive=1 and sepinid=0 and regno=0 order by epinid desc");
        }

        while (sdr.Read())
        {
            Epin epin = new Epin();
            epin.epinID = sdr.GetInt64(0);
            epin.epinNumber = sdr.GetString(1);
            epin.epinCode = sdr.GetString(2);
            epin.RegNo = sdr.GetInt64(3);
            epin.SePinID = sdr.GetInt64(4);
            epin.gDate = sdr.GetString(5);
            epin.kid = sdr.GetInt32(6);
            epinList.Add(epin);
        }
        //}
        //catch (Exception ex)
        //{


        //}
        return epinList;
    }
    [WebMethod]
    public List<Epin> GetEpin(string sePinID, string count)
    {

        List<Epin> epinList = new List<Epin>();
        //try
        //{
        if (sePinID == "0")
        {
            sdr = objDUT.GetDataReader(@"Select EPinid, EpinNumber, EpinCode, RegNo, sePinID, cast(gDate as varchar) as gDate, Kid  from Epin_Master where eActive=1 and sepinid=0");
        }
        else if (count == "0")
        {
            sdr = objDUT.GetDataReader(@"Select EPinid, EpinNumber, EpinCode, RegNo, sePinID, cast(gDate as varchar) as gDate, Kid  from Epin_Master where eActive=1 and SepinID='" + sePinID + "'");
        }
        else
        {
            sdr = objDUT.GetDataReader(@"Select top " + count + " EPinid, EpinNumber, EpinCode, RegNo, sePinID, cast(gDate as varchar) as gDate, Kid  from Epin_Master where eActive=1 order by epinid desc");
        }

        while (sdr.Read())
        {
            Epin epin = new Epin();
            epin.epinID = sdr.GetInt64(0);
            epin.epinNumber = sdr.GetString(1);
            epin.epinCode = sdr.GetString(2);
            epin.RegNo = sdr.GetInt64(3);
            epin.SePinID = sdr.GetInt64(4);
            epin.gDate = sdr.GetString(5);
            epin.kid = sdr.GetInt32(6);
            epinList.Add(epin);
        }
        //}
        //catch (Exception ex)
        //{


        //}
        return epinList;
    }
    [WebMethod]
    public string AddEpin(string Quantity)
    {
        string returnValue = string.Empty;
        try
        {
            SqlParameter[] p = new SqlParameter[2];
            p[0] = new SqlParameter("@qty", DbType.Int32);
            p[0].Value = Convert.ToInt32(Quantity);
            p[1] = new SqlParameter("@intResult", DbType.Int32);
            p[1].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(p, "Sp_GenerateEpin").ToString();

        }
        catch
        {

        }
        return returnValue;
    }

    [WebMethod]
    public List<ManageDistrict> GetDist(int CID)
    {

        List<ManageDistrict> DistList = new List<ManageDistrict>();
        try
        {
            if (CID <= 0)
            {
                sdr = objDUT.GetDataReader(@"select  S.CID,S.Sid, S.StateName,D.distID,D.DistName,D.Active,Active=(case when D.Active=1 then 'Active'else 'De-Active' End) From State S,District D  where D.SID=S.SID and S.CID='96' order by D.DistName ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select  S.CID,S.Sid,S.StateName,D.distID,D.DistName, D.Active,Active=(case when D.Active=1 then 'Active'else 'De-Active' End) From State S,District D  where D.SID=S.SID and D.distID='" + CID + "' and S.CID='96' order by D.DistName ");

            }


            while (sdr.Read())
            {
                ManageDistrict dist = new ManageDistrict();


                dist.CID = Convert.ToInt32(sdr["CID"].ToString());
                dist.SID = Convert.ToInt32(sdr["Sid"].ToString());
                dist.distID = Convert.ToInt32(sdr["distID"].ToString());
                dist.Statename = sdr["StateName"].ToString();
                dist.DistName = sdr["DistName"].ToString();
                int status = Convert.ToInt32(Convert.ToBoolean(sdr["Active"].ToString()));
                dist.Active = status == 1 ? "Acitve" : "Deactive";
                dist.Activeclass = status == 1 ? "success" : "warning";
                dist.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                dist.statusText = status == 1 ? "Deactivate" : "Activate";



                DistList.Add(dist);
            }
        }
        catch (Exception ex)
        {


        }
        return DistList;
    }

    [WebMethod]
    public string SellEpin(string sellBy, string reqID, string LoginID, string Name, string Location, string State, string Address, string KCode, string Quantity, string payMode, string payDate, string payNo, string payBank, string price, string uKid, string Discount)
    {
        int reqid = 0;
        try
        {
            if (reqID == "" || reqID == null)
            {
                reqid = 0;
            }
            else
            {
                reqid = Convert.ToInt32(reqID);
            }
        }
        catch (Exception excep)
        {
            reqid = 0;
        }
        string returnValue = string.Empty;
        long regNo = objUT.GetRegistrationNo(LoginID);

        //**************** get kit & Price details ******   
        Decimal Amount = 0, kitPrice = 0;
        int kid = 0;
        kid = Convert.ToInt32(uKid);
        if (kid != 24)
        {
            DataTable dt = objDUT.GetDataTable("Select kid, KitPrice from kit_master where kitCode='" + KCode + "'");
            kitPrice = Convert.ToDecimal(dt.Rows[0]["KitPrice"].ToString());
            kid = Convert.ToInt32(dt.Rows[0]["kid"].ToString());

            Amount = (kitPrice * Convert.ToDecimal(Quantity));
            dt.Dispose();
            //***********************************************
        }
        else
        {
            kitPrice = Convert.ToDecimal(price);
            Amount = (kitPrice * Convert.ToDecimal(Quantity));
        }
        try
        {
            SqlParameter[] p = new SqlParameter[18];
            p[0] = new SqlParameter("@RefRegNo", DbType.Int64);
            p[0].Value = regNo;
            p[1] = new SqlParameter("@SEName", DbType.String);
            p[1].Value = Name;
            p[2] = new SqlParameter("@SEAddress", DbType.String);
            p[2].Value = Address;
            p[3] = new SqlParameter("@SEMobile", DbType.String);
            p[3].Value = "";
            p[4] = new SqlParameter("@SECity", DbType.String);
            p[4].Value = Location;
            p[5] = new SqlParameter("@SEState", DbType.String);
            p[5].Value = State;
            p[6] = new SqlParameter("@SEQty", DbType.Int32);
            p[6].Value = Convert.ToInt32(Quantity);
            p[7] = new SqlParameter("@SEPaymode", DbType.String);
            p[7].Value = payMode;
            p[8] = new SqlParameter("@SEPayDate", DbType.DateTime);
            p[8].Value = Convert.ToDateTime(payDate);
            p[9] = new SqlParameter("@SERefNo", DbType.String);
            p[9].Value = payNo;
            p[10] = new SqlParameter("@SEBankName", DbType.String);
            p[10].Value = payBank;
            p[11] = new SqlParameter("@SEAmount", DbType.Decimal);
            p[11].Value = Amount;
            p[12] = new SqlParameter("@kid", DbType.Int32);
            p[12].Value = kid;
            p[13] = new SqlParameter("@kprice", DbType.Decimal);
            p[13].Value = kitPrice;
            p[14] = new SqlParameter("@reqid", DbType.Int32);
            p[14].Value = reqid;
            p[15] = new SqlParameter("@sellby", DbType.Int32);
            p[15].Value = 0;
            p[16] = new SqlParameter("@intResult", DbType.Int32);
            p[16].Direction = ParameterDirection.Output;
            p[17] = new SqlParameter("@Discount", DbType.Decimal);
            p[17].Value = Discount;


            returnValue = objDUT.ExecuteSqlSP(p, "SP_SaleNewEpin").ToString();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;

    }


    [WebMethod]
    public string genkycepin(string sellBy, string reqID, string LoginID, string Name, string Location, string State, string Address, string KCode, string Quantity)
    {
        string returnValue = string.Empty;

        int reqid = 0;
        try
        {
            if (reqID == "" || reqID == null)
            {
                reqid = 0;
            }
            else
            {
                reqid = Convert.ToInt32(reqID);
            }
        }
        catch (Exception excep)
        {
            reqid = 0;
        }

        long regNo = objUT.GetRegistrationNo(LoginID);

        //**************** get kit & Price details ******   
        Decimal Amount = 0, kitPrice = 0;
        int kid = 0;
        DataTable dt = objDUT.GetDataTable("Select kid, KitPrice from kit_master where kitCode='" + KCode + "'");
        kitPrice = Convert.ToDecimal(dt.Rows[0]["KitPrice"].ToString());
        kid = Convert.ToInt32(dt.Rows[0]["kid"].ToString());
        Amount = (kitPrice * Convert.ToDecimal(Quantity));
        dt.Dispose();
        //***********************************************

        try
        {
            SqlParameter[] p = new SqlParameter[17];
            p[0] = new SqlParameter("@RefRegNo", DbType.Int64);
            p[0].Value = regNo;
            p[1] = new SqlParameter("@SEName", DbType.String);
            p[1].Value = Name;
            p[2] = new SqlParameter("@SEAddress", DbType.String);
            p[2].Value = Address;
            p[3] = new SqlParameter("@SEMobile", DbType.String);
            p[3].Value = "";
            p[4] = new SqlParameter("@SECity", DbType.Int32);
            p[4].Value = Location;
            p[5] = new SqlParameter("@SEState", DbType.Int32);
            p[5].Value = State;
            p[6] = new SqlParameter("@SEQty", DbType.Int32);
            p[6].Value = Convert.ToInt32(Quantity);
            p[7] = new SqlParameter("@SEPaymode", DbType.String);
            p[7].Value = "";
            p[8] = new SqlParameter("@SEPayDate", DbType.DateTime);
            p[8].Value = "";
            p[9] = new SqlParameter("@SERefNo", DbType.Int64);
            p[9].Value = 0;
            p[10] = new SqlParameter("@SEBankName", DbType.String);
            p[10].Value = "";
            p[11] = new SqlParameter("@SEAmount", DbType.Decimal);
            p[11].Value = Amount;
            p[12] = new SqlParameter("@kid", DbType.Int32);
            p[12].Value = kid;
            p[13] = new SqlParameter("@kprice", DbType.Decimal);
            p[13].Value = kitPrice;
            p[14] = new SqlParameter("@reqid", DbType.Int32);
            p[14].Value = reqid;
            p[15] = new SqlParameter("@sellby", DbType.Int64);
            p[15].Value = 0;
            p[16] = new SqlParameter("@intResult", DbType.Int32);
            p[16].Direction = ParameterDirection.Output;

            returnValue = objDUT.ExecuteSqlSP(p, "SP_SaleNewEpinkyc").ToString();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;
    }
    //-----------getdata.cs----------------  
    [WebMethod]
    public string RequestActivation(string sellBy, string reqID, string LoginID, string Name, string Location, string State, string Address, string KCode, string Quantity, string payMode, string payDate, string payNo, string payBank, string pin)
    {
        int reqid = 0;
        try
        {
            if (reqID == "" || reqID == null)
            {
                reqid = 0;
            }
            else
            {
                reqid = Convert.ToInt32(reqID);
            }
        }
        catch (Exception excep)
        {
            reqid = 0;
        }
        string returnValue = string.Empty;
        long regNo = objUT.GetRegistrationNo(LoginID);

        //**************** get kit & Price details ******   
        Decimal Amount = 0, kitPrice = 0, actualkitpv = 0, actualkitbv = 0;
        int kid = 0;
        DataTable dt = objDUT.GetDataTable("Select kid, KitPrice,kitpv,kitbv from kit_master where kitCode='" + KCode + "'");
        kitPrice = Convert.ToDecimal(dt.Rows[0]["KitPrice"].ToString());
        kid = Convert.ToInt32(dt.Rows[0]["kid"].ToString());
        actualkitpv = Convert.ToDecimal(dt.Rows[0]["kitpv"].ToString());
        actualkitbv = Convert.ToDecimal(dt.Rows[0]["kitbv"].ToString());
        Amount = (kitPrice * Convert.ToDecimal(Quantity));
        dt.Dispose();
        //***********************************************

        try
        {
            if (payMode != "E-Pin")
            {

                SqlParameter[] p = new SqlParameter[18];
                p[0] = new SqlParameter("@RefRegNo", DbType.Int64);
                p[0].Value = regNo;
                p[1] = new SqlParameter("@SEName", DbType.String);
                p[1].Value = Name;
                p[2] = new SqlParameter("@SEAddress", DbType.String);
                p[2].Value = Address;
                p[3] = new SqlParameter("@SEMobile", DbType.String);
                p[3].Value = "";
                p[4] = new SqlParameter("@SECity", DbType.String);
                p[4].Value = Location;
                p[5] = new SqlParameter("@SEState", DbType.String);
                p[5].Value = State;
                p[6] = new SqlParameter("@SEQty", DbType.Int32);
                p[6].Value = Convert.ToInt32(Quantity);
                p[7] = new SqlParameter("@SEPaymode", DbType.String);
                p[7].Value = payMode;
                p[8] = new SqlParameter("@SEPayDate", DbType.DateTime);
                p[8].Value = Convert.ToDateTime(payDate);
                p[9] = new SqlParameter("@SERefNo", DbType.String);
                p[9].Value = payNo;
                p[10] = new SqlParameter("@SEBankName", DbType.String);
                p[10].Value = payBank;
                p[11] = new SqlParameter("@SEAmount", DbType.Decimal);
                p[11].Value = Amount;
                p[12] = new SqlParameter("@kid", DbType.Int32);
                p[12].Value = kid;
                p[13] = new SqlParameter("@kprice", DbType.Decimal);
                p[13].Value = kitPrice;
                p[14] = new SqlParameter("@reqid", DbType.Int32);
                p[14].Value = reqid;
                p[15] = new SqlParameter("@sellby", DbType.Int64);
                p[15].Value = Convert.ToInt64(sellBy);
                p[16] = new SqlParameter("@intResult", DbType.Int32);
                p[16].Direction = ParameterDirection.Output;
                p[17] = new SqlParameter("@ACTIVATEBY", DbType.String);
                p[17].Value = "BYADMIN";
                returnValue = objDUT.ExecuteSqlSP(p, "sp_RequestActivation").ToString();
            }
            else
            {
                SqlParameter[] p = new SqlParameter[19];
                p[0] = new SqlParameter("@RefRegNo", DbType.Int64);
                p[0].Value = regNo;
                p[1] = new SqlParameter("@SEName", DbType.String);
                p[1].Value = Name;
                p[2] = new SqlParameter("@SEAddress", DbType.String);
                p[2].Value = Address;
                p[3] = new SqlParameter("@SEMobile", DbType.String);
                p[3].Value = "";
                p[4] = new SqlParameter("@SECity", DbType.String);
                p[4].Value = Location;
                p[5] = new SqlParameter("@SEState", DbType.String);
                p[5].Value = State;
                p[6] = new SqlParameter("@SEQty", DbType.Int32);
                p[6].Value = Convert.ToInt32(Quantity);
                p[7] = new SqlParameter("@SEPaymode", DbType.String);
                p[7].Value = payMode;
                p[8] = new SqlParameter("@SEPayDate", DbType.DateTime);
                p[8].Value = Convert.ToDateTime(payDate);
                p[9] = new SqlParameter("@SERefNo", DbType.String);
                p[9].Value = payNo;
                p[10] = new SqlParameter("@SEBankName", DbType.String);
                p[10].Value = payBank;
                p[11] = new SqlParameter("@SEAmount", DbType.Decimal);
                p[11].Value = Amount;
                p[12] = new SqlParameter("@kid", DbType.Int32);
                p[12].Value = kid;
                p[13] = new SqlParameter("@kprice", DbType.Decimal);
                p[13].Value = kitPrice;
                p[14] = new SqlParameter("@reqid", DbType.Int32);
                p[14].Value = reqid;
                p[15] = new SqlParameter("@sellby", DbType.Int64);
                p[15].Value = Convert.ToInt64(sellBy);
                p[16] = new SqlParameter("@intResult", DbType.Int32);
                p[16].Direction = ParameterDirection.Output;
                p[17] = new SqlParameter("@ACTIVATEBY", DbType.String);
                p[17].Value = "EPIN";
                p[18] = new SqlParameter("@EpinNumber", DbType.String);
                p[18].Value = pin;
                returnValue = objDUT.ExecuteSqlSP(p, "sp_RequestActivation").ToString();

            }
            //CompanySettings comSettings = new CompanySettings();

            //DataTable cmsetting = objDUT.GetDataTable("select * from company_settings");
            //if (cmsetting.Rows.Count > 0)
            //{
            //    comSettings.SMS_URL = objDUT.GetScalar("select Default_value from company_settings where caption='SMS URL'").ToString();
            //    comSettings.SMS_User_Name = objDUT.GetScalar("select Default_value from company_settings where caption='SMS User Name'").ToString();
            //    comSettings.SMS_Password = objDUT.GetScalar("select Default_value from company_settings where caption='SMS Password'").ToString();
            //    comSettings.SMS_Sender_ID = objDUT.GetScalar("select Default_value from company_settings where caption='SMS Sender ID'").ToString();
            //    DataTable Details = objDUT.GetDataTable("select LoginId,mobile,firstPassword,fname from member_master where regno='" + regNo + "'");
            //    string mobile = Details.Rows[0]["mobile"].ToString();
            //    if (mobile.Length >= 10)
            //    {
            //        mobile ="91"+ Details.Rows[0]["mobile"].ToString();
            //    }
            //    HttpWebRequest myReqqr = (HttpWebRequest)WebRequest.Create(comSettings.SMS_URL + "smsclient/api.php?username=" + comSettings.SMS_User_Name + "&password=" + comSettings.SMS_Password + "&source=" + comSettings.SMS_Sender_ID + "&dmobile=" + mobile + "&message=Congratulations, you achieved the targeted PV (" + KCode + "), now you are eligible to earn incentives..");
            //    WebResponse MyResponse = myReqqr.GetResponse();
            //}

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;

    }




    /// <summary>
    /// Purpose : Check Evoucher Exit in our DB or Not
    /// page : EvoucherStatus.aspx
    /// </summary>
    [WebMethod]
    public string Epinvalidornot1(string epinnumber, string kid)
    {
        string status = "false";
        try
        {
            string query = "Select e.EpinNumber from Epin_master e,Kit_Master k where e.kid=k.kid  and e.regNo=0 AND e.sepinid<>0  and e.eactive=1 and k.kittype=1 and e.kid>1 and e.EpinNumber='" + epinnumber + "' and e.kid='" + kid + "'  ";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }


    [WebMethod]
    public List<Kit> GetKitsell(string kid, string kitType)
    {
        string query = string.Empty;
        List<Kit> kitList = new List<Kit>();
        try
        {

            query = "Select kid, kitCode, KitDesc, KitPrice, kitPV, boardBV, kitType from kit_master where Kitactive=1 and kittype=1 ";

            if (kid != "0")
            {
                query += " and kid='" + kid + "'  order by kittype asc ";
            }
            if (kitType != "-1")
            {
                query += " and kitType='" + kitType + "'  order by kittype asc ";
            }

            sdr = objDUT.GetDataReader(query);

            while (sdr.Read())
            {
                Kit kit = new Kit();
                kit.kID = sdr.GetInt32(0);
                kit.kitCode = sdr.GetString(1);
                kit.kitDesc = sdr.GetString(2);
                kit.kitPrice = sdr.GetDecimal(3);
                kit.kitPV = sdr.GetDecimal(4);
                kit.boardBV = sdr.GetDecimal(5);
                kit.kitType = sdr.GetInt32(6);
                kitList.Add(kit);
            }
        }
        catch (Exception ex)
        {


        }
        return kitList;
    }

    [WebMethod]
    public List<Kit> GetKit(string kid, string kitType)
        {
        string query = string.Empty;
        List<Kit> kitList = new List<Kit>();
        try
        {
            query = "Select kid, kitCode, KitDesc,directIncome, KitPrice, kitPV, boardBV, kitType,kitproducts from kit_master where kitActive=1 ";
            if (kid != "0")
            {
                query += " and kid='" + kid + "'  ";
            }
            else if (kitType != "-1")
            {
                query += " and kitType='" + kitType + "' ";
            }

            query += " order by kittype asc";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Kit kit = new Kit();
                kit.kID = sdr.GetInt32(0);
                kit.kitCode = sdr.GetString(1);
                kit.kitDesc = sdr.GetString(2);
                kit.directIncome = sdr.GetDecimal(3);
                kit.kitPrice = sdr.GetDecimal(4);
                kit.kitPV = sdr.GetDecimal(5);
                kit.boardBV = sdr.GetDecimal(6);
                kit.kitType = sdr.GetInt32(7);
                kit.kitproduct = sdr.GetString(8);
                kitList.Add(kit);
            }
        }
        catch (Exception ex)
        {


        }
        return kitList;
    }
    [WebMethod]
    public List<Member> GetMem(string LoginID)
    {
        string query = string.Empty;
        List<Member> memList = new List<Member>();
        query = "Select M.RegNo, Cast(M.memCode as varchar), M.MemCode,L.Loginid,(M.fName+' '+M.lname) as fullName,cast(M.regDate as varchar) as regDate,isnull(M.address,'') as 'Address' , c.countryname as cid,m.oState as sid,m.ocity as ctid,  isnull(M.pinCode,'') as 'Pincode',isnull(M.mobile,'') as 'Mobile', isnull(M.emailID,'')as 'EmailID', L.password, L.Password, cast(M.confpayno as varchar) from Member_master M, Member_login L,country c where M.cid=c.cid and M.regno=L.regNo and  (M.Loginid='" + LoginID + "' or M.randomid='" + LoginID + "')";
        DataTable d = objDUT.GetDataTable(query);
        foreach(DataRow dr in d.Rows)
        {
            Member mem = new Member();
            mem.regNo = Convert.ToInt64(dr[0].ToString());
            mem.memCode = dr[1].ToString();
            mem.randomID = dr[2].ToString();
            mem.Loginid = dr[3].ToString();
            mem.fullName = dr[4].ToString();
            mem.regDate = dr[5].ToString();
            mem.address = dr[6].ToString();
            mem.oCountry = dr[7].ToString();
            mem.oState = dr[8].ToString();
            mem.oCity = dr[9].ToString();
            mem.pinCode = dr[10].ToString();
            mem.emailID = dr[11].ToString();
            mem.password = dr[13].ToString();
            mem.transPass = dr[14].ToString();
            mem.confpayno = dr[15].ToString();
            int a = Convert.ToInt32(objDUT.GetScalar("select Count(discount) from tblKit_UserGroup where ugid=(select groupid from member_master where regno='" + dr[0].ToString() + "')").ToString());
            if (a > 0)
            {
                mem.ugid = Convert.ToInt32(objDUT.GetScalar("select ug.ugid from member_master M, tblUserGroup ug, Member_UserGroup mug where m.regno = mug.regno and mug.ugid = ug.ugid and M.regno ='" + dr[0].ToString() + "'").ToString());
                mem.userGroup = objDUT.GetScalar("select ug.GroupName from member_master M, tblUserGroup ug, Member_UserGroup mug where m.regno = mug.regno and mug.ugid = ug.ugid and M.regno ='" + dr[0].ToString() + "'").ToString();
            }
            else
            {
                mem.ugid = 0;
                mem.userGroup = "Normal User";
            }
            memList.Add(mem);
        }
        return memList;
    }
    [WebMethod]
    public int CheckTranPass(string CardNo, string transpassword)
    {
        int b = Convert.ToInt32(objDUT.GetScalar("select Count(*) from member_login where (MemCode='" + CardNo + "' or loginid='" + CardNo + "') and epassword='" + transpassword + "' "));
        return b;
    }
    [WebMethod]
    public int checkballance(string CardNo, string transpassword)
    {
        int a = 0;
        double b = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(credit),0)-isnull(sum(debit),0) from member_account where regno=(select regno from member_master where (MemCode='" + CardNo + "' or loginid='" + CardNo + "')) and trstatus=1 and wallettype='RP'"));
        double amount = Convert.ToDouble(transpassword);
        if (b >= amount)
        {
            a = 1;
        }
        return a;
    }
    [WebMethod]
    public int CheckOTP(string CardNo, string otp)
    {
        int b = Convert.ToInt32(objDUT.GetScalar("select count(*) from tmpedit_master where emailid=(select emailid from member_master where (MemCode='" + CardNo + "' or loginid='" + CardNo + "') and usestatus=0 and edittype=1 and code='" + otp + "') "));
        return b;
    }
    //public List<Member> GetMem(string LoginID)
    [WebMethod]
    public List<ListEpin> GetVouchers(string kid, string dDate, string regNo)
    {
        string query = string.Empty;
        List<ListEpin> voucherList = new List<ListEpin>();
        DataTable dt;
        query = "Select top 100  E.EpinNumber, E.EpinCode, Cast(E.GDate as varchar) as GDate, K.KitCode, K.KitPrice, S.SeName, cast(S.SeDate as varchar) as SeDate, S.RefRegNo, isnull(M.LoginID,''), isnull(Cast(M.regDate as varchar),'') as regDate from epin_master E Left outer join Kit_Master K on E.Kid=K.kid left outer join SoldEpin S on S.sepinid=E.SepinID Left Outer Join Member_master M on M.regno=E.Regno where E.eActive=1 and E.sepinid>0 ";
        if (kid != "0")
        {
            query = query + " and E.Kid='" + kid + "' ";
        }
        if (regNo != "0")
        {
            query = query + " and S.refRegNo='" + regNo + "' ";
        }
        if (dDate != "0")
        {
            query = query + " and S.seDate>='" + dDate + "' ";
        }
        query = query + " Order by E.EpinID desc ";
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            ListEpin LE = new ListEpin();
            LE.epinNumber = sdr.GetString(0);
            LE.epinCode = sdr.GetString(1);
            LE.gDate = sdr.GetString(2);
            LE.kitCode = sdr.GetString(3);
            LE.kitPrice = sdr.GetDecimal(4).ToString();
            LE.SName = sdr.GetString(5);
            LE.SDate = sdr.GetString(6);
            LE.JName = sdr.GetString(8);
            LE.JDate = sdr.GetString(9);
            voucherList.Add(LE);
        }
        return voucherList;
    }

    [WebMethod]
    public int uploadFiles(string docname, string docsize, string doctitle)
    {
        try
        {
            string query = "insert into [doc_Download] (docname,docsize,updatedon,doctitle,isdeleted) values ('" + DateTime.Now.ToLongDateString() + "" + DateTime.Now.ToLongTimeString() + "','" + docsize + "','" + DateTime.Now.ToShortDateString() + "','" + doctitle + "" + DateTime.Now.ToString("ss") + "',0)";
            int res = objDUT.ExecuteSql(query);
            return res;
        }
        catch (Exception ex)
        {
            throw;
        }
    }
    [WebMethod]
    public List<Files> GetFiles(string docid)
    {
        List<Files> filelist = new List<Files>();
        SqlDataReader datareader;
        try
        {
            if (docid == "")
            {
                datareader = objDUT.GetDataReader(@"Select docname,doctitle ,UpdatedOn ,docid ,url, extURL  from doc_download where isdeleted=0 order by docid desc");
            }
            else
            {
                datareader = objDUT.GetDataReader(@"Select docname,doctitle ,UpdatedOn ,docid , url, extURL from doc_download where isdeleted=0 and docid= '" + docid + "' order by docid desc");
            }
            while (datareader.Read())
            {
                Files files = new Files();
                files.name = datareader["docname"].ToString();
                files.title = Convert.ToString(datareader["doctitle"]);
                files.date = Convert.ToDateTime(datareader["UpdatedOn"]).ToString("dd/MM/yyyy");
                files.id = Convert.ToInt32(datareader["docid"]);
                files.url = Convert.ToString(datareader["url"]);
                files.extURL = Convert.ToString(datareader["extURL"]);
                filelist.Add(files);
            }
        }
        catch (Exception ex)
        {
        }
        return filelist;
    }
    [WebMethod]
    public int UpdateFiles(string id)
    {
        string query = "update [doc_Download] set isdeleted=1 where docid='" + id + "'";
        int res = objDUT.ExecuteSql(query);
        return res;
    }
    /// <summary>
    /// Purpose : this funcation use for view all E-Vouch List 
    /// Pages : list_voucher.aspx,
    /// </summary>
    /// <param name="kid"></param>
    /// <param name="solddate_from"></param>
    /// <param name="solddate_to"></param>
    /// <param name="loginid"></param>
    /// <returns>List Class Type</returns>


    [WebMethod]
    public List<ListVoucher> ListEVouchers(string kid, string solddate_from, string solddate_to, string loginid, string type)
    {
    //    if (solddate_from == "")
    //    {
    //        solddate_from = "";
    //        solddate_to = "";
    //    }
    //    else
    //    {
    //        string[] date = DateFormat(solddate_from);
    //        solddate_from = date[0];
    //        solddate_to = date[1];
    //    }

        List<ListVoucher> EvoucherList = new List<ListVoucher>();
        //try
        //{
        sdr = null;
         string[] fromdates, todates;


            string datefrom = "", dateto = "";
            if (solddate_from != "" && solddate_to != "")
            {
                fromdates = solddate_from.Split('/');
                todates = solddate_to.Split('/');
                datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
                dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            }
        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@kid", SqlDbType.VarChar, 10);
        param[0].Value = kid;
        param[1] = new SqlParameter("@sold_date_from", SqlDbType.VarChar, 50);
        param[1].Value = solddate_from;
        param[2] = new SqlParameter("@sold_date_to", SqlDbType.VarChar, 50);
        param[2].Value = solddate_to;
        param[3] = new SqlParameter("@join_date", SqlDbType.VarChar, 50);
        param[3].Value = "";
        param[4] = new SqlParameter("@generated_date", SqlDbType.VarChar, 50);
        param[4].Value = "";
        param[5] = new SqlParameter("@loginid", SqlDbType.VarChar, 500);
        param[5].Value = loginid;
        param[6] = new SqlParameter("@filtertype", SqlDbType.VarChar, 500);
        param[6].Value = type;

        sdr = objDUT.GetDataReaderSP(param, "sp_evoucherlist");
        while (sdr.Read())
        {
            ListVoucher listv = new ListVoucher();
            listv.epinNumber = sdr["EpinNumber"].ToString();
            listv.epincode = sdr["kitcode"].ToString();
			listv.SName = sdr["SeName"].ToString();
            listv.kitType = sdr["kitcode"].ToString();
            listv.SoldTo = sdr["SoldTo"].ToString();
            listv.gDate =sdr["sedate"].ToString(); //Convert.ToDateTime(sdr["GDate"]).ToString("dd/MM/yyyy");            
            listv.kitCode = sdr["kitCode"].ToString();                       
            listv.SoldTo = sdr["Regusername"].ToString();
            listv.regdate = sdr["regdate"].ToString();
            listv.epintype = sdr["CheckAvailability"].ToString();
            listv.LinkTo = sdr["Regusername"].ToString();
            EvoucherList.Add(listv);
        }
        sdr.Dispose();
        //}
        //catch (Exception exce)
        //{
        //}
        return EvoucherList;
    }

    
    [WebMethod]
    public List<ListVoucher> ListEVouchersbysepinid(string sepinid)
    {
        List<ListVoucher> EvoucherList = new List<ListVoucher>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@sepinid", SqlDbType.Int);
            param[0].Value = sepinid;

            sdr = objDUT.GetDataReaderSP(param, "sp_evoucherlistbysepinid");
            while (sdr.Read())
            {
                ListVoucher listv = new ListVoucher();
                listv.epinNumber = sdr["EpinNumber"].ToString();
                listv.epincode = sdr["Epincode"].ToString();
                listv.kitType = sdr["kitType"].ToString();
                listv.SoldTo = sdr["SoldTo"].ToString();
                listv.gDate = Convert.ToDateTime(sdr["GDate"]).ToString("dd/MM/yyyy");
                listv.SName = sdr["SeName"].ToString();
                if (sdr["sedate"].ToString() == "1/1/1900 12:00:00 AM")
                {
                    listv.SDate = "";
                }
                else
                {
                    listv.regdate = Convert.ToDateTime(sdr["sedate"]).ToString("dd/MM/yyyy");
                }
                listv.LinkTo = sdr["joinloginid"].ToString();
                listv.epintype = sdr["CheckAvailability"].ToString();
                EvoucherList.Add(listv);
            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return EvoucherList;
    }
    [WebMethod]
    public List<category> getcategoryddl(string id)
    {

        List<category> EvoucherList = new List<category>();

        try
        {
            string st = "select categoryid,categoryname,* from category where catalogid=" + id + " and active=1";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                category listv = new category();
                listv.categoryid = sdr.GetInt32(0);
                listv.categoryname = sdr.GetString(1);
                EvoucherList.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return EvoucherList;
    }

    /// <summary>
    /// Purpose : this funcation use for show kit list
    /// Pages : managekit.aspx,
    /// </summary>
    [WebMethod]
    public List<kitlist> getkitlist(string kid)
    {

        List<kitlist> EvoucherList = new List<kitlist>();

        //try
        //{
        string st = "";
            st = "select case kittype when 0 then 'KYC' when 1 then 'Combo Pack' end as kittypes, * from kit_master where kitactive=1 ";
            if (kid != "0")
                st = st + " and kid='"+ kid +"'";
            st = st + " order by kid";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                kitlist listv = new kitlist();
                listv.kitcode = sdr["kitcode"].ToString();
                listv.kitbv =String.Format("{0:f}", sdr["kitbv"]);
                listv.kitpv = String.Format("{0:f}", sdr["kitpv"]);
                listv.kitprice = String.Format("{0:f}", sdr["kitprice"]);
                listv.kittype = String.Format("{0:f}", sdr["kittypes"]);
                listv.kitdesc = String.Format("{0:f}", sdr["kitdesc"]);
                listv.kitBinaryIncome = String.Format("{0:f}", sdr["pairRate"]);
                listv.kitDirectIncome = String.Format("{0:f}", sdr["DirectIncome"]);
                listv.kitInDirectIncome = String.Format("{0:f}", sdr["indirectIncome"]);
                listv.kitLeadershipIncome = String.Format("{0:f}", sdr["LeadershipRate"]);
                listv.kitRewardIncome = String.Format("{0:f}", sdr["rewardPoint"]);
                listv.kitProductMaintenance = String.Format("{0:f}", sdr["productRequirement"]);
                listv.kitMaxPair = String.Format("{0:f}", sdr["binaryCapping"]);
                listv.kid = String.Format("{0:f}", sdr["kid"]);
                EvoucherList.Add(listv);
            }
            sdr.Dispose();
        //}
        //catch (Exception ex)
        //{
        //    LogException.WriteToLog(ex);
        //}
        //finally
        //{

        //}
        return EvoucherList;
    }
    [WebMethod]
    public string getkitcode(string kid)
    {
        string returnvalue = string.Empty;
        try
        {
            returnvalue = objDUT.GetScalar("select kitcode from kit_master where kid=" + Convert.ToInt32(kid)).ToString();
        }
        catch (Exception ex)
        { }
        return returnvalue;
    }

    [WebMethod]
    public string managekit(string kid,string kitcode, string kitprice, string kitpv, string kibv, string kitdesc, string kitproduct, string newstype, string direct, string indirect, string binaryRate, string maxBinary, string leadership, string reward, string maintenance)
    {
        string returnValue = string.Empty;

        //try
        //{
            SqlParameter[] p = new SqlParameter[17];
            p[0] = new SqlParameter("@kitcode", DbType.String);
            p[0].Value = kitcode;
            p[1] = new SqlParameter("@kitprice", DbType.Decimal);
            p[1].Value = Convert.ToDecimal(kitprice);
            p[2] = new SqlParameter("@kitpv", DbType.Decimal);
            p[2].Value = Convert.ToDecimal(kitpv);
            p[3] = new SqlParameter("@kitbv", DbType.Decimal);
            p[3].Value = Convert.ToDecimal(kibv);
            p[4] = new SqlParameter("@kitdesc", DbType.String);
            p[4].Value = kitdesc;
            p[5] = new SqlParameter("@kiprod", DbType.String);
            p[5].Value = kitproduct;
            p[6] = new SqlParameter("@querytype", DbType.String);
            p[6].Value = "Update";
            p[7] = new SqlParameter("@intResult", DbType.Int32);
            p[7].Direction = ParameterDirection.Output;
            p[8] = new SqlParameter("@onlyadmin", DbType.Int32);
            p[8].Value = Convert.ToInt32(newstype);

            p[9] = new SqlParameter("@kitDirect", DbType.Decimal);
            p[9].Value = Convert.ToDecimal(direct);
            p[10] = new SqlParameter("@kitIndirect", DbType.Decimal);
            p[10].Value = Convert.ToDecimal(indirect);
            p[11] = new SqlParameter("@kitPair", DbType.Decimal);
            p[11].Value = Convert.ToDecimal(binaryRate);
            p[12] = new SqlParameter("@kitLeadership", DbType.Decimal);
            p[12].Value = Convert.ToDecimal(leadership);
            p[13] = new SqlParameter("@kitReward", DbType.Decimal);
            p[13].Value = Convert.ToDecimal(reward);
        
            p[14] = new SqlParameter("@kitMaxPair", DbType.Decimal);
            p[14].Value = Convert.ToDecimal(maxBinary);
            p[15] = new SqlParameter("@kitMaintenance", DbType.Decimal);
            p[15].Value = Convert.ToDecimal(maintenance);
            p[16] = new SqlParameter("@kid", DbType.Int32);
            p[16].Value = Convert.ToInt32(kid);
        
            returnValue = objDUT.ExecuteSqlSP(p, "sp_managekit").ToString();

        //}
        //catch (Exception ex)
        //{
        //    LogException.WriteToLog(ex);
        //}
        //finally
        //{

        //}
        return returnValue;
    }

    /// <summary>
    /// Purpose : this funcation use for view all E-Vouch Transaction Details
    /// Pages : trans_voucher.aspx,
    /// </summary>
    /// <param name="kid"></param>
    /// <param name="solddate_from"></param>
    /// <param name="solddate_to"></param>
    /// <param name="loginid"></param>
    /// <returns>List Class Type</returns>
    [WebMethod]
    public List<transEvoucher> TransactionEvoucherList(string kid, string solddate_from, string solddate_to, string loginid)
    {
        if (solddate_from == "")
        {
            solddate_from = "";
            solddate_to = "";
        }
        else
        {
            string[] date = DateFormat(solddate_from);
            solddate_from = date[0];
            solddate_to = date[1];
        }

        List<transEvoucher> TransEvoucherList = new List<transEvoucher>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@kid", SqlDbType.VarChar, 10);
            param[0].Value = kid;
            param[1] = new SqlParameter("@sold_date_from", SqlDbType.VarChar, 50);
            param[1].Value = solddate_from;
            param[2] = new SqlParameter("@sold_date_to", SqlDbType.VarChar, 50);
            param[2].Value = solddate_to;
            param[3] = new SqlParameter("@loginid", SqlDbType.VarChar, 500);
            param[3].Value = loginid;

            sdr = objDUT.GetDataReaderSP(param, "sp_transevoucher");
            while (sdr.Read())
            {
                transEvoucher translistv = new transEvoucher();
                translistv.Id = sdr["sepinid"].ToString();
                translistv.Date = Convert.ToDateTime(sdr["SEDate"]).ToString("dd/MM/yyyy");
                translistv.Quantity = sdr["seqty"].ToString();
                translistv.kittype = sdr["kittype"].ToString();
                translistv.kitprice = string.Format("{0:f}", Convert.ToDouble(sdr["kitprice"].ToString()));
                translistv.discount = string.Format("{0:f}", Convert.ToDouble(sdr["Discount"].ToString()));
                translistv.Amount = string.Format("{0:f}", Convert.ToDouble(sdr["Amount"].ToString()));
                translistv.loginid = sdr["loginid"].ToString();
                translistv.Name = sdr["Name"].ToString();
                translistv.Address = sdr["address"].ToString();
                translistv.Paymentmode = sdr["sepaymode"].ToString();
                TransEvoucherList.Add(translistv);
            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return TransEvoucherList;

    }

    [WebMethod]
    public List<transEvoucher> transfer_epin(string kid, string date_from, string tto_date, string fromuser, string touser)
    {
        if (date_from == "")
        {
            date_from = "";
            tto_date = "";
        }
        else
        {
            string[] date = DateFormat(date_from);
            //solddate_from = date[0];
            tto_date = date[1];
        }

        List<transEvoucher> TransEvoucherList = new List<transEvoucher>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[5];
            param[0] = new SqlParameter("@kid", SqlDbType.VarChar, 10);
            param[0].Value = kid;
            param[1] = new SqlParameter("@Req_date_from", SqlDbType.VarChar, 50);
            param[1].Value = date_from;
            param[2] = new SqlParameter("@fromuser", SqlDbType.VarChar, 50);
            param[2].Value = fromuser;
            param[3] = new SqlParameter("@touser", SqlDbType.VarChar, 500);
            param[3].Value = touser;
            param[4] = new SqlParameter("@Req_date_to", SqlDbType.VarChar, 50);
            param[4].Value = tto_date;

            sdr = objDUT.GetDataReaderSP(param, "sp_transferepinreport");
            while (sdr.Read())
            {
                transEvoucher translistv = new transEvoucher();
                translistv.Id = sdr["tLog"].ToString();
                translistv.Date = Convert.ToDateTime(sdr["tDate"]).ToString("dd/MM/yyyy");
                translistv.Quantity = sdr["fromreg"].ToString();
                translistv.kittype = sdr["KitCode"].ToString();

                translistv.loginid = sdr["toreg"].ToString();
                translistv.Name = sdr["NoOfPin"].ToString();

                TransEvoucherList.Add(translistv);
            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return TransEvoucherList;

    }


    [WebMethod]
    public List<transEvoucher> TransactionEvoucherListMemberToMember(string kid, string solddate_from, string solddate_to, string loginid, string mtype)
    {


        List<transEvoucher> TransEvoucherList = new List<transEvoucher>();
        try
        {
            if (solddate_from != "")
            {
                string[] a1 = solddate_from.Split('/');

                solddate_from = a1[1] + "/" + a1[0] + "/" + a1[2];

            }
            if (solddate_to != "")
            {

                string[] a2 = solddate_to.Split('/');

                solddate_to = a2[1] + "/" + a2[0] + "/" + a2[2];
            }
            sdr = null;
            string st = "select sepinid,setransno,sedate,seqty,kprice,seamount as amount,sepaymode,transferfrom=(case when frommtype='Member' then (select MemCode from member_master where regno=fromrefregno) when frommtype='Admin' then 'Admin' else (select name from merchant_master where mid=fromrefregno) end ),transferto=(select MemCode from member_master where regno=refregno) from soldepin where  (fromrefregno=" + loginid + " or refregno=" + loginid + ") and mtype<>'Merchant'";
            //string st = "select sepinid,sedate,seqty,kprice,seamount as amount,sepaymode,transferfrom=(case when fromrefregno>0 then (select (fname+' '+isnull(lname,'')) from member_master where regno=fromrefregno) else 'Admin' end ),transferto=(select (fname+' '+isnull(lname,'')) from member_master where regno=refregno) from soldepin where  ((case when fromMtype='Member' then fromrefregno=" + loginid + " when fromMtype='Admin' then fromrefregno else '' end) or refregno=" + loginid + ")";
            if (solddate_from != "")
            {
                st = st + " and seDate>='" + solddate_from + "' ";
            }
            if (solddate_to != "")
            {
                st = st + " and seDate<='" + solddate_from + "' ";
            }
            if (kid != "")
            {
                st = st + " and sepinid='" + kid + "' ";
            }
            st = st + " order by sepinid desc ";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                transEvoucher translistv = new transEvoucher();
                translistv.Id = sdr["sepinid"].ToString();
                translistv.kittype = sdr["sepinid"].ToString();
                translistv.Date = Convert.ToDateTime(sdr["SEDate"]).ToString("dd/MM/yyyy");
                translistv.Quantity = sdr["seqty"].ToString();
                translistv.kitprice = string.Format("{0:f}", Convert.ToDouble(0));
                translistv.Amount = string.Format("{0:f}", Convert.ToDouble(0));
                translistv.loginid = sdr["transferfrom"].ToString();
                translistv.Name = sdr["transferto"].ToString();
                translistv.Paymentmode = sdr["sepaymode"].ToString();
                TransEvoucherList.Add(translistv);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {

        }
        return TransEvoucherList;
    }
    /// <summary>
    /// Purpose : this funcation use for view all Requested E-Voucher
    /// Pages : requested_voucher.aspx
    /// </summary>
    /// <param name="Datefrom">satring</param>
    /// <param name="Dateto">string</param>
    /// <returns>List Type [Class]</returns>
    [WebMethod]
    public List<RequestedVoucher> RequestedEvoucher(string Datefrom, string Dateto)
    {
        if (Datefrom == "")
        {
            Datefrom = "";
            Dateto = "";
        }
        else
        {
            string[] date = DateFormat(Datefrom);
            Datefrom = date[0];
            Dateto = date[1];
        }

        List<RequestedVoucher> reqevoucherlist = new List<RequestedVoucher>();
        //try
        //{
        sdr = null;
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@Req_date_from", SqlDbType.VarChar, 50);
        param[0].Value = Datefrom;
        param[1] = new SqlParameter("@Req_date_to", SqlDbType.VarChar, 50);
        param[1].Value = Dateto;
        //param[2] = new SqlParameter("@ReqKitType", SqlDbType.VarChar, 50);
        //param[2].Value = "Package";
        sdr = objDUT.GetDataReaderSP(param, "sp_reqevoucher");
        while (sdr.Read())
        {
            RequestedVoucher RequestedEvoucher = new RequestedVoucher();
            RequestedEvoucher.RequestedCode = sdr["ReqCode"].ToString();
            RequestedEvoucher.Username = sdr["LoginID"].ToString();
            RequestedEvoucher.Name = sdr["Name"].ToString();
            RequestedEvoucher.Noofevoucher = sdr["NoOfepin"].ToString();
            RequestedEvoucher.Kittype = sdr["kittype"].ToString();
            RequestedEvoucher.Date = Convert.ToDateTime(sdr["refDate"]).ToString("dd/MM/yyyy");
            RequestedEvoucher.Paymode = sdr["Paymode"].ToString();
            RequestedEvoucher.RefNo = sdr["refNo"].ToString();
            RequestedEvoucher.Bank = sdr["bankName"].ToString();
            RequestedEvoucher.RequestedID = sdr["ReqID"].ToString();

            reqevoucherlist.Add(RequestedEvoucher);
        }
        sdr.Dispose();

        //}
        //catch (Exception exce)
        //{
        //}
        return reqevoucherlist;
    }
    [WebMethod]
    public List<ManageState> Getstate(int CID)
    {

        List<ManageState> stateList = new List<ManageState>();
        try
        {
            if (CID <= 0)
            {
                sdr = objDUT.GetDataReader(@"select  C.CountryName,S.Sid,S.CID, S.StateName,s.sActive,Active=(case when s.sActive=1 then 'Active'else 'Inactive' End) From State S,Country C  where S.CID=C.CID order by S.stateName ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select  C.CountryName,S.Sid,S.CID, S.StateName,s.sActive,Active=(case when s.sActive=1 then 'Active'else 'Inactive' End) From State S,Country C  where S.CID=C.CID and S.CID='" + CID + "' order by S.stateName");

            }


            while (sdr.Read())
            {
                ManageState state = new ManageState();

                state.countryname = sdr["CountryName"].ToString();
                state.Statename = sdr["StateName"].ToString();
                state.CID = Convert.ToInt32(sdr["CID"].ToString());
                state.SID = Convert.ToInt32(sdr["Sid"].ToString());


                int status = Convert.ToInt32(Convert.ToBoolean(sdr["sActive"].ToString()));
                state.Active = status == 1 ? "Acitve" : "Deactive";
                state.Activeclass = status == 1 ? "success" : "warning";
                state.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                state.statusText = status == 1 ? "Deactivate" : "Activate";



                stateList.Add(state);
            }
        }
        catch (Exception ex)
        {


        }
        return stateList;
    }

    [WebMethod]
    public List<statelist> getStateList(int CountryId)
    {

        sdr = null;
        string Query = null;
        List<statelist> sList = new List<statelist>();
        try
        {

            if (CountryId <= 0)
            {
                Query = @"select Sid,Statename,cid from State where  sActive=1 order by statename";
            }
            else
            {
                Query = @"select Sid,Statename,cid from State where cid='" + CountryId + "' and sActive=1 order by statename";

            }

            sdr = objDUT.GetDataReader(Query);
            while (sdr.Read())
            {
                statelist stItem = new statelist();
                stItem.cid = Convert.ToInt32(sdr["cid"].ToString());
                stItem.sid = Convert.ToInt32(sdr["sid"].ToString());
                stItem.Statename = sdr["Statename"].ToString();
                sList.Add(stItem);
            }
        }
        catch (Exception ex)
        {


        }

        return sList;
    }


    [WebMethod]
    public List<districlist> getdistrictList(int CountryId)
    {

        sdr = null;
        string Query = null;
        List<districlist> dList = new List<districlist>();
        try
        {
            if (CountryId <= 0)
            {
                Query = @"select Sid,distID,DistName from District where Active=1 order by DistName";
            }
            else
            {
                Query = @"select Sid,distID,DistName from District where Sid='" + CountryId + "' and Active=1 order by DistName";

            }
            sdr = objDUT.GetDataReader(Query);
            while (sdr.Read())
            {
                districlist dtItem = new districlist();
                dtItem.sid = Convert.ToInt32(sdr["Sid"].ToString());
                dtItem.distID = Convert.ToInt32(sdr["distID"].ToString());
                dtItem.DistName = sdr["DistName"].ToString();
                dList.Add(dtItem);
            }
        }
        catch (Exception ex)
        {
        }
        return dList;
    }


    /// <summary>
    /// Purpose : this funcation use for view Member and Kit Details  Requested E-Voucher
    /// Pages : transfer_voucher.aspx,
    /// </summary>
    /// <param name="Datefrom">reqid</param>
    [WebMethod]
    public List<Req_MemberDetail> ReqMemberDetails(string RequestID)
    {
        List<Req_MemberDetail> reqmemevoucherlist = new List<Req_MemberDetail>();
        //try
        //{
        sdr = null;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@reqid", SqlDbType.VarChar, 50);
        param[0].Value = RequestID;

        sdr = objDUT.GetDataReaderSP(param, "sp_req_details");
        while (sdr.Read())
        {
            Req_MemberDetail MemRequestedEvoucher = new Req_MemberDetail();
            MemRequestedEvoucher.username = sdr["loginid"].ToString();
            MemRequestedEvoucher.name = sdr["memname"].ToString();
            // MemRequestedEvoucher.sponsorusername = sdr["loginid"].ToString();
            //MemRequestedEvoucher.sponsorname = sdr["loginid"].ToString();
            //MemRequestedEvoucher.designation = sdr["designation"].ToString();
            MemRequestedEvoucher.doj = string.Format("{0:dd/MM/yyyy}", sdr["regdate"]);
            MemRequestedEvoucher.kit = sdr["KitCode"].ToString();
            MemRequestedEvoucher.price = string.Format("{0:f}", Convert.ToDouble(sdr["kitprice"].ToString()));
            MemRequestedEvoucher.amount = string.Format("{0:f}", Convert.ToDouble(sdr["Amount"].ToString()));
            MemRequestedEvoucher.noepin = sdr["noOfEpin"].ToString();
            MemRequestedEvoucher.paymentmode = sdr["paymode"].ToString();
            MemRequestedEvoucher.paydate = string.Format("{0:dd/MM/yyyy}", sdr["refDate"]);
            MemRequestedEvoucher.reference = sdr["Referencenumber"].ToString();
            MemRequestedEvoucher.bankdetail = sdr["bankName"].ToString();
            MemRequestedEvoucher.address = sdr["address"].ToString();
            MemRequestedEvoucher.city = sdr["city"].ToString();
            MemRequestedEvoucher.disc = string.Format("{0:f}", Convert.ToDouble(sdr["Discount"].ToString()));
            /*MemRequestedEvoucher.vatrate = string.Format("{0:f}", sdr["vatrate"]);
            MemRequestedEvoucher.vatamt = string.Format("{0:f}", sdr["vatamount"]);
            MemRequestedEvoucher.shipcharge = string.Format("{0:f}", sdr["shiprate"]);
            MemRequestedEvoucher.shipamt = string.Format("{0:f}", sdr["shipcharge"]);
            MemRequestedEvoucher.linkto = string.Format("{0:f}", sdr["LinkTo"]);
            MemRequestedEvoucher.sponsorname = string.Format("{0:f}", sdr["shipratetype"]);
            */
            reqmemevoucherlist.Add(MemRequestedEvoucher);
        }
        sdr.Dispose();

        //}
        //catch (Exception exce)
        //{
        //}
        return reqmemevoucherlist;
    }

    [WebMethod]
    public string SellRequestedEpin(string RequestedID)
    {
        sdr = null;
        string res = "0";
        string SellBy = string.Empty, ReqID = string.Empty, LogionID = string.Empty, Name = string.Empty, Location = string.Empty, State = string.Empty, Address = string.Empty, KCode = string.Empty, Quantity = string.Empty, PayMode = string.Empty, PayDate = string.Empty, PayNo = string.Empty, PayBank = string.Empty, price = string.Empty, uKid = string.Empty, Discount = string.Empty;
        if (Convert.ToInt32(objDUT.GetScalar("Select Count(reqid) from Epin_Request where reqid=" + RequestedID + "").ToString()) > 0)
        {
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@reqid", SqlDbType.VarChar, 50);
            param[0].Value = RequestedID;
            sdr = objDUT.GetDataReaderSP(param, "sp_req_details");
            while (sdr.Read())
            {
                SellBy = "";
                ReqID = RequestedID;
                LogionID = sdr["loginid"].ToString();
                Name = sdr["memname"].ToString();
                Location = sdr["city"].ToString();
                State = sdr["state"].ToString();
                Address = sdr["Address"].ToString();
                KCode = sdr["KitCode"].ToString();
                Quantity = sdr["noOfEpin"].ToString();
                PayMode = sdr["paymode"].ToString();
                PayDate = DateTime.Today.ToString();
                PayNo = sdr["Referencenumber"].ToString();
                PayBank = sdr["bankName"].ToString();
                price = sdr["kitprice"].ToString();
                uKid = sdr["kid"].ToString();
                Discount = sdr["Discount"].ToString();
            }
            sdr.Close();
            sdr.Dispose();
            if (Convert.ToInt32(objDUT.GetScalar("Select reqstatus from Epin_Request where reqid='" + RequestedID + "'")) == 1)
            {
                res = "2";
                return res;
            }
            else
            {
                res = SellEpin(SellBy, ReqID, LogionID, Name, Location, State, Address, KCode, Quantity, PayMode, PayDate, PayNo, PayBank, price, uKid, Discount);
                return res;
            }
        }
        else
        {
            res = "3";
            return res;
        }


    }

    /// <summary>
    /// Purpose : this funcation use for  Viee Evoucher Details
    /// Pages : voucher_status.aspx,
    /// </summary>
    /// <param name="EvoucherNo">String</param>
    /// <param name="EvoucherCode">String</param>
    /// <returns>list</returns>
    [WebMethod]
    public List<EvoucherStatus> EvoucherStatusCheck(string Evoucher_No)   //, string Evoucher_Code
    {

        List<EvoucherStatus> EvoucherStatus_List = new List<EvoucherStatus>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@Evoucherno", SqlDbType.VarChar, 20);
        param[0].Value = Evoucher_No;
        //param[1] = new SqlParameter("@EvoucherCode", SqlDbType.VarChar, 20);
        //param[1].Value = Evoucher_Code;
        sdr = objDUT.GetDataReaderSP(param, "sp_evoucher_status");
        while (sdr.Read())
        {
            EvoucherStatus estatus = new EvoucherStatus();
            estatus.EvoucherNo = sdr["EpinNo"].ToString();
            //   estatus.EvoucherCode = sdr["EpinCode"].ToString();
            estatus.GeneratedDate = Convert.ToDateTime(sdr["Generated_date"].ToString()).ToString("dd/MM/yyyy");
            if (Convert.ToInt32(sdr["SepinID"].ToString()) > 0 && Convert.ToInt32(sdr["Seregno"].ToString()) <= 0)
            {
                estatus.Status = "Sold & Not Registered";
            }
            else if (Convert.ToInt32(sdr["SepinID"].ToString()) > 0 && Convert.ToInt32(sdr["Seregno"].ToString()) > 0)
            {
                estatus.Status = "Sold & Registered";
            }
            else if (Convert.ToInt32(sdr["SepinID"].ToString()) <= 0 && Convert.ToInt32(sdr["Seregno"].ToString()) <= 0)
            {
                estatus.Status = "Not Sold";
            }
            else
            {
                estatus.Status = "Invalid Evoucher";
            }

            estatus.Sold_UserID = sdr["SloginID"].ToString();
            estatus.Sold_Username = sdr["SName"].ToString();
            estatus.Sold_date = Convert.ToDateTime(sdr["SoldDate"].ToString()).ToString("dd/MM/yyyy");
            estatus.Join_UsreID = sdr["JloginID"].ToString();
            estatus.Join_Username = sdr["JName"].ToString();
            estatus.Join_Date = Convert.ToDateTime(sdr["JRegdate"].ToString()).ToString("dd/MM/yyyy");
            EvoucherStatus_List.Add(estatus);

        }

        return EvoucherStatus_List;


    }

    /// <summary>
    /// Purpose : Auto Complete
    /// Pages : deposit_accnt.aspx
    /// </summary>
    /// <param name="username"></param>
    /// <returns>List String</returns>
    [WebMethod]
    public List<string> GetAutoCompleteData(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select DISTINCT top 5 loginid from Member_master where (loginid LIKE '%" + username + "%' or MemCode LIKE '%" + username + "%') and regno>1");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["loginid"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Username");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }
    [WebMethod]
    public List<string> GetAutoCompleteCountry(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select DISTINCT top 5 countryname from country where cactive=1 and countryname LIKE '%" + username + "%'");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["countryname"].ToString());
            }
        }
        else
        {
            result.Add("Invalid country name");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }


    [WebMethod]
    public List<Member_Details> GetMember_Details(string username)
    {

        string regno = string.Empty;
        List<Member_Details> mem_details = new List<Member_Details>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = username;
        sdr = objDUT.GetDataReaderSP(param, "Sp_MemberDetails");
        Member_Details mdetails = new Member_Details();
        while (sdr.Read())
        {
            mdetails.Username = sdr["Username"].ToString();
            mdetails.Name = sdr["Name"].ToString();
            mdetails.Doj = Convert.ToDateTime(sdr["DOJ"].ToString()).ToString("dd/MM/yyyy");
            mdetails.Designation = sdr["ispromoter"].ToString();
            mdetails.Spousername = sdr["SpoUsername"].ToString();
            mdetails.Sponame = sdr["Sponsorname"].ToString();
            mdetails.package = sdr["PACKAGE"].ToString();
            mdetails.active = sdr["active"].ToString();
            regno = sdr["regno"].ToString();
            mdetails.regno = regno;
            mem_details.Add(mdetails);
        }
        decimal Current_balance = CurrentBalance.getBalance(Convert.ToInt64(regno),0);
        mdetails.CurrentBalance = string.Format("{0:f}", Current_balance);
        return mem_details;
    }




    [WebMethod(EnableSession = true)]
    public List<AccountDetails> DepostinMemberAccount(string regno, string remark, string pay_amt, string walletType)
    {
        string msg = string.Empty;
        double amount = 0;
        decimal after_payAmt = 0;
        List<AccountDetails> listAccdt = new List<AccountDetails>();
        AccountDetails accdetails = new AccountDetails();
        int ctr = 0;
        ctr = Convert.ToInt32(objDUT.GetScalar("Select Count(regno) from Member_master where regno='" + regno + "'"));
        if (ctr == 1)
        {
            try
            {
                amount = Convert.ToDouble(pay_amt) / Convert.ToDouble(HttpContext.Current.Session["A_CurrencyRate_Context"].ToString());
                if (amount <= 0)
                {
                    msg = "Sorry, Enter  Amount Greater than 0. !!";
                    accdetails.status = msg;
                }
                else
                {
                    SqlParameter[] arrParam = new SqlParameter[6];
                    arrParam[0] = new SqlParameter("@RefRegNo", SqlDbType.BigInt);
                    arrParam[0].Value = regno;
                    arrParam[1] = new SqlParameter("@ADMIN", SqlDbType.Int, 4);
                    arrParam[1].Value = "1";
                    arrParam[2] = new SqlParameter("@remark", SqlDbType.VarChar, 450);
                    arrParam[2].Value = remark;
                    arrParam[3] = new SqlParameter("@SEAmount", SqlDbType.Decimal);
                    arrParam[3].Value = amount;
                    arrParam[4] = new SqlParameter("@walletType", SqlDbType.VarChar, 5);
                    arrParam[4].Value = walletType;
                    arrParam[5] = new SqlParameter("@intResult", SqlDbType.Int);
                    arrParam[5].Direction = ParameterDirection.Output;

                    //************ Save Details in Database
                    int intResult = objDUT.ExecuteSqlSP(arrParam, "SP_AcDiposit");
                    if (intResult == 1)
                    {
                        after_payAmt = CurrentBalance.getBalance(Convert.ToInt64(regno),0);
                        accdetails.after_payamt = string.Format("{0:f}", after_payAmt);
                        accdetails.CurrentBalance = string.Format("{0:f}", after_payAmt);
                        accdetails.transfer_amt = string.Format("{0:f}", amount);
                        accdetails.Regno = regno;
                        accdetails.status = "1";
                    }
                }
            }
            catch (Exception exce)
            {
                msg = "Sorry, Invalid Amount. !!";
                accdetails.status = msg;
            }

        }
        else
        {
            msg = "Sorry, Wrong Distributor ID. OR User Name !!";
            accdetails.status = msg;
        }
        listAccdt.Add(accdetails);
        return listAccdt;
    }



    [WebMethod(EnableSession = true)]
    public List<AccountDetails> DeductBalancefromAccount(string regno, string remark, string pay_amt, string walletType)
    {
        string msg = string.Empty;
        double amount = 0;
        decimal after_payAmt = 0;
        List<AccountDetails> listAccdt = new List<AccountDetails>();
        AccountDetails accdetails = new AccountDetails();
        int ctr = 0;
        ctr = Convert.ToInt32(objDUT.GetScalar("Select Count(regno) from Member_master where regno='" + regno + "'"));
        if (ctr == 1)
        {
            //try
            //{
                amount = Convert.ToDouble(pay_amt);
                if (amount <= 0)
                {
                    msg = "Sorry, Enter  Amount Greater than 0. !!";
                    accdetails.status = msg;
                }
                else
                {
                    SqlParameter[] arrParam = new SqlParameter[6];
                    arrParam[0] = new SqlParameter("@RegNo", SqlDbType.BigInt);
                    arrParam[0].Value = regno;
                    arrParam[1] = new SqlParameter("@Amount", SqlDbType.Money);
                    arrParam[1].Value = amount;// / Convert.ToDouble(HttpContext.Current.Session["A_CurrencyRate"].ToString());
                    arrParam[2] = new SqlParameter("@Remark", SqlDbType.VarChar, 450);
                    arrParam[2].Value = remark;
                    arrParam[3] = new SqlParameter("@AppBy", SqlDbType.Decimal);
                    arrParam[3].Value = "1";
                    arrParam[4] = new SqlParameter("@walletType", SqlDbType.VarChar,5);
                    arrParam[4].Value = walletType;
                    arrParam[5] = new SqlParameter("@intResult", SqlDbType.Int);
                    arrParam[5].Direction = ParameterDirection.Output;

                    //************ Save Details in Database
                    int intResult = objDUT.ExecuteSqlSP(arrParam, "[SP_Deductamt]");
                    if (intResult == 1)
                    {
                        after_payAmt = CurrentBalance.getBalance(Convert.ToInt64(regno),Convert.ToInt32(walletType));
                        accdetails.after_payamt = string.Format("{0:f}", after_payAmt);
                        accdetails.CurrentBalance = string.Format("{0:f}", after_payAmt);
                        accdetails.transfer_amt = string.Format("{0:f}", amount);
                        accdetails.Regno = regno;
                        accdetails.status = "1";
                    }
                    else
                    {
                        msg = "Sorry, Your amount is grater  than current balance. !!";
                        accdetails.status = msg;
                    }
                }
            //}
            //catch (Exception exce)
            //{
            //    msg = "Sorry, Invalid Amount. !!";
            //    accdetails.status = msg;
            //}

        }
        else
        {
            msg = "Sorry, Wrong Distributor ID. OR User Name !!";
            accdetails.status = msg;
        }
        listAccdt.Add(accdetails);
        return listAccdt;
    }

    [WebMethod]
    public List<TransactionHistory> TransactionHistory(string regno)
    {
        List<TransactionHistory> transactionhistory = new List<TransactionHistory>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 50);
            param[0].Value = regno;

            sdr = objDUT.GetDataReaderSP(param, "sp_transactionHistory");
            while (sdr.Read())
            {
                TransactionHistory trans = new TransactionHistory();
                trans.PayoutNo = sdr["payid"].ToString();
                trans.Short_remark = sdr["Short_Remark"].ToString();
                trans.Remark = sdr["remark"].ToString();
                trans.Date = Convert.ToDateTime(sdr["Transdate"]).ToString("dd/MM/yyyy");
                trans.Particulars = sdr["transtype"].ToString();
                trans.Credit = string.Format("{0:f}", Convert.ToDouble(sdr["Credit"].ToString()));
                trans.Debit = string.Format("{0:f}", Convert.ToDouble(sdr["Debit"].ToString()));
                trans.Amount = string.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(regno),0));
                transactionhistory.Add(trans);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
        }
        return transactionhistory;
    }
    [WebMethod]
    public int InsertDistrict(District_Param proParam)
    {

        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@CID", SqlDbType.VarChar, 4);
        param[0].Value = "96";

        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;
        param[3] = new SqlParameter("@DistName ", SqlDbType.VarChar, 250);
        param[3].Value = proParam.DistName;
        param[4] = new SqlParameter("@Active", SqlDbType.VarChar, 4);
        param[4].Value = proParam.Active;

        param[5] = new SqlParameter("@SID", SqlDbType.VarChar);
        param[5].Value = proParam.SID;
        param[6] = new SqlParameter("@distID", SqlDbType.VarChar);
        param[6].Value = proParam.distID;
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageDistrict");
        return res;
    }
    /// <summary>
    /// Pupose  : Get All  Payout Requested Member and Tranfer Amount
    /// Page : RequestedPayout
    /// </summary>
    /// <param name="loginid"></param>
    /// <param name="date"></param>
    /// <param name="status"></param>
    /// <returns></returns>
    [WebMethod]
    public List<RequestedPayout> PayoutRequested(string loginid, string solddate_from,string solddate_to, string status)
    {
        
        //if (solddate_from == "")
        //{
        //    solddate_from = "";
        //    solddate_to = "";
        //}
        //else
        //{
        //    string[] date = DateFormat(solddate_from);
        //    solddate_from = date[0];
        //    solddate_to = date[1];
        //}

        List<RequestedPayout> requestedpayout = new List<RequestedPayout>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@Req_date_from", SqlDbType.VarChar, 50);
            param[1].Value = solddate_from;
            param[2] = new SqlParameter("@Req_date_to", SqlDbType.VarChar, 50);
            param[2].Value = solddate_to;
            param[3] = new SqlParameter("@status", SqlDbType.VarChar, 50);
            param[3].Value = status;
            sdr = objDUT.GetDataReaderSP(param, "sp_payoutrequested");
            while (sdr.Read())
            {
                RequestedPayout requested = new RequestedPayout();
                requested.Requestedid = sdr["TRCode"].ToString();
                requested.Requesteddate = Convert.ToDateTime(sdr["TRDate"]).ToString("dd/MM/yyyy");
                requested.username = sdr["LoginID"].ToString();
                requested.Mobileno = sdr["mobile"].ToString();
                requested.Remarks = sdr["Remark"].ToString();
                requested.Amount = string.Format("{0:f}", Convert.ToDouble(sdr["tramount"].ToString()));
                requested.Status = sdr["trStatus"].ToString();
                requested.StatusCode= sdr["StatusCode"].ToString();
                requested.Encrypacid = Encryption64.Encrypt(sdr["acid"].ToString(), "abc");
                requested.appDate = sdr["trappDate"].ToString();
                requested.WalletType = sdr["walletType"].ToString();
                requestedpayout.Add(requested);
            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return requestedpayout;
    }

    /// <summary>
    /// Purpose Check Username Valid or Not
    /// Page : MemberJoin.aspx
    /// </summary>
    /// <param name="username"></param>
    /// <returns></returns>
    [WebMethod]
    public string Checkusername(string username)
    {
        string status = "false";
        try
        {
            string query = "Select  loginid from Member_master where loginid='" + username + "'";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
            //Regex reg = new Regex(@"^[A-Za-z0123456789]+$");
            //if (reg.IsMatch(username))
            //{
            //    status = "false";
            //}
            //else
            //{
            //    status = "true";
            //}

        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    [WebMethod]
    public string CheckusernameNew(string username)
    {
        string status = "false";
        try
        {
            string query = "Select  loginid from Member_master where loginid='" + username + "'";
            string loginid = Convert.ToString(objDUT.GetScalar(query));

            Regex reg = new Regex(@"^[A-Za-z0123456789]+$");
            if (reg.IsMatch(username))
            {
                status = "false";
                if (loginid.Length > 0)
                {
                    status = "true";
                }

            }
            else
            {
                status = "true";

                if (loginid.Length > 0)
                {
                    status = "true";
                }

            }

        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }


    /// <summary>
    /// Purpose : Check Epinnumber Valid if Valid then Again check it KYC or Not
    /// page : MemberJoining.aspx
    /// </summary>
    [WebMethod]
    public string CheckEpinNumber(string epinnumber)
    {
        string status = "false";
        try
        {
            string query = "Select e.EpinNumber from Epin_master e,Kit_Master k where e.kid=k.kid and e.EpinNumber='" + epinnumber + "' and e.regNo=0 AND e.sepinid<>0  and e.eactive=1 and k.kittype=0";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }
    /// <summary>
    /// Purpose : Check EpinCode Valid if Valid then Again check it KYC or Not
    /// page : MemberJoining.aspx
    /// </summary>
    [WebMethod]
    public string CheckEpinCode(string epinCode, string epinnumber)
    {
        string status = "false";
        try
        {
            string query = "Select e.EpinCode from Epin_master e,kit_master k where e.EpinCode='" + epinCode + "' and e.Epinnumber='" + epinnumber + "' and e.RegNo=0 AND e.SEPinID<>0  and e.eActive=1 and k.Kittype=0";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }
    [WebMethod]
    public string UpdateMemberProfile(string regno, string QueryType, string intResult, string title, string fname, string lname, string dob, string Gender, string mobile, string emailID, string sid, string oState, string Ctid, string oCity, string pincode, string address, string LandMark, string LoginID, string firstS_Qid, string firstS_ANS, string coreBank, string branchCode, string IFSCCode, string accountNo, string CountryID)
    {
        string ResultStatus = "0";
        try
        {
            regno = Convert.ToString(objDUT.GetScalar("Select regno from Member_master where loginid='" + LoginID + "'"));
            SqlParameter[] param = new SqlParameter[25];
            param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 50);
            param[0].Value = regno;
            param[1] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
            param[1].Value = "update";
            param[2] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            param[2].Direction = ParameterDirection.Output;
            param[3] = new SqlParameter("@title", SqlDbType.VarChar, 50);
            param[3].Value = title;
            param[4] = new SqlParameter("@fname", SqlDbType.VarChar, 50);
            param[4].Value = fname;
            param[5] = new SqlParameter("@lname", SqlDbType.VarChar, 100);
            param[5].Value = lname;
            param[6] = new SqlParameter("@dob", SqlDbType.VarChar, 10);
            param[6].Value = dob;
            param[7] = new SqlParameter("@Gender", SqlDbType.VarChar, 100);
            param[7].Value = Gender;
            param[8] = new SqlParameter("@mobile", SqlDbType.VarChar, 100);
            param[8].Value = mobile;
            param[9] = new SqlParameter("@emailID", SqlDbType.VarChar, 100);
            param[9].Value = emailID;
            param[10] = new SqlParameter("@sid", SqlDbType.VarChar, 100);
            param[10].Value = sid;
            param[11] = new SqlParameter("@oState", SqlDbType.VarChar, 100);
            param[11].Value = oState;
            param[12] = new SqlParameter("@Ctid", SqlDbType.VarChar, 100);
            param[12].Value = Ctid;
            param[13] = new SqlParameter("@oCity", SqlDbType.VarChar, 100);
            param[13].Value = oCity;
            param[14] = new SqlParameter("@pincode", SqlDbType.VarChar, 100);
            param[14].Value = pincode;
            param[15] = new SqlParameter("@address", SqlDbType.VarChar, 100);
            param[15].Value = address;
            param[16] = new SqlParameter("@LandMark", SqlDbType.VarChar, 100);
            param[16].Value = LandMark;
            param[17] = new SqlParameter("@LoginID", SqlDbType.VarChar, 100);
            param[17].Value = LoginID;
            param[18] = new SqlParameter("@firstS_Qid", SqlDbType.VarChar, 100);
            param[18].Value = firstS_Qid;
            param[19] = new SqlParameter("@firstS_ANS", SqlDbType.VarChar, 100);
            param[19].Value = firstS_ANS;
            param[20] = new SqlParameter("@coreBank", SqlDbType.VarChar, 100);
            param[20].Value = coreBank;
            param[21] = new SqlParameter("@branchCode", SqlDbType.VarChar, 100);
            param[21].Value = branchCode;
            param[22] = new SqlParameter("@IFSCCode", SqlDbType.VarChar, 100);
            param[22].Value = IFSCCode;
            param[23] = new SqlParameter("@accountNo", SqlDbType.VarChar, 100);
            param[23].Value = accountNo;
            param[24] = new SqlParameter("@countryid", SqlDbType.Int, 4);
            param[24].Value = CountryID;


            int result = objDUT.ExecuteSqlSP(param, "sp_manageMemberProfile");
            if (result > 0)
            {
                ResultStatus = "1";
            }
            else
            {
                ResultStatus = "0";
            }
        }
        catch (Exception excep)
        {
            ResultStatus = "0";
        }
        return ResultStatus;
    }


    [WebMethod]
    public List<View_MemberProfile> ViewProfile_Member(string username)
    {
        List<View_MemberProfile> viewprofile = new List<View_MemberProfile>();
        View_MemberProfile memberpro = new View_MemberProfile();
        sdr = null;
        if (username.Length <= 0)
        {
            memberpro.ResultStatus = "2"; // Null Username
        }
        else
        {
            try
            {
                long ctr = Convert.ToInt64(objDUT.GetScalar("Select Count(loginid) from Member_master where loginid='" + username + "'"));
                if (ctr > 0)
                {
                    long active = Convert.ToInt64(objDUT.GetScalar("Select  active from Member_master where loginid='" + username + "'"));
                    if (active > 0)
                    {
                        try
                        {
                            SqlParameter[] param = new SqlParameter[1];
                            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
                            param[0].Value = username;
                            sdr = objDUT.GetDataReaderSP(param, "sp_getMemberDetails");
                            if (sdr.HasRows)
                            {
                                while (sdr.Read())
                                {
                                    memberpro.loginid = sdr["loginid"].ToString();
                                    memberpro.title = sdr["title"].ToString();
                                    memberpro.fname = sdr["fname"].ToString();
                                    memberpro.lname = sdr["lname"].ToString();
                                    memberpro.dob = Convert.ToDateTime(sdr["dob"].ToString()).ToString("dd/MM/yyyy"); ;
                                    memberpro.Gender = sdr["Gender"].ToString();
                                    memberpro.mobile = sdr["mobile"].ToString();
                                    memberpro.emailID = sdr["emailID"].ToString();
                                    memberpro.sid = sdr["sid"].ToString();
                                    memberpro.oState = sdr["oState"].ToString();
                                    memberpro.Ctid = sdr["Ctid"].ToString();
                                    memberpro.oCity = sdr["oCity"].ToString();
                                    memberpro.pincode = sdr["pincode"].ToString();
                                    memberpro.address = sdr["address"].ToString();
                                    memberpro.LandMark = sdr["LandMark"].ToString();
                                    memberpro.firstS_Qid = sdr["firstS_Qid"].ToString();
                                    memberpro.firstS_ANS = sdr["firstS_ANS"].ToString();
                                    memberpro.coreBank = sdr["coreBank"].ToString();
                                    memberpro.branchCode = sdr["branchCode"].ToString();
                                    memberpro.IFSCCode = sdr["IFSCCode"].ToString();
                                    memberpro.accountNo = sdr["accountNo"].ToString();
                                    memberpro.ResultStatus = "1";
                                    viewprofile.Add(memberpro);
                                }

                            }
                            else
                            {

                                memberpro.title = "";
                                memberpro.fname = "";
                                memberpro.lname = "";
                                memberpro.dob = "";
                                memberpro.Gender = "";
                                memberpro.mobile = "";
                                memberpro.emailID = "";
                                memberpro.sid = "";
                                memberpro.oState = "";
                                memberpro.Ctid = "";
                                memberpro.oCity = "";
                                memberpro.pincode = "";
                                memberpro.address = "";
                                memberpro.LandMark = "";
                                memberpro.firstS_Qid = "";
                                memberpro.firstS_ANS = "";
                                memberpro.coreBank = "";
                                memberpro.branchCode = "";
                                memberpro.IFSCCode = "";
                                memberpro.accountNo = "";
                                memberpro.ResultStatus = "0";
                            }

                        }
                        catch (Exception excep)
                        {
                        }
                    }
                    else
                    {
                        memberpro.ResultStatus = "5";  // Member Deactive
                    }
                }
                else
                {
                    memberpro.ResultStatus = "4";  // Invalid Username
                }
            }
            catch (Exception Excep)
            {
                memberpro.ResultStatus = "3";  // Invalid Username
            }
        }
        return viewprofile;
    }

    /// <summary>
    /// Purpose : Check Old Password Valid or Not
    /// page : ProfileEditView.aspx.aspx
    /// </summary>
    [WebMethod]
    public string CheckOldPassword(string loginid, string oldpassword)
    {
        string status = "false";
        try
        {
            string query = "Select Password from Member_login  where loginid='" + loginid + "' and  Password='" + oldpassword + "'";
            string oldpass = Convert.ToString(objDUT.GetScalar(query));
            if (oldpass.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    /// <summary>
    /// Purpose : Check Old Password Valid or Not
    /// page : AdminDynamic.master
    /// </summary>
    [WebMethod]
    public string CheckOldPasswordAdmin(string loginid, string oldpassword)
    {
        string status = "false";
        try
        {
            string query = "Select Password from tbluser  where username='" + loginid + "' and  Password='" + oldpassword + "'";
            string oldpass = Convert.ToString(objDUT.GetScalar(query));
            if (oldpass.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }
    /// <summary>
    /// Purpose : Check Old Transaction Password Valid or Not
    /// page : ProfileEditView.aspx.aspx
    /// </summary>
    [WebMethod]
    public string CheckOldTransPassword(string loginid, string oldpassword)
    {
        string status = "false";
        try
        {
            string query = "Select ePassword from Member_login  where loginid='" + loginid + "' and  ePassword='" + oldpassword + "'";
            string oldpass = Convert.ToString(objDUT.GetScalar(query));
            if (oldpass.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    /// <summary>
    /// Purpose : Check Old Password Valid or Not
    /// page : ProfileEditView.aspx.aspx
    /// </summary>
    [WebMethod]
    public string UpdatePasswordMember(string loginid, string newpassword,string oldpassword)
    {
        string status = "false";
        try
        {
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@Newpassword", SqlDbType.VarChar, 100);
            param[1].Value = newpassword;
            param[2] = new SqlParameter("@oldpassword", SqlDbType.VarChar, 100);
            param[2].Value = oldpassword;
            param[3] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            param[3].Direction = ParameterDirection.Output;

            int result = objDUT.ExecuteSqlSP(param, "sp_updatepassword_member");

            if (result > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    /// <summary>
    /// Purpose : Update Password
    /// page : adminDynamic.master
    /// </summary>
    [WebMethod]
    public string UpdatePasswordAdmin(string loginid, string oldpassword, string newpassword)
    {
        string status = "false";
        try
        {
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@Newpassword", SqlDbType.VarChar, 100);
            param[1].Value = newpassword;
            param[2] = new SqlParameter("@oldpassword", SqlDbType.VarChar, 100);
            param[2].Value = oldpassword;
            param[3] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            param[3].Direction = ParameterDirection.Output;

            int result = objDUT.ExecuteSqlSP(param, "sp_updatepassword_admin");

            if (result > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    /// <summary>
    /// Purpose : Check Old Transaction Password Valid or Not
    /// page : ProfileEditView.aspx.aspx
    /// </summary>
    [WebMethod]
    public string UpdateTransPasswordMember(string loginid, string newpassword, string oldpassword)
    {
        string status = "false";
        try
        {
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100); 
            param[0].Value = loginid;
            param[1] = new SqlParameter("@Newpassword", SqlDbType.VarChar, 100);
            param[1].Value = newpassword;
            param[2] = new SqlParameter("@oldpassword", SqlDbType.VarChar, 100);
            param[2].Value = oldpassword;
            param[3] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            param[3].Direction = ParameterDirection.Output;

            int result = objDUT.ExecuteSqlSP(param, "sp_update_trans_pass_member");

            if (result > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    [WebMethod]
    public CountEpin CountEvoucherDetails()
    {
        CountEpin coutepin = new CountEpin();
        coutepin.Free = Convert.ToString(objDUT.GetScalar(" select count(EpinNumber) from epin_master where eactive =1"));
        coutepin.Sold = Convert.ToString(objDUT.GetScalar("Select Count(EpinNumber) from Epin_master where regno>0 and eactive =1"));
        coutepin.TotalGenerated = Convert.ToString(objDUT.GetScalar("Select Count(EpinNumber) from Epin_master where regno=0 and eactive=1"));
        return coutepin;
    }
    [WebMethod]
    public CountEpin CountKYCEvoucherDetails()
    {
        CountEpin coutepin = new CountEpin();
        coutepin.Free = Convert.ToString(objDUT.GetScalar(" select count(em.epinid) from epin_master em ,kit_master KM  where em.kid=km.kid  and em.eactive=1 and em.sepinid=0 and  km.kittype=0 "));
        coutepin.Sold = Convert.ToString(objDUT.GetScalar("select count(e.EpinNumber) from epin_master e,Kit_Master k where e.kid=k.kid and e.sepinid>1 and e.regno= 0 and e.eactive=1 and k.kittype=0"));
        coutepin.TotalGenerated = Convert.ToString(objDUT.GetScalar("select count(e.EpinNumber) from epin_master e,Kit_Master k where e.kid=k.kid and e.eactive=1 and k.kittype=0"));
        return coutepin;
    }

    /// <summary>
    /// Purpose : Check Evoucher Exit in our DB or Not
    /// page : EvoucherStatus.aspx
    /// </summary>
    [WebMethod]
    public string Epinvalidornot(string epinnumber)
    {
        string status = "false";
        try
        {
            string query = "Select EpinNumber from Epin_master where EpinNumber = '" + epinnumber + "' and  eactive=1 ";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }
    /// <summary>
    /// Purpose : Check Evoucher Code Match our Epin number  or Not
    /// page : EvoucherStatus.aspx
    /// </summary>
    [WebMethod]
    public string Ecodevalidornot(string epinnumber, string epincode)
    {
        string status = "false";
        try
        {
            string query = "Select Epincode from Epin_master where Epincode = '" + epincode + "' and epinnumber ='" + epinnumber + "' and  eactive=1 ";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }
    /// <summary>
    /// Purpose : Get Deactive Member List
    /// page : ActiveDeactiveMember.aspx
    /// </summary>
    [WebMethod]
    public List<Member> DeactiveMember(string loginid)
    {
        List<Member> memberlist = new List<Member>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
            param[0].Value = loginid;
            sdr = objDUT.GetDataReaderSP(param, "sp_deactive");
            while (sdr.Read())
            {
                Member member = new Member();
                member.Loginid = sdr["Loginid"].ToString();
                member.password = sdr["password"].ToString();
                member.mobileNo = sdr["mobile"].ToString();
                member.fullName = sdr["Name"].ToString();
                member.regDate = string.Format("{0:dd/MM/yyyy}", sdr["regdate"]);
                member.regNo = Convert.ToInt64(sdr["regno"].ToString());
                member.emailID = sdr["loginid"].ToString();

                memberlist.Add(member);

            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return memberlist;
    }
    /// <summary>
    /// Purpose : Get Deactive Member List
    /// page : ActiveDeactiveMember.aspx
    /// </summary>
    [WebMethod]
    public List<Member> ActiveMember(string loginid)
    {


        List<Member> memberlist = new List<Member>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
            param[0].Value = loginid;
            sdr = objDUT.GetDataReaderSP(param, "sp_active");
            while (sdr.Read())
            {
                Member member = new Member();
                member.Loginid = sdr["loginid"].ToString();
                member.password = sdr["password"].ToString();
                member.mobileNo = sdr["mobile"].ToString();
                member.fullName = sdr["Name"].ToString();
                member.regDate = Convert.ToDateTime(sdr["regdate"]).ToString("dd/MM/yyyy");
                member.regNo = Convert.ToInt64(sdr["regno"].ToString());
                memberlist.Add(member);

            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return memberlist;
    }

    /// <summary>
    /// Purpose : Activate Member
    /// page : ActiveDeactiveMember.aspx
    /// </summary>
    [WebMethod]
    public string UpdateMemberStatus(string regnostr, string type)
    {
        string res = "false";
        try
        {
            SqlParameter[] param = new SqlParameter[3];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
            param[0].Value = regnostr;
            param[1] = new SqlParameter("@type", SqlDbType.VarChar, 100);
            param[1].Value = type;
            param[2] = new SqlParameter("@intresult", SqlDbType.Int);
            param[2].Direction = ParameterDirection.Output;
            int result = objDUT.ExecuteSqlSP(param, "sp_acti_or_deacti");
            if (result > 0)
            {
                res = "true";
            }
            else
            {
                res = "false";
            }
        }
        catch (Exception exce)
        {
            res = "false";
        }
        return res;
    }
    [WebMethod]
    public List<Managecountry> GetCountryList(int CountryId)
    {
        sdr = null;
        string Query = null;
        List<Managecountry> countrylist = new List<Managecountry>();
        if (CountryId <= 0)
        {
            Query = "select cid,CountryName from country Where cactive=1";
        }
        else
        {
            Query = "select cid,CountryName from country Where cid='" + CountryId + "' cactive=1";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Managecountry categoryItem = new Managecountry();
            categoryItem.cid = Convert.ToInt32(sdr["cid"].ToString());
            categoryItem.Countryname = sdr["CountryName"].ToString();

            countrylist.Add(categoryItem);
        }
        return countrylist;
    }
    [WebMethod]
    public List<ManageCity> Getcity(int CID)
    {

        List<ManageCity> CityList = new List<ManageCity>();
        try
        {
            if (CID <= 0)
            {
                sdr = objDUT.GetDataReader(@"select    s.cid,s.sid,d.distid,d.DistName,c.ctid,c.cityName,c.Active,Active=(case when D.Active=1 then 'Active'else 'De-Active' End) ,  c.Pincode  from state s ,DISTRICT d , CITY c where d.sid=s.sid and c.distid=d.distid ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select   s.cid,s.sid,d.distid,d.DistName,c.ctid,c.cityName,c.Active,Active=(case when D.Active=1 then 'Active'else 'De-Active' End) ,  c.Pincode  from state s ,DISTRICT d , CITY c where d.sid=s.sid and c.distid=d.distid and c.sid='" + CID + "'");

            }


            while (sdr.Read())
            {
                ManageCity dist = new ManageCity();


                dist.CID = Convert.ToInt32(sdr["CID"].ToString());
                dist.SID = Convert.ToInt32(sdr["SID"].ToString());
                dist.distID = Convert.ToInt32(sdr["distID"].ToString());
                dist.CTID = Convert.ToInt32(sdr["CTID"].ToString());
                dist.DistName = sdr["DistName"].ToString();
                dist.cityName = sdr["cityName"].ToString();
                dist.pincode = sdr["Pincode"].ToString();
                int status = Convert.ToInt32(Convert.ToBoolean(sdr["Active"].ToString()));
                dist.Active = status == 1 ? "Acitve" : "Deactive";
                dist.Activeclass = status == 1 ? "success" : "warning";
                dist.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                dist.statusText = status == 1 ? "Deactivate" : "Activate";



                CityList.Add(dist);
            }
        }
        catch (Exception ex)
        {


        }
        return CityList;
    }


    [WebMethod]
    public List<SponsorList> GetSponsorList(string loginid)
    {
        //long regno =Convert.ToInt64(objDUT.GetScalar("select regno from member_master where loginid='" + loginid + "'").ToString());

        string r = "0", s="", c="";
        List<SponsorList> sponsorlist = new List<SponsorList>();
        
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 50);
        param[0].Value = loginid;
        DataTable sdr = objDUT.GetDataTableSP(param, "sp_sponsorlist");

        if(sdr.Rows.Count>0)
        {
            foreach(DataRow dr in sdr.Rows)
            {
                SponsorList sponsor = new SponsorList();
                r = dr["regno"].ToString();
                sponsor.regNo = r;
                sponsor.Loginid = dr["Username"].ToString();
                sponsor.fullName = dr["Name"].ToString();
                sponsor.regDate = Convert.ToDateTime(dr["RegistrationDate"].ToString()).ToString("dd/MM/yyyy");
                sponsor.emailid = dr["emailid"].ToString();
                sponsor.kitcode = dr["kit"].ToString();
                sponsor.kitpv = dr["kitpv"].ToString();
                sponsor.mobileNo = dr["Mobile"].ToString();
                sponsor.SponsorCount = dr["Sponsor"].ToString();

                /*
                DateTime lastOD;
                DateTime toDate = DateTime.UtcNow.AddHours(8.00);
                int a = 0;
                if (Convert.ToInt32(objDUT.GetScalar("Select Count(orderdate) from product_order where regno='" + r + "' and status not in(0,2)").ToString()) > 0)
                {
                    SqlParameter[] objMemInsert = new SqlParameter[2];
                    objMemInsert[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt, 8);
                    objMemInsert[0].Value = Convert.ToInt64(r);
                    objMemInsert[1] = new SqlParameter("@intResult", SqlDbType.Int);
                    objMemInsert[1].Direction = ParameterDirection.Output;

                    a = Convert.ToInt32(objDUT.ExecuteSqlSP(objMemInsert, "usp_lastMaintenanceDate"));
                }
                else
                {
                    lastOD = Convert.ToDateTime(objDUT.GetScalar("Select regdate from Member_master where regno='" + r + "'").ToString());
                    TimeSpan dif = toDate.Subtract(lastOD);
                    a = dif.Days;
                }
                if (a > 28)
                {
                    s = "Inactive";
                    c = "danger";
                }
                else
                {
                    s = "Active";
                    c = "success";
                }
                */
                sponsor.statusconf = dr["memstatus"].ToString();
                sponsor.colorclass = dr["class"].ToString();
                sponsor.BoardName = dr["ocity"].ToString();
                sponsorlist.Add(sponsor);
            }
        }
        sdr.Dispose();
        return sponsorlist;
    }




    /// <summary>
    /// Puppose : Get Adress , Personal Address and Invoice  Details of Member
    /// pages: Epininvoice.aspx
    /// </summary>
    /// <param name="invoice">Class</param>
    /// <returns>List</returns>
    [WebMethod]
    public List<EpinTransaction_Invoice> EpinTransactionInvoice(Invoice_Param invoice)
    {
        List<EpinTransaction_Invoice> epinInvoicelist = new List<EpinTransaction_Invoice>();
        sdr = null;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@trans", SqlDbType.BigInt);
        param[0].Value = invoice.TransactionNo;
        sdr = objDUT.GetDataReaderSP(param, "SP_epintransactionInvoice");
        while (sdr.Read())
        {
            EpinTransaction_Invoice epininvoice = new EpinTransaction_Invoice();
            epininvoice.S_Name = sdr["S_Name"].ToString();
            epininvoice.S_Address = sdr["S_Address"].ToString();
            epininvoice.S_City = sdr["S_City"].ToString();
            epininvoice.S_Mobile = sdr["S_Mobile"].ToString();
            epininvoice.P_Name = sdr["P_Name"].ToString();
            epininvoice.P_Address = sdr["P_Address"].ToString();
            epininvoice.P_City = sdr["P_City"].ToString();
            epininvoice.P_Pincode = sdr["P_Pincode"].ToString();
            epininvoice.P_Mobile = sdr["P_Mobile"].ToString();
            epininvoice.InvoiceNo = sdr["InvoiceNo"].ToString();
            epininvoice.Date = Convert.ToDateTime(sdr["Date"].ToString()).ToString("dd/MM/yyyy");
            epininvoice.DuaDate = Convert.ToDateTime(sdr["DuaDate"].ToString()).ToString("dd/MM/yyyy");
            epininvoice.TotalAmount = string.Format("{0:f}", Convert.ToDouble(sdr["TotalAmount"].ToString()));
            epinInvoicelist.Add(epininvoice);
        }
        sdr.Dispose();
        return epinInvoicelist;
    }

    [WebMethod]
    public List<EpinTransaction_Invoice> EpinTransactionInvoice_kitDetails(Invoice_Param invoice)
    {
        List<EpinTransaction_Invoice> epinInvoicelist = new List<EpinTransaction_Invoice>();
        sdr = null;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@trans", SqlDbType.BigInt);
        param[0].Value = invoice.TransactionNo;
        sdr = objDUT.GetDataReaderSP(param, "Sp_KitDetails_Invoices");
        while (sdr.Read())
        {
            EpinTransaction_Invoice epininvoice = new EpinTransaction_Invoice();

            epininvoice.epinnumber = sdr["epinnumber"].ToString();
            epininvoice.Qty = "1";
            epininvoice.kitprice = string.Format("{0:f}", Convert.ToDouble(sdr["kitprice"].ToString()));
            epininvoice.TotalAmount = string.Format("{0:f}", Convert.ToDouble(sdr["kitprice"].ToString()) * Convert.ToDouble(1));
            epinInvoicelist.Add(epininvoice);
        }
        sdr.Dispose();
        return epinInvoicelist;


    }

    [WebMethod]
    public string GetPassword(string loginid, string emailid)
    {
        string result = "";
        SqlParameter[] param = new SqlParameter[4];
        param[0] = new SqlParameter("@username", SqlDbType.VarChar);
        param[0].Value = loginid.Trim();
        param[1] = new SqlParameter("@email", SqlDbType.VarChar);
        param[1].Value = emailid.Trim();
        param[2] = new SqlParameter("@type", SqlDbType.VarChar);
        param[2].Value = "RequestforPassword";
        param[3] = new SqlParameter("@intResult", SqlDbType.Int);
        param[3].Direction = ParameterDirection.Output;
        int res = objDUT.ExecuteSqlSP(param, "SP_forget_mail");

        if (res == 0)
        {
            result = "0";

        }
        if (res == 1)
        {
            result = "1";
            SendMail.Email(emailid, "", "Mr.Fida Husain", loginid, "12345", "");
        }
        if (res == 3)
        {
            result = "3";
        }
        return result;
    }
    [WebMethod]
    public int GetOTP(string CardNo, string amount)
    {
        int result = 0;
        string EmailID = "";
        string OTP = "";
        double redeemamount = Convert.ToDouble(amount);
        EmailID = objDUT.GetScalar("select emailid from member_master where MemCode='" + CardNo + "'").ToString();
        string name = objDUT.GetScalar("select fname+' '+isnull(lname,'') as name from member_master where MemCode='" + CardNo + "'").ToString();
        string mobileno = objDUT.GetScalar("select mobile from member_master where MemCode='" + CardNo + "'").ToString();
        string editdetail = "usp_editbANKDETAIL1";
        SqlParameter[] arrParam = new SqlParameter[3];

        arrParam[0] = new SqlParameter("@intResult", SqlDbType.Int, 4);
        arrParam[0].Direction = ParameterDirection.Output;

        arrParam[1] = new SqlParameter("@accHolder", SqlDbType.VarChar, 50);
        arrParam[1].Value = name;

        arrParam[2] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
        arrParam[2].Value = EmailID;

        int intResult = objDUT.ExecuteSqlSP(arrParam, editdetail);
        if (intResult == 1)
        {
            string query = "select top (1) code from tmpedit_master where usestatus=0 and edittype=1 and emailid='" + EmailID + "'";
            OTP = Convert.ToString(objDUT.GetScalar(query));
            SendMail.SendOTPwithemail(EmailID, name, OTP, mobileno, amount);
        }
        return intResult;
    }
    [WebMethod]
    public List<Search_mem> Membersearch(string loginid, string fname, string lname, string regdate_from, string regdate_to, string mobile, string emailid, string directMember, string kid, string sloginid, string pan, string bank)
    {
        List<Search_mem> MemberSearchlist = new List<Search_mem>();
        //try
        //{
            string solddate_from = regdate_from;
            string solddate_to = "";
            if (solddate_from == "")
            {
                solddate_from = "";
                solddate_to = "";
            }
            else
            {
                string[] date = DateFormat(solddate_from);
                solddate_from = date[0];
                solddate_to = date[1];
            }

            sdr = null;
            SqlParameter[] param = new SqlParameter[10];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@fname", SqlDbType.VarChar, 100);
            param[1].Value = fname;
            param[2] = new SqlParameter("@lname", SqlDbType.VarChar, 100);
            param[2].Value = lname;
            param[3] = new SqlParameter("@regdate_from", SqlDbType.VarChar, 100);
            param[3].Value = solddate_from;
            param[4] = new SqlParameter("@regdate_to", SqlDbType.VarChar, 100);
            param[4].Value = solddate_to;
            param[5] = new SqlParameter("@mobile", SqlDbType.VarChar, 100);
            param[5].Value = mobile;
            param[6] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
            param[6].Value = emailid;
            param[7] = new SqlParameter("@directMember", SqlDbType.VarChar, 100);
            param[7].Value = directMember;
            param[8] = new SqlParameter("@kid", SqlDbType.VarChar, 100);
            param[8].Value = kid;
            param[9] = new SqlParameter("@sloginid", SqlDbType.VarChar, 100);
            param[9].Value = sloginid;
            sdr = objDUT.GetDataReaderSP(param, "Sp_memsearch");
            while (sdr.Read())
            {
                Search_mem membersearch = new Search_mem();
                membersearch.loginid = sdr["loginid"].ToString();
                membersearch.randomid= sdr["randomid"].ToString();
                membersearch.name = sdr["name"].ToString();
                membersearch.regdate = Convert.ToDateTime(sdr["regdate"].ToString()).ToString("dd/MM/yyyy");
                membersearch.mobile = sdr["mobile"].ToString();
                membersearch.address = sdr["Address"].ToString();
                membersearch.directMember = sdr["sname"].ToString();
                membersearch.kid = sdr["kitcode"].ToString();
                membersearch.sloginid = sdr["sloginid"].ToString();
                membersearch.sname = sdr["sname"].ToString();
                membersearch.regno = sdr["regno"].ToString();
                membersearch.Password = sdr["Password"].ToString();
                membersearch.trPassword = sdr["ePassword"].ToString();
                membersearch.emailid = sdr["emailID"].ToString();
                membersearch.Status = sdr["Status"].ToString();
                membersearch.statusClass = sdr["StatusClass"].ToString();
            //membersearch.wallet4 = sdr["Pool"].ToString();
            //membersearch.wallet5 = sdr["poolClass"].ToString();
            MemberSearchlist.Add(membersearch);

            }
            sdr.Dispose();

        //}
        //catch (Exception exce)
        //{
        //}
        return MemberSearchlist;
    }

    /// <summary>
    /// 
    /// </summary>
    /// <param name="loginid"></param>
    /// <param name="name"></param>
    /// <param name="sname"></param>
    /// <param name="directMember"></param>
    /// <param name="mobile"></param>
    /// <param name="email"></param>
    /// <param name="kid"></param>
    /// <param name="pan"></param>
    /// <param name="bank"></param>
    /// <param name="calenderfrom"></param>
    /// <param name="calenderto"></param>
    /// <returns></returns>
    [WebMethod]
    public List<Search_mem> MemberAllBalance(string loginid, string fname, string lname, string regdate_from, string regdate_to, string mobile, string emailid, string directMember, string kid, string sloginid, string pan, string bank)
    {
        List<Search_mem> MemberSearchlist = new List<Search_mem>();
        //try
        //{
        string solddate_from = regdate_from;
        string solddate_to = "";
        if (solddate_from == "")
        {
            solddate_from = "";
            solddate_to = "";
        }
        else
        {
            string[] date = DateFormat(solddate_from);
            solddate_from = date[0];
            solddate_to = date[1];
        }

        sdr = null;
        SqlParameter[] param = new SqlParameter[10];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
        param[0].Value = loginid;
        param[1] = new SqlParameter("@fname", SqlDbType.VarChar, 100);
        param[1].Value = fname;
        param[2] = new SqlParameter("@lname", SqlDbType.VarChar, 100);
        param[2].Value = lname;
        param[3] = new SqlParameter("@regdate_from", SqlDbType.VarChar, 100);
        param[3].Value = solddate_from;
        param[4] = new SqlParameter("@regdate_to", SqlDbType.VarChar, 100);
        param[4].Value = solddate_to;
        param[5] = new SqlParameter("@mobile", SqlDbType.VarChar, 100);
        param[5].Value = mobile;
        param[6] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
        param[6].Value = emailid;
        param[7] = new SqlParameter("@directMember", SqlDbType.VarChar, 100);
        param[7].Value = directMember;
        param[8] = new SqlParameter("@kid", SqlDbType.VarChar, 100);
        param[8].Value = kid;
        param[9] = new SqlParameter("@sloginid", SqlDbType.VarChar, 100);
        param[9].Value = sloginid;
        sdr = objDUT.GetDataReaderSP(param, "Sp_MemBalances");
        while (sdr.Read())
        {
            Search_mem membersearch = new Search_mem();
            membersearch.loginid = sdr["loginid"].ToString();
            membersearch.randomid = sdr["MemCode"].ToString();
            membersearch.name = sdr["name"].ToString();
            membersearch.mobile = sdr["mobile"].ToString();
            membersearch.regno = sdr["regno"].ToString();
            membersearch.emailid = sdr["emailID"].ToString();
            membersearch.Status = sdr["Status"].ToString();
            membersearch.statusClass = sdr["StatusClass"].ToString();
            membersearch.wallet1 =String.Format("{0:f}", sdr["W1"]);
            membersearch.wallet2 = String.Format("{0:f}", sdr["W2"]);
            membersearch.wallet3 = String.Format("{0:f}", sdr["W3"]);
            membersearch.wallet4 = String.Format("{0:f}", sdr["W4"]);
            membersearch.wallet5 = String.Format("{0:f}", sdr["W5"]);

            MemberSearchlist.Add(membersearch);

        }
        sdr.Dispose();

        //}
        //catch (Exception exce)
        //{
        //}
        return MemberSearchlist;
    }

    [WebMethod]
    public List<Search_mem> Membersearch1(string loginid, string name, string sname, string directMember, string mobile, string email, string kid, string pan, string bank, string calenderfrom, string calenderto)
    {
        List<Search_mem> MemberSearchlist = new List<Search_mem>();
        try
        {
            string solddate_from = calenderfrom;
            string solddate_to = "";
            if (solddate_from == "")
            {
                solddate_from = "";
                solddate_to = "";
            }
            else
            {
                string[] date = DateFormat(solddate_from);
                solddate_from = date[0];
                solddate_to = date[1];
            }

            sdr = null;
            SqlParameter[] param = new SqlParameter[11];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@name", SqlDbType.VarChar, 100);
            param[1].Value = name;
            param[2] = new SqlParameter("@sname", SqlDbType.VarChar, 100);
            param[2].Value = sname;
            param[3] = new SqlParameter("@directMember", SqlDbType.VarChar, 100);
            param[3].Value = directMember;
            param[4] = new SqlParameter("@mobile", SqlDbType.VarChar, 100);
            param[4].Value = mobile;
            param[5] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
            param[5].Value = email;
            param[6] = new SqlParameter("@kid", SqlDbType.VarChar, 100);
            param[6].Value = kid;
            param[7] = new SqlParameter("@pan", SqlDbType.VarChar, 100);
            param[7].Value = pan;
            param[8] = new SqlParameter("@bank", SqlDbType.VarChar, 100);
            param[8].Value = bank;
            param[9] = new SqlParameter("@calenderfrom", SqlDbType.VarChar, 100);
            param[9].Value = solddate_from;
            param[10] = new SqlParameter("@calenderto", SqlDbType.VarChar, 100);
            param[10].Value = solddate_to;
            sdr = objDUT.GetDataReaderSP(param, "Sp_memsearch1");
            while (sdr.Read())
            {
                Search_mem membersearch = new Search_mem();
                membersearch.loginid = sdr["MemCode"].ToString();
                membersearch.name = sdr["name"].ToString();
                membersearch.regdate = Convert.ToDateTime(sdr["regdate"].ToString()).ToString("dd/MM/yyyy");
                membersearch.mobile = sdr["mobile"].ToString();
                membersearch.address = sdr["Address"].ToString();
                membersearch.directMember = sdr["sname"].ToString();
                membersearch.kid = sdr["type"].ToString();
                membersearch.sloginid = sdr["sloginid"].ToString();
                membersearch.sname = sdr["sname"].ToString();
                membersearch.regno = sdr["regno"].ToString();
                membersearch.emailid = sdr["emailid"].ToString();
                membersearch.mempan = sdr["mempan"].ToString();
                membersearch.corebank = sdr["corebank"].ToString();
                membersearch.ifsccode = sdr["ifsccode"].ToString();
                membersearch.accountno = sdr["accountno"].ToString();
                membersearch.Password = sdr["Password"].ToString();
                membersearch.trPassword = sdr["ePassword"].ToString();
                MemberSearchlist.Add(membersearch);
            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }
    [WebMethod]
    public List<Search_mem> Membersearch2(string loginid, string name, string sname, string directMember, string mobile, string email, string kid, string pan, string bank, string calenderfrom, string calenderto)
    {
        List<Search_mem> MemberSearchlist = new List<Search_mem>();
        try
        {
            string solddate_from = calenderfrom;
            string solddate_to = "";
            if (solddate_from == "")
            {
                solddate_from = "";
                solddate_to = "";
            }
            else
            {
                string[] date = DateFormat(solddate_from);
                solddate_from = date[0];
                solddate_to = date[1];
            }

            sdr = null;
            SqlParameter[] param = new SqlParameter[11];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@name", SqlDbType.VarChar, 100);
            param[1].Value = name;
            param[2] = new SqlParameter("@sname", SqlDbType.VarChar, 100);
            param[2].Value = sname;
            param[3] = new SqlParameter("@directMember", SqlDbType.VarChar, 100);
            param[3].Value = directMember;
            param[4] = new SqlParameter("@mobile", SqlDbType.VarChar, 100);
            param[4].Value = mobile;
            param[5] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
            param[5].Value = email;
            param[6] = new SqlParameter("@kid", SqlDbType.VarChar, 100);
            param[6].Value = kid;
            param[7] = new SqlParameter("@pan", SqlDbType.VarChar, 100);
            param[7].Value = pan;
            param[8] = new SqlParameter("@bank", SqlDbType.VarChar, 100);
            param[8].Value = bank;
            param[9] = new SqlParameter("@calenderfrom", SqlDbType.VarChar, 100);
            param[9].Value = solddate_from;
            param[10] = new SqlParameter("@calenderto", SqlDbType.VarChar, 100);
            param[10].Value = solddate_to;
            sdr = objDUT.GetDataReaderSP(param, "Sp_memsearch2");
            while (sdr.Read())
            {
                Search_mem membersearch = new Search_mem();
                membersearch.loginid = sdr["loginid"].ToString();
                membersearch.name = sdr["name"].ToString();
                membersearch.regdate = Convert.ToDateTime(sdr["regdate"].ToString()).ToString("dd/MM/yyyy");
                membersearch.mobile = sdr["mobile"].ToString();
                membersearch.address = sdr["Address"].ToString();
                membersearch.directMember = sdr["sname"].ToString();
                membersearch.kid = sdr["type"].ToString();
                membersearch.sloginid = sdr["sloginid"].ToString();
                membersearch.sname = sdr["sname"].ToString();
                membersearch.regno = sdr["regno"].ToString();
                membersearch.emailid = sdr["emailid"].ToString();
                membersearch.mempan = sdr["mempan"].ToString();
                membersearch.corebank = sdr["corebank"].ToString();
                membersearch.ifsccode = sdr["ifsccode"].ToString();
                membersearch.accountno = sdr["accountno"].ToString();
                membersearch.Password = sdr["Password"].ToString();
                membersearch.trPassword = sdr["ePassword"].ToString();
                MemberSearchlist.Add(membersearch);
            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }


    [WebMethod]
    public List<Search_mem> Membersearch3(string loginid, string name, string sname, string directMember, string mobile, string email, string kid, string activated, string pan, string bank, string calenderfrom, string calenderto, string pinno, string panno, string distid, string ctid, string cid, string sid, string fromdoa, string toDOA)
    {
        List<Search_mem> MemberSearchlist = new List<Search_mem>();
        try
        {
            if (distid == "null" || distid == "")
            {
                distid = "0";

            }
            if (ctid == "null" || ctid == "")
            {
                ctid = "0";

            }
            if (calenderfrom != "")
            {
                string[] a1 = calenderfrom.Split('/');

                calenderfrom = a1[1] + "/" + a1[0] + "/" + a1[2];

            }
            else
            {
                calenderfrom = "1900-01-01";
            }
            if (calenderto != "")
            {

                string[] a2 = calenderto.Split('/');

                calenderto = a2[1] + "/" + a2[0] + "/" + a2[2];
            }
            else
            {
                calenderto = "1900-01-01";
            }


            if (fromdoa != "")
            {
                string[] a3 = fromdoa.Split('/');

                fromdoa = a3[1] + "/" + a3[0] + "/" + a3[2];

            }
            else
            {
                fromdoa = "1900-01-01";
            }
            if (toDOA != "")
            {

                string[] a4 = toDOA.Split('/');

                toDOA = a4[1] + "/" + a4[0] + "/" + a4[2];
            }
            else
            {
                toDOA = "1900-01-01";
            }
            sdr = null;
            SqlParameter[] param = new SqlParameter[20];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@name", SqlDbType.VarChar, 100);
            param[1].Value = name;
            param[2] = new SqlParameter("@sname", SqlDbType.VarChar, 100);
            param[2].Value = sname;
            param[3] = new SqlParameter("@directMember", SqlDbType.VarChar, 100);
            param[3].Value = directMember;
            param[4] = new SqlParameter("@mobile", SqlDbType.VarChar, 100);
            param[4].Value = mobile;
            param[5] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
            param[5].Value = email;
            param[6] = new SqlParameter("@kid", SqlDbType.VarChar, 100);
            param[6].Value = kid;
            param[7] = new SqlParameter("@pan", SqlDbType.VarChar, 100);
            param[7].Value = pan;
            param[8] = new SqlParameter("@bank", SqlDbType.VarChar, 100);
            param[8].Value = bank;
            param[9] = new SqlParameter("@calenderfrom", SqlDbType.DateTime);
            param[9].Value = calenderfrom;
            param[10] = new SqlParameter("@calenderto", SqlDbType.DateTime);
            param[10].Value = calenderto;
            param[11] = new SqlParameter("@pincode", SqlDbType.VarChar, 100);
            param[11].Value = pinno;
            param[12] = new SqlParameter("@mpan", SqlDbType.VarChar, 100);
            param[12].Value = panno;
            param[13] = new SqlParameter("@SID", SqlDbType.VarChar, 100);
            param[13].Value = sid;
            param[14] = new SqlParameter("@ctid", SqlDbType.VarChar, 100);
            param[14].Value = ctid;
            param[15] = new SqlParameter("@CID", SqlDbType.VarChar, 100);
            param[15].Value = cid;
            param[16] = new SqlParameter("@distid", SqlDbType.VarChar, 100);
            param[16].Value = distid;
            param[17] = new SqlParameter("@activated", SqlDbType.VarChar, 100);
            param[17].Value = activated;
            param[18] = new SqlParameter("@FromDoa", SqlDbType.DateTime);
            param[18].Value = fromdoa;
            param[19] = new SqlParameter("@ToDoa", SqlDbType.DateTime);
            param[19].Value = toDOA;

            sdr = objDUT.GetDataReaderSP(param, "Sp_memsearch3");
            while (sdr.Read())
            {
                Search_mem membersearch = new Search_mem();
                membersearch.loginid = sdr["loginid"].ToString();
                membersearch.name = sdr["name"].ToString();
                membersearch.regdate = Convert.ToDateTime(sdr["regdate"].ToString()).ToString("dd/MM/yyyy");
                membersearch.confdate = string.Format("{0:dd/MM/yyyy}", sdr["doc"]);
                membersearch.mobile = sdr["mobile"].ToString();
                membersearch.package = sdr["Package"].ToString();
                membersearch.address = sdr["Address"].ToString();
                membersearch.directMember = sdr["sname"].ToString();
                membersearch.kid =string.Format("{0:f}" ,sdr["kitcode"])+'%'.ToString();
                membersearch.sloginid = sdr["sloginid"].ToString();
                membersearch.sname = sdr["sname"].ToString();
                membersearch.regno = sdr["regno"].ToString();
                membersearch.emailid = sdr["emailid"].ToString();
                membersearch.mempan = sdr["mempan"].ToString();
                membersearch.corebank = sdr["corebank"].ToString();
                membersearch.ifsccode = sdr["ifsccode"].ToString();
                membersearch.accountno = sdr["accountno"].ToString();
                membersearch.Password = sdr["Password"].ToString();
                membersearch.trPassword = sdr["ePassword"].ToString();
                //membersearch.PS = string.Format("{0:f}", sdr["PS"]);
                //membersearch.TGS = string.Format("{0:f}", sdr["TGS"]);
                //membersearch.PGS = string.Format("{0:f}", sdr["PGS"]);
                //membersearch.CGS = string.Format("{0:f}", sdr["CGS"]);
                membersearch.country = sdr["country"].ToString();
                membersearch.state = sdr["ostate"].ToString();
                membersearch.district = sdr["distname"].ToString();
                membersearch.city = sdr["ocity"].ToString();
                MemberSearchlist.Add(membersearch);

            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }






    [WebMethod]
    public List<Search_mem> RootMembersearch(string textSearch)
    {
        List<Search_mem> MemberSearchlist = new List<Search_mem>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@text", SqlDbType.NVarChar, 1000);
            param[0].Value = textSearch;
            sdr = objDUT.GetDataReaderSP(param, "sp_singletextSearch");
            while (sdr.Read())
            {
                Search_mem membersearch = new Search_mem();
                membersearch.loginid = sdr["loginid"].ToString();
                membersearch.name = sdr["name"].ToString();
                membersearch.regdate = Convert.ToDateTime(sdr["regdate"].ToString()).ToString("dd/MM/yyyy");
                membersearch.mobile = sdr["mobile"].ToString();
                membersearch.address = sdr["Address"].ToString();
                membersearch.directMember = sdr["sname"].ToString();
                membersearch.kid = sdr["kitcode"].ToString();
                membersearch.sloginid = sdr["sloginid"].ToString();
                membersearch.sname = sdr["sname"].ToString();
                membersearch.regno = sdr["regno"].ToString();
                membersearch.Password = sdr["Password"].ToString();
                membersearch.trPassword = sdr["ePassword"].ToString();
                //membersearch.wallet4 = sdr["poolClass"].ToString();
                //membersearch.wallet5 = sdr["Pool"].ToString();
                MemberSearchlist.Add(membersearch);

            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }
    [WebMethod]
    public string RemoveMessage(string regnostr, string type)
    {
        string res = "false";
        try
        {
            SqlParameter[] param = new SqlParameter[3];
            param[0] = new SqlParameter("@Regno", SqlDbType.VarChar, 500);
            param[0].Value = regnostr;
            param[1] = new SqlParameter("@type", SqlDbType.VarChar, 100);
            param[1].Value = type;
            param[2] = new SqlParameter("@intresult", SqlDbType.Int);
            param[2].Direction = ParameterDirection.Output;
            int result = objDUT.ExecuteSqlSP(param, "sp_AdminMessageRemove");

            if (result > 0)
            {
                res = "true";
            }
            else
            {
                res = "false";
            }
        }
        catch (Exception exce)
        {
            res = "false";
        }
        return res;
    }

    [WebMethod]
    public string SendMessage(message_parma msgparam)
    {
        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@FromRegno", SqlDbType.BigInt, 500);
        param[0].Value = msgparam.fromRegno;
        param[1] = new SqlParameter("@loginid", SqlDbType.NVarChar, 4000);
        param[1].Value = msgparam.to;
        param[2] = new SqlParameter("@Message_type", SqlDbType.NVarChar, 4000);
        param[2].Value = msgparam.messagetype;
        param[3] = new SqlParameter("@Message_subject", SqlDbType.NVarChar, 4000);
        param[3].Value = msgparam.subject;
        param[4] = new SqlParameter("@message", SqlDbType.NVarChar, 4000);
        param[4].Value = msgparam.message;
        param[5] = new SqlParameter("@type", SqlDbType.VarChar, 100);
        param[5].Value = msgparam.QuertType;
        param[6] = new SqlParameter("@intResult", SqlDbType.Int);
        param[6].Direction = ParameterDirection.Output;

        int res = objDUT.ExecuteSqlSP(param, "sp_messageSend_Member");
        return "true";
    }
    [WebMethod]
    public List<MemberMail> GetSentMails_Member(Message_Param message)
    {
        List<MemberMail> mailList = new List<MemberMail>();
        try
        {
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@PageIndex", SqlDbType.Int);
            param[0].Value = message.PageIndex;
            param[1] = new SqlParameter("@PageSize", SqlDbType.Int);
            param[1].Value = message.PageSize;
            param[2] = new SqlParameter("@loginid", SqlDbType.VarChar, 500);
            param[2].Value = message.Loginid;
            param[3] = new SqlParameter("@regno", SqlDbType.BigInt);
            param[3].Value = message.Regno;
            sdr = objDUT.GetDataReaderSP(param, "SP_SentAdminMailbox");
            while (sdr.Read())
            {
                MemberMail mail = new MemberMail();
                mail.msgID = Convert.ToInt64(sdr["MsgID"].ToString());
                mail.msgType = sdr["MsgType"].ToString();
                mail.msgSubject = sdr["MsgSubject"].ToString();
                mail.fromRegNo = sdr["LoginID"].ToString();
                mail.toRegNo = sdr["LoginID"].ToString();
                mail.msgDate = sdr["Date"].ToString();
                mail.Message = sdr["Message"].ToString();
                mail.smalltext = sdr["Smalltext"].ToString();
                mail.seen = sdr["msgseen"].ToString();
                mail.Regno = sdr["FromRegNo"].ToString();
                mail.Attachments = sdr["MsgAttachments"].ToString();
                mailList.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return mailList;
    }

    /// <summary>
    /// Created By - Mithlesh
    /// </summary>
    /// <param name="loginid"></param>
    /// <returns></returns>
    [WebMethod]
    public List<AchieverList> GetAchieverList(string loginid)
    {
        long regno = objUT.GetRegistrationNo(loginid);
        List<AchieverList> achieverlist = new List<AchieverList>();
        sdr = null;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 10);
        //  param[0].Value = regno;
        param[0].Value = 0;
        sdr = objDUT.GetDataReaderSP(param, "sp_Achiverlist");
        while (sdr.Read())
        {
            AchieverList achiever = new AchieverList();
            achiever.regNo = sdr["regno"].ToString();
            achiever.Loginid = sdr["Username"].ToString();
            achiever.fullName = sdr["Name"].ToString();
            achiever.BoardName = sdr["boardName"].ToString();
            achiever.MatureDate = Convert.ToDateTime(sdr["matureDate"].ToString()).ToString("dd/MM/yyyy");
            achiever.BoardIncome = sdr["boardIncome"].ToString();
            achieverlist.Add(achiever);
        }
        sdr.Dispose();
        return achieverlist;
    }


    [WebMethod]
    public List<Board> BoardHistory(string regno)
    {

        List<Board> Boardlist = new List<Board>();
        sdr = null;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@regno", SqlDbType.BigInt);
        param[0].Value = regno;
        sdr = objDUT.GetDataReaderSP(param, "Sp_boardhgistory");
        while (sdr.Read())
        {
            Board board = new Board();
            board.username = sdr["loginid"].ToString();
            board.BoardNo = sdr["boardno"].ToString();
            board.Boardtype = sdr["boardname"].ToString();
            board.PostionInBoard = sdr["bpos"].ToString();
            board.firstPoint = sdr["reflection1"].ToString();
            board.Secpoint = sdr["reflection2"].ToString();
            Boardlist.Add(board);
        }
        sdr.Dispose();
        return Boardlist;
    }

    /// <summary>
    /// Get All Category List
    /// Called From : ManageProduct.aspx
    /// </summary>
    /// <param name="category"></param>
    /// <returns></returns>
    [WebMethod]
    public List<Category> GetCategory(Category_param category)
    {

        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        if (category.categoryid <= 0)
        {
            Query = "  select cid , Catname from category where Active=1 order by Catname asc";
        }
        else
        {
            Query = "  select cid , Catname from category where Active=1 and cid='" + category.categoryid + "' order by Catname asc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Category categoryitem = new Category();
            categoryitem.categoryid = Int32.Parse(sdr["cid"].ToString());
            categoryitem.catname = sdr["Catname"].ToString();
            categorylist.Add(categoryitem);
        }
        return categorylist;
    }

    /// <summary>
    /// View Recent Joineed Member
    /// </summary>
    /// <param name="loginid"></param>
    /// <param name="fname"></param>
    /// <param name="lname"></param>
    /// <param name="regdate_from"></param>
    /// <param name="regdate_to"></param>
    /// <param name="mobile"></param>
    /// <param name="emailid"></param>
    /// <param name="directMember"></param>
    /// <param name="kid"></param>
    /// <param name="sloginid"></param>
    /// <returns></returns>
    [WebMethod]
    public List<Search_mem> RecentJoinedMember(string loginid, string fname, string lname, string regdate_from, string regdate_to, string mobile, string emailid, string directMember, string kid, string sloginid)
    {
        List<Search_mem> MemberSearchlist = new List<Search_mem>();
        try
        {
            string solddate_from = regdate_from;
            string solddate_to = "";
            if (solddate_from == "")
            {
                solddate_from = "";
                solddate_to = "";
            }
            else
            {
                string[] date = DateFormat(solddate_from);
                solddate_from = date[0];
                solddate_to = date[1];
            }

            sdr = null;
            SqlParameter[] param = new SqlParameter[10];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@fname", SqlDbType.VarChar, 100);
            param[1].Value = fname;
            param[2] = new SqlParameter("@lname", SqlDbType.VarChar, 100);
            param[2].Value = lname;
            param[3] = new SqlParameter("@regdate_from", SqlDbType.VarChar, 100);
            param[3].Value = solddate_from;
            param[4] = new SqlParameter("@regdate_to", SqlDbType.VarChar, 100);
            param[4].Value = solddate_to;
            param[5] = new SqlParameter("@mobile", SqlDbType.VarChar, 100);
            param[5].Value = mobile;
            param[6] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
            param[6].Value = emailid;
            param[7] = new SqlParameter("@directMember", SqlDbType.VarChar, 100);
            param[7].Value = directMember;
            param[8] = new SqlParameter("@kid", SqlDbType.VarChar, 100);
            param[8].Value = kid;
            param[9] = new SqlParameter("@sloginid", SqlDbType.VarChar, 100);
            param[9].Value = sloginid;


            sdr = objDUT.GetDataReaderSP(param, "[Sp_RecentJoinedMem]");
            while (sdr.Read())
            {
                Search_mem membersearch = new Search_mem();
                membersearch.loginid = sdr["loginid"].ToString();
                membersearch.name = sdr["name"].ToString();
                membersearch.regdate = Convert.ToDateTime(sdr["regdate"].ToString()).ToString("dd/MM/yyyy");
                membersearch.mobile = sdr["mobile"].ToString();
                membersearch.address = sdr["Address"].ToString();
                membersearch.directMember = sdr["sname"].ToString();
                membersearch.kid = sdr["kitcode"].ToString();
                membersearch.sloginid = sdr["sloginid"].ToString();
                membersearch.sname = sdr["sname"].ToString();
                membersearch.regno = sdr["regno"].ToString();
                MemberSearchlist.Add(membersearch);

            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }

    /// <summary>
    /// 
    /// </summary>
    /// <param name="productParam"></param>
    /// <returns></returns>
    [WebMethod]
    public List<Product_Master> GetProductList(int productParam)
    {

        sdr = null;
        string Query = null;
        List<Product_Master> productList = new List<Product_Master>();
        if (productParam <= 0)
        {
            Query = "select  p.pdesc, p.pcode , Cat.cid , p.pid ,p.pname ,p.total_Quantity ,p.mrp,p.dp ,p.imgpath , Cat.CatName,'Pactive' = (CASE WHEN p.pActive=1 THEN 'Active' WHEN p.pActive=0 THEN 'Deactive' END),'Icon' = (CASE WHEN p.pActive=1 THEN 'icon-remove' WHEN p.pActive=0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN p.pActive=1 THEN 'Deactivate' WHEN p.pActive=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN p.pActive=1 THEN 'success' WHEN p.pActive=0 THEN 'warning' END), (actualcost+handlingCost+ExpenseRate+puc+taxamount) totalCost  From product_Master p,category cat where cat.Cid=p.Pcat Order by p.pid desc";
        }
        else
        {
            Query = "select  p.pdesc, p.pcode , Cat.cid , p.pid ,p.pname ,p.total_Quantity ,p.mrp,p.dp ,p.imgpath , Cat.CatName,'Pactive' = (CASE WHEN p.pActive=1 THEN 'Active' WHEN p.pActive=0 THEN 'Deactive' END),'Icon' = (CASE WHEN p.pActive=1 THEN 'icon-remove' WHEN p.pActive=0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN p.pActive=1 THEN 'Deactivate' WHEN p.pActive=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN p.pActive=1 THEN 'success' WHEN p.pActive=0 THEN 'warning' END), (actualcost+handlingCost+ExpenseRate+puc+taxamount) totalCost From product_Master p,category cat where cat.Cid=p.Pcat and p.pid = '" + productParam + "' Order by p.pid asc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Product_Master productitem = new Product_Master();
            productitem.pid = sdr["pid"].ToString();
            productitem.pName = sdr["pname"].ToString();
            productitem.total_Quantity = Int32.Parse(sdr["total_Quantity"].ToString());
            productitem.mrp = Convert.ToDouble(sdr["mrp"].ToString());
            productitem.dp = Convert.ToDouble(sdr["dp"].ToString());
            productitem.ImgPath = sdr["ImgPath"].ToString();
            productitem.CategoryName = sdr["CatName"].ToString();
            productitem.pActive = sdr["Pactive"].ToString();
            productitem.Activeclass = sdr["ActiveClass"].ToString();
            productitem.totalAmount = Convert.ToDouble(sdr["totalCost"].ToString());
            productitem.changestatus = sdr["ChangeStatus"].ToString();
            productitem.Icon = sdr["Icon"].ToString();
            productitem.PcatID = sdr["cid"].ToString();
            productitem.pCode = sdr["pcode"].ToString();
            productitem.pDesc = sdr["pdesc"].ToString();
            productList.Add(productitem);
        }
        return productList;
    }
    /// <summary>
    /// 
    /// </summary>
    /// <param name="proParam"></param>
    /// <returns></returns>
    [WebMethod(EnableSession = true)]
    public int ProductMasterInsert(Product_param proParam)
    {

        //string ss =  (string)HttpContext.Current.Session["FileExtension"];
        SqlParameter[] param = new SqlParameter[12];
        param[0] = new SqlParameter("@pcat", SqlDbType.Int);
        param[0].Value = proParam.pcat;
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.QueryType;
        param[3] = new SqlParameter("@pcode", SqlDbType.VarChar, 200);
        param[3].Value = proParam.pcode;
        param[4] = new SqlParameter("@total_Quantity", SqlDbType.Int);
        param[4].Value = proParam.total_Quantity;
        param[5] = new SqlParameter("@mrp", SqlDbType.Money);
        param[5].Value = Convert.ToDouble(proParam.mrp) / Convert.ToDouble(HttpContext.Current.Session["A_CurrencyRate_Context"].ToString());
        param[6] = new SqlParameter("@dp", SqlDbType.Money);
        param[6].Value = Convert.ToDouble(proParam.dp) / Convert.ToDouble(HttpContext.Current.Session["A_CurrencyRate_Context"].ToString());
        param[7] = new SqlParameter("@imgpath", SqlDbType.NVarChar, 200);
        param[7].Value = proParam.imgpath;
        param[8] = new SqlParameter("@pdesc", SqlDbType.VarChar, 4000);
        param[8].Value = proParam.pdesc;
        param[9] = new SqlParameter("@pactive", SqlDbType.Bit);
        param[9].Value = proParam.pactive;
        param[10] = new SqlParameter("@pName", SqlDbType.VarChar, 2000);
        param[10].Value = proParam.pName;
        param[11] = new SqlParameter("@pid", SqlDbType.Int);
        param[11].Value = proParam.Productid;

        int res = objDUT.ExecuteSqlSP(param, "sp_ProductMasterManage");
        return res;
    }
    /// <summary>
    /// 
    /// </summary>
    /// <param name="pcat"></param>
    /// <param name="pcode"></param>
    /// <returns></returns>
    [WebMethod]
    public int CheckProductCode(string pcat, string pcode)
    {
        int res = 1;
        try
        {
            res = Convert.ToInt32(objDUT.GetScalar("Select count(pcode) from Product_master where pcat='" + pcat + "' and pcode='" + pcode + "'"));
        }
        catch (Exception excep)
        {
            res = 1;
        }
        return res;
    }


    [WebMethod]
    public int CheckCategoryCode(Category_param category)
    {
        int res = 1;
        try
        {
            res = Convert.ToInt32(objDUT.GetScalar("Select count(categorycode) from Category where categorycode='" + category.catcode + "'  "));
        }
        catch (Exception excep)
        {
            res = 1;
        }
        return res;
    }



    //[WebMethod]
    //public List<Product_Order> ProductOrder(string UserName)
    //{
    //    string query = string.Empty;
    //    List<Product_Order> productorderlist = new List<Product_Order>();
    //    try
    //    {
    //        if (UserName == "0")
    //        {
    //            query = "select Po.PaymentStatus  as 'PayStatus' , mm.LoginId as UserName, mm.fname+' '+isnull(mm.lname,'') as Name, Po.OrderDate, Po.OrderNo, Po.PaymentDate, Po.PaymentMode, Po.TotalAmount, Po.PaymentStatus from Product_Order Po join member_master mm on Po.Regno=mm.Regno where Po.status='1' ";
    //        }
    //        else
    //        {
    //            query = "select Po.PaymentStatus  as 'PayStatus' , mm.LoginId as UserName, mm.fname+' '+isnull(mm.lname,'') as Name, Po.OrderDate, Po.OrderNo, Po.PaymentDate, Po.PaymentMode, Po.TotalAmount, Po.PaymentStatus from Product_Order Po join member_master mm on Po.Regno=mm.Regno where Po.status='1' and mm.loginid='" + UserName + "'";
    //        }

    //        sdr = objDUT.GetDataReader(query);
    //        while (sdr.Read())
    //        {
    //            Product_Order productor = new Product_Order();
    //            productor.UserName = sdr["UserName"].ToString();
    //            productor.Name = sdr["Name"].ToString();
    //            productor.OrderNo = sdr["OrderNo"].ToString();
    //            productor.OrderDate = Convert.ToDateTime(sdr["OrderDate"].ToString()).ToString("dd/MM/yyyy");
    //            productor.paymentdate = Convert.ToDateTime(sdr["PaymentDate"].ToString()).ToString("dd/MM/yyyy");
    //            productor.paymentmode = sdr["PaymentMode"].ToString();
    //            productor.TotalAmount = Convert.ToDouble(sdr["TotalAmount"].ToString());
    //            productor.paymentStatus = sdr["PayStatus"].ToString();
    //            productorderlist.Add(productor);
    //        }


    //    }
    //    catch (Exception excep)
    //    {

    //    }

    //    return productorderlist;

    //}

    //***********************  Uploaded date 5th Nov by Fida Husain *****************
    [WebMethod]
    public List<Product_Master> GetProductCode(Category_param category)
    {

        sdr = null;
        string Query = null;
        List<Product_Master> productList = new List<Product_Master>();
        Query = "Select  pid,Pcode  from Product_Master where Pcat='" + category.categoryid + "' and Pactive=1 order by Pcode asc";
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Product_Master productItem = new Product_Master();
            productItem.pid = sdr["pid"].ToString();
            productItem.pCode = sdr["Pcode"].ToString();
            productList.Add(productItem);
        }
        return productList;
    }


    [WebMethod]
    public List<Product_Master> ProductList(Product_param proParam)
    {
        sdr = null;
        List<Product_Master> categorylist = new List<Product_Master>();
        try
        {
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@pid", SqlDbType.Int);
            param[0].Value = proParam.pid;
            sdr = objDUT.GetDataReaderSP(param, "Sp_GetProductDetails");
            while (sdr.Read())
            {
                Product_Master proMasterItem = new Product_Master();
                proMasterItem.pid = sdr["pid"].ToString();
                proMasterItem.pCode = sdr["pcode"].ToString();
                proMasterItem.pName = sdr["pname"].ToString();
                proMasterItem.pDesc = sdr["pdesc"].ToString();
                proMasterItem.dp = Convert.ToDouble(sdr["dp"].ToString());
                proMasterItem.bv = Convert.ToDouble(sdr["bv"].ToString());
                proMasterItem.mrp = Convert.ToDouble(sdr["mrp"].ToString());
                proMasterItem.netprofit = Convert.ToDouble(sdr["netprofit"].ToString());
                proMasterItem.ImgPath = sdr["imgpath"].ToString();
                proMasterItem.total_Quantity = Convert.ToInt32(sdr["totalquantity"].ToString());
                categorylist.Add(proMasterItem);
            }
            sdr.Close();
            sdr.Dispose();
        }
        catch (Exception excep)
        {
            sdr.Close();
            sdr.Dispose();
        }
        return categorylist;
    }

    [WebMethod]
    public List<pendingdispatch1> getProductdetails(int mpoid)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch1> Requestlist = new List<pendingdispatch1>();
        try
        {
            if (mpoid <= 0)
            {
                st = "select mpoid,pname=(select pname from product_master where pid=pod.productid),categoryname=(select categoryname from category where categoryid=pod.categoryid),pod.dp,pod.mrp,totalamount,quantity,bv,shipcharge from product_order_details pod";
            }
            else
            {
                st = "select mpoid,pname=(select pname from product_master where pid=pod.productid),categoryname=(select categoryname from category where categoryid=pod.categoryid),pod.dp,pod.mrp,totalamount,quantity,bv,shipcharge from product_order_details pod where mpoid=" + mpoid + " ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch1 listv = new pendingdispatch1();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Companyname = sdr["categoryname"].ToString();
                listv.Categoryname = sdr["pname"].ToString();
                listv.Activeclass = string.Format("{0:f}", sdr["dp"]);
                listv.Active = string.Format("{0:f}", sdr["mrp"]);
                listv.Packname = string.Format("{0:f}", sdr["totalamount"]);
                listv.orderdate = sdr["quantity"].ToString();
                listv.changestatus = string.Format("{0:f}", sdr["bv"]);
                listv.Icon = string.Format("{0:f}", sdr["shipcharge"]);
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }

    [WebMethod]
    public List<pendingdispatch3> ViewPending(int mpoid)
    {

        sdr = null;
        string st = null;
        List<pendingdispatch3> Requestlist1 = new List<pendingdispatch3>();
        try
        {
            if (mpoid <= 0)
            {
                //  st = "select er.reqid,status=case when er.reqstatus=1 then 'Active' else 'Deactive' end,er.*,m.regno,m.loginid from epin_request er,member_master m where er.regno=m.regno order by er.reqid  ";
                st = "select status=case when po.productdispatch=1 then 'Confirm' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno  and po.productdispatch=0 order by po.orderno ";
            }
            else
            {
                // st = "select er.reqid,status=case when er.reqstatus=1 then 'Active' else 'Deactive' end,er.*,m.regno,m.loginid from epin_request er,member_master m where er.regno=m.regno and er.reqid='"+ reqid +"' order by er.reqid desc ";
                st = "select status=case when po.productdispatch=1 then 'Confirm' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.productdispatch=0 and po.mpoid=" + mpoid + " order by po.orderno  ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch3 listv = new pendingdispatch3();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["loginid"].ToString();
                listv.orderno = Convert.ToInt32(sdr["orderno"].ToString());
                listv.Packname = sdr["status"].ToString();
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.paymentmode = sdr["paymentmode"].ToString();
                listv.Paydate = Convert.ToDateTime(sdr["paymentdate"]).ToString("dd/MM/yyyy");
                listv.Bankname = sdr["bankname"].ToString();
                listv.Refno = sdr["refno"].ToString();
                Requestlist1.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist1;
    }


    [WebMethod]
    public List<Product_Master> BindAdminCart(Product_param proParam)
    {

        sdr = null;
        List<Product_Master> categorylist = new List<Product_Master>();
        if (proParam.pid == "0" || Convert.ToInt32(proParam.total_Quantity) <= 0)
        {
            return categorylist;
        }
        try
        {
            SqlParameter[] param = new SqlParameter[2];
            param[0] = new SqlParameter("@pid", SqlDbType.Int);
            param[0].Value = proParam.pid;
            param[1] = new SqlParameter("@Qty", SqlDbType.Int);
            param[1].Value = proParam.total_Quantity;
            sdr = objDUT.GetDataReaderSP(param, "Sp_CartProduct");
            while (sdr.Read())
            {
                Product_Master proMasterItem = new Product_Master();
                proMasterItem.pid = sdr["pid"].ToString();
                proMasterItem.pCode = sdr["pcode"].ToString();
                proMasterItem.pName = sdr["pname"].ToString();
                proMasterItem.pDesc = sdr["pdesc"].ToString();
                proMasterItem.dp = Convert.ToDouble(sdr["dp"].ToString());
                proMasterItem.bv = Convert.ToDouble(sdr["bv"].ToString());
                proMasterItem.mrp = Convert.ToDouble(sdr["mrp"].ToString());
                proMasterItem.netprofit = Convert.ToDouble(sdr["netprofit"].ToString());
                proMasterItem.ImgPath = sdr["imgpath"].ToString();
                proMasterItem.total_Quantity = Convert.ToInt32(proParam.total_Quantity);
                proMasterItem.totalAmount = Convert.ToDouble(sdr["Amount"].ToString());
                proMasterItem.pDesc = sdr["Pdesc"].ToString();

                categorylist.Add(proMasterItem);
            }
            sdr.Close();
            sdr.Dispose();
        }
        catch (Exception excep)
        {
            sdr.Close();
            sdr.Dispose();
        }
        return categorylist;
    }

    [WebMethod]
    public List<Product_Master> GetAutoProductList(AutoShipProduct_param autoparam)
    {
        sdr = null;
        string Query = null;
        List<Product_Master> productList = new List<Product_Master>();
        SqlParameter[] param = new SqlParameter[12];
        param[0] = new SqlParameter("@type", SqlDbType.VarChar, 100);
        param[0].Value = autoparam.type;
        param[1] = new SqlParameter("@pdesc", SqlDbType.VarChar, 100);
        param[1].Value = autoparam.pdesc;
        param[2] = new SqlParameter("@pcode", SqlDbType.VarChar, 100);
        param[2].Value = autoparam.pcode;
        param[3] = new SqlParameter("@cid", SqlDbType.VarChar, 100);
        param[3].Value = autoparam.cid;
        param[4] = new SqlParameter("@pid", SqlDbType.VarChar, 100);
        param[4].Value = autoparam.pid;
        param[5] = new SqlParameter("@pname", SqlDbType.VarChar, 100);
        param[5].Value = autoparam.pname;
        param[6] = new SqlParameter("@total_Quantity", SqlDbType.VarChar, 100);
        param[6].Value = autoparam.total_Quantity;
        param[7] = new SqlParameter("@mrp", SqlDbType.VarChar, 100);
        param[7].Value = autoparam.mrp;
        param[8] = new SqlParameter("@dp", SqlDbType.VarChar, 100);
        param[8].Value = autoparam.dp;
        param[9] = new SqlParameter("@imgpath", SqlDbType.VarChar, 100);
        param[9].Value = autoparam.imgpath;
        param[10] = new SqlParameter("@Catname", SqlDbType.VarChar, 100);
        param[10].Value = autoparam.Catname;
        param[11] = new SqlParameter("@totalCost", SqlDbType.VarChar, 100);
        param[11].Value = autoparam.totalCost;
        sdr = objDUT.GetDataReaderSP(param, "Sp_getAutoShipProduct");
        while (sdr.Read())
        {
            Product_Master productitem = new Product_Master();
            productitem.pid = sdr["pid"].ToString();
            productitem.pName = sdr["pname"].ToString();
            productitem.total_Quantity = Int32.Parse(sdr["total_Quantity"].ToString());
            productitem.mrp = Convert.ToDouble(sdr["mrp"].ToString());
            productitem.dp = Convert.ToDouble(sdr["dp"].ToString());
            productitem.ImgPath = sdr["ImgPath"].ToString();
            productitem.CategoryName = sdr["CatName"].ToString();
            productitem.totalAmount = Convert.ToDouble(sdr["totalCost"].ToString());
            productitem.PcatID = sdr["cid"].ToString();
            productitem.pCode = sdr["pcode"].ToString();
            productitem.pDesc = sdr["pdesc"].ToString();
            productList.Add(productitem);
        }
        return productList;
    }



    [WebMethod]
    public List<Product_Order> ProductOrder(ProductOrder_param orderparam)
    {
        string query = string.Empty;
        string Order_DateFrom = string.Empty;
        string Order_DateTo = string.Empty;
        if (orderparam.orderdate_F == "")
        {
            Order_DateTo = "";
            Order_DateTo = "";
        }
        else
        {
            string[] date = DateFormat(orderparam.orderdate_F);
            Order_DateFrom = date[0];
            Order_DateTo = date[1];
        }
        List<Product_Order> productorderlist = new List<Product_Order>();
        try
        {


            SqlParameter[] param = new SqlParameter[15];
            param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 100);
            param[0].Value = "";
            param[1] = new SqlParameter("@username", SqlDbType.VarChar, 100);
            param[1].Value = orderparam.username;
            param[2] = new SqlParameter("@name", SqlDbType.VarChar, 100);
            param[2].Value = orderparam.name;
            param[3] = new SqlParameter("@orderdate_F", SqlDbType.VarChar, 100);
            param[3].Value = Order_DateFrom;
            param[4] = new SqlParameter("@orderdate_T", SqlDbType.VarChar, 100);
            param[4].Value = Order_DateTo;
            param[5] = new SqlParameter("@orderno", SqlDbType.VarChar, 100);
            param[5].Value = orderparam.orderno;
            param[6] = new SqlParameter("@paymentdate_F", SqlDbType.VarChar, 100);
            param[6].Value = Order_DateFrom;
            param[7] = new SqlParameter("@paymentdate_T", SqlDbType.VarChar, 100);
            param[7].Value = orderparam.paymentdate_T;
            param[8] = new SqlParameter("@paymode", SqlDbType.VarChar, 100);
            param[8].Value = orderparam.paymode;
            param[9] = new SqlParameter("@totalamount_S", SqlDbType.VarChar, 100);
            param[9].Value = orderparam.totalamount_S;
            param[10] = new SqlParameter("@totalamount_E", SqlDbType.VarChar, 100);
            param[10].Value = orderparam.totalamount_E;
            param[11] = new SqlParameter("@paymentstatus", SqlDbType.VarChar, 100);
            param[11].Value = orderparam.paymentstatus;
            param[12] = new SqlParameter("@ordertype", SqlDbType.VarChar, 100);
            param[12].Value = orderparam.ordertype;
            param[13] = new SqlParameter("@orderstatus", SqlDbType.VarChar, 100);
            param[13].Value = orderparam.orderstatus;
            param[14] = new SqlParameter("@invoiceno", SqlDbType.VarChar, 100);
            param[14].Value = orderparam.invno;

            sdr = objDUT.GetDataReaderSP(param, "Sp_AllOrderList");
            while (sdr.Read())
            {
                Product_Order productor = new Product_Order();
                productor.UserName = sdr["UserName"].ToString();
                //    productor.Name = sdr["Name"].ToString();
                productor.OrderNo = sdr["orderno"].ToString();
                productor.OrderDate = Convert.ToDateTime(sdr["orderdate"].ToString()).ToString("dd/MM/yyyy");
                productor.paymentdate = Convert.ToDateTime(sdr["paymentDate"].ToString()).ToString("dd/MM/yyyy");
                productor.paymentmode = sdr["paymentMode"].ToString();
                productor.totamt = string.Format("{0:f}", Convert.ToDouble(sdr["TotalAmount"].ToString()));
                productor.paymentStatus = sdr["PaymentStatus"].ToString();
                productor.activeclass = sdr["ActiveClass"].ToString();
                productor.productType = sdr["ProductType"].ToString();
                productor.orderstatus = sdr["OrderStatus"].ToString();
                productor.orderactiveclass = sdr["OrdreActiveClass"].ToString();
                productor.invNo = sdr["InvoiceNo"].ToString();

                productorderlist.Add(productor);
            }


        }
        catch (Exception excep)
        {

        }

        return productorderlist;

    }

    [WebMethod]
    public List<Product_Master> GetRepurchaseProductList(AutoShipProduct_param autoparam)
    {
        sdr = null;
        string Query = null;
        List<Product_Master> productList = new List<Product_Master>();
        SqlParameter[] param = new SqlParameter[12];
        param[0] = new SqlParameter("@type", SqlDbType.VarChar, 100);
        param[0].Value = autoparam.type;
        param[1] = new SqlParameter("@pdesc", SqlDbType.VarChar, 100);
        param[1].Value = autoparam.pdesc;
        param[2] = new SqlParameter("@pcode", SqlDbType.VarChar, 100);
        param[2].Value = autoparam.pcode;
        param[3] = new SqlParameter("@cid", SqlDbType.VarChar, 100);
        param[3].Value = autoparam.cid;
        param[4] = new SqlParameter("@pid", SqlDbType.VarChar, 100);
        param[4].Value = autoparam.pid;
        param[5] = new SqlParameter("@pname", SqlDbType.VarChar, 100);
        param[5].Value = autoparam.pname;
        param[6] = new SqlParameter("@total_Quantity", SqlDbType.VarChar, 100);
        param[6].Value = autoparam.total_Quantity;
        param[7] = new SqlParameter("@mrp", SqlDbType.VarChar, 100);
        param[7].Value = autoparam.mrp;
        param[8] = new SqlParameter("@dp", SqlDbType.VarChar, 100);
        param[8].Value = autoparam.dp;
        param[9] = new SqlParameter("@imgpath", SqlDbType.VarChar, 100);
        param[9].Value = autoparam.imgpath;
        param[10] = new SqlParameter("@Catname", SqlDbType.VarChar, 100);
        param[10].Value = autoparam.Catname;
        param[11] = new SqlParameter("@totalCost", SqlDbType.VarChar, 100);
        param[11].Value = autoparam.totalCost;
        sdr = objDUT.GetDataReaderSP(param, "Sp_getRepurchaseProduct");
        while (sdr.Read())
        {
            Product_Master productitem = new Product_Master();
            productitem.pid = sdr["pid"].ToString();
            productitem.pName = sdr["pname"].ToString();
            productitem.total_Quantity = Int32.Parse(sdr["total_Quantity"].ToString());
            productitem.mrp = Convert.ToDouble(sdr["mrp"].ToString());
            productitem.dp = Convert.ToDouble(sdr["dp"].ToString());
            productitem.ImgPath = sdr["ImgPath"].ToString();
            productitem.CategoryName = sdr["CatName"].ToString();
            productitem.totalAmount = Convert.ToDouble(sdr["totalCost"].ToString());
            productitem.PcatID = sdr["cid"].ToString();
            productitem.pCode = sdr["pcode"].ToString();
            productitem.pDesc = sdr["pdesc"].ToString();
            productList.Add(productitem);
        }
        return productList;
    }

    [WebMethod]
    public List<Product_Master> GetBestSellerProduct(string top)
    {
        sdr = null;
        string Query = null;
        List<Product_Master> productList = new List<Product_Master>();
        sdr = objDUT.GetDataReaderSP("sp_bsellerpro");
        while (sdr.Read())
        {
            Product_Master productitem = new Product_Master();
            productitem.pid = sdr["pid"].ToString();
            productitem.pName = sdr["pname"].ToString();
            productitem.ImgPath = sdr["ImgPath"].ToString();
            productitem.pCode = sdr["pcode"].ToString();
            productitem.pDesc = sdr["pdesc"].ToString();
            productList.Add(productitem);
        }
        return productList;
    }

    [WebMethod]
    public string CheckPancard(string username)
    {
        string status = "false";
        try
        {
            if (username != "")
            {
                string query = "Select  mempan from Member_master where mempan='" + username + "'";
                string loginid = Convert.ToString(objDUT.GetScalar(query));
                if (loginid.Length > 0)
                {
                    status = "true";
                }
                else
                {
                    status = "false";
                }
            }
            else
            {
                status = "true";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    [WebMethod]
    public List<ActionRequestlist> getActivationRequestlist(int reqid)
    {
        sdr = null;
        string st = null;
        List<ActionRequestlist> Requestlist = new List<ActionRequestlist>();
        try
        {
            if (reqid <= 0)
            {
                //  st = "select er.reqid,status=case when er.reqstatus=1 then 'Active' else 'Deactive' end,er.*,m.regno,m.loginid from epin_request er,member_master m where er.regno=m.regno order by er.reqid  ";
                st = "select k.kitcode,er.reqid,status=case when er.reqstatus=1 then 'Active' else 'Pending' end,er.*,m.regno,m.loginid from epin_request er,member_master m,kit_master k where er.regno=m.regno and er.kid=k.kid and er.reqstatus=0 and er.requesttype=1 and m.regno>3 order by er.reqid ";
            }
            else
            {
                // st = "select er.reqid,status=case when er.reqstatus=1 then 'Active' else 'Deactive' end,er.*,m.regno,m.loginid from epin_request er,member_master m where er.regno=m.regno and er.reqid='"+ reqid +"' order by er.reqid desc ";
                st = "select k.kitcode,er.reqid,status=case when er.reqstatus=1 then 'Active' else 'Pending' end,er.*,m.regno,m.loginid from epin_request er,member_master m,kit_master k where er.regno=m.regno and er.kid=k.kid and er.reqstatus=0 and er.requesttype=1 and m.regno>3 and  er.reqid=" + reqid + " order by er.reqid ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ActionRequestlist listv = new ActionRequestlist();
                listv.Username = sdr["loginid"].ToString();
                listv.Reqno = Convert.ToInt32(sdr["reqid"].ToString());
                listv.Reqdate = sdr["reqdate"].ToString();
                listv.Package = Convert.ToInt32(sdr["kid"].ToString());
                listv.Packname = sdr["kitcode"].ToString();
                listv.MOP = sdr["paymode"].ToString();
                listv.RefNo = sdr["refno"].ToString();
                listv.BankName = sdr["bankname"].ToString();
                listv.Amount = sdr["amount"].ToString();
                listv.Active = sdr["status"].ToString();
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }

    [WebMethod]
    public List<Activatondetails> getActivationDetils(string Loginid)
    {
        sdr = null;
        string st = null;
        List<Activatondetails> Requestlist = new List<Activatondetails>();
        try
        {
            st = "select mp.order_no,sponsorname=mms.loginid,m.loginid,memstatus=case when m.confpayno=1 then  'Active' else 'Inactive' end,  doc=convert(NVARCHAR, m.doc, 103),epin.bankname,epin.refno,epin.paymode,Rdate=convert(NVARCHAR, rt.Rdate, 103),k.kitcode,kitprice =cast(k.kitprice as decimal(10,2)),k.kitPv,k.kitbv,k.kitdesc,k.kitproducts,rt.paymentmode,rt.* from member_master m,member_master mms, kit_master k, recharge_transaction rt, epin_request epin,member_product mp where k.kid=rt.Rkid and m.regno=rt.regno and rt.regno=epin.regno and isnull(epin.requesttype,0)=1 and rt.Rkid>1 and m.introregno=mms.regno and mp.regno=m.regno and m.loginid='" + Loginid + "'";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Activatondetails listv = new Activatondetails();
                listv.regno = Convert.ToInt32(sdr["regno"].ToString());
                listv.Loginid = sdr["loginid"].ToString();
                // listv.fullName = sdr["name"].ToString();
                listv.sponsername = sdr["sponsorname"].ToString();
                listv.Active = sdr["memstatus"].ToString();
                // listv.address = sdr["address"].ToString();
                // listv.oCountry = sdr["countryname"].ToString();
                // listv.oState = sdr["oState"].ToString();
                // listv.oCity = sdr["oCity"].ToString();

                listv.invoiceno = Convert.ToInt32(sdr["order_no"].ToString());
                //  listv.kID = Convert.ToInt32(sdr["rkid"].ToString());
                listv.kitcode = sdr["kitcode"].ToString();
                listv.kitPrice = sdr["kitprice"].ToString();
                listv.kitproduct = sdr["kitproducts"].ToString();
                listv.kitPV = sdr["kitpv"].ToString();
                listv.DOA = sdr["doc"].ToString();
                listv.kitDesc = sdr["kitdesc"].ToString();

                listv.MOP = sdr["paymode"].ToString();
                listv.Reqdate = sdr["Rdate"].ToString();
                listv.RefNo = sdr["refno"].ToString();
                listv.BankName = sdr["bankname"].ToString();
                // listv.Active = sdr["status"].ToString();

                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }

    [WebMethod]
    public List<DisandDeliveryDetails> getdispatanddeliverydetails(string Loginid)
    {
        sdr = null;
        string st = null;
        List<DisandDeliveryDetails> DisDeliverylist = new List<DisandDeliveryDetails>();
        try
        {
            //st = "select mp.order_no,sponsorname=mms.loginid,m.loginid,memstatus=case when m.confpayno=1 then  'Active' else 'Inactive' end,  doc=convert(NVARCHAR, m.doc, 103),epin.bankname,epin.refno,epin.paymode,Rdate=convert(NVARCHAR, rt.Rdate, 103),k.kitcode,kitprice =cast(k.kitprice as decimal(10,2)),k.kitPv,k.kitbv,k.kitdesc,k.kitproducts,rt.paymentmode,rt.* from member_master m,member_master mms, kit_master k, recharge_transaction rt, epin_request epin,member_product mp where k.kid=rt.Rkid and m.regno=rt.regno and rt.regno=epin.regno and isnull(epin.requesttype,0)=1 and rt.Rkid>1 and m.introregno=mms.regno and mp.regno=m.regno and m.loginid='" + Loginid + "'";
            if (Loginid != "0")
            {
                st = "select m.loginid, m.regno,mp.mpid,Reciedby=isnull(mp.received_by,'N/A'),InvoiceNo=case when mp.dispatch_status=0 then 'Pending' else mp.order_no end  ,order_date=isnull(convert(varchar,mp.order_date,103),'N/A'),dispatchdate=isnull(convert(varchar,mp.dispatch_date,103),'N/A'),dliverdate=isnull(convert(varchar,mp.delivery_date,103),'N/A'),deliverystatus=isnull(case when mp.delivery_status=1 then 'Deliver' when mp.delivery_status=2 then 'Return' else 'N/A' end,'N/A'),deliveryremark=isnull(mp.delivery_remark,'N/A'),distachmode=isnull(mp.dispatch_mode,'N/A'),dispatch_status=isnull(case when mp.dispatch_status=1 then 'Confirm'  else 'Pending' end,'N/A'),carier=isnull(mp.courier_name,'N/A'),carierAWB=isnull(mp.AWB_Courier_no,'N/A'),dispatchremark=isnull(mp.dispatch_remark,'N/A') from member_product mp, kit_master k,member_master m where m.regno=mp.regno and  k.kid=mp.kid and isnull(mp.dispatch_status,0)<>2 and m.loginid='" + Loginid + "' order by  mp.mpid desc";
            }
            else
            {
                st = "select m.loginid, m.regno, mp.mpid,Reciedby=isnull(mp.received_by,'N/A'),InvoiceNo=case when mp.dispatch_status=0 then 'Pending' else mp.order_no end  ,order_date=isnull(convert(varchar,mp.order_date,103),'N/A'),dispatchdate=isnull(convert(varchar,mp.dispatch_date,103),'N/A'),dliverdate=isnull(convert(varchar,mp.delivery_date,103),'N/A'),deliverystatus=isnull(case when mp.delivery_status=1 then 'Deliver' when mp.delivery_status=2 then 'Return' else 'N/A' end,'N/A'),deliveryremark=isnull(mp.delivery_remark,'N/A'),distachmode=isnull(mp.dispatch_mode,'N/A'),dispatch_status=isnull(case when mp.dispatch_status=1 then 'Confirm'  else 'Pending' end,'N/A'),carier=isnull(mp.courier_name,'N/A'),carierAWB=isnull(mp.AWB_Courier_no,'N/A'),dispatchremark=isnull(mp.dispatch_remark,'N/A') from member_product mp, kit_master k where  k.kid=mp.kid and isnull(mp.dispatch_status,0)<>2  order by  mp.mpid desc";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                DisandDeliveryDetails DDdatas = new DisandDeliveryDetails();
                DDdatas.regno = Convert.ToInt32(sdr["regno"].ToString());
                DDdatas.Loginid = sdr["loginid"].ToString();
                DDdatas.invoiceno = sdr["InvoiceNo"].ToString();
                DDdatas.CarierName = sdr["carier"].ToString();

                DDdatas.DispatchedStatus = sdr["dispatch_status"].ToString();
                DDdatas.DeliveryStatus = sdr["deliverystatus"].ToString();
                DDdatas.CarierMode = sdr["distachmode"].ToString();
                DDdatas.DeliveryRemark = sdr["deliveryremark"].ToString();
                DDdatas.DispatchedRemark = sdr["dispatchremark"].ToString();
                DDdatas.Dispatchdate = sdr["dispatchdate"].ToString();
                DDdatas.Deliverydate = sdr["dliverdate"].ToString();
                DDdatas.Recievedby = sdr["Reciedby"].ToString();
                DDdatas.MPID = Convert.ToInt32(sdr["mpid"].ToString());
                DDdatas.CarierAWB = sdr["carierAWB"].ToString();

                // listv.Active = sdr["status"].ToString();

                DisDeliverylist.Add(DDdatas);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return DisDeliverylist;
    }


    [WebMethod]
    public List<DisandDeliveryDetails> getdispatanddeliverydetails1(string Loginid, string Disdate_from, string Disdate_to, string type)
    {
        sdr = null;
        string st = null;
        List<DisandDeliveryDetails> DisDeliverylist = new List<DisandDeliveryDetails>();
        try
        {
            //st = "select mp.order_no,sponsorname=mms.loginid,m.loginid,memstatus=case when m.confpayno=1 then  'Active' else 'Inactive' end,  doc=convert(NVARCHAR, m.doc, 103),epin.bankname,epin.refno,epin.paymode,Rdate=convert(NVARCHAR, rt.Rdate, 103),k.kitcode,kitprice =cast(k.kitprice as decimal(10,2)),k.kitPv,k.kitbv,k.kitdesc,k.kitproducts,rt.paymentmode,rt.* from member_master m,member_master mms, kit_master k, recharge_transaction rt, epin_request epin,member_product mp where k.kid=rt.Rkid and m.regno=rt.regno and rt.regno=epin.regno and isnull(epin.requesttype,0)=1 and rt.Rkid>1 and m.introregno=mms.regno and mp.regno=m.regno and m.loginid='" + Loginid + "'";
            if (Loginid != "0")
            {
                st = "select m.loginid, m.regno,mp.mpid,Reciedby=isnull(mp.received_by,'N/A'),InvoiceNo=case when mp.dispatch_status=0 then 'Pending' else mp.order_no end  ,order_date=isnull(convert(varchar,mp.order_date,103),'N/A'),dispatchdate=isnull(convert(varchar,mp.dispatch_date,103),'N/A'),dliverdate=isnull(convert(varchar,mp.delivery_date,103),'N/A'),deliverystatus=isnull(case when mp.delivery_status=1 then 'Deliver' when mp.delivery_status=2 then 'Return' else 'N/A' end,'N/A'),deliveryremark=isnull(mp.delivery_remark,'N/A'),distachmode=isnull(mp.dispatch_mode,'N/A'),dispatch_status=isnull(case when mp.dispatch_status=1 then 'Confirm'  else 'Pending' end,'N/A'),carier=isnull(mp.courier_name,'N/A'),carierAWB=isnull(mp.AWB_Courier_no,'N/A'),dispatchremark=isnull(mp.dispatch_remark,'N/A') from member_product mp, kit_master k,member_master m where m.regno=mp.regno and  k.kid=mp.kid and isnull(mp.dispatch_status,0)<>2 and m.loginid='" + Loginid + "' order by  mp.mpid desc";
            }
            else
            {
                st = "select m.loginid, m.regno, mp.mpid,Reciedby=isnull(mp.received_by,'N/A'),InvoiceNo=case when mp.dispatch_status=0 then 'Pending' else mp.order_no end  ,order_date=isnull(convert(varchar,mp.order_date,103),'N/A'),dispatchdate=isnull(convert(varchar,mp.dispatch_date,103),'N/A'),dliverdate=isnull(convert(varchar,mp.delivery_date,103),'N/A'),deliverystatus=isnull(case when mp.delivery_status=1 then 'Deliver' when mp.delivery_status=2 then 'Return' else 'N/A' end,'N/A'),deliveryremark=isnull(mp.delivery_remark,'N/A'),distachmode=isnull(mp.dispatch_mode,'N/A'),dispatch_status=isnull(case when mp.dispatch_status=1 then 'Confirm'  else 'Pending' end,'N/A'),carier=isnull(mp.courier_name,'N/A'),carierAWB=isnull(mp.AWB_Courier_no,'N/A'),dispatchremark=isnull(mp.dispatch_remark,'N/A') from member_product mp, kit_master k ,member_master m where m.regno=mp.regno and k.kid=mp.kid and isnull(mp.dispatch_status,0)<>2  order by  mp.mpid desc";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                DisandDeliveryDetails DDdatas = new DisandDeliveryDetails();
                DDdatas.regno = Convert.ToInt32(sdr["regno"].ToString());
                DDdatas.Loginid = sdr["loginid"].ToString();
                DDdatas.invoiceno = sdr["InvoiceNo"].ToString();
                DDdatas.CarierName = sdr["carier"].ToString();
                DDdatas.Orderdate = sdr["order_date"].ToString();
                DDdatas.DispatchedStatus = sdr["dispatch_status"].ToString();
                DDdatas.DeliveryStatus = sdr["deliverystatus"].ToString();
                DDdatas.CarierMode = sdr["distachmode"].ToString();
                DDdatas.DeliveryRemark = sdr["deliveryremark"].ToString();
                DDdatas.DispatchedRemark = sdr["dispatchremark"].ToString();
                DDdatas.Dispatchdate = sdr["dispatchdate"].ToString();
                DDdatas.Deliverydate = sdr["dliverdate"].ToString();
                DDdatas.Recievedby = sdr["Reciedby"].ToString();
                DDdatas.MPID = Convert.ToInt32(sdr["mpid"].ToString());
                DDdatas.CarierAWB = sdr["carierAWB"].ToString();

                // listv.Active = sdr["status"].ToString();

                DisDeliverylist.Add(DDdatas);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return DisDeliverylist;
    }

    [WebMethod]
    public List<PayoutDeatils> getPayoutIncomePayidWise(string payid)
    {
        sdr = null;

        string st = null;
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();


        if (payid != "")
        {
            st = @"select (select  DesigName+'( '+ cast(slab as varchar(10))+'% )' as DesigName from slabrates where levels=mp.desigid) as designation, p.dabpointvalue,p.dbpointvalue,mp.directorPoints, mp.regno,mp.payid,mm.loginid+' / '+mm.MemCode as loginid ,fullname=(mm.fname+' '+isnull(mm.lname,'')),CAST( MP.PPV AS VARCHAR(20))+'/'+ CAST( MP.PBV AS VARCHAR(20)) AS 'PS',
CAST( (MP.gpv+mp.PPV)  AS VARCHAR(20))+'/'+ CAST((MP.pbv+mp.gbv) AS   VARCHAR(20)) AS 'TGS',
CAST((MP.ppv+MP.PVPGS) AS VARCHAR(20))+'/'+ CAST((MP.pbv+MP.PGS) AS VARCHAR(20)) AS 'PGS' , mp.retailBonus,firstOrderBonus,leadershipincome,directorACHpv,directorACHbonus,DIRECTORBONUS,TRAVELBONUS,LevelIncome=isnull(mp.LevelIncome,0) ,leveldesig=(case when mp.qualifieddirectorle=0 then '' else (select DesigName from slabrates where levels=mp.qualifieddirectorle) end),totalincome=(isnull(mp.totalincome,0) )  
,mp.travelBonus,mp.YEPbonus,mp.carFund,mp.houseFund,mp.chairmanGlobalFund , p.carfundRate ,p.Yepbrate   ,p.travelbonusRate    ,p.housefundRate   ,mp.ChairManBonus   ,mp.chairmanGFlevel,mp.chairmanGFPoint,mp.qualifiedDLeg, case when  mp.qualifieddirect=1 then  'Y' else 'N' end  as directorstatus

from MEMBER_PAYOUT mp,member_master mm , payout p  where mp.payid=p.payID and  mp.regno=mm.regno and mp.payid='" + payid + "' and isnull(mp.totalincome,0)>0 order by mp.regno ";

        }
        DataTable dt = objDUT.GetDataTable(st);
        foreach (DataRow row in dt.Rows)
        {
            PayoutDeatils Payout = new PayoutDeatils();
            Payout.regno = Convert.ToInt32(row["regno"].ToString());
            Payout.Loginid = row["loginid"].ToString();
            Payout.payid = objDUT.GetScalar("select (cast(payid as varchar)+'->'+cast(convert(date,paydate,103) as varchar))  from payout where payid=" + payid + "").ToString(); //row["payid"].ToString();

            //Payout.payid = Convert.ToString(objDUT.GetScalar("select ((cast(payid as varchar)+'->'+cast(paydate as varchar)) as paydate from payout where payid=" + payid + "").ToString()); //row["payid"].ToString();
            Payout.fullName = row["fullname"].ToString();
            Payout.llpv = string.Format("{0:f}", row["PS"]);
            Payout.lpv = string.Format("{0:f}", row["TGS"]);
            Payout.PVIncome = string.Format("{0:f}", row["PGS"]);
            Payout.netpayble = row["leveldesig"].ToString();
            Payout.singleLegIncome = string.Format("{0:f}", row["firstOrderBonus"]); // firstOrderBonus
            Payout.singlelegDed = string.Format("{0:f}", row["directorACHbonus"]);//directorACHpv
            Payout.paidpv = string.Format("{0:f}", row["DIRECTORBONUS"]);
            Payout.DirectIncome = string.Format("{0:f}", row["LevelIncome"]);
            Payout.rpv = string.Format("{0:f}", row["leadershipincome"]);
            Payout.totalincome = string.Format("{0:f}", row["totalincome"]);
            Payout.confrside = string.Format("{0:f}", row["dabpointvalue"]);//d a b point value
            Payout.conflside = string.Format("{0:f}", row["dbpointvalue"]);
            Payout.CFlpv = string.Format("{0:f}", row["directorPoints"]);
            Payout.Mobile = row["designation"].ToString();

            //Payout.travelBonus = string.Format("{0:f}", row["travelBonus"]);
            //Payout.YEPbonus = string.Format("{0:f}", row["YEPbonus"]);
            Payout.carFund = string.Format("{0:f}", row["carFund"]);
            Payout.houseFund = string.Format("{0:f}", row["houseFund"]);
            //Payout.chairmanGlobalFund = string.Format("{0:f}", row["chairmanGlobalFund"]);
            Payout.carfundRate = string.Format("{0:f}", row["carfundRate"]);
            //Payout.Yepbrate = string.Format("{0:f}", row["Yepbrate"]);
            //Payout.travelbonusRate = string.Format("{0:f}", row["travelbonusRate"]);
            Payout.housefundRate = string.Format("{0:f}", row["housefundRate"]);
            //Payout.chairmanGFRate = string.Format("{0:f}", row["ChairManBonus"]);
            //Payout.chairmanGFlevel = string.Format("{0:f}", row["chairmanGFlevel"]);
            //Payout.chairmanGFPoint = string.Format("{0:f}", row["chairmanGFPoint"]);
            Payout.qualifiedDLeg = row["qualifiedDLeg"].ToString();
            Payout.qualifiedSTATUS = row["directorstatus"].ToString();

            PayoutList.Add(Payout);
        }
        //dt.Dispose();
        //}
        //catch (Exception ex)
        //{
        //    LogException.WriteToLog(ex);
        //}
        //finally
        //{

        //}
        return PayoutList;
    }



    [WebMethod]
    public List<PayoutDeatils> getPayoutIncomeMemberWise(string Loginid)
    {
        sdr = null;
        int p = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0)  from payout").ToString());
        p++;

        string st = null;
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();
        //try
        //{
        if (Loginid != "")
        {
            st = "select mp.regno,mp.payid,mm.loginid,fullname=(mm.fname+' '+isnull(mm.lname,'')),llpv=isnull(mp.lpv,0),rpv=isnull(mp.rpv,0),conflside=isnull(mp.conflside,0),confrside=isnull(mp.confrside,0),paidpv=isnull(mp.paidpv,0),pvincome=isnull(mp.PVIncome,0),levelIncome=isnull(mp.LevelIncome,0),singleLegIncome=isnull(mp.singleLegIncome,0),totalincome=(isnull(mp.totalincome,0)-isnull(mp.singleLegdeduction,0)),singleLegdeduction=isnull(mp.singleLegdeduction,0) from MEMBER_PAYOUT mp,member_master mm where mp.regno=mm.regno and mm.loginid='" + Loginid + "' and mp.payid<" + p + " order by mp.payid desc";
        }
        DataTable dt = objDUT.GetDataTable(st);
        foreach (DataRow row in dt.Rows)
        {
            PayoutDeatils Payout = new PayoutDeatils();
            Payout.regno = Convert.ToInt32(row["regno"].ToString());
            Payout.Loginid = row["loginid"].ToString();


            Payout.payid = objDUT.GetScalar("select (cast(payid as varchar)+'->'+cast(convert(date,paydate,103) as varchar))  from payout where payid=" + row["payid"] + "").ToString(); //row["payid"].ToString();


            Payout.fullName = row["fullname"].ToString();

            Payout.llpv = string.Format("{0:f}", row["llpv"]);
            Payout.rpv = string.Format("{0:f}", row["rpv"]);
            Payout.conflside = row["conflside"].ToString();
            Payout.confrside = row["confrside"].ToString();
            Payout.paidpv = row["paidpv"].ToString();
            double cflpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(lpv),0)-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + row["payid"] + " and regno=" + row["regno"]).ToString());
            double cfrpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(rpv),0)-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + row["payid"] + " and regno=" + row["regno"]).ToString());
            Payout.CFlpv = string.Format("{0:f}", cflpv);
            Payout.CFRpv = string.Format("{0:f}", cfrpv);
            Payout.PVIncome = string.Format("{0:f}", row["PVIncome"]);
            Payout.DirectIncome = string.Format("{0:f}", row["levelIncome"]);
            Payout.singleLegIncome = string.Format("{0:f}", row["singleLegIncome"]);
            Payout.singlelegDed = string.Format("{0:f}", row["singleLegdeduction"]);
            Payout.totalincome = string.Format("{0:f}", row["totalincome"]);
            PayoutList.Add(Payout);
        }
        //dt.Dispose();
        //}
        //catch (Exception ex)
        //{
        //    LogException.WriteToLog(ex);
        //}
        //finally
        //{

        //}
        return PayoutList;
    }
    [WebMethod]
    public List<Payout> GetPayout()
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select payid,pay=(cast(payid as varchar)+'->'+convert(varchar(10),payDate,103)) from payout order by payid desc";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["pay"].ToString();
                Payout.payid = Convert.ToInt32(sdr["payid"].ToString());
                PayoutList.Add(Payout);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return PayoutList;
    }


    [WebMethod]
    public List<IncomeDeatails> GetMember_Income(string username)
    {

        string regno = string.Empty;
        List<IncomeDeatails> Income_details = new List<IncomeDeatails>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = username;
        sdr = objDUT.GetDataReaderSP(param, "sp_getBallance");
        IncomeDeatails Incomedetails = new IncomeDeatails();
        while (sdr.Read())
        {
            Incomedetails.regno = Convert.ToInt32(sdr["regno"].ToString());
            Incomedetails.BI = string.Format("{0:f}", sdr["BI"]);
            Incomedetails.SLI = string.Format("{0:f}", sdr["sli"]);
            Incomedetails.LI = string.Format("{0:f}", sdr["LI"]);
            Incomedetails.Reward = string.Format("{0:f}", sdr["Reward"]);
            Incomedetails.DEPOSIT = string.Format("{0:f}", sdr["dep"]);
            Incomedetails.TotalIn = string.Format("{0:f}", sdr["TotalIN"]);

            Incomedetails.Deduct = string.Format("{0:f}", sdr["Deduct"]);
            Incomedetails.IR = string.Format("{0:f}", sdr["IR"]);
            Incomedetails.TDS = string.Format("{0:f}", sdr["tds"]);
            Incomedetails.HC = string.Format("{0:f}", sdr["hc"]);
            Incomedetails.SLD = string.Format("{0:f}", sdr["sld"]);
            Incomedetails.TotalOut = string.Format("{0:f}", sdr["TotalOut"]);

            Incomedetails.MI = string.Format("{0:f}", sdr["MI"]);
            Incomedetails.LSLI = string.Format("{0:f}", sdr["lsli"]);
            Incomedetails.TDSLock = string.Format("{0:f}", sdr["TdsLock"]);
            Incomedetails.LHC = string.Format("{0:f}", sdr["lhc"]);
            Incomedetails.LockAmt = string.Format("{0:f}", sdr["LockAmt"]);

            Incomedetails.TOtalAvoil = string.Format("{0:f}", sdr["TotalAvail"]);
            Incomedetails.totalledzerBal = string.Format("{0:f}", sdr["TotalLedAccount"]);
            Income_details.Add(Incomedetails);
        }

        return Income_details;
    }
    [WebMethod]
    public List<IncomeDeatails> MSI_Income()
    {
        List<IncomeDeatails> Income_details = new List<IncomeDeatails>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = "";
        sdr = objDUT.GetDataReaderSP(param, "sp_misEwallet");
        IncomeDeatails Incomedetails = new IncomeDeatails();
        while (sdr.Read())
        {
            Incomedetails.regno = Convert.ToInt32(sdr["regno"].ToString());
            Incomedetails.BI = string.Format("{0:f}", sdr["BI"]);
            Incomedetails.SLI = string.Format("{0:f}", sdr["sli"]);
            Incomedetails.LI = string.Format("{0:f}", sdr["LI"]);
            Incomedetails.Reward = string.Format("{0:f}", sdr["Reward"]);
            Incomedetails.DEPOSIT = string.Format("{0:f}", sdr["dep"]);
            Incomedetails.TotalIn = string.Format("{0:f}", sdr["TotalIN"]);

            Incomedetails.Deduct = string.Format("{0:f}", sdr["Deduct"]);
            Incomedetails.TDS = string.Format("{0:f}", sdr["tds"]);
            Incomedetails.HC = string.Format("{0:f}", sdr["hc"]);
            Incomedetails.SLD = string.Format("{0:f}", sdr["sld"]);
            Incomedetails.TotalOut = string.Format("{0:f}", sdr["TotalOut"]);

            Incomedetails.MI = string.Format("{0:f}", sdr["MI"]);
            Incomedetails.LSLI = string.Format("{0:f}", sdr["lsli"]);
            Incomedetails.TDSLock = string.Format("{0:f}", sdr["TdsLock"]);
            Incomedetails.LHC = string.Format("{0:f}", sdr["lhc"]);
            Incomedetails.LockAmt = string.Format("{0:f}", sdr["LockAmt"]);

            Incomedetails.TOtalAvoil = string.Format("{0:f}", sdr["TotalAvail"]);
            Incomedetails.totalledzerBal = string.Format("{0:f}", sdr["TotalLedAccount"]);
            Income_details.Add(Incomedetails);
        }

        return Income_details;
    }


    [WebMethod]
    public List<Income> Get_Income(string username, string income)
    {

        string regno = string.Empty;
        List<Income> Income_details = new List<Income>();
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = username;
        param[1] = new SqlParameter("@income", SqlDbType.VarChar, 50);
        param[1].Value = income;
        sdr = objDUT.GetDataReaderSP(param, "sp_getIncomedetails");

        while (sdr.Read())
        {
            Income Incomedetails = new Income();
            Incomedetails.Loginid = sdr["loginid"].ToString();
            Incomedetails.Name = sdr["name"].ToString();
            Incomedetails.payid = sdr["payid"].ToString();
            Incomedetails.Income1 = string.Format("{0:f}", Convert.ToDouble(sdr["Income"].ToString()));
            Incomedetails.Deduction = string.Format("{0:f}", Convert.ToDouble(sdr["Deduction"].ToString()));
            Incomedetails.Date = Convert.ToDateTime(sdr["transdate"].ToString()).ToString("dd/MM/yyyy");
            Incomedetails.Remark = sdr["remark"].ToString();

            Income_details.Add(Incomedetails);
        }
        return Income_details;
    }


    [WebMethod]
    public List<ManageDistrict> filtercountryState(int CID, int SID)
    {
        sdr = null;
        List<ManageDistrict> MemberSearchlist = new List<ManageDistrict>();
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@SID", SqlDbType.VarChar, 4);
        param[0].Value = SID;


        param[1] = new SqlParameter("@CID ", SqlDbType.VarChar, 4);
        param[1].Value = CID;
        sdr = objDUT.GetDataReaderSP(param, "Sp_country_StateFilter");
        while (sdr.Read())
        {
            ManageDistrict distsearch = new ManageDistrict();
            distsearch.CID = Convert.ToInt32(sdr["cid"]);
            distsearch.distID = Convert.ToInt32(sdr["distid"]);
            distsearch.SID = Convert.ToInt32(sdr["sid"]);

            distsearch.Statename = sdr["StateName"].ToString();

            distsearch.DistName = sdr["distname"].ToString();

            distsearch.Active = sdr["active"].ToString();
            int status = Convert.ToInt32(Convert.ToBoolean(sdr["Active"].ToString()));
            distsearch.Active = status == 1 ? "Acitve" : "Deactive";
            distsearch.Activeclass = status == 1 ? "success" : "warning";
            distsearch.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
            distsearch.statusText = status == 1 ? "Deactivate" : "Activate";
            MemberSearchlist.Add(distsearch);

        }
        sdr.Dispose();
        return MemberSearchlist;

    }

    [WebMethod]
    public List<ManageCity> filterdisState(int sid, int distid)
    {
        sdr = null;
        List<ManageCity> MemberSearchlist = new List<ManageCity>();
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@SID", SqlDbType.VarChar, 4);
        param[0].Value = sid;


        param[1] = new SqlParameter("@distID", SqlDbType.VarChar, 4);
        param[1].Value = distid;
        sdr = objDUT.GetDataReaderSP(param, "Sp_State_distFilter");
        while (sdr.Read())
        {
            ManageCity distsearch = new ManageCity();
            distsearch.CID = Convert.ToInt32(sdr["cid"]);
            distsearch.distID = Convert.ToInt32(sdr["distid"]);
            distsearch.SID = Convert.ToInt32(sdr["sid"]);
            distsearch.DistName = sdr["distname"].ToString();
            distsearch.CTID = Convert.ToInt32(sdr["ctid"]);
            distsearch.cityName = sdr["cityname"].ToString();
            distsearch.DistName = sdr["distname"].ToString();
            distsearch.pincode = sdr["pincode"].ToString();
            distsearch.Active = sdr["active"].ToString();
            int status = Convert.ToInt32(Convert.ToBoolean(sdr["Active"].ToString()));
            distsearch.Active = status == 1 ? "Acitve" : "Deactive";
            distsearch.Activeclass = status == 1 ? "success" : "warning";
            distsearch.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
            distsearch.statusText = status == 1 ? "Deactivate" : "Activate";
            MemberSearchlist.Add(distsearch);

        }
        sdr.Dispose();
        return MemberSearchlist;

    }

    [WebMethod]
    public int InsertCity(City_Param proParam)
    {

        SqlParameter[] param = new SqlParameter[9];
        param[0] = new SqlParameter("@CID", SqlDbType.VarChar, 4);
        param[0].Value = "96";
        param[1] = new SqlParameter("@SID", SqlDbType.VarChar);
        param[1].Value = proParam.SID;
        param[2] = new SqlParameter("@distID", SqlDbType.VarChar);
        param[2].Value = proParam.distID;
        param[3] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[3].Value = proParam.Querytype;
        param[4] = new SqlParameter("@CTID", SqlDbType.BigInt, 8);
        param[4].Value = proParam.CTID;
        param[5] = new SqlParameter("@cityName ", SqlDbType.VarChar, 250);
        param[5].Value = proParam.cityName;
        param[6] = new SqlParameter("@intResult", SqlDbType.Int);
        param[6].Direction = ParameterDirection.Output;
        param[7] = new SqlParameter("@Active", SqlDbType.VarChar);
        param[7].Value = proParam.Active;
        param[8] = new SqlParameter("@pincode", SqlDbType.VarChar);
        param[8].Value = proParam.Pincode;
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageCity ");
        return res;
    }

    [WebMethod]
    public List<ManageCity> Getcitys(int CID)
    {

        List<ManageCity> CityList = new List<ManageCity>();
        try
        {
            if (CID <= 0)
            {
                sdr = objDUT.GetDataReader(@"select   s.cid,s.sid,d.distid,d.DistName,c.ctid,c.cityName,c.Active,Active=(case when D.Active=1 then 'Active'else 'De-Active' End) ,  c.Pincode  from state s ,DISTRICT d , CITY c where d.sid=s.sid and c.distid=d.distid ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select   s.cid,s.sid,d.distid,d.DistName,c.ctid,c.cityName,c.Active,Active=(case when D.Active=1 then 'Active'else 'De-Active' End) ,  c.Pincode  from state s ,DISTRICT d , CITY c where d.sid=s.sid and c.distid=d.distid and c.ctid='" + CID + "'");

            }


            while (sdr.Read())
            {
                ManageCity dist = new ManageCity();


                dist.CID = Convert.ToInt32(sdr["CID"].ToString());
                dist.SID = Convert.ToInt32(sdr["SID"].ToString());
                dist.distID = Convert.ToInt32(sdr["distID"].ToString());
                dist.CTID = Convert.ToInt32(sdr["CTID"].ToString());
                dist.DistName = sdr["DistName"].ToString();
                dist.cityName = sdr["cityName"].ToString();
                dist.pincode = sdr["Pincode"].ToString();
                int status = Convert.ToInt32(Convert.ToBoolean(sdr["Active"].ToString()));
                dist.Active = status == 1 ? "Acitve" : "Deactive";
                dist.Activeclass = status == 1 ? "success" : "warning";
                dist.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                dist.statusText = status == 1 ? "Deactivate" : "Activate";



                CityList.Add(dist);
            }
        }
        catch (Exception ex)
        {


        }
        return CityList;
    }

    [WebMethod]
    public int UpdateCity(City_Param proParam)
    {

        SqlParameter[] param = new SqlParameter[9];
        param[0] = new SqlParameter("@CID", SqlDbType.VarChar, 4);
        param[0].Value = "96";
        param[1] = new SqlParameter("@SID", SqlDbType.VarChar);
        param[1].Value = proParam.SID;
        param[2] = new SqlParameter("@distID", SqlDbType.VarChar);
        param[2].Value = proParam.distID;
        param[3] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[3].Value = proParam.Querytype;
        param[4] = new SqlParameter("@CTID", SqlDbType.BigInt, 8);
        param[4].Value = proParam.CTID;
        param[5] = new SqlParameter("@cityName ", SqlDbType.VarChar, 250);
        param[5].Value = proParam.cityName;
        param[6] = new SqlParameter("@intResult", SqlDbType.Int);
        param[6].Direction = ParameterDirection.Output;
        param[7] = new SqlParameter("@Active", SqlDbType.VarChar);
        param[7].Value = proParam.Active;
        param[8] = new SqlParameter("@pincode", SqlDbType.VarChar);
        param[8].Value = proParam.Pincode;
        int res = objDUT.ExecuteSqlSP(param, "sp_UpdateCity ");
        return res;
    }
    [WebMethod]
    public List<Questions> GetQuestionList(int QID)
    {
        sdr = null;
        string Query = null;
        List<Questions> questionlist = new List<Questions>();
        if (QID <= 0)
        {
            Query = "Select * from Security_Question Where Qactive=1";
        }
        else
        {
            Query = "select qid,question from Security_Question Where qid='" + QID + "' Qactive=1";
        }

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Questions QItem = new Questions();
            QItem.qid = Convert.ToInt32(sdr["qid"].ToString());
            QItem.question = sdr["question"].ToString();

            questionlist.Add(QItem);
        }
        return questionlist;
    }

    //------------------------New Update------------------------
    [WebMethod]
    public int Checkcatalogname(Catalog_param catalog)
    {
        int res = 1;
        try
        {
            res = Convert.ToInt32(objDUT.GetScalar("Select count(*) from catalog where catalogname='" + catalog.catalogname + "'  "));
        }
        catch (Exception excep)
        {
            res = 1;
        }
        return res;
    }
    [WebMethod]
    public List<Catalog> GetCatalogList(int catalogid)
    {
        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catalogid <= 0)
        {
            Query = "select catalogid, catalogname, catalogimage, 'Pactive'=(CASE WHEN Active =1 THEN 'Active' WHEN  Active =0 THEN 'Deactive' END),'Icon' = (CASE WHEN Active=1 THEN 'icon-remove' WHEN Active =0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN Active=1 THEN 'Deactivate' WHEN Active=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN Active=1 THEN 'success' WHEN Active=0 THEN 'warning' END),type=(case when vouchertype=1 then 'Physical' when vouchertype=2 then 'Card Base' when vouchertype=3 then 'Electronics' end)  from catalog order by catalogid desc";
        }
        else
        {
            Query = "select catalogid, catalogname, catalogimage, 'Pactive'=(CASE WHEN Active =1 THEN 'Active' WHEN  Active =0 THEN 'Deactive' END),'Icon' = (CASE WHEN Active=1 THEN 'icon-remove' WHEN Active =0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN Active=1 THEN 'Deactivate' WHEN Active=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN Active=1 THEN 'success' WHEN Active=0 THEN 'warning' END),type=(case when vouchertype=1 then 'Physical' when vouchertype=2 then 'Card Base' when vouchertype=3 then 'Electronics' end)  from catalog  where  catalogid='" + catalogid + "' order by catalogid desc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Convert.ToInt32(sdr["catalogid"].ToString());
            catalogitem.catalogname = sdr["catalogname"].ToString();
            catalogitem.catimage = sdr["catalogimage"].ToString();
            catalogitem.vtype = sdr["type"].ToString();
            catalogitem.catStatus = sdr["Pactive"].ToString();
            catalogitem.Activeclass = sdr["ActiveClass"].ToString();
            catalogitem.changestatus = sdr["ChangeStatus"].ToString();
            catalogitem.Icon = sdr["Icon"].ToString();
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }


    [WebMethod]
    public List<Catalog> GetCatalogList23(int catalogid)
    {
        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catalogid <= 0)
        {
            Query = "select c.categoryname, c.categoryid, imgurl=replace(imgurl,'~','..') from category c,categoryimage_master cm where c.categoryid=cm.cid and c.Active=1 and c.rewardcat=0 and c.paircategory=0 order by categoryid asc ";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Convert.ToInt32(sdr["categoryid"].ToString());
            catalogitem.catalogname = sdr["categoryname"].ToString();
            catalogitem.catimage = sdr["imgurl"].ToString() == "" ? "../categoryimage/no-image-available-picture-coming-450w-349150493.jpg" : sdr["imgurl"].ToString();
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }

    [WebMethod]
    public List<Catalog> GetProduct23(int catalogid)
    {
        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catalogid > 0)
        {
            Query = "select distinct pm.pid, pm.pname, pim.imgurl, c.categoryid, pm.MRP, PM.DP from category_product c,product_master pm,productimage_master pim where c.categoryid=" + catalogid + " and c.pid=pm.pid and pm.pid=pim.pid and pim.defaultimg=1 and pm.pactive=1 order by pm.mrp";
        }

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Convert.ToInt32(sdr["pid"].ToString());
            catalogitem.catalogname = sdr["pname"].ToString();
            catalogitem.catimage = sdr["imgurl"].ToString();
            catalogitem.catStatus = sdr["categoryid"].ToString();
            catalogitem.MRP = String.Format("{0:f}", sdr["MRP"]);
            catalogitem.DP =String.Format("{0:f}", sdr["DP"]);
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }



    [WebMethod(EnableSession = true)]
    public int ManageCatalog(Catalog_param proParam)
    {

        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@Cid", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(proParam.cid);
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;
        param[3] = new SqlParameter("@catalogname", SqlDbType.VarChar, 100);
        param[3].Value = proParam.catalogname;
        param[4] = new SqlParameter("@Active", SqlDbType.Bit);
        param[4].Value = Convert.ToBoolean(proParam.catStatus);
        param[5] = new SqlParameter("@Vouchertype", SqlDbType.Int);
        param[5].Value = Convert.ToInt32(proParam.selctedval);
        if (Session["imgurl1"] != null)
        {
            param[6] = new SqlParameter("@image", SqlDbType.VarChar, 100);
            param[6].Value = Session["imgurl1"].ToString();


            Session.Remove("imgurl1");
        }
        else
        {
            param[6] = new SqlParameter("@image", SqlDbType.VarChar, 100);
            param[6].Value = "";


        }

        int res = objDUT.ExecuteSqlSP(param, "sp_ManageCatalog");
        return res;
    }
    [WebMethod]
    public List<Catalog> GetCatalog(string catalogid)
    {

        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catalogid == "0")
        {
            Query = "  select catalogid,catalogname from catalog where Active=1 order by catalogname asc";
        }
        else
        {
            Query = "  select catalogid,catalogname from catalog where Active=1 and catalogid='" + catalogid + "' order by catalogname asc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Int32.Parse(sdr["catalogid"].ToString());
            catalogitem.catalogname = sdr["catalogname"].ToString();
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }

    [WebMethod]
    public List<Category> GetCategoryList(int categoryId)
    {
        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        if (categoryId <= 0)
        {
            Query = "Select VatApplicable,ShippingApply,cbrp=(me*cbrp)/100,lrp=(me*lrp)/100,monthly_bonus=(me*monthly_bonus)/100,shippingchargestype,shippingamt, c.vouchertype, c.categoryid, c.catalogid, ct.catalogname,c.categorycode ,c.Categoryname,descd=substring(c.Description,0,50)+'...',c.Description,Company_dis=(me*c.Company_dis)/100,c.discount,c.ME, c.Active,'Pactive' = (CASE WHEN c.Active =1 THEN 'Active' WHEN  c.Active =0 THEN 'Deactive' END),'Icon' = (CASE WHEN c.Active=1 THEN 'icon-remove' WHEN c.Active =0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN c.Active=1 THEN 'Deactivate' WHEN c.Active=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN c.Active=1 THEN 'success' WHEN c.Active=0 THEN 'warning' END) from category c,catalog ct where c.catalogid=ct.catalogid order by c.categoryid desc";
        }
        else
        {
            Query = "Select VatApplicable,ShippingApply,cbrp=(me*cbrp)/100,lrp=(me*lrp)/100,monthly_bonus=(me*monthly_bonus)/100,shippingchargestype,shippingamt, c.vouchertype, c.categoryid, c.catalogid, ct.catalogname,c.categorycode ,c.Categoryname,descd=substring(c.Description,0,50)+'...',c.Description,Company_dis=(me*c.Company_dis)/100,c.discount,c.ME, c.Active,'Pactive' = (CASE WHEN c.Active =1 THEN 'Active' WHEN  c.Active =0 THEN 'Deactive' END),'Icon' = (CASE WHEN c.Active=1 THEN 'icon-remove' WHEN c.Active =0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN c.Active=1 THEN 'Deactivate' WHEN c.Active=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN c.Active=1 THEN 'success' WHEN c.Active=0 THEN 'warning' END) from category c,catalog ct where c.catalogid=ct.catalogid and c.categoryid='" + categoryId + "' order by c.categoryid desc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {

            Category categoryItem = new Category();
            categoryItem.categoryid = Convert.ToInt32(sdr["categoryid"].ToString());
            categoryItem.catalogid = sdr["catalogid"].ToString();
            categoryItem.ComName = sdr["catalogname"].ToString();
            categoryItem.catcode = sdr["categorycode"].ToString();
            categoryItem.catname = sdr["Categoryname"].ToString();
            categoryItem.catdesc = sdr["descd"].ToString();
            categoryItem.catcomdiscount = Convert.ToDouble(sdr["Company_dis"].ToString());
            categoryItem.catdiscount = Convert.ToDouble(sdr["discount"].ToString());
            categoryItem.catme = Convert.ToDouble(sdr["ME"].ToString());
            categoryItem.catcbrp = Convert.ToDouble(sdr["cbrp"].ToString());
            categoryItem.catlrp = Convert.ToDouble(sdr["lrp"].ToString());
            categoryItem.catMB = Convert.ToDouble(sdr["monthly_bonus"].ToString());
            categoryItem.catVT = sdr["vouchertype"].ToString();
            categoryItem.catVA = Convert.ToInt32(sdr["VatApplicable"].ToString());
            categoryItem.catSA = sdr["ShippingApply"].ToString();
            categoryItem.catStatus = sdr["Pactive"].ToString();
            categoryItem.Activeclass = sdr["ActiveClass"].ToString();
            categoryItem.changestatus = sdr["ChangeStatus"].ToString();
            categoryItem.Icon = sdr["Icon"].ToString();
            categoryItem.shippchargtype = sdr["shippingchargestype"].ToString();
            categoryItem.shippingamt = string.Format("{0:f}", sdr["shippingamt"]);
            categoryItem.fulldescription = string.Format("{0:f}", sdr["Description"]);
            categorylist.Add(categoryItem);
        }
        return categorylist;
    }
    [WebMethod]
    public List<Category> GetCategorycatalogwise(Category_param catalog)
    {

        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        if (catalog.catalogid <= 0)
        {
            Query = "  select categoryid , categoryname from category where Active=1 order by categoryname asc";
        }
        else
        {
            Query = "  select categoryid , categoryname from category where Active=1 and catalogid='" + catalog.catalogid + "' order by categoryname asc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Category categoryitem = new Category();
            categoryitem.categoryid = Int32.Parse(sdr["categoryid"].ToString());
            categoryitem.catname = sdr["categoryname"].ToString();
            categorylist.Add(categoryitem);
        }
        return categorylist;
    }
    [WebMethod]
    public List<Category> GetCategorydiscount(string categoryid)
    {

        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        if (categoryid == "0")
        {
            Query = "  select company_dis,me,discount from category where Active=1 order by categoryname asc";
        }
        else
        {
            Query = "  select company_dis,me,discount from category where Active=1 and categoryid='" + categoryid + "' order by categoryname asc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Category categoryitem = new Category();
            categoryitem.catcomdiscount = Double.Parse(sdr["company_dis"].ToString());
            categoryitem.catdiscount = Double.Parse(sdr["discount"].ToString());
            categoryitem.catme = Double.Parse(sdr["me"].ToString());
            categorylist.Add(categoryitem);
        }
        return categorylist;
    }
    [WebMethod]
    public string gettempCombo(string Company, string Category, string MRP, string ME, string BV, string discount)
    {
        string returnValue = string.Empty;
        try
        {
            SqlParameter[] p = new SqlParameter[8];
            p[0] = new SqlParameter("@Catalogid", SqlDbType.Int, 4);
            p[0].Value = Convert.ToInt32(Company);
            p[1] = new SqlParameter("@categoryid", SqlDbType.Int, 4);
            p[1].Value = Convert.ToInt32(Category);
            p[2] = new SqlParameter("@MRP", SqlDbType.Decimal);
            p[2].Value = Convert.ToDouble(MRP);
            p[3] = new SqlParameter("@ME", SqlDbType.Decimal);
            p[3].Value = Convert.ToInt32(ME);
            p[4] = new SqlParameter("@intresult", SqlDbType.Int, 4);
            p[4].Direction = ParameterDirection.Output;
            p[5] = new SqlParameter("@reportname", DbType.String);
            p[5].Value = "Insert";
            p[6] = new SqlParameter("@BV", SqlDbType.Decimal);
            p[6].Value = Convert.ToDouble(BV);
            p[7] = new SqlParameter("@discount", SqlDbType.Decimal);
            p[7].Value = Convert.ToInt32(discount);
            returnValue = objDUT.ExecuteSqlSP(p, "Usp_tempcombotable ").ToString();

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;

    }
    [WebMethod]
    public List<combolist> BindCombolist(int tempid)
    {
        sdr = null;
        string st = null;
        List<combolist> Requestlist = new List<combolist>();
        try
        {
            if (tempid <= 0)
            {

                st = "Select status=case when t.IsActive=1 then 'Active' else 'Deactive' end ,t.*, c.catalogname,ct.categoryname  from tempcombo t,catalog c, category ct where t.catalogid=c.catalogid and t.categoryid= ct.categoryid and t.isactive=1";
            }
            else
            {

                st = "Select status=case when t.IsActive=1 then 'Active' else 'Deactive' end ,t.*, c.catalogname,ct.categoryname  from tempcombo t,catalog c, category ct where t.catalogid=c.catalogid and t.categoryid= ct.categoryid and t.isactive=1 and t.tempid= " + tempid + " ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                combolist proMasterItem = new combolist();
                proMasterItem.tempid = Convert.ToInt32(sdr["tempid"].ToString());
                proMasterItem.coid = Convert.ToInt32(sdr["coid"].ToString());
                //  proMasterItem.combocode = sdr["code"].ToString();
                //   proMasterItem.comboname = sdr["name"].ToString();
                proMasterItem.company = sdr["catalogname"].ToString();
                proMasterItem.category = sdr["categoryname"].ToString();
                proMasterItem.MRP = Convert.ToDouble(sdr["MRP"].ToString());
                proMasterItem.BV = Convert.ToDouble(sdr["bv"].ToString());
                proMasterItem.ME = Convert.ToDouble(sdr["ME"].ToString());
                proMasterItem.discount = Convert.ToDouble(sdr["discount"].ToString());
                proMasterItem.status = sdr["status"].ToString();

                Requestlist.Add(proMasterItem);
            }

            sdr.Dispose();
        }
        catch (Exception excep)
        {

            sdr.Dispose();
        }
        return Requestlist;
    }
    [WebMethod]
    public string updatetempCombo(string tempid)
    {
        string returnValue = string.Empty;
        try
        {
            SqlParameter[] p = new SqlParameter[3];
            p[0] = new SqlParameter("@tempid", SqlDbType.Int, 4);
            p[0].Value = Convert.ToInt32(tempid);
            p[1] = new SqlParameter("@intresult", SqlDbType.Int, 4);
            p[1].Direction = ParameterDirection.Output;
            p[2] = new SqlParameter("@reportname", DbType.String);
            p[2].Value = "Delete";

            returnValue = objDUT.ExecuteSqlSP(p, "Usp_tempcombotable ").ToString();

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;

    }

    [WebMethod]
    public string Insertcombomaster(string MRP, string ME, string BV, string discount, string Cobocode, string comboname, string Discription, string newstype)
    {
        string returnValue = string.Empty;
        try
        {
            SqlParameter[] p = new SqlParameter[10];
            p[0] = new SqlParameter("@code", SqlDbType.VarChar, 50);
            p[0].Value = Cobocode;
            p[1] = new SqlParameter("@name", SqlDbType.VarChar, 200);
            p[1].Value = comboname;
            p[2] = new SqlParameter("@Description", SqlDbType.VarChar, 500);
            p[2].Value = Discription;
            p[3] = new SqlParameter("@IsActive", SqlDbType.Int);
            p[3].Value = Convert.ToInt32(newstype);
            p[4] = new SqlParameter("@Mrp ", SqlDbType.Int, 4);
            p[4].Value = Convert.ToDouble(MRP);
            p[5] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[5].Direction = ParameterDirection.Output;
            p[6] = new SqlParameter("@query", DbType.String);
            p[6].Value = "combo";
            p[7] = new SqlParameter("@BV", SqlDbType.Decimal);
            p[7].Value = Convert.ToDouble(BV);
            p[8] = new SqlParameter("@ME", SqlDbType.Decimal);
            p[8].Value = Convert.ToInt32(ME);
            p[9] = new SqlParameter("@discount", SqlDbType.Decimal);
            p[9].Value = Convert.ToInt32(discount);

            returnValue = objDUT.ExecuteSqlSP(p, "sp_insertCombo").ToString();



        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;

    }
    [WebMethod]
    public List<combolist> getcomboamount(int coid)
    {
        sdr = null;
        string st = null;

        List<combolist> combolist = new List<combolist>();

        try
        {
            if (coid <= 0)
            {
                st = "select sumofmrp=sum(MRP),sumofme=sum(ME),sumofbv=sum(BV),sumofdiscount=sum(discount) from tempcombo where isactive=1 ";
            }
            else
            {
                st = "select sumofmrp=sum(MRP),sumofme=sum(ME),sumofbv=sum(BV),sumofdiscount=sum(MdiscountRP) from tempcombo where isactive=1 ";
            }
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                combolist listv = new combolist();
                //  listv.coid = Convert.ToInt32(sdr["coid"].ToString());
                listv.MRP = Convert.ToDouble(sdr["sumofmrp"]);
                listv.ME = Convert.ToInt32(sdr["sumofme"]);
                listv.BV = Convert.ToDouble(sdr["sumofbv"]);
                listv.discount = Convert.ToInt32(sdr["sumofdiscount"]);

                combolist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return combolist;
    }


    [WebMethod]
    public List<combolist> getcombolist(int coid)
    {
        sdr = null;
        string st = null;

        List<combolist> combolist = new List<combolist>();

        try
        {
            if (coid <= 0)
            {
                st = "select add1='Add','ActiveClass' = (CASE WHEN isActive=1 THEN 'success' WHEN isActive=0 THEN 'warning' END),'Icon' = (CASE WHEN isactive=1 THEN 'icon-remove' WHEN isactive =0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN isactive=1 THEN 'Deactivate' WHEN isactive=0 THEN 'Activate' END),status=case when isactive=1 then 'Active' else 'Deactive' end ,* from combo_master where isactive=1";
            }
            else
            {
                st = "select add1='Add','ActiveClass' = (CASE WHEN isActive=1 THEN 'success' WHEN isActive=0 THEN 'warning' END),'Icon' = (CASE WHEN isactive=1 THEN 'icon-remove' WHEN isactive =0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN isactive=1 THEN 'Deactivate' WHEN isactive=0 THEN 'Activate' END),status=case when isactive=1 then 'Active' else 'Deactive' end ,* from combo_master where isactive=1 and coid=" + coid + "";
            }
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                combolist listv = new combolist();
                listv.coid = Convert.ToInt32(sdr["coid"].ToString());
                listv.combocode = sdr["code"].ToString();
                listv.comboname = sdr["name"].ToString();
                listv.MRP = Convert.ToDouble(sdr["MRP"].ToString());
                listv.ME = Convert.ToDouble(sdr["ME"].ToString());
                listv.BV = Convert.ToDouble(sdr["BV"].ToString());
                listv.discount = Convert.ToDouble(sdr["discount"].ToString());
                listv.discription = sdr["description"].ToString();
                listv.status = sdr["status"].ToString();
                listv.add1 = sdr["add1"].ToString();
                listv.Activeclass = sdr["ActiveClass"].ToString();
                listv.changestatus = sdr["ChangeStatus"].ToString();
                listv.Icon = sdr["Icon"].ToString();
                combolist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return combolist;
    }
    [WebMethod]
    public List<combolist> getcombolist1(int coid)
    {
        sdr = null;
        string st = null;

        List<combolist> combolist = new List<combolist>();

        try
        {
            if (coid <= 0)
            {
                st = "select add1='Add','ActiveClass' = (CASE WHEN isActive=1 THEN 'success' WHEN isActive=0 THEN 'warning' END),'Icon' = (CASE WHEN isactive=1 THEN 'icon-remove' WHEN isactive =0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN isactive=1 THEN 'Deactivate' WHEN isactive=0 THEN 'Activate' END),status=case when isactive=1 then 'Active' else 'Deactive' end ,* from combo_master";
            }
            else
            {
                st = "select add1='Add','ActiveClass' = (CASE WHEN isActive=1 THEN 'success' WHEN isActive=0 THEN 'warning' END),'Icon' = (CASE WHEN isactive=1 THEN 'icon-remove' WHEN isactive =0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN isactive=1 THEN 'Deactivate' WHEN isactive=0 THEN 'Activate' END),status=case when isactive=1 then 'Active' else 'Deactive' end ,* from combo_master where coid=" + coid + "";
            }
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                combolist listv = new combolist();
                listv.coid = Convert.ToInt32(sdr["coid"].ToString());
                listv.combocode = sdr["code"].ToString();
                listv.comboname = sdr["name"].ToString();
                listv.MRP = Convert.ToDouble(sdr["MRP"].ToString());
                listv.ME = Convert.ToDouble(sdr["ME"].ToString());
                listv.BV = Convert.ToDouble(sdr["lrp"].ToString());
                listv.discount = Convert.ToDouble(sdr["cashback"].ToString());
                listv.discription = sdr["description"].ToString();
                listv.status = sdr["status"].ToString();
                listv.add1 = sdr["add1"].ToString();
                listv.Activeclass = sdr["ActiveClass"].ToString();
                listv.changestatus = sdr["ChangeStatus"].ToString();
                listv.Icon = sdr["Icon"].ToString();
                combolist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return combolist;
    }
    [WebMethod]
    public string Combonamevalidornot1(string comboname)
    {
        string status = "true";
        try
        {
            string query = "select name from combo_master where name='" + comboname + "' and isactive=1 ";
            //  string query = "Select e.EpinNumber from Epin_master e,Kit_Master k where e.kid=k.kid  and e.regNo=0 AND e.sepinid<>0  and e.eactive=1 and k.kittype=1 and e.kid>1 and e.EpinNumber='" + epinnumber + "' and e.kid='" + kid + "'  ";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "false";
            }
            else
            {
                status = "true";
            }
        }
        catch (Exception excep)
        {
            status = "true";
        }

        return status;
    }
    [WebMethod]
    public string Combocodevalidornot(string code)
    {
        string status = "true";
        try
        {
            string query = "select code from combo_master where code='" + code + "' and isactive=1";
            //   string query = "Select Epincode from Epin_master where Epincode = '" + epincode + "' and epinnumber ='" + epinnumber + "' and  eactive=1 ";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "false";
            }
            else
            {
                status = "true";
            }
        }
        catch (Exception excep)
        {
            status = "true";
        }

        return status;
    }
    [WebMethod]
    public List<Kit_Product_Master> GetKitproductList(int Kid, int kpid)
    {
        sdr = null;
        string Query = null;
        List<Kit_Product_Master> KproductList = new List<Kit_Product_Master>();
        if (Kid > 0 && kpid > 0)
        {

            Query = " select  K.kitcode,kp.kpid,kp.color,kp.size,kp.Quntity ,Com.catalogid,Com.catalogname,Com.catalogimage,Cat.categoryid, Cat.categoryname,'kpActive' = (CASE WHEN kp.Active=1 THEN 'Active' WHEN kp.Active=0 THEN 'Deactive' END),'Icon' = (CASE WHEN kp.Active=1 THEN 'icon-remove' WHEN kp.Active=0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN kp.Active=1 THEN 'Deactivate' WHEN kp.Active=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN kp.Active=1 THEN 'success' WHEN kp.Active=0 THEN 'warning' END)  From kit_product kp,category cat,catalog Com,kit_master K where cat.categoryid=kp.catid and Com.catalogid=kp.catalog and kp.kid=K.kid and kp.kid=" + Kid + " and kp.Kpid=" + kpid + "Order by kp.kpid ";

        }
        if (Kid > 0 && kpid <= 0)
        {

            Query = "select  K.kitcode,kp.kpid,kp.color,kp.size,kp.Quntity ,Com.catalogid,Com.catalogname,Com.catalogimage,Cat.categoryid, Cat.categoryname,'kpActive' = (CASE WHEN kp.Active=1 THEN 'Active' WHEN kp.Active=0 THEN 'Deactive' END),'Icon' = (CASE WHEN kp.Active=1 THEN 'icon-remove' WHEN kp.Active=0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN kp.Active=1 THEN 'Deactivate' WHEN kp.Active=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN kp.Active=1 THEN 'success' WHEN kp.Active=0 THEN 'warning' END)  From kit_product kp,category cat,catalog Com,kit_master K where cat.categoryid=kp.catid and Com.catalogid=kp.catalog and kp.kid=K.kid and kp.kid=" + Kid + " Order by kp.kpid ";

        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Kit_Product_Master KProduct = new Kit_Product_Master();
            KProduct.Kpid = Int32.Parse(sdr["kpid"].ToString());
            KProduct.KitCode = sdr["kitcode"].ToString();
            KProduct.Quantity = Int32.Parse(sdr["Quntity"].ToString());
            KProduct.Companyname = sdr["catalogname"].ToString();
            KProduct.Pname = sdr["catalogname"].ToString();
            KProduct.Pcode = sdr["ActiveClass"].ToString();

            KProduct.catalogid = Int32.Parse(sdr["catalogid"].ToString());
            KProduct.categoryName = sdr["categoryname"].ToString();
            KProduct.categoryid = Int32.Parse(sdr["catalogid"].ToString());

            KProduct.Color = sdr["color"].ToString();
            KProduct.Size = sdr["size"].ToString();

            KProduct.Active = sdr["kpActive"].ToString();
            KProduct.Activeclass = sdr["ActiveClass"].ToString();

            KProduct.changestatus = sdr["ChangeStatus"].ToString();

            KproductList.Add(KProduct);
        }
        return KproductList;
    }


    [WebMethod]
    public List<Lot> GetLotDetails(int lotid)
    {
        string Query = null;
        List<Lot> Lotlist = new List<Lot>();
        if (lotid <= 0)
        {
            Query = "Select l.lid,l.lotno,l.lottype,c.catalogname,ct.categoryname,l.denomination,l.lotstartdate,l.lotconfirmdate,l.lot_status,l.isactive,no_of_records=l.no_of_records,'Pactive' = (CASE WHEN l.isactive =1 THEN 'Active' WHEN  l.isactive =0 THEN 'Deactive' END),'Icon' = (CASE WHEN l.isactive=1 THEN 'icon-remove' WHEN l.isactive=0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN l.isactive=1 THEN 'Deactivate' WHEN l.isactive=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN l.isactive=1 THEN 'success' WHEN l.isactive=0 THEN 'warning' END) from lot_master l,catalog c,category ct where l.catalogid=c.catalogid and l.categoryid=ct.categoryid and lotno<>0 order by l.lid desc";
        }
        else
        {
            Query = "Select l.lid,l.lotno,l.lottype,c.catalogname,ct.categoryname,l.denomination,l.lotstartdate,l.lotconfirmdate,l.lot_status,l.isactive,no_of_records=l.no_of_records,'Pactive' = (CASE WHEN l.isactive =1 THEN 'Active' WHEN  l.isactive =0 THEN 'Deactive' END),'Icon' = (CASE WHEN l.isactive=1 THEN 'icon-remove' WHEN l.isactive=0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN l.isactive=1 THEN 'Deactivate' WHEN l.isactive=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN l.isactive=1 THEN 'success' WHEN l.isactive=0 THEN 'warning' END) from lot_master l,catalog c,category ct where l.catalogid=c.catalogid and l.categoryid=ct.categoryid and  l.lid='" + lotid + "' and  lotno<>0 order by l.lid desc";
        }
        DataTable dtb = objDUT.GetDataTable(Query);
        foreach (DataRow dr in dtb.Rows)
        {
            Lot LotItem = new Lot();
            LotItem.lid = Convert.ToInt32(dr["lid"].ToString());
            LotItem.lotno = Convert.ToInt32(dr["lotno"].ToString());
            LotItem.category = dr["categoryname"].ToString();
            LotItem.denomination = string.Format("{0:f}", dr["denomination"]);
            LotItem.catalogname = dr["catalogname"].ToString();
            LotItem.lottype = dr["lottype"].ToString();
            LotItem.lotstartdate = Convert.ToDateTime(dr["lotstartdate"]).ToString("dd/MM/yyyy");
            LotItem.lotconfirmdate = Convert.ToDateTime(dr["lotconfirmdate"]).ToString("dd/MM/yyyy"); ;
            LotItem.Lotstatus = Convert.ToInt32(dr["lot_status"].ToString());
            LotItem.active = dr["pactive"].ToString();
            LotItem.noofrecord1 = dr["no_of_records"].ToString();
            LotItem.Activeclass = dr["ActiveClass"].ToString();
            LotItem.changestatus = dr["ChangeStatus"].ToString();
            LotItem.Icon = dr["Icon"].ToString();
            Lotlist.Add(LotItem);
        }
        return Lotlist;
    }


    [WebMethod]
    public int ManageCatgory(Category_param proParam)
    {
        int a = 1;
        SqlParameter[] param = new SqlParameter[19];
        param[0] = new SqlParameter("@cid", SqlDbType.Int);
        param[0].Value = proParam.cid;
        param[1] = new SqlParameter("@catlogid", SqlDbType.Int);
        param[1].Value = proParam.catalogid;
        param[2] = new SqlParameter("@intResult", SqlDbType.Int);
        param[2].Direction = ParameterDirection.Output;
        param[3] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[3].Value = proParam.Querytype;
        param[4] = new SqlParameter("@CatCode", SqlDbType.VarChar, 100);
        param[4].Value = proParam.catcode;
        param[5] = new SqlParameter("@CatName", SqlDbType.VarChar, 100);
        param[5].Value = proParam.catname;
        param[6] = new SqlParameter("@Description", SqlDbType.VarChar, 200);
        param[6].Value = proParam.catdesc;
        param[7] = new SqlParameter("@comdiscount", SqlDbType.Money);
        param[7].Value = proParam.comdiscount;
        param[8] = new SqlParameter("@discount", SqlDbType.Money);
        param[8].Value = proParam.discount;
        param[9] = new SqlParameter("@me", SqlDbType.Money);
        param[9].Value = proParam.me;
        param[10] = new SqlParameter("@Active", SqlDbType.Bit);
        param[10].Value = proParam.Active;
        param[11] = new SqlParameter("@shippingchargestype", SqlDbType.VarChar, 100);
        param[11].Value = proParam.shippchargtype;
        param[12] = new SqlParameter("@shippingamt", SqlDbType.VarChar, 100);
        param[12].Value = proParam.shippingamt;
        param[13] = new SqlParameter("@CBRP", SqlDbType.Money);
        param[13].Value = proParam.CBRP;
        param[14] = new SqlParameter("@LRP", SqlDbType.Money);
        param[14].Value = proParam.LRP;
        param[15] = new SqlParameter("@shippingApply", SqlDbType.VarChar, 100);
        param[15].Value = proParam.shippingApply;
        param[16] = new SqlParameter("@vatApplicable", SqlDbType.Int, 4);
        param[16].Value = proParam.VatApplicable;
        param[17] = new SqlParameter("@MB", SqlDbType.Money);
        param[17].Value = proParam.MB;
        param[18] = new SqlParameter("@voucherType", SqlDbType.VarChar, 100);
        param[18].Value = proParam.vouchertype;
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageCategory");
        return res;
    }
    [WebMethod]
    public List<ProductEvoucher> GetProductEvoucher(int lotid, string solddate_from, string solddate_to, string Catalog, string Category, string lotno, string code, string status)
    {
        sdr = null;
        string Query = null;
        //if (solddate_from == "")
        //{
        //    solddate_from = "";
        //    solddate_to = "";
        //}
        //else
        //{
        //    string[] date = DateFormat(solddate_from);
        //    solddate_from = date[0];
        //    solddate_to = date[1];
        //}
        List<ProductEvoucher> ProductEvoucherlist = new List<ProductEvoucher>();

        if (lotid > 0)
        {
            Query = "select  l.lid,l.lotno,l.lotconfirmdate,pm.registeredby,c.catalogid,c.catalogname,pc.categoryid,pc.categoryname,pm.pid,pm.pcode,mrp=isnull(pm.mrp,0),pm.directdiscount,pm.scid,pm.allot,status=case when pm.paid=0 then 'Available' else 'Sold' end, pactive=case when pm.pactive=1 then 'Active' else 'Deactive' end from catalog c,voucher_master pm,category pc,lot_master l  where l.lid=pm.lotid and l.catalogid=c.catalogid and l.catalogid=pc.catalogid and l.lid=" + lotid + "";
        }
        else
        {
            Query = "select l.lid,l.lotno,l.lotconfirmdate,pm.registeredby,c.catalogid,c.catalogname,pc.categoryid,pc.categoryname,pm.pid,pm.pcode,mrp=isnull(pm.mrp,0),pm.directdiscount,pm.scid,pm.allot,status=case when pm.paid=0 then 'Available' else 'Sold' end, pactive=case when pm.pactive=1 then 'Active' else 'Deactive' end from catalog c,voucher_master pm,category pc,lot_master l  where l.lid=pm.lotid and l.catalogid=c.catalogid and l.catalogid=pc.catalogid";
        }

        if (lotno != "0")
        {
            Query = Query + " and l.lid='" + lotno + "' ";
        }

        //if (solddate_to != "")
        //{
        //    Query = Query + " and l.lotconfirmdate>='" + solddate_from + "' and l.lotconfirmdate<='" + solddate_to + "' ";
        //}
        if (Catalog != "0")
        {
            Query = Query + " and c.catalogid='" + Catalog + "' ";
        }
        if (Category != "0")
        {
            Query = Query + " and pc.categoryid='" + Category + "' ";
        }
        if (code != "")
        {
            Query = Query + " and pm.pcode='" + code + "' ";
        }
        if (status != "")
        {
            Query = Query + " and pm.paid='" + status + "' ";
        }
        Query = Query + " order by l.lid desc ";
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            ProductEvoucher ProductEvoucherItem = new ProductEvoucher();
            ProductEvoucherItem.pid = Convert.ToInt32(sdr["pid"].ToString());
            ProductEvoucherItem.lotno = Convert.ToInt32(sdr["lotno"].ToString());
            ProductEvoucherItem.pcode = sdr["pcode"].ToString();
            ProductEvoucherItem.registeredby = sdr["registeredby"].ToString();
            ProductEvoucherItem.catalogname = sdr["catalogname"].ToString();
            ProductEvoucherItem.categoryname = sdr["categoryname"].ToString();
            ProductEvoucherItem.mrp = Convert.ToDouble(sdr["mrp"]);
            ProductEvoucherItem.lotconfirmdate = Convert.ToDateTime(sdr["lotconfirmdate"]).ToString("dd/MM/yyyy");
            ProductEvoucherItem.soldto = Convert.ToInt32(sdr["allot"].ToString());
            ProductEvoucherItem.oactive = sdr["status"].ToString();
            ProductEvoucherItem.pactive = sdr["pactive"].ToString();
            ProductEvoucherlist.Add(ProductEvoucherItem);
        }
        return ProductEvoucherlist;
    }

    [WebMethod]
    public List<pendingdispatch> getPendingdispatchlist(string loginid, string solddate_from, string solddate_to, string orderno, string status, string branch)
    {
        sdr = null;
        string st = null;
        if (solddate_from != "")
        {
            string[] a1 = solddate_from.Split('/');

            solddate_from = a1[1] + "/" + a1[0] + "/" + a1[2];

        }
        if (solddate_to != "")
        {

            string[] a2 = solddate_to.Split('/');

            solddate_to = a2[1] + "/" + a2[0] + "/" + a2[2];
        }
        List<pendingdispatch> Requestlist = new List<pendingdispatch>();
        try
        {
            st = @"select p=po.productdispatch, po.deliverymodebyuser, inv=isnull(po.invno,'N/A'), 
                    orderstatus =case when po.status = 0 then 'Pending' when po.status = 1 then 'Completed' when po.status = 2 then 'Rejected' end, 
                    status =case when po.productdispatch = 0 then 'Pending' when po.productdispatch = 1 then 'Completed' when po.status = 2 then 'Rejected' end, 
                    po.*, m.loginid as loginid , m.doc, (B.BrName+'('+ b.BrCode+')') as brname
                    from member_master m, product_order po, Branch_master B  where po.regno = m.regno and po.status = 1 and B.brid=po.brid ";

            if (loginid != "")
            {
                st = st + " and   (m.loginid='" + loginid + "' or  m.randomid='" + loginid + "' )";
            }
            if (solddate_from != "")
            {
                st = st + " and convert(date,po.orderdate,103) >='" + solddate_from + "'";
            }
            if (solddate_to != "")
            {
                st = st + " and convert(date,po.orderdate,103) <='" + solddate_to + "' ";
            }
            if (orderno != "")
            {
                st = st + " and po.orderno='" + orderno + "' ";
            }
            if (status != "")
            {
                st = st + " and po.productdispatch='" + status + "' ";
            }
            if (branch != "-1")
            {
                st = st + " and po.brid='" + branch + "' ";
            }
            st = st + " order by po.mpoid desc ";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["loginid"].ToString();
                listv.orderno = sdr["orderno"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["totalamount"]);
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.bv = string.Format("{0:f}", sdr["totalbv"]);
                listv.noofitems = Convert.ToInt32(sdr["totalquantity"].ToString());
                listv.Active = sdr["status"].ToString();
                listv.invono = sdr["inv"].ToString();
                listv.oActive = sdr["orderstatus"].ToString();
                listv.Couriername = sdr["refno"].ToString();
                listv.dispatchdate = sdr["bankname"].ToString();
                listv.dispatchmode = sdr["paymentmode"].ToString();
                listv.CashBack = sdr["deliverymodebyuser"].ToString();
                listv.dismode = sdr["brname"].ToString();
                listv.Activeclass = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }


    [WebMethod]
    public List<pendingdispatch2> getPending(int mpoid, string status)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch2> Requestlist1 = new List<pendingdispatch2>();
        try
        {
            if (mpoid >= 0 && status == "Processing")
            {
                // st = "select orderstatus=case when po.status=1 then 'confirmed' else 'Pending' end, status=case when po.productdispatch=1 then 'Confirm' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.productdispatch=0  order by po.orderno ";
                st = "select do=isnull(m.DOC,''),dor=isnull(m.regdate,''),m.fname+' '+isnull(m.lname,'') as name,sponsor=(select loginid from member_master where regno=m.introregno),sponsorname=(select fname+' '+isnull(lname,'') from member_master where regno=m.introregno) ,po.deliverymodebyuser,orderstatus=case when po.status=1 then 'Confirmed' when po.status=2 then 'Rejected' else 'Pending' end,status=case when po.productdispatch=1 then 'Confirmed' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.mpoid=" + mpoid + " and po.productdispatch=0  order by po.orderno desc";
            }
            else
            {
                // st = "select orderstatus=case when po.status=1 then 'confirmed' else 'Pending' end, status=case when po.productdispatch=1 then 'Confirm' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.productdispatch=0 and po.mpoid=" + mpoid + " order by po.orderno ";
                st = "select do=isnull(m.DOC,''),dor=isnull(m.regdate,''),m.fname+' '+isnull(m.lname,'') as name,sponsor=(select loginid from member_master where regno=m.introregno),sponsorname=(select fname+' '+isnull(lname,'') from member_master where regno=m.introregno) ,po.deliverymodebyuser,orderstatus=case when po.status=1 then 'Confirmed' when po.status=2 then 'Rejected' else 'Pending' end,status=case when po.productdispatch=1 then 'Confirmed' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.mpoid=" + mpoid + " order by po.orderno desc ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch2 listv = new pendingdispatch2();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                // listv.Username = sdr["loginid"].ToString();
                listv.Username = sdr["orderno"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["totalamount"]);
                listv.BV = string.Format("{0:f}", sdr["totalbv"]);
                listv.Active = sdr["status"].ToString();
                listv.oActive = sdr["orderstatus"].ToString();
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.paymentmode = sdr["paymentmode"].ToString();
                listv.Paydate = Convert.ToDateTime(sdr["paymentdate"]).ToString("dd/MM/yyyy");
                listv.Bankname = sdr["bankname"].ToString();
                listv.Refno = sdr["refno"].ToString();
                listv.AWBNO = sdr["deliverymodebyuser"].ToString();
                listv.uid = sdr["loginid"].ToString();
                listv.uname = sdr["name"].ToString();
                listv.spid = sdr["sponsor"].ToString();
                listv.sponsname = sdr["sponsorname"].ToString();
                listv.doj = Convert.ToDateTime(sdr["dor"]).ToString("dd/MM/yyyy");
                listv.DOC = Convert.ToDateTime(sdr["do"]).ToString("dd/MM/yyyy");

                Requestlist1.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist1;
    }

    [WebMethod]
    public List<pendingdispatch2> getPending1(int mpoid)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch2> Requestlist1 = new List<pendingdispatch2>();
        try
        {
            if (mpoid != 0)
            {
                // st = "select orderstatus=case when po.status=1 then 'confirmed' else 'Pending' end, status=case when po.productdispatch=1 then 'Confirm' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.productdispatch=0  order by po.orderno ";
                st = "select do=isnull(m.DOC,''),dor=isnull(m.regdate,''),m.fname+' '+isnull(m.lname,'') as name,sponsor=(select loginid from member_master where regno=m.regno),sponsorname=(select fname+' '+isnull(lname,'') from member_master where regno=m.introregno) ,orderstatus=case when po.status=1 then 'Confirmed' when po.status=2 then 'Rejected' else 'Pending' end,status=case when po.productdispatch=1 then 'Confirmed' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.mpoid=" + mpoid + "  order by po.orderno desc";
            }
            else
            {
                // st = "select orderstatus=case when po.status=1 then 'confirmed' else 'Pending' end, status=case when po.productdispatch=1 then 'Confirm' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.productdispatch=0 and po.mpoid=" + mpoid + " order by po.orderno ";
                st = "select do=isnull(m.DOC,''),dor=isnull(m.regdate,''),m.fname+' '+isnull(m.lname,'') as name,sponsor=(select loginid from member_master where regno=m.introregno),sponsorname=(select fname+' '+isnull(lname,'') from member_master where regno=m.introregno) ,orderstatus=case when po.status=1 then 'Confirmed' when po.status=2 then 'Rejected' else 'Pending' end,status=case when po.productdispatch=1 then 'Confirmed' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.mpoid=" + mpoid + " and po.productdispatch=1 order by po.orderno desc ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch2 listv = new pendingdispatch2();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                // listv.Username = sdr["sponsor"].ToString();
                listv.orderno = sdr["orderno"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["totalamount"]);
                listv.BV = string.Format("{0:f}", sdr["totalbv"]);
                listv.pdid = Convert.ToInt32(sdr["totalquantity"].ToString());
                listv.Active = sdr["status"].ToString();
                listv.oActive = sdr["orderstatus"].ToString();
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.paymentmode = sdr["paymentmode"].ToString();
                listv.Paydate = Convert.ToDateTime(sdr["paymentdate"]).ToString("dd/MM/yyyy");
                listv.Bankname = sdr["bankname"].ToString();
                listv.Refno = sdr["refno"].ToString();

                listv.uid = sdr["loginid"].ToString();
                listv.uname = sdr["name"].ToString();
                listv.spid = sdr["sponsor"].ToString();
                listv.sponsname = sdr["sponsorname"].ToString();
                listv.doj = Convert.ToDateTime(sdr["dor"]).ToString("dd/MM/yyyy");
                listv.DOC = Convert.ToDateTime(sdr["do"]).ToString("dd/MM/yyyy");

                Requestlist1.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist1;
    }




    [WebMethod]
    public List<pendingdispatch2> getdispached(int mpoid, string status)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch2> Requestlist1 = new List<pendingdispatch2>();
        try
        {
            if (mpoid >= 0 && status == "Confirmed")
            {
                st = "select m.loginid, m.regno,do=isnull(m.DOC,''),dor=isnull(m.regdate,''),m.fname+' '+isnull(m.lname,'') as name,sponsor=(select loginid from member_master where regno=m.introregno),sponsorname=(select fname+' '+isnull(lname,'') from member_master where regno=m.introregno),pd.*,po.mpoid,dispstatus=case when isnull(pd.dispatchstatus,0)=1 then 'Dispatched' else 'Pending' end ,delivstatus=case when isnull(pd.deliverstatus,0)=1 then 'Delivered' else 'Pending' end from member_master m,product_order po, product_dispatch pd where po.regno=m.regno and po.mpoid=pd.mpoid  and isnull(pd.dispatchstatus,0)=1 and pd.mpoid=" + mpoid + " order by pd.pdid desc ";
            }
            else
            {
                //  st = "select *,dispstatus=case when isnull(dispatchstatus,0)=1 then 'Confirmed' else 'Pending' end ,delivstatus=case when isnull(deliverstatus,0)=1 then 'Confirmed' else 'Pending' end from product_dispatch where  isnull(dispatchstatus,0)=0 and isnull(deliverstatus,0)=0 and mpoid=" + mpoid + " order by mpoid desc"; 
                st = "select m.loginid, m.regno,do=isnull(m.DOC,''),dor=isnull(m.regdate,''),m.fname+' '+isnull(m.lname,'') as name,sponsor=(select loginid from member_master where regno=m.introregno),sponsorname=(select fname+' '+isnull(lname,'') from member_master where regno=m.introregno),pd.*,po.mpoid,dispstatus=case when isnull(pd.dispatchstatus,0)=1 then 'Dispatched' else 'Pending' end ,delivstatus=case when isnull(pd.deliverstatus,0)=1 then 'Delivered' else 'Pending' end from member_master m,product_order po, product_dispatch pd where po.regno=m.regno and po.mpoid=pd.mpoid  and isnull(pd.dispatchstatus,0)=1  and pd.mpoid=" + mpoid + " order by pd.pdid desc ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch2 listv = new pendingdispatch2();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.pdid = Convert.ToInt32(sdr["pdid"].ToString());
                listv.dismode = sdr["dispatchedmode"].ToString();
                listv.couriername = sdr["couriername"].ToString();
                listv.Remark = sdr["dispatchedremark"].ToString();
                listv.AWBNO = sdr["AWB_NO"].ToString();
                listv.disdate = Convert.ToDateTime(sdr["dispatcheddate"]).ToString("dd/MM/yyyy");
                listv.Active = sdr["dispstatus"].ToString();
                listv.uid = sdr["loginid"].ToString();
                listv.uname = sdr["name"].ToString();
                listv.spid = sdr["sponsor"].ToString();
                listv.sponsname = sdr["sponsorname"].ToString();
                listv.deliverstatus = sdr["delivstatus"].ToString();
                listv.receivedby = sdr["recievedby"].ToString();
                listv.Delremark = sdr["deliveryremark"].ToString();
                listv.receivedon = string.Format("{0:dd/MM/yyyy}", sdr["delivereddate"]);
                listv.doj = Convert.ToDateTime(sdr["dor"]).ToString("dd/MM/yyyy");
                listv.DOC = Convert.ToDateTime(sdr["do"]).ToString("dd/MM/yyyy");
                Requestlist1.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist1;
    }



    [WebMethod]
    public List<dispatchmode> getdispatchmode(int did)
    {
        string query = string.Empty;
        List<dispatchmode> dmodeList = new List<dispatchmode>();
        try
        {
            query = "Select did,dmodename from dispatchmode where dactive=1 ";
            if (did != 0)
            {
                query += " and kid='" + did + "' order by kittype asc ";
            }
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                dispatchmode kit = new dispatchmode();
                kit.did = Int32.Parse(sdr["did"].ToString());
                kit.dmode = sdr["dmodename"].ToString();
                dmodeList.Add(kit);
            }
        }
        catch (Exception ex)
        {
        }
        return dmodeList;
    }
    [WebMethod]
    public List<couriertype> GetCouriertype(int did)
    {
        sdr = null;
        string Query = null;
        List<couriertype> courierlist = new List<couriertype>();
        if (did <= 0)
        {
            Query = " select id,	name,	createdate,	active,	description, did from courier_master where active=1 order by name";
        }
        else
        {
            Query = "select id,	name,	createdate,	active,	description, did from courier_master where active=1 and did=" + did + " order by name";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            couriertype ctype = new couriertype();
            ctype.courierid = Int32.Parse(sdr["id"].ToString());
            ctype.couriername = sdr["name"].ToString();
            ctype.description= sdr["description"].ToString();
            string s= sdr["active"].ToString();
            if (s == "1")
            {
                ctype.Activeclass = "badge";
            }
            courierlist.Add(ctype);
        }
        return courierlist;
    }

    [WebMethod]
    public string getReceive(string MPOID, string dDate, string AWBNo, string Remark, string status)
    {
        string returnValue = string.Empty;
        try
        {
            if (status == "")
            {
                status = "1";
            }
            SqlParameter[] p = new SqlParameter[6];
            p[0] = new SqlParameter("@mpoid", SqlDbType.BigInt);
            p[0].Value = Convert.ToInt64(MPOID);
            p[1] = new SqlParameter("@Dispatcheddate", SqlDbType.DateTime);
            p[1].Value = gDate(dDate);
            p[2] = new SqlParameter("@receivername", SqlDbType.VarChar, 300);
            p[2].Value = AWBNo;
            p[3] = new SqlParameter("@Remarks", SqlDbType.VarChar, 500);
            p[3].Value = Remark;
            p[4] = new SqlParameter("@status", SqlDbType.Int, 4);
            p[4].Value = Convert.ToInt32(status);
            p[5] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[5].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(p, "sp_UPdateReceived").ToString();

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;

    }

    [WebMethod]
    public string getdispatch(string MPOID, string dmode, string dDate, string Couriername, string AWBNo, string Remark, string brid)
    {
        string returnValue = string.Empty;
        //try
        //{
        dDate = DateTime.Now.ToString("MM-dd-yyyy");
        if (dmode == "1")
        {
            SqlParameter[] p = new SqlParameter[8];
            p[0] = new SqlParameter("@mpoid", SqlDbType.BigInt);
            p[0].Value = Convert.ToInt64(MPOID);
            p[1] = new SqlParameter("@DispatchedMode", SqlDbType.VarChar, 50);
            p[1].Value = dmode;
            p[2] = new SqlParameter("@Dispatcheddate", SqlDbType.DateTime);
            p[2].Value = dDate;
            p[3] = new SqlParameter("@CourierName", SqlDbType.VarChar, 50);
            p[3].Value = Couriername;
            p[4] = new SqlParameter("@AWB_NO", SqlDbType.VarChar, 50);
            p[4].Value = AWBNo;
            p[5] = new SqlParameter("@Remarks", SqlDbType.VarChar, 500);
            p[5].Value = Remark;
            p[6] = new SqlParameter("@brid", SqlDbType.Int, 4);
            p[6].Value = brid;
            p[7] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[7].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(p, "sp_Insertdispatch").ToString();
        }
        else
        {
            SqlParameter[] p = new SqlParameter[8];
            p[0] = new SqlParameter("@mpoid", SqlDbType.BigInt);
            p[0].Value = Convert.ToInt64(MPOID);
            p[1] = new SqlParameter("@DispatchedMode", SqlDbType.VarChar, 50);
            p[1].Value = dmode;
            p[2] = new SqlParameter("@Dispatcheddate", SqlDbType.DateTime);
            p[2].Value = dDate;
            p[3] = new SqlParameter("@CourierName", SqlDbType.VarChar, 50);
            p[3].Value = Couriername;
            p[4] = new SqlParameter("@AWB_NO", SqlDbType.VarChar, 50);
            p[4].Value = AWBNo;
            p[5] = new SqlParameter("@Remarks", SqlDbType.VarChar, 500);
            p[5].Value = Remark;
            p[6] = new SqlParameter("@brid", SqlDbType.Int, 4);
            p[6].Value = brid;
            p[7] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[7].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(p, "sp_Insertdispatch").ToString();

        }

        //}
        //catch (Exception ex)
        //{
        //    LogException.WriteToLog(ex);
        //}
        //finally
        //{

        //}
        return returnValue;

    }

    [WebMethod]
    public int updatestatus(string status, string orderno, string remark)
    {
        int returnValue = 0;
        try
        {
            SqlParameter[] p = new SqlParameter[3];
            p[0] = new SqlParameter("@Mpoid", SqlDbType.BigInt);
            p[0].Value = Convert.ToInt64(orderno);
            p[1] = new SqlParameter("@status", SqlDbType.Int, 4);
            p[1].Value = Convert.ToInt32(status);
            p[2] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[2].Direction = ParameterDirection.Output;
            returnValue = Convert.ToInt32(objDUT.ExecuteSqlSP(p, "sp_changeOrderstatus").ToString());
            if (returnValue == 1)
            {
                int re = objDUT.ExecuteSql("update product_order set appcomment='" + remark + "' where mpoid='" + orderno + "' ");



                DataTable dt = objDUT.GetDataTable("Select (isnull(title,'')+' '+Fname+' '+ isnull(lname,'')) as name,p.orderno , p.firstorder,  M.MOBILE from member_master M, product_order P where  M.regno=P.regno  and P.mpoid='" + orderno + "'");

                string mob = dt.Rows[0]["mobile"].ToString();

                string msg = "Dear " + dt.Rows[0]["NAME"].ToString() + ", Your order no " + dt.Rows[0]["orderno"].ToString() + " is confirmed, Regards";

                //sms.SendSMS(mob, msg);

                int checkactive = Convert.ToInt32(dt.Rows[0]["firstorder"].ToString());
                if (checkactive == 1)
                {
                    string msg1 = "Dear " + dt.Rows[0]["NAME"].ToString() + ", Thanks for becoming an active member, Regards";
                    string mob1 = dt.Rows[0]["mobile"].ToString();
                  //  sms.SendSMS(mob1, msg1);
                }


            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;
    }


    [WebMethod]
    public List<pendingdispatch> getPendingOrder(string loginid, string solddate_from, string solddate_to, string orderno, string status, string pstatus, string branch)
    {
        sdr = null;
        string st = null;
        solddate_from = "";
        solddate_to = "";
        if (solddate_from != "")
        {
            string[] a1 = solddate_from.Split('/');

            solddate_from = a1[1] + "/" + a1[0] + "/" + a1[2];

        }
        if (solddate_to != "")
        {

            string[] a2 = solddate_to.Split('/');

            solddate_to = a2[1] + "/" + a2[0] + "/" + a2[2];
        }
        List<pendingdispatch> Requestlist = new List<pendingdispatch>();
        try
        {
            st = "select   isnull(  convert(varchar, po.appregdate ,103) ,'N/A') as appregdate,(m.fname+' '+isnull(m.lname,'')) as name, m.ocity, m.mobile, p=po.status, status=case when po.Status=0 then 'Pending' when po.Status=1 then 'Completed' when po.status=2 then 'Rejected' else 'Pending' end,po.*,m.loginid,m.doc,m.membership,isnull((select sum(totalbv) from product_order where status=1 and regno=m.regno),0.00) Cbv,( select bill_msg from bill_master where active=1) as FMbv, po.bvType, (B.BrName+'('+ b.BrCode+')') as brname  from member_master m, product_order po, Branch_master B where  po.regno=m.regno  and B.brid=po.brid";
            
            if (!String.IsNullOrEmpty(loginid))
            {
                st = st + " and '" + loginid + "' in (m.loginid,m.MemCode)";
            }
            //if (solddate_to != "")
            //{
            //    st = st + " and po.orderdate<='" + solddate_to + "' and po.orderdate>='" + solddate_from + "' ";
            //}
            if (solddate_from != "")
            {
                st = st + " and convert(date,po.orderdate,103) >='" + solddate_from + "'";
            }
            if (solddate_to != "")
            {
                st = st + " and convert(date,po.orderdate,103) <='" + solddate_to + "' ";
            }
            if (!String.IsNullOrEmpty(orderno))
            {
                st = st + " and po.orderno='" + orderno + "'";
            }
            if (status != "-1")
            {
                st = st + " and po.status='" + status + "'";
            }
            if (branch != "-1")
            {
                st = st + " and po.brid='" + branch + "'";
            }

            st = st + " order by po.mpoid desc";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["loginid"].ToString();
                listv.orderno = sdr["orderno"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["totalamount"]);
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.DOA = sdr["appregdate"].ToString();
                listv.bv = string.Format("{0:f}", sdr["totalbv"]);
                listv.noofitems = Convert.ToInt32(sdr["totalquantity"].ToString());
                listv.Active = sdr["status"].ToString();
                listv.Activeclass = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                listv.Packname = sdr["paymentmode"].ToString();
                //listv.AWBNo = sdr["pName"].ToString();
                listv.Couriername = sdr["refno"].ToString();
                listv.changestatus = sdr["bankname"].ToString();
                listv.deliverstatus = sdr["membership"].ToString();
                listv.dispatchstaus = sdr["firstorder"].ToString();
                listv.AWBNO = sdr["name"].ToString();
                listv.Bankname = sdr["ocity"].ToString();
                listv.CashBack = sdr["mobile"].ToString();
                listv.cbv = sdr["CBV"].ToString();
                listv.fmbv = sdr["FMBV"].ToString();
                listv.BV = sdr["bvType"].ToString();
                listv.dismode = sdr["brname"].ToString();
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }





    [WebMethod]
    public List<pendingdispatch2> getPending2(int mpoid)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch2> Requestlist1 = new List<pendingdispatch2>();
        try
        {
            if (mpoid <= 0)
            {
                st = "select orderstatus=case when po.Status=0 then 'Pending' when po.Status=1 then 'Approved' when po.status=2 then 'Rejected' when po.status=5  then 'Completed'  else 'Pending' end, po.status as 'ostatus',po.*,m.loginid,(m.fname+' '+isnull(m.lname,'')) as name,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.productdispatch=0  order by po.mpoid desc ";
                
            }
            else
            {
                st = "select orderstatus=case when po.Status=0 then 'Pending' when po.Status=1 then 'Approved' when po.status=2 then 'Rejected' when po.status=5  then 'Completed'  else 'Pending' end, po.status as 'ostatus',po.*,m.loginid,(m.fname+' '+isnull(m.lname,'')) as name,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.productdispatch=0 and po.mpoid=" + mpoid + " order by po.mpoid desc ";
                
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch2 listv = new pendingdispatch2();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["loginid"].ToString();
                listv.deliverstatus = sdr["name"].ToString();
                listv.orderno = sdr["orderno"].ToString();
                listv.Refno = sdr["refno"].ToString();
                listv.Remark = sdr["appcomment"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["totalamount"]);
                listv.BV = string.Format("{0:f}", sdr["totalbv"]);
                listv.Active = sdr["ostatus"].ToString();
                listv.oActive = sdr["orderstatus"].ToString();
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.paymentmode = sdr["paymentmode"].ToString();
                listv.Paydate = Convert.ToDateTime(sdr["paymentdate"]).ToString("dd/MM/yyyy");
                listv.Bankname = sdr["bankname"].ToString();
                listv.BV = string.Format("{0:f}", sdr["totalbv"]);
                listv.pdid = Convert.ToInt32(sdr["totalquantity"].ToString());
                Requestlist1.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist1;
    }


    [WebMethod]
    public List<pendingdispatch> getPendingdispatchlist1(string loginid, string solddate_from, string solddate_to, string orderno, string status)
    {
        sdr = null;
        string st = null;
        if (solddate_from == "")
        {
            solddate_from = "";
            solddate_to = "";
        }
        else
        {
            string[] date = DateFormat(solddate_from);
            solddate_from = date[0];
            solddate_to = date[1];
        }
        List<pendingdispatch> Requestlist = new List<pendingdispatch>();
        try
        {
            if (status == "0")
            {
                st = "select s=po.productdispatch,p=po.status,inv=(isnull(po.invno,'N/A')),orderstatus=case when po.Status=0 then 'Pending' when po.Status=1 then 'Processing' when po.status=2 then 'Refunded' when po.status=3 then 'Failed' when po.status=4 then 'On Hold' when po.status=5  then 'Completed'  else 'Pending' end,status=case when po.productdispatch=1 then 'Dispatched' else 'Pending' end,po.*,m.loginid from product_order po,member_master m where po.regno=m.regno and po.invotype='Bill' and  po.regno='" + loginid + "' ";
            }
            else
            {

                st = "select s=po.productdispatch,p=po.status,inv=(isnull(po.invno,'N/A')),orderstatus=case when po.Status=0 then 'Pending' when po.Status=1 then 'Processing' when po.status=2 then 'Refunded' when po.status=3 then 'Failed' when po.status=4 then 'On Hold' when po.status=5  then 'Completed'  else 'Pending' end, status=case when po.productdispatch=1 then 'Dispatched' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and  po.regno='" + loginid + "' ";
            }
            if (orderno != "")
            {
                st = st + " and po.orderno='" + orderno + "' ";
            }
            if (status != "")
            {
                st = st + " and po.status='" + status + "' ";
            }
            /*  if (solddate_from != "")
              {
                  st = st + " and po.orderdate>='" + solddate_from + "' and po.orderdate<='" + solddate_to + "' ";
              }*/
            st = st + " order by po.mpoid desc ";

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["loginid"].ToString();
                listv.orderno = sdr["orderno"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["totalamount"]);
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.bv = string.Format("{0:f}", sdr["totalbv"]);
                listv.noofitems = Convert.ToInt32(sdr["totalquantity"].ToString());
                listv.Active = sdr["status"].ToString();
                listv.oActive = sdr["orderstatus"].ToString();
                listv.invono = sdr["inv"].ToString();
                listv.Activeclass = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                listv.Packname = Convert.ToInt32(sdr["s"].ToString()) == 1 ? "success" : "warning";


                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }

    [WebMethod]
    public List<pendingdispatch> getdispatchedlist(string loginid, string solddate_from, string solddate_to, string orderno, string status)
    {
        sdr = null;
        string st = null;
        if (solddate_from == "")
        {
            solddate_from = "";
            solddate_to = "";
        }
        else
        {
            string[] date = DateFormat(solddate_from);
            solddate_from = date[0];
            solddate_to = date[1];
        }
        List<pendingdispatch> Requestlist = new List<pendingdispatch>();
        try
        {
            if (status == "0")
            {
                st = "select di=isnull(pd.dispatchstatus,0),del=isnull(pd.deliverstatus,0),po.regno,m.loginid,m.fname+' '+isnull(m.lname,'') as name,inv=po.invno,pd.*,dispstatus=case when isnull(pd.dispatchstatus,0)=1 then 'Dispatched' else 'Pending' end ,delivstatus=case when isnull(pd.deliverstatus,0)=1 then 'Delivered' when isnull(pd.deliverstatus,0)=2 then 'Returned' else 'Pending' end from product_dispatch pd,product_order po,member_master m where pd.mpoid=po.mpoid and po.regno=m.regno and isnull(pd.dispatchstatus,0)=1";
            }
            else
            {
                st = "select di=isnull(pd.dispatchstatus,0),del=isnull(pd.deliverstatus,0),po.regno,m.loginid,m.fname+' '+isnull(m.lname,'') as name,inv=po.invno,pd.*,dispstatus=case when isnull(pd.dispatchstatus,0)=1 then 'Dispatched' else 'Pending' end ,delivstatus=case when isnull(pd.deliverstatus,0)=1 then 'Delivered' when isnull(pd.deliverstatus,0)=2 then 'Returned' else 'Pending' end from product_dispatch pd,product_order po,member_master m where pd.mpoid=po.mpoid and po.regno=m.regno and isnull(pd.dispatchstatus,0)=1 and isnull(pd.deliverstatus,0)='" + status + "' ";
            }
            if (loginid != "")
            {
                st = st + " and m.loginid='" + loginid + "' ";
            }

            if (solddate_to != "")
            {
                st = st + " and pd.dispatcheddate<='" + solddate_to + "' ";
            }
            if (orderno != "")
            {
                st = st + " and po.invno='" + orderno + "' ";
            }
            if (status != "")
            {
                st = st + " and isnull(pd.deliverstatus,0)='" + status + "' ";
            }
            st = st + " order by pd.invno desc  ";

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.pdid = Convert.ToInt32(sdr["pdid"].ToString());
                listv.Username = sdr["loginid"].ToString();
                listv.invono = sdr["inv"].ToString();
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.dispatchdate = Convert.ToDateTime(sdr["dispatcheddate"]).ToString("dd/MM/yyyy");
                listv.dispatchmode = sdr["dispatchedmode"].ToString();
                listv.dispatchstaus = sdr["dispstatus"].ToString();
                listv.oActive = sdr["delivstatus"].ToString();
                listv.Activeclass = Convert.ToInt32(sdr["di"].ToString()) == 1 ? "success" : "warning";
                listv.Active = Convert.ToInt32(sdr["del"].ToString()) == 1 ? "success" : "warning";
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }


    [WebMethod]
    public List<payoutStatement> getPayoutStatement(string Loginid, string payid)
    {
        Utility objUT = new Utility();
        NumberToEnglish ntoe = new NumberToEnglish();
        sdr = null;
        int pFrom = Convert.ToInt32(objDUT.GetScalar("select sPayFromPayid  from payout_settlement where sPayID=" + payid + "").ToString());
        int pTo = Convert.ToInt32(objDUT.GetScalar("select sPayToPayid  from payout_settlement where sPayID=" + payid + "").ToString());
        long regNo = Convert.ToInt64(Loginid);

        string st = null;
        List<payoutStatement> PayoutList = new List<payoutStatement>();
        try
        {
            st = "select regNo, sum(paidPV) as 'paidPV',sum(flushPV) as 'flushPV',sum(pvIncome) as 'bIncome', sum(singleLegIncome) as 'sIncome',sum(levelIncome) as 'levelIncome', sum(singleLegDeduction) as 'slD', sum(tdsAmount) as 'TDS', sum(hAmount) as 'HC'  from member_payout where  totalIncome>0 and payid>=" + pFrom + " and payid<=" + pTo + " and regno=" + regNo + "  group by regno";


            DataTable dt = objDUT.GetDataTable(st);

            payoutStatement Payout = new payoutStatement();
            Payout.regNo = dt.Rows[0]["regno"].ToString();
            Payout.pvIncome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["bIncome"].ToString()));
            Payout.singleIncome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["sIncome"].ToString()));
            Payout.levelIncome = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["levelIncome"].ToString()));
            Payout.singleDeduction = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["slD"].ToString()));
            Payout.TDSAmount = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["TDS"].ToString()));
            Payout.HCAmount = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["HC"].ToString()));
            Payout.paidPV = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["paidPV"].ToString()));
            Payout.flushPV = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["flushPV"].ToString()));

            double totincome = Convert.ToDouble(Payout.pvIncome) + Convert.ToDouble(Payout.singleIncome) + Convert.ToDouble(Payout.levelIncome);
            double totded = Convert.ToDouble(Payout.TDSAmount) + Convert.ToDouble(Payout.HCAmount) + Convert.ToDouble(Payout.singleDeduction);
            double netincome = totincome - totded;
            string inword = ntoe.changeNumericToWords(netincome);
            Payout.TotIncome = string.Format("{0:f}", totincome);
            Payout.TotDeduction = string.Format("{0:f}", totded);
            Payout.NetIncome = string.Format("{0:f}", netincome);
            Payout.ValueInWord = inword.ToString();

            DataTable dtDetails = objDUT.GetDataTable("Select regno, (fname+' '+lname) as 'Name', Loginid, Emailid, Mobile, Address,oState, oCity, landMark, distName, memPan, pinCode from member_master where regno=" + regNo + " ");

            Payout.Name = dtDetails.Rows[0]["Name"].ToString();
            Payout.Loginid = dtDetails.Rows[0]["Loginid"].ToString();
            Payout.emailID = dtDetails.Rows[0]["emailid"].ToString();
            Payout.mobile = dtDetails.Rows[0]["Mobile"].ToString();
            Payout.LandMark = dtDetails.Rows[0]["landMark"].ToString();
            Payout.Address = dtDetails.Rows[0]["Address"].ToString();
            Payout.ostate = dtDetails.Rows[0]["oState"].ToString();
            Payout.ocity = dtDetails.Rows[0]["oCity"].ToString();
            Payout.district = dtDetails.Rows[0]["distName"].ToString();
            Payout.pinCode = dtDetails.Rows[0]["pinCode"].ToString();

            //________________ B/F
            double bflpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(lpv),0)-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + pFrom + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            double bfrpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(rpv),0)-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + pFrom + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            Payout.bfLeft = string.Format("{0:f}", bflpv);
            Payout.bfRight = string.Format("{0:f}", bfrpv);
            //__________________ Current
            double lpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(lpv),0)) from member_payout where payid>=" + pFrom + " and payid<=" + pTo + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            double rpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(rpv),0)) from member_payout where payid>=" + pFrom + " and payid<=" + pTo + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            Payout.currentLeft = string.Format("{0:f}", lpv);
            Payout.currentRight = string.Format("{0:f}", rpv);

            //________________ C/F
            double cflpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(lpv),0)-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<=" + pTo + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            double cfrpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(rpv),0)-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<=" + pTo + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            Payout.cfLeft = string.Format("{0:f}", cflpv);
            Payout.cfRight = string.Format("{0:f}", cfrpv);

            //------------------ Total
            double totalLeft = 0, totalRight = 0;
            totalLeft = (bflpv + lpv);
            totalRight = (bfrpv + rpv);
            Payout.totalLeft = string.Format("{0:f}", totalLeft);
            Payout.totalRight = string.Format("{0:f}", totalRight);

            //___________________ Paid
            double matched = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)) from member_payout where payid>=" + pFrom + " and payid<=" + pTo + " and regno=" + dt.Rows[0]["regno"].ToString()).ToString());
            Payout.matched = string.Format("{0:f}", matched);

            //_____________ payid

            Payout.payid = payid;
            Payout.payFrom = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(objDUT.GetScalar("select sPayFromDate  from payout_settlement where sPayID=" + payid + "").ToString()));
            Payout.payTo = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(objDUT.GetScalar("select sPayToDate  from payout_settlement where sPayID=" + payid + "").ToString()));


            PayoutList.Add(Payout);

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return PayoutList;
    }

    [WebMethod]
    public string Categorytypevalid(string catalogid)
    {
        string status = "true";
        try
        {
            string query = "select vouchertype from catalog where catalogid='" + catalogid + "' and vouchertype=2 ";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "false";
            }
            else
            {
                status = "true";
            }
        }
        catch (Exception excep)
        {
            status = "true";
        }

        return status;
    }
    [WebMethod]
    public List<payoutStatement> SCGetPayid(string Loginid, string payid)
    {
        Utility objUT = new Utility();
        NumberToEnglish ntoe = new NumberToEnglish();
        sdr = null;
      //  int pFrom = Convert.ToInt32(objDUT.GetScalar("select sPayFromPayid  from payout_settlement where sPayID=" + payid + "").ToString());
      //  int pTo = Convert.ToInt32(objDUT.GetScalar("select sPayToPayid  from payout_settlement where sPayID=" + payid + "").ToString());
        long regNo = Convert.ToInt64(Loginid);

        string st = null;
        List<payoutStatement> PayoutList = new List<payoutStatement>();
        try
        {
            //st = "select  count(totalIncome)  from member_payout where  totalIncome>0 and payid>=" + pFrom + " and payid<=" + pTo + " and regno=" + regNo + "  group by regno";
            st = "select  count(totalIncome)  from member_payout where  totalIncome>0 and payid=" + payid + " and regno=" + regNo + "  group by regno";


            DataTable dt = objDUT.GetDataTable(st);

            payoutStatement Payout = new payoutStatement();
            if (dt.Rows.Count > 0)
            {
                Payout.pvIncome = "1";
            }
            else
            {
                Payout.pvIncome = "0";
            }




            PayoutList.Add(Payout);

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return PayoutList;
    }

    [WebMethod]
    public List<PayoutDeatils> getPayoutIncomePayidWise_weekly(string payid)
    {
        sdr = null;
        int pFrom = Convert.ToInt32(objDUT.GetScalar("select sPayFromPayid  from payout_settlement where sPayID=" + payid + "").ToString());
        int pTo = Convert.ToInt32(objDUT.GetScalar("select sPayToPayid  from payout_settlement where sPayID=" + payid + "").ToString());
        string st = null;
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();


        if (payid != "")
        {
            st = "select mp.regno, llpv=isnull(sum(mp.lpv),0),tds=isnull(sum(tdsamount),0),pc=isnull(sum(hamount),0), rpv=isnull(sum(mp.rpv),0), paidpv=isnull(sum(mp.paidpv),0), pvincome=isnull(sum(mp.PVIncome),0), singleLegIncome=isnull(sum(mp.singleLegIncome),0), singleLegdeduction=isnull(sum(mp.singleLegdeduction),0),LevelIncome=isnull(sum(mp.levelIncome),0), totalincome=(isnull(sum(mp.totalincome),0)-isnull(sum(mp.singleLegdeduction),0)),netpayble=(isnull(sum(mp.totalincome),0)-isnull(sum(mp.singleLegdeduction),0))-isnull(sum(mp.tdsamount),0)-isnull(sum(mp.hamount),0) from MEMBER_PAYOUT mp where mp.payid>='" + pFrom + "' and mp.payid<='" + pTo + "' group by regno having sum(mp.totalIncome)>0 order by mp.regno";

        }
        DataTable dt = objDUT.GetDataTable(st);
        foreach (DataRow row in dt.Rows)
        {
            PayoutDeatils Payout = new PayoutDeatils();
            Payout.regno = Convert.ToInt32(row["regno"].ToString());
            Payout.payid = objDUT.GetScalar("select (cast(spayid as varchar)+'->'+cast(convert(date,spaydate,103) as varchar))  from payout_settlement where spayid=" + payid + "").ToString(); //row["payid"].ToString();

            DataTable dtDetails = objDUT.GetDataTable("select (title+' '+fname+' '+isnull(lname,'')) as 'fullName', loginid ,mobile from member_master where regno=" + row["regNo"] + "");

            Payout.fullName = dtDetails.Rows[0]["fullname"].ToString();
            Payout.Loginid = dtDetails.Rows[0]["loginid"].ToString();
            Payout.Mobile = dtDetails.Rows[0]["mobile"].ToString();
            Payout.llpv = string.Format("{0:f}", row["llpv"]);
            Payout.rpv = string.Format("{0:f}", row["rpv"]);

            double cflpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(lpv),0)-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + pFrom + " and regno=" + row["regno"]).ToString());
            double cfrpv = Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(rpv),0)-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + pFrom + " and regno=" + row["regno"]).ToString());
            Payout.CFlpv = string.Format("{0:f}", cflpv);
            Payout.CFRpv = string.Format("{0:f}", cfrpv);

            Payout.paidpv = row["paidpv"].ToString();
            Payout.PVIncome = string.Format("{0:f}", row["PVIncome"]);

            Payout.singleLegIncome = string.Format("{0:f}", row["singleLegIncome"]);
            Payout.singlelegDed = string.Format("{0:f}", row["singleLegdeduction"]);
            Payout.totalincome = string.Format("{0:f}", row["totalincome"]);
            Payout.netpayble = string.Format("{0:f}", row["netpayble"]);
            Payout.tds = string.Format("{0:f}", row["tds"]);
            Payout.processingcharge = string.Format("{0:f}", row["pc"]);
            PayoutList.Add(Payout);
        }

        return PayoutList;
    }
    [WebMethod]
    public List<PayoutDeatils> getTopEarner(string payid)
    {
        sdr = null;
        int pFrom = Convert.ToInt32(objDUT.GetScalar("select sPayFromPayid  from payout_settlement where sPayID=" + payid + "").ToString());
        int pTo = Convert.ToInt32(objDUT.GetScalar("select sPayToPayid  from payout_settlement where sPayID=" + payid + "").ToString());
        string st = null;
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();
        if (payid != "")
        {
            st = "select mp.regno,totalincome=(isnull(sum(mp.totalincome),0)-isnull(sum(mp.singleLegdeduction),0)),netpayble=(isnull(sum(mp.totalincome),0)-isnull(sum(mp.singleLegdeduction),0))-isnull(sum(mp.tdsamount),0)-isnull(sum(mp.hamount),0) from member_payout mp where mp.payid>='" + pFrom + "' and mp.payid<='" + pTo + "' group by regno having sum(mp.totalIncome)>0 order by totalincome desc";

        }
        DataTable dt = objDUT.GetDataTable(st);
        foreach (DataRow row in dt.Rows)
        {
            PayoutDeatils Payout = new PayoutDeatils();
            Payout.regno = Convert.ToInt32(row["regno"].ToString());
            Payout.payid = objDUT.GetScalar("select (cast(spayid as varchar)+'->'+cast(convert(date,spaydate,103) as varchar))  from payout_settlement where spayid=" + payid + "").ToString(); //row["payid"].ToString();
            DataTable dtDetails = objDUT.GetDataTable("select (title+' '+fname+' '+isnull(lname,'')) as 'fullName', loginid ,mobile from member_master where regno=" + row["regNo"] + "");
            Payout.fullName = dtDetails.Rows[0]["fullname"].ToString();
            Payout.Loginid = dtDetails.Rows[0]["loginid"].ToString();
            Payout.totalincome = string.Format("{0:f}", row["totalincome"]);
            Payout.netpayble = string.Format("{0:f}", row["netpayble"]);
            PayoutList.Add(Payout);
            dtDetails.Dispose();
        }
        return PayoutList;
    }
    [WebMethod]
    public List<PayoutDeduct> getPayoutdeductionPayidWise(string payid, int regno)
    {
        sdr = null;
        List<PayoutDeduct> PayoutList = new List<PayoutDeduct>();

        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@payid", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(payid);
        param[1] = new SqlParameter("@regno", SqlDbType.Int);
        param[1].Value = Convert.ToInt32(regno);

        sdr = objDUT.GetDataReaderSP(param, "sp_payotdeduction");
        while (sdr.Read())
        {
            PayoutDeduct Payout = new PayoutDeduct();
            Payout.regno = Convert.ToInt32(sdr["regno"].ToString());
            Payout.Loginid = sdr["loginid"].ToString();
            Payout.payid = sdr["payid"].ToString();
            Payout.fullName = sdr["name"].ToString();
            Payout.totalincome = string.Format("{0:f}", sdr["TI"]);
            Payout.tdsrate = string.Format("{0:f}", sdr["TRDR"]);
            Payout.tdsamount = string.Format("{0:f}", sdr["TDSA"]);
            Payout.procesingrate = string.Format("{0:f}", sdr["HR"]);
            Payout.procesingamount = string.Format("{0:f}", sdr["HA"]);
            Payout.sld = string.Format("{0:f}", sdr["sld"]);
            Payout.lockamount = string.Format("{0:f}", sdr["Lockdebit"]);
            Payout.totaldeduction = string.Format("{0:f}", sdr["totaldeduction"]);
            Payout.netpayable = string.Format("{0:f}", sdr["netpayble"]);
            PayoutList.Add(Payout);
        }
        return PayoutList;
    }
    [WebMethod]
    public List<PayoutDeduct> getPayoutdeductionweekly(string payid)
    {
        sdr = null;
        List<PayoutDeduct> PayoutList = new List<PayoutDeduct>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@payid", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(payid);
        sdr = objDUT.GetDataReaderSP(param, "sp_payotdeductionWeekly");
        while (sdr.Read())
        {
            PayoutDeduct Payout = new PayoutDeduct();
            Payout.regno = Convert.ToInt32(sdr["regno"].ToString());
            Payout.Loginid = sdr["loginid"].ToString();
            Payout.fullName = sdr["name"].ToString();
            Payout.totalincome = string.Format("{0:f}", sdr["TI"]);
            Payout.tdsrate = string.Format("{0:0}", sdr["TRDR"]);
            Payout.tdsamount = string.Format("{0:f}", sdr["TDSA"]);
            Payout.procesingrate = string.Format("{0:0}", sdr["HR"]);
            Payout.procesingamount = string.Format("{0:f}", sdr["HA"]);

            Payout.lockamount = string.Format("{0:f}", sdr["Lockdebit"]);
            Payout.totaldeduction = string.Format("{0:f}", sdr["totaldeduction"]);
            Payout.netpayable = string.Format("{0:f}", sdr["netpayble"]);
            PayoutList.Add(Payout);
        }
        return PayoutList;
    }
   
    [WebMethod]
    public List<PayoutDeatils> getPayoutIncomeMWise_weekly(string payid)
    {
        sdr = null;
        int p = Convert.ToInt32(objDUT.GetScalar("select isnull(max(sPayID),0)  from payout_settlement").ToString());
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();

        DataTable dsde = new DataTable();
        DataTable dtC = new DataTable();
        dtC.Columns.Add(new DataColumn("regno", typeof(string)));
        dtC.Columns.Add(new DataColumn("payid", typeof(string)));
        dtC.Columns.Add(new DataColumn("fullName", typeof(string)));
        dtC.Columns.Add(new DataColumn("Loginid", typeof(string)));
        dtC.Columns.Add(new DataColumn("llpv", typeof(string)));
        dtC.Columns.Add(new DataColumn("rpv", typeof(string)));

        dtC.Columns.Add(new DataColumn("CFlpv", typeof(string)));
        dtC.Columns.Add(new DataColumn("CFRpv", typeof(string)));
        dtC.Columns.Add(new DataColumn("paidpv", typeof(string)));
        dtC.Columns.Add(new DataColumn("PVIncome", typeof(string)));
        dtC.Columns.Add(new DataColumn("singleLegIncome", typeof(string)));
        dtC.Columns.Add(new DataColumn("singlelegDed", typeof(string)));
        dtC.Columns.Add(new DataColumn("totalincome", typeof(string)));

        for (int i = p; i >= 1; i--)
        {
            sdr = null;
            int pFrom = Convert.ToInt32(objDUT.GetScalar("select sPayFromPayid  from payout_settlement where sPayID=" + i + "").ToString());
            int pTo = Convert.ToInt32(objDUT.GetScalar("select sPayToPayid  from payout_settlement where sPayID=" + i + "").ToString());
            string st = null;



            if (payid != "")
            {
                st = "select mp.regno, llpv=isnull(sum(mp.lpv),0), rpv=isnull(sum(mp.rpv),0), paidpv=isnull(sum(mp.paidpv),0), pvincome=isnull(sum(mp.PVIncome),0), singleLegIncome=isnull(sum(mp.singleLegIncome),0), singleLegdeduction=isnull(sum(mp.singleLegdeduction),0),LevelIncome=isnull(sum(mp.levelIncome),0), totalincome=(isnull(sum(mp.totalincome),0)-isnull(sum(mp.singleLegdeduction),0)) from MEMBER_PAYOUT mp, member_master mm where mp.regno=mm.regno and mm.loginid='" + payid + "' and mp.payid>='" + pFrom + "' and mp.payid<='" + pTo + "' group by mp.regno having sum(mp.totalIncome)>0 order by mp.regno";

            }
            DataTable dt = objDUT.GetDataTable(st);


            DataRow drC = dtC.NewRow();
            foreach (DataRow row in dt.Rows)
            {


                drC[0] = Convert.ToInt32(row["regno"].ToString());
                //   Payout.payid 
                drC[1] = objDUT.GetScalar("select (cast(spayid as varchar)+'->'+cast(convert(date,spaydate,103) as varchar))  from payout_settlement where spayid=" + i + "").ToString(); //row["payid"].ToString();

                DataTable dtDetails = objDUT.GetDataTable("select (title+' '+fname+' '+isnull(lname,'')) as 'fullName', loginid from member_master where regno=" + row["regNo"] + "");

                // 
                drC[2] = dtDetails.Rows[0]["fullname"].ToString();
                // 
                drC[3] = dtDetails.Rows[0]["loginid"].ToString();

                // 
                drC[4] = string.Format("{0:f}", row["llpv"]);
                // 
                drC[5] = string.Format("{0:f}", string.Format("{0:f}", row["rpv"]));

                // double cflpv =
                drC[6] = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(lpv),0)-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + pFrom + " and regno=" + row["regno"])));
                //  double cfrpv = 
                drC[7] = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select (isnull(sum(rpv),0)-((isnull(sum(paidpv),0)+ isnull(sum(flushpv),0)))) from member_payout where payid<" + pFrom + " and regno=" + row["regno"])));
                //  = string.Format("{0:f}", cflpv);
                //Payout.CFRpv = string.Format("{0:f}", cfrpv);

                //   
                drC[8] = string.Format("{0:f}", row["paidpv"]);
                //   
                drC[9] = string.Format("{0:f}", row["PVIncome"]);

                //  
                drC[10] = string.Format("{0:f}", row["singleLegIncome"]);
                //  = 
                drC[11] = string.Format("{0:f}", row["singleLegdeduction"]);
                //  = 
                drC[12] = string.Format("{0:f}", row["totalincome"]);


                dtDetails.Dispose();
            }
            if (dt.Rows.Count > 0)
            {
                dtC.Rows.Add(drC);
            }


        }

        foreach (DataRow rows in dtC.Rows)
        {
            PayoutDeatils Payout = new PayoutDeatils();
            Payout.regno = Convert.ToInt32(rows["regno"].ToString());
            Payout.payid = rows["payid"].ToString();
            Payout.fullName = rows["fullName"].ToString();
            Payout.Loginid = rows["Loginid"].ToString();
            Payout.llpv = rows["llpv"].ToString();
            Payout.rpv = rows["rpv"].ToString();
            Payout.CFlpv = rows["CFlpv"].ToString();
            Payout.CFRpv = rows["CFRpv"].ToString();
            Payout.paidpv = rows["paidpv"].ToString();
            Payout.PVIncome = rows["PVIncome"].ToString();
            Payout.singleLegIncome = rows["singleLegIncome"].ToString();
            Payout.singlelegDed = rows["singlelegDed"].ToString();
            Payout.totalincome = rows["totalincome"].ToString();
            PayoutList.Add(Payout);
        }
        return PayoutList;
    }
    [WebMethod]
    public List<inventorylist> getInventlist(string Company, string Category, string dinomation, string value, string condition)
    {
        List<inventorylist> MemberSearchlist = new List<inventorylist>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[6];
            param[0] = new SqlParameter("@catalogid", SqlDbType.Int);
            param[0].Value = Convert.ToInt32(Company);
            param[1] = new SqlParameter("@categoryid", SqlDbType.Int);
            param[1].Value = Convert.ToInt32(Category);
            param[2] = new SqlParameter("@dinomination", SqlDbType.Money);
            param[2].Value = Convert.ToDouble(dinomation);
            param[3] = new SqlParameter("@value", SqlDbType.Int);
            param[3].Value = Convert.ToInt32(value);
            param[4] = new SqlParameter("@type", SqlDbType.VarChar, 30);
            param[4].Value = "query";
            param[5] = new SqlParameter("@condition", SqlDbType.Int);
            param[5].Value = Convert.ToInt32(condition);
            sdr = objDUT.GetDataReaderSP(param, "sp_getinventory");
            while (sdr.Read())
            {
                inventorylist invtry = new inventorylist();
                invtry.mpid = Convert.ToInt32(sdr["pmid"].ToString());
                invtry.catalogname = sdr["catalogname"].ToString();
                invtry.categoryname = sdr["categoryname"].ToString();
                invtry.Totalvaue = string.Format("{0:0}", sdr["totalvalue"]);
                invtry.deliverypending = sdr["deliverypending"].ToString();
                invtry.dinomation = Convert.ToDouble(sdr["dinomation"].ToString());
                invtry.stockvalue = Convert.ToInt32(sdr["qtyinstock"].ToString());
                invtry.ordervalue = Convert.ToInt32(sdr["qtyonorder"].ToString());
                invtry.inhandvalue = Convert.ToInt32(sdr["qtyinhand"].ToString());

                MemberSearchlist.Add(invtry);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
            LogException.WriteToLog(exce);
        }
        return MemberSearchlist;
    }
    [WebMethod]
    public List<inventorylist> GetDinomation(int pmid)
    {
        sdr = null;
        string Query = null;
        List<inventorylist> Lotlist = new List<inventorylist>();
        if (pmid <= 0)
        {
            Query = "select pmid,dinomation from product_master";
        }
        else
        {
            Query = "select pmid,dinomation from product_master where mpid=" + pmid + "";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            inventorylist LotItem = new inventorylist();
            LotItem.mpid = Convert.ToInt32(sdr["pmid"].ToString());
            LotItem.dinomation = Convert.ToDouble(sdr["dinomation"].ToString());

            Lotlist.Add(LotItem);
        }
        return Lotlist;
    }

  
    [WebMethod(EnableSession = true)]
    public string setRegnoAmt(string regno, string amt)
    {
        Session["totalregno"] = regno;
        Session["totalamount"] = amt;
        return "Yes";
    }
    [WebMethod]
    public List<payoutdetails> getPayoutpaymentlist(int payid)
    {
        sdr = null;
        string st = null;

        List<payoutdetails> Requestlist = new List<payoutdetails>();
        try
        {
            if (payid > 0)
            {
                st = "Select *,status=case when lot_status=1 then 'Settlement' else 'Pending' end from Paymentlot_master where lid=" + payid + " order by lid desc";
            }
            else
            {
                st = "Select *,status=case when lot_status=1 then 'Settlement' else 'Pending' end from Paymentlot_master order by lid desc";
            }
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                payoutdetails listv = new payoutdetails();
                listv.lid = Convert.ToInt32(sdr["lid"].ToString());
                listv.batchno = string.Format("{0:0}", sdr["LotNo"]);
                listv.noofmember = sdr["M_count"].ToString();
                if (sdr["LotStartDate"].ToString() == "")
                {
                    listv.batchdate = "N/A";
                }
                else
                {
                    listv.batchdate = Convert.ToDateTime(sdr["LotStartDate"]).ToString("dd/MM/yyyy");// sdr["LotStartDate"].ToString();
                }
                if (sdr["LotConfirmDate"].ToString() == "")
                {
                    listv.batchconfdate = "N/A";
                }
                else
                {
                    listv.batchconfdate = Convert.ToDateTime(sdr["LotConfirmDate"]).ToString("dd/MM/yyyy");//sdr["LotConfirmDate"].ToString();
                }
                listv.paymentmode = sdr["paymentMode"].ToString();
                listv.bankname = sdr["BankName"].ToString();
                listv.refno = sdr["RefNo"].ToString();
                listv.netpayable = string.Format("{0:f}", sdr["Amount"]);
                listv.export = sdr["lid"].ToString();
                listv.paysettlement = sdr["status"].ToString();
                listv.lotstatus = Convert.ToInt32(sdr["lot_status"]);
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }
    [WebMethod]
    public List<payoutdetails> getPayoutlist(int payid)
    {
        sdr = null;
        string st = null;
        List<payoutdetails> Requestlist = new List<payoutdetails>();
        try
        {
            if (payid > 0)
            {
                st = "select mp.*,m.corebank,m.accountno,m.branchcode,m.ifsccode,stdate=case when isnull(convert(varchar,mp.lotstartdate,103),'')='' or isnull(convert(varchar,mp.lotstartdate,103),'NULL')='' then isnull(convert(varchar,mp.lotstartdate,103),'N/A') else isnull(convert(varchar,mp.lotstartdate,103),'N/A') end,confirmdate=case when isnull(convert(varchar,mp.lotconfirmdate,103),'')='' or isnull(convert(varchar,mp.lotconfirmdate,103),'NULL')='' then isnull(convert(varchar,mp.lotconfirmdate,103),'N/A') else isnull(convert(varchar,mp.lotconfirmdate,103),'N/A') end ,total=(case when (select isnull(sum(credit),0) from member_account where trstatus=1 and transtype<>'Return' and regno=mp.regno)-(select isnull(sum(debit),0) from member_account where trstatus in(0,1) and regno=mp.regno)>0 then (select isnull(sum(credit),0) from member_account where trstatus=1 and transtype<>'Return' and regno=mp.regno)-(select isnull(sum(debit),0) from member_account where trstatus in(0,1) and regno=mp.regno) else 0 end),status=case when mp.status=1 then 'Transfered' when mp.status=2 then 'Return' else 'Pending' end,m.loginid,name=m.fname+' '+isnull(m.lname,''),mob=isnull(m.mobile,'') from member_payment mp,member_master m where mp.regno=m.regno and mp.lid=" + payid + " order by mp.regno desc";
            }
            else
            {
                st = "select mp.*,m.corebank,m.accountno,m.branchcode,m.ifsccode,status=case when mp.status=1 then 'Transfered' when mp.status=2 then 'Return' else 'Pending' end,m.loginid,name=m.fname+' '+isnull(m.lname,''),mob=isnull(m.mobile,''),stdate=case when isnull(convert(varchar,mp.lotstartdate,103),'')='' or isnull(convert(varchar,mp.lotstartdate,103),'NULL')='' then isnull(convert(varchar,mp.lotstartdate,103),'N/A') else isnull(convert(varchar,mp.lotstartdate,103),'N/A') end,confirmdate=case when isnull(convert(varchar,mp.lotconfirmdate,103),'')='' or isnull(convert(varchar,mp.lotconfirmdate,103),'NULL')='' then isnull(convert(varchar,mp.lotconfirmdate,103),'N/A') else isnull(convert(varchar,mp.lotconfirmdate,103),'N/A') end,total=(case when (select isnull(sum(credit),0) from member_account where trstatus=1 and transtype<>'Return' and regno=mp.regno)-(select isnull(sum(debit),0) from member_account where trstatus in(0,1) and regno=mp.regno)>0 then (select isnull(sum(credit),0) from member_account where trstatus=1 and transtype<>'Return' and regno=mp.regno)-(select isnull(sum(debit),0) from member_account where trstatus in(0,1) and regno=mp.regno) else 0 end) from member_payment mp,member_master m where mp.regno=m.regno order by mp.regno desc";
            }
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                payoutdetails listv = new payoutdetails();
                listv.lid = Convert.ToInt32(sdr["lid"].ToString());
                listv.regno = Convert.ToInt32(sdr["regno"].ToString());
                listv.loginid = sdr["loginid"].ToString();
                listv.name = sdr["name"].ToString();
                listv.mobile = sdr["mob"].ToString();
                listv.noofmember = sdr["M_count"].ToString();
                listv.batchdate = sdr["stdate"].ToString();
                listv.batchconfdate = sdr["confirmdate"].ToString();
                listv.paymentmode = sdr["paymentMode"].ToString();
                listv.bankname = sdr["corebank"].ToString();
                listv.accountno = sdr["accountno"].ToString();
                listv.branchcode = sdr["branchcode"].ToString();
                listv.ifsccode = sdr["ifsccode"].ToString();
                listv.refno = sdr["RefNo"].ToString();
                listv.netpayable = string.Format("{0:f}", sdr["Amount"]);
                listv.totalamont = string.Format("{0:f}", sdr["total"]);
                listv.export = sdr["lid"].ToString();
                listv.paysettlement = sdr["status"].ToString();
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }
    [WebMethod]
    public string getpayconfirm(int payid, string regno, string amt)
    {
        string returnValue = string.Empty;
        try
        {
            SqlParameter[] p = new SqlParameter[4];
            p[0] = new SqlParameter("@regno", SqlDbType.VarChar, 5000);
            p[0].Value = regno;
            p[1] = new SqlParameter("@amount", SqlDbType.VarChar, 10000);
            p[1].Value = amt;
            p[2] = new SqlParameter("@lid", SqlDbType.Int, 4);
            p[2].Value = payid;
            p[3] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[3].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(p, "sp_lotpaymentconfirm").ToString();

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;

    }
    [WebMethod]
    public string updatepaymenttransactionno(int lid, string transactionno, string transactiondate)
    {
        string returnValue = string.Empty;
        try
        {
            SqlParameter[] p = new SqlParameter[4];
            p[0] = new SqlParameter("@transactionno", SqlDbType.VarChar, 100);
            p[0].Value = transactionno;
            p[1] = new SqlParameter("@transactiondate", SqlDbType.VarChar, 50);
            p[1].Value = transactiondate;
            p[2] = new SqlParameter("@lid", SqlDbType.Int, 4);
            p[2].Value = lid;
            p[3] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[3].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(p, "sp_updatetransactionno").ToString();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;
    }
    [WebMethod]
    public List<TDS> Get_tdsReport_PayoutWise(string payid)
    {

        string regno = string.Empty;
        List<TDS> TDS_details = new List<TDS>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@payid", SqlDbType.VarChar, 50);
        param[0].Value = payid;
        sdr = objDUT.GetDataReaderSP(param, "Sp_GetTDS_Pay");
        while (sdr.Read())
        {
            TDS TDS_Report = new TDS();
            TDS_Report.PayNo = sdr.GetString(0);
            TDS_Report.loginid = sdr.GetString(1);
            TDS_Report.total = sdr.GetDecimal(2);
            TDS_Report.tdsRate = Convert.ToDouble(sdr.GetDecimal(3));
            TDS_Report.tds = sdr.GetDecimal(4);
            TDS_details.Add(TDS_Report);
        }
        return TDS_details;
    }
    [WebMethod]
    public List<TDS> Get_tdsReport_weekly(string payid)
    {

        string regno = string.Empty;
        List<TDS> TDS_details = new List<TDS>();
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@payid", SqlDbType.VarChar, 50);
        param[0].Value = payid;
        sdr = objDUT.GetDataReaderSP(param, "Sp_GetTDS_Weekly");
        while (sdr.Read())
        {
            TDS TDS_Report = new TDS();
            TDS_Report.loginid = sdr.GetString(0);
            TDS_Report.PayNo = sdr.GetString(1);
            TDS_Report.total = sdr.GetDecimal(2);
            TDS_Report.tdsRate = Convert.ToDouble(sdr.GetDecimal(3));
            TDS_Report.tds = sdr.GetDecimal(4);
            TDS_details.Add(TDS_Report);
        }
        return TDS_details;
    }
    [WebMethod]
    public List<TDS> Get_tdsReportSummary()
    {
        List<TDS> TDS_details = new List<TDS>();
        sdr = objDUT.GetDataReaderSP("Sp_GetTDSSuumary");
        while (sdr.Read())
        {
            TDS TDS_Report = new TDS();
            TDS_Report.Payid1 = sdr["payid"].ToString();
            TDS_Report.total = Convert.ToDecimal(sdr["amount"].ToString());
            TDS_Report.tdsRate = Convert.ToDouble(sdr["tdsrate"].ToString());
            TDS_Report.tds = Convert.ToDecimal(sdr["TDS"].ToString());
            TDS_Report.transdate = string.Format("{0:dd/MM/yyyy}", sdr["transdate"]);
            TDS_details.Add(TDS_Report);
        }
        return TDS_details;
    }
    protected DateTime gDate(string d)
    {
        string[] s = d.Split('/');
        DateTime dd = Convert.ToDateTime(s[1] + "/" + s[0] + "/" + s[2]);
        return dd;
    }
    //[WebMethod]
    //public List<Contest> GetOrangeReport(string loginid, string fromDate, string toDate, string condition, string amount)
    //{
    //    List<Contest> contestvalue = new List<Contest>();
    //    long regno = objUT.GetRegistrationNo(loginid);
    //    sdr = null;
    //    SqlParameter[] param = new SqlParameter[5];
    //    param[0] = new SqlParameter("@mregno", SqlDbType.VarChar, 10);
    //    param[0].Value = regno;
    //    param[1] = new SqlParameter("@fromDate", SqlDbType.DateTime);
    //    if (fromDate == "")
    //    {
    //        param[1].Value = "01-01-1991";
    //    }
    //    else
    //    {
    //        param[1].Value = gDate(fromDate);
    //    }
    //    param[2] = new SqlParameter("@toDate", SqlDbType.DateTime);
    //    if (toDate == "")
    //    {
    //        param[2].Value = gDate(toDate); //Convert.ToDateTime(IndianTime.GetIndianTime());
    //    }
    //    else
    //    {
    //        param[2].Value = gDate(toDate).AddDays(1);
    //    }
    //    param[3] = new SqlParameter("@condition", SqlDbType.Int, 4);
    //    param[3].Value = Convert.ToInt32(condition);
    //    param[4] = new SqlParameter("@amount", SqlDbType.Money);
    //    if (amount == "")
    //    {
    //        param[4].Value = Convert.ToDouble(0);
    //    }
    //    else
    //    {
    //        param[4].Value = Convert.ToDouble(amount);
    //    }

    //    sdr = objDUT.GetDataReaderSP(param, "contest_search");
    //    while (sdr.Read())
    //    {
    //        double actual = 0;
    //        Contest contestreport = new Contest();
    //        contestreport.loginid = sdr["loginid"].ToString();
    //        contestreport.Active = sdr["Active"].ToString();
    //        contestreport.name = sdr["name"].ToString();
    //        contestreport.date = string.Format("{0:f}", sdr["pbv"]);
    //        contestreport.left = string.Format("{0:f}", sdr["lpv"]);
    //        contestreport.rbv = string.Format("{0:f}", sdr["rbv"]);
    //        contestreport.trbv = "0";
    //        contestreport.right = string.Format("{0:f}", sdr["rpv"]);
    //        contestreport.gbv = string.Format("{0:0}", sdr["gbv"]);
    //        if (Convert.ToDouble(sdr["rpv"].ToString()) != 0 && Convert.ToDouble(sdr["lpv"].ToString()) != 0)
    //        {
    //            if (Convert.ToDouble(sdr["rpv"].ToString()) > Convert.ToDouble(sdr["lpv"].ToString()))
    //            {
    //                actual = Convert.ToDouble(sdr["lpv"]) / 1000;
    //            }
    //            else
    //            {
    //                actual = Convert.ToDouble(sdr["rpv"]) / 1000;
    //            }
    //        }
    //        else
    //        {
    //            actual = 0;
    //        }
    //        contestreport.rp = string.Format("{0:f}", actual);
    //        contestvalue.Add(contestreport);
    //    }
    //    sdr.Dispose();
    //    return contestvalue;
    //}
    [WebMethod]
    public List<Contest> GetOrangeReport(string loginid, string fromDate, string toDate, string condition, string amount)
    {
        List<Contest> contestvalue = new List<Contest>();
        long regno = objUT.GetRegistrationNo(loginid);
        sdr = null;
        SqlParameter[] param = new SqlParameter[5];
        param[0] = new SqlParameter("@mregno", SqlDbType.VarChar, 10);
        param[0].Value = regno;
        param[1] = new SqlParameter("@fromDate", SqlDbType.DateTime);
        if (fromDate == "")
        {
            param[1].Value = "01-01-1991";
        }
        else
        {
            param[1].Value = gDate(fromDate);
        }
        param[2] = new SqlParameter("@toDate", SqlDbType.DateTime);
        if (toDate == "")
        {
            param[2].Value = gDate(toDate); //Convert.ToDateTime(IndianTime.GetIndianTime());
        }
        else
        {
            param[2].Value = gDate(toDate).AddDays(1);
        }
        param[3] = new SqlParameter("@condition", SqlDbType.Int, 4);
        param[3].Value = Convert.ToInt32(condition);
        param[4] = new SqlParameter("@amount", SqlDbType.Money);
        if (amount == "")
        {
            param[4].Value = Convert.ToDouble(0);
        }
        else
        {
            param[4].Value = Convert.ToDouble(amount);
        }
        DataTable dt = objDUT.GetDataTableSP(param, "contest_search");
        if (dt.Rows.Count > 0)
        {
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                double actual = 0;
                Contest contestreport = new Contest();
                contestreport.loginid = dt.Rows[i]["loginid"].ToString();// sdr["loginid"].ToString();
                contestreport.Active = dt.Rows[i]["Active"].ToString();//sdr["Active"].ToString();
                contestreport.name = dt.Rows[i]["name"].ToString();//sdr["name"].ToString();
                contestreport.date = string.Format("{0:f}", dt.Rows[i]["pbv"]);
                contestreport.left = string.Format("{0:f}", dt.Rows[i]["lpv"]);
                contestreport.rbv = string.Format("{0:f}", dt.Rows[i]["rbv"]);
                contestreport.trbv = string.Format("{0:f}", objDUT.GetScalar("exec usp_repbussiness " + dt.Rows[i]["regno"].ToString() + ",'" + gDate(fromDate) + "','" + gDate(toDate).AddDays(1) + "'"));
                contestreport.right = string.Format("{0:f}", dt.Rows[i]["rpv"]);
                contestreport.gbv = string.Format("{0:0}", dt.Rows[i]["gbv"]);
                if (Convert.ToDouble(dt.Rows[i]["rpv"]) != 0 && Convert.ToDouble(dt.Rows[i]["lpv"]) != 0)
                {
                    if (Convert.ToDouble(dt.Rows[i]["rpv"]) > Convert.ToDouble(dt.Rows[i]["lpv"]))
                    {
                        actual = Convert.ToDouble(dt.Rows[i]["lpv"]) / 1000;
                    }
                    else
                    {
                        actual = Convert.ToDouble(dt.Rows[i]["rpv"]) / 1000;
                    }
                }
                else
                {
                    actual = 0;
                }
                contestreport.rp = string.Format("{0:f}", actual);
                contestvalue.Add(contestreport);
            }
        }
        //sdr.Dispose();
        return contestvalue;
    }
    [WebMethod]
    public int Checkpaymentmode(string lid)
    {
        int res = 1;
        try
        {
            string mode = Convert.ToString(objDUT.GetScalar("Select paymentmode from paymentlot_master where lid='" + lid + "'"));
            if (mode == "Bank Transfer")
            {
                res = 0;
            }
            else
            {
                res = 1;
            }
        }
        catch (Exception excep)
        {
            res = 1;
        }
        return res;
    }
    [WebMethod]
    public List<RewardO> RewardForOgrahak(string loginid)
    {
        List<RewardO> RewardOReport = new List<RewardO>();
        long regno = objUT.GetRegistrationNo(loginid);
        long t = 0;
        double remainingPoint = 0;
        if (regno == 0)
        {
            RewardO RewardO = new RewardO();
            RewardO.error = "Wrong";
            RewardOReport.Add(RewardO);
            return RewardOReport;
        }

        sdr = null;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 10);
        param[0].Value = regno;
        sdr = objDUT.GetDataReaderSP(param, "GetReward");
        // DataTable dt = objDUT.GetDataTableSP(param, "GetOReward");
        try
        {
            while (sdr.Read())
            {
                RewardO RewardO = new RewardO();
                RewardO.rlevelO = sdr["rlevel"].ToString();
                RewardO.targetpointO = string.Format("{0:f}", Convert.ToDouble(sdr["rewardpt"].ToString()));
                t = t + Convert.ToInt64(Convert.ToDouble(sdr["rewardpoint"].ToString()));
                RewardO.totaltargetpointO = string.Format("{0:f}", Convert.ToDouble(t));
                RewardO.RPleftO = string.Format("{0:f}", Convert.ToDouble(sdr["lpv"].ToString()));
                RewardO.RPrightO = string.Format("{0:f}", Convert.ToDouble(sdr["rpv"].ToString()));
                RewardO.RpachivedO = string.Format("{0:f}", Convert.ToDouble(sdr["apv"].ToString()));
                remainingPoint = Convert.ToDouble(t) - Convert.ToDouble(sdr["apv"].ToString());
                if (remainingPoint < 0)
                {
                    remainingPoint = 0;
                }
                RewardO.RpRemainingO = string.Format("{0:f}", Convert.ToDouble(remainingPoint));
                RewardO.RPtotalO = sdr["noofdays"].ToString();
                RewardO.RPdRemaininigO = sdr["remainingdays"].ToString();
                RewardO.RPgiftO = sdr["gift"].ToString();
                RewardO.RPstatusO = sdr["cstatus"].ToString();
                if (RewardO.RPstatusO == "Qualified")
                {
                    RewardO.colorclass = "success";
                }
                if (RewardO.RPstatusO == "Under Process")
                {
                    RewardO.colorclass = "important";
                }
                RewardOReport.Add(RewardO);
            }
        }
        catch (Exception ex)
        {

        }
        sdr.Dispose();
        return RewardOReport;
    }
    [WebMethod]
    public List<PayoutSummaryMIS> getPayoutSummaryMIS(string payid)
    {

        List<PayoutSummaryMIS> PayoutSummaryMIS = new List<PayoutSummaryMIS>();
        //try
        //{

        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@payid", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(payid);
        DataTable dt = objDUT.GetDataTableSP(param, "SP_GetPayoutSummaryMIS");
        foreach (DataRow row in dt.Rows)
        {
            PayoutSummaryMIS Payout_Summary = new PayoutSummaryMIS();
            Payout_Summary.PayoutNo = row["payID"].ToString();
            Payout_Summary.PayoutFrom = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(row["payfrom"].ToString()));
            Payout_Summary.PayoutTo = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(row["payto"].ToString()));
            Payout_Summary.PayoutDate = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(row["paydate"].ToString()));
            Payout_Summary.TotalKycGrahak = row["KYCMember"].ToString();
            Payout_Summary.ActiveGrahak = row["TotalActive"].ToString();
            //-------------New Pink
            Payout_Summary.NewPink = row["TotalActive"].ToString();
            Payout_Summary.TotalPink = row["TotalActive"].ToString();
            Payout_Summary.RetailAmountPink = String.Format("{0:f}", Convert.ToDouble(row["Amount"].ToString()));
            Payout_Summary.RetailITVPink = string.Format("{0:f}", Convert.ToDouble(row["ITV"].ToString()));

            ////-------------New Orange
            //Payout_Summary.NewOrange = row["orangeMember"].ToString();
            //Payout_Summary.TotalOrange = row["orangeMember"].ToString();
            //Payout_Summary.RetailAmountOrange = string.Format("{0:f}", Convert.ToDouble(row["orangeamount"].ToString()));
            //Payout_Summary.RetailITVOrange = string.Format("{0:f}", Convert.ToDouble(row["orangeBV"].ToString()));

            ////-------------New Green
            //Payout_Summary.NewGreen = row["greenMember"].ToString();
            //Payout_Summary.TotalGreen = row["greenMember"].ToString();
            //Payout_Summary.RetailAmountGreen = string.Format("{0:f}", Convert.ToDouble(row["greenAmount"].ToString()));
            //Payout_Summary.RetailITVGreen = string.Format("{0:f}", Convert.ToDouble(row["greenBV"].ToString()));

            ////-------------New Blue
            //Payout_Summary.NewBlue = row["blueMember"].ToString();
            //Payout_Summary.TotalBlue = row["blueMember"].ToString();
            //Payout_Summary.RetailAmountBlue = string.Format("{0:f}", Convert.ToDouble(row["blueAmount"].ToString()));
            //Payout_Summary.RetailITVBlue = string.Format("{0:f}", Convert.ToDouble(row["blueBV"].ToString()));

            ////--------------Total Value

            Payout_Summary.Total = string.Format("{0:f}", Convert.ToDouble(row["TotalAmount"].ToString()));
            Payout_Summary.TotalITV = string.Format("{0:f}", Convert.ToDouble(row["TotalITV"].ToString()));

            ////--------------TMI Orange
            //if (Convert.ToInt32(payid) == 1)
            //{
            //    Payout_Summary.BFTMIO = string.Format("{0:f}", Convert.ToDouble(0));
            //}
            //else
            //{
            //    Payout_Summary.BFTMIO = string.Format("{0:f}", (objDUT.GetScalar("select isnull(orangeBufferSaved,0) from payout where payid=" + payid + "-1")));
            //}
            //Payout_Summary.ITVTMIO = string.Format("{0:f}", Convert.ToDouble(row["orangeBV"].ToString()));
            //Payout_Summary.ITVPTMIO = string.Format("{0:f}", Convert.ToDouble(row["orangeBufferCollected"].ToString()));
            //Payout_Summary.TotalTMIO = string.Format("{0:f}", Convert.ToDouble(Payout_Summary.BFTMIO) + Convert.ToDouble(Payout_Summary.ITVPTMIO));
            //Payout_Summary.MatchedTMIO = string.Format("{0:f}", Convert.ToDouble(row["MatchedTMIO"].ToString()));
            //Payout_Summary.RateTMIO = string.Format("{0:f}", Convert.ToDouble(row["RateTMIO"].ToString()));
            //Payout_Summary.WOTrimTMIO = string.Format("{0:f}", Convert.ToDouble(row["WOTrimTMIO"].ToString()));
            //Payout_Summary.WTrimTMIO = string.Format("{0:f}", Convert.ToDouble(row["WTrimTMIO"].ToString()));
            //Payout_Summary.CFTMIO = string.Format("{0:f}", Convert.ToDouble(row["CFTMIO"].ToString()));
            //Payout_Summary.QualifierTMIO = string.Format("{0:0}", Convert.ToDouble(row["QualifierTMIO"].ToString()));

            ////--------------TMI Green
            //if (Convert.ToInt32(payid) == 1)
            //{
            //    Payout_Summary.BFTMIG = string.Format("{0:f}", Convert.ToDouble(0));
            //}
            //else
            //{
            //    Payout_Summary.BFTMIG = string.Format("{0:f}", (objDUT.GetScalar("select isnull(greenBufferCollected,0) from payout where payid=" + payid + "-1")));
            //}
            //Payout_Summary.ITVTMIG = string.Format("{0:f}", Convert.ToDouble(row["greenBV"].ToString()));
            //Payout_Summary.ITVPTMIG = string.Format("{0:f}", Convert.ToDouble(row["greenBufferCollected"].ToString()));
            //Payout_Summary.TotalTMIG = string.Format("{0:f}", Convert.ToDouble(Payout_Summary.BFTMIG) + Convert.ToDouble(Payout_Summary.ITVPTMIG));
            //Payout_Summary.MatchedTMIG = string.Format("{0:f}", Convert.ToDouble(row["MatchedTMIG"].ToString()));
            //Payout_Summary.RateTMIG = string.Format("{0:f}", Convert.ToDouble(row["RateTMIG"].ToString()));
            //Payout_Summary.WOTrimTMIG = string.Format("{0:f}", Convert.ToDouble(row["WOTrimTMIG"].ToString()));
            //Payout_Summary.WTrimTMIG = string.Format("{0:f}", Convert.ToDouble(row["WTrimTMIG"].ToString()));
            //Payout_Summary.CFTMIG = string.Format("{0:f}", Convert.ToDouble(row["CFTMIG"].ToString()));
            //Payout_Summary.QualifierTMIG = string.Format("{0:0}", Convert.ToDouble(row["QualifierTMIG"].ToString()));

            ////--------------TMI Blue
            //if (Convert.ToInt32(payid) == 1)
            //{
            //    Payout_Summary.BFTMIB = string.Format("{0:f}", Convert.ToDouble(0));
            //}
            //else
            //{
            //    Payout_Summary.BFTMIB = string.Format("{0:f}", (objDUT.GetScalar("select isnull(blueBufferSaved,0) from payout where payid=" + payid + "-1")));
            //}
            //Payout_Summary.ITVTMIB = string.Format("{0:f}", Convert.ToDouble(row["blueBV"].ToString()));
            //Payout_Summary.ITVPTMIB = string.Format("{0:f}", Convert.ToDouble(row["blueBufferCollected"].ToString()));
            //Payout_Summary.TotalTMIB = string.Format("{0:f}", Convert.ToDouble(Payout_Summary.BFTMIB) + Convert.ToDouble(Payout_Summary.ITVPTMIB));
            //Payout_Summary.MatchedTMIB = string.Format("{0:f}", Convert.ToDouble(row["MatchedTMIB"].ToString()));
            //Payout_Summary.RateTMIB = string.Format("{0:f}", Convert.ToDouble(row["RateTMIB"].ToString()));
            //Payout_Summary.WOTrimTMIB = string.Format("{0:f}", Convert.ToDouble(row["WOTrimTMIB"].ToString()));
            //Payout_Summary.WTrimTMIB = string.Format("{0:f}", Convert.ToDouble(row["WTrimTMIB"].ToString()));
            //Payout_Summary.CFTMIB = string.Format("{0:f}", Convert.ToDouble(row["CFTMIB"].ToString()));
            //Payout_Summary.QualifierTMIB = string.Format("{0:0}", Convert.ToDouble(row["QualifierTMIB"].ToString()));

            ////--------------LB

            //Payout_Summary.LBmonth = "";
            //Payout_Summary.LBBF = string.Format("{0:f}", Convert.ToDouble(row["LBBF"].ToString()));
            //Payout_Summary.LBITV = string.Format("{0:f}", Convert.ToDouble(row["TotalITV"].ToString()));
            //Payout_Summary.LBITVP = string.Format("{0:f}", Convert.ToDouble(row["LBITVP"].ToString()));
            //Payout_Summary.LBTotal = string.Format("{0:f}", Convert.ToDouble(row["LBTotal"].ToString()));
            //Payout_Summary.LBQualifier = string.Format("{0:0}", Convert.ToDouble(row["LBQualifier"].ToString()));
            //Payout_Summary.LBDistributed = string.Format("{0:f}", Convert.ToDouble(row["LBDistributed"].ToString()));
            //Payout_Summary.LBCF = string.Format("{0:f}", Convert.ToDouble(Payout_Summary.LBTotal) - Convert.ToDouble(Payout_Summary.LBDistributed));
            ////--------------SPI
            //Payout_Summary.SPImonth = "";
            //Payout_Summary.SPIBF = string.Format("{0:f}", Convert.ToDouble(row["SPIBF"].ToString()));
            //Payout_Summary.SPIITV = string.Format("{0:f}", Convert.ToDouble(row["TotalITV"].ToString()));
            //Payout_Summary.SPIITVP = string.Format("{0:f}", Convert.ToDouble(row["SPIITVP"].ToString()));
            //Payout_Summary.SPITotal = string.Format("{0:f}", Convert.ToDouble(row["SPITotal"].ToString()));
            //Payout_Summary.SPIQualifier = string.Format("{0:0}", Convert.ToDouble(row["SPIQualifier"].ToString()));
            //Payout_Summary.SPIDistributed = string.Format("{0:f}", Convert.ToDouble(row["SPIDistributed"].ToString()));
            //Payout_Summary.SPICF = string.Format("{0:f}", Convert.ToDouble(Payout_Summary.SPITotal) - Convert.ToDouble(Payout_Summary.SPIDistributed));
            ////--------------Reward
            //Payout_Summary.RWDmonth = "";
            //Payout_Summary.RWDBF = string.Format("{0:f}", Convert.ToDouble(row["RWDBF"].ToString()));
            //Payout_Summary.RWDITV = string.Format("{0:f}", Convert.ToDouble(row["TotalITV"].ToString()));
            //Payout_Summary.RWDITVP = string.Format("{0:f}", Convert.ToDouble(row["RWDITVP"].ToString()));
            //Payout_Summary.RWDTotal = string.Format("{0:f}", Convert.ToDouble(row["RWDTotal"].ToString()));
            //Payout_Summary.RWDQualifier = string.Format("{0:0}", Convert.ToDouble(row["RWDQualifier"].ToString()));
            //Payout_Summary.RWDDistributed = string.Format("{0:f}", Convert.ToDouble(row["RWDDistributed"].ToString()));
            Payout_Summary.RWDCF = string.Format("{0:f}", Convert.ToDouble(row["TA"].ToString()));

            ////--------------Account Summary

            Payout_Summary.AccSummTMI = string.Format("{0:f}", Convert.ToDouble(row["PVincome"].ToString()));
            //Payout_Summary.totalme = string.Format("{0:f}", Convert.ToDouble(row["totalme"].ToString()));
            //Payout_Summary.AccSummRB = string.Format("{0:f}", Convert.ToDouble(row["AccSummRB"].ToString()));
            Payout_Summary.AccSummLB = string.Format("{0:f}", Convert.ToDouble(row["LI"].ToString()));
            Payout_Summary.AccSummSPI = string.Format("{0:f}", Convert.ToDouble(row["SLI"].ToString()));
            Payout_Summary.AccSummHC = string.Format("{0:f}", Convert.ToDouble(row["pc"].ToString()));
            Payout_Summary.AccSummLRWorth = string.Format("{0:f}", Convert.ToDouble(row["r"].ToString()));
            Payout_Summary.paidpvg = string.Format("{0:f}", Convert.ToDouble(row["SLD"].ToString()));
            Payout_Summary.AccSummTDSRece = string.Format("{0:f}", Convert.ToDouble(row["tdsAmount"].ToString()));
            Payout_Summary.AccSummLockTdsAmt = string.Format("{0:f}", Convert.ToDouble(row["AccSummLockTdsAmt"].ToString()));

            ////--------------Account Summary Total

            //Payout_Summary.CollectedAMT = string.Format("{0:f}", Convert.ToDouble(row["payoutTotal"].ToString()));
            //Payout_Summary.CollectedBuffer = string.Format("{0:f}", Convert.ToDouble(row["CollectedBuffer"].ToString()));
            //Payout_Summary.DistributionAmt = string.Format("{0:f}", Convert.ToDouble(row["DistributionAmt"].ToString()));
            //Payout_Summary.SavedBuffer = string.Format("{0:f}", Convert.ToDouble(row["SavedBuffer"].ToString()));
            //Payout_Summary.MarginBuffer = string.Format("{0:f}", Convert.ToDouble(row["TotalITV"].ToString()) * 5 / 100);


            //Payout_Summary.paidpvo = string.Format("{0}", Convert.ToDouble(dt.Rows[0]["paidPVO"].ToString()));
            //Payout_Summary.paidpvg = string.Format("{0}", Convert.ToDouble(dt.Rows[0]["paidPVG"].ToString()));
            //Payout_Summary.paidpvb = string.Format("{0}", Convert.ToDouble(dt.Rows[0]["paidPVB"].ToString()));

            //Payout_Summary.flushpvo = string.Format("{0}", Convert.ToDouble(dt.Rows[0]["flushPVO"].ToString()));
            //Payout_Summary.flushpvg = string.Format("{0}", Convert.ToDouble(dt.Rows[0]["flushPVG"].ToString()));
            //Payout_Summary.flushpvb = string.Format("{0}", Convert.ToDouble(dt.Rows[0]["flushPVB"].ToString()));
            PayoutSummaryMIS.Add(Payout_Summary);
        }

        return PayoutSummaryMIS;
    }
    [WebMethod]
    public List<Rewardlevel> GetRewardlevel()
    {
        List<Rewardlevel> rewardlevel = new List<Rewardlevel>();
        string str = "select rlevel from reward_master ";
        sdr = objDUT.GetDataReader(str);
        while (sdr.Read())
        {
            Rewardlevel RWDlvl = new Rewardlevel();
            RWDlvl.rlevel = sdr["rlevel"].ToString();
            rewardlevel.Add(RWDlvl);
        }
        return rewardlevel;
    }
    [WebMethod]
    public List<RewardReport> Get_Rpt_Reward_Pay(string payid, string rlevel)
    {
        string str = string.Empty;
        string order = " order by mt.apayid desc, mt.rlevel";
        List<RewardReport> RwdRpt = new List<RewardReport>();
        str = @"select mm.loginid as username,(isnull(mm.fname,'') +' '+ isnull(mm.lname,'')) as name,mt.regno,mt.lpv,mt.rpv,mt.qualify,mt.lifetimeGift, mt.rlevel,case when
                   MT.Paid=0 then 'Not Transfered' else 'Transfered' End as 'paidB',case when mt.qualify=1 then 'Achieved' else 'Not Achieved' end as status,rm.rewardpoint  as  rwdPoint,
                   mt.apayid from member_master  mm join member_reward mt on mm.regno=mt.regno join reward_master rm on mt.rlevel=rm.rlevel where qualify=1";

        if (payid != "0")
        {
            str += " and mt.apayid=" + payid + "";
        }
        if (rlevel != "0")
        {
            str += " and mt.rlevel=" + rlevel + "";
        }
        str = str + order;
        DataTable dt = objDUT.GetDataTable(str);
        if (dt.Rows.Count > 0)
        {
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                RewardReport RReport = new RewardReport();
                RReport.uname = dt.Rows[i]["username"].ToString();
                RReport.name = dt.Rows[i]["name"].ToString();
                RReport.rlevel = dt.Rows[i]["rlevel"].ToString();
                RReport.left = string.Format("{0:f}", Convert.ToDouble(dt.Rows[i]["lpv"].ToString()));
                RReport.right = string.Format("{0:f}", Convert.ToDouble(dt.Rows[i]["rpv"].ToString()));
                RReport.rwdPoint = string.Format("{0:f}", Convert.ToDouble(dt.Rows[i]["rwdPoint"].ToString()));
                RReport.gift = dt.Rows[i]["lifetimeGift"].ToString();
                RReport.status = dt.Rows[i]["status"].ToString();
                RReport.colorclass = "success";
                RReport.payid = objDUT.GetScalar("select  (cast(payid as varchar)+'->'+cast(convert(date,paydate,103) as varchar)) as payid from payout where payid=" + dt.Rows[i]["apayid"].ToString() + "").ToString();
                RwdRpt.Add(RReport);
            }
        }
        return RwdRpt;
    }
    [WebMethod]
    public List<SponsorList> GetVWallet(string loginid)
    {
        long regno = objUT.GetRegistrationNo(loginid);
        List<SponsorList> sponsorlist = new List<SponsorList>();
        sdr = null;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 10);
        param[0].Value = regno;
        sdr = objDUT.GetDataReaderSP(param, "Sp_VWallet_Balabce");
        while (sdr.Read())
        {
            SponsorList sponsor = new SponsorList();

            sponsor.fullName = sdr["catalogname"].ToString();
            sponsor.kitcode = sdr["categoryname"].ToString();
            sponsor.PV = sdr["categoryid"].ToString();
            sponsor.kitpv = string.Format("{0:f}", sdr["credit"]);
            sponsor.mobileNo = string.Format("{0:f}", sdr["debit"]);
            sponsor.SponsorCount = string.Format("{0:f}", sdr["ledger"]);
            sponsor.statusconf = string.Format("{0:f}", sdr["avail"]);
            sponsorlist.Add(sponsor);
        }
        sdr.Dispose();
        return sponsorlist;
    }
    [WebMethod]
    public List<Income> Get_VWalletDetails(string username, string type, string cat)
    {

        string regno = string.Empty;
        List<Income> Income_details = new List<Income>();
        SqlParameter[] param = new SqlParameter[3];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = username;
        param[1] = new SqlParameter("@income", SqlDbType.VarChar, 50);
        param[1].Value = type;
        param[2] = new SqlParameter("@catid", SqlDbType.VarChar, 50);
        param[2].Value = cat;
        sdr = objDUT.GetDataReaderSP(param, "sp_VwalletDetails");

        while (sdr.Read())
        {
            Income Incomedetails = new Income();
            Incomedetails.payid = sdr["payid"].ToString();
            Incomedetails.Income1 = string.Format("{0:f}", Convert.ToDouble(sdr["credit"].ToString()));
            Incomedetails.Deduction = string.Format("{0:f}", Convert.ToDouble(sdr["debit"].ToString()));
            Incomedetails.Date = Convert.ToDateTime(sdr["transdate"].ToString()).ToString("dd/MM/yyyy");
            Incomedetails.Remark = sdr["remark"].ToString();
            Income_details.Add(Incomedetails);
        }
        return Income_details;
    }
    [WebMethod]
    public List<SponsorList> GetMemberVWallet(string Company, string Category, string username, string value, string condition)
    {
        List<SponsorList> sponsorlist = new List<SponsorList>();
        sdr = null;
        SqlParameter[] param = new SqlParameter[5];
        param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 40);
        param[0].Value = username;
        param[1] = new SqlParameter("@Company", SqlDbType.Int, 4);
        param[1].Value = Convert.ToInt32(Company);
        param[2] = new SqlParameter("@Category", SqlDbType.Int, 4);
        param[2].Value = Convert.ToInt32(Category);
        param[3] = new SqlParameter("@value1", SqlDbType.Money);
        param[3].Value = Convert.ToDouble(value);
        param[4] = new SqlParameter("@condition", SqlDbType.VarChar, 50);
        param[4].Value = condition;
        sdr = objDUT.GetDataReaderSP(param, "Sp_Member_Vwallet");
        while (sdr.Read())
        {
            SponsorList sponsor = new SponsorList();
            sponsor.regNo = sdr["regno"].ToString();
            sponsor.colorclass = sdr["subid"].ToString();
            sponsor.SponsorCount = sdr["catid"].ToString();
            sponsor.fullName = sdr["loginid"].ToString();
            sponsor.kitcode = sdr["name"].ToString();
            sponsor.Loginid = sdr["catalog"].ToString();
            sponsor.PV = sdr["category"].ToString();
            sponsor.statusconf = string.Format("{0:f}", sdr["credit"]);
            sponsor.Mobile = string.Format("{0:f}", sdr["debit"]);
            sponsor.kitpv = string.Format("{0:f}", sdr["ledger"]);
            sponsor.mobileNo = string.Format("{0:f}", sdr["avail"]);
            sponsorlist.Add(sponsor);
        }
        sdr.Dispose();
        return sponsorlist;
    }
    [WebMethod]
    public List<Income> Get_VWalletDetailsall(string username, string com, string cat)
    {
        string regno = string.Empty;
        List<Income> Income_details = new List<Income>();
        SqlParameter[] param = new SqlParameter[3];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = username;
        param[1] = new SqlParameter("@camid", SqlDbType.VarChar, 50);
        param[1].Value = com;
        param[2] = new SqlParameter("@catid", SqlDbType.VarChar, 50);
        param[2].Value = cat;
        sdr = objDUT.GetDataReaderSP(param, "sp_VwalletDetailsALL");

        while (sdr.Read())
        {
            Income Incomedetails = new Income();
            Incomedetails.payid = sdr["company"].ToString();
            Incomedetails.Loginid = sdr["category"].ToString();
            Incomedetails.Income1 = string.Format("{0:f}", Convert.ToDouble(sdr["credit"].ToString()));
            Incomedetails.Deduction = string.Format("{0:f}", Convert.ToDouble(sdr["debit"].ToString()));
            Incomedetails.Date = Convert.ToDateTime(sdr["transdate"].ToString()).ToString("dd/MM/yyyy");
            Incomedetails.Remark = sdr["remark"].ToString();
            Income_details.Add(Incomedetails);
        }
        return Income_details;
    }
    [WebMethod]
    public List<Catalog> GetCatalog1(string catalogid)
    {

        sdr = null;
        string Query = null;
        List<Catalog> cataloglist = new List<Catalog>();
        if (catalogid == "0")
        {
            Query = "  select catalogid,catalogname from catalog where Active=1 and vouchertype<>1 order by catalogname asc";
        }
        else
        {
            Query = "  select catalogid,catalogname from catalog where Active=1 and catalogid='" + catalogid + "' and vouchertype<>1 order by catalogname asc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Catalog catalogitem = new Catalog();
            catalogitem.catalogid = Int32.Parse(sdr["catalogid"].ToString());
            catalogitem.catalogname = sdr["catalogname"].ToString();
            cataloglist.Add(catalogitem);
        }
        return cataloglist;
    }
    [WebMethod]
    public int ManageLOT(Category_param proParam)
    {
        SqlParameter[] param = new SqlParameter[11];
        param[0] = new SqlParameter("@cid", SqlDbType.Int);
        param[0].Value = proParam.cid;
        param[1] = new SqlParameter("@catlogid", SqlDbType.Int);
        param[1].Value = proParam.catalogid;
        param[2] = new SqlParameter("@intResult", SqlDbType.Int);
        param[2].Direction = ParameterDirection.Output;
        param[3] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[3].Value = proParam.Querytype;
        param[4] = new SqlParameter("@CatCode", SqlDbType.VarChar, 100);
        param[4].Value = proParam.catcode;
        param[5] = new SqlParameter("@CatName", SqlDbType.VarChar, 100);
        param[5].Value = proParam.catname;
        param[6] = new SqlParameter("@Description", SqlDbType.VarChar, 200);
        param[6].Value = proParam.catdesc;
        param[7] = new SqlParameter("@comdiscount", SqlDbType.Money);
        param[7].Value = proParam.comdiscount;
        param[8] = new SqlParameter("@discount", SqlDbType.Money);
        param[8].Value = proParam.discount;
        param[9] = new SqlParameter("@me", SqlDbType.Money);
        param[9].Value = proParam.me;
        param[10] = new SqlParameter("@Active", SqlDbType.Bit);
        param[10].Value = proParam.Active;
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageLot");
        return res;
    }

    [WebMethod]
    public List<pendingdispatch2> getVoucherDeatils(int mpoid)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch2> Requestlist1 = new List<pendingdispatch2>();
        try
        {
            if (mpoid >= 0)
            {
                //st = "select  pcode from voucher_master where catalogid=(select pod.catalogid from product_order_details pod,catalog c where pod.catalogid=c.catalogid and c.vouchertype<>2 and pod.mpoid=" + mpoid + ") and pcat=(select pod.categoryid from product_order_details pod,catalog c where pod.catalogid=c.catalogid and c.vouchertype<>2 and pod.mpoid=" + mpoid + ") and lotid>62 and paid=0 and registed=" + mpoid + " order by pid";
                st = "select  vm.pid,(isnull(vm.registeredby,'')) as 'use',vm.pcode,vm.mrp,catalog=(select catalogname from catalog where catalogid=vm.catalogid),category=(select categoryname from category where categoryid=vm.pcat) from voucher_master vm where vm.allot=" + mpoid + " and vm.paid=1 order by vm.pid";
            }


            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch2 listv = new pendingdispatch2();
                listv.pdid = Convert.ToInt32(sdr["pid"]);
                listv.couriername = sdr["catalog"].ToString();
                listv.receivedby = sdr["use"].ToString();
                listv.Delremark = sdr["category"].ToString();
                listv.dismode = string.Format("{0:f}", sdr["mrp"]);
                listv.Active = sdr["pcode"].ToString();
                Requestlist1.Add(listv);
            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist1;
    }


    [WebMethod]
    public int ManageCcomboStatus(Catalog_param proParam)
    {

        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@Cid", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(proParam.cid);
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;
        param[3] = new SqlParameter("@catalogname", SqlDbType.VarChar, 100);
        param[3].Value = proParam.catalogname;
        param[4] = new SqlParameter("@Active", SqlDbType.Bit);
        param[4].Value = Convert.ToBoolean(proParam.catStatus);
        param[5] = new SqlParameter("@Vouchertype", SqlDbType.Int);
        param[5].Value = Convert.ToInt32(proParam.selctedval);
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageCombostatus");
        return res;
    }


    //created for creating new merchant
    //date :15 july 2015
    [WebMethod]
    public int InsertMerchants(string business, string mobile, string email, string comment, string name, string pass, string Zipcode, string MSP, string website, string ideacardno, string company_name)
    {
        if (business == "")
        {
            return 0;
        }
        if (mobile == "")
        {
            return 0;
        }
        if (email == "")
        {
            return 0;
        }
        if (name == "")
        {
            return 0;
        }
        if (pass == "")
        {
            return 0;
        }
        if (MSP == "")
        {
            return 0;
        }
        SqlParameter[] param = new SqlParameter[14];
        param[0] = new SqlParameter("@business", SqlDbType.VarChar, 200);
        param[0].Value = business;
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = "INSERT";
        param[3] = new SqlParameter("@mobile", SqlDbType.VarChar, 20);
        param[3].Value = mobile;
        param[4] = new SqlParameter("@Active", SqlDbType.Int);
        param[4].Value = Convert.ToInt32(1);
        param[5] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
        param[5].Value = email;
        param[6] = new SqlParameter("@comment", SqlDbType.VarChar, 1000);
        param[6].Value = comment;
        param[7] = new SqlParameter("@name", SqlDbType.VarChar, 200);
        param[7].Value = name;
        param[8] = new SqlParameter("@pass", SqlDbType.VarChar, 100);
        param[8].Value = pass;
        param[9] = new SqlParameter("@Zipcode", SqlDbType.VarChar, 100);
        param[9].Value = Zipcode;
        param[10] = new SqlParameter("@MSP", SqlDbType.VarChar, 100);
        param[10].Value = MSP;
        param[11] = new SqlParameter("@website", SqlDbType.VarChar, 1000);
        param[11].Value = website;
        param[12] = new SqlParameter("@ideacardno", SqlDbType.VarChar, 100);
        param[12].Value = ideacardno;
        param[13] = new SqlParameter("@company_name", SqlDbType.VarChar, 100);
        param[13].Value = company_name;
        int b = objDUT.ExecuteSqlSP(param, "sp_ManageMerchant");
        return b;
        //string query = "Insert into Merchant_master values('" + name + "','" + mobile + "','" + comment + "','" + email + "','" + pass + "')";
        // int b = objDUT.ExecuteSql(query);
        // return b;
    }

    [WebMethod]
    public List<YearAndMonth> Businessmaster()
    {
        sdr = null;
        string StrQuery = null;
        List<YearAndMonth> YearMonthlist = new List<YearAndMonth>();
        try
        {
            StrQuery = "select * from business_master where isactive=1 order by Business_name ";
            sdr = objDUT.GetDataReader(StrQuery);
            while (sdr.Read())
            {
                YearAndMonth listv = new YearAndMonth();
                listv.Year = sdr["Business_name"].ToString();
                listv.MonthID = sdr["BMID"].ToString();

                YearMonthlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return YearMonthlist;
    }

    //created for getting all merchant
    //date :16 july 2015
    [WebMethod]
    public List<Merchant_Details> getMerchantRequestList(string emailid)
    {
        sdr = null;
        string st = null;
        List<Merchant_Details> Requestlist = new List<Merchant_Details>();
        try
        {
            if (emailid == "" || emailid == null || emailid == "0")
            {

                st = "select mid,name,msp=isnull(msp,0),mobile,active,loginid,business,isnull(pincode,'') 'pincode',Request_date from Merchant_master where active=0   order by Request_date desc ";
            }
            else
            {
                st = "select mid,name,mobile,msp=isnull(msp,0),active,loginid,business,isnull(pincode,'') 'pincode',Request_date from Merchant_master where loginid='" + emailid + "' and active=0   order by Request_date desc ";
            }
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Merchant_Details listv = new Merchant_Details();

                listv.mid = Convert.ToInt32(sdr["mid"].ToString());
                listv.name = sdr["name"].ToString();
                listv.Rewardpoints = Convert.ToDecimal(sdr["msp"]);
                listv.mobile = sdr["mobile"].ToString();
                listv.active = Convert.ToInt32(sdr["active"]);
                listv.emailid = sdr["loginid"].ToString();
                listv.BusinessName = sdr["business"].ToString();
                listv.ZipCode = sdr["pincode"].ToString();
                listv.Requested_date = string.Format("{0:dd/MM/yyyy}", sdr["Request_date"]);
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }

    //created for getting selected merchant details
    //date :16 july 2015
    [WebMethod]
    public List<Merchant_Details> getMerchantRequest(string mid)
    {
        sdr = null;
        string st = null;
        List<Merchant_Details> Requestlist = new List<Merchant_Details>();
        try
        {
            if (mid == "" || mid == null || mid == "0")
            {


            }
            else
            {
                st = "select  epinnumber,mid,name,mobile,active,loginid,business,isnull(pincode,'') 'pincode',Request_date,msp=case when msp=0 then (select limits from master_settings where caption='MSP') else msp end from Merchant_master where mid='" + mid + "'  order by Request_date desc ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Merchant_Details listv = new Merchant_Details();
                listv.mid = Convert.ToInt32(sdr["mid"].ToString());
                listv.name = sdr["name"].ToString();
                listv.mobile = sdr["mobile"].ToString();
                listv.active = Convert.ToInt32(sdr["active"]);
                listv.emailid = sdr["loginid"].ToString();
                listv.BusinessName = sdr["business"].ToString();
                listv.ZipCode = sdr["pincode"].ToString();
                listv.Requested_date = string.Format("{0:dd/MM/yyyy}", sdr["Request_date"]);
                listv.Country = string.Format("{0:f}", sdr["msp"]);
                listv.State = sdr["epinnumber"].ToString();
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }

    //created for getting selected merchant details
    //date :16 july 2015

    [WebMethod]
    public int updatemerchent(string mid, string active, string MSP, string CARDNO)
    {
        int b = 0;
        string st = null;
        try
        {
            SqlParameter[] param = new SqlParameter[5];
            param[0] = new SqlParameter("@mid", SqlDbType.Int, 4);
            param[0].Value = Convert.ToInt32(mid);
            param[1] = new SqlParameter("@intResult", SqlDbType.Int);
            param[1].Direction = ParameterDirection.Output;
            param[2] = new SqlParameter("@MSP", SqlDbType.Money);
            param[2].Value = Convert.ToDouble(MSP);
            param[3] = new SqlParameter("@active", SqlDbType.Int, 4);
            param[3].Value = Convert.ToInt32(active);
            param[4] = new SqlParameter("@ideaCardNo", SqlDbType.VarChar, 100);
            param[4].Value = CARDNO;
            b = objDUT.ExecuteSqlSP(param, "sp_activateMerchant");

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        return b;
    }




    [WebMethod]
    public List<Merchant_Details> GetMerchant(string LoginID)
    {
        List<Merchant_Details> memList = new List<Merchant_Details>();
        if (LoginID != "" || LoginID != null)
        {
            string query = string.Empty;
            query = "select * from Merchant_master where loginid='" + LoginID + "'";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Merchant_Details mem = new Merchant_Details();
                mem.mid = Convert.ToInt32(sdr["mid"]);
                mem.name = sdr["name"].ToString();
                mem.Isblocked = Convert.ToInt32(sdr["block"].ToString());
                mem.Isblocked = Convert.ToInt32(sdr["block"].ToString());
                mem.mobile = sdr["mobile"].ToString();
                mem.emailid = sdr["loginid"].ToString();
                mem.Requested_date = string.Format("{0:dd/MM/yyyy}", sdr["Request_date"]);
                mem.active = Convert.ToInt32(sdr["active"].ToString());
                mem.Activation_date = string.Format("{0:dd/MM/yyyy}", sdr["Activation_date"]);
                mem.ZipCode = sdr["pincode"].ToString();
                memList.Add(mem);
            }
            return memList;
        }
        return memList;
    }
    //created for getting all merchant
    //date :16 july 2015
    [WebMethod]
    public List<Merchant_Details> getMerchantDetails(string emailid, string name, string business, string activationdate, string zipcode)
    {
        sdr = null;
        string st = null;
        string solddate_from;
        string solddate_to;
        string[] date = DateFormat(activationdate);
        solddate_from = date[0];
        solddate_to = date[1];

        st = "select pass, mid,name,msp=isnull(msp,0),block,mobile,active,loginid,business,isnull(pincode,'') 'pincode',Request_date,isnull(Activation_date,'') 'Activation_date' from Merchant_master where 1=1";
        List<Merchant_Details> Requestlist = new List<Merchant_Details>();
        try
        {
            if (emailid != "0")
            {

                st = st + "and loginid='" + emailid + "'";
            }
            if (name != "0")
            {
                st = st + "and name like ('" + name + "%')";
            }
            if (business != "0")
            {
                st = st + "and business='" + business + "'";
            }
            if (activationdate != "0")
            {
                st = st + "and Activation_date >='" + solddate_from + "' and Activation_date <='" + solddate_to + "'";
            }
            if (zipcode != "0")
            {
                st = st + "and isnull(pincode,'')='" + zipcode + "'";
            }
            st = st + "order by mid desc";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Merchant_Details listv = new Merchant_Details();
                listv.mid = Convert.ToInt32(sdr["mid"].ToString());
                listv.name = sdr["name"].ToString();
                listv.Isblocked = Convert.ToInt32(sdr["block"]);
                listv.Rewardpoints = Convert.ToDecimal(sdr["msp"]);
                listv.mobile = sdr["mobile"].ToString();
                listv.active = Convert.ToInt32(sdr["active"]);
                listv.emailid = sdr["loginid"].ToString();
                listv.BusinessName = sdr["business"].ToString();
                listv.ZipCode = sdr["pincode"].ToString();
                listv.pass = sdr["pass"].ToString();
                listv.Requested_date = string.Format("{0:dd/MM/yyyy}", sdr["Request_date"]);
                listv.Activation_date = string.Format("{0:dd/MM/yyyy}", sdr["Activation_date"]);
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }

    [WebMethod]
    public List<Lot> GetCardLotDetails(int lotid)
    {
        string Query = null;
        List<Lot> Lotlist = new List<Lot>();
        if (lotid <= 0)
        {
            Query = "Select l.clid,l.lotno,l.lotstartdate,l.lotconfirmdate,l.lot_status,l.isactive,no_of_records=l.no_of_records,'Pactive' = (CASE WHEN l.isactive =1 THEN 'Active' WHEN  l.isactive =0 THEN 'Deactive' END),'Icon' = (CASE WHEN l.isactive=1 THEN 'icon-remove' WHEN l.isactive=0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN l.isactive=1 THEN 'Deactivate' WHEN l.isactive=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN l.isactive=1 THEN 'success' WHEN l.isactive=0 THEN 'warning' END) from cardlot_master l order by l.clid desc";
        }
        else
        {
            Query = "Select l.clid,l.lotno,l.lotstartdate,l.lotconfirmdate,l.lot_status,l.isactive,no_of_records=l.no_of_records,'Pactive' = (CASE WHEN l.isactive =1 THEN 'Active' WHEN  l.isactive =0 THEN 'Deactive' END),'Icon' = (CASE WHEN l.isactive=1 THEN 'icon-remove' WHEN l.isactive=0 THEN 'icon-ok' END),'ChangeStatus' = (CASE WHEN l.isactive=1 THEN 'Deactivate' WHEN l.isactive=0 THEN 'Activate' END),'ActiveClass' = (CASE WHEN l.isactive=1 THEN 'success' WHEN l.isactive=0 THEN 'warning' END) from cardlot_master l where  l.clid='" + lotid + "' order by l.clid desc";
        }
        DataTable dtb = objDUT.GetDataTable(Query);
        foreach (DataRow dr in dtb.Rows)
        {
            Lot LotItem = new Lot();
            LotItem.lid = Convert.ToInt32(dr["clid"].ToString());
            LotItem.lotno = Convert.ToInt32(dr["lotno"].ToString());
            LotItem.lotstartdate = Convert.ToDateTime(dr["lotstartdate"]).ToString("dd/MM/yyyy");
            LotItem.lotconfirmdate = Convert.ToDateTime(dr["lotconfirmdate"]).ToString("dd/MM/yyyy"); ;
            LotItem.Lotstatus = Convert.ToInt32(dr["lot_status"].ToString());
            LotItem.active = dr["pactive"].ToString();
            LotItem.noofrecord1 = dr["no_of_records"].ToString();
            LotItem.Activeclass = dr["ActiveClass"].ToString();
            LotItem.changestatus = dr["ChangeStatus"].ToString();
            LotItem.Icon = dr["Icon"].ToString();
            Lotlist.Add(LotItem);
        }
        return Lotlist;
    }
    [WebMethod]
    public int ManageCardLOT(Category_param proParam)
    {
        SqlParameter[] param = new SqlParameter[11];
        param[0] = new SqlParameter("@cid", SqlDbType.Int);
        param[0].Value = proParam.cid;
        param[1] = new SqlParameter("@catlogid", SqlDbType.Int);
        param[1].Value = proParam.catalogid;
        param[2] = new SqlParameter("@intResult", SqlDbType.Int);
        param[2].Direction = ParameterDirection.Output;
        param[3] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[3].Value = proParam.Querytype;
        param[4] = new SqlParameter("@CatCode", SqlDbType.VarChar, 100);
        param[4].Value = proParam.catcode;
        param[5] = new SqlParameter("@CatName", SqlDbType.VarChar, 100);
        param[5].Value = proParam.catname;
        param[6] = new SqlParameter("@Description", SqlDbType.VarChar, 200);
        param[6].Value = proParam.catdesc;
        param[7] = new SqlParameter("@comdiscount", SqlDbType.Money);
        param[7].Value = proParam.comdiscount;
        param[8] = new SqlParameter("@discount", SqlDbType.Money);
        param[8].Value = proParam.discount;
        param[9] = new SqlParameter("@me", SqlDbType.Money);
        param[9].Value = proParam.me;
        param[10] = new SqlParameter("@Active", SqlDbType.Bit);
        param[10].Value = proParam.Active;
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageCardLot");
        return res;
    }
    [WebMethod]
    public List<pendingdispatch> getCardPendingdispatchlist(string loginid, string solddate_from, string solddate_to, string orderno, string status)
    {
        sdr = null;
        string st = null;
        if (solddate_from == "")
        {
            solddate_from = "";
            solddate_to = "";
        }
        else
        {
            string[] date = DateFormat(solddate_from);
            solddate_from = date[0];
            solddate_to = date[1];
        }
        List<pendingdispatch> Requestlist = new List<pendingdispatch>();
        try
        {
            st = "select p=isnull(e.productdispatch,0),totalamount=amount*noofepin,inv=isnull(e.reqcode,'N/A'),orderstatus=case when e.reqstatus=1 then 'confirmed' else 'Pending' end, status=case when isnull(e.productdispatch,0)=1 then 'Dispatched' else 'Pending' end,e.*,m.loginid,m.Activation_date from merchant_master m,epin_request e where e.regno=m.mid and e.reqstatus=1 and mType='Merchant' and mtype is not null ";

            if (loginid != "")
            {
                st = st + " and m.loginid='" + loginid + "' ";
            }

            if (solddate_to != "")
            {
                st = st + " and e.reqdate<='" + solddate_to + "' ";
            }

            if (orderno != "")
            {
                st = st + " and e.tno='" + orderno + "' ";
            }
            if (status != "")
            {
                st = st + " and isnull(e.productdispatch,0)='" + status + "' ";
            }
            st = st + " order by e.reqid desc ";

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["reqid"].ToString());
                listv.Username = sdr["loginid"].ToString();
                listv.orderno = sdr["tno"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["totalamount"]);
                listv.orderdate = Convert.ToDateTime(sdr["reqdate"]).ToString("dd/MM/yyyy");
                //listv.bv = string.Format("{0:f}", sdr["totalbv"]);
                listv.noofitems = Convert.ToInt32(sdr["noofepin"].ToString());
                listv.Active = sdr["status"].ToString();
                listv.invono = sdr["inv"].ToString();
                listv.oActive = sdr["orderstatus"].ToString();
                listv.Activeclass = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }
    [WebMethod]
    public List<pendingdispatch> getCardPending(int mpoid, string status)
    {
        sdr = null;
        string st = null;

        List<pendingdispatch> Requestlist1 = new List<pendingdispatch>();
        try
        {
            if (mpoid >= 0 && status == "Pending")
            {
                // st = "select orderstatus=case when po.status=1 then 'confirmed' else 'Pending' end, status=case when po.productdispatch=1 then 'Confirm' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.productdispatch=0  order by po.orderno ";
                st = "select m.loginid,e.reqid,do=isnull(m.Activation_date,''),dor=isnull(m.request_date,''),m.name as name,p=isnull(e.productdispatch,0),totalamount=amount*noofepin,inv=isnull(e.reqcode,'N/A'),orderstatus=case when e.reqstatus=1 then 'confirmed' else 'Pending' end, status=case when isnull(e.productdispatch,0)=1 then 'Dispatched' else 'Pending' end,e.*,m.loginid,m.Activation_date from merchant_master m,epin_request e where e.regno=m.mid and e.reqstatus=1 and mType='Merchant' and mtype is not null and isnull(e.productdispatch,0)=0  order by e.reqid desc ";
            }
            else
            {
                // st = "select orderstatus=case when po.status=1 then 'confirmed' else 'Pending' end, status=case when po.productdispatch=1 then 'Confirm' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' and po.productdispatch=0 and po.mpoid=" + mpoid + " order by po.orderno ";
                st = "select m.loginid,e.reqid,do=isnull(m.Activation_date,''),dor=isnull(m.request_date,''),m.name as name,p=isnull(e.productdispatch,0),totalamount=amount*noofepin,inv=isnull(e.reqcode,'N/A'),orderstatus=case when e.reqstatus=1 then 'confirmed' else 'Pending' end, status=case when isnull(e.productdispatch,0)=1 then 'Dispatched' else 'Pending' end,e.*,m.loginid,m.Activation_date from merchant_master m,epin_request e where e.regno=m.mid and e.reqstatus=1 and mType='Merchant' and mtype is not null  and isnull(e.productdispatch,0)=0 and e.reqid='" + mpoid + "'  order by e.reqid desc ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["reqid"].ToString());
                // listv.Username = sdr["loginid"].ToString();
                listv.orderno = sdr["tno"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["totalamount"]);
                listv.Active = sdr["status"].ToString();
                listv.oActive = sdr["orderstatus"].ToString();
                listv.orderdate = Convert.ToDateTime(sdr["reqdate"]).ToString("dd/MM/yyyy");
                listv.paymentmode = sdr["paymode"].ToString();
                listv.Paydate = Convert.ToDateTime(sdr["refdate"]).ToString("dd/MM/yyyy");
                listv.Bankname = sdr["bankname"].ToString();
                listv.Refno = sdr["refno"].ToString();
                listv.uid = sdr["loginid"].ToString();
                listv.uname = sdr["name"].ToString();
                listv.doj = Convert.ToDateTime(sdr["dor"]).ToString("dd/MM/yyyy");
                listv.DOC = Convert.ToDateTime(sdr["do"]).ToString("dd/MM/yyyy");

                Requestlist1.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist1;
    }
    [WebMethod]
    public List<pendingdispatch1> getCardProductdetails(int mpoid)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch1> Requestlist = new List<pendingdispatch1>();
        try
        {
            if (mpoid <= 0)
            {

                st = "select status1=(case when isnull(e.productdispatch,0)=0 then 'Locked Card' else 'Alloted Card' end),m.loginid,do=isnull(m.Activation_date,''),dor=isnull(m.request_date,''),m.name as name,p=isnull(e.productdispatch,0),totalamount=amount*noofepin,inv=isnull(e.reqcode,'N/A'),orderstatus=case when e.reqstatus=1 then 'confirmed' else 'Pending' end, status=case when isnull(e.productdispatch,0)=1 then 'Dispatched' else 'Pending' end,e.*,m.loginid,m.Activation_date from merchant_master m,epin_request e where e.regno=m.mid and e.reqstatus=1 and mType='Merchant' and mtype is not null  order by e.reqid desc ";

            }
            else
            {
                st = "select status1=(case when isnull(e.productdispatch,0)=0 then 'Locked Card' else 'Alloted Card' end),m.loginid,do=isnull(m.Activation_date,''),dor=isnull(m.request_date,''),m.name as name,p=isnull(e.productdispatch,0),totalamount=amount*noofepin,inv=isnull(e.reqcode,'N/A'),orderstatus=case when e.reqstatus=1 then 'confirmed' else 'Pending' end, status=case when isnull(e.productdispatch,0)=1 then 'Dispatched' else 'Pending' end,e.*,m.loginid,m.Activation_date from merchant_master m,epin_request e where e.regno=m.mid and e.reqstatus=1 and mType='Merchant' and mtype is not null and e.reqid=" + mpoid + "  order by e.reqid desc ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch1 listv = new pendingdispatch1();
                listv.mpoid = Convert.ToInt32(sdr["reqid"].ToString());
                listv.Companyname = sdr["tno"].ToString();
                listv.Categoryname = sdr["reqdate"].ToString();
                listv.Activeclass = string.Format("{0:0}", sdr["noofepin"]);
                listv.Packname = string.Format("{0:f}", sdr["totalamount"]);
                listv.orderdate = sdr["status1"].ToString();
                //listv.changestatus = sdr["c"].ToString();
                //listv.noofitems = Convert.ToInt32(sdr["quantity"].ToString());

                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }
    [WebMethod]
    public List<pendingdispatch2> getCardDeatils(int mpoid)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch2> Requestlist1 = new List<pendingdispatch2>();
        try
        {
            if (mpoid >= 0)
            {
                //st = "select  pcode from voucher_master where catalogid=(select pod.catalogid from product_order_details pod,catalog c where pod.catalogid=c.catalogid and c.vouchertype<>2 and pod.mpoid=" + mpoid + ") and pcat=(select pod.categoryid from product_order_details pod,catalog c where pod.catalogid=c.catalogid and c.vouchertype<>2 and pod.mpoid=" + mpoid + ") and lotid>62 and paid=0 and registed=" + mpoid + " order by pid";
                st = "select Epinnumber,epincode from epin_master where eactive=1 and sepinid=(select sepinid from soldepin where reqid=" + mpoid + ")";
            }


            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch2 listv = new pendingdispatch2();
                listv.couriername = sdr["Epinnumber"].ToString();
                listv.Delremark = sdr["epincode"].ToString();
                Requestlist1.Add(listv);
            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist1;
    }
    [WebMethod]
    public string getCarddispatch(string MPOID, string dmode, string dDate, string Couriername, string AWBNo, string Remark)
    {
        string returnValue = string.Empty;
        try
        {
            if (dmode == "1")
            {
                SqlParameter[] p = new SqlParameter[7];
                p[0] = new SqlParameter("@mpoid", SqlDbType.BigInt);
                p[0].Value = Convert.ToInt64(MPOID);
                p[1] = new SqlParameter("@DispatchedMode", SqlDbType.VarChar, 50);
                p[1].Value = dmode;
                p[2] = new SqlParameter("@Dispatcheddate", SqlDbType.DateTime);
                p[2].Value = gDate(dDate);
                p[3] = new SqlParameter("@CourierName", SqlDbType.VarChar, 50);
                p[3].Value = Couriername;
                p[4] = new SqlParameter("@AWB_NO", SqlDbType.VarChar, 50);
                p[4].Value = AWBNo;
                p[5] = new SqlParameter("@Remarks", SqlDbType.VarChar, 500);
                p[5].Value = Remark;
                p[6] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                p[6].Direction = ParameterDirection.Output;
                returnValue = objDUT.ExecuteSqlSP(p, "sp_InsertCarddispatch").ToString();
            }
            else
            {
                SqlParameter[] p = new SqlParameter[7];
                p[0] = new SqlParameter("@mpoid", SqlDbType.BigInt);
                p[0].Value = Convert.ToInt64(MPOID);
                p[1] = new SqlParameter("@DispatchedMode", SqlDbType.VarChar, 50);
                p[1].Value = dmode;
                p[2] = new SqlParameter("@Dispatcheddate", SqlDbType.DateTime);
                p[2].Value = gDate(dDate);
                p[3] = new SqlParameter("@CourierName", SqlDbType.VarChar, 50);
                p[3].Value = Couriername;
                p[4] = new SqlParameter("@AWB_NO", SqlDbType.VarChar, 50);
                p[4].Value = AWBNo;
                p[5] = new SqlParameter("@Remarks", SqlDbType.VarChar, 500);
                p[5].Value = Remark;
                p[6] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                p[6].Direction = ParameterDirection.Output;
                returnValue = objDUT.ExecuteSqlSP(p, "sp_InsertCarddispatch").ToString();

            }

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;

    }
    [WebMethod]
    public List<Merchant_Details> GetBlockedMerchantList(string loginid)
    {
        sdr = null;
        string query = null;
        List<Merchant_Details> Requestlist = new List<Merchant_Details>();
        try
        {
            if (loginid == "" || loginid == "0" || loginid == null)
            {
                query = "select mid,name,pass,mobile,active,loginid,business,isnull(pincode,'') 'pincode',Request_date,isnull(Activation_date,'') 'Activation_date' from Merchant_master where isnull(block,0)=1";
                sdr = objDUT.GetDataReader(query);
                while (sdr.Read())
                {
                    Merchant_Details listv = new Merchant_Details();
                    listv.mid = Convert.ToInt32(sdr["mid"].ToString());
                    listv.name = sdr["name"].ToString();
                    listv.mobile = sdr["mobile"].ToString();
                    listv.pass = sdr["pass"].ToString();
                    listv.active = Convert.ToInt32(sdr["active"]);
                    listv.emailid = sdr["loginid"].ToString();
                    listv.BusinessName = sdr["business"].ToString();
                    listv.ZipCode = sdr["pincode"].ToString();
                    listv.Requested_date = string.Format("{0:dd/MM/yyyy}", sdr["Request_date"]);
                    listv.Activation_date = string.Format("{0:dd/MM/yyyy}", sdr["Activation_date"]);
                    Requestlist.Add(listv);
                }
                sdr.Dispose();
            }
            else
            {
                query = "select mid,name,mobile,active,loginid,business,isnull(pincode,'') 'pincode',Request_date,isnull(Activation_date,'') 'Activation_date' from Merchant_master where block=1 and loginid='" + loginid + "'";
                sdr = objDUT.GetDataReader(query);
                while (sdr.Read())
                {
                    Merchant_Details listv = new Merchant_Details();
                    listv.mid = Convert.ToInt32(sdr["mid"].ToString());
                    listv.name = sdr["name"].ToString();
                    listv.mobile = sdr["mobile"].ToString();
                    listv.active = Convert.ToInt32(sdr["active"]);
                    listv.emailid = sdr["loginid"].ToString();
                    listv.BusinessName = sdr["business"].ToString();
                    listv.ZipCode = sdr["pincode"].ToString();
                    listv.Requested_date = string.Format("{0:dd/MM/yyyy}", sdr["Request_date"]);
                    listv.Activation_date = string.Format("{0:dd/MM/yyyy}", sdr["Activation_date"]);
                    Requestlist.Add(listv);
                }
                sdr.Dispose();
            }
        }
        catch (Exception em)
        {
            LogException.WriteToLog(em);
        }
        return Requestlist;
    }

    [WebMethod]
    public int UpdatemerchantStatus(string merchantid, string block)
    {
        string query = null;
        int result = 0;
        if (merchantid != "" || merchantid != null && block != null || block != null)
        {
            int preresult = Convert.ToInt32(objDUT.GetScalar("select count(*) from merchant_master where loginid='" + merchantid + "'"));
            if (preresult == 1)
            {
                query = "update merchant_master set block='" + Convert.ToInt32(block) + "',pass='company'  where loginid='" + merchantid.ToString() + "'";
                result = Convert.ToInt32(objDUT.ExecuteSql(query));
                return result;
            }
            else
            {
                return result;
            }
        }
        return result;
    }
    [WebMethod]
    public int UpdatePromoterStatus(string merchantid, string block)
    {
        string query = null;
        int result = 0;
        if (merchantid != "" || merchantid != null && block != null || block != null)
        {
            int preresult = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where (loginid='" + merchantid + "' or MemCode='" + merchantid + "') and isnull(ispromoter,0)=0"));
            if (preresult > 0)
            {
                query = "update member_master set ispromoter='" + Convert.ToInt32(block) + "',PaidPromoterfee='" + objDUT.GetScalar("select limits from master_settings where caption='PromoterFee'") + "'  where (loginid='" + merchantid.ToString() + "' or MemCode='" + merchantid + "')";
                result = Convert.ToInt32(objDUT.ExecuteSql(query));
                return result;
            }
            else
            {
                return result;
            }
        }
        return result;
    }
    [WebMethod]
    public int UpdateResellerStatus(string merchantid, string block)
    {
        string query = null;
        int result = 0;
        if (merchantid != "" || merchantid != null && block != null || block != null)
        {
            long regNo = objUT.GetRegistrationNo(merchantid);
            SqlParameter[] p = new SqlParameter[3];
            p[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt);
            p[0].Value = Convert.ToInt64(regNo);
            p[1] = new SqlParameter("@newMembership", SqlDbType.Int);
            p[1].Value = Convert.ToInt32(2);
            p[2] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[2].Direction = ParameterDirection.Output;
            result = objDUT.ExecuteSqlSP(p, "usp_ActivateByAdmin");
        }
        return result;
    }
    [WebMethod]
    public List<string> GetAutoMerchantList(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select DISTINCT top 5 loginid from Merchant_master where loginid LIKE  '" + username + "%'");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["loginid"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Merchant Id !!");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }
    [WebMethod]
    public List<pendingdispatch> getCarddispatchedlist(string loginid, string solddate_from, string solddate_to, string orderno, string status)
    {
        sdr = null;
        string st = null;
        if (solddate_from == "")
        {
            solddate_from = "";
            solddate_to = "";
        }
        else
        {
            string[] date = DateFormat(solddate_from);
            solddate_from = date[0];
            solddate_to = date[1];
        }
        List<pendingdispatch> Requestlist = new List<pendingdispatch>();
        try
        {
            if (status == "0")
            {
                st = "select di=isnull(e.productdispatch,0),del=isnull(e.deliverstatus,0),e.regno,m.loginid,m.name as name,inv=e.tno,e.*,dispstatus=case when isnull(e.productdispatch,0)=1 then 'Dispatched' else 'Pending' end ,delivstatus=case when isnull(e.deliverstatus,0)=1 then 'Delivered' when isnull(e.deliverstatus,0)=2 then 'Returned' else 'Pending' end from epin_request e,merchant_master m where e.regno=m.mid and isnull(e.productdispatch,0)=1 and e.mtype='Merchant'";
            }
            else
            {
                st = "select di=isnull(e.productdispatch,0),del=isnull(e.deliverstatus,0),e.regno,m.loginid,m.name as name,inv=e.tno,e.*,dispstatus=case when isnull(e.productdispatch,0)=1 then 'Dispatched' else 'Pending' end ,delivstatus=case when isnull(e.deliverstatus,0)=1 then 'Delivered' when isnull(e.deliverstatus,0)=2 then 'Returned' else 'Pending' end from epin_request e,merchant_master m where e.regno=m.mid and isnull(e.productdispatch,0)=1 and e.mtype='Merchant'";
            }
            if (loginid != "")
            {
                st = st + " and m.loginid='" + loginid + "' ";
            }

            if (solddate_to != "")
            {
                st = st + " and e.dispatchedDate<='" + solddate_to + "' ";
            }
            if (orderno != "")
            {
                st = st + " and e.tno='" + orderno + "' ";
            }
            if (status != "")
            {
                st = st + " and isnull(e.deliverstatus,0)='" + status + "' ";
            }
            st = st + " order by e.reqid desc  ";

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["reqid"].ToString());
                listv.pdid = Convert.ToInt32(sdr["reqid"].ToString());
                listv.Username = sdr["loginid"].ToString();
                listv.invono = sdr["inv"].ToString();
                listv.orderdate = Convert.ToDateTime(sdr["reqdate"]).ToString("dd/MM/yyyy");
                listv.dispatchdate = Convert.ToDateTime(sdr["dispatcheddate"]).ToString("dd/MM/yyyy");
                listv.dispatchmode = sdr["dispatchedmode"].ToString();
                listv.dispatchstaus = sdr["dispstatus"].ToString();
                listv.oActive = sdr["delivstatus"].ToString();
                listv.Activeclass = Convert.ToInt32(sdr["di"].ToString()) == 1 ? "success" : "warning";
                listv.Active = Convert.ToInt32(sdr["del"].ToString()) == 1 ? "success" : "warning";
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }

    [WebMethod]
    public List<pendingdispatch2> getCarddispached(int mpoid, string status)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch2> Requestlist1 = new List<pendingdispatch2>();
        try
        {
            if (mpoid >= 0 && status == "Confirmed")
            {
                st = "select m.loginid, m.regno,do=isnull(m.DOC,''),dor=isnull(m.regdate,''),m.fname+' '+isnull(m.lname,'') as name,sponsor=(select loginid from member_master where regno=m.introregno),sponsorname=(select fname+' '+isnull(lname,'') from member_master where regno=m.introregno),pd.*,po.mpoid,dispstatus=case when isnull(pd.dispatchstatus,0)=1 then 'Dispatched' else 'Pending' end ,delivstatus=case when isnull(pd.deliverstatus,0)=1 then 'Delivered' else 'Pending' end from member_master m,product_order po, product_dispatch pd where po.regno=m.regno and po.mpoid=pd.mpoid  and isnull(pd.dispatchstatus,0)=1 and pd.mpoid=" + mpoid + " order by pd.pdid desc ";
            }
            else
            {
                //  st = "select *,dispstatus=case when isnull(dispatchstatus,0)=1 then 'Confirmed' else 'Pending' end ,delivstatus=case when isnull(deliverstatus,0)=1 then 'Confirmed' else 'Pending' end from product_dispatch where  isnull(dispatchstatus,0)=0 and isnull(deliverstatus,0)=0 and mpoid=" + mpoid + " order by mpoid desc"; 
                st = "select m.loginid, m.regno,do=isnull(m.DOC,''),dor=isnull(m.regdate,''),m.fname+' '+isnull(m.lname,'') as name,sponsor=(select loginid from member_master where regno=m.introregno),sponsorname=(select fname+' '+isnull(lname,'') from member_master where regno=m.introregno),pd.*,po.mpoid,dispstatus=case when isnull(pd.dispatchstatus,0)=1 then 'Dispatched' else 'Pending' end ,delivstatus=case when isnull(pd.deliverstatus,0)=1 then 'Delivered' else 'Pending' end from member_master m,product_order po, product_dispatch pd where po.regno=m.regno and po.mpoid=pd.mpoid  and isnull(pd.dispatchstatus,0)=1  and pd.mpoid=" + mpoid + " order by pd.pdid desc ";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch2 listv = new pendingdispatch2();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.pdid = Convert.ToInt32(sdr["pdid"].ToString());
                listv.dismode = sdr["dispatchedmode"].ToString();
                listv.couriername = sdr["couriername"].ToString();
                listv.Remark = sdr["dispatchedremark"].ToString();
                listv.AWBNO = sdr["AWB_NO"].ToString();
                listv.disdate = Convert.ToDateTime(sdr["dispatcheddate"]).ToString("dd/MM/yyyy");
                listv.Active = sdr["dispstatus"].ToString();
                listv.uid = sdr["loginid"].ToString();
                listv.uname = sdr["name"].ToString();
                listv.spid = sdr["sponsor"].ToString();
                listv.sponsname = sdr["sponsorname"].ToString();
                listv.deliverstatus = sdr["delivstatus"].ToString();
                listv.receivedby = sdr["recievedby"].ToString();
                listv.Delremark = sdr["deliveryremark"].ToString();
                listv.receivedon = string.Format("{0:dd/MM/yyyy}", sdr["delivereddate"]);
                listv.doj = Convert.ToDateTime(sdr["dor"]).ToString("dd/MM/yyyy");
                listv.DOC = Convert.ToDateTime(sdr["do"]).ToString("dd/MM/yyyy");
                Requestlist1.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist1;
    }
    [WebMethod]
    public string genkycepinMemberToMember(string sellBy, string reqID, string LoginID, string Name, string Location, string State, string Address, string KCode, string Quantity, string mtype, string linkedto, string MerchantID, string allotcardtype, string cardno)
    {
        string returnValue = string.Empty;

        int reqid = 0;
        try
        {
            if (reqID == "" || reqID == null)
            {
                reqid = 0;
            }
            else
            {
                reqid = Convert.ToInt32(reqID);
            }
        }
        catch (Exception excep)
        {
            reqid = 0;
        }

        long regNo = objUT.GetRegistrationNo(LoginID);
        long linkedRegno = 0;
        if (linkedto == "0")
        {
            linkedRegno = 0;
        }
        else
        {
            linkedRegno = objUT.GetRegistrationNo(linkedto);
        }

        //**************** get kit & Price details ******   
        Decimal Amount = 0, kitPrice = 0;
        int kid = 0;
        DataTable dt = objDUT.GetDataTable("Select kid, KitPrice from kit_master where kitCode='" + KCode + "'");
        kitPrice = Convert.ToDecimal(dt.Rows[0]["KitPrice"].ToString());
        kid = Convert.ToInt32(dt.Rows[0]["kid"].ToString());
        Amount = (kitPrice * Convert.ToDecimal(Quantity));
        dt.Dispose();
        //***********************************************
        try
        {
            SqlParameter[] p = new SqlParameter[22];
            p[0] = new SqlParameter("@RefRegNo", DbType.Int64);
            p[0].Value = regNo;
            p[1] = new SqlParameter("@SEName", DbType.String);
            p[1].Value = Name;
            p[2] = new SqlParameter("@SEAddress", DbType.String);
            p[2].Value = Address;
            p[3] = new SqlParameter("@SEMobile", DbType.String);
            p[3].Value = "";
            p[4] = new SqlParameter("@SECity", DbType.Int32);
            p[4].Value = Location;
            p[5] = new SqlParameter("@SEState", DbType.Int32);
            p[5].Value = State;
            p[6] = new SqlParameter("@SEQty", DbType.Int32);
            p[6].Value = Convert.ToInt32(Quantity);
            p[7] = new SqlParameter("@SEPaymode", DbType.String);
            p[7].Value = "";
            p[8] = new SqlParameter("@SEPayDate", DbType.DateTime);
            p[8].Value = "";
            p[9] = new SqlParameter("@SERefNo", DbType.Int64);
            p[9].Value = 0;
            p[10] = new SqlParameter("@SEBankName", DbType.String);
            p[10].Value = "";
            p[11] = new SqlParameter("@SEAmount", DbType.Decimal);
            p[11].Value = Amount;
            p[12] = new SqlParameter("@kid", DbType.Int32);
            p[12].Value = kid;
            p[13] = new SqlParameter("@kprice", DbType.Decimal);
            p[13].Value = kitPrice;
            p[14] = new SqlParameter("@reqid", DbType.Int32);
            p[14].Value = reqid;
            p[15] = new SqlParameter("@sellby", DbType.Int64);
            p[15].Value = 0;
            p[16] = new SqlParameter("@mtype", DbType.String);
            p[16].Value = mtype;
            p[17] = new SqlParameter("@linkedto", DbType.String);
            p[17].Value = linkedRegno;
            p[18] = new SqlParameter("@MerchantID", DbType.String);
            p[18].Value = MerchantID;
            p[19] = new SqlParameter("@allotcardtype", DbType.Int32);
            p[19].Value = Convert.ToInt32(allotcardtype);
            p[20] = new SqlParameter("@cardno", DbType.String);
            p[20].Value = cardno;
            p[21] = new SqlParameter("@intResult", DbType.Int32);
            p[21].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(p, "SP_AllotCardMemberToMember").ToString();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;
    }

    [WebMethod]
    public string genkycepinToMember(string sellBy, string reqID, string LoginID, string Name, string Location, string State, string Address, string KCode, string Quantity, string mtype, string linkedto, string MerchantID, string allotcardtype, string cardno)
    {
        string returnValue = string.Empty;

        int reqid = 0;
        try
        {
            if (reqID == "" || reqID == null)
            {
                reqid = 0;
            }
            else
            {
                reqid = Convert.ToInt32(reqID);
            }
        }
        catch (Exception excep)
        {
            reqid = 0;
        }

        long regNo = objUT.GetRegistrationNo(LoginID);
        long linkedRegno = objUT.GetRegistrationNo(linkedto);

        //**************** get kit & Price details ******   
        Decimal Amount = 0, kitPrice = 0;
        int kid = 0;
        DataTable dt = objDUT.GetDataTable("Select kid, KitPrice from kit_master where kitCode='" + KCode + "'");
        kitPrice = Convert.ToDecimal(dt.Rows[0]["KitPrice"].ToString());
        kid = Convert.ToInt32(dt.Rows[0]["kid"].ToString());
        Amount = (kitPrice * Convert.ToDecimal(Quantity));
        dt.Dispose();
        //***********************************************
        try
        {
            SqlParameter[] p = new SqlParameter[22];
            p[0] = new SqlParameter("@RefRegNo", DbType.Int64);
            p[0].Value = regNo;
            p[1] = new SqlParameter("@SEName", DbType.String);
            p[1].Value = Name;
            p[2] = new SqlParameter("@SEAddress", DbType.String);
            p[2].Value = Address;
            p[3] = new SqlParameter("@SEMobile", DbType.String);
            p[3].Value = "";
            p[4] = new SqlParameter("@SECity", DbType.Int32);
            p[4].Value = Location;
            p[5] = new SqlParameter("@SEState", DbType.Int32);
            p[5].Value = State;
            p[6] = new SqlParameter("@SEQty", DbType.Int32);
            p[6].Value = Convert.ToInt32(Quantity);
            p[7] = new SqlParameter("@SEPaymode", DbType.String);
            p[7].Value = "";
            p[8] = new SqlParameter("@SEPayDate", DbType.DateTime);
            p[8].Value = "";
            p[9] = new SqlParameter("@SERefNo", DbType.Int64);
            p[9].Value = 0;
            p[10] = new SqlParameter("@SEBankName", DbType.String);
            p[10].Value = "";
            p[11] = new SqlParameter("@SEAmount", DbType.Decimal);
            p[11].Value = Amount;
            p[12] = new SqlParameter("@kid", DbType.Int32);
            p[12].Value = kid;
            p[13] = new SqlParameter("@kprice", DbType.Decimal);
            p[13].Value = kitPrice;
            p[14] = new SqlParameter("@reqid", DbType.Int32);
            p[14].Value = reqid;
            p[15] = new SqlParameter("@sellby", DbType.Int64);
            p[15].Value = 0;
            p[16] = new SqlParameter("@mtype", DbType.String);
            p[16].Value = mtype;
            p[17] = new SqlParameter("@linkedto", DbType.String);
            p[17].Value = linkedRegno;
            p[18] = new SqlParameter("@MerchantID", DbType.String);
            p[18].Value = MerchantID;
            p[19] = new SqlParameter("@allotcardtype", DbType.Int32);
            p[19].Value = allotcardtype;
            p[20] = new SqlParameter("@cardno", DbType.String);
            p[20].Value = cardno;
            p[21] = new SqlParameter("@intResult", DbType.Int32);
            p[21].Direction = ParameterDirection.Output;

            returnValue = objDUT.ExecuteSqlSP(p, "SP_AllotCardToMember").ToString();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;
    }
    [WebMethod]
    public CountEpin CountMerchantEvoucherDetails(string MerchantID)
    {
        CountEpin coutepin = new CountEpin();

        coutepin.Free = Convert.ToString(objDUT.GetScalar("select Count(distinct sd.epinnumber) from soldepin_details sd,epin_master e where sd.epinnumber=e.epinnumber and sd.sepinid in( select sepinid from soldepin where refregno='" + MerchantID + "' and mtype='member')and e.regno>0 and (case when (select sename from soldepin where sepinid=e.sepinid)=(select   MemCode from member_master where regno='" + MerchantID + "') then 'MySelf' else (select sename from soldepin where sepinid=e.sepinid) end)='Myself'"));
        coutepin.Sold = Convert.ToString(objDUT.GetScalar("select Count(distinct sd.epinnumber) from soldepin_details sd,epin_master e where sd.epinnumber=e.epinnumber and sd.sepinid in( select sepinid from soldepin where refregno='" + MerchantID + "' and mtype='member')and e.regno=0 and (case when (select sename from soldepin where sepinid=e.sepinid)=(select MemCode from member_master where regno='" + MerchantID + "') then 'MySelf' else (select sename from soldepin where sepinid=e.sepinid) end)='Myself' and isnull(e.linkto,0)=0"));
        coutepin.TotalGenerated = Convert.ToString(objDUT.GetScalar("select Count(distinct sd.epinnumber) from soldepin_details sd,epin_master e where sd.epinnumber=e.epinnumber and sd.sepinid in( select sepinid from soldepin where refregno='" + MerchantID + "' and mtype='member')"));
        return coutepin;
    }
    [WebMethod]
    public CountEpin CountBEMBEREvoucherDetails(string MerchantID)
    {
        CountEpin coutepin = new CountEpin();
        coutepin.Free = string.Format("{0:0}", Convert.ToDouble(objDUT.GetScalar("   select count(distinct sd.epinnumber)  from soldepin_details sd, epin_master em, member_master mm   where sd.epinnumber=em.epinnumber and  sd.epinnumber=mm.MemCode  and sd.sepinid in ( select Sepinid from soldepin where refregno='" + MerchantID + "' and mtype='member')  and sd.epinnumber not in ( select distinct epinnumber   from soldepin_details  where sepinid in (select sepinid from soldepin where fromrefregno='" + MerchantID + "' and frommtype='member' and refregno<>'" + MerchantID + "') )   and em.linkto<>0 and mm.fname=''"))).ToString();

        coutepin.linked = string.Format("{0:0}", Convert.ToDouble(objDUT.GetScalar("select  count( distinct sd.epinnumber) from  soldepin_details sd,epin_master e where sd.epinnumber=e.epinnumber and sd.sepinid in( select sepinid from soldepin where  refregno='" + MerchantID + "' and mtype='member') and (case when (select sename from soldepin where sepinid=e.sepinid)=  (select  MemCode from member_master where regno='" + MerchantID + "') then   'MySelf' else (select sename from soldepin where sepinid=e.sepinid) end)<>'Myself'"))).ToString();
        coutepin.directactivated = string.Format("{0:0}", Convert.ToDouble(objDUT.GetScalar(" select count(distinct sd.epinnumber)  from soldepin_details sd, epin_master em, member_master mm   where sd.epinnumber=em.epinnumber and  sd.epinnumber=mm.MemCode  and sd.sepinid in ( select Sepinid from soldepin where refregno='" + MerchantID + "' and mtype='member')  and sd.epinnumber not in ( select distinct epinnumber   from soldepin_details  where sepinid in (select sepinid from soldepin where fromrefregno='" + MerchantID + "' and frommtype='member' and refregno<>'" + MerchantID + "') )   and em.linkto<>0 and mm.fname<>'' "))).ToString();
        //coutepin.Free = Convert.ToString(objDUT.GetScalar("select Count(distinct sd.epinnumber) from soldepin_details sd,epin_master e where sd.epinnumber=e.epinnumber and sd.sepinid in( select sepinid from soldepin where refregno='" + MerchantID + "' and mtype='member')and e.regno>0 and (case when (select sename from soldepin where sepinid=e.sepinid)=(select   MemCode from member_master where regno='" + MerchantID + "') then 'MySelf' else (select sename from soldepin where sepinid=e.sepinid) end)='Myself'"));
        coutepin.Sold = Convert.ToString(objDUT.GetScalar("select Count(distinct sd.epinnumber) from soldepin_details sd,epin_master e where sd.epinnumber=e.epinnumber and sd.sepinid in( select sepinid from soldepin where refregno='" + MerchantID + "' and mtype='member')and e.regno=0 and (case when (select sename from soldepin where sepinid=e.sepinid)=(select MemCode from member_master where regno='" + MerchantID + "') then 'MySelf' else (select sename from soldepin where sepinid=e.sepinid) end)='Myself' and isnull(e.linkto,0)=0"));
        coutepin.TotalGenerated = Convert.ToString(objDUT.GetScalar("select Count(distinct sd.epinnumber) from soldepin_details sd,epin_master e where sd.epinnumber=e.epinnumber and sd.sepinid in( select sepinid from soldepin where refregno='" + MerchantID + "' and mtype='member')"));
        return coutepin;
    }

    //Method created for creating new new Loyalty Scheme 
    //date :22 july 2015
    [WebMethod]
    public int InsertLoyalityScheme(string schemename, string fromdate, string todate, string Points, string Description, string active, string querytype)
    {
        if (schemename == "")
        {
            return 0;
        }
        if (fromdate == "")
        {
            return 0;
        }
        if (todate == "")
        {
            return 0;
        }
        if (Points == "")
        {
            return 0;
        }
        SqlParameter[] param = new SqlParameter[10];
        param[0] = new SqlParameter("@Lsmid", SqlDbType.Int);
        param[0].Value = 0;
        param[1] = new SqlParameter("@Schemename", SqlDbType.VarChar, 100);
        param[1].Value = schemename;
        param[2] = new SqlParameter("@Fromdate", SqlDbType.DateTime);
        param[2].Value = DateFormat1(fromdate);
        param[3] = new SqlParameter("@Todate", SqlDbType.DateTime);
        param[3].Value = DateFormat1(todate);
        param[4] = new SqlParameter("@Amount", SqlDbType.Money);
        param[4].Value = Convert.ToDecimal(100);
        param[5] = new SqlParameter("@LoyaltyPercentage", SqlDbType.Int);
        param[5].Value = Convert.ToInt32(Points);
        param[6] = new SqlParameter("@description", SqlDbType.VarChar, 1000);
        param[6].Value = Description;
        param[7] = new SqlParameter("@Active", SqlDbType.Int);
        param[7].Value = Convert.ToInt32(active);
        param[8] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[8].Value = querytype;
        param[9] = new SqlParameter("@intResult", SqlDbType.Int);
        param[9].Direction = ParameterDirection.Output;
        int b = objDUT.ExecuteSqlSP(param, "sp_InsertUpdate_LoyalityScheme");
        return b;
    }


    //created for getting list of loyalty scheme
    //date :22 july 2015
    [WebMethod]
    public List<Scheme_Details> getLoyaltySchemeList()
    {
        sdr = null;
        string st = null;
        List<Scheme_Details> Requestlist = new List<Scheme_Details>();
        try
        {
            st = "select Lsmid, scheme_name,From_date,To_date,Created_date,isnull(description,'N/A') 'description',amount,loyality_percentage,updated_date,isdeleted,active,'Activevalue'=case when active=0 then 'Deactive' else 'Active' end from  LoyaltyScheme_master where isdeleted=0";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Scheme_Details listv = new Scheme_Details();
                listv.Lsmid = Convert.ToInt32(sdr["Lsmid"].ToString());
                listv.Schemename = sdr["scheme_name"].ToString();
                listv.Fromdate = string.Format("{0:dd/MM/yyyy}", sdr["From_date"]);
                listv.Todate = string.Format("{0:dd/MM/yyyy}", sdr["To_date"]);
                listv.Createddate = string.Format("{0:dd/MM/yyyy}", sdr["Created_date"]);
                listv.Description = sdr["description"].ToString();
                listv.Amount = Convert.ToDecimal(sdr["amount"]);
                listv.Active = Convert.ToInt32(sdr["active"]);
                listv.Loyalitypercentage = Convert.ToInt32(sdr["loyality_percentage"]);
                listv.UpdatedDate = string.Format("{0:dd/MM/yyyy}", sdr["updated_date"]);
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }


    //created for changing status of scheme
    //date :22 july 2015
    [WebMethod]
    public int ManageSchemestatus(Scheme_Details proParam)
    {

        SqlParameter[] param = new SqlParameter[3];
        param[0] = new SqlParameter("@Lsmid", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(proParam.Lsmid);
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.QueryType;
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageSchemestatus");
        return res;
    }

    //created for getting Details of scheme
    //date :22 july 2015
    [WebMethod]
    public List<Scheme_Details> GetSchemeDetails(string lsmid)
    {
        sdr = null;
        string st = null;
        List<Scheme_Details> Requestlist = new List<Scheme_Details>();
        try
        {
            st = "select Lsmid, scheme_name,From_date,To_date,Created_date,isnull(description,'N/A') 'description',amount,loyality_percentage,updated_date,isdeleted,active,'Activevalue'=case when active=0 then 'Deactive' else 'Active' end from  LoyaltyScheme_master where isdeleted=0 and Lsmid='" + Convert.ToInt32(lsmid) + "'";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Scheme_Details listv = new Scheme_Details();
                listv.Lsmid = Convert.ToInt32(sdr["Lsmid"].ToString());
                listv.Schemename = sdr["scheme_name"].ToString();
                listv.Fromdate = string.Format("{0:dd/MM/yyyy}", sdr["From_date"]);
                listv.Todate = string.Format("{0:dd/MM/yyyy}", sdr["To_date"]);
                listv.Createddate = string.Format("{0:dd/MM/yyyy}", sdr["Created_date"]);
                listv.Description = sdr["description"].ToString();
                listv.Amount = Convert.ToDecimal(sdr["amount"]);
                listv.Active = Convert.ToInt32(sdr["active"]);
                listv.Loyalitypercentage = Convert.ToInt32(sdr["loyality_percentage"]);
                listv.UpdatedDate = string.Format("{0:dd/MM/yyyy}", sdr["updated_date"]);
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }


    //Method created for creating new new Loyalty Scheme 
    //date :22 july 2015
    [WebMethod]
    public int UpdateLoyalityScheme(string Lsmid, string schemename, string fromdate, string todate, string Points, string Description, string active, string querytype)
    {
        if (Lsmid == "")
        {
            return 0;
        }
        if (schemename == "")
        {
            return 0;
        }
        if (fromdate == "")
        {
            return 0;
        }
        if (todate == "")
        {
            return 0;
        }
        if (Points == "")
        {
            return 0;
        }
        SqlParameter[] param = new SqlParameter[10];
        param[0] = new SqlParameter("@Lsmid", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(Lsmid);
        param[1] = new SqlParameter("@Schemename", SqlDbType.VarChar, 100);
        param[1].Value = schemename;
        param[2] = new SqlParameter("@Fromdate", SqlDbType.DateTime);
        param[2].Value = DateFormat1(fromdate);
        param[3] = new SqlParameter("@Todate", SqlDbType.DateTime);
        param[3].Value = DateFormat1(todate);
        param[4] = new SqlParameter("@Amount", SqlDbType.Money);
        param[4].Value = Convert.ToDecimal(100);
        param[5] = new SqlParameter("@LoyaltyPercentage", SqlDbType.Int);
        param[5].Value = Convert.ToInt32(Points);
        param[6] = new SqlParameter("@description", SqlDbType.VarChar, 1000);
        param[6].Value = Description;
        param[7] = new SqlParameter("@Active", SqlDbType.Int);
        param[7].Value = Convert.ToInt32(active);
        param[8] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[8].Value = querytype;
        param[9] = new SqlParameter("@intResult", SqlDbType.Int);
        param[9].Direction = ParameterDirection.Output;
        int b = objDUT.ExecuteSqlSP(param, "sp_InsertUpdate_LoyalityScheme");
        return b;
    }
    //Method created for checking status of card 
    //date :23 july 2015
    [WebMethod]
    public List<EvoucherStatus> CardStatusCheck(string Card_No, string Mid)
    {
        DataTable dt;
        string st = string.Empty;
        List<EvoucherStatus> EvoucherStatus_List = new List<EvoucherStatus>();
        try
        {
            if (Card_No != "" || Mid != "")
            {
                st = "select epin_master.epinid,'Sregno'=epin_master.LinkTo,'SepinID'=epin_master.sepinid,'Generated_date'=GDate,epin_master.Epinnumber,epin_master.Epincode,'mid'=merchant_master.mid,'MerchantName'=(select isnull(mm.name,'N/A') from merchant_master mm where  mm.mid=merchant_master.mid),'MerchantLoginid'=(select isnull(mn.loginid,'N/A') from merchant_master mn where  mn.mid=merchant_master.mid),'joinid'=(select loginid from member_master where regno=epin_master.RegNo ),'RegistrationStatus'=(case when isnull(epin_master.LinkTo,'')='' then 'Not Registered' Else 'Registered' end),'RegistrationLoginid'=(select isnull(loginid,'N/A') from member_master where regno=epin_master.LinkTo ),'RegistrationName'=(select isnull(fname,'N/A') from member_master where regno=epin_master.LinkTo ),LinkedTo=isnull(epin_master.LinkTo,0)  from  epin_master inner join soldepin on epin_master.sepinid=soldepin.sepinid inner join merchant_master  on soldepin.Refregno=merchant_master.mid where epin_master.eactive=1 and epin_master.Mtype='Merchant' and merchant_master.mid='" + Convert.ToInt32(Mid) + "' and epin_master.EpinNumber='" + Convert.ToDouble(Card_No) + "'";
                dt = objDUT.GetDataTable(st);
                if (dt.Rows.Count > 0)
                {
                    EvoucherStatus estatus = new EvoucherStatus();
                    estatus.EvoucherNo = dt.Rows[0]["Epinnumber"].ToString();
                    estatus.EvoucherCode = dt.Rows[0]["Epincode"].ToString();
                    estatus.GeneratedDate = Convert.ToDateTime(dt.Rows[0]["Generated_date"].ToString()).ToString("dd/MM/yyyy");
                    if (Convert.ToInt32(dt.Rows[0]["SepinID"].ToString()) > 0 && Convert.ToInt32(dt.Rows[0]["LinkedTo"].ToString()) <= 0)
                    {
                        estatus.Status = "Alloted & Not Registered";
                    }
                    else if (Convert.ToInt32(dt.Rows[0]["SepinID"].ToString()) > 0 && Convert.ToInt32(dt.Rows[0]["LinkedTo"].ToString()) > 0)
                    {
                        estatus.Status = "Alloted & Registered";
                    }
                    else if (Convert.ToInt32(dt.Rows[0]["SepinID"].ToString()) <= 0 && Convert.ToInt32(dt.Rows[0]["LinkedTo"].ToString()) <= 0)
                    {
                        estatus.Status = "Not Alloted";
                    }
                    else
                    {
                        estatus.Status = "Invalid Card Number";
                    }
                    estatus.Sold_UserID = dt.Rows[0]["MerchantLoginid"].ToString();
                    estatus.Sold_Username = dt.Rows[0]["MerchantName"].ToString();
                    estatus.Join_UsreID = dt.Rows[0]["RegistrationLoginid"].ToString();
                    estatus.Join_Username = dt.Rows[0]["RegistrationName"].ToString();
                    EvoucherStatus_List.Add(estatus);
                }
                else
                {
                    EvoucherStatus edd = new EvoucherStatus();
                    edd.Status = "Invalid Card Number";
                    EvoucherStatus_List.Add(edd);
                    return EvoucherStatus_List;
                }
            }
        }
        catch (Exception em)
        {
            sdr.Dispose();
        }
        return EvoucherStatus_List;
    }

    //Method created for checking status of card 
    //date :23 july 2015
    [WebMethod]
    public long GetregnoByLoginId(string loginid)
    {
        long regno = 0;
        Utility obJUT = new Utility();
        if (loginid != "")
        {
            regno = Convert.ToInt64(objUT.GetRegNo(loginid));
            return regno;
        }
        return 0;
    }

    //Method created for linking member to card 
    //date :24 july 2015
    [WebMethod]
    public int LinkMemberToCard(string Registrationno, string cardno)
    {
        int result = 0;
        if (Convert.ToInt32(Registrationno) > 0 && Convert.ToInt64(cardno) > 0)
        {
            int regn = Convert.ToInt32(objDUT.GetScalar("Select Count(*) from member_master where isnull(active,0)=1 and regno='" + Convert.ToInt32(Registrationno) + "'"));
            int card = Convert.ToInt32(objDUT.GetScalar("Select Count(*) from epin_master where isnull(eactive,0)=1 and Mtype='Merchant' and  isnull(LinkTo,0)=0  and epinnumber='" + Convert.ToInt64(cardno) + "'"));
            if (regn == 1 && card == 1)
            {
                string st = "Update epin_master set LinkTo=" + Convert.ToInt32(Registrationno) + " where EpinNumber='" + Convert.ToInt64(cardno) + "'";
                result = objDUT.ExecuteSql(st);
                return result;
            }
        }
        return result;
    }
    /// <summary>
    /// Purpose : this funcation use for showing master settings
    /// Pages : master_settings
    /// </summary>
    [WebMethod]
    public List<MasterSettings> getMastersettings()
    {
        List<MasterSettings> EvoucherList = new List<MasterSettings>();
        try
        {
            string st = "select * from master_settings where active=1";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                MasterSettings listv = new MasterSettings();
                listv.Msid = Convert.ToInt32(sdr["msid"].ToString());
                listv.Caption = sdr["caption"].ToString();
                listv.clubContd = sdr["clubCond"].ToString();
                listv.clubDesc = sdr["clubDesc"].ToString();
                listv.Active = Convert.ToInt32(Convert.ToDouble(sdr["Active"]));
                listv.Limits = Convert.ToDecimal(sdr["Limits"].ToString());
                listv.MinValue = string.Format("{0:f}", sdr["MinValue"]);
                listv.MaxValue = string.Format("{0:f}", sdr["MaxValue"]);
                listv.Editable = Convert.ToInt32(Convert.ToDouble(sdr["Editable"]));

                EvoucherList.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return EvoucherList;
    }

    [WebMethod]
    public int UpdateMastersettings(string promoterfee, string msp, string cm, string GL, string MB, string d, string AD, string MINVALUE, string MAXVALUE, string PCV, string VAT, string SA, string SD, string ST, string SCV, string STV, string RCC)
    {
        decimal prolimit = Convert.ToDecimal(promoterfee);
        decimal MINVALUE1 = Convert.ToDecimal(MINVALUE);
        decimal MAXVALUE1 = Convert.ToDecimal(MAXVALUE);
        decimal ADlimit = Convert.ToDecimal(AD);
        decimal cashlimit = Convert.ToDecimal(msp);
        decimal rewardlimit = Convert.ToDecimal(cm);
        decimal gl = Convert.ToDecimal(GL);
        decimal MB1 = Convert.ToDecimal(MB);
        decimal d1 = Convert.ToDecimal(d);
        decimal PCV1 = Convert.ToDecimal(PCV);
        decimal VAT1 = Convert.ToDecimal(VAT);
        decimal SA1 = Convert.ToDecimal(SA);
        decimal SCV1 = Convert.ToDecimal(SCV);
        decimal STV1 = Convert.ToDecimal(STV);
        decimal RCC1 = Convert.ToDecimal(RCC);
        int SD1 = Convert.ToInt32(SD);
        int ST1 = Convert.ToInt32(ST);
        int result = 0;
        if (prolimit >= 0)
        {
            int preresult1 = objDUT.ExecuteSql("update kit_master set kitprice=" + PCV1 + ",kitbv=" + PCV1 + " where kid=6");
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + prolimit + " where caption='PromoterFee'");
            result = preresult;
        }
        if (ADlimit >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + ADlimit + ",MinValue=" + MINVALUE1 + ",MaxValue=" + MAXVALUE1 + " where caption='AutoDeductingFee'");
            result = preresult;
        }
        if (cashlimit >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + cashlimit + " where caption='MSP'");
            result = preresult;
        }
        if (rewardlimit >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + rewardlimit + " where caption='CompanyMargin'");
            result = preresult;
        }
        if (gl >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + d1 + " where caption='DirectMargin'");
            result = preresult;
        }
        if (MB1 >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + gl + " where caption='GenerationLevel'");
            result = preresult;
        }
        if (d1 >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + MB + " where caption='MonthlyBonus'");
            result = preresult;
        }
        if (PCV1 >= 0)
        {
            int preresult1 = objDUT.ExecuteSql("update kit_master set kitprice=" + PCV1 + " where kid=1");
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + PCV1 + " where caption='CardFees'");
            result = preresult;
        }
        if (VAT1 >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + VAT1 + " where caption='VAT'");
            result = preresult;
        }
        if (ST1 >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + ST1 + " where caption='ShippingType'");
            result = preresult;
        }
        if (SA1 >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + SA1 + " where caption='ShippingCharge'");
            result = preresult;
        }
        if (SD1 >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + SD1 + " where caption='ShippingDeducted'");
            result = preresult;
        }
        if (SCV1 >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + SCV1 + " where caption='ShippingChargeVoucher'");
            result = preresult;
        }
        if (STV1 >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + STV1 + " where caption='ShippingDeductedVoucher'");
            result = preresult;
        }
        if (RCC1 >= 0)
        {
            int preresult = objDUT.ExecuteSql("update master_Settings set Limits=" + RCC1 + " where caption='ReloadableCardCharge'");
            result = preresult;
        }
        return result;
    }
    /// <summary>
    /// Purpose : Check Old Password Valid or Not
    /// page : ProfileEdit.aspx
    /// </summary>
    [WebMethod]
    public string CheckMerchantOldPassword(string loginid, string oldpassword)
    {
        string status = "false";
        try
        {
            string query = "Select pass from merchant_master  where loginid='" + loginid + "' and  pass='" + oldpassword + "'";
            string oldpass = Convert.ToString(objDUT.GetScalar(query));
            if (oldpass.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    /// <summary>
    /// Purpose : Check Old Password Valid or Not
    /// page : ProfileEditView.aspx
    /// </summary>
    [WebMethod]
    public string UpdatePasswordMerchant(string loginid, string oldpassword, string newpassword)
    {
        string status = "false";
        try
        {
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@Newpassword", SqlDbType.VarChar, 100);
            param[1].Value = newpassword;
            param[2] = new SqlParameter("@oldpassword", SqlDbType.VarChar, 100);
            param[2].Value = oldpassword;
            param[3] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            param[3].Direction = ParameterDirection.Output;

            int result = objDUT.ExecuteSqlSP(param, "sp_UpdateMerchantPassword");

            if (result > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }
    [WebMethod]
    public List<Merchant_Details> GetPromoter(string LoginID)
    {
        List<Merchant_Details> memList = new List<Merchant_Details>();
        if (LoginID != "" || LoginID != null)
        {
            string query = string.Empty;
            query = "select (fname+' '+isnull(lname,'')) as name,promoter=isnull(ispromoter,0),* from member_master where (loginid='" + LoginID + "' or MemCode='" + LoginID + "')";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Merchant_Details mem = new Merchant_Details();
                mem.mid = Convert.ToInt32(sdr["regno"]);
                mem.name = sdr["name"].ToString();
                mem.mobile = sdr["mobile"].ToString();
                mem.Isblocked = Convert.ToInt32(sdr["ispromoter"].ToString());
                mem.emailid = sdr["loginid"].ToString();
                mem.Requested_date = string.Format("{0:dd/MM/yyyy}", sdr["regdate"]);
                mem.Activation_date = string.Format("{0:dd/MM/yyyy}", sdr["doc"]);
                mem.ZipCode = sdr["pincode"].ToString();
                memList.Add(mem);
            }
            return memList;
        }
        return memList;
    }
    [WebMethod]
    public List<Merchant_Details> GetReseller(string LoginID)
    {
        List<Merchant_Details> memList = new List<Merchant_Details>();
        if (LoginID != "" || LoginID != null)
        {
            string query = string.Empty;
            query = "select (fname+' '+isnull(lname,'')) as name,promoter=isnull(confpayno,0),* from member_master where (loginid='" + LoginID + "' or MemCode='" + LoginID + "')";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Merchant_Details mem = new Merchant_Details();
                mem.mid = Convert.ToInt32(sdr["regno"]);
                mem.name = sdr["name"].ToString();
                mem.mobile = sdr["mobile"].ToString();

                mem.Isblocked = Convert.ToInt32(sdr["promoter"].ToString());

                mem.emailid = sdr["loginid"].ToString();
                mem.Requested_date = string.Format("{0:dd/MM/yyyy}", sdr["regdate"]);
                mem.Activation_date = string.Format("{0:dd/MM/yyyy}", sdr["doc"]);
                mem.ZipCode = sdr["pincode"].ToString();
                memList.Add(mem);
            }
            return memList;
        }
        return memList;
    }
    [WebMethod]
    public List<ProductOrderToday> getProductOrderToday(string loginid, string DateYear, string DateMonth, string orderno, string status, string Invoice)
    {
        sdr = null;
        string st = null;
        if (DateYear == "")
        {
            DateYear = "";
            DateMonth = "";
        }

        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            if (status == "0")
            {
                st = "select Mname=M.Name, pot.mpoid,pot.regno,pot.OrderNo,pot.invno,pot.invdate,pot.orderdate,pot.GBP,pot.LRP,pot.IdeaRedeem,pot.CashBack from Product_order_today pot,Merchant_master M where pot.ADID=M.MID and pot.regno='" + loginid + "' ";
            }
            else
            {

                st = "select Mname=M.Name, pot.mpoid,pot.regno,pot.OrderNo,pot.invno,pot.invdate,pot.orderdate,pot.GBP,pot.LRP,pot.IdeaRedeem,pot.CashBack from Product_order_today pot,Merchant_master M where pot.ADID=M.MID  and  pot.regno='" + loginid + "' ";
            }
            if (orderno != "")
            {
                st = st + " and pot.orderno='" + orderno + "' ";
            }
            if (Invoice != "")
            {
                st = st + " and pot.invno='" + Invoice + "' ";
            }
            if (DateYear != "")
            {
                st = st + " and DATEPART(YYYY,pot.invdate)='" + DateYear + "' ";
            }
            if (DateMonth != "")
            {
                st = st + " and DATEPART(mm,pot.invdate)='" + DateMonth + "' ";
            }
            st = st + " order by pot.mpoid desc ";

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday listv = new ProductOrderToday();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["Mname"].ToString();
                listv.orderno = sdr["orderno"].ToString();
                listv.GBP = string.Format("{0:f}", sdr["GBP"]);
                listv.CashBack = string.Format("{0:f}", sdr["CashBack"]);
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.LRP = string.Format("{0:f}", sdr["LRP"]);
                listv.noofitems = Convert.ToInt32(0);
                // listv.Activeclass = sdr["status"].ToString();
                // listv.oActive = sdr["orderstatus"].ToString();
                listv.Invoice = sdr["invno"].ToString();
                //listv.Activeclass = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                // listv.Packname = Convert.ToInt32(sdr["s"].ToString()) == 1 ? "success" : "warning";


                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }

    [WebMethod]
    public List<YearAndMonth> getYearAndMonth(string YearMonthType, string YearString)
    {

        List<YearAndMonth> YearMonthlist = new List<YearAndMonth>();
        try
        {
            DateTime saveNow = DateTime.Now;

            if (YearMonthType == "Year")
            {
                for (int i = saveNow.Year; i > 2014; i--)
                {
                    YearAndMonth listv = new YearAndMonth();
                    listv.Year = i.ToString();
                    listv.MonthID = i.ToString();
                    YearMonthlist.Add(listv);
                }
            }
            else
            {

                DateTimeFormatInfo info = DateTimeFormatInfo.GetInstance(null);
                if (YearString != "0")
                {
                    int yearno = DateTime.Now.Year;
                    int monthno = DateTime.Now.Month;
                    if (Convert.ToInt32(YearString) == yearno)
                    {

                        for (int i = 1; i < monthno + 1; i++)
                        {
                            YearAndMonth listv = new YearAndMonth();
                            listv.Month = info.GetMonthName(i);
                            listv.MonthID = i.ToString();
                            YearMonthlist.Add(listv);
                        }

                    }
                    else
                    {
                        for (int i = 1; i < 13; i++)
                        {
                            YearAndMonth listv = new YearAndMonth();
                            listv.Month = info.GetMonthName(i);
                            listv.MonthID = i.ToString();
                            //DDmonth.Items.Add(new ListItem(info.GetMonthName(i), i.ToString()));
                            YearMonthlist.Add(listv);
                        }
                    }

                }
                else
                {

                    for (int i = 1; i < 13; i++)
                    {
                        YearAndMonth listv = new YearAndMonth();
                        listv.Month = info.GetMonthName(i);
                        listv.MonthID = i.ToString();
                        //DDmonth.Items.Add(new ListItem(info.GetMonthName(i), i.ToString()));
                        YearMonthlist.Add(listv);
                    }


                }

            }

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return YearMonthlist;
    }
    [WebMethod]
    public List<YearAndMonth> getCutoffMonth(string YearString)
    {
        sdr = null;
        string StrQuery = null;
        List<YearAndMonth> YearMonthlist = new List<YearAndMonth>();
        try
        {
            int abc = 1;
            int i = 0;
            // StrQuery = "select payid,FORMAT(dateadd(m,-1,payto), 'dd-MMMM') as date from Payout where payid >=1";
            StrQuery = "select payid,pay=(cast(payid as varchar)+'->'+convert(varchar(10),payfrom,103)+'-'+convert(varchar(10),payTo,103)) from Payout where payid >=1";
            if (YearString != "0")
            {
                //StrQuery = StrQuery + " and DATEPART(YYYY,payto)='" + YearString + "' ";
                StrQuery = StrQuery + " and DATEPART(YYYY,payto)='" + YearString + "' ";
            }
            StrQuery = StrQuery + " Order by payid Desc";
            DataTable dt = objDUT.GetDataTable(StrQuery);
            if (dt.Rows.Count > 0)
            {
                abc = dt.Rows.Count;
                sdr = objDUT.GetDataReader(StrQuery);
                while (sdr.Read())
                {
                    i++;
                    YearAndMonth listv = new YearAndMonth();
                    listv.Year = sdr["pay"].ToString();
                    listv.MonthID = sdr["payid"].ToString();
                    YearMonthlist.Add(listv);
                }
                sdr.Dispose();
            }





        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return YearMonthlist;
    }

    [WebMethod]
    public List<ProductOrderToday> getteamstatus(string regno, string month)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            SqlParameter[] param = new SqlParameter[2];
            param[0] = new SqlParameter("@mRegno", SqlDbType.BigInt);
            param[0].Value = Convert.ToInt64(regno);
            param[1] = new SqlParameter("@payid", SqlDbType.Int);
            param[1].Value = Convert.ToInt32(month);
            sdr = objDUT.GetDataReaderSP(param, "Sp_getTeamstatus");
            while (sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.Username = sdr["regno"].ToString();
                mail.Invoice = sdr["cardno"].ToString();
                mail.orderno = sdr["name"].ToString();
                mail.Activeclass = sdr["introposm"].ToString();
                mail.Icon = sdr["g2"].ToString();
                mail.LRP = sdr["g3"].ToString();
                mail.noofitems = Convert.ToInt32(sdr["g4"].ToString());
                mail.orderdate = sdr["g5"].ToString();
                mail.Paydate = sdr["total"].ToString();
                mail.ppm1 = sdr["mobile"].ToString();
                mail.ppm2 = sdr["city"].ToString();
                Requestlist.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }




    [WebMethod]
    public List<payoutdetails> getStatement(string regno, string fromdate, string todate)
    {
        sdr = null;
        string st = null;
        List<payoutdetails> Requestlist = new List<payoutdetails>();
        try
        {
            if (regno != "")
            {
                st = "select regno,transdate,remark,debit,credit from member_account where regno=" + regno + " order by acid desc";
            }
            else
            {
                st = "select regno,transdate,remark,debit,credit from member_account";
            }
            if (fromdate != "")
            {

            }
            if (todate != "")
            {

            }
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                payoutdetails listv = new payoutdetails();
                listv.regno = Convert.ToInt32(sdr["regno"].ToString());
                listv.name = sdr["remark"].ToString();
                listv.batchconfdate = sdr["transdate"].ToString();
                listv.netpayable = string.Format("{0:f}", sdr["debit"]);
                listv.totalamont = string.Format("{0:f}", sdr["credit"]);
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }
    [WebMethod]
    public List<transEvoucher> TransactionEvoucherListmerchant(string kid, string solddate_from, string solddate_to, string loginid, string mtype, string transno)
    {
        if (solddate_from != "")
        {
            string[] a1 = solddate_from.Split('/');

            solddate_from = a1[1] + "/" + a1[0] + "/" + a1[2];

        }
        if (solddate_to != "")
        {

            string[] a2 = solddate_to.Split('/');

            solddate_to = a2[1] + "/" + a2[0] + "/" + a2[2];
        }

        List<transEvoucher> TransEvoucherList = new List<transEvoucher>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[6];
            param[0] = new SqlParameter("@kid", SqlDbType.VarChar, 10);
            param[0].Value = transno;
            param[1] = new SqlParameter("@sold_date_from", SqlDbType.VarChar, 50);
            param[1].Value = solddate_from;
            param[2] = new SqlParameter("@sold_date_to", SqlDbType.VarChar, 50);
            param[2].Value = solddate_to;
            param[3] = new SqlParameter("@loginid", SqlDbType.VarChar, 500);
            param[3].Value = loginid;
            param[4] = new SqlParameter("@mtype", SqlDbType.VarChar, 500);
            param[4].Value = mtype;
            param[5] = new SqlParameter("@Transactionno", SqlDbType.VarChar, 500);
            param[5].Value = transno;
            sdr = objDUT.GetDataReaderSP(param, "sp_MerchantTransactionList");
            while (sdr.Read())
            {
                transEvoucher translistv = new transEvoucher();
                translistv.Id = sdr["setransno"].ToString();
                translistv.Date = Convert.ToDateTime(sdr["SEDate"]).ToString("dd/MM/yyyy");
                translistv.Quantity = sdr["seqty"].ToString();
                //translistv.kittype = "CARD";
                translistv.kitprice = string.Format("{0:f}", Convert.ToDouble(sdr["kprice"].ToString()));
                translistv.Amount = string.Format("{0:f}", Convert.ToDouble(sdr["seamount"].ToString()));
                translistv.loginid = sdr["allotfrom"].ToString();
                translistv.Name = sdr["allotto"].ToString();
                translistv.Paymentmode = sdr["sepaymode"].ToString();
                TransEvoucherList.Add(translistv);
            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return TransEvoucherList;

    }
    [WebMethod]
    public List<string> GetAutoCompleteData1(string cardnumber)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select DISTINCT top 5 MemCode from Member_master where (loginid LIKE '%" + cardnumber + "%' or MemCode LIKE '%" + cardnumber + "%') and regno>2");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["MemCode"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Card Number");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }
    [WebMethod]
    public List<string> GetAutoCompleteData2(string cardnumber)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select DISTINCT top 5 MemCode from Member_master where (loginid LIKE '%" + cardnumber + "%' or MemCode LIKE '%" + cardnumber + "%') and regno>2 and isnull(isreseller,0)=1");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["MemCode"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Card Number");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }
    /// <summary>
    /// Method to get purchase list for purchase report
    /// </summary>
    /// <param name="orderno"></param>
    /// <param name="orderdate"></param>
    /// <param name="merchant"></param>
    /// <param name="customer"></param>
    /// <returns>list of all purchase order </returns>
    [WebMethod]
    public List<Product_Order> getpurchaselist(string orderno, string orderfromdate, string ordertodate, string merchant, string customer)
    {
        sdr = null;
        string st = null;
        if (orderfromdate != "")
        {
            string[] a1 = orderfromdate.Split('/');
            orderfromdate = a1[1] + "/" + a1[0] + "/" + a1[2];

        }
        if (ordertodate != "")
        {
            string[] a2 = ordertodate.Split('/');
            ordertodate = a2[1] + "/" + a2[0] + "/" + a2[2];
        }
        List<Product_Order> Requestlist = new List<Product_Order>();
        try
        {
            st = "select po.orderno,po.orderdate,merchant_name =(select Name from merchant_master where Mid in (select brid from product_order_today)),Customer_name=(select fname from member_master where regno in (select regno from product_order_today)),po.Gbp,po.cashback,po.lrp  from product_order_today po,merchant_master m,member_master mm where orderno<>0";

            if (orderno != "0")
            {
                st = st + " and po.orderno ='" + orderno + "' ";
            }
            if (orderfromdate != "")
            {
                st = st + "and convert(date,po.orderdate,103) >='" + orderfromdate + "'";
            }
            if (ordertodate != "")
            {
                st = st + "and convert(date,po.orderdate,103) <='" + ordertodate + "' ";
            }
            if (merchant != "0")
            {
                st = st + " and m.name ='" + merchant + "' ";
            }
            if (customer != "0")
            {
                st = st + " and mm.fname ='" + merchant + "' ";
            }
            st = st + " order by po.orderno desc ";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Product_Order listv = new Product_Order();
                listv.OrderNo = Convert.ToString(sdr["orderno"].ToString());
                listv.OrderDate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.merchant = sdr["merchant_name"].ToString();
                listv.customer = sdr["Customer_name"].ToString();
                listv.gbp = string.Format("{0:f}", sdr["Gbp"]);
                listv.cashback = string.Format("{0:f}", sdr["cashback"]);
                listv.lrp = string.Format("{0:f}", sdr["lrp"]);
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }
    [WebMethod]
    public List<ProductOrderToday> getProductOrderTodaymerchant(string loginid, string DateYear, string DateMonth, string orderno, string status, string Invoice)
    {
        sdr = null;
        string st = null;
        if (DateYear == "")
        {
            DateYear = "";
            DateMonth = "";
        }

        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            if (status == "0")
            {
                st = "select p.mpoid,m.MemCode,invNo,invdate,totalamount,totalbv,msp=(select msp from merchant_master where mid=p.brid),cashback,lrp,status=(case when isnull(p.status,0)=1 then 'Confirmed' else 'Pending' end) from product_order_today p,member_master m where p.regno=m.regno and p.brid='" + loginid + "' ";
            }
            else
            {

                st = "select p.mpoid,m.MemCode,invNo,invdate,totalamount,totalbv,msp=(select msp from merchant_master where mid=p.brid),cashback,lrp,status=(case when isnull(p.status,0)=1 then 'Confirmed' else 'Pending' end) from product_order_today p,member_master m where p.regno=m.regno and p.brid='" + loginid + "'";
            }
            if (orderno != "")
            {
                st = st + " and p.orderno='" + orderno + "' ";
            }
            if (Invoice != "")
            {
                st = st + " and p.invno='" + Invoice + "' ";
            }
            if (DateYear != "")
            {
                st = st + " and DATEPART(YYYY,p.invdate)='" + DateYear + "' ";
            }
            if (DateMonth != "")
            {
                st = st + " and DATEPART(mm,p.invdate)='" + DateMonth + "' ";
            }
            st = st + " order by p.mpoid desc ";

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday listv = new ProductOrderToday();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["MemCode"].ToString();
                listv.orderno = sdr["msp"].ToString();
                listv.GBP = string.Format("{0:f}", sdr["totalamount"]);
                listv.CashBack = string.Format("{0:f}", sdr["CashBack"]);
                listv.orderdate = string.Format("{0:dd/MM/yyyy}", sdr["invdate"]);
                listv.LRP = string.Format("{0:f}", sdr["LRP"]);
                listv.noofitems = Convert.ToInt32(0);
                listv.Activeclass = sdr["status"].ToString();
                listv.TotavWallet = sdr["totalbv"].ToString();
                listv.Invoice = sdr["invno"].ToString();
                //listv.Activeclass = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                // listv.Packname = Convert.ToInt32(sdr["s"].ToString()) == 1 ? "success" : "warning";


                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }



    [WebMethod]
    public int sendmail(string mid)
    {
        sdr = null;
        string st = null;
        int result = 0, result1 = 0;
        if (Convert.ToInt32(mid) > 0)
        {
            st = "select name,mobile,loginid,pass,emailid,Msp,epinnumber from merchant_master where mid='" + Convert.ToInt32(mid) + "'";
            DataTable tb = objDUT.GetDataTable(st);
            result = sendmailtomerchant(tb.Rows[0]["loginid"].ToString(), tb.Rows[0]["pass"].ToString(), tb.Rows[0]["emailid"].ToString(), tb.Rows[0]["msp"].ToString(), tb.Rows[0]["name"].ToString());
            result1 = sendmailtomember(tb.Rows[0]["mobile"].ToString(), tb.Rows[0]["pass"].ToString(), tb.Rows[0]["emailid"].ToString(), tb.Rows[0]["epinnumber"].ToString(), tb.Rows[0]["name"].ToString(), tb.Rows[0]["loginid"].ToString());
        }
        if (result == 1 && result1 == 1)
        {
            return 1;
        }
        return 0;
    }

    [WebMethod]
    public int sendmailtomerchant(string merchantid, string password, string emailid, string msp, string name)
    {
        if (merchantid != "" && password != "" && emailid != "" && msp != "")
        {
            try
            {
				string maildetail = (objDUT.GetScalar("select default_value from company_settings where caption='Sender Email SMTP'").ToString());
            string SenderEmail = (objDUT.GetScalar("select default_value  from Company_settings where caption='Sender Email'").ToString());
            string SenderEmailPassword = (objDUT.GetScalar("select default_value from company_settings where caption='Sender Email Password'").ToString());
			
			string comImage = (objDUT.GetScalar("select default_value from company_settings where caption='Company Logo'").ToString());
			string comName = (objDUT.GetScalar("select default_value from company_settings where caption='CompanyName'").ToString());
			
				
                String SBody;
                SBody = "<table align='center' border='0' cellpadding='0' font-family: Calibri; cellspacing='5' style='width: 100%; color: black; background-color: #ffffff; border: #484848 solid 1px; color:#000000; font-size: 10pt; text-align:justify;'>";
                SBody += "<tr style='width: 100%; background-color:#fffff;'><td align='left' style=' padding:5px 5px 5px 5px; font-size: small;color: #ffffff;font-weight: bold;' valign='top' colspan='3' >";
                SBody += "<img ID='Image1' align='right' width='100px' height='50px' src='http://idearewardscard.com/img/print_logo.png'/><br><br><hr style=' weight:4px; height:2 px;color:Aliceblue;' />";
                SBody += "</td></tr>";
                SBody += "<tr><td colspan='3' align='Left'><br></td></tr>";
                SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' >Dear " + name + ",<br><br></td></tr>";
                SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' >&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Idea Reward card welcomes you in our group.  We are pleased to inform you the following details for your future reference. <br><br></td></tr>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Merchant Id:" + merchantid + "<br><br>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Password:" + password + "<br><br>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Email id:" + emailid + "<br><br>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >MSP:" + msp + "<br><br>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Once Again we are thanks full to you to choosing Idea Reward Card service.<br><br>";
                SBody += "</td></tr>";
                SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' ><br>Team-Idea Rewards Card<br><br></td></tr>";
                SBody += "Declaimer: This is an system generated email please don’t reply<br><br>";
                SBody += "</td></tr>";
                SBody += "</table>";

                //--------------New Code
                System.Net.Mail.MailMessage Email;
                Email = new System.Net.Mail.MailMessage("noreply@kjlife.biz", emailid);
                Email.IsBodyHtml = true;
                Email.Subject = " Merchant Welcome message from IdeaRewardsCard";
                Email.Priority = System.Net.Mail.MailPriority.High;
                //    System.Net.Mail.MailAddress ad = new MailAddress("devendra@alpssoftech.com");
                //    Email.Bcc.Add(ad);
                Email.Body = SBody;
                System.Net.NetworkCredential webmail = new System.Net.NetworkCredential("noreply@kjlife.biz", "Noreply123$%^");
                System.Net.Mail.SmtpClient ms = new SmtpClient("mail.alpssoftech.us");
                ms.Credentials = webmail;
                ms.Send(Email);
                return 1;
            }
            catch (Exception ex)
            {
                return 0;
            }
        }
        return 1;
    }

    [WebMethod]
    public int sendmailtomember(string mobileno, string password, string emailid, string Cardno, string name, string loginid)
    {
        if (mobileno != "" && password != "" && emailid != "" && Cardno != "" && loginid != "" && name != "")
        {
            try
            {
                String SBody;
                SBody = "<table align='center' border='0' cellpadding='0' font-family: Calibri; cellspacing='5' style='width: 100%; color: black; background-color: #ffffff; border: #484848 solid 1px; color:#000000; font-size: 10pt; text-align:justify;'>";
                SBody += "<tr style='width: 100%; background-color:#fffff;'><td align='left' style=' padding:5px 5px 5px 5px; font-size: small;color: #ffffff;font-weight: bold;' valign='top' colspan='3' >";
                SBody += "<img ID='Image1' align='right' width='100px' height='50px' src='http://idearewardscard.com/img/print_logo.png'/><br><br><hr style=' weight:4px; height:2 px;color:Aliceblue;' />";
                SBody += "</td></tr>";
                SBody += "<tr><td colspan='3' align='Left'><br></td></tr>";
                SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' >Dear " + name + ",<br><br></td></tr>";
                SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' >&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Idea Reward Card Team welcomes you in our group. Please Note the following <br><br></td></tr>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Details:<br><br>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Emailid:" + emailid + "<br><br>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Mobile No.:" + mobileno + "<br><br>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >User Name.:" + loginid + "<br><br>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Password:" + password + "<br><br>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Card Number:" + Cardno + "<br><br>";
                SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Once Again we are thanks full to you to choosing Idea Reward Card service.<br><br>";
                SBody += "</td></tr>";
                SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' ><br>Team-Idea Rewards Card<br><br></td></tr>";
                SBody += "Declaimer: This is an system generated email please don’t reply<br><br>";
                SBody += "</td></tr>";
                SBody += "</table>";

                //--------------New Code
                System.Net.Mail.MailMessage Email;
                Email = new System.Net.Mail.MailMessage("noreply@kjlife.biz", emailid);
                Email.IsBodyHtml = true;
                Email.Subject = "Customer Welcome Message from IdeaRewardsCard";
                Email.Priority = System.Net.Mail.MailPriority.High;
                //    System.Net.Mail.MailAddress ad = new MailAddress("devendra@alpssoftech.com");
                //    Email.Bcc.Add(ad);
                Email.Body = SBody;
                System.Net.NetworkCredential webmail = new System.Net.NetworkCredential("noreply@kjlife.biz", "Noreply123$%^");
                System.Net.Mail.SmtpClient ms = new SmtpClient("mail.alpssoftech.us");
                ms.Credentials = webmail;
                ms.Send(Email);
                return 1;

            }
            catch (Exception ex)
            {
                return 0;
            }
        }
        return 0;
    }

    [WebMethod]
    public List<ProductOrderToday> GetTeamListGeneration(string regno, string DateYear, string Payid, string side, string desig, string qd, string type)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {

            if (DateYear == "-1")
            {
                DateYear = "0";
            }
            if (Payid == "-1")
            {
                Payid = "0";
            }
            if (desig == "-1")
            {
                desig = "";
            }
            SqlParameter[] param = new SqlParameter[4];

            param[0] = new SqlParameter("@mregno", SqlDbType.BigInt, 8);
                                            
            param[0].Value = regno;


            param[1] = new SqlParameter("@side", SqlDbType.VarChar, 1);
            param[1].Value = desig;        
            param[2] = new SqlParameter("@payid", SqlDbType.Int);
            if (Convert.ToInt32(Payid) == 0)
            {
                param[2].Value = 0;
            }
            else
            {
                param[2].Value = Convert.ToInt32(Payid);
            }
            param[3] = new SqlParameter("@type", SqlDbType.VarChar, 1000);
            param[3].Value = type;
           // param[4] = new SqlParameter("@type", SqlDbType.VarChar, 1000);
           // param[4].Value = type;
            sdr = objDUT.GetDataReaderSP(param, "usp_GetBinaryListPaywise");
            while (sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.regno = sdr["regno"].ToString();
                mail.Username = sdr["loginid"].ToString();
                mail.name = sdr["fname"].ToString();
                mail.DOC = sdr["doc"].ToString();
                mail.Sponsorid = sdr["introducer"].ToString();
                mail.parentid = sdr["parent"].ToString();
                mail.DOA = sdr["DOJ"].ToString();
                mail.ocity = sdr["ocity"].ToString();
                mail.Pv = sdr["ocity"].ToString();
                mail.kitcode = sdr["Kitcode"].ToString();
                mail.changestatus = sdr["designame"].ToString();
                mail.Directmem = sdr["directmembers"].ToString();
                mail.ActBv = sdr["ActivationBV"].ToString();
                mail.Repbv = sdr["Repurchase"].ToString();
                Requestlist.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }






    [WebMethod]
    public List<YearAndMonth> Getlist(string type)
    {
        sdr = null;
        string StrQuery = null;
        List<YearAndMonth> YearMonthlist = new List<YearAndMonth>();
        try
        {
            StrQuery = "select pid,pname from product_master order by pname";
            sdr = objDUT.GetDataReader(StrQuery);
            while (sdr.Read())
            {
                YearAndMonth listv = new YearAndMonth();
                listv.Year = sdr["pid"].ToString();
                listv.MonthID = sdr["pname"].ToString();
                YearMonthlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return YearMonthlist;
    }
    [WebMethod]
    public List<YearAndMonth> GetLinkedCard(string regno)
    {
        sdr = null;
        string StrQuery = null;
        List<YearAndMonth> YearMonthlist = new List<YearAndMonth>();
        try
        {
            //StrQuery = "select id=(cast(cast(m.MemCode as varchar(20)) +'=>'+ cast((select distinct count( e1.epinnumber ) from epin_master e1 where  e1.linkto=m.regno) as varchar(20)) as varchar(50))),m.MemCode,counter=(select distinct count( e1.epinnumber ) from epin_master e1 where  e1.linkto=m.regno) from soldepin_details sd,epin_master e,member_master m where sd.epinnumber=e.epinnumber and e.linkto=m.regno and sd.sepinid in(select sepinid from soldepin where refregno=" + regno + ") and e.linkto<>0 group by m.MemCode,e.linkto,m.regno";
            //StrQuery = "select id=(select MemCode from member_master where regno=e.linkto)+'=>'+cast(count(e.linkto) as varchar(10)),MemCode=(select MemCode from member_master where regno=e.linkto),counter=(count(e.linkto)) from epin_master e,member_master m  where e.epinnumber=m.MemCode and fname='' and  e.epinnumber in(select distinct epinnumber from soldepin_details where sepinid in(select sepinid from soldepin where refregno=" + regno + " and mtype='Member')) and isnull(linkto,0)>0 group by e.linkto";
            StrQuery = "select id=(select MemCode from member_master where regno=e.linkto)+'=>'+cast(count(e.linkto) as varchar(10)),MemCode=(select MemCode from member_master where regno=e.linkto),counter=(count(e.linkto)) from epin_master e,member_master m  where e.epinnumber=m.MemCode and fname='' and  e.epinnumber in(select distinct sd.epinnumber from soldepin_details sd where sd.sepinid in(select sepinid from soldepin where refregno=" + regno + " and mtype='Member') and sd.epinnumber not in ( select distinct epinnumber   from soldepin_details  where sepinid in (select sepinid from soldepin where fromrefregno=" + regno + " and frommtype='Member' and refregno<>" + regno + ") )) and isnull(linkto,0)>0 group by e.linkto";
            sdr = objDUT.GetDataReader(StrQuery);
            while (sdr.Read())
            {
                YearAndMonth listv = new YearAndMonth();
                listv.Year = sdr["MemCode"].ToString();
                listv.MonthID = sdr["id"].ToString();
                listv.Month = sdr["counter"].ToString();
                YearMonthlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return YearMonthlist;
    }


    [WebMethod]
    public List<ProductOrderToday> GetteamBusiness(string regno, string type, string ID, string YearValue, string MonthValue, string generation, string cardno, string typelist, string orderno)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            if (generation == "--Generation--")
            {
                generation = "0";
            }
            if (generation == "-1")
            {
                generation = "0";
            }
            if (MonthValue == null)
            {
                MonthValue = "0";
            }
            if (Convert.ToInt32(MonthValue) <= 0)
            {
                MonthValue = "0";
            }
            if (Convert.ToInt32(ID) <= 0)
            {
                ID = "0";
            }
            SqlParameter[] param = new SqlParameter[8];
            param[0] = new SqlParameter("@mRegno", SqlDbType.BigInt);
            param[0].Value = Convert.ToInt64(regno);
            param[1] = new SqlParameter("@generation", SqlDbType.Int);
            param[1].Value = Convert.ToInt32(generation);
            param[2] = new SqlParameter("@payid", SqlDbType.Int);
            param[2].Value = Convert.ToInt32(MonthValue);
            param[3] = new SqlParameter("@cardno", SqlDbType.VarChar, 50);
            param[3].Value = cardno;
            param[4] = new SqlParameter("@typecondition", SqlDbType.Int);
            param[4].Value = type;
            param[5] = new SqlParameter("@id", SqlDbType.Int);
            param[5].Value = Convert.ToInt32(ID);
            param[6] = new SqlParameter("@orderno", SqlDbType.VarChar, 100);
            param[6].Value = orderno;
            param[7] = new SqlParameter("@condition", SqlDbType.VarChar, 50);
            param[7].Value = typelist;
            sdr = objDUT.GetDataReaderSP(param, "Sp_getTeamBussinessGeneration");
            while (sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.changestatus = sdr["mpoid"].ToString();
                mail.Username = sdr["regno"].ToString();
                mail.gp2 = sdr["firstorder"].ToString();
                mail.gp1 = sdr["generation"].ToString();
                mail.Icon = sdr["loginid"].ToString();
                mail.Username = sdr["name"].ToString();
                mail.gp4 = sdr["mobile"].ToString();
                mail.gp5 = sdr["ocity"].ToString();
                mail.gp3 = sdr["orderNo"].ToString();
                mail.Invoice = sdr["invNo"].ToString();
                mail.orderdate = string.Format("{0:dd/MM/yyyy}", sdr["invdate"]);
                mail.CashBack = string.Format("{0:f}", sdr["CB"]);
                mail.GBP = string.Format("{0:f}", sdr["GBP"]);
                mail.orderno = string.Format("{0}", sdr["orderNo"]);
                Requestlist.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }

    [WebMethod]
    public List<Req_MemberDetail> TransactionBalance(string RequestID, string fromdate, string todate, string transactintype, string wallettype)
    {
        List<Req_MemberDetail> reqmemevoucherlist = new List<Req_MemberDetail>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[5];
            param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 50);
            param[0].Value = RequestID;
            param[1] = new SqlParameter("@fromdate", SqlDbType.VarChar, 50);
            if (fromdate == "" || fromdate == "undefined")
            {
                param[1].Value = "";
            }
            else
            {
                param[1].Value = DateFormat1(fromdate);
            }
            param[2] = new SqlParameter("@todate", SqlDbType.VarChar, 50);
            if (todate == "" || todate == "undefined")
            {
                param[2].Value = "";
            }
            else
            {
                param[2].Value = DateFormat1(todate);
            }
            param[3] = new SqlParameter("@wallettype", SqlDbType.VarChar, 50);
            param[3].Value = wallettype;


            param[4] = new SqlParameter("@transactintype", SqlDbType.VarChar, 50);
            param[4].Value = transactintype;
            sdr = objDUT.GetDataReaderSP(param, "Sp_getbalance");
            while (sdr.Read())
            {
                Req_MemberDetail MemRequestedEvoucher = new Req_MemberDetail();

                MemRequestedEvoucher.name = string.Format("{0:f}", Convert.ToDouble(sdr["cf"].ToString()));
                MemRequestedEvoucher.noepin = string.Format("{0:f}", Convert.ToDouble(sdr["netBal"].ToString()));
                MemRequestedEvoucher.price = string.Format("{0:f}", Convert.ToDouble(sdr["credit"].ToString()));
                MemRequestedEvoucher.amount = string.Format("{0:f}", Convert.ToDouble(sdr["debit"].ToString()));

                reqmemevoucherlist.Add(MemRequestedEvoucher);
            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return reqmemevoucherlist;
    }
    [WebMethod]
    public List<Lot> GetTransferLotDetails(int lotid)
    {
        string Query = null;
        List<Lot> Lotlist = new List<Lot>();
        if (lotid <= 0)
        {
            Query = "select l.lid,l.challanno,amount=(select isnull(sum(denomination*quantity),0) from lot_master_details where lid=l.lid),transferfrom='Admin',transferto=(select MemCode from member_master where regno=l.transferto ),l.no_of_records,l.lotconfirmdate from lot_master l where l.lotno=0  order by lid desc";
        }
        else
        {
            Query = "select l.lid,l.challanno,transferfrom='Admin',amount=(select isnull(sum(denomination*quantity),0) from lot_master_details where lid=l.lid),transferto=(select MemCode from member_master where regno=l.transferto ),l.no_of_records,l.lotconfirmdate from lot_master l where l.lotno=0 and lid=" + lotid + " order by lid desc";
        }
        DataTable dtb = objDUT.GetDataTable(Query);
        foreach (DataRow dr in dtb.Rows)
        {
            Lot LotItem = new Lot();
            LotItem.lid = Convert.ToInt32(dr["lid"].ToString());
            LotItem.lotno = Convert.ToInt32(dr["challanno"].ToString());
            LotItem.category = dr["transferfrom"].ToString();
            LotItem.catalogname = dr["transferto"].ToString();
            LotItem.lotconfirmdate = Convert.ToDateTime(dr["lotconfirmdate"]).ToString("dd/MM/yyyy");
            LotItem.noofrecord1 = dr["no_of_records"].ToString();
            LotItem.Activeclass = string.Format("{0:f}", dr["amount"]);
            Lotlist.Add(LotItem);
        }
        return Lotlist;
    }
    [WebMethod]
    public List<pendingdispatch1> getTransferdetails(int mpoid)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch1> Requestlist = new List<pendingdispatch1>();
        try
        {
            if (mpoid > 0)
            {
                st = " select lotno=(select challanno from lot_master where lid=l.lid),catalogname=(select catalogname from catalog where catalogid=l.catalogid),categoryname=(select categoryname from category where categoryid=l.categoryid),l.denomination,l.quantity from lot_master_details l where l.lid=" + mpoid + "  ";

            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch1 listv = new pendingdispatch1();

                listv.Companyname = sdr["catalogname"].ToString();
                listv.Categoryname = sdr["categoryname"].ToString();
                listv.Activeclass = string.Format("{0:0}", sdr["denomination"]);
                listv.Packname = string.Format("{0:0}", sdr["quantity"]);
                listv.orderdate = string.Format("{0:f}", Convert.ToDouble(sdr["denomination"]) * Convert.ToDouble(sdr["quantity"]));
                listv.changestatus = sdr["lotno"].ToString();
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return Requestlist;
    }
    [WebMethod]
    public List<Member> ActiveReseller(string loginid)
    {
        List<Member> memberlist = new List<Member>();
        try
        {
            sdr = null;
            string st = null;
            st = "select regno,MemCode,mobile,(fname+' '+isnull(lname,'')) as name,regdate,doc from member_master where isreseller=1 order by regno desc";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Member member = new Member();
                member.Loginid = sdr["MemCode"].ToString();
                member.password = string.Format("{0:dd/MM/yyyy}", sdr["doc"]);
                member.mobileNo = sdr["mobile"].ToString();
                member.fullName = sdr["Name"].ToString();
                member.regDate = Convert.ToDateTime(sdr["regdate"]).ToString("dd/MM/yyyy");
                member.regNo = Convert.ToInt64(sdr["regno"].ToString());
                memberlist.Add(member);

            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return memberlist;
    }
    [WebMethod]
    public List<Memberdetail> TopupRequestList(string loginid, string fromdate, string todate, string company, string category)
    {
        List<Memberdetail> GetList = new List<Memberdetail>();
        try
        {
            sdr = null;
            string st = null;
            if (fromdate != "")
            {
                string[] a1 = fromdate.Split('/');

                fromdate = a1[1] + "/" + a1[0] + "/" + a1[2];

            }
            if (todate != "")
            {

                string[] a2 = todate.Split('/');

                todate = a2[1] + "/" + a2[0] + "/" + a2[2];
            }
            st = "select t.TRID,t.reqid,t.regno,t.cardno,t.requestdate,t.topupamount,t.topupdate,IdeacardNo=(select MemCode from member_master where regno=t.regno),company=(select catalogname from catalog where catalogid=t.catalogid),category=(select categoryname from category where categoryid=t.categoryid) from topuprequest t where isactive=1";

            if (loginid != "")
            {
                st = st + " and (select MemCode from member_master where regno=t.regno)='" + loginid + "'";
            }
            if (company != "0")
            {
                st = st + " and t.catalogid='" + company + "' ";
            }
            if (category != "0")
            {
                st = st + " and t.categoryid='" + category + "' ";
            }
            if (fromdate != "")
            {
                st = st + " and convert(date,t.requestdate,103) >='" + fromdate + "'";
            }
            if (todate != "")
            {
                st = st + " and convert(date,t.requestdate,103) <='" + todate + "' ";
            }

            st = st + " order by t.TRID desc ";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Memberdetail list = new Memberdetail();
                list.regno = sdr["regno"].ToString();
                list.Username = sdr["IdeacardNo"].ToString();
                list.Name = sdr["cardno"].ToString();
                list.mempan = sdr["reqid"].ToString();
                list.Address = string.Format("{0:dd/MM/yyyy}", sdr["requestdate"]);
                list.CurrentBalance = string.Format("{0:f}", sdr["topupamount"]);
                list.ReleaseAmt = sdr["company"].ToString();
                list.Designation = sdr["category"].ToString();
                list.Doj = string.Format("{0:dd/MM/yyyy}", sdr["topupdate"]);
                list.Sponame = sdr["TRID"].ToString();
                GetList.Add(list);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
            LogException.WriteToLog(exce);
        }
        return GetList;
    }
    [WebMethod]
    public string updatetopupdate(int trid)
    {
        string returnValue = string.Empty;
        try
        {
            SqlParameter[] p = new SqlParameter[2];
            p[0] = new SqlParameter("@Trid", SqlDbType.VarChar, 5000);
            p[0].Value = trid;

            p[1] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[1].Direction = ParameterDirection.Output;
            returnValue = objDUT.ExecuteSqlSP(p, "sp_updatetopu").ToString();

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;

    }
    [WebMethod]
    public string EcodevalidornotCaerds(string EpinNumbers)
    {
        string status = "false";
        try
        {
            string query = "Select count(*) from Epin_master where epinnumber ='" + EpinNumbers + "' and  eactive=1 ";
            int loginid = Convert.ToInt32(objDUT.GetScalar(query));
            if (loginid > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }


    [WebMethod]
    public List<GetAllotCardStatuss> GetThecardStatus(string IdeCardNo)
    {
        sdr = null;
        string st = null;

        List<GetAllotCardStatuss> Requestlist = new List<GetAllotCardStatuss>();
        try
        {
            SqlParameter[] GrtVal = new SqlParameter[2];
            GrtVal[0] = new SqlParameter("@epinNumber", SqlDbType.VarChar, 100);
            GrtVal[0].Value = IdeCardNo;
            GrtVal[1] = new SqlParameter("@query", SqlDbType.VarChar, 50);
            GrtVal[1].Value = "FetchValue";
            sdr = objDUT.GetDataReaderSP(GrtVal, "[sp_GetepinStatuss]");
            while (sdr.Read())
            {
                GetAllotCardStatuss listv = new GetAllotCardStatuss();
                listv.EpinId = sdr["EpinId"].ToString();
                listv.SEPinId = sdr["SEPinId"].ToString();
                listv.regno = sdr["regno"].ToString();
                listv.RefRegNo = sdr["RefRegNo"].ToString();
                listv.EpinNumber = sdr["EpinNumber"].ToString();
                listv.GDate = sdr["GDate"].ToString();
                listv.eActive = sdr["eActive"].ToString();
                listv.SEName = sdr["SEName"].ToString();
                listv.RefFName = sdr["RefFName"].ToString();
                listv.SEDate = sdr["SEDate"].ToString();
                listv.randomid = sdr["MemCode"].ToString();
                listv.CuName = sdr["CuName"].ToString();
                listv.ActivatedOn = sdr["ActivatedOn"].ToString();
                listv.LinkRandoid = sdr["LinkRandoid"].ToString();
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }

    [WebMethod]
    public int BlockCardStatus(string EpinIDS, string ECardNumber, string StatusBlock)
    {
        SqlParameter[] GrtVal = new SqlParameter[5];
        GrtVal[0] = new SqlParameter("@Epinid", SqlDbType.BigInt, 8);
        GrtVal[0].Value = Convert.ToInt64(EpinIDS.Trim());
        GrtVal[1] = new SqlParameter("@EpinNumber", SqlDbType.VarChar, 100);
        GrtVal[1].Value = ECardNumber.Trim();
        GrtVal[2] = new SqlParameter("@Status", SqlDbType.Bit);
        GrtVal[2].Value = StatusBlock.Trim();
        GrtVal[3] = new SqlParameter("@query", SqlDbType.VarChar, 50);
        GrtVal[3].Value = "Modify";
        GrtVal[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
        GrtVal[4].Direction = ParameterDirection.Output;
        int iresult = objDUT.ExecuteSqlSP(GrtVal, "sp_blockCardStatus");
        return iresult;
    }



    [WebMethod]
    public List<Kit> GetCard()
    {
        string query = string.Empty;
        List<Kit> kitList = new List<Kit>();
        try
        {
            query = "select top 1 epinnumber from epin_master where  SePinID=0 and RegNo=0 and eactive=1";
            query += " order by epinnumber asc";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Kit kit = new Kit();
                kit.kitCode = sdr["epinnumber"].ToString();
                kitList.Add(kit);
            }
        }
        catch (Exception ex)
        {


        }
        return kitList;
    }
    [WebMethod]
    public List<Kit> GetMemberCard(string regno)
    {
        string query = string.Empty;
        List<Kit> kitList = new List<Kit>();
        try
        {
            query = "select distinct  top 1 sd.epinnumber from soldepin_details sd,epin_master e where sd.epinnumber=e.epinnumber and sd.sepinid in( select sepinid from soldepin where refregno='" + regno + "' and mtype='member')  and e.regno=0 and (case when (select sename from soldepin where sepinid=e.sepinid)=(select MemCode from member_master where regno='" + regno + "') then 'MySelf' else (select sename from soldepin where sepinid=e.sepinid) end)='Myself' and e.eactive=1 and isnull(e.linkto,0)=0";
            query += " order by epinnumber asc";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Kit kit = new Kit();
                kit.kitCode = sdr["epinnumber"].ToString();
                kitList.Add(kit);
            }
        }
        catch (Exception ex)
        {


        }
        return kitList;
    }
    [WebMethod]
    public List<YearAndMonth> GetMerchantLinkedCard(string regno)
    {
        sdr = null;
        string StrQuery = null;
        List<YearAndMonth> YearMonthlist = new List<YearAndMonth>();
        try
        {
            StrQuery = "select  id=(cast(cast(m.MemCode as varchar(20)) +'=>'+cast(count(e.linkto) as varchar(20)) as varchar(50))),m.MemCode,counter=count(e.linkto) from soldepin_details sd,epin_master e,member_master m where sd.epinnumber=e.epinnumber and e.linkto=m.regno and  sd.sepinid in (select sepinid from soldepin where refregno=" + regno + " and mtype='Merchant') and e.linkto<>0 group by m.MemCode";
            sdr = objDUT.GetDataReader(StrQuery);
            while (sdr.Read())
            {
                YearAndMonth listv = new YearAndMonth();
                listv.Year = sdr["MemCode"].ToString();
                listv.MonthID = sdr["id"].ToString();
                listv.Month = sdr["counter"].ToString();
                YearMonthlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return YearMonthlist;
    }
    [WebMethod]
    public int checkMerchantInventory(string regno, string cardno)
    {
        int b = Convert.ToInt32(objDUT.GetScalar("select counter=count(e.linkto) from soldepin_details sd,epin_master e, member_master m where e.linkto=m.regno and sd.epinnumber=e.epinnumber and sd.sepinid in ( select sepinid from soldepin where refregno='" + regno + "' and mtype='Merchant') and (case when (select sename from soldepin where sepinid=e.sepinid) = (select  MemCode from member_master where regno='" + regno + "') then 'MySelf' else (select sename from soldepin where sepinid=e.sepinid) end)='Myself' and isnull(e.linkto,0)=(select regno from member_master where (loginid='" + cardno + "' or MemCode='" + cardno + "')) group by  e.linkto"));
        return b;
    }
    [WebMethod]
    public List<Kit> GetMerchantCard(string regno)
    {
        string query = string.Empty;
        List<Kit> kitList = new List<Kit>();
        try
        {
            query = "select distinct  top 1 sd.epinnumber from soldepin_details sd,epin_master e where sd.epinnumber=e.epinnumber and sd.sepinid in(select sepinid from soldepin where refregno='" + regno + "' and mtype='Merchant')  and e.regno=0 and (case when (select sename from soldepin where sepinid=e.sepinid)=(select name from merchant_master where mid='" + regno + "') then 'MySelf' else (select sename from soldepin where sepinid=e.sepinid) end)='Myself' and e.eactive=1 and isnull(e.linkto,0)=0";
            query += " order by epinnumber asc";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Kit kit = new Kit();
                kit.kitCode = sdr["epinnumber"].ToString();
                kitList.Add(kit);
            }
        }
        catch (Exception ex)
        {
        }
        return kitList;
    }
    [WebMethod]
    public List<VoucherSell> GetVoucherDetails(string catlogID, string categoryID, string Denomi)
    {
        sdr = null;
        string query = "";
        /*
            if (Datefrom == "")
            {
                Datefrom = "";
                Dateto = "";
            }
            else
            {
                string[] date = DateFormat(Datefrom);
                Datefrom = date[0];
                Dateto = date[1];
            }
            */


        List<VoucherSell> VoucherList = new List<VoucherSell>();
        try
        {
            query = "select i.imid,i.catalogid,i.categoryid,companyname=(select catalogname from catalog where catalogid=i.catalogid),categoryname=(select categoryname from category where categoryid=i.categoryid),dinomination,customersell=(select isnull(sum(pod.totalamount),0) from product_order_details pod,product_order po where pod.mpoid=po.mpoid and isnull(po.slid,0)=0 and po.status=1 and pod.catalogid=i.catalogid and pod.categoryid=i.categoryid and mrp=i.dinomination),Resseler=(select isnull(sum(pod.totalamount),0) from product_order_details pod,product_order po where pod.mpoid=po.mpoid and isnull(po.slid,0)>0 and po.status=1 and pod.catalogid=i.catalogid and pod.categoryid=i.categoryid and mrp=i.dinomination),TotalBal=((select isnull(sum(pod.totalamount),0) from product_order_details pod,product_order po where pod.mpoid=po.mpoid and isnull(po.slid,0)=0 and po.status=1 and pod.catalogid=i.catalogid and pod.categoryid=i.categoryid and mrp=i.dinomination)+(select isnull(sum(pod.totalamount),0) from product_order_details pod,product_order po where pod.mpoid=po.mpoid and isnull(po.slid,0)>0 and po.status=1 and pod.catalogid=i.catalogid and pod.categoryid=i.categoryid and mrp=i.dinomination)) from inventory_master i where i.ownertype='A' and i.ownerid='0'";
            if (Convert.ToInt32(catlogID.Trim()) > 0)
            {
                query += " and i.catalogid='" + catlogID + "'";
            }
            if (Convert.ToInt32(categoryID.Trim()) > 0)
            {
                query += " and i.categoryid='" + categoryID + "'";
            }
            if (Convert.ToInt32(Denomi.Trim()) > 0)
            {
                query += " and dinomination='" + Denomi + "'";
            }
            query += " order by i.imid desc";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                VoucherSell SellVoucher = new VoucherSell();
                SellVoucher.imid = Convert.ToInt64(sdr["imid"].ToString());
                SellVoucher.catalogid = Convert.ToInt32(sdr["catalogid"].ToString());
                SellVoucher.categoryid = Convert.ToInt32(sdr["catalogid"].ToString());
                SellVoucher.companyname = sdr["companyname"].ToString();
                SellVoucher.categoryname = sdr["categoryname"].ToString();
                SellVoucher.dinomination = String.Format("{0:f}", Convert.ToDecimal(sdr["dinomination"].ToString()));
                SellVoucher.customersell = String.Format("{0:f}", Convert.ToDecimal(sdr["customersell"].ToString()));
                SellVoucher.Resseler = String.Format("{0:f}", Convert.ToDecimal(sdr["Resseler"].ToString()));
                SellVoucher.TotalBal = String.Format("{0:f}", Convert.ToDecimal(sdr["TotalBal"].ToString()));

                VoucherList.Add(SellVoucher);
            }
            sdr.Dispose();

        }
        catch (Exception exce)
        {
        }
        return VoucherList;
    }

    [WebMethod]
    public List<string> GetResellerLists(string ResellerUser)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select DISTINCT top 5 loginid from Member_master where (loginid LIKE '%" + ResellerUser + "%' or MemCode LIKE '%" + ResellerUser + "%') and regno>3 and isreseller=1");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["loginid"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Username");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }


    [WebMethod]
    public List<inventorylist> getResellerInventlist(string UserID, string CompanyId, string CategoryId, string dinomationS, string valueS, string conditionS)
    {
        List<inventorylist> MemberSearchlist = new List<inventorylist>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[7];
            param[0] = new SqlParameter("@catalogid", SqlDbType.Int);
            param[0].Value = Convert.ToInt32(CompanyId);
            param[1] = new SqlParameter("@categoryid", SqlDbType.Int);
            param[1].Value = Convert.ToInt32(CategoryId);
            param[2] = new SqlParameter("@dinomination", SqlDbType.Money);
            param[2].Value = Convert.ToDouble(dinomationS);
            param[3] = new SqlParameter("@valueAmt", SqlDbType.Int);
            param[3].Value = Convert.ToInt32(valueS);
            param[4] = new SqlParameter("@type", SqlDbType.VarChar, 30);
            param[4].Value = "query";
            param[5] = new SqlParameter("@condition", SqlDbType.VarChar, 50);
            param[5].Value = conditionS.Trim();
            param[6] = new SqlParameter("@userid", SqlDbType.VarChar, 50);
            param[6].Value = UserID.Trim();
            sdr = objDUT.GetDataReaderSP(param, "sp_Resellergetinventories");
            while (sdr.Read())
            {
                inventorylist invtry = new inventorylist();
                invtry.mpid = Convert.ToInt32(sdr["imid"].ToString());
                invtry.catalogname = sdr["catalogname"].ToString();
                invtry.categoryname = sdr["categoryname"].ToString();
                invtry.dinomation = Convert.ToDouble(sdr["dinomination"].ToString());
                invtry.ReachargeValue = Convert.ToDouble(sdr["reachargevalue"].ToString());
                invtry.stockvalue = Convert.ToInt32(Convert.ToDouble(sdr["Qtyinstock"].ToString()));
                invtry.deliverypending = sdr["deleveryPending"].ToString();
                invtry.inhandvalue = Convert.ToInt32(Convert.ToDouble(sdr["Qtyinhand"].ToString()));

                MemberSearchlist.Add(invtry);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
            LogException.WriteToLog(exce);
        }
        return MemberSearchlist;
    }
    [WebMethod]
    public List<VoucherSell> PromoterList(string PromoterID)
    {
        sdr = null;
        List<VoucherSell> result = new List<VoucherSell>();
        sdr = objDUT.GetDataReader("select mm.regno,mm.MemCode,name=(mm.fname+' '+isnull(mm.lname,'')),mm.doc,mm.mobile,mm.emailid,counter=(select count(*) from member_cycle_master where regno=mm.regno) from member_master mm where isnull(mm.ispromoter,0)=1 and mm.fname<>'' and mm.regno>2");

        while (sdr.Read())
        {
            VoucherSell SellVoucher = new VoucherSell();
            SellVoucher.companyname = sdr["MemCode"].ToString();
            SellVoucher.categoryname = sdr["name"].ToString();
            SellVoucher.dinomination = String.Format("{0:dd/MM/yyyy}", sdr["doc"]);
            SellVoucher.customersell = sdr["mobile"].ToString();
            SellVoucher.TotalBal = sdr["regno"].ToString();
            SellVoucher.categoryid = Convert.ToInt32(sdr["counter"]);
            SellVoucher.Resseler = sdr["emailid"].ToString();
            result.Add(SellVoucher);
        }
        sdr.Dispose();

        return result;
    }
    [WebMethod]
    public List<Category> GetPoolEntryList(string regno)
    {
        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        if (regno == "0")
        {
            Query = "select mc.regno,mm.MemCode,name=(mm.fname+' '+isnull(mm.lname,'')),PoolEntry=count(mc.regno) from member_cycle_master mc,member_master mm where mc.regno=mm.regno group by mc.regno,mm.MemCode,mm.fname,mm.lname";
        }
        else
        {
            Query = "select mc.regno,mm.MemCode,name=(mm.fname+' '+isnull(mm.lname,'')),PoolEntry=count(mc.regno) from member_cycle_master mc,member_master mm where mc.regno=mm.regno group by mc.regno,mm.MemCode,mm.fname,mm.lname";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Category categoryItem = new Category();
            categoryItem.catalogid = sdr["regno"].ToString();
            categoryItem.ComName = sdr["MemCode"].ToString();
            categoryItem.catcode = sdr["name"].ToString();
            categoryItem.catname = sdr["PoolEntry"].ToString();
            categorylist.Add(categoryItem);
        }
        return categorylist;
    }

    [WebMethod]
    public int checkInventory(string regno, string cardno, string linked)
    {
        int b = 0;
        if (linked == "0")
        {
            int linktoregno = Convert.ToInt32(objUT.GetRegistrationNo(cardno));
            b = Convert.ToInt32(objDUT.GetScalar("select count(distinct sd.epinnumber)  from soldepin_details sd, epin_master em, member_master mm   where sd.epinnumber=em.epinnumber and  sd.epinnumber=mm.MemCode  and sd.sepinid in ( select Sepinid from soldepin where refregno='" + regno + "' and mtype='member')  and sd.epinnumber not in ( select distinct epinnumber   from soldepin_details  where sepinid in (select sepinid from soldepin where fromrefregno='" + regno + "' and frommtype='member' and refregno<>'" + regno + "') )   and em.linkto<>0 and mm.fname='' and em.linkto='" + linktoregno + "'"));

        }
        else
        {
            b = Convert.ToInt32(objDUT.GetScalar("select counter=count(e.linkto) from soldepin_details sd,epin_master e, member_master m where e.linkto=m.regno and sd.epinnumber=e.epinnumber and sd.sepinid in ( select sepinid from soldepin where refregno='" + regno + "' and mtype='member') and e.regno=0 and (case when (select sename from soldepin where sepinid=e.sepinid) = (select  MemCode from member_master where regno='" + regno + "') then 'MySelf' else (select sename from soldepin where sepinid=e.sepinid) end)='Myself' and isnull(e.linkto,0)=(select regno from member_master where (loginid='" + cardno + "' or MemCode='" + cardno + "')) group by  e.linkto"));
        }
        return b;
    }
    [WebMethod]
    public List<Member> GetMemInDownline(string LoginID, string regno)
    {
        string query = string.Empty;
        List<Member> memList = new List<Member>();
        //query = "Select M.RegNo, Cast(M.memCode as varchar), M.MemCode,L.Loginid,(M.fName+' '+M.lname) as fullName,cast(M.regDate as varchar) as regDate,isnull(M.address,'') as 'Address' , c.countryname as cid,m.oState as sid,m.ocity as ctid,  isnull(M.pinCode,'') as 'Pincode',isnull(M.mobile,'') as 'Mobile', isnull(M.emailID,'')as 'EmailID', L.password, L.Password, cast(M.confpayno as varchar) from Member_master M, Member_login L,country c where M.cid=c.cid and M.regno=L.regNo and  (M.Loginid='" + LoginID + "' or M.MemCode='" + LoginID + "')";
        //sdr = objDUT.GetDataReader(query);

        string sp = "Sp_GetDownlineCardDetails";
        SqlParameter[] Param = new SqlParameter[2];
        Param[0] = new SqlParameter("@regno", SqlDbType.BigInt);
        Param[0].Value = regno;
        Param[1] = new SqlParameter("@cardno", SqlDbType.VarChar, 100);
        Param[1].Value = LoginID;
        sdr = objDUT.GetDataReaderSP(Param, sp);
        while (sdr.Read())
        {
            Member mem = new Member();
            mem.fullName = sdr["fullName"].ToString();
            memList.Add(mem);
        }
        return memList;
    }

    [WebMethod]
   public List<profilesettings> GetprofileCation(string username)
    {
        sdr = null;
        string st = null;
        List<profilesettings> profilesetting = new List<profilesettings>();
        try
        {
            st = "select * from [tblProfile_Settings]";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                profilesettings profilecaption = new profilesettings();
                profilecaption.headername = sdr["caption"].ToString();
                int status = Convert.ToInt32(Convert.ToBoolean(sdr["isActive"].ToString()));
                profilecaption.sponserlbl = status == 1 ? "Acitve" : "Deactive";
                
                profilecaption.keyword = sdr["keyword"].ToString();

                profilesetting.Add(profilecaption);
            }
            sdr.Dispose();

        }
        catch(Exception ee)
        {

        }
        return profilesetting;
    }


    [WebMethod]

    public List<customerbalance> getcustomerbl(string fromdate, string todate)
    {
        List<customerbalance> customerbl = new List<customerbalance>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[2];
            param[0] = new SqlParameter("@fromdate", SqlDbType.DateTime);
            if (fromdate == "")
            {
                param[0].Value = "1/1/1900";
            }
            else
            {
                param[0].Value = gDate(fromdate);
            }
            param[1] = new SqlParameter("@todate", SqlDbType.DateTime);
            if (fromdate == "")
            {
                param[1].Value = "1/1/1900";
            }
            else
            {
                param[1].Value = gDate(todate);
            }
            sdr = objDUT.GetDataReaderSP(param, "sp_getcustomerrpbalance");
            while (sdr.Read())
            {
                customerbalance evoucherbank = new customerbalance();
                evoucherbank.ideacardno = sdr["MemCode"].ToString();
                evoucherbank.name = sdr["name"].ToString();
                evoucherbank.cf = string.Format("{0:f}", sdr["cf"]).ToString();
                evoucherbank.cbrp = string.Format("{0:f}", sdr["cbrp"]).ToString();
                evoucherbank.generation = string.Format("{0:f}", sdr["LRP"]).ToString();
                evoucherbank.pp = string.Format("{0:f}", sdr["PP"]).ToString();
                evoucherbank.ppm = sdr["PPM"].ToString();
                evoucherbank.others = string.Format("{0:f}", sdr["Others"]).ToString();
                evoucherbank.debit = string.Format("{0:f}", sdr["Debit"]).ToString();
                evoucherbank.balance = string.Format("{0:f}", sdr["Balance"]).ToString();
                customerbl.Add(evoucherbank);
            }
            sdr.Close();
            sdr.Dispose();
        }
        catch (Exception exce)
        {
            sdr.Close();
            sdr.Dispose();
        }
        return customerbl;
    }
    [WebMethod]
    public List<PayoutSummaryMIS> getPayoutSummaryMIS2(string fromdate, string todate)
    {

        List<PayoutSummaryMIS> PayoutSummaryMIS2 = new List<PayoutSummaryMIS>();
        //try
        //{

        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@fromdate", SqlDbType.DateTime);
        param[0].Value = gDate(fromdate);
        param[1] = new SqlParameter("@todate", SqlDbType.DateTime);
        param[1].Value = gDate(todate);
        DataTable dt = objDUT.GetDataTableSP(param, "sp_GetMisReport");
        foreach (DataRow row in dt.Rows)
        {
            PayoutSummaryMIS Payout_Summary = new PayoutSummaryMIS();
            //-------------c/f
            Payout_Summary.activecf = row["activecf"].ToString();
            Payout_Summary.blockcf = row["blockcf"].ToString();
            Payout_Summary.unverifiedcf = row["unverifiedcf"].ToString();
            Payout_Summary.VirtualLinkedcf = row["VirtualLinkedcf"].ToString();
            Payout_Summary.Totalcf = row["Totalcf"].ToString();
            //------------
            Payout_Summary.activenew = row["activenew"].ToString();
            Payout_Summary.blocknew = row["blocknew"].ToString();
            Payout_Summary.unverifiednew = row["unverifiednew"].ToString();
            Payout_Summary.VirtualLinkednew = row["VirtualLinkednew"].ToString();
            Payout_Summary.Totalnew = row["Totalnew"].ToString();
            ///---------------------
            Payout_Summary.activet = row["activet"].ToString();
            Payout_Summary.blockT = row["blockT"].ToString();
            Payout_Summary.unverifiedT = row["unverifiedT"].ToString();
            Payout_Summary.VirtualLinkedT = row["VirtualLinkedT"].ToString();
            Payout_Summary.TotalT = row["TotalT"].ToString();
            //--------------------
            Payout_Summary.withstarCf = row["withstarCf"].ToString();
            Payout_Summary.withOUTstarCf = row["withOUTstarCf"].ToString();
            Payout_Summary.Totalpromotercf = row["Totalpromotercf"].ToString();
            Payout_Summary.withstarNew = row["withstarNew"].ToString();
            Payout_Summary.withOUTstarNew = row["withOUTstarNew"].ToString();
            Payout_Summary.TotalpromoterNew = row["TotalpromoterNew"].ToString();
            Payout_Summary.withstarT = row["withstarT"].ToString();
            Payout_Summary.withOUTstarT = row["withOUTstarT"].ToString();
            Payout_Summary.TotalpromoterT = row["TotalpromoterT"].ToString();
            //------------------
            Payout_Summary.starbywishcf = row["starbywishcf"].ToString();
            Payout_Summary.staroncreditcf = row["staroncreditcf"].ToString();
            Payout_Summary.starautocf = row["starautocf"].ToString();
            Payout_Summary.Maturestarcf = row["Maturestarcf"].ToString();
            Payout_Summary.starbywishnew = row["starbywishnew"].ToString();
            Payout_Summary.staroncreditnew = row["staroncreditnew"].ToString();
            Payout_Summary.starautonew = row["starautonew"].ToString();
            Payout_Summary.maturedstarnew = row["maturedstarnew"].ToString();
            Payout_Summary.starbywishT = row["starbywishT"].ToString();
            Payout_Summary.staroncreditT = row["staroncreditT"].ToString();
            Payout_Summary.starautoT = row["starautoT"].ToString();
            Payout_Summary.maturedstarT = row["maturedstarT"].ToString();
            //-----------------------
            Payout_Summary.Activemerchantcf = row["Activemerchantcf"].ToString();
            Payout_Summary.UConfirmCF = row["UConfirmCF"].ToString();
            Payout_Summary.blockmercahntcf = row["blockmercahntcf"].ToString();
            Payout_Summary.totalmerchantcf = row["totalmerchantcf"].ToString();
            Payout_Summary.Activemerchantnew = row["Activemerchantnew"].ToString();
            Payout_Summary.UConfirmew = row["UConfirmew"].ToString();
            Payout_Summary.blockmercahntnew = row["blockmercahntnew"].ToString();
            Payout_Summary.totalmerchantnew = row["totalmerchantnew"].ToString();
            Payout_Summary.ActivemerchantT = row["ActivemerchantT"].ToString();
            Payout_Summary.UConfirT = row["UConfirT"].ToString();
            Payout_Summary.blockmercahntT = row["blockmercahntT"].ToString();
            Payout_Summary.totalmerchantT = row["totalmerchantT"].ToString();
            Payout_Summary.reactivecf = row["reactivecf"].ToString();
            Payout_Summary.reactivenew = row["reactivenew"].ToString();
            Payout_Summary.reactivet = row["reactivet"].ToString();
            Payout_Summary.Ideacf = row["Ideacf"].ToString();
            Payout_Summary.Loyaltycf = row["Loyaltycf"].ToString();
            Payout_Summary.Totalbuscf = row["Totalbuscf"].ToString();
            Payout_Summary.Cashcf = row["Cashcf"].ToString();
            Payout_Summary.LRPcf = row["LRPcf"].ToString();
            Payout_Summary.Monthlycf = row["Monthlycf"].ToString();
            Payout_Summary.Margincf = row["Margincf"].ToString();
            Payout_Summary.Companycf = row["Companycf"].ToString();
            Payout_Summary.Ideanew = row["Ideanew"].ToString();
            Payout_Summary.Loyaltynew = row["Loyaltynew"].ToString();
            Payout_Summary.Totalbusnew = row["Totalbusnew"].ToString();
            Payout_Summary.Cashnew = row["Cashnew"].ToString();
            Payout_Summary.LRPnew = row["LRPnew"].ToString();
            Payout_Summary.Monthlynew = row["Monthlynew"].ToString();
            Payout_Summary.Marginnew = row["Marginnew"].ToString();
            Payout_Summary.Companynew = row["Companynew"].ToString();
            Payout_Summary.Ideat = row["Ideat"].ToString();
            Payout_Summary.Loyaltyt = row["Loyaltyt"].ToString();
            Payout_Summary.Totalt = row["Totalt"].ToString();
            Payout_Summary.Casht = row["Casht"].ToString();
            Payout_Summary.LRPt = row["LRPt"].ToString();
            Payout_Summary.Monthlyt = row["Monthlyt"].ToString();
            Payout_Summary.Margint = row["Margint"].ToString();
            Payout_Summary.Companyt = row["Companyt"].ToString();
            PayoutSummaryMIS2.Add(Payout_Summary);
        }

        return PayoutSummaryMIS2;
    }

    [WebMethod]
    public string Checkusername_NEW(string username)
    {
        int i = 0;
        string values = "false";
        i = Convert.ToInt32(objDUT.GetScalar("select Count(*) from member_master where loginID='" + username + "' or cast(MemCode as varchar)='" + username + "'").ToString());
        if (i > 0)
        {
            values = objDUT.GetScalar("select name=title+' '+fname+' '+lname from member_master where loginID='" + username + "' or cast(MemCode as varchar)='" + username + "'").ToString();
        }
        return values;
    }

    [WebMethod]
    public string placement(string username)
    {
        int i = 0;
        string values = "false";
        i = Convert.ToInt32(objDUT.GetScalar("select Count(*) from member_master where loginID='" + username + "' or randomID='" + username + "'").ToString());
        if (i > 0)
        {
            values = objDUT.GetScalar("select name=title+' '+fname+' '+lname from member_master where loginID='" + username + "' or randomID='" + username + "'").ToString();
        }
        return values;
    }

    [WebMethod(EnableSession = true)]
    public int ManageProductCatgory(Category_param proParam)
    {
        HttpSessionState Session = HttpContext.Current.Session;
        SqlParameter[] param = new SqlParameter[21];

        param[0] = new SqlParameter("@intResult", SqlDbType.Int);
        param[0].Direction = ParameterDirection.Output;
        param[1] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[1].Value = proParam.Querytype;

        param[2] = new SqlParameter("@categoryname", SqlDbType.VarChar, 100);
        param[2].Value = proParam.catname;

        param[3] = new SqlParameter("@active", SqlDbType.Bit);
        param[3].Value = proParam.Active;
        param[4] = new SqlParameter("@onHome", SqlDbType.Bit);
        param[4].Value = proParam.onHome;
        param[5] = new SqlParameter("@categoryid", SqlDbType.Int);
        param[5].Value = proParam.categoryid;
        param[6] = new SqlParameter("@parentid", SqlDbType.VarChar, 10);
        param[6].Value = proParam.pid;
        param[7] = new SqlParameter("@Categorytype", SqlDbType.VarChar, 100);
        param[7].Value = proParam.CatType;
        param[8] = new SqlParameter("@catUrl", SqlDbType.VarChar, 100);
        param[8].Value = proParam.url;
        param[9] = new SqlParameter("@Showmenu", SqlDbType.Int);
        param[9].Value = proParam.Smenu;
        param[10] = new SqlParameter("@margin", SqlDbType.Decimal);
        param[10].Value = proParam.margin;
        param[11] = new SqlParameter("@handling", SqlDbType.Decimal);
        param[11].Value = proParam.handling;
        param[12] = new SqlParameter("@shipping", SqlDbType.Decimal);
        param[12].Value = proParam.shipping;
        param[13] = new SqlParameter("@ME", SqlDbType.Decimal);
        param[13].Value = proParam.me;
        param[14] = new SqlParameter("@subscription", SqlDbType.Decimal);
        param[14].Value = proParam.subscription;
        param[15] = new SqlParameter("@discount", SqlDbType.Decimal);
        param[15].Value = proParam.discount;
        param[16] = new SqlParameter("@description", SqlDbType.VarChar, 500);
        param[16].Value = proParam.catdesc;


        if (Session["filename1"] != null)
        {
            param[17] = new SqlParameter("@image", SqlDbType.VarChar, 100);
            param[17].Value = Session["imgurl1"].ToString();
            param[18] = new SqlParameter("@imgname", SqlDbType.VarChar, 100);
            param[18].Value = Session["filename1"].ToString();
            Session.Remove("filename1");
            Session.Remove("imgurl1");
        }
        else
        {
            param[17] = new SqlParameter("@image", SqlDbType.VarChar, 100);
            param[17].Value = "";
            param[18] = new SqlParameter("@imgname", SqlDbType.VarChar, 100);
            param[18].Value = "";

        }


        param[19] = new SqlParameter("@Lifestyle", SqlDbType.Bit);
        param[19].Value = proParam.ActiveLS;
        param[20] = new SqlParameter("@5thpair", SqlDbType.Bit);
        param[20].Value = proParam.Activepair;

        int res = objDUT.ExecuteSqlSP(param, "sp_ManageProductCategory");
        return res;
    }

    [WebMethod]
    public List<Category> GetProdCategoryList(int categoryId)
    {
        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        if (categoryId <= 0)
        {
            Query = @"select categoryid,categoryname,catstatus=(case when active=1 then 'Active' else 'Inactive' end),status1=(case when onhome=1 then 'Show'else 'NotShow' End),showinmenue=(case when inNavigation=1 then 'Show In Menu'else 'Not Show In Menu' End),thPair=(case when pairCategory=1 then '5th Pair' else 'Not in 5th Pair' End),lifeStyle=(case when rewardCat=1 then 'Lifestyle' else 'Not in Lifestyle' End),caturl,cart_margin,hcharge,shipcharge,ME,subdiscount,discount,description from category   ORDER BY CATEGORYID ase";
        }
        else
        {
            Query = "select categoryid,categoryname,catstatus=(case when active=1 then 'Active' else 'Inactive' end),status1=(case when onhome=1 then 'Show'else 'NotShow' End),showinmenue=(case when inNavigation=1 then 'Show In Menu'else 'Not Show In Menu' End),thPair=(case when pairCategory=1 then '5th Pair' else 'Not in 5th Pair' End),lifeStyle=(case when rewardCat=1 then 'Lifestyle' else 'Not in Lifestyle' End),caturl,cart_margin,hcharge,shipcharge,ME,subdiscount,discount,description from category where categoryid=" + categoryId + "   ORDER BY CATEGORYID asc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Category categoryItem = new Category();
            categoryItem.categoryid = Convert.ToInt32(sdr["categoryid"].ToString());

            categoryItem.catname = sdr["categoryname"].ToString();
            categoryItem.OnHomeStatus = sdr["status1"].ToString();
            categoryItem.catStatus = sdr["catstatus"].ToString();
            categoryItem.InNavigation = sdr["showinmenue"].ToString();
            categoryItem.caturl = sdr["caturl"].ToString();
            categoryItem.margin = string.Format("{0:f}", sdr["cart_margin"]).ToString();
            categoryItem.handling = string.Format("{0:f}", sdr["hcharge"]).ToString();
            categoryItem.shipping = string.Format("{0:f}", sdr["shipcharge"]).ToString();
            categoryItem.ME = string.Format("{0:f}", sdr["ME"]).ToString();
            categoryItem.subdiscount = string.Format("{0:f}", sdr["subdiscount"]).ToString();
            categoryItem.discount = string.Format("{0:f}", sdr["discount"]).ToString();
            categoryItem.catdesc = sdr["description"].ToString();
            categoryItem.thPair = sdr["thPair"].ToString();
            categoryItem.lifeStyle = sdr["lifeStyle"].ToString();
                       
            categorylist.Add(categoryItem);
        }
        return categorylist;
    }
    [WebMethod]
    public int CheckDeliveryPIn(string mpoid, string pinno)
    {
        int b = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_order where mpoid=" + mpoid + " and deliverypin='" + pinno + "'").ToString());
        return b;
    }

    [WebMethod]
    public List<Payout> GetRank()
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "  select slid,name=Designame+' ('+Cast(slab as varchar)+'%)' from slabrates where active=1 order by levels";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["name"].ToString();
                Payout.payid = Convert.ToInt32(sdr["slid"].ToString());

                PayoutList.Add(Payout);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return PayoutList;
    }
    [WebMethod]
    public List<PayoutDeatils> GetRankBV(string regno, string pay)
    {
        int p = Convert.ToInt32(pay) - 3;
        string st = null;
        List<PayoutDeatils> PayoutList = new List<PayoutDeatils>();
        try
        {
            st = @"select M.regno, M.LoginID, (M.fname+' '+M.lname) as Name, S.DesigName,
                (select isnull(sum(pp.PBV),0) from member_payout PP where M.regno=pp.regno and pp.payid='" + pay +"') as PBV,(select isnull(sum((pp.PBV+Pp.GBV)),0) from member_payout PP where M.regno=pp.regno and pp.payid= '" + pay +"') as GBV, (select isnull(sum(pp.pPoint),0) from member_payout PP where M.regno=pp.regno and pp.payid= '" + pay +"') as pPoint, (select isnull(sum((pp.pPoint+Pp.gPoint)),0) from member_payout PP where M.regno=pp.regno and pp.payid= '" + pay +"') as gPoint, (select isnull(sum(pp.ppoint+pp.gpoint),0) from member_payout PP where M.regno=pp.regno and pp.payid> '" + pay +"') as LastThree, (select isnull(sum(pp.PBV+pp.GBV),0) from member_payout PP where M.regno=pp.regno and pp.payid> '" + pay +"') as LastThreeBV  from member_master M, slabrates S where M.lvlID = S.Levels and M.parentregnoM = '"+ regno +"' order by M.regno";

           DataTable  dr = objDUT.GetDataTable(st);
            if(dr.Rows.Count>0)
            {
                foreach (DataRow sdr in dr.Rows)
                {
                    PayoutDeatils Payout = new PayoutDeatils();
                    Payout.regno = Convert.ToInt32(sdr["regNo"].ToString());
                    Payout.fullName = sdr["Name"].ToString();
                    Payout.Loginid = sdr["LoginID"].ToString();
                    Payout.userid = sdr["desigName"].ToString();
                    Payout.PBV = sdr["pPoint"].ToString();
                    Payout.GBV = sdr["gPoint"].ToString();
                    Payout.lpv = sdr["PBV"].ToString();
                    Payout.rpv = sdr["GBV"].ToString();

                    Payout.netpayble = sdr["LastThree"].ToString();
                    Payout.totalincome = sdr["LastThreeBV"].ToString();

                    DataTable d = objDUT.GetDataTable("select PBV, pPoint, (pbv+GBV) as GBV, (pPoint+gPoint) as gPoint from member_payout where payid='" + pay + "' and regno='" + regno + "'");
                    if (d.Rows.Count > 0)
                    {
                        Payout.TBV = d.Rows[0]["PBV"].ToString() + "/" + d.Rows[0]["pPoint"].ToString();
                        Payout.tds = d.Rows[0]["GBV"].ToString() + "/" + d.Rows[0]["gPoint"].ToString();
                    }

                    d.Dispose();
                    PayoutList.Add(Payout);
                }
            }

        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return PayoutList;
    }

    [WebMethod]
    public string GetPicCodeCityWise(string PinCtid)
    {
        string pincode = "";
        try
        {
            pincode = Convert.ToString(objDUT.GetScalar("Select pincode from City where ctid='" + PinCtid + "'"));
        }
        catch
        {
            pincode = "";
        }
        return pincode;
    }

    [WebMethod]
    public List<pendingdispatch> getRejectOrder(string loginid, string solddate_from, string solddate_to, string orderno, string status)
    {
        sdr = null;
        string st = null;
        if (solddate_from != "")
        {
            string[] a1 = solddate_from.Split('/');

            solddate_from = a1[1] + "/" + a1[0] + "/" + a1[2];

        }
        if (solddate_to != "")
        {

            string[] a2 = solddate_to.Split('/');

            solddate_to = a2[1] + "/" + a2[0] + "/" + a2[2];
        }
        List<pendingdispatch> Requestlist = new List<pendingdispatch>();
        try
        {
            if (status == "0")
            {
                st = "select p=po.status,status=case when po.Status=1 then 'Confirmed' when po.status=2 then 'Rejected' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' ";
            }
            else
            {
                st = "select p=po.status,status=case when po.Status=1 then 'Confirmed' when po.status=2 then 'Rejected' else 'Pending' end,po.*,m.loginid,m.doc from member_master m,product_order po where po.regno=m.regno and po.invotype='Bill' ";
            }
            if (loginid != "")
            {
                st = st + " and '" + loginid + "' in (m.loginid,m.MemCode)";
            }
            //if (solddate_to != "")
            //{
            //    st = st + " and po.orderdate<='" + solddate_to + "' and po.orderdate>='" + solddate_from + "' ";
            //}
            if (solddate_from != "")
            {
                st = st + " and convert(date,po.orderdate,103) >='" + solddate_from + "'";
            }
            if (solddate_to != "")
            {
                st = st + " and convert(date,po.orderdate,103) <='" + solddate_to + "' ";
            }
            if (orderno != "")
            {
                st = st + " and po.orderno='" + orderno + "'";
            }
            if (status != "")
            {
                st = st + " and po.status=2";
            }
            st = st + " order by po.mpoid desc";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["loginid"].ToString();
                listv.orderno = sdr["orderno"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["totalamount"]);
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.bv = string.Format("{0:f}", sdr["totalbv"]);
                listv.noofitems = Convert.ToInt32(sdr["totalquantity"].ToString());
                listv.Active = sdr["status"].ToString();
                listv.Activeclass = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                listv.Packname = sdr["paymentmode"].ToString();
                listv.Couriername = sdr["refno"].ToString();
                listv.oActive = sdr["appcomment"].ToString();
                listv.changestatus = sdr["bankname"].ToString();
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }
    [WebMethod]
    public List<InventoryParametor> GetInventory(string Pname, string DateFrom, string DateTO, string StoreID)
    {
        int pid = 0;
        DataTable dt = null;
        string[] fromdates, todates;
        if (StoreID == "")
        {
            StoreID = "0";
        }

        if (Pname != "")
        {
            pid = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_master where Pname='" + Pname + "' and Pactive=1").ToString());
            if (pid > 0)
            {
                pid = Convert.ToInt32(objDUT.GetScalar("select pid from product_master where Pname='" + Pname + "' and Pactive=1").ToString());
            }
        }

        string datefrom = "", dateto = "";
        if (DateFrom != "" && DateTO != "")
        {
            fromdates = DateFrom.Split('/');
            todates = DateTO.Split('/');
            datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
            dateto = todates[1] + "/" + todates[0] + "/" + todates[2];

        }

        List<InventoryParametor> Clist = new List<InventoryParametor>();
        try
        {

            SqlParameter[] arrParam = new SqlParameter[6];


            arrParam[0] = new SqlParameter("@BRID", SqlDbType.Int);
            arrParam[0].Value = StoreID;
            arrParam[1] = new SqlParameter("@pid", SqlDbType.Int);
            arrParam[1].Value = pid;

            arrParam[2] = new SqlParameter("@categoryid", SqlDbType.Int);
            arrParam[2].Value = 0;

            arrParam[3] = new SqlParameter("@Fromdate", SqlDbType.DateTime);
            arrParam[3].Value = datefrom;


            arrParam[4] = new SqlParameter("@todate", SqlDbType.DateTime);
            arrParam[4].Value = dateto;

            arrParam[5] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
            arrParam[5].Direction = ParameterDirection.Output;


            dt = objDUT.GetDataTableSP(arrParam, "GetinventoryfunctiondatebeetweenProduct");
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    InventoryParametor OBJINVEN = new InventoryParametor();
                    OBJINVEN.Pname = dt.Rows[i]["pname"].ToString();
                    OBJINVEN.SKUNO = dt.Rows[i]["pcode"].ToString();

                    int check = Convert.ToInt32(objDUT.GetScalar("select  parentid  from branch_master where franchisee in (1,0,3,4) and brid='" + dt.Rows[i]["brid"].ToString() + "'"));
                    if (check != 0)
                    {
                        OBJINVEN.Name = objDUT.GetScalar("select  BrName +'('+brcode+')' as brname from branch_master where   bractive=1 and brid=(select  parentid  from branch_master where franchisee in (1,0,3,4) and brid='" + dt.Rows[i]["brid"].ToString() + "')").ToString();

                    }
                    else
                    {
                        OBJINVEN.Name = "Company";
                    }
                    OBJINVEN.oaddress = objDUT.GetScalar("select    BrName +'('+brcode+')'  from branch_master where franchisee in (1,0,3,4) and brid='" + dt.Rows[i]["brid"].ToString() + "' ").ToString();
                    // OBJINVEN.StoreName = sdr["fid"].ToString();
                    OBJINVEN.pid = Convert.ToInt32(dt.Rows[i]["pid"].ToString());
                    OBJINVEN.OUTQTY = Convert.ToInt32(dt.Rows[i]["out"].ToString());//sold
                    OBJINVEN.OpenQTY = Convert.ToInt32(dt.Rows[i]["Open"].ToString());//bf
                    OBJINVEN.StockQTY = Convert.ToInt32(dt.Rows[i]["Stock"].ToString());//current
                    OBJINVEN.InQTY = Convert.ToInt32(dt.Rows[i]["In"].ToString());//in qty
                    OBJINVEN.OnOrder = Convert.ToInt32(dt.Rows[i]["onOrder"].ToString());

                    OBJINVEN.vendorcost = dt.Rows[i]["TotalAmount"].ToString();//in qty
                    OBJINVEN.handlingcharge = dt.Rows[i]["TotalBV"].ToString();
                    Clist.Add(OBJINVEN);
                }
            }
        }
        catch
        { }




        return Clist;

    }

    [WebMethod]
    public List<string> GetAutoCompleteINV(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader(" select  Top 10 invno from Product_order where status=1 and  invno LIKE '%" + username + "%'  ");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["invno"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Invoice Number");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }



    [WebMethod]
    public List<string> GetAutoCompleteOrder(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select Top 10 orderno from product_order where status=1 and  orderno like '%" + username + "%' ");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["orderno"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Order Number");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }



    [WebMethod]
    public List<string> GetAutoCompleteuser(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select Top 10 loginid   from member_master where active=1 and regno>2 and loginid LIKE '%" + username + "%'  ");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["loginid"].ToString());
            }
        }
        else
        {
            result.Add("Invalid User Name");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }

    [WebMethod]
    public List<pendingdispatch> getsellreport(string loginid, string solddate_from, string solddate_to, string orderno, string status,  string frenchiseeid, string storeid, string orderType)
    {
        sdr = null;
        string st = null;
        if (solddate_from != "")
        {
            string[] a1 = solddate_from.Split('/');

            solddate_from = a1[1] + "-" + a1[0] + "-" + a1[2];// Convert.ToDateTime(solddate_from).ToString("MM-dd-yyyy"); //;

        }
        if (solddate_to != "")
        {

            string[] a2 = solddate_to.Split('/');

            solddate_to = a2[1] + "-" + a2[0] + "-" + a2[2];// Convert.ToDateTime(solddate_to).ToString("MM-dd-yyyy");// a2[1] + "-" + a2[0] + "-" + a2[2];
        }
        List<pendingdispatch> Requestlist = new List<pendingdispatch>();
        try
        {
            if (status == "0")
            {
                st = "select po.TaxAmt, isnull(CONVERT(varchar(20),appregdate,103),'N/A')  as OCD,isnull(CONVERT(varchar(20), invdate ,103),'N/A')  as invdate,po.Scity as Ocity,m.loginid,m.fname+ ' '+ isnull(m.lname,'') as name ,cast( (select count(mpoid) from Product_Order_Details where mpoid=po.mpoid)   as varchar(10))+' / '+  (select cast( (select sum(Quantity) from Product_Order_Details where mpoid=po.mpoid)   as varchar(10)))  as noofitem, isnull((select brname from branch_master where brid=(select parentid from branch_master where brid=po.brid)),'Company') as mssname, isnull((select case when franchisee=1 then 'DSP' when franchisee=3 then 'MSS' when franchisee=0 then 'NSP' when franchisee=4 then 'MSP' end  from branch_master where brid=po.brid),'company') as storetype, isnull((select brname from branch_master where brid=po.brid) ,'Company')as dspname,  inv=isnull(po.invno,'N/A'),p=po.productdispatch,s=po.status,orderstatus=case when po.status=0 then 'Pending' when po.status=1 then 'Processing' when po.status=2 then 'Rejected' when po.status=5 then 'Completed' end,status=case when po.productdispatch=1 then 'Confirmed' else 'Pending' end, po.* from product_order po,member_master m where po.regno=m.regno and   po.invotype in ('Bill','offline') and  isnull(po.slid,0)=0";
            }
            else
            {

                st = @"select po.mpoid, m.loginid, m.fname + ' ' + isnull(m.lname, '') as name , (select count(mpoid) from Product_Order_Details where mpoid = po.mpoid)  as noofitem, 
                        isnull((select brname from branch_master where brid = (select parentid from branch_master where brid = po.brid)),'Company') as mssname, 
                        isnull((select case when franchisee = 1 then 'Franchisee' when franchisee = 3 then 'MSS' when franchisee = 0 then 'NSP' when franchisee = 4 then 'Store' end
                        from branch_master where brid = po.brid),'company') as storetype,isnull((select brname from branch_master where brid = po.brid) ,'Company')as dspname,  inv = isnull(po.invno, 'N/A'),p = po.productdispatch,s = po.status,
                        orderstatus =case when po.status = 0 then 'Pending' when po.status = 1 then 'Completed' when po.status = 2 then 'Rejected' end,
						status =case when po.productdispatch = 1 then 'Confirmed' else 'Pending' end,
                        po.Scity as Ocity, po.TaxAmt,isnull(CONVERT(varchar(20), appregdate, 103), 'N/A') as OCD,
						isnull(CONVERT(varchar(20), invdate, 103), 'N/A') as invdate ,
                        po.orderno, po.orderDate, oType =case when po.BVType = 'R' then 'Repurchase' when po.BVType = 'A' then 'Activation' End,
                        po.TotalAmount, po.totalbv, po.taxamt
                        from product_order po, member_master m 
						where po.regno = m.regno and po.invotype in ('Bill', 'offline') and isnull(po.slid,0)= 0
                        ";
            }
            if (loginid != "")
            {
                st = st + " and '" + loginid + "' in (m.loginid,m.MemCode)";
            }
            if (orderno != "")
            {
                st = st + " and po.orderno='" + orderno + "' ";
            }
            if (orderType != "0")
            {
                st = st + " and po.bvType='" + orderType + "' ";
            }
            if (status != "-1")
            {
                st = st + " and po.status='" + status + "' ";
            }
            if (solddate_from != "")
            {
                st = st + " and convert(date,po.orderdate, 103)>='" + solddate_from + "' ";
            }
            if (solddate_to != "")
            {
                st = st + " and convert(date,po.orderdate, 103)<='" + solddate_to + "' ";
            }
            st = st + " order by po.orderno desc ";
        
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["mpoid"].ToString());
                listv.Username = sdr["loginid"].ToString();
                listv.orderno = sdr["orderno"].ToString();
                listv.invono= sdr["inv"].ToString();
                listv.couriername = sdr["ocity"].ToString();
                listv.Delremark = sdr["dspname"].ToString();
                listv.AWBNo = sdr["mssname"].ToString();
                listv.Bankname = sdr["oType"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["totalAmount"]);
                listv.orderdate = Convert.ToDateTime(sdr["orderdate"]).ToString("dd/MM/yyyy");
                listv.Paydate = sdr["invdate"].ToString();
                listv.AWBNO = string.Format("{0:dd/MM/yyyy}", sdr["OCD"]);
                listv.bv = string.Format("{0:f}", sdr["totalBV"]);
                listv.noofitem = sdr["noofitem"].ToString();
                listv.Active = sdr["status"].ToString();
                listv.Activeclass = Convert.ToInt32(sdr["s"].ToString()) == 1 ? "success" : "warning";
                listv.Packname = Convert.ToInt32(sdr["p"].ToString()) == 1 ? "success" : "warning";
                listv.oActive = sdr["orderstatus"].ToString();
                //listv.invono = sdr["inv"].ToString();
                listv.uname = sdr["name"].ToString();
                //listv.paymentmode = sdr["pName"].ToString();
                listv.Refno = sdr["storetype"].ToString();
                listv.Taxamt = string.Format("{0:f}", sdr["TaxAmt"]);


                //int status1 = Convert.ToInt32(Convert.ToBoolean(sdr["status"].ToString()));
                //listv.Active = status1 == 1 ? "Confirmed" : "Pending";
                //listv.Activeclass = status1 == 1 ? "success" : "warning";
                //listv.statusIcon = status1 == 1 ? "icon-remove" : "icon-ok";
                //listv.statusText = status1 == 1 ? "Deactivate" : "Activate";
                //int status = Convert.ToInt32(Convert.ToBoolean(sdr["sActive"].ToString()));
                //state.Active = status == 1 ? "Acitve" : "Deactive";
                //state.Activeclass = status == 1 ? "success" : "warning";
                //state.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                //state.statusText = status == 1 ? "Deactivate" : "Activate";

                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            HttpContext.Current.Response.Write(st);
            //LogException.WriteToLog(ex);

       }
        
        return Requestlist;
    }



    [WebMethod]
    public List<ManageCity> getDSPlist(int distid)
    {

        List<ManageCity> CityList = new List<ManageCity>();
        try
        {
            if (distid <= 0)
            {
                sdr = objDUT.GetDataReader(@"   select  brid,BrName +'('+brcode+')' as brname from branch_master where franchisee in (1,0)   and bractive=1  ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"   select  brid,BrName +'('+brcode+')' as brname from branch_master where franchisee in (1,0) and parentid='" + distid + "'   and bractive=1");

            }


            while (sdr.Read())
            {
                ManageCity dist = new ManageCity();


                dist.CTID = Convert.ToInt32(sdr["brid"].ToString());
                dist.cityName = sdr["BrName"].ToString();



                CityList.Add(dist);
            }
        }
        catch (Exception ex)
        {


        }
        return CityList;
    }

    [WebMethod]
    public List<ManageCity> getBranchList(int distid)
    {

        List<ManageCity> CityList = new List<ManageCity>();
        try
        {
            if (distid <= 0)
            {
                sdr = objDUT.GetDataReader(@"   select  brid, BrName +'('+brcode+')' as brname from branch_master where franchisee in (4)   and bractive=1  ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"   select  brid,BrName +'('+brcode+')' as brname from branch_master where franchisee in (4) and parentid='" + distid + "'   and bractive=1");

            }


            while (sdr.Read())
            {
                ManageCity dist = new ManageCity();


                dist.CTID = Convert.ToInt32(sdr["brid"].ToString());
                dist.cityName = sdr["BrName"].ToString();



                CityList.Add(dist);
            }
        }
        catch (Exception ex)
        {


        }
        return CityList;
    }

    [WebMethod]
    public List<ManageCity> getMSSlist(int distid)
    {

        List<ManageCity> CityList = new List<ManageCity>();
        try
        {
            if (distid <= 0)
            {
                sdr = objDUT.GetDataReader(@" select brid,BrName +'('+brcode+')' as brname from branch_master where franchisee=3 and bractive=1  ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select  brid,BrName +'('+brcode+')' as brname from branch_master where franchisee=3 and bractive=1 and brid='" + distid + "'");

            }


            while (sdr.Read())
            {
                ManageCity dist = new ManageCity();


                dist.CTID = Convert.ToInt32(sdr["brid"].ToString());
                dist.cityName = sdr["BrName"].ToString();



                CityList.Add(dist);
            }
        }
        catch (Exception ex)
        {


        }
        return CityList;
    }

    [WebMethod]
    public List<string> GetAutoCompleteproduct(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select Top 10 PName   from product_master where pActive=1 and pname LIKE '%" + username + "%'  ");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["PName"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Product Name");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }

    [WebMethod]
    public List<ManageCity> GetcityList(int distid)
    {

        List<ManageCity> CityList = new List<ManageCity>();
        try
        {
            if (distid <= 0)
            {
                sdr = objDUT.GetDataReader(@"select  ctid,cityname  from city where active=1   ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select  ctid,cityname  from city where active=1 and distid='" + distid + "'");

            }


            while (sdr.Read())
            {
                ManageCity dist = new ManageCity();


                dist.CTID = Convert.ToInt32(sdr["ctid"].ToString());
                dist.cityName = sdr["cityname"].ToString();



                CityList.Add(dist);
            }
        }
        catch (Exception ex)
        {


        }
        return CityList;
    }
    [WebMethod]
    public List<Payout> Getddlbank()
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select  bank_id,bankname from bank where isactive=1 order by bankname";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["bankname"].ToString();
                Payout.payid = Convert.ToInt32(sdr["bank_id"].ToString());
                PayoutList.Add(Payout);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return PayoutList;
    }
    //----------------Payout payment
    [WebMethod]
    public List<Memberdetail> PayoutPayment(string loginid, string payid, string balance, string release, string type, string totalbalance, string bank)
    {
        List<Memberdetail> GetList = new List<Memberdetail>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[7];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
            param[0].Value = loginid;
            param[1] = new SqlParameter("@type", SqlDbType.Int, 4);
            param[1].Value = Convert.ToInt32(type);
            param[2] = new SqlParameter("@balance", SqlDbType.Money);
            if (balance == "0")
            {
                param[2].Value = Convert.ToDouble(0);
            }
            else
            {
                param[2].Value = Convert.ToDouble(balance);
            }
            param[3] = new SqlParameter("@maxrelease", SqlDbType.Money);
            if (release == "0")
            {
                param[3].Value = Convert.ToDouble(0);
            }
            else
            {
                param[3].Value = Convert.ToDouble(release);
            }
            param[4] = new SqlParameter("@payid", SqlDbType.Int, 4);
            if (payid == "0")
            {
                param[4].Value = Convert.ToInt32(0);
            }
            else
            {
                param[4].Value = Convert.ToInt32(payid);
            }
            param[5] = new SqlParameter("@totalbal", SqlDbType.Money);
            if (totalbalance == "0")
            {
                param[5].Value = Convert.ToInt32(0);
            }
            else
            {
                param[5].Value = Convert.ToDouble(totalbalance);
            }
            param[6] = new SqlParameter("@bankname", SqlDbType.VarChar, 50);
            if (bank == "")
            {
                param[6].Value = "";
            }
            else
            {
                param[6].Value = bank;
            }
            sdr = objDUT.GetDataReaderSP(param, "Sp_GetActualBallance");
            while (sdr.Read())
            {
                Memberdetail list = new Memberdetail();
                list.regno = sdr["regno"].ToString();
                list.Username = sdr["loginid"].ToString();
                list.Name = sdr["Name"].ToString();
                list.mempan = sdr["mempan"].ToString();
                list.Address = sdr["address"].ToString();
                list.bankname = sdr["corebank"].ToString();
                list.accountno = sdr["accountno"].ToString();
                list.ifsccode = sdr["ifsccode"].ToString();
                list.CurrentBalance = string.Format("{0:f}", sdr["Total"]);
                list.ReleaseAmt = string.Format("{0:f}", sdr["released"]);
                GetList.Add(list);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
            LogException.WriteToLog(exce);
        }
        return GetList;
    }
    [WebMethod]
    public List<Payout> GetPayoutnotpaid()
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select payid,pay=(cast(payid as varchar)+'->'+convert(varchar(10),payfrom,103)+'-'+convert(varchar(10),payTo,103)) from payout where isnull(paidpayout,0)=0 order by payid desc";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["pay"].ToString();
                Payout.payid = Convert.ToInt32(sdr["payid"].ToString());
                PayoutList.Add(Payout);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return PayoutList;
    }

    //-----------------------Company Account___________________

    [WebMethod]
    public List<pendingdispatch> getPendingTransaction(string loginid, string solddate_from, string solddate_to, string orderno, string status)
    {
        sdr = null;
        string st = null;
        if (solddate_from != "")
        {
            string[] a1 = solddate_from.Split('/');

            solddate_from = a1[1] + "/" + a1[0] + "/" + a1[2];

        }
        if (solddate_to != "")
        {

            string[] a2 = solddate_to.Split('/');

            solddate_to = a2[1] + "/" + a2[0] + "/" + a2[2];
        }
        List<pendingdispatch> Requestlist = new List<pendingdispatch>();
        try
        {
            st = "select ATID,account,transtype,amount,transdate,brcode,descriptions,transstatus,paymentmode,isactive from Account_Transaction_Details atd,branch_master b where atd.partyid=b.brid and atd.transstatus='Pending' and atd.isactive=1";

            //if (loginid != "")
            //{
            //    st = st + " and m.loginid='" + loginid + "' ";
            //}
            //if (solddate_from != "")
            //{
            //    st = st + " and convert(date,po.orderdate,103) >='" + solddate_from + "'";
            //}
            //if (solddate_to != "")
            //{
            //    st = st + " and convert(date,po.orderdate,103) <='" + solddate_to + "' ";
            //}
            //if (orderno != "")
            //{
            //    st = st + " and po.orderno='" + orderno + "' ";
            //}
            //if (status != "")
            //{
            //    st = st + " and po.productdispatch='" + status + "' ";
            //}
            st = st + " order by ATID desc";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["ATID"].ToString());
                listv.Username = sdr["brcode"].ToString();
                listv.orderno = sdr["account"].ToString();
                listv.invono = sdr["transtype"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["amount"]);
                listv.orderdate = Convert.ToDateTime(sdr["transdate"]).ToString("dd/MM/yyyy");
                listv.Couriername = sdr["descriptions"].ToString();
                listv.dispatchmode = sdr["paymentmode"].ToString();

                listv.Active = sdr["isactive"].ToString();
                listv.oActive = sdr["transstatus"].ToString();
                listv.Activeclass = sdr["transstatus"].ToString() == "Confirmed" ? "success" : "warning";
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }
    [WebMethod]
    public List<pendingdispatch2> getTransactionsDeatils(int mpoid)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch2> Requestlist1 = new List<pendingdispatch2>();
        try
        {
            if (mpoid >= 0)
            {
                st = "select refno,bankname,transdate,atid,b.brcode,b.brname,b.contactperson,b.braddress,transby,b.mobileno,b.tin,Account,b.emailid,amount,transtype,paymentmode,descriptions from Account_Transaction_Details atd,branch_master b where atd.partyid=b.brid and atd.transstatus='Pending' and atd.isactive=1 and atid=" + mpoid + " ";
            }


            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch2 listv = new pendingdispatch2();
                listv.mpoid = Convert.ToInt32(sdr["ATID"].ToString());
                listv.BV = sdr["Account"].ToString();
                listv.Username = sdr["brcode"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["amount"]);
                listv.Active = sdr["brname"].ToString();
                listv.oActive = sdr["transtype"].ToString();
                listv.paymentmode = sdr["contactperson"].ToString();
                listv.Bankname = sdr["tin"].ToString();
                listv.AWBNO = sdr["braddress"].ToString();
                listv.uid = sdr["emailid"].ToString();
                listv.uname = sdr["mobileno"].ToString();
                listv.Refno = sdr["refno"].ToString();
                listv.spid = sdr["paymentmode"].ToString();
                listv.sponsname = sdr["bankname"].ToString();
                listv.CashBack = sdr["descriptions"].ToString();
                listv.couriername = sdr["transby"].ToString();
                listv.orderdate = Convert.ToDateTime(sdr["transdate"]).ToString("dd/MM/yyyy");

                Requestlist1.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist1;
    }
    [WebMethod]
    public int updateTransactionstatus(string status, string orderno)
    {
        int returnValue = 0;
        try
        {
            SqlParameter[] p = new SqlParameter[3];
            p[0] = new SqlParameter("@Mpoid", SqlDbType.BigInt);
            p[0].Value = Convert.ToInt64(orderno);
            p[1] = new SqlParameter("@status", SqlDbType.Int, 4);
            p[1].Value = Convert.ToInt32(status);
            p[2] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[2].Direction = ParameterDirection.Output;
            returnValue = Convert.ToInt32(objDUT.ExecuteSqlSP(p, "sp_changeTransactionstatus").ToString());
            if (returnValue == 1)
            {

            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;
    }

    [WebMethod]
    public List<pendingdispatch2> GetheadType(string id)
    {
        List<pendingdispatch2> EvoucherList = new List<pendingdispatch2>();
        try
        {
            string st = "";
            st = "Select Head,HeadType from trans_Account_head where HeadType='ByForm'   and IsActive=1 order by Head";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch2 listv = new pendingdispatch2();
                listv.couriername = sdr["HeadType"].ToString();
                listv.deliverstatus = sdr["Head"].ToString();
                EvoucherList.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return EvoucherList;
    }
    [WebMethod]
    public List<category> GetPartyType(string id)
    {

        List<category> EvoucherList = new List<category>();

        try
        {
            string st = "";
            if (id == "2")
            {
                st = "select brid,code=brname+'-('+brcode+')' from branch_master where bractive=1 and isnull(onlinestore,0)=2";
            }
            else if (id == "3")
            {
                st = "select brid,code=brname+'-('+brcode+')' from branch_master where bractive=1 and isnull(franchisee,0)=" + id + " and isnull(onlinestore,0)<>2 ";
            }
            else
            {
                st = "select brid,code=brname+'-('+brcode+')' from branch_master where isnull(franchisee,0)=" + id + "  and bractive=1";
            }
            st = st + " order by brname";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                category listv = new category();
                listv.categoryid = Convert.ToInt32(sdr["brid"]);
                listv.categoryname = sdr["code"].ToString();
                EvoucherList.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return EvoucherList;
    }
    [WebMethod]
    public List<TransactionHistory> TransactionAllHistory(string partyid)
    {
        List<TransactionHistory> transactionhistory = new List<TransactionHistory>();
        try
        {
            sdr = null;
            string st = "";
            if (partyid == "1")
            {
                st = "select CA.caid,CA.transid,CA.trdate,CA.Head,CA.particulars,CA.credit,CA.debit, FromACCount=BPt.Brname+' ('+BPt.Brcode+')', FromAddress=SBPt.StateName+','+CBPt.CityName+'-'+BPt.PinCode,  ToAddress=SBP.StateName+','+CBP.CityName+'-'+BP.PinCode,TOACCount=BP.Brname+' ('+BP.Brcode+')' from company_account CA, Branch_master BP, Branch_master BPt, State SBPT,City CBPT, State SBP,City CBP where CA.PartyId=BPt.BRID and CA.AID=BP.BRID and BPt.SID=SBPt.SID and BPt.Ctid=CBPt.Ctid and BP.SID=SBP.SID and BP.Ctid=CBP.Ctid and CA.Aid in (" + partyid + ",4)  and CA.trstatus=1 order by CA.trdate desc";
                //and Account not in ('Vendor','') 
            }
            else
            {
                st = "select CA.caid,CA.transid,CA.trdate,CA.Head,CA.particulars,CA.credit,CA.debit, FromACCount=BPt.Brname+' ('+BPt.Brcode+')', FromAddress=SBPt.StateName+','+CBPt.CityName+'-'+BPt.PinCode,  ToAddress=SBP.StateName+','+CBP.CityName+'-'+BP.PinCode,TOACCount=BP.Brname+' ('+BP.Brcode+')' from company_account CA, Branch_master BP, Branch_master BPt, State SBPT,City CBPT, State SBP,City CBP where CA.PartyId=BPt.BRID and CA.AID=BP.BRID and BPt.SID=SBPt.SID and BPt.Ctid=CBPt.Ctid and BP.SID=SBP.SID and BP.Ctid=CBP.Ctid and CA.Aid=" + partyid + " and CA.trstatus=1 order by CA.trdate desc";
            }

            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                TransactionHistory trans = new TransactionHistory();
                trans.PayoutNo = sdr["caid"].ToString();
                trans.Date = Convert.ToDateTime(sdr["trdate"]).ToString("dd/MM/yyyy");
                trans.Particulars = sdr["particulars"].ToString();
                trans.Amount = sdr["Head"].ToString();
                trans.Credit = string.Format("{0:f}", Convert.ToDouble(sdr["Credit"].ToString()));
                trans.Debit = string.Format("{0:f}", Convert.ToDouble(sdr["Debit"].ToString()));
                trans.PayoutNo = sdr["FromACCount"].ToString();
                trans.Short_remark = sdr["FromAddress"].ToString();
                trans.Remark = sdr["TOACCount"].ToString();
                trans.regno = sdr["ToAddress"].ToString();
                transactionhistory.Add(trans);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
        }
        return transactionhistory;
    }
    [WebMethod]
    public List<ProductOrderToday> GetBranchListAll(string BRID)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            string st = "";
            if (Convert.ToInt32(BRID) > 0)
            {
                st = "select b.brid,b.brname,d.StateName,b.ContactPerson,b.mobileno,b.tin,b.braddress,b.emailid from Branch_master b, State d where b.sid = d.sid and b.bractive = 1 and franchisee<>2 and onlinestore = 0 and b.brid=" + BRID + " and  b.bractive=1 order by b.brname asc";
            }
            else
            {
                st = "select b.brid,b.brname,d.StateName,b.ContactPerson,b.mobileno,b.tin,b.braddress,b.emailid from Branch_master b, State d where b.sid = d.sid and b.bractive = 1 and franchisee<>2 and onlinestore = 0 order by b.brname asc";
            }
            
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.Username = sdr["brid"].ToString();
                mail.Icon = sdr["brname"].ToString();
                mail.Activeclass = sdr["ContactPerson"].ToString();
                mail.changestatus = sdr["braddress"].ToString();
                mail.Invoice = sdr["mobileno"].ToString();
                mail.gp2 = sdr["cityName"].ToString();
                mail.GBP = sdr["tin"].ToString();
                mail.gp1 = sdr["emailid"].ToString();
                Requestlist.Add(mail);
            }
        }
        catch (Exception ex)
        {

        }
        return Requestlist;
    }
    [WebMethod]
    public int InsertTransaction(string Account, string partyid, string transtype, string amount, string date, string mode, string bankname, string refno, string refdate, string description, string transferby, string status, string type)
    {
        int returnValue = 0;
        try
        {
            string spName = "Sp_Account_Transaction";
            SqlParameter[] parram = new SqlParameter[20];


            parram[0] = new SqlParameter("@Account", SqlDbType.VarChar, 50);
            parram[0].Value = Account;

            parram[1] = new SqlParameter("@TransType", SqlDbType.VarChar, 50);
            parram[1].Value = transtype;

            parram[2] = new SqlParameter("@PartyID", SqlDbType.BigInt);
            parram[2].Value = Convert.ToInt32(partyid);

            parram[3] = new SqlParameter("@Amount", SqlDbType.Money);
            parram[3].Value = Convert.ToDouble(amount);

            parram[4] = new SqlParameter("@transDate", SqlDbType.DateTime);
            parram[4].Value = DateFormat1(date);

            parram[5] = new SqlParameter("@PaymentMode", SqlDbType.VarChar, 50);
            parram[5].Value = mode;

            parram[6] = new SqlParameter("@BankName", SqlDbType.VarChar, 100);
            parram[6].Value = bankname;

            parram[7] = new SqlParameter("@Refno", SqlDbType.VarChar, 50);
            parram[7].Value = refno;

            parram[8] = new SqlParameter("@Refdate", SqlDbType.DateTime);
            parram[8].Value = DateFormat1(refdate);

            parram[9] = new SqlParameter("@CardType", SqlDbType.VarChar, 50);
            parram[9].Value = "";

            parram[10] = new SqlParameter("@CardNo", SqlDbType.VarChar, 50);
            parram[10].Value = "";

            parram[11] = new SqlParameter("@CvvNo", SqlDbType.VarChar, 50);
            parram[11].Value = "";

            parram[12] = new SqlParameter("@Descriptions", SqlDbType.VarChar, 500);
            parram[12].Value = description;

            parram[13] = new SqlParameter("@TransBy", SqlDbType.VarChar, 100);
            parram[13].Value = transferby;

            //HttpRequest request = base.Request;

            parram[14] = new SqlParameter("@TransIP", SqlDbType.VarChar, 50);
            parram[14].Value = "";

            parram[15] = new SqlParameter("@transStatus", SqlDbType.VarChar, 50);
            if (status == "1")
            {
                parram[15].Value = "Confirmed";
            }
            else if (status == "2")
            {
                parram[15].Value = "Reject";
            }

            parram[16] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            parram[16].Direction = ParameterDirection.Output;

            parram[17] = new SqlParameter("@Head", SqlDbType.VarChar, 50);
            parram[17].Value = type;
            parram[18] = new SqlParameter("@ATID", SqlDbType.BigInt);
            parram[18].Value = 0;

            parram[19] = new SqlParameter("@payBYID", SqlDbType.BigInt);
            parram[19].Value = Convert.ToInt64(partyid);

            returnValue = objDUT.ExecuteSqlSP(parram, spName);
            if (returnValue > 0)
            {

            }
            if (returnValue == -2)
            {

            }
        }

        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;

    }
    [WebMethod]
    public List<pendingdispatch> getConfirmendTransaction(string loginid, string solddate_from, string solddate_to, string orderno, string status)
    {
        sdr = null;
        string st = null;
        if (solddate_from != "")
        {
            string[] a1 = solddate_from.Split('/');

            solddate_from = a1[1] + "/" + a1[0] + "/" + a1[2];

        }
        if (solddate_to != "")
        {

            string[] a2 = solddate_to.Split('/');

            solddate_to = a2[1] + "/" + a2[0] + "/" + a2[2];
        }
        List<pendingdispatch> Requestlist = new List<pendingdispatch>();
        try
        {
            st = "select ATID,account,transtype,amount,transdate,brcode,descriptions,transstatus,paymentmode,isactive from Account_Transaction_Details atd,branch_master b where atd.AID=b.brid and atd.transstatus<>'Pending' and atd.isactive=1";

            //if (loginid != "")
            //{
            //    st = st + " and m.loginid='" + loginid + "' ";
            //}
            //if (solddate_from != "")
            //{
            //    st = st + " and convert(date,po.orderdate,103) >='" + solddate_from + "'";
            //}
            //if (solddate_to != "")
            //{
            //    st = st + " and convert(date,po.orderdate,103) <='" + solddate_to + "' ";
            //}
            //if (orderno != "")
            //{
            //    st = st + " and po.orderno='" + orderno + "' ";
            //}
            //if (status != "")
            //{
            //    st = st + " and po.productdispatch='" + status + "' ";
            //}
            st = st + " order by ATID desc";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                pendingdispatch listv = new pendingdispatch();
                listv.mpoid = Convert.ToInt32(sdr["ATID"].ToString());
                listv.Username = sdr["brcode"].ToString();
                listv.orderno = sdr["account"].ToString();
                listv.invono = sdr["transtype"].ToString();
                listv.totalamount = string.Format("{0:f}", sdr["amount"]);
                listv.orderdate = Convert.ToDateTime(sdr["transdate"]).ToString("dd/MM/yyyy");
                listv.Couriername = sdr["descriptions"].ToString();
                listv.dispatchmode = sdr["paymentmode"].ToString();

                listv.Active = sdr["isactive"].ToString();
                listv.oActive = sdr["transstatus"].ToString();
                listv.Activeclass = sdr["transstatus"].ToString() == "Confirmed" ? "success" : "warning";
                Requestlist.Add(listv);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {
        }
        return Requestlist;
    }


    [WebMethod]
    public List<ManageCity> getMSPlist(int distid)
    {

        List<ManageCity> CityList = new List<ManageCity>();
        try
        {
            if (distid <= 0)
            {
                sdr = objDUT.GetDataReader(@"   select  brid,BrName +'('+brcode+')' as brname from branch_master where franchisee in (4)   and bractive=1 and parentid='" + distid + "'   order by BrName ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"   select  brid,BrName +'('+brcode+')' as brname from branch_master where franchisee in (4) and parentid='" + distid + "'   and bractive=1 order by BrName");

            }


            while (sdr.Read())
            {
                ManageCity dist = new ManageCity();


                dist.CTID = Convert.ToInt32(sdr["brid"].ToString());
                dist.cityName = sdr["BrName"].ToString();



                CityList.Add(dist);
            }
        }
        catch (Exception ex)
        {


        }
        return CityList;
    }


    [WebMethod]
    public List<InventoryParametor> GetMemberwise(string Pname, string DateFrom, string DateTO, string StoreID, string UserName)
    {
        int pid = 0;
        DataTable dt = null;
        string[] fromdates, todates;
        if (StoreID == "")
        {
            StoreID = "0";
        }

        if (Pname != "")
        {
            pid = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_master where replace(Pname,'''','')='" + Pname.Replace("'","") + "' and Pactive=1").ToString());
            if (pid > 0)
            {
                pid = Convert.ToInt32(objDUT.GetScalar("select pid from product_master where replace(Pname,'''','')='" + Pname.Replace("'", "") + "' and Pactive=1").ToString());
            }


        }
         
        string datefrom = "", dateto = "";
        if (DateFrom != "" && DateTO != "")
        {
            fromdates = DateFrom.Split('/');
            todates = DateTO.Split('/');
            datefrom = fromdates[1] + "-" + fromdates[0] + "-" + fromdates[2];
            dateto = todates[1] + "-" + todates[0] + "-" + todates[2];

        }

        List<InventoryParametor> Clist = new List<InventoryParametor>();
        try
        {

            string qrstr = "";
            if (pid > 0 )
            {
                qrstr = "select  po.mpoid,StoreType=case when b.franchisee=0 then 'NSP' when b.Franchisee=1 then 'DSP' when b.Franchisee=4 then 'MSP' else 'MSS/DSS' end , StoreName=B.Brname+' ('+b.Brcode+')', Invno=isnull(Po.Invno,'N/A'), loginid+' / '+ mm.MemCode as loginid , isnull( title,'') +' '+ fname +' '+ isnull(lname,'') as name, sum(pod.bv*pod.quantity)as bv,sum(pod.totalamount) as totalamount,pod.productid ,sum(quantity) as quantity, mm.ocity from member_master mm inner join  product_order po  on mm.regno=po.regno inner join product_order_details pod on po.mpoid=pod.mpoid, branch_master B where b.BRID=po.BRID and po.status=1 and pod.productid='" + pid + "' ";


                if (StoreID != "0")
                {
                    qrstr += " And  po.brid='" + StoreID + "'";
                }
                if (UserName != "0")
                {
                    qrstr += " And  '" + UserName + "' in (mm.loginid,mm.MemCode)";
                }
                if (DateFrom != "" && DateTO != "")
                {
                    qrstr += " And   convert( date, po.appregdate,103 ) >='" + datefrom + "' and  convert( date, po.appregdate,103 ) <='" + dateto + "'";
                }


                qrstr += "  group po.mpoid,by b.Franchisee,B.BRname,B.Brcode,po.Invno,mm.loginid,title,lname ,fname,productid,mm.ocity , mm.MemCode";
            }
            if (pid == 0 )
            {
                qrstr = "select po.mpoid, StoreType=case when b.franchisee=0 then 'NSP' when b.Franchisee=1 then 'DSP' when b.Franchisee=4 then 'MSP' else 'MSS/DSS' end , StoreName=B.Brname+' ('+b.Brcode+')', Invno=isnull(Po.Invno,'N/A'), loginid+' / '+ mm.MemCode as loginid , isnull( title,'') +' '+ fname +' '+ isnull(lname,'') as name, sum(pod.bv*pod.quantity)as bv,sum(pod.totalamount) as totalamount,pod.productid ,sum(quantity) as quantity, mm.ocity from member_master mm inner join  product_order po  on mm.regno=po.regno inner join product_order_details pod on po.mpoid=pod.mpoid, branch_master B where b.BRID=po.BRID and po.status=1 ";


                if (StoreID != "0")
                {
                    qrstr += " And  po.brid='" + StoreID + "'";
                }
                if (UserName != "0")
                {
                    qrstr += " And '" + UserName + "' in (mm.loginid,mm.MemCode)";
                }
                if (DateFrom != "" && DateTO != "")
                {
                    qrstr += " And   convert( date, po.appregdate,103 ) >='" + datefrom + "' and  convert( date, po.appregdate,103 ) <='" + dateto + "'";
                }


                qrstr += "  group by po.mpoid,b.Franchisee,B.BRname,B.Brcode,po.Invno,mm.loginid,title,lname ,fname,productid,mm.ocity , mm.MemCode";
            }

            dt = objDUT.GetDataTable(qrstr);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    InventoryParametor OBJINVEN = new InventoryParametor();
                    OBJINVEN.Pname = dt.Rows[i]["loginid"].ToString();
                    OBJINVEN.SKUNO = dt.Rows[i]["name"].ToString();

                    //int check = Convert.ToInt32(objDUT.GetScalar("select  parentid  from branch_master where franchisee in (1,0) and brid='" + dt.Rows[i]["brid"].ToString() + "'"));
                    //if (check != 0)
                    //{
                    //    OBJINVEN.Name = objDUT.GetScalar("select  BrName +'('+brcode+')' as brname from branch_master where franchisee=3 and bractive=1 and brid=(select  parentid  from branch_master where franchisee in (1,0) and brid='" + dt.Rows[i]["brid"].ToString() + "')").ToString();

                    //}
                    //else
                    //{
                    //    OBJINVEN.Name = "Company";
                    //}
                    // OBJINVEN.oaddress = objDUT.GetScalar("select  BrName +'('+brcode+')'  from branch_master where franchisee in (1,0) and brid='" + dt.Rows[i]["brid"].ToString() + "' ").ToString();

                    OBJINVEN.franchiseetypee = dt.Rows[i]["StoreType"].ToString();
                    OBJINVEN.StoreName = dt.Rows[i]["StoreName"].ToString();
                    OBJINVEN.ophone = dt.Rows[i]["Invno"].ToString();
                    OBJINVEN.ParentID = Convert.ToInt32(dt.Rows[i]["mpoid"].ToString());
                    OBJINVEN.mobile = dt.Rows[i]["ocity"].ToString();
                    OBJINVEN.pid = Convert.ToInt32(dt.Rows[i]["productid"].ToString());

                    OBJINVEN.InQTY = Convert.ToInt32(dt.Rows[i]["quantity"].ToString());//in qty


                    OBJINVEN.vendorcost = string.Format("{0:f}", dt.Rows[i]["totalamount"]);//in qty
                    OBJINVEN.handlingcharge = string.Format("{0:f}", dt.Rows[i]["bv"]);
                    Clist.Add(OBJINVEN);
                }
            }
        }
        catch
        { }




        return Clist;

    }


    [WebMethod]
    public List<ProductOrderToday> GetRankListGeneration(string DateYear, string Payid, string desig, string qd)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {

            if (DateYear == "-1")
            {
                DateYear = "0";
            }
            if (Payid == "-1")
            {
                Payid = "0";
            }
            if (desig == "-1")
            {
                desig = "0";
            }
            string query = "select mm.loginid as Username,mm.MemCode as ID,(mm.fname+' '+isnull(mm.lname,'')) as Name,mm.ocity as City,mm.mobile As Mobile,mm.DirectMembers as DirectMembers,SpUsername=(select loginid from member_master where regno=mm.introregno),SpID=(select MemCode from member_master where regno=mm.introregno),SpName=(select (fname+' '+isnull(lname,'')) from member_master where regno=mm.introregno),mp.PS,mp.PGS,TGS,CGS,mpp.totalincome from vw_getvaluePAyidwise mp,member_master mm,member_payout mpp where mm.regno=mp.regno and mm.regno=mpp.regno and mpp.payid='"+Payid+"' and mp.payid='"+Payid+"' and mp.desigid='"+desig+"' ";
            sdr =objDUT.GetDataReader(query);

         while(sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.Username = sdr["Username"].ToString();
                mail.states = sdr["ID"].ToString();
                mail.Icon = sdr["name"].ToString();
                mail.Activeclass = sdr["SpID"].ToString();
                mail.changestatus = sdr["SpUsername"].ToString();
                mail.ppm2 = sdr["City"].ToString();
                mail.ppm1 = sdr["Mobile"].ToString();
                mail.Invoice = sdr["DirectMembers"].ToString();
               // mail.LRP = sdr["QD"].ToString();
               // mail.orderdate = sdr["QDLINE"].ToString();
               //mail.gp1 = string.Format("{0:f}", sdr["amount"]);
                //mail.gp2 = string.Format("{0:f}", sdr["bv"]);
                //mail.gp3 = string.Format("{0:f}", sdr["pv"]);
                mail.gp4 = string.Format("{0:f}", sdr["CGS"]);
                mail.gp5 = string.Format("{0:f}", sdr["PGS"]);
                mail.GBP = string.Format("{0:f}", sdr["PS"]);
                mail.CashBack = string.Format("{0:f}", sdr["TGS"]);
                mail.gp1 = string.Format("{0:f}", sdr["totalincome"]);
                Requestlist.Add(mail);
            }
        }
        catch (Exception ex)
        {
        }
        return Requestlist;
    }
	
	
    [WebMethod]
    public List<Payout> getonlyyear(string Payid)
    {
        sdr = null;
        string st = null;
        List<Payout> PayoutList = new List<Payout>();
        try
        {
            st = "select payid,pay=DATEPART(yyyy,payto) from payout where payid='" + Payid + "'";
            sdr = objDUT.GetDataReader(st);
            while (sdr.Read())
            {
                Payout Payout = new Payout();
                Payout.pay = sdr["pay"].ToString();
                Payout.payid = Convert.ToInt32(sdr["payid"].ToString());
                PayoutList.Add(Payout);
            }
            sdr.Dispose();
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return PayoutList;
    }


    [WebMethod]
    public List<ProductOrderToday> GetTeamMonthwiseBusiness(string regno, string DateYear, string Payid, string Generation, string Condition, string desig, string qd, string Frompayid)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            if (Generation == "-1")
            {
                Generation = "0";
            }
            if (Generation == "-1")
            {
                Generation = "0";
            }
            if (DateYear == "-1")
            {
                DateYear = "0";
            }
            if (Payid == "-1")
            {
                Payid = "0";
            }
            if (desig == "-1")
            {
                desig = "0";
            }
            SqlParameter[] param = new SqlParameter[8];
            param[0] = new SqlParameter("@mRegno", SqlDbType.BigInt);
            param[0].Value = Convert.ToInt64(regno);
            param[1] = new SqlParameter("@generation", SqlDbType.Int);
            param[1].Value = Convert.ToInt32(Generation);
            param[2] = new SqlParameter("@payid", SqlDbType.Int);
            param[2].Value = Convert.ToInt32(Payid);
            param[3] = new SqlParameter("@condition", SqlDbType.VarChar, 50);
            param[3].Value = Condition;
            param[4] = new SqlParameter("@line", SqlDbType.Int);
            param[4].Value = Convert.ToInt32(DateYear);
            param[5] = new SqlParameter("@lvlid", SqlDbType.Int);
            param[5].Value = Convert.ToInt32(desig);
            param[6] = new SqlParameter("@qualifieddirect", SqlDbType.Int);
            param[6].Value = Convert.ToInt32(qd);
            param[7] = new SqlParameter("@Frompayid", SqlDbType.Int);
            param[7].Value = Convert.ToInt32(Frompayid);
            sdr = objDUT.GetDataReaderSP(param, "Sp_getTeamBusinwssMonthwise");
            while (sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.Username = sdr["regno"].ToString();
                mail.Icon = sdr["generation"].ToString();
                mail.Activeclass = sdr["directline"].ToString();
                mail.changestatus = sdr["rank"].ToString();
                mail.ppm2 = sdr["MOBILE"].ToString();
                mail.ppm1 = sdr["dbgroup"].ToString();
                mail.totppms = sdr["payoutno"].ToString();
                mail.Invoice = sdr["cardno"].ToString();
                mail.LRP = sdr["name"].ToString();
                mail.orderdate = sdr["ocity"].ToString();
                mail.Paydate = sdr["ostate"].ToString();
                mail.orderno = sdr["TEAM"].ToString();
                mail.gp1 = string.Format("{0:f}", sdr["amount"]);
                mail.gp2 = string.Format("{0:f}", sdr["bv"]);
                mail.gp3 = string.Format("{0:f}", sdr["pv"]);
                mail.gp4 = string.Format("{0:f}", sdr["cgs"]);
                mail.gp5 = string.Format("{0:f}", sdr["pgs"]);
                mail.GBP = string.Format("{0:f}", sdr["ps"]);
                mail.CashBack = string.Format("{0:f}", sdr["tgs"]);
                Requestlist.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }


    [WebMethod]
    public List<ProductOrderToday> GetPerformanceBusinessReport(string regno, string type, string ID, string YearValue, string MonthValue, string generation, string cardno, string typelist, string orderno)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
        if(ID=="")
        ID="0";
        ID = objUT.GetRegistrationNo(ID).ToString();
            if (generation == "--Generation--")
            {
                generation = "0";
            }
            if (generation == "-1")
            {
                generation = "0";
            }
            if (MonthValue == null)
            {
                MonthValue = "0";
            }
            if (Convert.ToInt32(MonthValue) <= 0)
            {
                MonthValue = "0";
            }
            if (Convert.ToInt32(ID) <= 0)
            {
                ID = "0";
            }
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@mRegno", SqlDbType.BigInt);
            param[0].Value = ID;

            param[1] = new SqlParameter("@payidfrom", SqlDbType.VarChar, 100);
            param[1].Value = YearValue;
            param[2] = new SqlParameter("@payidto", SqlDbType.VarChar, 100);
            param[2].Value = MonthValue;
            param[3] = new SqlParameter("@desig", SqlDbType.VarChar, 50);
            param[3].Value = generation;
            sdr = objDUT.GetDataReaderSP(param, "Sp_MemberperformanceList");
            while (sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.changestatus = sdr["designame"].ToString();
                mail.Username = sdr["loginid"].ToString();
                mail.gp2 = sdr["payoutno"].ToString();
                mail.gp1 = sdr["name"].ToString();
                mail.Icon = sdr["spusername"].ToString();
                mail.states = sdr["ostate"].ToString();
                mail.gp3 = sdr["ocity"].ToString();
                mail.ppm5 = string.Format("{0:f}", sdr["CGS"]);
                mail.Totavgp5 = string.Format("{0:f}", sdr["PS"]);

                mail.CashBack = string.Format("{0:f}", sdr["pgs"]);
                mail.GBP = string.Format("{0:f}", sdr["tgs"]);

                Requestlist.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }

    [WebMethod]
    public List<ProductOrderToday> GetMemberUpline(string username)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
         if(username==null)
         {
         username="";
         }
         long regno=objUT.GetRegistrationNo(username);
           
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@mRegno", SqlDbType.BigInt);
            param[0].Value = regno;


            sdr = objDUT.GetDataReaderSP(param, "sp_Uplinelist");
            while (sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.changestatus = sdr["designation"].ToString();
                mail.Username = sdr["username"].ToString();
                mail.gp2 = sdr["linenos"].ToString();
                mail.gp1 = sdr["name"].ToString();

                mail.states = sdr["spusername"].ToString();
                mail.ppm5 =  sdr["DOA"].ToString();
                

                Requestlist.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }

    [WebMethod]
    public List<ProductOrderToday> GetStatewiselist(string state, string fromid, string toid)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            if (state == null)
            {
                state = "";
            }
            if (fromid == "-1")
                fromid = "0";
            if (toid == "-1")
                toid = "0";
            // long regno = objUT.GetRegistrationNo(username);

            SqlParameter[] param = new SqlParameter[3];
            param[0] = new SqlParameter("@statename", SqlDbType.NVarChar, 4000);
            param[0].Value = state;
            param[1] = new SqlParameter("@fromid", SqlDbType.NVarChar, 4000);
            param[1].Value = fromid;
            param[2] = new SqlParameter("@topayid", SqlDbType.NVarChar, 4000);
            param[2].Value = toid;


            sdr = objDUT.GetDataReaderSP(param, "sp_statewiselist");
            while (sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.changestatus = sdr["months"].ToString();
                mail.Username = sdr["StateName"].ToString();
                mail.gp2 = string.Format("{0:f}", sdr["TotalBill"]);



                Requestlist.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }

    [WebMethod]
    public List<ProductOrderToday> GetProductwiselist(string state, string fromid, string toid)
    {
        List<ProductOrderToday> Requestlist = new List<ProductOrderToday>();
        try
        {
            if (state == null)
            {
                state = "";
            }
            // long regno = objUT.GetRegistrationNo(username);

            SqlParameter[] param = new SqlParameter[3];
            param[0] = new SqlParameter("@pname", SqlDbType.NVarChar, 4000);
            param[0].Value = state;
            param[1] = new SqlParameter("@fromid", SqlDbType.NVarChar, 4000);
            param[1].Value = fromid;
            param[2] = new SqlParameter("@topayid", SqlDbType.NVarChar, 4000);
            param[2].Value = toid;

            sdr = objDUT.GetDataReaderSP(param, "sp_productwise");
            while (sdr.Read())
            {
                ProductOrderToday mail = new ProductOrderToday();
                mail.CashBack = sdr["months"].ToString();
                mail.changestatus = sdr["pcode"].ToString();
                mail.Username = sdr["pname"].ToString();
                mail.gp2 = sdr["Quantity"].ToString();



                Requestlist.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return Requestlist;
    }

    // state 
    [WebMethod]
    public List<string> GetAutoCompletestate(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select top 5 statename from state where sactive=1 and statename LIKE '%" + username + "%'  ");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["statename"].ToString());
            }
        }
        else
        {
            result.Add("Invalid state name");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }

    [WebMethod]
    public List<View_MemberProfile> Allmemberlist(string loginid)
    {
        sdr = null;
        List<View_MemberProfile> mem_details = new List<View_MemberProfile>();

        //string query = "select loginid, isnull(title,'')+' '+isnull(fname,'')+' '+isnull(lname,'') as name,isnull(mobile,'N/A')as mobile,isnull(emailid,'N/A')as email,regno,id From member_master where active=1";
        string query = "select loginid, isnull(title,'')+' '+isnull(fname,'')+' '+isnull(lname,'') as name,isnull(mobile,'N/A')as mobile,isnull(emailid,'N/A')as email,regno,id From member_master where mobile not in(select mobile from sms_record) and active=1";
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            View_MemberProfile mem = new View_MemberProfile();
            mem.loginid = sdr["loginid"].ToString();

            mem.regno = sdr["regno"].ToString();
            mem.fname = sdr["name"].ToString();
            mem.emailID = sdr["email"].ToString();
            mem.mobile = sdr["mobile"].ToString();

            mem_details.Add(mem);

        }
        return mem_details;

    }
    [WebMethod]
    public string Sendsms(string regno, string mobile)
    {
        string result = "false";
        DataTable dt = new DataTable();
        string query = "select loginid,Password from member_login where active=1 and regno='" + regno + "'";
        dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            string msg = "Welcome to  KJ Life Healthcare Pvt. Ltd. You have been registered with us.  Username: " + dt.Rows[0]["Loginid"] + "  and Password: " + dt.Rows[0]["password"] + " Thank You";

           sms.SendSMS(mobile, msg);

            result = "true";
        }

        return result;
    }

    [WebMethod]
    public string CallMeback(string msg)
    {
        string result = "";
        try
        {
            string mobile = "9083647661";
            string fnlmsg = "Call Me Back on this no : " + msg.ToString() + " regarding inquery from The KJLife http://kjlife.alpsoftech.com";
            sms.SendSMS(mobile, fnlmsg);
            result = "true";
        }
        catch(Exception ex)
        {
            result = "false";
        } 
        
        return result;
    }
    [WebMethod]
    public List<string> GetAutoCompleteProductName1(string Product)
    {
        sdr = null;
        List<string> result = new List<string>();
        //sdr = objDUT.GetDataReader("select top 5 pname from product_master where pname LIKE '%" + Product + "%' and pactive=1");
        sdr = objDUT.GetDataReader("select top 5 pname from product_master where pname LIKE '%" + Product + "%' and pactive=1");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["pname"].ToString());
            }
        }
        else
        {
            result.Add("No, record found.!");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }
    [WebMethod]
    public List<featre_master> getmaxid(int categoryId)
    {
        sdr = null;
        string Query = null;
        List<featre_master> categorylist = new List<featre_master>();
        if (categoryId <= 0)
        {

            Query = @"select max(brandid)  as brandid from Brand_master ";
        }
        else
        {
            Query = @"select max(brandid) as brandid from Brand_master ";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            featre_master categoryItem = new featre_master();
            categoryItem.brandid = Convert.ToInt32(sdr["brandid"].ToString());

            categorylist.Add(categoryItem);
        }
        return categorylist;
    }
    [WebMethod]
    public List<featre_master> GetBrandList(int categoryId)
    {
        sdr = null;
        string Query = null;
        List<featre_master> categorylist = new List<featre_master>();
        if (categoryId <= 0)
        {

            Query = @"select *, (case when active=1 then 'Deactivate' else 'Activate' End )as Status,(case when active=1 then 'Active' else 'Not Active' End )as catstatus from Brand_master order by brandid";
        }
        else
        {
            Query = @"select *, (case when active=1 then 'Deactivate' else 'Activate' End )as Status,(case when active=1 then 'Active' else 'Not Active' End )as catstatus from Brand_master where brandid=" + categoryId + " order by brandid desc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            featre_master categoryItem = new featre_master();
            categoryItem.brandid = Convert.ToInt32(sdr["brandid"].ToString());
            categoryItem.brandname = sdr["brandname"].ToString();
            categoryItem.description = sdr["description"].ToString();

            categoryItem.active = sdr["catstatus"].ToString();
            categoryItem.images = sdr["images"].ToString();
            categoryItem.changestatus = sdr["Status"].ToString();

            if (categoryItem.changestatus == "Deactivate")
            {
                categoryItem.Icon = "icon-remove";
                categoryItem.changestatus = "Deactivate";
                categoryItem.Activeclass = "success";
            }
            else
            {
                categoryItem.Icon = "icon-ok";

                categoryItem.changestatus = "Activate";
                categoryItem.Activeclass = "warning";
            }
            categorylist.Add(categoryItem);
        }
        return categorylist;
    }
    [WebMethod]
    public int ManageBrand(featre_master proParam)
    {

        // string ext = System.IO.Path.GetExtension();

        //brandid brandname active description images
        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@brandid", SqlDbType.Int);
        param[0].Value = proParam.brandid;
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;

        param[3] = new SqlParameter("@brandname", SqlDbType.VarChar, 100);
        param[3].Value = proParam.brandname;

        param[4] = new SqlParameter("@active", SqlDbType.Bit);
        param[4].Value = proParam.active;
        param[5] = new SqlParameter("@images", SqlDbType.VarChar, 100);
        param[5].Value = proParam.images;
        param[6] = new SqlParameter("@description", SqlDbType.VarChar, 100);
        param[6].Value = proParam.description;

        int res = objDUT.ExecuteSqlSP(param, "sp_ManageBrand");
        return res;
    }

    [WebMethod]
    public int UpdateNotification(string nid)
    {


        DataUtility objDUT = new DataUtility();
        SqlParameter[] param2 = new SqlParameter[3];
        param2[0] = new SqlParameter("@Querytype", SqlDbType.VarChar, 10);
        param2[0].Value = "Update";
        param2[1] = new SqlParameter("@nid", SqlDbType.Int);
        param2[1].Value = nid;
        param2[2] = new SqlParameter("@intResult", SqlDbType.Int);
        param2[2].Direction = ParameterDirection.Output;
        int res2 = objDUT.ExecuteSqlSP(param2, "Sp_Notification");
        return res2;
    }

    [WebMethod]
    public List<CaptionMailSettings> GetCompanyMailSettings(string comsid)
    {
        List<CaptionMailSettings> getcaption = new List<CaptionMailSettings>();
        try
        {
            if (comsid == "")
            {
                sdr = objDUT.GetDataReader(@"select comsid,caption from company_mail_settings where active=1 and Setting_Type='E-Mail' order by comsid");

            }
            else
            {
                sdr = objDUT.GetDataReader(@"select comsid,caption from company_mail_settings where active=1 and Setting_Type='E-Mail' order by comsid");

            }

            while (sdr.Read())
            {
                CaptionMailSettings mail = new CaptionMailSettings();
                mail.comsid = sdr.GetInt32(0);
                mail.caption = sdr.GetString(1);

                getcaption.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return getcaption;
    }
    [WebMethod]
    public List<CaptionMailSettings> GetCompanyMailSettingsDetails(string comsid)
    {
        List<CaptionMailSettings> getcaption = new List<CaptionMailSettings>();
        try
        {
            if (comsid == "")
            {
                sdr = objDUT.GetDataReader(@"select comsid,caption,Subject,Body_Message,Support_Name,senderemailid,senderpassword,sender_SMTP,Header_message from company_mail_settings where comsid=1");

            }
            else
            {
                sdr = objDUT.GetDataReader(@"select comsid,caption,Subject,Body_Message,Support_Name,senderemailid,senderpassword,sender_SMTP,Header_message from company_mail_settings where comsid='" + comsid + "'");

            }

            while (sdr.Read())
            {
                CaptionMailSettings mail = new CaptionMailSettings();
                mail.comsid = sdr.GetInt32(0);
                mail.caption = sdr.GetString(1);
                mail.Subject = sdr.GetString(2);
                mail.Body_Message = sdr.GetString(3);
                mail.Support_Name = sdr.GetString(4);
                mail.senderemailid = sdr.GetString(5);
                mail.senderpassword = sdr.GetString(6);
                mail.sender_SMTP = sdr.GetString(7);
                mail.Header_message = sdr.GetString(8);
                getcaption.Add(mail);
            }
        }
        catch (Exception ex)
        {


        }
        return getcaption;
    }

    [WebMethod]
    public List<UserGroup> GetStockist()
    {
        List<UserGroup> PackSetList = new List<UserGroup>();
        
        string query = "select * from tblUserGroup where isActive=1 order by ugid";
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            UserGroup PackSet = new UserGroup();
            PackSet.ugid = sdr.GetInt32(0);
            PackSet.GroupName = sdr.GetString(1);
            PackSetList.Add(PackSet);
        }


        return PackSetList;
    }

    [WebMethod]
    public List<UserGroupPackageDis> GetStockistSettings(string stid, string kid)
    {
        List<UserGroupPackageDis> PackSetList = new List<UserGroupPackageDis>();
        try
        {
            string query = "select UG.ugid, UG.GroupName, UG.discountPer, UG.isActive, K.KitCode, KUG.Discount, KUG.KUG  from tblUserGroup UG, tblKit_UserGroup KUG, Kit_Master K where UG.ugid = KUG.ugid and KUG.KID = K.kid";
            if (stid != "0")
                query = query + " and UG.ugid='" + stid + "'";
            if (kid != "0")
                query = query + " and k.kid='" + kid + "'";
            
            query = query + " Order by UG.UGID";

            sdr = objDUT.GetDataReader(query);

            
            while (sdr.Read())
            {
                UserGroupPackageDis PackSet = new UserGroupPackageDis();
                PackSet.ugid = sdr.GetInt32(0);
                PackSet.GroupName = sdr.GetString(1);
                PackSet.ProDiscountPer = sdr.GetDecimal(2);
                PackSet.isActive = sdr.GetInt32(3);
                PackSet.kitCode = sdr.GetString(4);
                PackSet.PackDiscount = sdr.GetDecimal(5);                
                PackSet.KUG = sdr.GetInt32(6);
                PackSetList.Add(PackSet);
            }
        }
        catch (Exception ex)
        {
        }
        return PackSetList;
    }

    [WebMethod]
    public List<UserGroupPackageDis> GetStockistSettingsByID(string kug)
    {
        List<UserGroupPackageDis> PackSetList = new List<UserGroupPackageDis>();
        try
        {
            string query = "select UG.ugid, UG.GroupName, UG.discountPer, UG.isActive, K.KitCode, KUG.Discount, KUG.KUG  from tblUserGroup UG, tblKit_UserGroup KUG, Kit_Master K where UG.ugid = KUG.ugid and KUG.KID = K.kid and KUG.kug='"+ kug +"' Order by UG.UGID";

            sdr = objDUT.GetDataReader(query);


            while (sdr.Read())
            {
                UserGroupPackageDis PackSet = new UserGroupPackageDis();
                PackSet.ugid = sdr.GetInt32(0);
                PackSet.GroupName = sdr.GetString(1);
                PackSet.ProDiscountPer = sdr.GetDecimal(2);
                PackSet.isActive = sdr.GetInt32(3);
                PackSet.kitCode = sdr.GetString(4);
                PackSet.PackDiscount = sdr.GetDecimal(5);
                PackSet.KUG = sdr.GetInt32(6);
                PackSetList.Add(PackSet);
            }
        }
        catch (Exception ex)
        {
        }
        return PackSetList;
    }

    [WebMethod]
    public int UpdateStockistSettingsByID(string kug, string repDisc, string Disc)
    {
        int a = 0;
        try
        {
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@kug", SqlDbType.Int);
            param[0].Value = Convert.ToInt32(kug);
            param[1] = new SqlParameter("@repDesc", SqlDbType.Money);
            param[1].Value = Convert.ToDecimal(repDisc);
            param[2] = new SqlParameter("@Desc", SqlDbType.Money);
            param[2].Value = Convert.ToDecimal(Disc);
            param[3] = new SqlParameter("@intResult", SqlDbType.Int);
            param[3].Direction = ParameterDirection.Output;

            a = Convert.ToInt32(objDUT.ExecuteSqlSP(param, "USP_UpdateUserGroup").ToString());


        }
        catch (Exception ex)
        {
        }
        return a;
    }


    [WebMethod]
    public List<UserGroupPackageDis> GetStockistUsers(string userName, string ugid, string kid, string queryType, int adid, string IP)
    {
        List<UserGroupPackageDis> PackSetList = new List<UserGroupPackageDis>();
        //try
        //{
            long regno = objUT.GetRegistrationNo(userName);
            if (regno < 3)
                regno = 0; 

            SqlParameter[] param = new SqlParameter[7];
            param[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt);
            param[0].Value = regno;
            param[1] = new SqlParameter("@userGroup", SqlDbType.Int);
            param[1].Value =Convert.ToInt32(ugid);
            param[2] = new SqlParameter("@adid", SqlDbType.Int);
            param[2].Value = Convert.ToInt32(adid);
            param[3] = new SqlParameter("@kid", SqlDbType.Int);
            param[3].Value = Convert.ToInt32(kid);
            param[4] = new SqlParameter("@queryType", SqlDbType.VarChar, 100);
            param[4].Value = queryType;
            param[5] = new SqlParameter("@IP", SqlDbType.VarChar, 200);
            param[5].Value = IP;
            param[6] = new SqlParameter("@intResult", SqlDbType.Int);
            param[6].Direction = ParameterDirection.Output;

            sdr = objDUT.GetDataReaderSP(param, "usp_assignUserGroup");

            while (sdr.Read())
            {
                UserGroupPackageDis PackSet = new UserGroupPackageDis();
                PackSet.Name = sdr["name"].ToString();
                PackSet.LoginID = sdr["Loginid"].ToString();
                PackSet.GroupName = sdr["GroupName"].ToString();
                PackSetList.Add(PackSet);
            }
        //}
        //catch (Exception ex)
        //{
        //}
        return PackSetList;
    }


    [WebMethod]
    public string RejectRequestedEpin(string RequestedID)
    {
        int a = objDUT.ExecuteSql("Update epin_request set reqStatus=2 where reqid='" + RequestedID + "'");

        return a.ToString();
    }

    /// <summary>
    /// Purpose : View All Kit Details
    /// page : RequestedEvoucher.aspx
    /// </summary>
    [WebMethod]
    public List<Kit> GetKitWithDiscount(string kid, string UserName)
    {
        string query = string.Empty;
        List<Kit> kitList = new List<Kit>();
        //try
        //{
            query = "Select kid, kitCode, KitDesc, KitPrice, kitPV, kitbv, kitType,kitproducts from kit_master where kitActive=1  ";
            if (kid != "0")
            {
                query += " and kid='" + kid + "' ";
            }
            query += " order by kittype asc";

            DataTable d = objDUT.GetDataTable(query);

            foreach (DataRow dr in d.Rows)
            {
                Kit kit = new Kit();
                kit.kID = Convert.ToInt32(dr[0].ToString());
                kit.kitCode = dr[1].ToString();
                kit.kitDesc = dr[2].ToString();
                kit.kitPrice = Convert.ToDecimal(dr[3].ToString());
                kit.kitPV = Convert.ToDecimal(dr[4].ToString());
                kit.boardBV = Convert.ToDecimal(dr[5].ToString());
                kit.kitType = Convert.ToInt32(dr[6].ToString());
                kit.kitproduct = dr[7].ToString();
                int a = Convert.ToInt32(objDUT.GetScalar("select Count(discount) from tblKit_UserGroup where ugid=(select groupid from member_master where Loginid='" + UserName + "')").ToString());
                if (a > 0)
                {
                    kit.discount = Convert.ToDecimal(objDUT.GetScalar("select isnull(discount,0) from tblKit_UserGroup where ugid=(select groupid from member_master where Loginid='" + UserName + "') and kid='" + dr[0] + "'").ToString());
                }
                else
                {
                    kit.discount = 0;
                }
                kitList.Add(kit);
            }
        //}
        //catch (Exception ex)
        //{


        //}
        return kitList;
    }

    [WebMethod]
    public String GetWalletBalance(string regno, string wallettype)
    {

        return String.Format("{0:f}",CurrentBalance.getBalance(Convert.ToInt64(regno), Convert.ToInt32(wallettype)));
    }

    [WebMethod]
    public List<pendingdispatch2> getproductkit(string kpid)
    {
        sdr = null;
        string st = null;
        List<pendingdispatch2> Requestlist1 = new List<pendingdispatch2>();

        if(kpid=="0")
            st = @"select kp.kpid, kp.kid, km.kitCode,kp.package, kp.pid, pm.PName,kp.qty from kit_product kp left outer join kit_master km  on kp.kid = km.kid left outer join product_master pm on kp.pid = pm.pid where kp.active = 1 order by km.kid, kp.package";
        else
            st = @"select kp.kpid, kp.kid, km.kitCode,kp.package, kp.pid, pm.PName,kp.qty from kit_product kp left outer join kit_master km  on kp.kid = km.kid left outer join product_master pm on kp.pid = pm.pid where kp.active = 1 and kp.kpid='" + kpid +"' order by km.kid, kp.package";

        sdr = objDUT.GetDataReader(st);
        while (sdr.Read())
        {
            pendingdispatch2 listv = new pendingdispatch2();
            listv.BV = sdr["kid"].ToString();
            listv.couriername = sdr["kitCode"].ToString();
            listv.receivedby = sdr["package"].ToString();
            listv.CashBack = sdr["pid"].ToString();
            listv.Delremark = sdr["PName"].ToString();
            listv.Active = sdr["qty"].ToString();
            listv.Bankname= sdr["kpid"].ToString();
            Requestlist1.Add(listv);
        }
        return Requestlist1;
    }

    [WebMethod]
    public string Deleteproduct(string kpid)
    {
        string returnValue = string.Empty;
        //try
        //{
            int i = objDUT.ExecuteSql("Delete from kit_product where kpID=" + kpid + "");
            returnValue = i.ToString();
        //}
        //catch{
        //    returnValue = "0";
        //}
        return returnValue;

    }
    [WebMethod]
    public List<Search_mem> PendingCustomers(string loginid, string fname, string lname, string regdate_from, string regdate_to, string mobile, string emailid, string directMember, string kid, string sloginid)
    {
        List<Search_mem> MemberSearchlist = new List<Search_mem>();
        //try
        //{
        string solddate_from = regdate_from;
        string solddate_to = "";
        if (solddate_from == "")
        {
            solddate_from = "";
            solddate_to = "";
        }
        else
        {
            string[] date = DateFormat(solddate_from);
            solddate_from = date[0];
            solddate_to = date[1];
        }

        sdr = null;
        SqlParameter[] param = new SqlParameter[10];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
        param[0].Value = loginid;
        param[1] = new SqlParameter("@fname", SqlDbType.VarChar, 100);
        param[1].Value = fname;
        param[2] = new SqlParameter("@lname", SqlDbType.VarChar, 100);
        param[2].Value = lname;
        param[3] = new SqlParameter("@regdate_from", SqlDbType.VarChar, 100);
        param[3].Value = solddate_from;
        param[4] = new SqlParameter("@regdate_to", SqlDbType.VarChar, 100);
        param[4].Value = solddate_to;
        param[5] = new SqlParameter("@mobile", SqlDbType.VarChar, 100);
        param[5].Value = mobile;
        param[6] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
        param[6].Value = emailid;
        param[7] = new SqlParameter("@directMember", SqlDbType.VarChar, 100);
        param[7].Value = directMember;
        param[8] = new SqlParameter("@kid", SqlDbType.VarChar, 100);
        param[8].Value = kid;
        param[9] = new SqlParameter("@sloginid", SqlDbType.VarChar, 100);
        param[9].Value = sloginid;
        sdr = objDUT.GetDataReaderSP(param, "Sp_PendingCustomers");
        while (sdr.Read())
        {
            Search_mem membersearch = new Search_mem();
            membersearch.loginid = sdr["loginid"].ToString();
            membersearch.randomid = sdr["MemCode"].ToString();
            membersearch.name = sdr["name"].ToString();
            membersearch.regdate = Convert.ToDateTime(sdr["regdate"].ToString()).ToString("dd/MM/yyyy");
            membersearch.mobile = sdr["mobile"].ToString();
            membersearch.address = sdr["Address"].ToString();
            membersearch.directMember = sdr["sname"].ToString();
            membersearch.kid = sdr["kitcode"].ToString();
            membersearch.sloginid = sdr["sloginid"].ToString();
            membersearch.sname = sdr["sname"].ToString();
            membersearch.regno = sdr["regno"].ToString();
            membersearch.Password = sdr["Password"].ToString();
            membersearch.trPassword = sdr["ePassword"].ToString();
            membersearch.emailid = sdr["emailID"].ToString();
            membersearch.Status = sdr["Status"].ToString();
            membersearch.statusClass = sdr["StatusClass"].ToString();
         //   membersearch.package = sdr["package"].ToString();
            MemberSearchlist.Add(membersearch);

        }
        sdr.Dispose();

        //}
        //catch (Exception exce)
        //{
        //}
        return MemberSearchlist;
    }
    [WebMethod]
    public List<Search_mem> PendingUpgrade(string loginid, string fname, string lname, string regdate_from, string regdate_to, string mobile, string emailid, string directMember, string kid, string sloginid, string pan, string bank)
    {
        List<Search_mem> MemberSearchlist = new List<Search_mem>();
        //try
        //{
        string solddate_from = regdate_from;
        string solddate_to = "";
        if (solddate_from == "")
        {
            solddate_from = "";
            solddate_to = "";
        }
        else
        {
            string[] date = DateFormat(solddate_from);
            solddate_from = date[0];
            solddate_to = date[1];
        }

        sdr = null;
        SqlParameter[] param = new SqlParameter[10];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 100);
        param[0].Value = loginid;
        param[1] = new SqlParameter("@fname", SqlDbType.VarChar, 100);
        param[1].Value = fname;
        param[2] = new SqlParameter("@lname", SqlDbType.VarChar, 100);
        param[2].Value = lname;
        param[3] = new SqlParameter("@regdate_from", SqlDbType.VarChar, 100);
        param[3].Value = solddate_from;
        param[4] = new SqlParameter("@regdate_to", SqlDbType.VarChar, 100);
        param[4].Value = solddate_to;
        param[5] = new SqlParameter("@mobile", SqlDbType.VarChar, 100);
        param[5].Value = mobile;
        param[6] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
        param[6].Value = emailid;
        param[7] = new SqlParameter("@directMember", SqlDbType.VarChar, 100);
        param[7].Value = directMember;
        param[8] = new SqlParameter("@kid", SqlDbType.VarChar, 100);
        param[8].Value = kid;
        param[9] = new SqlParameter("@sloginid", SqlDbType.VarChar, 100);
        param[9].Value = sloginid;
        sdr = objDUT.GetDataReaderSP(param, "Sp_PendingUpgrades");
        while (sdr.Read())
        {
            Search_mem membersearch = new Search_mem();
            membersearch.loginid = sdr["loginid"].ToString();
            membersearch.randomid = sdr["MemCode"].ToString();
            membersearch.name = sdr["name"].ToString();
            membersearch.regdate = Convert.ToDateTime(sdr["regdate"].ToString()).ToString("dd/MM/yyyy");
            membersearch.mobile = sdr["mobile"].ToString();
            membersearch.address = sdr["Address"].ToString();
            membersearch.directMember = sdr["sname"].ToString();
            membersearch.kid = sdr["kitcode"].ToString();
            membersearch.sloginid = sdr["sloginid"].ToString();
            membersearch.sname = sdr["sname"].ToString();
            membersearch.regno = sdr["urid"].ToString();
            membersearch.Password = sdr["Password"].ToString();
            membersearch.trPassword = sdr["ePassword"].ToString();
            membersearch.emailid = sdr["emailID"].ToString();
            membersearch.Status = sdr["Status"].ToString();
            membersearch.statusClass = sdr["StatusClass"].ToString();
            membersearch.package = sdr["package"].ToString();
            membersearch.totalAmount =String.Format("{0:f}", sdr["totalAmount"]);
            membersearch.fromWallet = String.Format("{0:f}", sdr["fromWallet"]);
            membersearch.NoOfAccount = String.Format("{0:0}", sdr["noOfAccount"]);

            MemberSearchlist.Add(membersearch);

        }
        sdr.Dispose();

        //}
        //catch (Exception exce)
        //{
        //}
        return MemberSearchlist;
    }
    [WebMethod]
    public List<Product_Master> getComboProduct(string kpid)
    {
        sdr = null;
        string st = null;
        List<Product_Master> Requestlist1 = new List<Product_Master>();

        if (kpid == "0")
            st = @"select kp.codid, kp.coid, km.pname as combo, kp.pid, pm.PName,kp.Quantity,
                    status=case when kp.IsActive=1 then 'Active' else 'Not Active' End ,
                    Optional=case when kp.optionSale=1 then 'YES' else 'NO' End ,
                    statusClass=case when kp.IsActive=1 then 'alert alert-success' else 'alert alert-warning' End ,
                    optionClass=case when kp.optionSale=1 then 'alert alert-success' else 'alert alert-warning' End ,
					isnull(pm.mrp,0) as mrp, isnull(kp.dp,0) as DP
                    from Combo_details kp left outer join product_master km  on kp.coid = km.pid left outer join product_master pm on kp.pid = pm.pid 
                    where km.pactive = 1 order by kp.coid desc, pm.pid desc";
        else
            st = @"select kp.codid, kp.coid, km.pname as combo, kp.pid, pm.PName,kp.Quantity,
                    status=case when kp.IsActive=1 then 'Active' else 'Not Active' End ,
                    Optional=case when kp.optionSale=1 then 'YES' else 'NO' End ,
                    statusClass=case when kp.IsActive=1 then 'alert alert-success' else 'alert alert-warning' End ,
                    optionClass=case when kp.optionSale=1 then 'alert alert-success' else 'alert alert-warning' End ,
					isnull(pm.mrp,0) as mrp, isnull(kp.dp,0) as DP
                    from Combo_details kp left outer join product_master km  on kp.coid = km.pid left outer join product_master pm on kp.pid = pm.pid 
                    where km.pactive = 1 and kp.coid='" + kpid +"' order by km.pid, pm.pid";

        sdr = objDUT.GetDataReader(st);
        while (sdr.Read())
        {
            Product_Master listv = new Product_Master();
            listv.categoryid = Convert.ToInt32(sdr["codid"].ToString());
            listv.CategoryName = sdr["combo"].ToString();
            listv.pName = sdr["PName"].ToString();
            listv.pid = sdr["pid"].ToString();
            listv.dp = Convert.ToDouble(sdr["Dp"]);
            listv.mrp = Convert.ToDouble(sdr["mrp"]);
            listv.min_qty = sdr["Quantity"].ToString();
            listv.Pcat = sdr["coid"].ToString();
            listv.orderstatus = sdr["status"].ToString();
            listv.statusText = sdr["statusClass"].ToString();

            listv.optional = sdr["Optional"].ToString();
            listv.optionText = sdr["optionClass"].ToString();

            Requestlist1.Add(listv);
        }
        return Requestlist1;
    }

    [WebMethod]
    public List<Product_Master> getproductkitlist(string kpid)
    {
        sdr = null;
        string st = null;
        List<Product_Master> Requestlist1 = new List<Product_Master>();

            st = @"select kp.codid, kp.coid, km.pname as combo, kp.pid, isnull(pm.PName,'') as PName, kp.Quantity,
                    status=case when kp.IsActive=1 then 'Active' else 'Not Active' End ,
                    Optional=case when kp.optionSale=1 then 'YES' else 'NO' End ,
                    statusClass=case when kp.IsActive=1 then 'alert alert-success' else 'alert alert-warning' End ,
                    optionClass=case when kp.optionSale=1 then 'alert alert-success' else 'alert alert-warning' End ,
					isnull(pm.mrp,0) as pMRP, isnull(pm.dp,0) as pDP, isnull(pm.bv,0) as pBV, kp.dp, kp.bv, km.mrp cMRP, km.dp as cDP, km.bv as cBV,
                    C.no_of_product, C.Description
                    from Combo_details kp left outer join product_master km  on kp.coid = km.pid left outer join product_master pm on kp.pid = pm.pid
                    left outer join Combo_master C on kp.coid=C.coid
                    where km.pactive = 1 and kp.codid='" + kpid + "' order by km.pid, pm.pid";

        sdr = objDUT.GetDataReader(st);
        while (sdr.Read())
        {
            Product_Master listv = new Product_Master();
            listv.categoryid = Convert.ToInt32(sdr["codid"].ToString());
            listv.CategoryName = sdr["coid"].ToString();
            listv.pName = sdr["PID"].ToString();
            listv.pid = sdr["pid"].ToString();
            
            listv.dp = Convert.ToDouble(sdr["Dp"]);
            listv.bv = Convert.ToDouble(sdr["BV"]);

            listv.mrp = Convert.ToDouble(sdr["pmrp"]);
            listv.handlingCost = Convert.ToDouble(sdr["pBV"]);
            listv.offered_price = Convert.ToDouble(sdr["PDP"]);

            listv.netprofit = Convert.ToDouble(sdr["cDp"]);
            listv.NonTaxAmount = Convert.ToDouble(sdr["cmrp"]);
            listv.handling = Convert.ToDouble(sdr["cBV"]);

            listv.max_qty = sdr["no_of_product"].ToString();
            listv.min_qty = sdr["Quantity"].ToString();
            listv.Pcat = sdr["coid"].ToString();
            listv.orderstatus = sdr["status"].ToString();
            listv.statusText = sdr["statusClass"].ToString();
            listv.optional = sdr["Optional"].ToString();
            listv.optionText = sdr["optionClass"].ToString();
            listv.pDesc = sdr["Description"].ToString();

            Requestlist1.Add(listv);
        }
        return Requestlist1;
    }

    [WebMethod]
    public List<GST> getGSTReport(string Month, String Year, String Qtype)
    {
        List<GST> gstReport = new List<GST>();
        //try
        //{
        
        sdr = null;
        SqlParameter[] param = new SqlParameter[3];
        param[0] = new SqlParameter("@qMonth", SqlDbType.Int);
        param[0].Value = Month;
        param[1] = new SqlParameter("@qYear", SqlDbType.VarChar, 5);
        param[1].Value = Year;
        param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[2].Value = Qtype;

        sdr = objDUT.GetDataReaderSP(param, "Sp_getGSTTaxDetails");

        while (sdr.Read())
        {
            GST membersearch = new GST();
            membersearch.Branch = sdr["brName"].ToString();
            membersearch.LoginID = sdr["LoginID"].ToString();
            membersearch.Name = sdr["name"].ToString();
            membersearch.CustID = sdr["sPhone"].ToString();
            membersearch.CustName = sdr["sname"].ToString();
            //membersearch.regdate = Convert.ToDateTime(sdr["regdate"].ToString()).ToString("dd/MM/yyyy");
            
            membersearch.OrderNo = sdr["orderNo"].ToString();
            membersearch.OrderDate = sdr["orderDate"].ToString();
            membersearch.Inv_No = sdr["invNo"].ToString();
            membersearch.Inv_Date = sdr["invDate"].ToString();


            membersearch.GrossTotal = string.Format("{0:f}",Convert.ToDouble(sdr["totalAmount"].ToString()));
            membersearch.Discount = string.Format("{0:f}", Convert.ToDouble(sdr["discount"].ToString()));
            membersearch.TaxableAmt = string.Format("{0:f}", Convert.ToDouble(sdr["taxableAmt"].ToString()));

            Double igst12 = Convert.ToDouble(sdr["IGST12"].ToString());
            membersearch.IGST12 = string.Format("{0:f}", igst12);
            if (igst12 > 0)
            {
                membersearch.SalesIGST12 = string.Format("{0:f}", Convert.ToDouble(sdr["SalesGST12"].ToString()));
                membersearch.SalesGST12 = "0.00";
            }
            else
            {
                membersearch.SalesGST12 = string.Format("{0:f}", Convert.ToDouble(sdr["SalesGST12"].ToString()));
                membersearch.SalesIGST12 = "0.00";
            }
            membersearch.SGST12 = string.Format("{0:f}", Convert.ToDouble(sdr["SGST12"].ToString()));
            membersearch.CGST12 = string.Format("{0:f}", Convert.ToDouble(sdr["CGST12"].ToString()));

            Double igst18 = Convert.ToDouble(sdr["IGST18"].ToString());
            membersearch.IGST18 = string.Format("{0:f}", igst18);
            if (igst18 > 0)
            {
                membersearch.SalesIGST18 = string.Format("{0:f}", Convert.ToDouble(sdr["SalesGST18"].ToString()));
                membersearch.SalesGST18 = "0.00";
            }
            else
            {
                membersearch.SalesGST18 = string.Format("{0:f}", Convert.ToDouble(sdr["SalesGST18"].ToString()));
                membersearch.SalesIGST18 = "0.00";
            }
            membersearch.SGST18 = string.Format("{0:f}", Convert.ToDouble(sdr["SGST18"].ToString()));
            membersearch.CGST18 = string.Format("{0:f}", Convert.ToDouble(sdr["CGST18"].ToString()));
            

            membersearch.RoundOff = "0.00";
            membersearch.totalValue = "0.00";
            membersearch.CustGSTNo = sdr["GSTNo"].ToString();
            gstReport.Add(membersearch);
        }
        return gstReport;

    }

    [WebMethod]
    public int ChangeUsername(string oldUserName, String NewUserName)
    {
        int status = 0;
        try
        {
            SqlParameter[] param = new SqlParameter[3];
            param[0] = new SqlParameter("@oldUserName", SqlDbType.VarChar, 50);
            param[0].Value = oldUserName;

            param[1] = new SqlParameter("@intResult", SqlDbType.Int);
            param[1].Direction = ParameterDirection.Output;
            param[2] = new SqlParameter("@newUserName", SqlDbType.VarChar, 100);
            param[2].Value = NewUserName;
            int res = objDUT.ExecuteSqlSP(param, "USP_ChangeUserName");
        }
        catch (Exception excep)
        {
            status = 0;
        }

        return status;
    }
    [WebMethod]
    public List<vendordetails> GetVendordetails(string vid)
    {
        List<vendordetails> vendorList = new List<vendordetails>();
        DataTable dt = objDUT.GetDataTable("Select V.*, S.stateName, status=case when isactive=1 then 'Active' else 'Not Active' End, Activeclass=case when isactive=1 then 'success' else 'warning' End from Vendor_master V, State S where v.isactive=1 and V.oSID=S.sid order by vid desc");
        if (dt.Rows.Count > 0)
        {
            
            foreach (DataRow dr in dt.Rows)
            {
                vendordetails v = new vendordetails();
                v.vid= dr["vid"].ToString();
                v.vCode = dr["vCode"].ToString();
                v.vname = dr["vName"].ToString();
                v.cPerson = dr["contactPerson"].ToString();
                v.address = dr["oAddress"].ToString();
                v.sid = dr["vSID"].ToString();
                v.stateName = dr["stateName"].ToString();
                v.city = dr["vCity"].ToString();
                v.pincode = dr["oPincode"].ToString();
                v.mobile = dr["oMobile"].ToString();
                v.email = dr["oEmail"].ToString();
                v.website = dr["website"].ToString();
                v.gst = dr["GSTNo"].ToString();
                v.status = dr["status"].ToString();
                v.Activeclass= dr["Activeclass"].ToString();
                vendorList.Add(v);
            }
        }
        return vendorList;
    }

    [WebMethod]
    public int ManageVendor(vendordetails proParam)
    {

 
        SqlParameter[] param = new SqlParameter[14];
        param[0] = new SqlParameter("@vid", SqlDbType.Int);
        param[0].Value = proParam.vid;
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;
        param[3] = new SqlParameter("@vname", SqlDbType.VarChar, 100);
        param[3].Value = proParam.vname;
        param[4] = new SqlParameter("@status", SqlDbType.Int);
        param[4].Value = proParam.status;
        param[5] = new SqlParameter("@vCode", SqlDbType.VarChar, 100);
        param[5].Value = proParam.vCode;
        param[6] = new SqlParameter("@CP", SqlDbType.VarChar, 100);
        param[6].Value = proParam.cPerson;
        param[7] = new SqlParameter("@address", SqlDbType.VarChar, 500);
        param[7].Value = proParam.address;
        param[8] = new SqlParameter("@SID", SqlDbType.Int);
        param[8].Value = proParam.sid;
        param[9] = new SqlParameter("@vCity", SqlDbType.VarChar, 100);
        param[9].Value = proParam.city;
        param[10] = new SqlParameter("@vPin", SqlDbType.VarChar, 6);
        param[10].Value = proParam.pincode;
        param[11] = new SqlParameter("@vMobile", SqlDbType.VarChar, 20);
        param[11].Value = proParam.mobile;
        param[12] = new SqlParameter("@vEmail", SqlDbType.VarChar, 100);
        param[12].Value = proParam.email;
        param[13] = new SqlParameter("@vGST", SqlDbType.VarChar, 100);
        param[13].Value = proParam.gst;
        
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageVendor");
        return res;
    }



}
