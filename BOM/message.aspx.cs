using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net.Mail;
using System.IO;
using System.Net;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_newmessage : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataTable dt;
    CompanySettings comSettings;
    decimal totalMRP = 0, totalDPrice = 0, totalBVprice = 0, total1 = 0, tatal2 = 0;
    double totalamount = 0;
    int MPOID = 0, totalQ = 0;
    string refrencenumber, bankname;
    string orderno = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        comSettings = Session["CompanySettings"] as CompanySettings;
        //try
        //{

        if (Request.QueryString.Count > 0)
        {
            MPOID = Convert.ToInt32(Request.QueryString[0].ToString());
        }
        Session.Remove("Data");
        Session.Remove("Combodata");
        //Convert.ToInt32(Request.QueryString[0].ToString());
        Session.Remove("Mode");
        Session.Remove("status");
        Session.Remove("Error");
        Session.Remove("PG_type");
        Session.Remove("bank_ref_num");
        Session.Remove("payumoneyid");
        Session.Remove("key");
        Session.Remove("txnid");
        Session.Remove("amount");
        Session.Remove("productinfo");
        Session.Remove("firstname");
        Session.Remove("email");
        Session.Remove("hash");
        Session.Remove("mpoid");

        if (MPOID == 0)
        {
            MPOID = Convert.ToInt32(objDUT.GetScalar("select top 1 mpoid from product_order where regno=" + Session["MaxReg"].ToString() + " order by mpoid desc"));
            orderno = objDUT.GetScalar("select top 1 isnull(orderno,0) from product_order where regno=" + Session["MaxReg"].ToString() + " order by mpoid desc").ToString();
        }
        else
        {
            orderno = Convert.ToString(objDUT.GetScalar("select top 1 isnull(orderno,0) from product_order where mpoid=" + MPOID + " order by mpoid desc"));
        }

        Label2.Text = "Order No. is " + orderno.ToString();
        dt = objDUT.GetDataTable("Select (isnull(title,'')+' '+Fname+' '+ isnull(lname,'')) as name ,emailid,totalamount,shipcharge,totalbv,p.paymentmode, P.mpoid, Discount from member_master M, product_order P where  M.regno=P.regno  and P.mpoid='" + MPOID + "'");
        if (dt.Rows.Count > 0)
        {
            Label1.Text = "Dear  " + dt.Rows[0]["name"].ToString();
            ViewState["totalBalance"] = dt.Rows[0]["totalamount"].ToString();
            ViewState["Discount"] = dt.Rows[0]["Discount"].ToString();
            ViewState["shipCharge"] = dt.Rows[0]["shipcharge"].ToString();
            ViewState["totalBV"] = dt.Rows[0]["totalbv"].ToString();
            //if (dt.Rows[0]["paymentmode"].ToString() == "CREDITCARD")
            //{
            //    p1.Visible = true;
            //}
        }
        string query = @"select imgurl=(select imgurl from productimage_master where pid=pt.productid and defaultimg=1), categoryname=(select categoryname from category where categoryid=pt.categoryid), pname=(select pname from product_master where pid=pt.productid), pt.dp, pt.quantity, bv=(pt.bv*pt.quantity), pt.totalamount from product_order_details pt where mpoid=" + MPOID;
        //ancs.HRef = "PrintProductInvoice.aspx?id=" + MPOID + "&n=O";
        DataTable table = objDUT.GetDataTable(query);
        if (table.Rows.Count > 0)
        {
            Cart_Rep.DataSource = table;
            Cart_Rep.DataBind();
            showtable();
            sendEmail(MPOID.ToString(), table);
        }

    }
    private void showtable()
    {
        lblTotal.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()));
        lblDiscount.Text = string.Format("{0:f}", Convert.ToDecimal(ViewState["Discount"]));
        lblsubtotal.Text = string.Format("{0:f}", (Convert.ToDouble(lblTotal.Text)- Convert.ToDouble(lblDiscount.Text)));
        lvlship.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["shipCharge"].ToString()));
        lbl_Grandtotal.Text = string.Format("{0:f}", Convert.ToDouble(lblsubtotal.Text) + Convert.ToDouble(ViewState["shipCharge"].ToString()));
        Label5.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBV"].ToString()));
    }
    private void sendEmail(string mpoid, DataTable dtt)
    {
        try
        {
            DataTable dtt1 = objDUT.GetDataTable("select po.orderno,m.fname+' '+isnull(m.lname,'') as name,po.semail,po.orderdate,po.totalamount,cast(po.totaldp + po.discount as decimal(10,2)) as totaldp,cast(po.discount as decimal (10,2))as discount,cast(po.shipcharge as decimal(10,2)) as shipcharge,* from product_order po,member_master m where po.regno=m.regno and po.mpoid=" + mpoid + "");

            StringBuilder sb = new StringBuilder();
            // string currency = ViewState["currency"].ToString();
            string Enloginid = dtt1.Rows[0]["sEmail"].ToString();
            sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; font-size:0.7em;' width='100%'>");
            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append(" <img src=" + comSettings.Company_Logo + " alt='" + comSettings.CompanyName + "' width='300' height='100' /></td>");
            sb.Append("</tr>");
            sb.Append("<tr style = 'background-color:#016887;height:25px; width:90%'");
            sb.Append("<td style = 'color:white; width: 30%; padding-left :15px;'> Dear " + dtt1.Rows[0]["name"] + ",");
            sb.Append("</td>");
            sb.Append("<td style = 'color:white; width: 20%; border :none;' align = 'Right'>Order Number &nbsp;");
            sb.Append("</td>");
            sb.Append("<td style = 'color:white; width: 8%; border :none;' align = 'left'>" + dtt1.Rows[0]["orderno"] + "");
            sb.Append("</td>");
            sb.Append("<td colspan = '2' style = 'color:white; width: 42%; border :none;' align = 'Right'>Placed on " + dtt1.Rows[0]["orderdate"] + "");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED;'>Now you have request new order please wait for confirm by Admin. Order confirmation is subject to payment realisation.");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:25px; padding-left : 15px; color : #016887; background-color:#F0EDED'><b>Order Details</b>");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr style ='background-color:#F0EDED;'>");
            sb.Append("<td colspan = '5' style = 'height:20px; width :80%; padding-left:15px;'>" + ConvertDataTableToHTMLString(dtt, "2", true, "1") + "");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color:#F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan = '3' align = 'Left' style = 'height:20px; padding-left : 15px; color : #016887; background-color:#F0EDED'> <B> Shipping Details </B>");
            sb.Append("</td>");
            sb.Append("<td colspan = '2' align = 'Right' style = 'height:20px; padding-right : 65px; color : #016887; background-color:#F0EDED'><B> Payment Summary </B>");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan = '3' align = 'Left' style = 'height:20px; padding-left : 15px; color : #016887; background-color:#F0EDED'>");
            sb.Append("</td>");
            sb.Append("<td colspan = '2' align = 'Right' style = 'height:20px; padding-right : 35px; color : #016887; background-color:#F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");
            DataTable dtaddress = objDUT.GetDataTable("select saddress,scity,sstate,sphone from product_order where mpoid = " + mpoid + "");
            sb.Append("<tr>");
            sb.Append("<td colspan = '2' style = 'height:20px; background-color:#F0EDED; color:#016887;'>");
            sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; color:#016887; font-size:0.7em;'>");
            sb.Append("<tr>");
            sb.Append("<td style = 'padding-left : 15px'>" + dtt1.Rows[0]["sName"] + "  ");
            sb.Append("</td> </tr>");
            sb.Append("<tr>");
            sb.Append("<td style = 'padding-left : 15px'>  " + dtaddress.Rows[0]["saddress"] + "   ");
            sb.Append("</td> </tr>");
            sb.Append("<tr>");
            sb.Append("<td style = 'padding-left : 15px'>  " + dtaddress.Rows[0]["scity"] + "   ");
            sb.Append("</td> </tr>");
            sb.Append("<tr>");
            sb.Append("<td style = 'padding-left : 15px'>  " + dtaddress.Rows[0]["sstate"] + "   ");
            sb.Append("</td> </tr>");
            sb.Append("<tr>");
            sb.Append("<td style = 'padding-left : 15px'>  " + dtaddress.Rows[0]["sphone"] + "   ");
            sb.Append("</td> </tr>");
            sb.Append("</table>");
            sb.Append("</td>");
            sb.Append("<td colspan = '3' style = 'height:20px; background-color:#F0EDED; color:#016887;'>");
            sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; color: #016887; font-size:0.7em; width:100%'>");
            sb.Append("<tr>");
            sb.Append("<td style = 'width:50%' align = 'Right'>Total Amount");
            sb.Append("</td>");
            sb.Append("<td style = 'width:5%' align = 'Center'>:");
            sb.Append("</td>");
            sb.Append("<td align = 'Right' style = 'padding-right:15px; width:45%;'>" + string.Format("{0:f}", dtt1.Rows[0]["totalamount"]) + "  ");
            sb.Append("</td>");
            sb.Append("</tr>");
            
            sb.Append("<td style = 'width:50%' align = 'Right'>Discount");
            sb.Append("</td>");
            sb.Append("<td style = 'width:5%' align = 'Center'>:");
            sb.Append("</td>");
            sb.Append("<td align = 'Right' style = 'padding-right:15px; width:45%;'> " + dtt1.Rows[0]["discount"] + "  ");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td style = 'width:50%' align = 'Right'>Shipping Charge");
            sb.Append("</td>");
            sb.Append("<td style = 'width:5%' align = 'Center'>:");
            sb.Append("</td>");
            sb.Append("<td align = 'Right' style = 'padding-right:15px; width:45%;'>" + dtt1.Rows[0]["shipcharge"] + " ");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");

            sb.Append("<tr>");
            sb.Append("<td style = 'width:50%' align = 'Right'>Net Payable Amount");
            sb.Append("</td>");
            sb.Append("<td style = 'width:5%' align = 'Center'>:");
            sb.Append("</td>");
            sb.Append("<td align = 'Right' style = 'padding-right:15px; width:45%;'>" + string.Format("{0:f}", (Convert.ToDouble(dtt1.Rows[0]["totalamount"])-Convert.ToDouble(dtt1.Rows[0]["discount"]))) + " ");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("</table>");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr style = 'background-color:#F0EDED;height:30px; height : 30px; width:90%'>");
            sb.Append("<td colspan = '5'>");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; color : #016887; padding-left:15px; background-color : #F0EDED'>");
            sb.Append("In case you have question or need further assitance, call us on " + comSettings.Company_Phone + ". We would be glad to help you");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr style = 'background-color:#F0EDED;height:30px; height : 30px; width:90%'>");
            sb.Append("<td colspan = '5'>");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr style = 'background-color:#F0EDED ;height:30px; width:90%'>");
            sb.Append("<td colspan = '5' style = 'color: #016887; width: 30%; padding-left :15px;'>Note: Post shipment, the delivery of your item(s) will take anywhere between 4 to 7 days after confirm by admin depending on the location being served. ");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr style = 'background-color:#F0EDED ;height:30px; width:90%'>");
            sb.Append("<td colspan = '5' style = 'color: #016887; width: 30%; padding-left :15px;'>");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr style = 'background-color:#016887;height:30px; width:90%'>");
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>Sincerly");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("<tr style = 'background-color:#016887;height:30px;width:90%'>");
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>Team '" + comSettings.CompanyName + "'");
            sb.Append("</td>");
            sb.Append("</tr>");
            sb.Append("</table>");
            if (Enloginid != string.Empty)
            {
                string sendingimailid = comSettings.Sender_Email;
                string sendingimailpass = comSettings.Sender_Email_Password;
                string sendingimailserver = comSettings.Sender_Email_SMTP;
                MailMessage Email = new MailMessage(sendingimailid, Enloginid);
                Email.IsBodyHtml = true;
                Email.Subject = "Product Order from "+ comSettings.CompanyName;
                Email.Body = sb.ToString();
                System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(sendingimailid, sendingimailpass);
                System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(sendingimailserver);
                mailClient.UseDefaultCredentials = false;
                mailClient.Credentials = mailAuthentication;
                mailClient.EnableSsl = true;
                mailClient.Port = 587;
                mailClient.Send(Email);
            }
        }
        catch (Exception ex)
        {
            Response.Write(ex.Message);
        }
    }
    public string ConvertDataTableToHTMLString(DataTable dt, string fontsize, bool headers, string border)
    {
        StringBuilder sb = new StringBuilder();
        sb.Append("<table align = 'center' width = '100%' style='font-family:Verdana; font-size:0.7em;' St border='" + border + "'b>");
        if (headers)
        {
            sb.Append("<tr>");
            foreach (DataColumn dc in dt.Columns)
            {
                string column = "";
                //if (dc.ColumnName == "imgurl")
                //{
                //    column = "Image";
                //    sb.Append("<td style = 'background-color:white; padding-left:5px; width:45%;'>" + column + "</td>");
                //}
                //if (dc.ColumnName == "categoryname")
                //{
                //    column = "Category";
                //    sb.Append("<td style = 'background-color:white; padding-left:5px; width:45%;'>" + column + "</td>");
                //}
                if (dc.ColumnName == "pname")
                {
                    column = "Product";
                    sb.Append("<td align = 'Left' style = 'background-color:white; width:30%;'>" + column + "</td>");
                }
                if (dc.ColumnName == "dp")
                {
                    column = "DP";
                    sb.Append("<td align = 'Right' style = 'background-color:white; width:20%;'>" + column + "</td>");
                }
                if (dc.ColumnName == "quantity")
                {
                    column = "Qty";
                    sb.Append("<td align = 'Right' style = 'Padding-right:5px; width:10%; background-color:white;'>" + column + "</td>");
                }
                if (dc.ColumnName == "bv")
                {
                    column = "PV";
                    sb.Append("<td align = 'Right' style = 'Padding-right:5px; width:20%; background-color:white'>" + column + "</td>");
                }
                if (dc.ColumnName == "totalamount")
                {
                    column = "Total Amount";
                    sb.Append("<td align = 'Right' style = 'Padding-right:5px; width:20%; background-color:white'>" + column + "</td>");
                }
            }
            sb.Append("</tr>");
        }
        foreach (DataRow dr in dt.Rows)
        {
            sb.Append("<tr>");
            foreach (DataColumn dc in dt.Columns)
            {
                //if (dc.ColumnName == "imgurl")
                //{
                //    sb.Append("<td align = 'left'  style='padding-left:5px;  background-color : white'><img src='"+ comSettings.Company_Website + "'" + dr[dc].ToString().Remove(0,3) + "'/></td>");
                //}
                //if (dc.ColumnName == "categoryname")
                //{
                //    sb.Append("<td align = 'left'  style='width:45%; padding-left:5px;  background-color : white'>" + dr[dc].ToString() + "</td>");
                //}
                //else 
                if (dc.ColumnName == "pname")
                {
                    sb.Append("<td align = 'left'  style='width:30%; padding-left:5px;  background-color : white'>" + dr[dc].ToString() + "</td>");
                }
                if (dc.ColumnName == "dp")
                {
                    sb.Append("<td align = 'Right'  style='width:20%; padding-left:5px;  background-color : white'>" + string.Format("{0:f}", dr[dc]) + "</td>");
                }
                if (dc.ColumnName == "quantity")
                {
                    sb.Append("<td align = 'Right'  style='width:10%; padding-left:5px;  background-color : white'>" + dr[dc].ToString() + "</td>");
                }
                
                if (dc.ColumnName == "bv")
                {
                    sb.Append("<td align = 'Right'  style='width:20%; padding-left:5px;  background-color : white'>" + string.Format("{0:f}", dr[dc]) + "</td>");
                }
                if (dc.ColumnName == "totalamount")
                {
                    sb.Append("<td align = 'Right'  style='width:20%; padding-left:5px;  background-color : white'>" + string.Format("{0:f}", dr[dc]) + "</td>");
                }                
            }
            sb.Append("</tr>");
        }
        sb.Append("</table>");
        return sb.ToString();
    }


    protected void Cart_Rep_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Header)
        {
            Label pointCapRow = (Label)e.Item.FindControl("pointCapRow");
            string pointCaption = objDUT.GetScalar("select PointCaption from subscription_master where subid=1").ToString();
            pointCapRow.Text = pointCaption;
        }
    }

}