using System;
using System.Collections.Generic;
using System.Text;
[Serializable()]
public class Mail
{
    public long msgID { get; set; }
    public string msgType { get; set; }
    public string name { get; set; }
    public string createdcategory { get; set; }
    public string Date { get; set; }
    public string images { get; set; }
    public string description { get; set; }
    public string address { get; set; }
    public string msgSubject { get; set; }
    public string fromRegNo { get; set; }
    public string toRegNo { get; set; }
    public string smalltext { get; set; }
    public int brid { get; set; }
    public string msgDate { get; set; }
    public string Message { get; set; }
    public bool activeFlag { get; set; }
    public bool seen { get; set; }
    public int display { get; set; }
    public string Regno { get; set; }
    public string ChangeStatus { get; set; }
    public string DisplaySide { get; set; }
    public string StsIcon { get; set; }
	public string testimonialheading { get; set; }

    public string mobile { get; set; }
    public string gender { get; set; }

    public int publish { get; set; }
    public string publishsta { get; set; }
    public string changestatustext { get; set; }
}


[Serializable]
public class Message
{
    public string msgid { get; set; }
    public string caption { get; set; }
    public string message { get; set; }
    public string status { get; set; }
}

[Serializable()]
public class MemberMail
{
    public long msgID { get; set; }
    public string msgType { get; set; }
    public string msgSubject { get; set; }
    public string fromRegNo { get; set; }
    public string toRegNo { get; set; }
    public string smalltext { get; set; }
    public int brid { get; set; }
    public string msgDate { get; set; }
    public string Message { get; set; }
    public string activeFlag { get; set; }
    public string seen { get; set; }
    public int display { get; set; }
    public string Regno { get; set; }
    public string Attachments { get; set; }

    public string Sendstatus { get; set; }

    public string FullName { get; set; }

    public string Contact { get; set; }

    public string Email { get; set; }

    public string Rmsgid { get; set; }
}
[Serializable]
public class CaptionMailSettings
{
    public long comsid { get; set; }
    public string caption { get; set; }
    public string Subject { get; set; }
    public string Body_Message { get; set; }
    public string Support_Name { get; set; }
    public string senderemailid { get; set; }
    public string senderpassword { get; set; }
    public string sender_SMTP { get; set; }
    public string Header_message { get; set; }

}