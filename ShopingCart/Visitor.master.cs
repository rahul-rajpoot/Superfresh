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
using System.ServiceModel;
using System.Web.Services;
using SmartSoft.QueryStringEncryption;



public partial class Visitor : System.Web.UI.MasterPage
{
    DataUtility objDUT = new DataUtility();
    string Webroot = ConfigurationManager.AppSettings["webRoot"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            bindheader();
            bindtxt();
        }
    }


    public void bindheader()
    {
        StringBuilder stt = new StringBuilder();
        string Totalcartitems = "";
        string TotalcartitemsPrice = "";
        if (Session["CartDetails"] != null)
        {
            Totalcartitems = ((CartDetails)Session["CartDetails"]).TotalItem.ToString();
            TotalcartitemsPrice = string.Format("{0:f}", ((CartDetails)Session["CartDetails"]).PayableAmt);
        }
        else
        {
            Totalcartitems = "0";
            TotalcartitemsPrice = "0.00";
        }

        stt.Append(@"<div id='cart_open'><a href='#cartdetailspopup' class='heading dropdown-toggle' data-toggle='modal' onClick='Cart_anchortag_Click();'><span class='cart-icon pull-left flip'></span><span id='cart-total'><label id='lblName'>" + Totalcartitems + "</label> item(s)</span></a></div>");
        //stt.Append(@"<a href='#cartdetailspopup' class='heading dropdown-toggle' data-toggle='modal' onClick='Cart_anchortag_Click();'><span class='cart-icon pull-left flip'></span><span id='cart-total'><label id='lblName'>" + Totalcartitems + "</label> item(s) - <i class='fa fa-inr'></i><label id='lblPrice'>" + TotalcartitemsPrice + "</label> </span></a>");
        //Cart_Link.Text = stt.ToString();
    }

    public void bindtxt()
    {
        StringBuilder stt = new StringBuilder();
        if (Session["Mloginid"] != null)
        {
            string logid = Session["Mloginid"].ToString();
            string Custname = objDUT.GetScalar("select isnull(title,'')+''+isnull(fname,'')+''+isnull(lname,'') from member_master where loginid='" + Session["Mloginid"] + "'").ToString();
            stt.Append(@"<li><a href='../BOM/Login1.aspx?Data=" + logid + "'><i class='fa fa-user'></i>Welcome, " + Custname + " (" + logid + ")</a></li><li><a href='Logout.aspx'><i class='fa fa-sign-in'></i>Logout</a></li>");
        }
        else
        {
            stt.Append(@"<li><a href='http://Hicofi.alpsoftech.com/joinmember.aspx'><i class='fa fa-user'></i>Register</a></li><li><a href='http://Hicofi.alpsoftech.com/BOM/Login.aspx'><i class='fa fa-sign-in'></i>Login</a></li>");
        }
        //headertext.Text = stt.ToString();
    }
    public int Giftlenght()
    {
        int value = 0;
        try
        {
            value = Convert.ToInt32(objDUT.GetScalar("select case when count(*)>3 then 3 else count(*) end  from giftbox_master GM"));
        }
        catch
        {
            value = 0;
        }
        return value;
    }
}
