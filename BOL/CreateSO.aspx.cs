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

public partial class LOC_CreateSO : System.Web.UI.Page
{
    //___________________product List__________________________
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    //public static List<string> getproductList(string prefixText, int count, string contextKey,string catid,string subcatid)
    public static List<string> getproductList(string prefixText, int count, string contextKey)
    {
        List<string> productnames = new List<string>();


        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.Pname+' || '+pm.pcode+' || '+pm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm  where  pm.pActive=1 and pm.pname like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0" || contextKey != null)
                {

                }
                cmdText += "  order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {       
                        productnames.Add(AjaxControlToolkit.AutoCompleteExtender.CreateAutoCompleteItem(sdr["pnamemrp"].ToString(), sdr["pid"].ToString()));
                    }
                }
                conn.Close();

            }
        }
        return productnames;
    }


    //_________________webmethod_____________________

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> GetSKUNOList(string prefixText, int count, string contextKey)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.pcode+' || '+pm.pname+' || '+pm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm  where   pm.pActive=1 and pm.pcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {                    

                }
                cmdText += "   order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> customers = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        customers.Add(sdr["pnamemrp"].ToString());
                    }
                }
                conn.Close();
                return customers;
            }
        }
    }

    //_______________________________________________



    //_________________webmethod_____________________

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> GetBARCODEList(string prefixText, int count, string contextKey)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.barcode+' || '+pm.pname+' || '+pm.pcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm where pm.pActive=1 and pm.barcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {
                }
                cmdText += " order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> customers = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        customers.Add(sdr["pnamemrp"].ToString());
                    }
                }
                conn.Close();
                return customers;
            }
        }
    }

    //_______________________________________________




    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    TOPOManagement OBJTOPO = new TOPOManagement();
    int i = 0, iD = 0, stid = 0, noofproduct = 0;
    int noofcheck = 0;
    DataTable dtsdr;
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    decimal totalmrp = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    int vendorid = 0;
    string query = "";
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LOGID"] == null)
        {
            Response.Redirect("login.aspx");
        }
        if (!IsPostBack)
        {
            lblcontactFP.Text = "N/A";
            lblmobileF.Text = "N/A";
            lblFAddress.Text = "N/A";
            lblcontactCP.Text = "N/A";
            lblmobileT.Text = "N/A";
            lblCAddress.Text = "N/A";
            bindBranch();
        }
    }
    protected void bindBranch()
    {

        DataTable dtWare = objdut.GetDataTable("select vid, vname from vendor_master order by vname");
        if (dtWare.Rows.Count > 0)
        {
            ddTware.DataSource = dtWare;
            ddTware.DataTextField = "vname";
            ddTware.DataValueField = "vid";
            ddTware.DataBind();
        }
        ddTware.Items.Insert(0, "-- Vendor --");
        dtWare.Dispose();
        DataTable dtTSS = getSellerData.GetStoreData(0, 2, 0);
        if (dtTSS.Rows.Count > 0)
        {
            ddlMSP.DataSource = dtTSS;
            ddlMSP.DataTextField = "BrName";
            ddlMSP.DataValueField = "BRID";
            ddlMSP.DataBind();
        }
        ddlMSP.Items.Insert(0, "-- Warehouse  --");
        ddlMSP.Dispose();
    }
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        if (ddTware.SelectedIndex == 0)
        {
            ddTware.Focus();
            Label1.Text = "Select Vendor !!";
            return;
        }
        if (ddlMSP.SelectedIndex == 0)
        {
            ddlMSP.Focus();
            Label1.Text = "Select Warehouse !!";
            return;
        }


        if (StateGrid.Items.Count < 0)
        {
            lblMsg.Text = "Enter atleast one product!";
            return;
        }

        savedetails();

    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void savedetails()
    {
        if (!checkval())
            return;
        else
        {
            string xmldocument = xmlBuild();
            try
            {
                HiddenField1.Value = "1";
                btnsubmit.Enabled = false;
                if (xmldocument != "")
                {
                    string spName = "Usp_ProductOrder";
                    SqlParameter[] parram = new SqlParameter[24];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "INSERT";

                    parram[1] = new SqlParameter("@VID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddTware.SelectedValue);

                    parram[2] = new SqlParameter("@Remark", SqlDbType.VarChar, 500);
                    parram[2].Value = txtremark.Text;

                    parram[3] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[3].Value = noofproduct;

                    parram[4] = new SqlParameter("@Terms", SqlDbType.VarChar, 500);
                    parram[4].Value = txtTerms.Text;

                    parram[5] = new SqlParameter("@requisitioner", SqlDbType.VarChar, 500);
                    parram[5].Value = "";

                    parram[6] = new SqlParameter("@cForm", SqlDbType.Int);
                    if (cform.Checked == true)
                    {
                        parram[6].Value = 1;
                    }
                    else
                    {
                        parram[6].Value = 0;
                    }

                    parram[7] = new SqlParameter("@FOB", SqlDbType.Int);
                    parram[7].Value = 1;

                    parram[8] = new SqlParameter("@POName", SqlDbType.VarChar, 500);
                    parram[8].Value = "";

                    parram[9] = new SqlParameter("@Orderno", SqlDbType.VarChar, 100);
                    parram[9].Value = "";

                    parram[10] = new SqlParameter("@PODate", SqlDbType.DateTime);
                    parram[10].Value = IndianTime.GetIndianTime().AddDays(7).ToString();


                    parram[11] = new SqlParameter("@TransferTo", SqlDbType.BigInt);
                    parram[11].Value = Convert.ToInt64(ddlMSP.SelectedValue);

                    parram[12] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[12].Direction = ParameterDirection.Output;

                    parram[13] = new SqlParameter("@ProductXML", SqlDbType.VarChar, 8000);
                    parram[13].Value = xmldocument;

                    parram[14] = new SqlParameter("@generatedby", SqlDbType.BigInt);
                    parram[14].Value = Convert.ToInt64(Session["UserID"].ToString());

                    parram[15] = new SqlParameter("@POAmount", SqlDbType.Money);
                    parram[15].Value = Convert.ToDouble(lblSubT.Text);

                    parram[16] = new SqlParameter("@TaxID", SqlDbType.Int);

                    parram[16].Value = 0;

                    parram[17] = new SqlParameter("@DisAmount", SqlDbType.Money);
                    parram[17].Value =0;

                    parram[18] = new SqlParameter("@TotalNet", SqlDbType.Money);
                    parram[18].Value = Convert.ToDouble(lbltotalnet.Text);

                    parram[19] = new SqlParameter("@HandlingAmount", SqlDbType.Money);
                    parram[19].Value = Convert.ToDouble(lblhandling.Text);

                    parram[20] = new SqlParameter("@AdjustAmount", SqlDbType.Money);
                    parram[21] = new SqlParameter("@AdjustType", SqlDbType.Char);

                    
                        parram[20].Value = 0;
                        parram[21].Value = 'N';
                    
                    parram[22] = new SqlParameter("@GrantAmount", SqlDbType.Money);
                    parram[22].Value = Convert.ToDouble(lblGT.Text);

                    parram[23] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 25);
                    parram[23].Value = Request.UserHostAddress.ToString();


                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "PO Successfully Generated.";

                    }
                }
            }
            catch (Exception ex)
            {
                HiddenField1.Value = "0";
                btnsubmit.Enabled = true;
                lblMsg.Text = ex.Message;
            }
        }
    }
    private bool checkval()
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;

        if (ddTware.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Supplier !";
            ddTware.Focus();
            return false;
        }
        if (ddlMSP.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Warehouse !";
            Label1.Text = "Select Warehouse !";
            ddlMSP.Focus();
            return false;
        }

        if (txtremark.Text == "")
        {
            lblMsg.Text = "Enter remark !";
            Label1.Text = "Enter remark !";
            txtremark.Focus();
            return false;
        }
        if (txtTerms.Text == "")
        {
            lblMsg.Text = "Enter Terms !";
            Label1.Text = "Enter Terms !";
            txtTerms.Focus();
            return false;
        }
        lblMsg.ForeColor = System.Drawing.Color.Green;
        return true;
    }
    private string xmlBuild()
    {
        string XMLD = "";
        XmlDocument xmldoc = new XmlDocument();
        XmlElement RootNode = xmldoc.CreateElement("Purchase");
        xmldoc.AppendChild(RootNode);
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox lblQTY = (TextBox)ri.FindControl("txtquantity");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblunitid = (Label)ri.FindControl("lblunitid");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfp = (Label)ri.FindControl("lblfp");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
            if (lblQTY.Text != "" && lblQTY.Text != "0")
            {
                XmlElement childNode = xmldoc.CreateElement("Order");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UnitPrice", lblfp.Text);
                childNode.SetAttribute("Qty", lblQTY.Text);
                childNode.SetAttribute("UID", "1");
                childNode.SetAttribute("HC", "0");
                childNode.SetAttribute("TaxName", lbltaxhead.Text);
                childNode.SetAttribute("Taxrate", lbltaxrate.Text);
                RootNode.AppendChild(childNode);
            }
        }
        XMLD = xmldoc.OuterXml;
        return XMLD;

    }
    protected void Button1_Click(object sender, ImageClickEventArgs e)
    {
        if (ddTware.SelectedIndex == 0)
        {
            ddTware.Focus();
            Label1.Text = "Select Vendor !!";
            return;
        }
        if (ddlMSP.SelectedIndex == 0)
        {
            ddlMSP.Focus();
            Label1.Text = "Select Warehouse !!";
            return;
        }
        if(txtquantityEntry.Text=="" || txtquantityEntry.Text=="0")
        {
            Label1.Text = "Please Enter Quantity";
            return;
        }

        ddlMSP.Enabled = false;
        ddTware.Enabled = false;

        bindgrid();
        showDetails();
        Clearfield();
    }

    protected void Clearfield()
    {
        txtskuno.Text = "";
        txtprodname.Text = "";
        txtquantityEntry.Text = "0";
        txtmargin.Text = "0";
        txtmrpshow.Text = "0";
        txtbarcode.Text = "";
    }
    protected void showDetails()
    {
        totalmrp = 0;
        totalhandling = 0;
        //int TransferStateId = 0;
        //int TransToStateID = 0;

        //TransToStateID = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddlMSP.SelectedValue + "").ToString());
        //TransferStateId = Convert.ToInt32(objdut.GetScalar("select osid from vendor_master where vid=" + ddTware.SelectedValue + "").ToString());

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtquantity");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lbldp = (Label)ri.FindControl("lbldp");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblptcid = (Label)ri.FindControl("lblptcid");
            Label lblcomoid = (Label)ri.FindControl("lblcomoid");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lbltotalAmount = (Label)ri.FindControl("lbltotalAmount");
            Label lbltaxAmount = (Label)ri.FindControl("lbltaxAmount");
            Label showTaxType = (Label)ri.FindControl("showTaxType");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
            Label lblfp = (Label)ri.FindControl("lblfp");
            decimal taxrate1 = 0;
            totalmrp = totalmrp + (Convert.ToDecimal(lblfp.Text) * Convert.ToDecimal(txtQTY.Text));
            taxrate = taxrate + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lbltaxAmount.Text)));

            totaltaxamount = taxrate;
            lblTax.Text = String.Format("{0:f}", totaltaxamount);
            lblSubT.Text = Convert.ToString(String.Format("{0:f}", totalmrp));
        }
            lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text)+Convert.ToDecimal(txthandling.Text)).ToString();
            lblGT.Text = String.Format("{0:f}", gtotal);
            lblGT.Text = string.Format("{0:f}", (Convert.ToDecimal(lbltotalnet.Text)));


    }   
    private void bindgrid()
    {
        if (ViewState["pDATA"] == null)
        {
            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("pCode", typeof(string));
            dt.Columns.Add("MRP", typeof(decimal));
            dt.Columns.Add("BV", typeof(decimal));
            dt.Columns.Add("DP", typeof(decimal));
            dt.Columns.Add("SP", typeof(decimal));
            dt.Columns.Add("FP", typeof(decimal));
            dt.Columns.Add("TaxHead",typeof(string));
            dt.Columns.Add("TaxRate",typeof(decimal));
            dt.Columns.Add("taxAmount",typeof(decimal));
            dt.Columns.Add("NetAmount",typeof(decimal));
            dt.Columns.Add("requestQTY", typeof(Int32));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("PTCID", typeof(Int32));
            dt.Columns.Add("COMOID", typeof(Int32));
            ViewState["pDATA"] = dt;
        }

        dt = (DataTable)ViewState["pDATA"];

        int rowcount = dt.Rows.Count;
        int FromSID = 0, ToSID = 0;
        dt2 = dt;
        int countp = 0;
        FromSID = OBJTOPO.GetSID(Convert.ToInt32(ddTware.SelectedValue),"BRANCH");
        ToSID = OBJTOPO.GetSID(Convert.ToInt32(ddlMSP.SelectedValue), "BRANCH");
        if (dt2.Rows.Count > 0)
        {
            for (int i = 0; i < dt2.Rows.Count; i++)
            {
                if (Convert.ToInt32(ViewState["pid"].ToString()) == Convert.ToInt32(dt2.Rows[i]["pid"].ToString()))
                {
                    countp = 1;
                }
            }
            if (countp == 0)
            {
                List<BillingDetails> BillingValues = new List<BillingDetails>();
                int cFormV = 0, fformV = 0;
                if (cform.Checked == true)
                    cFormV = 1;
                else
                {
                    if (FromSID != ToSID)
                    {
                        if (StateGrid.Items.Count == 0)
                            Label1.ForeColor = System.Drawing.Color.Red;
                        Label1.Text = "You have no chosen C Form !";
                        Label1.Visible = false; ;
                    }
                }               
                BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddlMSP.SelectedValue), cFormV, fformV, "PO", Convert.ToInt64(ViewState["pid"].ToString()), Convert.ToDecimal(txtmargin.Text), Convert.ToInt32(txtquantityEntry.Text.Trim()));
                foreach (var list in BillingValues)
                {
                    DataRow newrow = dt.NewRow();
                    rowcount = rowcount + 1;
                    newrow["SNo"] = rowcount;
                    newrow["pname"] = list.PName;
                    newrow["pCode"] = list.SKUNo;
                    newrow["MRP"] = list.MRP;
                    newrow["BV"] = list.BasicPrice;
                    newrow["DP"] = list.DP;
                    newrow["FP"] = list.TEWP;
                    newrow["TaxHead"]=list.TaxHead;
                    newrow["TaxRate"]=list.TaxRate;
                    newrow["taxAmount"]=list.TaxAmount;
                    newrow["NetAmount"]=list.TotalNetAmount;
                    newrow["requestQTY"] = txtquantityEntry.Text.Trim();
                    newrow["pid"] = list.PID;
                    newrow["PTCID"] = list.PTCID;
                    newrow["COMOID"]=list.Commodity_ID;                    
                    dt.Rows.Add(newrow);
                    dt.AcceptChanges();
                    FIELDSET1.Visible = true;
                    ViewState["pDATA"] = dt;
                    StateGrid.DataSource = dt;
                    StateGrid.DataBind();
                }
            }
             else
            {
                lblMsg.Text = "Already added !";
                
            }

        }
        else
        {
            List<BillingDetails> BillingValues = new List<BillingDetails>();
            int cFormV = 0, fformV = 0;
            if (cform.Checked == true)
                cFormV = 1;
            else
            {
                if (FromSID != ToSID)
                {
                    if (StateGrid.Items.Count == 0)
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                    lblMsg.Text = "You have no chosen C Form !";
                    lblMsg.Visible = true;
                }
            }
           
            BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddlMSP.SelectedValue), cFormV, fformV, "PO", Convert.ToInt64(ViewState["pid"].ToString()), Convert.ToDecimal(txtmargin.Text), Convert.ToInt32(txtquantityEntry.Text.Trim()));
            foreach (var list in BillingValues)            
            {
                DataRow newrow = dt.NewRow();
                rowcount = rowcount + 1;
                newrow["SNo"] = rowcount;
                newrow["pname"] = list.PName;
                newrow["pCode"] = list.SKUNo;
                newrow["MRP"] = list.MRP;
                newrow["BV"] = list.BasicPrice;
                newrow["DP"] = list.DP;
                newrow["FP"] = list.TEWP;
                newrow["TaxHead"] = list.TaxHead;
                newrow["TaxRate"] = list.TaxRate;
                newrow["taxAmount"] = list.TaxAmount;
                newrow["NetAmount"] = list.TotalNetAmount;
                newrow["requestQTY"] = txtquantityEntry.Text.Trim();
                newrow["pid"] = list.PID;
                newrow["PTCID"] = list.PTCID;
                newrow["COMOID"]=list.Commodity_ID;
                dt.Rows.Add(newrow);
                dt.AcceptChanges();

                ViewState["pDATA"] = dt;
                StateGrid.DataSource = dt;
                StateGrid.DataBind();

                FIELDSET1.Visible = true;
                StateGrid.Visible = true;
                tblStateGrid.Visible = true;
            }
        }
    }
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            DataTable dt = (DataTable)ViewState["pDATA"];
            dt.Rows[i].Delete();
            dt.AcceptChanges();
            ViewState["pDATA"] = dt;
            if (dt.Rows.Count > 0)
            {
                StateGrid.DataSource = dt;
                StateGrid.DataBind();
            }
            else
            {
                StateGrid.Visible = false;
                tblStateGrid.Visible = false;
            }
            if (StateGrid.Items.Count < 1)
            {
                ViewState.Remove("pDATA");
            }

        }
        if (e.CommandName == "recalculate")
        {
            int i = int.Parse(e.CommandArgument.ToString());

        }
        showDetails();
    }
    protected void ddTware_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddTware.SelectedIndex > 0)
        {
            DataTable dt = objdut.GetDataTable("select Vname,Contactperson,oAddress,oSid,oPinCode,oMobile,oEmail,StateName=S.Statename  from vendor_master v,   State S where v.oSid=S.Sid and  v.vid=" + ddTware.SelectedValue + "");
            if (dt.Rows.Count > 0)
            {
                ViewState["FSID"] = dt.Rows[0]["oSid"].ToString();
                lblcontactFP.Text = dt.Rows[0]["Vname"].ToString();
                lblmobileF.Text = dt.Rows[0]["oMobile"].ToString();
                lblFAddress.Text = dt.Rows[0]["StateName"].ToString();
            }
        }
    }
    protected void ddlMSP_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlMSP.SelectedIndex > 0)
        {
            DataTable dtTdata = getSellerData.GetStoreData(Convert.ToInt32(ddlMSP.SelectedValue), 2, 0);
            if (dtTdata.Rows.Count > 0)
            {
                lblcontactCP.Text = dtTdata.Rows[0]["ContactPerson"].ToString();
                lblmobileT.Text = dtTdata.Rows[0]["mobileno"].ToString();
                lblCAddress.Text = dtTdata.Rows[0]["statename"].ToString() + "," + dtTdata.Rows[0]["Cityname"].ToString() + "-" + dtTdata.Rows[0]["Pincode"].ToString() + "," + dtTdata.Rows[0]["brAddress"].ToString();
                ViewState["TSID"] = dtTdata.Rows[0]["sid"].ToString();
            }

            if (ViewState["TSID"].ToString() != ViewState["FSID"].ToString())
            {
                cform.Checked = true;
                lblstatetsnmessage.Text = " (Inter State)";
            }

        }
        else
        {

            lblcontactCP.Text = "N/A";
            lblmobileT.Text = "N/A";
            lblCAddress.Text = "N/A";
        }
    }
    protected void txtbarcode_TextChanged1(object sender, EventArgs e)
    {
        setDetails("", "", txtbarcode.Text, Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void txtskuno_TextChanged(object sender, EventArgs e)
    {

        setDetails("", txtskuno.Text, "", Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void txtprodname_TextChanged1(object sender, EventArgs e)
    {

        setDetails(txtprodname.Text, "", "", Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void setDetails(string Pname, string SKUNO, string BARCODE, int BRID)
    {
        List<BillingDetails> getPname = new List<BillingDetails>();
        getPname = OBJTOPO.GetPnameDetails(Pname, SKUNO, BARCODE, BRID, "PO");
        foreach (var list in getPname)
        {
            txtprodname.Text = list.PName;
            txtskuno.Text = list.SKUNo;
            txtbarcode.Text = list.Barcode;
            txtmrpshow.Text = string.Format("{0:f}", list.MRP);
            txtmargin.Text = string.Format("{0:f}", list.DP);

            ViewState["pid"] = list.PID;
        }
    }
    protected void txthandling_TextChanged(object sender, EventArgs e)
    {
        if (txthandling.Text != "")
        {
            showDetails();
            lblhandling.Text = string.Format("{0:f}", Convert.ToDecimal(txthandling.Text));
        }
        else
        {
            lblhandling.Text = string.Format("{0:f}", 0.0);
        }
    }
    protected void btncancel1_Click(object sender, EventArgs e)
    {
        Response.Redirect("Default.aspx");
    }
    protected void txtquantity_TextChanged(object sender, EventArgs e)
    {
        TextBox txtquantity = (TextBox)sender;
        if (txtquantity.Text != "")
        {
            showDetails();

        }
    }
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if(e.Item.ItemType==ListItemType.Item||e.Item.ItemType==ListItemType.AlternatingItem)
        {
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label lblfp = (Label)e.Item.FindControl("lblfp");
            Label lbltaxrate = (Label)e.Item.FindControl("lbltaxrate");
            Label lbltaxhead = (Label)e.Item.FindControl("lbltaxhead");
            Label lbltaxAmount = (Label)e.Item.FindControl("lbltaxAmount");
            TextBox txtquantity = (TextBox)e.Item.FindControl("txtquantity");
            Label lbltotalAmount = (Label)e.Item.FindControl("lbltotalAmount");

            int iscombo = Convert.ToInt16(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + lblpid.Text + ""));
            if(iscombo==1)
            {
                lbltaxhead.Text = "N/A";
                lbltaxrate.Text = "0.00";
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                ComboTax = 0; 
                ComboFPSum = 0;
                ComboTotalFPSum = 0; 
                ComboTotalMargin = 0;
                string uu = "";
                int TOSID = OBJTOPO.GetSID(Convert.ToInt16(ddTware.SelectedValue), "BRANCH");
                int FromSID = OBJTOPO.GetSID(Convert.ToInt16(ddlMSP.SelectedValue), "BRANCH");
                if(TOSID==FromSID && cform.Checked==false)
                {
                    uu = "Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                else
                {
                    uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }

                GridView GridView1 = (GridView)e.Item.FindControl("GridView1");
                dt = objdut.GetDataTable(uu);
                if(dt.Rows.Count>0)
                {
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
                lblfp.Text = string.Format("{0:f}", ComboFPSum);
                lbltaxAmount.Text = string.Format("{0:f}", ComboTax);
                lbltotalAmount.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(txtquantity.Text));
            }
        }
    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblTEWP = (Label)e.Row.FindControl("lblTEWP");
            Label lblGtaxAmount = (Label)e.Row.FindControl("lblGtaxAmount");
            Label lblquantityG = (Label)e.Row.FindControl("lblquantityG");
            Label Netamount = (Label)e.Row.FindControl("Netamount");
            //Label lblTEWP = (Label)e.Row.FindControl("lblTEWP");

            ComboTax = ComboTax + Convert.ToDecimal(lblGtaxAmount.Text) * Convert.ToDecimal(lblquantityG.Text);
            ComboFPSum = ComboFPSum + (Convert.ToDecimal(lblTEWP.Text) * Convert.ToDecimal(lblquantityG.Text));
                        
            Netamount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblTEWP.Text) + Convert.ToDecimal(lblGtaxAmount.Text)) * Convert.ToDecimal(lblquantityG.Text));
            ComboTotalFPSum = ComboTotalFPSum + (Convert.ToDecimal(Netamount.Text));
        }
    }
}
