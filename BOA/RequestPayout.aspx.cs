using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
public partial class BOM_newRequestPayout : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["maxReg"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        try
        {
            if (!Page.IsPostBack)
            {
                decimal Current_bal = CurrentBalance.getBalance(Convert.ToInt64(Session["maxReg"]),0);
                txt_currentbal.Value = string.Format("{0:f}", Convert.ToDouble((Current_bal) * Convert.ToDecimal(Session["CurrencyRate"])));
                txt_currentbal.Disabled = true;
                if (Current_bal <= 0)
                {
                    //btSubmit.Visible = false;

                }

                SqlParameter[] param = new SqlParameter[2];
                param[0] = new SqlParameter("@regno", SqlDbType.BigInt);
                param[0].Value = Convert.ToInt64(Session["maxReg"]);
                param[1] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
                param[1].Value = "View";

                SqlDataReader sdr = objDUT.GetDataReaderSP(param, "Sp_BankDetails");
                while (sdr.Read())
                {
                    txtaccountno.Value = sdr["accountno"].ToString();
                    txtbankname.Value = sdr["Bankname"].ToString();
                    txtnoacc.Value = sdr["accountholdername"].ToString();
                    txtbtcAddress.Text = sdr["BTC_Address"].ToString();
                }
                sdr.Dispose();

                int ICount = Convert.ToInt32(objDUT.GetScalar("Select Count(*) from Member_Account where transtype='withdraw' and trStatus=0 and regno=" + Session["MaxReg"].ToString() + "  "));
                if (ICount > 0)
                {
                    errorT.InnerText = "Your withdraw request is already pending !";
                    errorT.Attributes.Add("class", "alert alert-error");
                    btSubmit.Enabled = false;
                }
            }
        }
        catch (Exception Excep)
        {
            // Response.Redirect("500.aspx");
        }
    }
    protected void btSubmit_ServerClick(object sender, EventArgs e)
    {
        int QICount = Convert.ToInt32(objDUT.GetScalar("Select Count(*) from Member_Account where transtype='withdraw' and trStatus=0 and regno=" + Session["MaxReg"].ToString() + "  "));
        if (QICount > 0)
        {
            errorT.InnerText = "Your withdraw request is already pending !";
            errorT.Attributes.Add("class", "alert alert-error");
            btSubmit.Enabled = false;
            return;
        }

        Getdata_member objGetMem = new Getdata_member();
        List<PayoutReq_parma> productList1 = new List<PayoutReq_parma>();

        decimal Current_bal = CurrentBalance.getBalance(Convert.ToInt64(Session["maxReg"]),0);
        txt_currentbal.Value = string.Format("{0:f}", Convert.ToDouble((Current_bal) * Convert.ToDecimal(Session["CurrencyRate"])));
        txt_currentbal.Disabled = true;
        if (Current_bal > 0)
        {
            PayoutReq_parma payoutparam = new PayoutReq_parma();
            payoutparam.accountNumber = txtaccountno.Value.Trim();
            payoutparam.accountName = txtnoacc.Value.Trim();
            payoutparam.BankName = txtbankname.Value.Trim();
            payoutparam.mRegNo = Session["maxReg"].ToString();
            payoutparam.Amount = txt_amount.Value;
            productList1.Add(payoutparam);
            int iResult = objGetMem.SaveRequestPayout(payoutparam);
            if (iResult == 1)
            {
                errorT.InnerText = "Success ,Withdraw request";
                errorT.Attributes.Add("class", "alert alert-success");
                btSubmit.Enabled = false;
            }
            else if (iResult == 2)
            {
                errorT.InnerText = "Failed ,Your acount has been deactivate or Invalid Userid.";
                errorT.Attributes.Add("class", "alert alert-error");
                btSubmit.Enabled = false;
            }
            else if (iResult == 3)
            {
                errorT.InnerText = "Failed ,Your account balance is 0.";
                errorT.Attributes.Add("class", "alert alert-error");
                btSubmit.Enabled = false;
            }
            else if (iResult == 4)
            {
                errorT.InnerText = "Failed ,Your amount is invalid.Change.";
                errorT.Attributes.Add("class", "alert alert-error");
                btSubmit.Enabled = false;
            }
            else if (iResult == 5)
            {
                errorT.InnerText = "Failed ,Your Request balance is more than available balance. !!";
                errorT.Attributes.Add("class", "alert alert-error");

            }
            else if (iResult == 6)
            {
                errorT.InnerText = "Failed ,Incomplete your bank details. Please fill the  properly bank details.";
                errorT.Attributes.Add("class", "alert alert-error");
                btSubmit.Enabled = false;
            }
        }

    }
}