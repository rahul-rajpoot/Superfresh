using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

public partial class SP_Transaction : System.Web.UI.Page
{

   //DataUtility_Service dt_Service = new DataUtility_Service();
    DataUtility objdut = new DataUtility();

    protected void Page_Load(object sender, EventArgs e)
    {

        if (Session["BFID"] == null)
        {
            Response.Redirect("Login.aspx");
        }

        if (!IsPostBack)
        {

            BindData(1);
            bindparty();
          //  BindDropdown("Payment");
            lbltrashead.Text = "New Payment";
            but_new_receive.Visible = false;
            but_new_transaction.Visible = true;
            // tabopenTransaction.Visible = true;
        }
    }


    protected void bindparty()
    {
        if (ddlaccount.SelectedIndex >= 0)
        {
            tabdetails.Visible = false;
            string query = "";
            ddlaccountparty.Items.Clear();
            query = "Select Brname,brid from branch_master where   brActive=1 and brid=" + Session["BFID"] + "  order by brname ";
            if (query != "")
            {
                DataTable DtAccParty = objdut.GetDataTable(query);
                if (DtAccParty.Rows.Count > 0)
                {
                    ddlaccountparty.DataSource = DtAccParty;
                    ddlaccountparty.DataTextField = "Brname";
                    ddlaccountparty.DataValueField = "brid";
                    ddlaccountparty.DataBind();
                }
                  ddlaccountparty.Items.Insert(0, "-- Party Name --");
                  DtAccParty.Dispose();
            }
          
        }
    }

    //______________________________type __________________________________

    private void BindDropdown(string AccountTYpe)
    {
        ddltype.Items.Clear();
        // Account
        string query = "";
        if (AccountTYpe == "Payment")
        {
            query = "select AccountType, ACcountName from Ledger_account where Isactive=1 and AccountType in ('Vendor','Sub') order by Accountname";
            ddltype.Items.Insert(0, new ListItem("--- Type ---", "0"));
            ddltype.Items.Insert(1, new ListItem("Payment", "Payment"));
            //ddltype.Items.Insert(1, new ListItem("Widthdrawal", "Widthdrawal"));
        }
        else
        {
            query = "select AccountType, ACcountName from Ledger_account where Isactive=1 and AccountType in ('PDP-F','PDP-B') order by Accountname";

            ddltype.Items.Insert(0, new ListItem("--- Type ---", "0"));
            //ddltype.Items.Insert(1, new ListItem("LB-Payment", "LB-Payment"));
            ddltype.Items.Insert(1, new ListItem("Payment", "Payment"));
        }
      
    }


    //___________________head_________

    protected void ddltype_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddltype.SelectedIndex > 0)
        {
            string query = "Select Head,HeadType from trans_Account_head where HeadType='ByForm'   and IsActive=1 order by Head ";
            DataTable DThead = objdut.GetDataTable(query);
            if (DThead.Rows.Count > 0)
            {
                ddlhead.DataSource = DThead;
                ddlhead.DataTextField = "Head";
                ddlhead.DataValueField = "Head";
                ddlhead.DataBind();
               // tabdetails.Visible = true;
            }
            ddlhead.Items.Insert(0, "-- Head --");
            DThead.Dispose();
        }
        
    }

    protected void ddlmodeofpayment_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlmodeofpayment.SelectedIndex > 0)
        {
            if (ddlmodeofpayment.SelectedValue != "Cash")
            {
                trbank.Visible = true;
            }
            else
            {
                trbank.Visible = false;
            }
        }
    }

    protected void opentrasaction_Click(object sender, EventArgs e)
    {
        but_new_transaction.Visible = false;
        but_new_receive.Visible = false;
        tabopenTransaction.Visible = true;
        tabTransaction.Visible = false;
    }

    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        but_new_transaction.Visible = false;
        but_new_receive.Visible = false;
        //tabopenTransaction.Visible = true;
        tabdetails.Visible = false;
       // tabTransaction.Visible = true;
        ddlhead.SelectedValue = "-- Head --";
        ddlaccountparty.SelectedValue = "-- Party Name --";
        ddltype.SelectedValue = "0";
        txtamount.Text="";
        txtbankname.Text = "";
        txttransferby.Text = "";
        txtreferno.Text = "";
        txtdate.Text = "";
        txtdesc.Text = "";
        ddlmodeofpayment.SelectedValue = "0";

    
    }
    protected DateTime DateFormat1(string str)
    {
        string[] str1;
        str1 = str.Split('/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        if (ISValidate())
        {
            try
            {
                string spName = "Sp_Account_Transaction";
                SqlParameter[] parram = new SqlParameter[20];


                parram[0] = new SqlParameter("@Account", SqlDbType.VarChar, 50);
                parram[0].Value = ddlaccount.SelectedItem.Text.Trim();

                parram[1] = new SqlParameter("@TransType", SqlDbType.VarChar, 50);
                parram[1].Value = ddlhead.SelectedValue;

                parram[2] = new SqlParameter("@PartyID", SqlDbType.BigInt);
                parram[2].Value = Convert.ToInt64(ddlaccountparty.SelectedValue);

                parram[3] = new SqlParameter("@Amount", SqlDbType.Money);
                parram[3].Value = Convert.ToDouble(txtamount.Text.Trim());

                parram[4] = new SqlParameter("@transDate", SqlDbType.DateTime);
                parram[4].Value =DateFormat1(txtdate.Text);

                parram[5] = new SqlParameter("@PaymentMode", SqlDbType.VarChar, 50);
                parram[5].Value = ddlmodeofpayment.SelectedValue;

                parram[6] = new SqlParameter("@BankName", SqlDbType.VarChar, 100);
                parram[6].Value = txtbankname.Text;

                parram[7] = new SqlParameter("@Refno", SqlDbType.VarChar, 50);
                parram[7].Value = txtreferno.Text;

                parram[8] = new SqlParameter("@Refdate", SqlDbType.DateTime);
                parram[8].Value = DateFormat1(txtdate.Text);

                parram[9] = new SqlParameter("@CardType", SqlDbType.VarChar, 50);
                parram[9].Value = "";

                parram[10] = new SqlParameter("@CardNo", SqlDbType.VarChar, 50);
                parram[10].Value = "";

                parram[11] = new SqlParameter("@CvvNo", SqlDbType.VarChar, 50);
                parram[11].Value = "";
             
                parram[12] = new SqlParameter("@Descriptions", SqlDbType.VarChar, 500);
                parram[12].Value = txtdesc.Text;

                parram[13] = new SqlParameter("@TransBy", SqlDbType.VarChar, 100);
                parram[13].Value = txttransferby.Text.Trim();

                HttpRequest request = base.Request;

                parram[14] = new SqlParameter("@TransIP", SqlDbType.VarChar, 50);
                parram[14].Value = request.UserHostAddress;

                parram[15] = new SqlParameter("@transStatus", SqlDbType.VarChar, 50);
                if (ddlaccount.SelectedValue == "4")
                {
                    parram[15].Value = "pending";

                }
                else
                {
                    parram[15].Value = radioTRstatus.SelectedValue;
                }

                parram[16] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                parram[16].Direction = ParameterDirection.Output;

                parram[17] = new SqlParameter("@Head", SqlDbType.VarChar, 50);
                parram[17].Value = ddltype.SelectedValue;
                parram[18] = new SqlParameter("@ATID", SqlDbType.BigInt);
                parram[18].Value = 0;

                parram[19] = new SqlParameter("@payBYID", SqlDbType.BigInt);
                parram[19].Value = Convert.ToInt64(Session["BFID"]);

                int Result = objdut.ExecuteSqlSP(parram, spName);
                if (Result > 0)
                {
                    btnsubmit.Enabled = false;
                    lblmessage.ForeColor = System.Drawing.Color.Green;
                    lblmessage.Text = "Transaction is successed";
                    Session["Value"] = "2";
                    if (Request.QueryString.Count > 0)
                        Response.Redirect("Transaction.aspx?id=AP");
                    else
                        Response.Redirect("Transaction.aspx");
                }
                if (Result == -2)
                {
                    btnsubmit.Enabled = false;
                    lblmessage.ForeColor = System.Drawing.Color.Green;
                    lblmessage.Text = "Please wait 2 minutes then proceed again";
                }
            }
            catch { }
        }
        else
        {

        }
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {

    }


    protected void ddlaccountparty_SelectedIndexChanged(object sender, EventArgs e)
    {
        string query = "", query2 = "";
        if (ddltype.SelectedIndex > 0)
        {
            if (ddlaccountparty.SelectedIndex > 0)
            {

                //if (ddlaccount.SelectedValue == "3")
                //{
                    query2 = "select  Adds=brAddress,name=Brname+' ('+brcode+')',Cp=ContactPerson,e=emailid,T=TIN,M=mobileNo from branch_master where brid=" + ddlaccountparty.SelectedValue + " ";
                    query = "Select Head, id=Head from trans_Account_head where IsActive=1 and Head='" + ddltype.SelectedValue + "' order by Head";

               // }
                if (query2 != "")
                {

                    DataTable details = objdut.GetDataTable(query2);
                    if (details.Rows.Count > 0)
                    {
                        lblcodeTinGrn.Text = details.Rows[0]["T"].ToString();
                        lblcontactperson.Text = details.Rows[0]["Cp"].ToString();
                        lblmobile.Text = details.Rows[0]["M"].ToString();
                        lblemail.Text = details.Rows[0]["E"].ToString();
                        lblpartyname.Text = details.Rows[0]["name"].ToString();
                        lblpartyaddess.Text = details.Rows[0]["Adds"].ToString();
                    }
                    else
                    {

                    }
                    details.Dispose();
                }
                tabdetails.Visible = true;
            }
            else
            {
                lblmessage.Text = "Please select party!";
                ddlaccountparty.Focus();
                tabdetails.Visible = false;
            }

        }
        else
        {
            lblmessage.Text = "Please select type!";
            lblmessage.ForeColor = System.Drawing.Color.Red;
            ddltype.Focus();
            tabdetails.Visible = false;
        }
    }


    private void BindData(int values)
    {
        string query = "";
        if (values == 1)
            query = "select atd.Amount,head=atd.transtype,atd.Account,atd.ATID,atd.transdate,atd.Paymentmode,atd.descriptions,atd.transStatus,Ledger=atd.Account,PartyName=case   when atd.Account='sub' then 'Com' else br.brname+' ('+br.brcode+')' end from Account_Transaction_Details atd left outer join branch_master br on  atd.AID=br.brid  where atd.isActive=1 and atd.Account in ('MSP') and atd.AID="+Session["BFID"]+"  order by atd.ATID desc";
        else
            query = "select atd.Amount,head=atd.transtype,atd.Account,atd.ATID,atd.transdate,atd.Paymentmode,atd.descriptions,atd.transStatus,Ledger=atd.Account,PartyName=case    when atd.Account='sub' then 'Com' else br.brname+' ('+br.brcode+')' end from Account_Transaction_Details atd   left outer join branch_master br on  atd.AID=br.brid   where atd.isActive=1 and atd.TransStatus='Confirmed' and atd.Account in ('MSP') and atd.AID=" + Session["BFID"] + " order by atd.ATID desc";

        DataTable Dt = objdut.GetDataTable(query);
        if (Dt.Rows.Count > 0)
        {
            StateGrid.DataSource = Dt;
            StateGrid.DataBind();
            Dt.Dispose();
        }
        else
        {
            lblmessage.Text = "No record found";
        }
    }

   
    protected bool ISValidate()
    {
        lblmessage.ForeColor = System.Drawing.Color.Red;
        if (ddlaccount.SelectedIndex == 0)
        {
            lblmessage.Text = "Please select account !";
            ddlaccount.Focus();
            return false;

        }

        if (ddltype.SelectedIndex == 0)
        {
            lblmessage.Text = "Please select type !";
            ddltype.Focus();
            return false;

        }
        if (ddlaccountparty.SelectedIndex == 0)
        {
            lblmessage.Text = "Please select party !";
            ddlaccountparty.Focus();
            return false;

        }
        if (ddlhead.SelectedIndex == 0)
        {
            lblmessage.Text = "Please select head !";
            ddlhead.Focus();
            return false;

        }

        if (ddlmodeofpayment.SelectedIndex > 0)
        {
            if (txtamount.Text == "")
            {
                lblmessage.Text = "Please enter account no. !";
                txtdate.Focus();
                return false;
            }
            if (txtdate.Text == "")
            {
                lblmessage.Text = "Please enter date !";
                txtdate.Focus();
                return false;
            }
            if (ddlmodeofpayment.SelectedValue != "Cash")
            {
                if (txtbankname.Text == "")
                {
                    lblmessage.Text = "Please enter bank name !";
                    txtbankname.Focus();
                    return false;

                }
                if (txtreferno.Text == "")
                {
                    lblmessage.Text = "Please enter reference no. !";
                    txtreferno.Focus();
                    return false;
                }

            }

        }
        else
        {

            lblmessage.Text = "Please select paymentmode !";
            ddlmodeofpayment.Focus();
            return false;

        }
        if (txttransferby.Text == "")
        {
            lblmessage.Text = "Please enter transfer by !";
            txttransferby.Focus();
            return false;
        }
        if (txtdesc.Text == "")
        {
            lblmessage.Text = "Please enter description !";
            txtdesc.Focus();
            return false;
        }

        return true;
    }

    protected void ddlhead_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlaccountparty.SelectedIndex > 0)
        {

            //if (ddlaccount.SelectedValue == "3")
            //{
          string  query2 = "select  Adds=brAddress,name=Brname+' ('+brcode+')',Cp=ContactPerson,e=emailid,T=TIN,M=mobileNo from branch_master where brid=" + ddlaccountparty.SelectedValue + " ";
            
            // }
            if (query2 != "")
            {

                DataTable details = objdut.GetDataTable(query2);
                if (details.Rows.Count > 0)
                {
                    lblcodeTinGrn.Text = details.Rows[0]["T"].ToString();
                    lblcontactperson.Text = details.Rows[0]["Cp"].ToString();
                    lblmobile.Text = details.Rows[0]["M"].ToString();
                    lblemail.Text = details.Rows[0]["E"].ToString();
                    lblpartyname.Text = details.Rows[0]["name"].ToString();
                    lblpartyaddess.Text = details.Rows[0]["Adds"].ToString();
                }
                else
                {

                }
                details.Dispose();
            }
            tabdetails.Visible = true;
        }
        else
        {
            lblmessage.Text = "Please select party!";
            ddlaccountparty.Focus();
            tabdetails.Visible = false;
        }
    }
}