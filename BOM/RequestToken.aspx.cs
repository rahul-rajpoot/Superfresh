using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class BOM_RequestToken : System.Web.UI.Page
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
                decimal Current_bal = CurrentBalance.getBalance(Convert.ToInt64(Session["maxReg"]), 1);
                txt_currentbal.Value = string.Format("{0:f}", Convert.ToDouble((Current_bal) * Convert.ToDecimal(Session["CurrencyRate"])));
                txt_currentbal.Disabled = true;
                if (Current_bal <= 0)
                {
                    //btSubmit.Visible = false;

                }
                Double minW = Convert.ToDouble(objDUT.GetScalar("select limits from settings where caption='minWithdraw'").ToString());
                lblMinW.Text = String.Format("{0:f}", minW);

                txtBtcWallet.Text = objDUT.GetScalar("select tokenWallet from member_master where regNo='" + Session["MaxReg"].ToString() + "'").ToString();


                int ICount = Convert.ToInt32(objDUT.GetScalar("Select Count(*) from Member_Account where transtype='withdraw' and trStatus=0 and walletType=1 and regno=" + Session["MaxReg"].ToString() + "  "));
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
    public string GetIpValue()
    {
        string ipAdd = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
        if (string.IsNullOrEmpty(ipAdd))
        {
            ipAdd = Request.ServerVariables["REMOTE_ADDR"];
        }
        return ipAdd;
    }
    protected void btSubmit_ServerClick(object sender, EventArgs e)
    {
        try
        {

            int QICount = Convert.ToInt32(objDUT.GetScalar("Select Count(*) from Member_Account where transtype='withdraw' and trStatus=0 and walletType=1 and regno=" + Session["MaxReg"].ToString() + "  "));
            if (QICount > 0)
            {
                errorT.InnerText = "Your withdraw request is already pending !";
                errorT.Attributes.Add("class", "alert alert-error");
                btSubmit.Enabled = false;
                return;
            }

            if (txt_amount.Value == "")
            {
                errorT.InnerText = "Enter correct amount!";
                errorT.Attributes.Add("class", "alert alert-error");
                return;
            }

            if (txtBtcWallet.Text.Trim() == "")
            {
                errorT.InnerText = "Please update your Token Wallet address first";
                errorT.Attributes.Add("class", "alert alert-error");
                return;
            }

            Double d = 0;
            if (!Double.TryParse(txt_amount.Value, out d))
            {
                errorT.InnerText = "Enter correct amount!";
                errorT.Attributes.Add("class", "alert alert-error");
                return;
            }
            string p = objDUT.GetScalar("select epassword from member_login where regno='" + Session["MaxReg"].ToString() + "'").ToString();
            if (p != txtPass.Text.Trim())
            {
                errorT.Attributes.Add("class", "alert alert-warning");
                errorT.InnerText = "Enter Valid Security Pin";
                return;
            }

            Double minW = Convert.ToDouble(objDUT.GetScalar("select limits from settings where caption='minWithdraw'").ToString());
            if (Double.Parse(txt_amount.Value) < minW)
            {
                errorT.Attributes.Add("class", "alert alert-warning");
                errorT.InnerText = "Request amount must be at least minimum amount";
                return;
            }



            Getdata_member objGetMem = new Getdata_member();
            List<PayoutReq_parma> productList1 = new List<PayoutReq_parma>();

            decimal Current_bal = CurrentBalance.getBalance(Convert.ToInt64(Session["maxReg"]), 1);
            txt_currentbal.Value = string.Format("{0:f}", Convert.ToDouble((Current_bal) * Convert.ToDecimal(Session["CurrencyRate"])));
            txt_currentbal.Disabled = true;
            if (Current_bal > 0)
            {
                PayoutReq_parma payoutparam = new PayoutReq_parma();
                payoutparam.accountNumber = txtaccountno.Value.Trim();
                payoutparam.accountName = txtnoacc.Value.Trim();
                payoutparam.BankName = txtbankname.Value.Trim();
                payoutparam.mRegNo = Session["MaxReg"].ToString();
                payoutparam.Amount = txt_amount.Value;
                payoutparam.accountType = "1";
                payoutparam.branch = GetIpValue();

                productList1.Add(payoutparam);
                int iResult = objGetMem.SaveRequestPayout(payoutparam);
                if (iResult == 1)
                {
                    errorT.InnerText = "Success! Your withdrawal will be processed on cut-off date.";
                    errorT.Attributes.Add("class", "alert alert-success");
                    btSubmit.Enabled = false;
                    Current_bal = CurrentBalance.getBalance(Convert.ToInt64(Session["maxReg"]), 1);
                    txt_currentbal.Value = string.Format("{0:f}", Convert.ToDouble((Current_bal) * Convert.ToDecimal(Session["CurrencyRate"])));
                }
                else if (iResult == 2)
                {
                    errorT.InnerText = "Failed, Your acount has been deactivate or Invalid Userid.";
                    errorT.Attributes.Add("class", "alert alert-error");
                    btSubmit.Enabled = false;
                }
                else if (iResult == 3)
                {
                    errorT.InnerText = "Failed, Your account balance is 0.";
                    errorT.Attributes.Add("class", "alert alert-error");
                    btSubmit.Enabled = false;
                }
                else if (iResult == 4)
                {
                    errorT.InnerText = "Failed, Your amount is invalid. Enter correct amount.";
                    errorT.Attributes.Add("class", "alert alert-error");
                    btSubmit.Enabled = false;
                }
                else if (iResult == 5)
                {
                    errorT.InnerText = "Failed, Your Request balance is more than available balance. !!";
                    errorT.Attributes.Add("class", "alert alert-error");

                }
                else if (iResult == 6)
                {
                    errorT.InnerText = "Failed, Incomplete your bank details. Please fill the  properly bank details.";
                    errorT.Attributes.Add("class", "alert alert-error");
                    btSubmit.Enabled = false;
                }
            }
            else
            {
                errorT.InnerText = "You don't have sufficient balance to make withdrawal.";
                errorT.Attributes.Add("class", "alert alert-error");
                return;
            }

        }
        catch (Exception ex)
        {
            errorT.InnerText = "Failed, " + ex.Message;
            errorT.Attributes.Add("class", "alert alert-error");
            btSubmit.Enabled = false;
        }

    }
}