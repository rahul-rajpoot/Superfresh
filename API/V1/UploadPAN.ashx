<%@ WebHandler Language="C#" Class="UploadPAN" %>
using System;
using System.Web;
using System.IO;
using System.Web.Script.Serialization;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System.Collections.Generic;
using System.Dynamic;
using System.Data;
using System.Data.Sql;
using System.Data.SqlClient;
using System.Text.RegularExpressions;

public class UploadPAN : IHttpHandler {

    DataUtility objdut = new DataUtility();
    dynamic output = new List<dynamic>();
    int brid = 0, membersefapproved=0;
    long id = 0;
    string mobileno = string.Empty, regno = string.Empty, pan_no = string.Empty, pan_image = string.Empty, pan_imagename = string.Empty;

    public void ProcessRequest (HttpContext context)
    {
        try
        {
            id = Convert.ToInt32(objdut.GetScalar("insert into API_Response (api_URL,ipaddress) values('" + context.Request.Url.ToString() + "','" + getclientIP() + "') select ident_current('API_Response')"));
            context.Response.ContentType = "application/json";
            string strJson = new StreamReader(context.Request.InputStream).ReadToEnd();
            objdut.ExecuteSql("update API_Response set posteddata='"+strJson+"' where id="+id+"");
            dynamic obj = JsonConvert.DeserializeObject(strJson);
           // regno = obj.regno;
            mobileno=obj.Loginid;
            //if (Convert.ToInt64(regno) <= 0)
            //{
            //    dynamic ROW = new ExpandoObject();
            //    ROW.status = 201;
            //    ROW.message = "Invalid Regno.";
            //    output.Add(ROW);
            //    context.Response.Write(JsonConvert.SerializeObject(output));
            //    return;
            //}
            regno = objdut.GetScalar("select regNo from member_master where Loginid='"+ mobileno +"'").ToString();
            pan_no = obj.pan_no;
            if (pan_no != "" && pan_no!=null)
            {
                Regex regex = new System.Text.RegularExpressions.Regex("^[a-zA-Z]{5}[0-9]{4}[a-zA-Z]{1}$");
                Match match = regex.Match(pan_no);
                if (!match.Success)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "Enter Valid PAN No.";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
                int ccnt_PAN = Convert.ToInt32(objdut.GetScalar("Select count(*) from member_master where memPAN='"+pan_no+"' and loginid<>'"+mobileno+"'"));
                if (ccnt_PAN > 0)
                {
                    dynamic ROW = new ExpandoObject();
                    ROW.status = 201;
                    ROW.message = "This PAN No. already exists with another user.";
                    output.Add(ROW);
                    context.Response.Write(JsonConvert.SerializeObject(output));
                    return;
                }
            }
            pan_image = obj.pan_image;
            pan_imagename = obj.pan_imagename;

            if (pan_image!="")
            {
                if (pan_no != "")
                {
                    int Checkexeixt2 = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_master where mempan='" + pan_no.ToUpper() + "'"));
                    if (Checkexeixt2 > 0)
                    {
                        int iCnt = Convert.ToInt32(objdut.GetScalar("select count(*) from multiple_PANcard where pancard='" + pan_no.ToUpper() + "'"));
                        if (iCnt > 0)
                        {
                            int nOfPan = 0;
                            int nompANcheck = Convert.ToInt32(objdut.GetScalar("select count(maximum) from multiple_PANcard where pancard='" + pan_no.ToUpper() + "'"));
                            if (nompANcheck > 0)
                                nOfPan = Convert.ToInt32(objdut.GetScalar("select maximum from multiple_PANcard where pancard='" + pan_no.ToUpper() + "'"));
                            if (nOfPan > 0)
                            {
                                int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_master where mempan='" + pan_no.ToUpper() + "'"));
                                if (Checkexeixt > 0)
                                {
                                    if (Checkexeixt >= nOfPan)
                                    {
                                        membersefapproved = 0;
                                        string allregno = objdut.GetScalar("select usedby from multiple_PANcard where pancard='" + pan_no.ToUpper() + "'").ToString();
                                        string[] sts = allregno.Split(',');
                                        for (int i = 0; i < sts.Length; i++)
                                        {
                                            if (regno == sts[i])
                                            {
                                                membersefapproved = membersefapproved + 1;
                                            }
                                        }

                                        if (membersefapproved == 0)
                                        {
                                            dynamic ROW = new ExpandoObject();
                                            ROW.status = 201;
                                            ROW.message = "THIS PANCARD IS USED BY MAXIMUM LIMIT !!";
                                            output.Add(ROW);
                                            context.Response.Write(JsonConvert.SerializeObject(output));

                                            return;
                                        }
                                        else
                                        {
                                            int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(),docuniqueno='" + pan_no.ToUpper() + "', statusid=2, statusname='Updated' where regno=" + regno + " and kycpartid=2");
                                            int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + pan_no.ToUpper() + "' where regno=" + regno + "");
                                            if (intResult > 0)
                                            {
                                                dynamic ROW = new ExpandoObject();
                                                ROW.status = 200;
                                                ROW.message = "Upload status: File uploaded! ";
                                                output.Add(ROW);
                                                context.Response.Write(JsonConvert.SerializeObject(output));
                                            }
                                        }
                                    }
                                    else
                                    {
                                        string usedbyregno = objdut.GetScalar("Select isnull(usedby,'') from multiple_PANcard where pancard='" + pan_no.ToUpper() + "'").ToString();
                                        if (usedbyregno == "")
                                        {
                                            usedbyregno = regno;
                                        }
                                        else
                                        {
                                            usedbyregno = usedbyregno + "," + regno;
                                        }
                                        int Checkexeixt1 = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + regno + " and kycpartid=2"));
                                        if (Checkexeixt1 > 0)
                                        {
                                            int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(),docuniqueno='" + pan_no.ToUpper() + "',statusid=2,statusname='Updated' where regno=" + regno + " and kycpartid=2");
                                            if (intResult > 0)
                                            {
                                                dynamic ROW = new ExpandoObject();
                                                ROW.status = 200;
                                                ROW.message = "Upload status: File uploaded ! ";
                                                output.Add(ROW);
                                                context.Response.Write(JsonConvert.SerializeObject(output));
                                            }
                                        }
                                        else
                                        {
                                            int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid, regno, uploaddate, statusid, statusname, docuniqueno) values (2," + Convert.ToString(regno) + ", getdate(), 2, 'Updated', '" + pan_no.ToUpper() + "')");
                                            if (intResult > 0)
                                            {
                                                dynamic ROW = new ExpandoObject();
                                                ROW.status = 200;
                                                ROW.message = "Upload status: File uploaded ! ";
                                                output.Add(ROW);
                                                context.Response.Write(JsonConvert.SerializeObject(output));
                                            }
                                        }
                                        int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + pan_no.ToUpper() + "' where regno=" + regno + "");
                                        int intResult3 = objdut.ExecuteSql("update multiple_PANcard set usedby='" + usedbyregno + "',used=isnull(used,0)+1 where pancard='" + pan_no.ToUpper() + "'");
                                    }
                                }
                            }
                            else
                            {
                                if (Convert.ToInt32(objdut.GetScalar("select count(*) from member_master where regno<>" + regno + " and mempan='" + pan_no + "'")) > 0)
                                {
                                    dynamic ROW = new ExpandoObject();
                                    ROW.status = 201;
                                    ROW.message = "PANCARD IS ALREADY USED BY ANOTHER MEMBER !!";
                                    output.Add(ROW);
                                    context.Response.Write(JsonConvert.SerializeObject(output));
                                    return;
                                }
                                int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + regno + " and kycpartid=2"));
                                if (Checkexeixt > 0)
                                {
                                    int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + pan_no.ToUpper() + "'  where regno=" + regno + "");
                                }
                                else
                                {
                                    int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid, regno, uploaddate, statusid, statusname, docuniqueno) values (2, " + Convert.ToString(regno) + ", getdate(), 2, 'Updated','" + pan_no.ToUpper() + "')");
                                }
                            }
                        }
                        else
                        {

                            long checkregno = Convert.ToInt64(objdut.GetScalar("Select regno from member_master where mempan='" + pan_no.ToUpper() + "'"));
                            int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where docuniqueno='" + pan_no.ToUpper() + "' and kycpartid=2 and  regno<>" + Convert.ToInt64(regno) + ""));
                            //   int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where docuniqueno='" + txtpan.Text.Trim().ToUpper() + "' and kycpartid=2"));
                            if (Checkexeixt == 0 && checkregno == Convert.ToInt64(regno))
                            {
                                int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(), docuniqueno='" + pan_no.ToUpper() + "', statusid=2, statusname='Updated' where regno=" + Convert.ToString(regno) + " and kycpartid=2");
                                if (intResult > 0)
                                {
                                    dynamic ROW = new ExpandoObject();
                                    ROW.status = 200;
                                    ROW.message = "Upload status: File uploaded ! ";
                                    output.Add(ROW);
                                    context.Response.Write(JsonConvert.SerializeObject(output));
                                }
                                int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + pan_no.ToUpper() + "' where regno=" + Convert.ToString(regno) + "");
                            }
                            else
                            {
                                dynamic ROW = new ExpandoObject();
                                ROW.status = 201;
                                ROW.message = "PANCARD IS ALREADY USED BY ANOTHER MEMBER  !!";
                                output.Add(ROW);
                                context.Response.Write(JsonConvert.SerializeObject(output));
                                return;
                            }
                        }
                    }
                    else
                    {
                        int Checkexeixt1 = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + regno + " and kycpartid=2"));
                        if (Checkexeixt1 > 0)
                        {
                            int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(), docuniqueno='" + pan_no.ToUpper() + "', statusid=2, statusname='Updated' where regno=" + regno + " and kycpartid=2");
                            if (intResult > 0)
                            {
                                dynamic ROW = new ExpandoObject();
                                ROW.status = 200;
                                ROW.message = "Upload status: File uploaded ! ";
                                output.Add(ROW);
                                context.Response.Write(JsonConvert.SerializeObject(output));

                            }
                        }
                        else
                        {
                            int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid, regno, uploaddate, statusid, statusname, docuniqueno) values (2, " + Convert.ToString(regno) + ", getdate(), 2, 'Updated', '" + pan_no.ToUpper() + "')");
                            if (intResult > 0)
                            {
                                dynamic ROW = new ExpandoObject();
                                ROW.status = 200;
                                ROW.message = "Upload status: File uploaded ! ";
                                output.Add(ROW);
                                context.Response.Write(JsonConvert.SerializeObject(output));

                            }
                        }
                        int intResult1 = objdut.ExecuteSql("update member_master set mempan='" + pan_no + "' where regno=" + regno + "");
                    }
                }
                // dynamic ROW = new ExpandoObject();
                string path = "";
                if (pan_image != "" && pan_imagename != "")
                {
                    try
                    {
                        MemoryStream ms = new MemoryStream();
                        byte[] imageBytes = Convert.FromBase64String(pan_image);
                        ms.Read(imageBytes, 0, imageBytes.Length);
                        ms.Seek(0, SeekOrigin.Begin);
                        path = "DocumentImages/PAN/Pan Card" + regno.ToString() + GetExtension(pan_imagename);
                        string filePath = context.Server.MapPath("~/" + path);
                        File.WriteAllBytes(filePath, imageBytes);
                        objdut.ExecuteSql("Update member_kyc set uploaddate=getdate(), docImage='~/" + path + "' where kycpartid=2 and regno=" + regno + "");
                    }
                    catch (Exception ex)
                    {
                            objdut.ExecuteSql("update API_Response set API_Response='" + ex.ToString() + "' where id=" + id + "");
                    }
                }
                //int intResult2 = objdut.ExecuteSql("update member_kyc set docimage='" + pan_image + "' where regno=" + regno + " and kycpartid=2");
            }
            else
            {
                int results = objdut.ExecuteSql("update member_master set mempan='' where regno='" + regno + "'");
                int rss = objdut.ExecuteSql("update member_kyc set docuniqueno='A/F', docimage='../img/noimage.jpg' where regno='" + regno + "' and kycpartid=2");
                int Checkexeixt = Convert.ToInt32(objdut.GetScalar("Select Count(*) from member_kyc where regno=" + regno + " and kycpartid=2"));
                if (Checkexeixt > 0)
                {
                    int intResult = objdut.ExecuteSql("update member_kyc set uploaddate=getdate(), docuniqueno='A/F', statusid=7, statusname='Updated' where regno=" + regno + " and kycpartid=2");

                    if (intResult > 0)
                    {
                        dynamic ROW = new ExpandoObject();
                        ROW.status = 200;
                        ROW.message = "Upload status: File uploaded ! ";
                        output.Add(ROW);
                        context.Response.Write(JsonConvert.SerializeObject(output));
                    }
                }
                else
                {
                    int intResult = objdut.ExecuteSql("insert into member_kyc(kycpartid,regno,uploaddate,statusid,statusname,docuniqueno) values (2," + regno + ", getdate(), 7, 'Updated', 'A/F')");

                    if (intResult > 0)
                    {
                        dynamic ROW = new ExpandoObject();
                        ROW.status = 200;
                        ROW.message = "Upload status: File uploaded ! ";
                        output.Add(ROW);
                        context.Response.Write(JsonConvert.SerializeObject(output));
                    }
                }
            }








        }
        catch (Exception ex)
        {
            objdut.ExecuteSql("update API_Response set API_Response='" + ex.ToString() + "' where id=" + id + "");
            dynamic ROW = new ExpandoObject();
            ROW.status = 203;
            ROW.message = ex.Message.ToString();
            output.Add(ROW);
            context.Response.Write(JsonConvert.SerializeObject(output));
            return;

        }
    }
    private string GetExtension(string attachment_name)
    {
        var index_point = attachment_name.IndexOf(".") + 1;
        return "." + attachment_name.Substring(index_point);
    }
    public bool IsReusable {
        get {
            return false;
        }
    }
    public static string getclientIP()
    {
        var HostIP = HttpContext.Current != null ? HttpContext.Current.Request.UserHostAddress : "";
        return HostIP;
    }
}