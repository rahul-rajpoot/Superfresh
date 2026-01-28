using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Configuration;

public partial class HO_Transaction : System.Web.UI.Page
{
    DataUtility_Service dt_Service = new DataUtility_Service();
    DataUtility objdut = new DataUtility();
    DataTable Dt = new DataTable();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["CNF"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            ViewState["ATID"] = "0";
            BindDropdown();
           
            if (Request.QueryString.Count > 0)
            {
                BindData(1);
                lbltrashead.Text = "New Payment";
                but_new_receive.Visible = false;
                but_new_transaction.Visible = true;
               // tabopenTransaction.Visible = true;
                //tabTransaction.Visible = false;
            }
            else
            {
                BindData(2);
                lbltrashead.Text = "New Receive";
                but_new_transaction.Visible = false;
                but_new_receive.Visible = true;
            }
            if (Session["Value"] != null)
            {
                
                lblmessage.ForeColor = System.Drawing.Color.Green;
                lblmessage.Text = "Transaction is successed";
                Session.Remove("Value");
              
            }
        }
    }
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]

    public static List<string> getheadlist(string prefixText, int count, string contextKey)
    {
        List<string> head = new List<string>();
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select distinct top 10 head from company_account where head like + '%'  + @SearchText + '%' order by head";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                //cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.mrp order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();

                List<string> type = new List<string>();

                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        type.Add(sdr["head"].ToString());
                    }
                }
                conn.Close();
                return type;
            }
        }

    } 
    private void BindData(int values)
    {
        //query = "select atd.Amount,head=atd.transtype,atd.AID,atd.Account,atd.ATID,atd.partyID,atd.transdate,atd.Paymentmode,atd.descriptions,atd.transStatus,Ledger=atd.Account,Accountname=brAcc.brname+' ('+br.brcode+')' ,PartyName= br.brname+' ('+br.brcode+')'  from Account_Transaction_Details atd   left outer join branch_master br on  atd.PartyId=br.brid,Branch_master brACC  where atd.AID=brAcc.BRID and atd.isActive=1 and " + Session["CNF"] + " in (PartyID,AID) order by atd.ATID desc";
        string query = "";
        //if (values == 1)
        //    query = "select atd.Amount,head=atd.transtype,atd.Account,atd.ATID,atd.transdate,atd.Paymentmode,atd.descriptions,atd.transStatus,Ledger=atd.Account,PartyName=case when atd.Account='Vendor' then v.vname  when atd.Account='sub' then sub.CompanyName else br.brname+' ('+br.brcode+')' end from Account_Transaction_Details atd left outer join vendor_master v on atd.partyId=v.vid left outer join branch_master br on  atd.PartyId=br.brid left outer join subscription_master sub on sub.subid=atd.PartyID where atd.isActive=1 and " + Session["CNF"] + " in (PartyID,AID) order by atd.ATID desc";
        //else
        //    query = "select atd.Amount,head=atd.transtype,atd.Account,atd.ATID,atd.transdate,atd.Paymentmode,atd.descriptions,atd.transStatus,Ledger=atd.Account,PartyName=case when atd.Account='Vendor' then v.vname  when atd.Account='sub' then sub.CompanyName else br.brname+' ('+br.brcode+')' end from Account_Transaction_Details atd left outer join vendor_master v on atd.partyId=v.vid left outer join branch_master br on  atd.PartyId=br.brid left outer join subscription_master sub on sub.subid=atd.PartyID where atd.isActive=1     and " + Session["CNF"] + " in (PartyID,AID) order by atd.ATID desc";
        query = "select atd.Amount,head=atd.transtype,atd.AID,atd.Account,atd.ATID,atd.partyID,atd.transdate,atd.Paymentmode,atd.descriptions,atd.transStatus,Ledger=atd.Account,Accountname=brAcc.brname+' ('+br.brcode+')' ,PartyName= br.brname+' ('+br.brcode+')'  from Account_Transaction_Details atd   left outer join branch_master br on  atd.PartyId=br.brid,Branch_master brACC  where atd.AID=brAcc.BRID and atd.isActive=1 and " + Session["CNF"] + " in (PartyID,AID) order by atd.ATID desc";

        DataTable Dt = objdut.GetDataTable(query);
        if (Dt.Rows.Count > 0)
        {
            StateGrid.DataSource = Dt;
            StateGrid.DataBind();
        }
        else
        {
            lblmessage.Text = "No record found";
        }
    }
    private void BindDropdown()
    {
        // Account
        string query = "";
        query = "select AccountType, ACcountName from Ledger_account where Isactive=1 and Accounttype in ( 'CNF','FRN','STP') order by Accountname";
        DataTable Dtaccount = objdut.GetDataTable(query);
        ddlaccount.DataSource = Dtaccount;
        ddlaccount.DataTextField = "ACcountName";
        ddlaccount.DataValueField = "AccountType";
        ddlaccount.DataBind();
        ddlaccount.Items.Insert(0, "-- Account --");

    }
    protected void ddlaccount_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlaccount.SelectedIndex > 0)
        {
            string query = "";
            ddlaccountparty.Items.Clear();
            if (ddlaccount.SelectedValue == "CNF")
            {
                query = "Select Name=Brname+' ('+brcode+')', id=brid from Branch_master where BrActive=1 and franchisee=3 and BRID=" + Session["CNF"] + " order by Brname";
                radioTRstatus.Enabled = false;
                radioTRstatus.SelectedValue = "Pending";
            }
            else if (ddlaccount.SelectedValue == "FRN")
            {
                query = "Select Name=Brname+' ('+brcode+')', id=brid from Branch_master where BrActive=1 and franchisee=1 and Parentid=" + Session["CNF"] + " order by Brname";
                radioTRstatus.Enabled = true;
            }
            else if (ddlaccount.SelectedValue == "STP")
            {
                query = "Select Name=Brname+' ('+brcode+')', id=brid from Branch_master where BrActive=1 and franchisee=4 and Parentid=" + Session["CNF"] + "  order by Brname";
                radioTRstatus.Enabled = true;
            }
            else if (ddlaccount.SelectedValue == "WH")
            {
                query = "Select Name=Brname+' ('+brcode+')', id=brid from Branch_master where BrActive=1 and franchisee=2 order by Brname";

            }
            else if (ddlaccount.SelectedValue == "Vendor")
            {
                query = "select name=v.vname+(case when v.Createdby>0 then ' (LB-'+br.brcode+')' else '' end),id=v.vid from vendor_master v left outer join branch_master br on br.brid=v.createdby order by v.vname";

            }
            else if (ddlaccount.SelectedValue == "Sub" || ddlaccount.SelectedValue == "ME")
            {
                query = "select id=subID,name=CompanyName from subscription_master where subid=2 order by CompanyName ";

            }
            else
            {

            }
            if (query != "")
            {
                DataTable DtAccParty = objdut.GetDataTable(query);
                if (DtAccParty.Rows.Count > 0)
                {
                    ddlaccountparty.DataSource = DtAccParty;
                    ddlaccountparty.DataTextField = "Name";
                    ddlaccountparty.DataValueField = "ID";
                    ddlaccountparty.DataBind();
                }
            }
            ddlaccountparty.Items.Insert(0, "-- Party Name --");
        }
    }
    protected void ddlaccountparty_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlaccountparty.SelectedIndex > 0)
        {
            bindDetails();

        }
    }
    protected void bindDetails()
    {
        string query = "", query2 = "";
        if (ddltype.SelectedIndex > 0)
        {

            if (ddlaccountparty.SelectedIndex > 0)
            {

                if (ddlaccount.SelectedValue == "CNF" || ddlaccount.SelectedValue == "FRN" || ddlaccount.SelectedValue == "STP")
                {
                    query2 = "select name=Brname+' ('+brcode+')',Adds=brAddress,Brname,Cp=ContactPerson,e=emailid,T=TIN,M=mobileNo from branch_master where brid=" + ddlaccountparty.SelectedValue + " ";
                    query = "Select Head, id=Head from trans_Account_head where IsActive=1 and Head='" + ddltype.SelectedValue + "' order by Head";
                }
                else if (ddlaccount.SelectedValue == "WH")
                {
                    query2 = "select  Adds=brAddress,name=Brname+' ('+brcode+')',Cp=ContactPerson,e=emailid,T=TIN,M=mobileNo from branch_master where brid=" + ddlaccountparty.SelectedValue + " ";
                    query = "Select Head, id=Head from trans_Account_head where IsActive=1 and Head='" + ddltype.SelectedValue + "' order by Head";

                }
                else if (ddlaccount.SelectedValue == "Vendor")
                {
                    query2 = "select Name=Vname,Adds=oAddress,Cp=contactPerson,M=oMobile,T=vTin,E=oEmail from vendor_Master where vid=" + ddlaccountparty.SelectedValue + " ";
                    query = "Select Head, id=Head from trans_Account_head where IsActive=1 and Head='" + ddltype.SelectedValue + "' order by Head";
                }
                else if (ddlaccount.SelectedValue == "Sub")
                {
                    query2 = "select Name=CompanyName,Adds='Grakah Power',T=TIN ,Cp=CompanyPerson,E=EmailID,M=Mobile from subscription_master where subid=" + ddlaccountparty.SelectedValue + " ";
                    query = "Select Head, id=Head from trans_Account_head where IsActive=1 and Head='" + ddltype.SelectedValue + "' order by Head";

                }
                else
                {

                }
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
            ddltype.Focus();
            tabdetails.Visible = false;
        }
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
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
                parram[0].Value = ddlaccount.SelectedValue;

                parram[1] = new SqlParameter("@TransType", SqlDbType.VarChar, 50);
                parram[1].Value = ddlhead.SelectedValue;

                parram[2] = new SqlParameter("@PartyID", SqlDbType.BigInt);
                parram[2].Value = Convert.ToInt64(ddlaccountparty.SelectedValue);

                parram[3] = new SqlParameter("@Amount", SqlDbType.Money);
                parram[3].Value = Convert.ToDouble(txtamount.Text);

                parram[4] = new SqlParameter("@transDate", SqlDbType.DateTime);
                parram[4].Value = dateformat(txtdate.Text);

                parram[5] = new SqlParameter("@PaymentMode", SqlDbType.VarChar, 50);
                parram[5].Value = ddlmodeofpayment.SelectedValue;

                parram[6] = new SqlParameter("@BankName", SqlDbType.VarChar, 100);
                parram[6].Value = txtbankname.Text;

                parram[7] = new SqlParameter("@Refno", SqlDbType.VarChar, 50);
                parram[7].Value = txtreferno.Text;

                parram[8] = new SqlParameter("@Refdate", SqlDbType.DateTime);
                parram[8].Value = dateformat(txtdate.Text);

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

                parram[15] = new SqlParameter("@transStatus", SqlDbType.VarChar,50);
                if (ddlaccount.SelectedValue == "CNF")
                {
                    parram[15].Value = "Pending";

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
                parram[18].Value = Convert.ToInt64(ViewState["ATID"].ToString());
                parram[19] = new SqlParameter("@payBYID", SqlDbType.BigInt);
                parram[19].Value = Convert.ToInt64(ddlaccountparty.SelectedValue);
            
            
                int Result = objdut.ExecuteSqlSP(parram, spName);
                if (Result > 0)
                {
                    
                    btnsubmit.Enabled = false;
                    lblmessage.ForeColor = System.Drawing.Color.Green;
                    lblmessage.Text = "Transaction is successed";
                    Session["Value"] = "2";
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
    protected void ddltype_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddltype.SelectedIndex > 0)
        {
            ddlhead.Items.Clear();
            string query = "Select Head,HeadType from trans_Account_head where HeadProcessType='ByForm' and IsActive=1 order by Head ";
            DataTable DThead = objdut.GetDataTable(query);
            if (DThead.Rows.Count > 0)
            {
                ddlhead.DataSource = DThead;
                ddlhead.DataTextField = "Head";
                ddlhead.DataValueField = "Head";
                ddlhead.DataBind();
            }
            ddlhead.Items.Insert(0, "-- Head --");
            bindDetails();
        }
       
    }
    protected void opentrasaction_Click(object sender, EventArgs e)
    {
       
    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        but_new_transaction.Visible = false;
        but_new_receive.Visible = false;
        tabopenTransaction.Visible = false;
        tabTransaction.Visible = true;
    }
    protected void opentrasaction_Click(object sender, ImageClickEventArgs e)
    {
        but_new_transaction.Visible = false;
        but_new_receive.Visible = true;
        tbtransaction.Visible = false;
        tabopenTransaction.Visible = true;
        tabTransaction.Visible = false;
    }
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Approve")
        {
            ViewState["ATID"] = e.CommandArgument.ToString();
            string query = "select * from Account_Transaction_Details where ATID=" + e.CommandArgument + "";
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                tabdetails.Visible = true;
                tabopenTransaction.Visible = true;
                tabTransaction.Visible = false;
                if (dt.Rows[0]["Account"].ToString() != "Sub")
                {
                    int franchisee = Convert.ToInt32(objdut.GetScalar("select isnull(franchisee,0) from branch_master where brid=" + dt.Rows[0]["AID"].ToString() + "").ToString());
                    if (franchisee == 1)
                    {
                        ddlaccount.SelectedValue = "FRN";
                    }
                    else if (franchisee == 3)
                    {
                        ddlaccount.SelectedValue = "CNF";
                    }
                    else if (franchisee == 4)
                    {
                        ddlaccount.SelectedValue = "STP";
                    }
                }
                else
                {
                    ddlaccount.SelectedValue = "Sub";
                }
                ddlaccount.Enabled = false;

                if (ddlaccount.SelectedIndex > 0)
                {
                    string query4 = "";
                    ddlaccountparty.Items.Clear();
                    if (ddlaccount.SelectedValue == "CNF")
                    {
                        query4 = "Select Name=Brname+' ('+brcode+')', id=brid from Branch_master where BrActive=1 and franchisee=3 order by Brname";
                        radioTRstatus.Enabled = false;
                        

                    }
                    else if (ddlaccount.SelectedValue == "FRN")
                    {
                        query4 = "Select Name=Brname+' ('+brcode+')', id=brid from Branch_master where BrActive=1 and franchisee=1 order by Brname";

                    }
                    else if (ddlaccount.SelectedValue == "STP")
                    {
                        query4 = "Select Name=Brname+' ('+brcode+')', id=brid from Branch_master where BrActive=1 and franchisee=4 order by Brname";

                    }
                    else if (ddlaccount.SelectedValue == "WH")
                    {
                        query4 = "Select Name=Brname+' ('+brcode+')', id=brid from Branch_master where BrActive=1 and franchisee=2 order by Brname";

                    }
                    else if (ddlaccount.SelectedValue == "Vendor")
                    {
                        query4 = "select name=v.vname+(case when v.Createdby>0 then ' (LB-'+br.brcode+')' else '' end),id=v.vid from vendor_master v left outer join branch_master br on br.brid=v.createdby order by v.vname";

                    }
                    else if (ddlaccount.SelectedValue == "Sub" || ddlaccount.SelectedValue == "ME")
                    {
                        query4 = "select id=subID,name=CompanyName from subscription_master where subid<>1 order by CompanyName ";

                    }
                    else
                    {

                    }
                    if (query4 != "")
                    {
                        DataTable DtAccParty = objdut.GetDataTable(query4);
                        if (DtAccParty.Rows.Count > 0)
                        {
                            ddlaccountparty.DataSource = DtAccParty;
                            ddlaccountparty.DataTextField = "Name";
                            ddlaccountparty.DataValueField = "ID";
                            ddlaccountparty.DataBind();
                        }
                    }
                    ddlaccountparty.Items.Insert(0, "-- Party Name --");
                }
                ddlaccountparty.SelectedValue = dt.Rows[0]["AID"].ToString();
                ddlaccountparty.Enabled = false;
            }
            ddltype.SelectedValue = dt.Rows[0]["Transtype"].ToString();
            if (ddltype.SelectedIndex > 0)
            {
                ddlhead.Items.Clear();
                string query22 = "Select Head,HeadType from trans_Account_head where ProcessType='Form' and IsActive=1 order by Head ";
                DataTable DThead = objdut.GetDataTable(query22);
                if (DThead.Rows.Count > 0)
                {
                    ddlhead.DataSource = DThead;
                    ddlhead.DataTextField = "Head";
                    ddlhead.DataValueField = "Head";
                    ddlhead.DataBind();
                }
                ddlhead.Items.Insert(0, "-- Head --");

                string queryer = "", query2 = "";
                if (ddltype.SelectedIndex > 0)
                {

                    if (ddlaccountparty.SelectedIndex > 0)
                    {

                        if (ddlaccount.SelectedValue == "CNF" || ddlaccount.SelectedValue == "FRN" || ddlaccount.SelectedValue == "STP")
                        {
                            query2 = "select name=Brname+' ('+brcode+')',Adds=brAddress,Brname,Cp=ContactPerson,e=emailid,T=TIN,M=mobileNo from branch_master where brid=" + ddlaccountparty.SelectedValue + " ";
                            queryer = "Select Head, id=Head from trans_Account_head where IsActive=1 and Head='" + ddltype.SelectedValue + "' order by Head";
                        }
                        else if (ddlaccount.SelectedValue == "WH")
                        {
                            query2 = "select  Adds=brAddress,name=Brname+' ('+brcode+')',Cp=ContactPerson,e=emailid,T=TIN,M=mobileNo from branch_master where brid=" + ddlaccountparty.SelectedValue + " ";
                            queryer = "Select Head, id=Head from trans_Account_head where IsActive=1 and Head='" + ddltype.SelectedValue + "' order by Head";

                        }
                        else if (ddlaccount.SelectedValue == "Vendor")
                        {
                            query2 = "select Name=Vname,Adds=oAddress,Cp=contactPerson,M=oMobile,T=vTin,E=oEmail from vendor_Master where vid=" + ddlaccountparty.SelectedValue + " ";
                            queryer = "Select Head, id=Head from trans_Account_head where IsActive=1 and Head='" + ddltype.SelectedValue + "' order by Head";
                        }
                        else if (ddlaccount.SelectedValue == "Sub")
                        {
                            query2 = "select Name=CompanyName,Adds='Grakah Power',T=TIN ,Cp=CompanyPerson,E=EmailID,M=Mobile from subscription_master where subid=" + ddlaccountparty.SelectedValue + " ";
                            queryer = "Select Head, id=Head from trans_Account_head where IsActive=1 and Head='" + ddltype.SelectedValue + "' order by Head";

                        }
                        else
                        {

                        }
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
                    ddltype.Focus();
                    tabdetails.Visible = false;
                }
            }
            ddlhead.SelectedValue = dt.Rows[0]["Transtype"].ToString();
            ddlmodeofpayment.SelectedValue = dt.Rows[0]["Paymentmode"].ToString();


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
            txtamount.Text = string.Format("{0:f}", dt.Rows[0]["Amount"]);
            txtbankname.Text = dt.Rows[0]["BankName"].ToString();
            txtdate.Text = string.Format("{0:dd/MM/yyyy}", dt.Rows[0]["transDate"]);
            txtdesc.Text = dt.Rows[0]["Descriptions"].ToString();
            txtreferno.Text = dt.Rows[0]["Refno"].ToString();
            txttransferby.Text = dt.Rows[0]["Transby"].ToString();
            radioTRstatus.SelectedValue = dt.Rows[0]["transStatus"].ToString();

        }
    }
    protected void ddlaccount1_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlaccount1.SelectedValue != "Vendor")
        {
            if (ddlaccount1.SelectedValue != "")
            {
                Dt = objdut.GetDataTable("Select BRID, BrName=Brname+' ('+Brcode+' )' from Branch_master where Franchisee='" + ddlaccount1.SelectedValue + "' order by Brname");
                ddlaccountAccount.DataSource = Dt;
                ddlaccountAccount.DataValueField = "brid";
                ddlaccountAccount.DataTextField = "brname";
                ddlaccountAccount.DataBind();
            }
            if (ddlaccount1.SelectedValue == "2")

                ddlaccountAccount.Items.Insert(0, new ListItem("Company", "1"));
            ddlaccountAccount.Items.Insert(0, "--Account Name--");

            Dt = objdut.GetDataTable("Select  Franchisee,FranchiseeName=Case when Franchisee=1 then 'Franchisee' when Franchisee=2 then 'Company' when Franchisee=3 then 'CNF' else 'Stock Point' end   from Branch_master where Franchisee <>" + ddlaccount1.SelectedValue + " group by franchisee");
        }
        else
        {
            Dt = objdut.GetDataTable("Select V.VID, VName=V.VName+'(Created by:-'+Case when isnull(Createdby,0)=0 then 'Kavirr Retails' else B.BrName end+')' from Vendor_master V left outer join Branch_master B on V.Createdby=B.Brid where V.ISActive=1  order by V.VName");
            if (Dt.Rows.Count > 0)
            {
                ddlaccountAccount.DataSource = Dt;
                ddlaccountAccount.DataValueField = "VID";
                ddlaccountAccount.DataTextField = "VName";
                ddlaccountAccount.DataBind();
            }
        }
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        string str = "select atd.Amount,head=atd.transtype,atd.Account,atd.ATID,atd.transdate,atd.Refdate,atd.Paymentmode,atd.descriptions,atd.transStatus,Ledger=atd.Account,PartyName=case when atd.Account='Vendor' then v.vname  when atd.Account='sub' then sub.CompanyName else br.brname+' ('+br.brcode+')' end from Account_Transaction_Details atd left outer join vendor_master v on atd.AID=v.vid left outer join branch_master br on  atd.PartyId=br.brid left outer join subscription_master sub on sub.subid=atd.PartyID where atd.isActive=1";
        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            DateTime fromdate = dateformat(txtfromdate.Text.Trim());
            DateTime todate = dateformat(txttodate.Text.Trim());

            str = str + "and atd.transdate>='" + dateformat(txtfromdate.Text.Trim()) + "' and atd.transdate<='" + dateformat(txttodate.Text.Trim()) + "'";

            if (fromdate > todate)
            {
                lblmessage.Text = "From date cannot be greater than todate";
                lblmessage.ForeColor = System.Drawing.Color.Red;
                lblmessage.Visible = false;
                return;
            }
            todate = todate.AddDays(1);
        }
            if (ddlaccount1.SelectedValue != "" && ddlaccountAccount.SelectedValue != "")
            {
                str = str + "and Account='" + ddlaccount1.SelectedItem + "' and aid='" + ddlaccountAccount.SelectedValue + "'";
            }
                if(txtHeadType.Text!="")
                {
                    str = str + " and atd.transtype='" + txtHeadType.Text + "'";
                }           
            str += "order by atd.ATID desc";            
                Dt = objdut.GetDataTable(str);
                StateGrid.DataSource = Dt;
                StateGrid.DataBind();           
            //BindData();

        }
    }
