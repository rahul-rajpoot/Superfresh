using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Xml;
using System.Configuration;
using System.Drawing;
using System.Web.UI.HtmlControls;

public partial class MDSS_MSSWITMSPCreate : System.Web.UI.Page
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

                // string cmdText = "select pm.pid,(pm.pname) as pcode,(pm.pcode+' (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pname like '%'+ @SearchText + '%'";
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.Pname+' || '+pm.pcode+' || '+sm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pname like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0" || contextKey != null)
                {
                    cmdText += " and sm.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", contextKey);
                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,sm.barcode,pm.mrp  having (sum(sm.credit)-sum(sm.debit))>0  order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        //productnames.Add(sdr["pcode"].ToString());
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
                // string cmdText = "select (p.pcode+' (MRP: '+cast(p.Mrp as varchar)+'/-)') as 'pcode' from product_master p join Store_Inventory_master s on p.pid=s.pid where p.pcode like @SearchText + '%'";
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.pcode+' || '+pm.pname+' || '+sm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {
                    //cmdText += " and Country = @Country"; 
                    // cmdText += " and s.brid=@brid group by p.pcode,p.Mrp having (sum(s.credit)-sum(s.debit))>0 order by p.pcode";
                    cmdText += " and sm.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", contextKey);

                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,sm.barcode,pm.mrp  having (sum(sm.credit)-sum(sm.debit))>0  order by pm.pname";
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
                // string cmdText = "select (p.pcode+' (MRP: '+cast(p.Mrp as varchar)+'/-)') as 'pcode' from product_master p join Store_Inventory_master s on p.pid=s.pid where p.pcode like @SearchText + '%'";
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+sm.barcode+' || '+pm.pname+' || '+pm.pcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and sm.barcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {
                    //cmdText += " and Country = @Country"; 
                    // cmdText += " and s.brid=@brid group by p.pcode,p.Mrp having (sum(s.credit)-sum(s.debit))>0 order by p.pcode";
                    cmdText += " and sm.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", contextKey);

                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,sm.barcode,pm.mrp having (sum(sm.credit)-sum(sm.debit))>0  order by pm.pname";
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


    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    TOPOManagement OBJTOPO = new TOPOManagement();
    decimal totalmrp = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    int noofproduct=0;
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LOGID"] == null)
        {
            Response.Redirect("Login.aspx");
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
            if (Request.QueryString.Count > 0)
            {
                bindgridRO(Request.QueryString[0].ToString());

                ddlMSP.SelectedValue = objdut.GetScalar("select RequestID from RequestOrder where ROID=" + Request.QueryString[0].ToString() + "").ToString();
                ddTware.SelectedValue = objdut.GetScalar("select brid from Branch_master where franchisee=2").ToString();
                if (ddTware.SelectedIndex > 0)
                {
                    DataTable dtwarehouseInfo = getSellerData.GetStoreData(Convert.ToInt32(ddTware.SelectedValue), 2, 0);

                    if (dtwarehouseInfo.Rows.Count > 0)
                    {
                        lblcontactFP.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                        lblmobileF.Text = dtwarehouseInfo.Rows[0]["MobileNo"].ToString();
                        lblFAddress.Text = dtwarehouseInfo.Rows[0]["StateName"].ToString() + "," + dtwarehouseInfo.Rows[0]["CityName"].ToString() + "-" + dtwarehouseInfo.Rows[0]["PinCode"].ToString() + "," + dtwarehouseInfo.Rows[0]["BRAddress"].ToString();
                        // lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();

                        ViewState["FSID"] = dtwarehouseInfo.Rows[0]["sid"].ToString();
                    }
                    dtwarehouseInfo.Dispose();
                }
                if (ddlMSP.SelectedIndex > 0)
                {
                    DataTable dtTdata = getSellerData.GetStoreData(Convert.ToInt32(ddlMSP.SelectedValue), 4, 0);
                    if (dtTdata.Rows.Count > 0)
                    {
                        lblcontactCP.Text = dtTdata.Rows[0]["ContactPerson"].ToString();
                        lblmobileT.Text = dtTdata.Rows[0]["mobileno"].ToString();
                        lblCAddress.Text = dtTdata.Rows[0]["statename"].ToString() + "," + dtTdata.Rows[0]["Cityname"].ToString() + "-" + dtTdata.Rows[0]["Pincode"].ToString() + "," + dtTdata.Rows[0]["brAddress"].ToString();
                        // lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();

                        ViewState["TSID"] = dtTdata.Rows[0]["sid"].ToString();
                    }
                    dtTdata.Dispose();
                    if (ViewState["TSID"].ToString() != ViewState["FSID"].ToString())
                    {
                        cform.Checked = true;
                        lblstatetsnmessage.Text = " (Inter State)";
                    }
                    bindunit();
                }
                ddlMSP.Enabled = false;
                
                showDetails();
            }
        }
    }
    private void bindgridRO(string ROID)
    {

        if (ViewState["pDATA"] == null)
        {

            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("pCode", typeof(string));
            dt.Columns.Add("MRP", typeof(decimal));
            dt.Columns.Add("BV", typeof(decimal));
            dt.Columns.Add("DP", typeof(decimal));

            dt.Columns.Add("requestQTY", typeof(Int32));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("PTCID", typeof(Int32));
            dt.Columns.Add("COMOID", typeof(Int32));

            ViewState["pDATA"] = dt;
        }

        dt = (DataTable)ViewState["pDATA"];
        int rowcount = 0;
        string u = "select ROD.PID,  requestQTY=ROD.QTY from  requestOrder_details ROD, Product_master P, RequestOrder Ro where ro.ROID=ROD.ROID and p.pid=ROD.PID and  RO.ROID=" + Request.QueryString[0].ToString() + " order by P.Pname";
        DataTable dtTemp = objdut.GetDataTable(u);
        if (dtTemp.Rows.Count > 0)
        {
            for (int i = 0; i < dtTemp.Rows.Count; i++)
            {
                DataTable dtpdetails = objdut.GetDataTable("select p.commodity_id,p.PTCID,p.Pname,p.pcode,p.dp,p.bv,p.Pid,P.DMARGIN,P.MRP from product_master p where p.pid=" + dtTemp.Rows[i]["PID"].ToString() + " and p.pActive=1");
                if (dtpdetails.Rows.Count > 0)
                {
                    DataRow newrow = dt.NewRow();
                    rowcount = rowcount + 1;

                    newrow["SNo"] = rowcount;
                    newrow["pname"] = dtpdetails.Rows[0]["pname"].ToString();
                    newrow["pCode"] = dtpdetails.Rows[0]["pCode"].ToString();
                    newrow["MRP"] = dtpdetails.Rows[0]["MRP"].ToString();
                    newrow["BV"] = dtpdetails.Rows[0]["BV"].ToString();
                    newrow["DP"] = dtpdetails.Rows[0]["DP"].ToString();

                    newrow["requestQTY"] = dtTemp.Rows[i]["requestQTY"].ToString();
                    newrow["pid"] = dtpdetails.Rows[0]["pid"].ToString();
                    newrow["PTCID"] = dtpdetails.Rows[0]["PTCID"].ToString();
                    newrow["COMOID"] = dtpdetails.Rows[0]["commodity_id"].ToString();
                    dt.Rows.Add(newrow);
                    dt.AcceptChanges();
                    FIELDSET1.Visible = true;
                    ViewState["pDATA"] = dt;
                    StateGrid.DataSource = dt;
                    StateGrid.DataBind();
                }
            }
        }

    }
    protected void bindBranch()
    {

        DataTable dtWare = getSellerData.GetStoreData(0, 2, 0);
        if (dtWare.Rows.Count > 0)
        {
            ddTware.DataSource = dtWare;
            ddTware.DataTextField = "BrName";
            ddTware.DataValueField = "BRID";
            ddTware.DataBind();
        }
        ddTware.Items.Insert(0, "-- Warehouse --");
       
       
        if (ddTware.SelectedIndex > 0)
        {
            DataTable dtwarehouseInfo = getSellerData.GetStoreData(Convert.ToInt32(ddTware.SelectedValue), 3, 0);

            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblcontactFP.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblmobileF.Text = dtwarehouseInfo.Rows[0]["MobileNo"].ToString();
                lblFAddress.Text = dtwarehouseInfo.Rows[0]["StateName"].ToString() + "," + dtwarehouseInfo.Rows[0]["CityName"].ToString() + "-" + dtwarehouseInfo.Rows[0]["PinCode"].ToString() + "," + dtwarehouseInfo.Rows[0]["BRAddress"].ToString();
                // lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();

                ViewState["FSID"] = dtwarehouseInfo.Rows[0]["sid"].ToString();
            }
            dtwarehouseInfo.Dispose();
        }
        else
        {
            lblcontactFP.Text = "N/A";
            lblmobileF.Text = "N/A";
            lblFAddress.Text = "N/A";
            // lblwareemailT.Text = "N/A";
        }
        dtWare.Dispose();
        //DataTable dtTSS = getSellerData.GetStoreData(0, 4, Convert.ToInt32(Session["BFID"]));
        DataTable dtTSS = getSellerData.GetStoreData(0, 4, 1);
        if (dtTSS.Rows.Count > 0)
        {
            ddlMSP.DataSource = dtTSS;
            ddlMSP.DataTextField = "BrName";
            ddlMSP.DataValueField = "BRID";
            ddlMSP.DataBind();
        }
        ddlMSP.Items.Insert(0, "-- Stock Point  --");
        ddlMSP.Dispose();
    }
    protected void ddTware_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddTware.SelectedIndex > 0)
        {
            DataTable dtwarehouseInfo = getSellerData.GetStoreData(Convert.ToInt32(ddTware.SelectedValue), 2, 0);
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblcontactFP.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblmobileF.Text = dtwarehouseInfo.Rows[0]["MobileNo"].ToString();
                lblFAddress.Text = dtwarehouseInfo.Rows[0]["StateName"].ToString() + "," + dtwarehouseInfo.Rows[0]["CityName"].ToString() + "-" + dtwarehouseInfo.Rows[0]["PinCode"].ToString() + "," + dtwarehouseInfo.Rows[0]["BRAddress"].ToString();
                // lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();

                ViewState["FSID"] = dtwarehouseInfo.Rows[0]["sid"].ToString();
            }
            dtwarehouseInfo.Dispose();
        }
        else
        {
            lblcontactFP.Text = "N/A";
            lblmobileF.Text = "N/A";
            lblFAddress.Text = "N/A";
            // lblwareemailT.Text = "N/A";
        }
    }

    protected void ddlMSP_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlMSP.SelectedIndex > 0)
        {
            DataTable dtTdata = getSellerData.GetStoreData(Convert.ToInt32(ddlMSP.SelectedValue), 3, 0);
            if (dtTdata.Rows.Count > 0)
            {
                lblcontactCP.Text = dtTdata.Rows[0]["ContactPerson"].ToString();
                lblmobileT.Text = dtTdata.Rows[0]["mobileno"].ToString();
                lblCAddress.Text = dtTdata.Rows[0]["statename"].ToString() + "," + dtTdata.Rows[0]["Cityname"].ToString() + "-" + dtTdata.Rows[0]["Pincode"].ToString() + "," + dtTdata.Rows[0]["brAddress"].ToString();
                // lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();

                ViewState["TSID"] = dtTdata.Rows[0]["sid"].ToString();
            }
            dtTdata.Dispose();
            if (ViewState["TSID"].ToString() != ViewState["FSID"].ToString())
            {
                cform.Visible = true;
                cform.Checked = true;
                lblstatetsnmessage.Text = " (Inter State)";
            }
            else
            {
                cform.Visible = false;
                cform.Checked = false;
            }
            bindunit();
        }
        else
        {

            lblcontactCP.Text = "N/A";
            lblmobileT.Text = "N/A";
            lblCAddress.Text = "N/A";
            // lblwareemailT.Text = "N/A";
        }
    }
    private void bindunit()
    {
        ddlunittype.Items.Clear();
        string unitst = "select uid,U_code,U_contains,Show=U_code+'('+U_contains+' Pieces'+')' from unit_master where u_active=1 order by uid";
        DataTable dtunit = objdut.GetDataTable(unitst);
        if (dtunit.Rows.Count > 0)
        {
            ddlunittype.DataSource = dtunit;
            ddlunittype.DataTextField = "U_code";
            ddlunittype.DataValueField = "uid";
            ddlunittype.DataBind();

        }
        ddlunittype.Items.Insert(0, "- Select Unit -");
        ddlunittype.SelectedValue = "1";
        ddlunittype.Enabled = false;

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
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        // btnsubmit.Enabled = false;

        if (ddTware.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Consignor Id !";
            btnsubmit.Enabled = true;
            return;
        }
        if (ddlMSP.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Consignee Id !";
            btnsubmit.Enabled = true;
            return;
        }

        if (StateGrid.Items.Count <= 0)
        {
            lblMsg.Text = "Enter atleast one product!";
            btnsubmit.Enabled = true;
            return;
        }
        decimal CreditValues = Convert.ToDecimal(objdut.GetScalar("select dbo.UDF_getCreditStatus(" + Convert.ToInt64(ddlMSP.SelectedValue) + ")"));

        if (Convert.ToDecimal(lblGT.Text) > CreditValues)
        {
            lblMsg.Text = "Available credit value is Rs. " + CreditValues + ",you can't exceed this value.!";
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
                if (xmldocument != "")
                {
                    string spName = "usp_generateTO_STP";
                    SqlParameter[] parram = new SqlParameter[11];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "INSERT";

                    parram[1] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddlMSP.SelectedValue);

                    parram[2] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[2].Value = noofproduct;

                    parram[3] = new SqlParameter("@WHID", SqlDbType.BigInt);
                    parram[3].Value = Convert.ToInt64(ddTware.SelectedValue);

                    parram[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[4].Direction = ParameterDirection.Output;

                    parram[5] = new SqlParameter("@ProductXML", SqlDbType.VarChar, 800000);
                    parram[5].Value = xmldocument;

                    parram[6] = new SqlParameter("@generatedBy", SqlDbType.BigInt);
                    parram[6].Value = Convert.ToInt64(Session["UserID"]);

                    parram[7] = new SqlParameter("@cForm", SqlDbType.Int);
                    if (cform.Checked == true)
                    {
                        parram[7].Value = 1;
                    }
                    else
                    {
                        parram[7].Value = 0;
                    }
                    parram[8] = new SqlParameter("@fForm", SqlDbType.Int);
                    if (FForm.Checked == true)
                    {
                        parram[8].Value = 1;
                    }
                    else
                    {
                        parram[8].Value = 0;
                    }
                    parram[9] = new SqlParameter("@opGeneratedDate", SqlDbType.DateTime);
                    parram[9].Value = IndianTime.GetIndianTime().AddDays(7);
                    parram[10] = new SqlParameter("@Handlingcharge", SqlDbType.Money);
                    parram[10].Value = Convert.ToDecimal(lblhandling.Text);
                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Successfully Generated Transfer Order..!!";

                    }
                    else
                    {
                        lblMsg.Text = "Please try after some time..!!";
                        btnsubmit.Enabled = true;
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = ex.Message;
            }
        }
    }
    private bool checkval()
    {

        return true;

    }
    private string xmlBuild()
    {
        int productstatus = 0;
        string XMLD = "";
        XmlDocument xmldoc = new XmlDocument();
        XmlElement RootNode = xmldoc.CreateElement("Product");
        xmldoc.AppendChild(RootNode);

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtquantity");

            if (txtQTY.Text != "" && txtQTY.Text != "0")
            {
                noofproduct = noofproduct + noofproduct;
                Label lblptcid = (Label)ri.FindControl("lblptcid");
                Label lblcomoid = (Label)ri.FindControl("lblcomoid");
                Label lblfp = (Label)ri.FindControl("lblfp");

                Label lblQTY = (Label)ri.FindControl("lblquantity");
                Label lblpid = (Label)ri.FindControl("lblpid");
                Label lblproductname = (Label)ri.FindControl("lblproductname");
                Label lblunitid = (Label)ri.FindControl("lblunitid");
                Label lbltaxHead = (Label)ri.FindControl("lbltaxHead");
                Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
                productstatus = 1;
                XmlElement childNode = xmldoc.CreateElement("Branch");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UID", "1");
                childNode.SetAttribute("TEWP", lblfp.Text);

                childNode.SetAttribute("Qty", txtQTY.Text);
                childNode.SetAttribute("pstatus", productstatus.ToString());
                childNode.SetAttribute("TaxHead", lbltaxHead.Text);
                childNode.SetAttribute("TaxRate", lbltaxrate.Text);
                RootNode.AppendChild(childNode);

            }

        }
        XMLD = xmldoc.OuterXml;
        return XMLD;

    }



    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("Default.aspx");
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
        getPname = OBJTOPO.GetPnameDetails(Pname, SKUNO, BARCODE, BRID, "TO");
        foreach (var list in getPname)
        {
            txtprodname.Text = list.PName;
            txtskuno.Text = list.SKUNo;
            txtbarcode.Text = list.Barcode;
            txtmrpshow.Text = string.Format("{0:f}", list.MRP);
            txtTEVP.Text = string.Format("{0:f}", list.DP);
            txtavqty.Text = string.Format("{0:f}", list.Qty);
            ViewState["pid"] = list.PID;
        }
    }
    protected void Button1_Click(object sender, ImageClickEventArgs e)
    {
        if(ddTware.SelectedIndex==0)
        {
            Label1.Text = "Please Select Warehouse";
            ddTware.Focus();
            return;
        }
        if(ddlMSP.SelectedIndex==0)
        {
            Label1.Text = "Please Select Stock Point";
            ddlMSP.Focus();
            return;
        }
        if (ddlunittype.SelectedIndex == 0)
        {
            ddlunittype.Focus();
            Label1.Text = "Please Select Unit Type!";
            return;
        }
        if(txtquantity.Text=="" || txtquantity.Text=="0")
        {
            Label1.Text = "Please Enter Quantity";
            txtquantity.Focus();
            return;
        }
        //-----------------------------------------------------//

        if (txtquantity.Text != "" || txtquantity.Text != "0")
        {
            int qty = Convert.ToInt32(txtquantity.Text);
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(ViewState["pid"].ToString()), "QuantityInStock");
            if (avaible > 0)
            {
                if (ddlunittype.SelectedIndex > 0)
                {
                    string Unit = "select u_Contains from unit_master where uid=" + ddlunittype.SelectedValue + "";
                    int u_Contains = Convert.ToInt32(objdut.GetScalar(Unit));
                    if (qty * u_Contains > avaible)
                    {
                        lblMsg.Text = "Sorry ! only " + avaible.ToString() + " Quantity available in stock";
                        Label1.Text = "Sorry ! only " + avaible.ToString() + " Quantity available in stock";
                        txtquantity.Focus();
                        return;
                    }
                }
            }
            else
            {
                lblMsg.Text = "There is no quantity in this product !";
                Label1.Text = "There is no quantity in this product !";
                return;
            }
        }
        //-----------------------------------------------------//

        bindgrid();
        showDetails();
        Clearfield();
        ddTware.Enabled = false;
        ddlMSP.Enabled = false;
        FForm.Enabled = false;
        cform.Enabled = false;
       
    }
    protected void Clearfield()
    {
        txtskuno.Text = "";
        txtTEVP.Text = "";
        txtprodname.Text = "";
        txtquantity.Text = "0";
        txtavqty.Text = "0"; 
        txtmrpshow.Text = "0";
        txtbarcode.Text = "";
    }
    protected void showDetails()
    {
        totalmrp = 0;
        totalhandling = 0;
        taxrate = 0;
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtquantity");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfb = (Label)ri.FindControl("lblfp");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblptcid = (Label)ri.FindControl("lblptcid");
            Label lblcomoid = (Label)ri.FindControl("lblcomoid");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label showTaxType = (Label)ri.FindControl("showTaxType");
            Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lbltotalAmount = (Label)ri.FindControl("lbltotalAmount");
            Label lbltaxAmount = (Label)ri.FindControl("lbltaxAmount");
            taxrate = taxrate + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lbltaxAmount.Text)));
            totalmrp += Convert.ToDecimal(lblfb.Text.Trim()) * Convert.ToDecimal(txtQTY.Text.Trim());
            lblSubT.Text = Convert.ToString(String.Format("{0:f}", totalmrp));
        }
        totaltaxamount = taxrate;
        lblTax.Text = String.Format("{0:f}", totaltaxamount);

        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text)).ToString();
        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
        lblGT.Text = String.Format("{0:f}", gtotal);

    }

    private void bindgrid()
    {

        if (ViewState["pDATA"] == null)
        {
            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("pCode", typeof(string));
            dt.Columns.Add("MRP", typeof(decimal));
            dt.Columns.Add("OfferPrice", typeof(decimal));
            dt.Columns.Add("DP", typeof(decimal));
            dt.Columns.Add("FP", typeof(decimal));
            dt.Columns.Add("Showtax", typeof(string));
            dt.Columns.Add("TaxHead", typeof(string));
            dt.Columns.Add("TaxRate", typeof(decimal));
            dt.Columns.Add("taxAmount", typeof(decimal));
            dt.Columns.Add("NetAmount", typeof(decimal));
            dt.Columns.Add("DMARGIN", typeof(decimal));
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
        tblStateGrid.Visible = true;
        int TransferStateId = 0;
        int TransToStateID = 0;
        TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
        TransToStateID = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddlMSP.SelectedValue + "").ToString());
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
                            lblMsg.ForeColor = System.Drawing.Color.Red;
                        lblMsg.Text = "You have no chosen C Form !";
                        lblMsg.Visible = false; ;

                    }
                }
                if (FForm.Checked == true)
                    fformV = 1;
                BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddlMSP.SelectedValue), cFormV, fformV, "TO", Convert.ToInt32(ViewState["pid"].ToString()), Convert.ToDecimal(txtTEVP.Text), Convert.ToInt32(txtquantity.Text.Trim()));
                foreach (var list in BillingValues)
                {
                    DataRow newrow = dt.NewRow();
                    rowcount = rowcount + 1;
                    newrow["SNo"] = rowcount;
                    newrow["pname"] = list.PName;
                    newrow["pCode"] = list.SKUNo;
                    newrow["MRP"] = list.MRP;
                    newrow["OfferPrice"] = list.DP;
                    newrow["DP"] = list.DP;
                    newrow["FP"] = list.TEWP;
                    newrow["Showtax"] = list.ShowTax;
                    newrow["TaxHead"] = list.TaxHead;
                    newrow["TaxRate"] = list.TaxRate;
                    newrow["taxAmount"] = list.TaxAmount;
                    newrow["NetAmount"] = list.TotalNetAmount;
                    newrow["DMARGIN"] = list.Dmargin;
                    newrow["requestQTY"] = txtquantity.Text.Trim();
                    newrow["pid"] = list.PID;
                    newrow["PTCID"] = list.PTCID;
                    newrow["COMOID"] = list.Commodity_ID;
                 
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
                Label1.Text = "Already Added !";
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
                        lblMsg.Text = "You have no chosen C Form !";
                    lblMsg.Visible = true;
                }
            }
            if (FForm.Checked == true)
                fformV = 1;
            BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddlMSP.SelectedValue), cFormV, fformV, "TO", Convert.ToInt32(ViewState["pid"].ToString()), Convert.ToDecimal(txtTEVP.Text), Convert.ToInt32(txtquantity.Text.Trim()));
            foreach (var list in BillingValues)
            {
                DataRow newrow = dt.NewRow();
                rowcount = rowcount + 1;
                newrow["SNo"] = rowcount;
                newrow["pname"] = list.PName;
                newrow["pCode"] = list.SKUNo;
                newrow["MRP"] = list.MRP;
                newrow["OfferPrice"] = list.DP;
                newrow["DP"] = list.DP;
                newrow["FP"] = list.TEWP;
                newrow["Showtax"] = list.ShowTax;
                newrow["TaxHead"] = list.TaxHead;
                newrow["TaxRate"] = list.TaxRate;
                newrow["taxAmount"] = list.TaxAmount;
                newrow["NetAmount"] = list.TotalNetAmount;
                newrow["DMARGIN"] = list.Dmargin;
                newrow["requestQTY"] = txtquantity.Text.Trim();
                newrow["pid"] = list.PID;
                newrow["PTCID"] = list.PTCID;
                newrow["COMOID"] = list.Commodity_ID;
 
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
    protected void FForm_CheckedChanged(object sender, EventArgs e)
    {
        if (FForm.Checked == true)
        {
            txtTEVP.Enabled = true;
        }
        else
        { txtTEVP.Enabled = false; }
    }
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label lblfp = (Label)e.Item.FindControl("lblfp");
            Label lbltaxrate = (Label)e.Item.FindControl("lbltaxrate");
            Label lbltaxhead = (Label)e.Item.FindControl("lbltaxhead");
            Label lbltaxAmount = (Label)e.Item.FindControl("lbltaxAmount");
            TextBox txtquantity = (TextBox)e.Item.FindControl("txtquantity");
            Label lbltotalAmount = (Label)e.Item.FindControl("lbltotalAmount");

            int iscombo = Convert.ToInt16(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + lblpid.Text + ""));
            if (iscombo == 1)
            {
                lbltaxhead.Text = "N/A";
                lbltaxrate.Text = "0.00";
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                ComboTax = 0;
                ComboTax = 0; ComboFPSum = 0;
                ComboTotalFPSum = 0;
                ComboTotalMargin = 0;
                string uu = "";
                int TOSID = OBJTOPO.GetSID(Convert.ToInt16(ddlMSP.SelectedValue), "BRANCH");
                int FromSID = OBJTOPO.GetSID(Convert.ToInt16(ddTware.SelectedValue), "BRANCH");
                if (TOSID == FromSID && cform.Checked == false)
                {
                    uu = "Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                else
                {                    
                    uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }

                GridView GridView1 = (GridView)e.Item.FindControl("GridView1");
                dt = objdut.GetDataTable(uu);
                if (dt.Rows.Count > 0)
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