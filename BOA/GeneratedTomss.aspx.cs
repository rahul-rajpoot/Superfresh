using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Drawing;
using System.Security;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls.WebParts;
using System.Text.RegularExpressions;
using System.Xml;
using System.Configuration;
using System.Net;
using System.Text;
using System.Net.Mail;

public partial class BOA_mss : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            datepicker.Value = IndianTime.GetIndianTime().AddDays(-14).ToString("dd/MM/yyy");


            datepicker1.Value = IndianTime.GetIndianTime().ToString("dd/MM/yyy");
           
        }
    }

   

}