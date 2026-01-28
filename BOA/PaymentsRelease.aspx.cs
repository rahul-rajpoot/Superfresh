using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml;

public partial class BOA_PaymentsRelease : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    string[] regnoA;
    string[] amountA;
    string regno = "";
    string amount = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            if (Request.QueryString[0] != null || Request.QueryString[0] != "")
            {
                bindbank();
                txtnomember.Text = string.Format("{0:0}", Convert.ToDouble(Session["TotalNo"].ToString()));
                txtnetpayble.Text = string.Format("{0:f}", Convert.ToDouble(Session["TotalN"].ToString()));
                txtamount.Text = string.Format("{0:f}", Convert.ToDouble(Session["TotalA"].ToString()));
                Button1.Enabled = true;

            }
            else
            {
                Response.Redirect("PaymentsRelease.aspx");
            }
        }
    }
    protected string dateformatString(string str)
    {
        string[] str1;
        str1 = str.Split('/', '-');
        return (str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    private string xmlBuild()
    {
        string XMLD = "";
        XmlDocument xmldoc = new XmlDocument();

        XmlElement RootNode = xmldoc.CreateElement("RegNoList");
        xmldoc.AppendChild(RootNode);
        regno = Session["totalregno"].ToString();
        regnoA = regno.Split(',');
        amount = Session["totalamount"].ToString();
        amountA = amount.Split(',');
        if (regno.Length > 0)
        {
            for (int i = 0; i < regnoA.Length; i++)
            {
                if (amountA[i].ToString() != "")
                {
                    if (Convert.ToDouble(amountA[i].ToString()) > 0)
                    {
                        XmlElement SubchildNode = xmldoc.CreateElement("Values");
                        SubchildNode.SetAttribute("Regno", regnoA[i].ToString());
                        SubchildNode.SetAttribute("Amount", amountA[i].ToString());
                        RootNode.AppendChild(SubchildNode);
                    }

                }
            }
        }
        XMLD = xmldoc.OuterXml;
        return XMLD;
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        string XmlData = xmlBuild();
        string procedures = "Sp_SavePayoutPayment";
        SqlParameter[] savePayment = new SqlParameter[10];
        savePayment[0] = new SqlParameter("@Mregno", SqlDbType.VarChar, -1);
        savePayment[0].Value = XmlData;
        savePayment[1] = new SqlParameter("@M_Count", SqlDbType.VarChar, 10);
        savePayment[1].Value = txtnomember.Text.Trim();
        savePayment[2] = new SqlParameter("@Payment_date", SqlDbType.DateTime);
        savePayment[2].Value = dateformatString(txtdate.Text);
        savePayment[3] = new SqlParameter("@PaymentMode", SqlDbType.VarChar, 20);
        savePayment[3].Value = ddlmode.SelectedItem.Text;
        savePayment[4] = new SqlParameter("@TotalAmount", SqlDbType.Money);
        savePayment[4].Value = Convert.ToDouble(txtamount.Text.Trim());
        savePayment[5] = new SqlParameter("@BankName", SqlDbType.VarChar, 20);
        savePayment[5].Value = bankselect.SelectedItem.Text;
        savePayment[6] = new SqlParameter("@Refno", SqlDbType.BigInt);
        savePayment[6].Value = Convert.ToInt64(0);
        savePayment[7] = new SqlParameter("@intResult", SqlDbType.Int, 4);
        savePayment[7].Direction = ParameterDirection.Output;
        savePayment[8] = new SqlParameter("@lottype", SqlDbType.VarChar, 10);
        if (Request.QueryString[0] != null || Request.QueryString[0] != "")
        {
            if (Request.QueryString[0].ToString() == "0")
            {
                savePayment[8].Value = "ALL";
            }
            else
            {
                savePayment[8].Value = "P";
            }
        }
        else
        {
            savePayment[8].Value = "ALL";
        }
        savePayment[9] = new SqlParameter("@mPayId", SqlDbType.BigInt, 8);
        if (Request.QueryString[0] != null || Request.QueryString[0] != "")
        {
            savePayment[9].Value = Convert.ToInt64(Request.QueryString[0]);
        }
        else
        {
            savePayment[9].Value = 0;
        }

        int intResult = objDUT.ExecuteSqlSP(savePayment, procedures);
        if (intResult > 0)
        {
            Button1.Enabled = false;
            successDiv.Visible = true;
            lblSuccessText.Text = "Payment Successfully Of Lot No." + Convert.ToInt32(objDUT.GetScalar("select max(lotno) from paymentlot_master").ToString()) + "";
            Session.Remove("totalregno");
            Session.Remove("totalamount");
        }
    }
    protected void bindbank()
    {
        DataTable dt = objDUT.GetDataTable("select  bank_id,bankname from bank where isactive=1 and com_bank_status=1 order by bankname");
        if (dt.Rows.Count > 0)
        {
            bankselect.DataSource = dt;
            bankselect.DataTextField = "bankname";
            bankselect.DataValueField = "bank_id";
            bankselect.DataBind();
            bankselect.Items.Insert(0, "--Select--");
        }
    }

}