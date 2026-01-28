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

public partial class Logistics_GenerateTOtoF : System.Web.UI.Page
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




    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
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
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["ADID"] != null)
        {
        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
            txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            ddrop2();
            ddrop1();
            ddrop();
            ddTware.Items.Insert(0, new ListItem("- Select -", "0"));
            ddlunittype.Items.Insert(0, new ListItem("- Select Unit -", "0"));
            ddbranch.Items.Insert(0, new ListItem("-- PDP(F) --", "0"));
            bindCompanydetails();
            string query = "select distinct po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',(select sum(red.qty) from purchase_order_details red where red.poid=po.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto in (select brid from branch_master where franchisee=1) ";
            if (Request.QueryString.Count > 0)
            {
                query = query + " and b.brid=" + Request.QueryString[0].ToString() + " order by poid desc";
            }
            if (txtfromdate.Text != "" && txttodate.Text != "")
            {
                DateTime fromdate = dateformat(txtfromdate.Text.Trim());
                DateTime todate = dateformat(txttodate.Text.Trim());

                if (fromdate > todate)
                {
                    lblMsg.Text = "From date cannot be greater than todate";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    imageexcel.Visible = false;
                    return;
                }

                todate = todate.AddDays(1);

                query = query + " " + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

            }
            query = query + " order by poid desc";
           
            if (tbcreate.Visible == true && Table2.Visible == true)
            {
                FillGrid(query);
                imageexcel.Visible = true;
            }
        }
    }

    protected void ddrop()
    {

        //string sttax = "select taxid,TC_Name,show=TC_Name+'('+convert(varchar,TC_rate)+'%)' from TAX_CATEGORY where active=1 order by TC_Name";
        string vendor = "select ptcid,class from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type in ('TO','Product sell')) order by class";

        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddtax.DataSource = dttax;
            ddtax.DataTextField = "class";
            ddtax.DataValueField = "ptcid";
            ddtax.DataBind();
            ddtax.Items.Insert(0, "- Tax Head -");
        }
    }

    protected void ddrop1()
    {
        string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where isnull(franchisee,0)=2 and bractive = 1 order by brname";

        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddlwarehouse.DataSource = dttax;
            ddlwarehouse.DataTextField = "brname";
            ddlwarehouse.DataValueField = "brid";
            ddlwarehouse.DataBind();
            ddlwarehouse.Items.Insert(0, "- Warehouse -");
        }

    }

    protected void ddrop2()
    {
        string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where isnull(franchisee,0)=1 and bractive = 1 order by brname";

        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddlbranch.DataSource = dttax;
            ddlbranch.DataTextField = "brname";
            ddlbranch.DataValueField = "brid";
            ddlbranch.DataBind();
            ddlbranch.Items.Insert(0, "- Mall -");
        }

    }

    # region Execl
    protected void FillGrid(string q)
    {

        DataTable dt = objdut.GetDataTable(q);

        if (dt.Rows.Count > 0)
        {

            repeter1.DataSource = dt;
            repeter1.DataBind();

            gridview.DataSource = dt;
            gridview.DataBind();
            repeter1.Visible = true;
            lblmsg1.Visible = false;

        }
        else
        {

            lblmsg1.Text = "No Records Found For Selected Parameter";
            lblmsg1.ForeColor = Color.Red;
            repeter1.Visible = false;
            imageexcel.Visible = false;
            lblmsg1.Visible = true;

        }
    }


    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        if (gridview.Rows.Count > 0)
        {
            string filename = "Purchaseorderlist.xls";
            GridViewExportUtil.Export(filename, gridview);
        }
        else
        {
            lblMsg.Text = "No Record found To Export";

        }

    }
    #endregion

    // Bind Form Id

    // Bind Branch **
    private void bindBranch()
    {
        string query;
        ddbranch.Items.Clear();
        if (ddlFromID.SelectedValue == "0")
        {
            query = "select brid,brname1=brname+'( '+brcode+')' from branch_master where BrActive=1 and franchisee=1 and isnull(offlinemode,0)<>1 and brid<>" + ddTware.SelectedValue + " order by brname";
        }
        else
        {
            query = "select brid,brname1=brname+'( '+brcode+')' from branch_master where BrActive=1 and isnull(offlinemode,0)=0 and franchisee=1 order by brname";
        }
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddbranch.DataSource = dt;
            ddbranch.DataTextField = "brname1";
            ddbranch.DataValueField = "brid";
            ddbranch.DataBind();
        }
        ddbranch.Items.Insert(0, new ListItem("-- Select PDP(F) --", "0"));
    }
    // Binding WareHouse **
    private void bindwarehouse(string Fromname)
    {
        ddTware.Items.Clear();
        string wareHs = "";
        wareHs = "select brid ,brname=brname+'( '+brcode+')' from branch_master where bractive=1 and franchisee=" + Fromname + " and isnull(Offlinemode,0)=0 order by brname";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddTware.DataSource = dtware;
            ddTware.DataTextField = "brname";
            ddTware.DataValueField = "brid";
            ddTware.DataBind();
        }
        ddTware.Items.Insert(0, new ListItem("- Select -", "0"));
    }

    // Bind Company Details **
    protected void bindCompanydetails()
    {
        string comdts = " select * from company_setting";
        DataTable dtcom = objdut.GetDataTable(comdts);
        if (dtcom.Rows.Count > 0)
        {
            conpanylogo.ImageUrl = dtcom.Rows[0]["com_logo"].ToString();
            lblcompanyaddress.Text = dtcom.Rows[0]["com_name"].ToString() + ", " + dtcom.Rows[0]["com_address"].ToString();
            txtbillingaddress.Text = dtcom.Rows[0]["com_name"].ToString() + ", " + dtcom.Rows[0]["com_address"].ToString();
        }
    }


    protected void btnSearch_Click1(object sender, ImageClickEventArgs e)
    {
        string str = "select distinct po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',(select sum(red.qty) from purchase_order_details red where red.poid=po.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto in (select brid from branch_master where franchisee=1)   ";
        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            DateTime fromdate = dateformat(txtfromdate.Text.Trim());
            DateTime todate = dateformat(txttodate.Text.Trim());

            if (fromdate > todate)
            {
                lblMsg.Text = "From date cannot be greater than todate";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                imageexcel.Visible = false;
                return;
            }

            todate = todate.AddDays(1);

            str = str + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

        }

        if (ddlbranch.SelectedIndex != 0)
        {
            str = str + " and b.brid = '" + ddlbranch.SelectedValue + "'";

        }
        if (ddlwarehouse.SelectedIndex != 0)
        {
            str = str + " and b1.brid = '" + ddlwarehouse.SelectedValue + "'";
        }
        str = str + "order by PONumber desc";
        FillGrid(str);
     
    }

    protected void btnReset_Click(object sender, ImageClickEventArgs e)
    {
        txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
        txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
        ddlwarehouse.SelectedIndex = 0;
        ddlbranch.SelectedIndex = 0;

        repeter1.Visible = true;
        //lblMsg.Text = "";

    }


    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("GenerateTotoBF.aspx");
    }

    // Bind 1st Gridview how much product are there in perticular warehouse

    // Perform Approval for saving details
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        btnsubmit.Enabled = false;

        if (ddTware.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Consignor Id !";
            btnsubmit.Enabled = true;
            return;
        }
        if (ddbranch.SelectedIndex == 0)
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
        else
        {
            noofproduct = StateGrid.Items.Count;
        }

        if (Convert.ToDecimal(lblGT.Text) > Convert.ToDecimal(lblbalance.Text))
        {
            lblMsg.Text = "Available credit value is Rs. " + lblbalance.Text + ",you can't exceed this value.!";
            return;
        }
        
        savedetails();

    }
    protected void tbcreate_Click(object sender, ImageClickEventArgs e)
    {
        printT.Visible = false;
        imageexcel.Visible = false;
        repeter1.DataSource = null;
        repeter1.DataBind();
        gridview.DataSource = null;
        gridview.DataBind();
        Table1.Visible = true;
        tbcreate.Visible = false;
        Table2.Visible = false;
        FIELDSET1.Visible = true;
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
                    string spName = "usp_generateTO";
                    SqlParameter[] parram = new SqlParameter[9];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "INSERT";

                    parram[1] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddbranch.SelectedValue);

                    parram[2] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[2].Value = noofproduct;

                    parram[3] = new SqlParameter("@WHID", SqlDbType.BigInt);
                    parram[3].Value = Convert.ToInt64(ddTware.SelectedValue);

                    parram[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[4].Direction = ParameterDirection.Output;

                    parram[5] = new SqlParameter("@ProductXML", SqlDbType.VarChar, 800000);
                    parram[5].Value = xmldocument;

                    parram[6] = new SqlParameter("@generatedBy", SqlDbType.BigInt);
                    parram[6].Value = Convert.ToInt64(Session["ADID"].ToString());

                    parram[7] = new SqlParameter("@cForm", SqlDbType.Int);
                    if (cform.Checked == true)
                    {
                        parram[7].Value = 1;
                    }
                    else
                    {
                        parram[7].Value = 0;
                    }
                    parram[8] = new SqlParameter("@opGeneratedDate", SqlDbType.DateTime);
                    parram[8].Value = dateformat(txtrequiredby.Text);
                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Successfully Generated Transfer Order..!!";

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
                productstatus = 1;
                XmlElement childNode = xmldoc.CreateElement("Branch");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UID", "1");
                childNode.SetAttribute("UnitPrice", lblfp.Text);

                childNode.SetAttribute("Qty", txtQTY.Text);
                childNode.SetAttribute("pstatus", productstatus.ToString());
                if (ddtax.SelectedValue == "1")
                {
                    childNode.SetAttribute("TaxHead", ddtax.SelectedItem.Text);


                    int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
                    int count = 0;
                    count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid=" + TransferStateId + " and ptcid=" + lblptcid.Text + " and comoid=" + lblcomoid.Text + " and isActive=1 ").ToString());
                    if (count > 0)
                    {
                        taxrate = Convert.ToDecimal(objdut.GetScalar("select rate from taxrate where stateid=" + TransferStateId + " and ptcid=" + lblptcid.Text + " and comoid=" + lblcomoid.Text + " and isActive=1 ").ToString());
                        childNode.SetAttribute("TaxRate", taxrate.ToString());
                    }
                    else
                    {
                        taxrate = taxrate + 0;
                    }
                }
                else
                {
                    childNode.SetAttribute("TaxHead", ddtax.SelectedItem.Text);


                    int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
                    if (ddtax.SelectedIndex > 0)
                    {
                        int count = 0;
                        count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid=" + TransferStateId + " and ptcid=" + ddtax.SelectedValue + "  and isActive=1 ").ToString());
                        if (count > 0)
                        {
                            taxrate = Convert.ToDecimal(objdut.GetScalar("select rate from taxrate where stateid=" + TransferStateId + " and ptcid=" + ddtax.SelectedValue + "   and isActive=1 ").ToString());
                            childNode.SetAttribute("TaxRate", taxrate.ToString());
                        }
                        else
                        {
                            taxrate = 0;
                        }
                    }
                    else
                    {
 
                    }

                }
                RootNode.AppendChild(childNode);

            }

        }
        XMLD = xmldoc.OuterXml;
        return XMLD;

    }
    protected void txtquantity_TextChanged(object sender, EventArgs e)
    {
        TextBox txtquantity = (TextBox)sender as TextBox;
        if (txtquantity.Text != "")
        {
            int qty = Convert.ToInt32(txtquantity.Text);
            RepeaterItem index = txtquantity.NamingContainer as RepeaterItem;
            int no = index.ItemIndex;
            Label PID = (Label)StateGrid.Items[no].FindControl("lblpid");
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(PID.Text), "QuantityInStock");
            if (avaible > 0)
            {

                if (qty > avaible)
                {
                    lblMsg.Text = "Sorry !!! Only " + avaible.ToString() + " quantity is available in stock";
                    txtquantity.Focus();
                    return;
                }
            }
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

    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            DropDownList ddunit = (DropDownList)e.Item.FindControl("ddunit");
            string unitst = "select uid,U_code,U_contains,Show=U_code+'('+U_contains+' Pieces'+')' from unit_master where u_active=1 order by uid";
            DataTable dtunit = objdut.GetDataTable(unitst);
            if (dtunit.Rows.Count > 0)
            {
                ddunit.DataSource = dtunit;
                ddunit.DataTextField = "U_code";
                ddunit.DataValueField = "uid";
                ddunit.DataBind();
                ddunit.Items.Insert(0, "- Select Unit -");
            }
            Label PID = (Label)e.Item.FindControl("lblpid");
            TextBox lblQTY = (TextBox)e.Item.FindControl("lblQTY");
            CheckBox chkbxstatus = (CheckBox)e.Item.FindControl("chkbxstatus");
        }

    }
    protected void ddbranch_SelectedIndexChanged(object sender, EventArgs e)
    {

        StateGrid.DataSource = null;
        StateGrid.DataBind();
        if (ddbranch.SelectedIndex > 0)
        {
            if (ddTware.SelectedIndex > 0 && ddbranch.SelectedIndex > 0)
            {
                int sourseSID = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
                int ToSID = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + ddbranch.SelectedValue + "").ToString());
                if (sourseSID != ToSID)
                {
                   
                    lblstatetsnmessage.Visible = true;
                    lblstatetsnmessage.Text = "(Inter State Transfer)";
                    cform.Checked = true;
                    ddtax.SelectedValue = objdut.GetScalar("select ptcid from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type in ('TO','Product sell')) and class='CST' order by class").ToString();
                    ddtax.Enabled = false;
                    //cform.Enabled = false;
                }
                else
                {
                    lblstatetsnmessage.Visible = false;
                    cform.Checked = false;
                    ddtax.Enabled = false;
                    ddtax.SelectedValue = objdut.GetScalar("select ptcid from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type in ('TO','Product sell')) and class='VAT' order by class").ToString();
                    ddtax.Enabled = false;
                }
            }

            string query = "select b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and isnull(franchisee,0)=1 and b.brid=" + ddbranch.SelectedValue + "";
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                lblbaranchc.Text = dt.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dt.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dt.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dt.Rows[0]["Address"].ToString();
            }

            bindAmountofPDP(Convert.ToInt32(ddbranch.SelectedValue));

        }
        else
        {
            txtbillingaddress.Text = "N/A";
            lblbaranchc.Text = "N/A";
            lblbranchmobile.Text = "N/A";
            lblbranchEmail.Text = "N/A";
            lblbranchAddress.Text = "N/A";
        }

    }
    protected void bindAmountofPDP(int brid)
    {
        try
        {
            string pdpType = "";
            CurrentInventory obLgbalace = new CurrentInventory();
            DateTime dateFrom = new DateTime();
            DateTime dateTo = new DateTime();
            dateFrom = Convert.ToDateTime("1900-01-01");
            dateTo = Convert.ToDateTime("1900-01-01");
            // PDP Type
            pdpType = objdut.GetScalar("select PDP=case when franchisee=0 then 'PDP-B' when franchisee=1 then 'PDP-F' else 'Kavirr-WH' end from branch_master where brid=" + brid + "").ToString();
            // Credit Value
            lblcredit.Text = string.Format("{0:f}", objdut.GetScalar("select isnull(CreditValue,0) from branch_master where brid=" + brid + ""));
            // F-Sucurity
            //DataTable dtsecurity = obLgbalace.getLedgerAccount(Convert.ToInt64(brid), Convert.ToInt64(brid), "F-Security", pdpType, Convert.ToInt32(1), Convert.ToDateTime(dateFrom), Convert.ToDateTime(dateTo));

            // DataTable dtsecurity = obLgbalace.getLedgerAccount(Convert.ToInt64(brid), Convert.ToInt64(brid), "Availablebalance", pdpType, Convert.ToInt32(1), Convert.ToDateTime(dateFrom), Convert.ToDateTime(dateTo));
            lbldeposit.Text = string.Format("{0:f}", objdut.GetScalar("select isnull(sum(Credit),0) from Company_account where HEAD in ('Payment','LB-Payment') and  PartyID=" + brid + " and trStatus =1"));
            // LB-Purchase
            // DataTable dtLBPurchase = obLgbalace.getLedgerAccount(Convert.ToInt64(brid), Convert.ToInt64(brid), "LB-Purchase", pdpType, Convert.ToInt32(1), Convert.ToDateTime(dateFrom), Convert.ToDateTime(dateTo));
            //lnkbtLBPInvoice.Text = "Rs. " + string.Format("{0:f}", dtLBPurchase.Rows[0]["Debit"]);
            // Purchase
            // DataTable dtPurchase = obLgbalace.getLedgerAccount(Convert.ToInt64(brid), Convert.ToInt64(brid), "Purchase", pdpType, Convert.ToInt32(1), Convert.ToDateTime(dateFrom), Convert.ToDateTime(dateTo));
            lbltoamount.Text = string.Format("{0:f}", objdut.GetScalar("select isnull( sum(debit),0) from Company_account where PartyID=" + brid + " and head in ('LB-Purchase','Purchase') and  trStatus =1"));


            lblbalance.Text = string.Format("{0:f}", (Convert.ToDecimal(lblcredit.Text) + Convert.ToDecimal(lbldeposit.Text)) - (Convert.ToDecimal(lbltoamount.Text)));


        }
        catch
        { }
    }
    protected void ddTware_SelectedIndexChanged(object sender, EventArgs e)
    {
        StateGrid.DataSource = null;
        StateGrid.DataBind();

        if (ddTware.SelectedIndex > 0)
        {
            bindBranch();

            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,city c where w.distid=c.CTID and  w.brid=" + ddTware.SelectedValue + " and w.SID=s.SID");
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblwarenameT.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblwaremobileT.Text = dtwarehouseInfo.Rows[0]["mobileno"].ToString();
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["statename"].ToString() + "," + dtwarehouseInfo.Rows[0]["Cityname"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString() + "," + dtwarehouseInfo.Rows[0]["brAddress"].ToString();
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                bindunit();
                ViewState["stateidofCsgner"] = dtwarehouseInfo.Rows[0]["sid"].ToString();
            }
        }
        else
        {
            StateGrid.DataSource = null;
            StateGrid.DataBind();
            lblwarenameT.Text = "N/A";
            lblwaremobileT.Text = "N/A";
            lblwareHaddressT.Text = "N/A";
            lblwareemailT.Text = "N/A";
        }
    }


    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {



        if (ddlunittype.SelectedIndex == 0)
        {
            ddlunittype.Focus();
            Label1.Text = "Please Select Unit Type!";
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
    }
    protected void Clearfield()
    {
        txtskuno.Text = "";
        ddlunittype.SelectedIndex = 0;
        txtprodname.Text = "";
        txtquantity.Text = "0";
        txtavqty.Text = "0";
        txtmargin.Text = "0";
        txtmrpshow.Text = "0";
        txtbarcode.Text = "";
    }
    protected void showDetails()
    {
        totalmrp = 0;
        totalhandling = 0;
        int TransferStateId = 0;
        int TransToStateID = 0;

        TransToStateID = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddbranch.SelectedValue + "").ToString());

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
            //if (cform.Checked != true)
            //{
            //if (checkrow.Checked == true)
            //{
            decimal taxrate1 = 0;
            totalmrp = totalmrp + (Convert.ToDecimal(lblfb.Text) * Convert.ToDecimal(txtQTY.Text));
            if (ddtax.SelectedIndex > 0)
            {
                if (ddtax.SelectedItem.Text == "VAT")
                {
                    if (ddTware.SelectedIndex > 0)
                    {
                        TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
                        int count = 0;
                        count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid in (" + TransferStateId + ",0) and ptcid=" + lblptcid.Text + "  and isActive=1 ").ToString());
                        if (count > 0)
                        {
                            string TaxamountNrate = objdut.GetScalar("select dbo.UDF_getTaxAmountNRate(" + lblpid.Text + "," + TransferStateId + "," + lblfb.Text + ")").ToString();
                            if (TaxamountNrate != "0.00,0.00")
                            {
                                string[] strrate = TaxamountNrate.Split(',');
                                taxrate1 = Convert.ToDecimal(strrate[1].ToString());
                            }
                            else
                            {

                                taxrate1 = 0;
                            }
                            taxrate = taxrate + Convert.ToDecimal(txtQTY.Text) * ((Convert.ToDecimal(lblfb.Text) * taxrate1) / 100);
                        }
                        else
                        {
                            taxrate = taxrate + 0;
                        }
                        showTaxType.Text = ddtax.SelectedItem.Text.Trim() + " " + string.Format("{0:f}", taxrate1) + "%";
                    }

                    totaltaxamount = taxrate;
                    lblTax.Text = String.Format("{0:f}", totaltaxamount);
                    //taxrate = Convert.ToDecimal("select rate from taxrate where stateid= and ptcid= and comoid= and isActive=1 ");
                }
                else
                {
                    if (ddTware.SelectedIndex > 0)
                    {
                        TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());

                        int count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where isactive=1 and ptcid=" + ddtax.SelectedValue + " and stateid in (" + TransferStateId + ",0) "));
                        if (count > 0)
                        {
                            taxrate1 = Convert.ToDecimal(objdut.GetScalar("select isnull(Rate,0) from taxrate where isactive=1 and ptcid=" + ddtax.SelectedValue + " and stateid in(" + TransferStateId + ",0)").ToString());
                            taxrate = taxrate + Convert.ToDecimal(txtQTY.Text) * ((Convert.ToDecimal(lblfb.Text) * taxrate1) / 100);
                        }
                        else
                        {
                            taxrate = 0;
                        }
                        showTaxType.Text = "N/A";// ddtax.SelectedItem.Text.Trim() + " " + string.Format("{0:f}", taxrate1) + "%";
                    }
                }
            }

            //}
            totaltaxamount = taxrate;
            // }
            totaltaxamount = 0;
            lblTax.Text = String.Format("{0:f}", totaltaxamount);
            // lblSubT.Text = totalmrp.ToString();
            lblSubT.Text = string.Format("{0:f}", totalmrp);




            decimal adjustamount = Convert.ToDecimal(lbladjust.Text);

            decimal diamount = (Convert.ToDecimal(lblSubT.Text) * Convert.ToDecimal(txtdiscount.Text)) / 100;
            lblDiscount.Text = diamount.ToString();




            lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) - Convert.ToDecimal(lblDiscount.Text)).ToString();


            if (ViewState["adjustTp"] != null)
            {

                if (ViewState["adjustTp"].ToString() == "P")
                {
                    gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
                    gtotal = (gtotal + adjustamount);
                    if (gtotal <= 0)
                    {
                        lblGT.Text = String.Format("{0:f}", 0);
                    }
                    else
                    {
                        lblGT.Text = String.Format("{0:f}", gtotal);
                    }
                }
                else
                {

                    gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
                    gtotal = (gtotal - adjustamount);
                    if (gtotal <= 0)
                    {
                        lblGT.Text = String.Format("{0:f}", 0);
                    }
                    else
                    {
                        lblGT.Text = String.Format("{0:f}", gtotal);
                    }
                }
            }
            else
            {
                gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
                lblGT.Text = String.Format("{0:f}", gtotal);
            }
        }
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
            dt.Columns.Add("DMARGIN", typeof(decimal));
            //dt.Columns.Add("MARGINAmount", typeof(decimal));

            dt.Columns.Add("requestQTY", typeof(Int32));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("PTCID", typeof(Int32));
            dt.Columns.Add("COMOID", typeof(Int32));

            ViewState["pDATA"] = dt;
        }

        dt = (DataTable)ViewState["pDATA"];

        int rowcount = dt.Rows.Count;

        TABFOOTER.Visible = true;
        dt2 = dt;
        int countp = 0;
        tblStateGrid.Visible = true;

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
                DataTable dtpdetails = objdut.GetDataTable("select p.commodity_id,p.PTCID,p.Pname,p.pcode,p.companydiscount,p.directdiscount,(p.MRP-(p.MRP*p.directDiscount/100)) as OfferPrice,DP=((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))) ,FP=(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))))-(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100)))*p.dmargin/100),p.Pid,P.DMARGIN,P.MRP from product_master p where p.pid=" + ViewState["pid"].ToString() + " and p.pActive=1");
                if (dtpdetails.Rows.Count > 0)
                {
                    DataRow newrow = dt.NewRow();
                    rowcount = rowcount + 1;

                    newrow["SNo"] = rowcount;
                    newrow["pname"] = dtpdetails.Rows[0]["pname"].ToString();
                    newrow["pCode"] = dtpdetails.Rows[0]["pCode"].ToString();
                    newrow["MRP"] = dtpdetails.Rows[0]["MRP"].ToString();
                    newrow["OfferPrice"] = dtpdetails.Rows[0]["OfferPrice"].ToString();
                    newrow["DP"] = dtpdetails.Rows[0]["DP"].ToString();
                    newrow["FP"] = dtpdetails.Rows[0]["FP"].ToString();
                    newrow["DMARGIN"] = dtpdetails.Rows[0]["DMARGIN"].ToString();
                    // newrow["MARGINAmount"] = dtpdetails.Rows[0]["MARGINAmount"].ToString();

                    newrow["requestQTY"] = txtquantity.Text.Trim();
                    newrow["pid"] = dtpdetails.Rows[0]["pid"].ToString();
                    newrow["PTCID"] = dtpdetails.Rows[0]["PTCID"].ToString();
                    newrow["COMOID"] = dtpdetails.Rows[0]["Commodity_ID"].ToString();
                    dt.Rows.Add(newrow);
                    dt.AcceptChanges();
                    FIELDSET1.Visible = true;
                    ViewState["pDATA"] = dt;
                    StateGrid.DataSource = dt;
                    StateGrid.DataBind();
                }
            }


        }
        else
        {
            DataTable dtpdetails = objdut.GetDataTable("select p.commodity_id,p.PTCID,p.Pname,p.pcode,p.companydiscount,p.directdiscount,(p.MRP-(p.MRP*p.directDiscount/100)) as OfferPrice,DP=((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))) ,FP=(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))))-(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100)))*p.dmargin/100),p.Pid,P.DMARGIN,P.MRP from product_master p where p.pid=" + ViewState["pid"].ToString() + " and p.pActive=1");
            if (dtpdetails.Rows.Count > 0)
            {
                DataRow newrow = dt.NewRow();
                rowcount = rowcount + 1;

                newrow["SNo"] = rowcount;
                newrow["pname"] = dtpdetails.Rows[0]["pname"].ToString();
                newrow["pCode"] = dtpdetails.Rows[0]["pCode"].ToString();
                newrow["MRP"] = dtpdetails.Rows[0]["MRP"].ToString();
                newrow["OfferPrice"] = dtpdetails.Rows[0]["OfferPrice"].ToString();
                newrow["DP"] = dtpdetails.Rows[0]["DP"].ToString();
                newrow["FP"] = dtpdetails.Rows[0]["FP"].ToString();
                newrow["DMARGIN"] = dtpdetails.Rows[0]["DMARGIN"].ToString();
                //newrow["MARGINAmount"] = dtpdetails.Rows[0]["MARGINAmount"].ToString();

                newrow["requestQTY"] = txtquantity.Text.Trim();
                newrow["pid"] = dtpdetails.Rows[0]["pid"].ToString();
                newrow["PTCID"] = dtpdetails.Rows[0]["PTCID"].ToString();
                newrow["COMOID"] = dtpdetails.Rows[0]["Commodity_ID"].ToString();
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
    protected void ddlFromID_SelectedIndexChanged(object sender, EventArgs e)
    {
        StateGrid.DataSource = null;
        StateGrid.DataBind();
        txtbillingaddress.Text = "N/A";
        lblbaranchc.Text = "N/A";
        lblbranchmobile.Text = "N/A";
        lblbranchEmail.Text = "N/A";
        lblbranchAddress.Text = "N/A";

        lblwarenameT.Text = "N/A";
        lblwaremobileT.Text = "N/A";
        lblwareemailT.Text = "N/A";
        lblwareHaddressT.Text = "N/A";


        if (ddlFromID.SelectedIndex > 0)
        {
            bindwarehouse(ddlFromID.SelectedValue.ToString());
        }

    }

    protected void txtbarcode_TextChanged1(object sender, EventArgs e)
    {
        string BARCODESub;

        int a = txtbarcode.Text.Trim().IndexOf('|');
        if (a > -1)
        {
            BARCODESub = txtbarcode.Text.Trim().Substring(2, a - 2);
            txtbarcode.Text = BARCODESub;
        }
        string strp = "Select  pid,Dmargin,MRP,pname,barcode,pcode from product_master where Barcode='" + txtbarcode.Text.Trim() + "'";
        DataTable dtpdetails = objdut.GetDataTable(strp);
        if (dtpdetails.Rows.Count > 0)
        {
            ViewState["pid"] = dtpdetails.Rows[0]["pid"].ToString();

            txtmargin.Text = string.Format("{0:f}", dtpdetails.Rows[0]["Dmargin"]);
            txtmrpshow.Text = string.Format("{0:f}", dtpdetails.Rows[0]["MRP"]);
            txtprodname.Text = dtpdetails.Rows[0]["pname"].ToString();
            txtbarcode.Text = dtpdetails.Rows[0]["barcode"].ToString();
            txtskuno.Text = dtpdetails.Rows[0]["pcode"].ToString();
            txtavqty.Text = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(dtpdetails.Rows[0]["pid"].ToString()), "QuantityInStock").ToString();
            txtquantity.Text = "0";
            ddlunittype.SelectedValue = "1";
        }

    }
    protected void txtprodname_TextChanged1(object sender, EventArgs e)
    {
        string spPname;

        int a = txtprodname.Text.IndexOf('|');
        if (a > -1)
        {
            spPname = txtprodname.Text.Substring(2, a - 2);
            txtprodname.Text = spPname;
        }
        string strp = "Select  pid,Dmargin,MRP,pcode,barcode,pname from product_master where Pname='" + txtprodname.Text.Trim() + "'";
        DataTable dtpdetails = objdut.GetDataTable(strp);
        if (dtpdetails.Rows.Count > 0)
        {
            ViewState["pid"] = dtpdetails.Rows[0]["pid"].ToString();

            txtmargin.Text = string.Format("{0:f}", dtpdetails.Rows[0]["Dmargin"]);
            txtmrpshow.Text = string.Format("{0:f}", dtpdetails.Rows[0]["MRP"]);
            txtprodname.Text = dtpdetails.Rows[0]["pname"].ToString();
            txtbarcode.Text = dtpdetails.Rows[0]["barcode"].ToString();
            txtskuno.Text = dtpdetails.Rows[0]["pcode"].ToString();
            txtavqty.Text = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(dtpdetails.Rows[0]["pid"].ToString()), "QuantityInStock").ToString();
            txtquantity.Text = "0";
            ddlunittype.SelectedValue = "1";
        }
    }
    protected void txtskuno_TextChanged(object sender, EventArgs e)
    {
        string spSKUNO;

        int a = txtskuno.Text.Trim().IndexOf('|');
        if (a > -1)
        {
            spSKUNO = txtskuno.Text.Trim().Substring(2, a - 2);
            txtskuno.Text = spSKUNO;
        }
        string strp = "Select  pid,Dmargin,MRP,pcode,pname,barcode  from product_master where pcode='" + txtskuno.Text.Trim() + "'";
        DataTable dtpdetails = objdut.GetDataTable(strp);
        if (dtpdetails.Rows.Count > 0)
        {
            ViewState["pid"] = dtpdetails.Rows[0]["pid"].ToString();

            txtmargin.Text = string.Format("{0:f}", dtpdetails.Rows[0]["Dmargin"]);
            txtmrpshow.Text = string.Format("{0:f}", dtpdetails.Rows[0]["MRP"]);
            txtprodname.Text = dtpdetails.Rows[0]["pname"].ToString();
            txtbarcode.Text = dtpdetails.Rows[0]["barcode"].ToString();
            txtskuno.Text = dtpdetails.Rows[0]["pcode"].ToString();
            txtavqty.Text = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(dtpdetails.Rows[0]["pid"].ToString()), "QuantityInStock").ToString();
            txtquantity.Text = "0";
            ddlunittype.SelectedValue = "1";
        }
    }
    protected void repeter1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpoid = (Label)e.Item.FindControl("lblpoid");
            Label lblinvoice = (Label)e.Item.FindControl("lblinvoice");
           // Label lblnote = (Label)e.Item.FindControl("lblnote");
            Label lblItemQty = (Label)e.Item.FindControl("lblItemQty");
            Label lblQTY = (Label)e.Item.FindControl("lblQTY");
            Label lblstatus = (Label)e.Item.FindControl("lblstatus");

            HtmlAnchor grdAnchor = (HtmlAnchor)e.Item.FindControl("grdAnchor");
            int checkShippment = Convert.ToInt32(objdut.GetScalar("select count(*) from re_de_note where poid=" + lblpoid.Text + "  and Note_Type='TIN'").ToString());
            if (checkShippment > 0)
            {
                DataTable shpdata = objdut.GetDataTable("select re.Re_de_ID,re.NoteCode,re.InvoiceNo,itemQTy=(select count(*) from re_de_note_details red where red.re_de_id=re.re_de_id),noOfQTy=(select sum(red.qty) from re_de_note_details red where red.re_de_id=re.re_de_id) from re_de_note re where  re.poid=" + lblpoid.Text + "  and re.Note_Type='TIN' ");
                if (shpdata.Rows.Count > 0)
                {
                    //lblItemQty.Text = shpdata.Rows[0]["itemQTy"].ToString();
                    //lblQTY.Text = shpdata.Rows[0]["noOfQTy"].ToString();
                    lblinvoice.Text = "GET INVOICES";// shpdata.Rows[0]["InvoiceNo"].ToString();
                    //lblnote.Text = shpdata.Rows[0]["NoteCode"].ToString();
                    grdAnchor.Attributes["href"] = "getInvoice.aspx?id=" + lblpoid.Text;
                }
            }
            else
            {
                lblinvoice.Text ="N/A";
               // lblnote.Text = "N/A";
                grdAnchor.Attributes.Clear();
            }
        }
    }
    protected void txtQTY_TextChanged(object sender, EventArgs e)
    {
        TextBox txtQTY = (TextBox)sender;
        RepeaterItem indexItem = ((RepeaterItem)((TextBox)sender).NamingContainer);
        int index = indexItem.ItemIndex;
        Label lblfb = (Label)StateGrid.Items[index].FindControl("lblfp");
        Label lblrowMRP = (Label)StateGrid.Items[index].FindControl("lblrowMRP");
        CheckBox checkrow = (CheckBox)StateGrid.Items[index].FindControl("checkrow");
        if (txtQTY.Text != "" && txtQTY.Text != "0")
        {
            checkrow.Checked = true;
            lblrowMRP.Text = (Convert.ToInt32(txtQTY.Text) * Convert.ToDecimal(lblfb.Text)).ToString();
            showDetails();
        }
        else
        {
            if (txtQTY.Text == "")
                txtQTY.Text = "0";
            checkrow.Checked = false;
            showDetails();
            lblMsg.Text = "Enter valid quantity !";
        }

    }
    protected void txtdiscount_TextChanged(object sender, EventArgs e)
    {
        //if (txtdiscount.Text != "0" && txtdiscount.Text != "")
        //{
        showDetails();
        //}
    }
    protected void ddtax_SelectedIndexChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void lblhandling_TextChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void txtpriceadjust_TextChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void ddPM_SelectedIndexChanged(object sender, EventArgs e)
    {
        showDetails();
    }
   
    protected void checkrow_CheckedChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void cform_CheckedChanged(object sender, EventArgs e)
    {
        //ddtax.SelectedIndex = 0;
        //ddtax.Enabled = true;
        showDetails();
    }
    protected void repeter1_ItemDataBound1(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpoid = (Label)e.Item.FindControl("lblpoid");
            Label lblinvoice = (Label)e.Item.FindControl("lblinvoice");
            // Label lblnote = (Label)e.Item.FindControl("lblnote");
            Label lblItemQty = (Label)e.Item.FindControl("lblItemQty");
            Label lblQTY = (Label)e.Item.FindControl("lblQTY");
            Label lblstatus = (Label)e.Item.FindControl("lblstatus");

            HtmlAnchor grdAnchor = (HtmlAnchor)e.Item.FindControl("grdAnchor");
            int checkShippment = Convert.ToInt32(objdut.GetScalar("select count(*) from re_de_note where poid=" + lblpoid.Text + "  and Note_Type='TIN'").ToString());
            if (checkShippment > 0)
            {
                DataTable shpdata = objdut.GetDataTable("select re.Re_de_ID,re.NoteCode,re.InvoiceNo,itemQTy=(select count(*) from re_de_note_details red where red.re_de_id=re.re_de_id),noOfQTy=(select sum(red.qty) from re_de_note_details red where red.re_de_id=re.re_de_id) from re_de_note re where  re.poid=" + lblpoid.Text + "  and re.Note_Type='TIN' ");
                if (shpdata.Rows.Count > 0)
                {
                    //lblItemQty.Text = shpdata.Rows[0]["itemQTy"].ToString();
                    //lblQTY.Text = shpdata.Rows[0]["noOfQTy"].ToString();
                    lblinvoice.Text = "GET INVOICES";// shpdata.Rows[0]["InvoiceNo"].ToString();
                    //lblnote.Text = shpdata.Rows[0]["NoteCode"].ToString();
                    grdAnchor.Attributes["href"] = "getInvoice.aspx?id=" + lblpoid.Text;
                }
            }
            else
            {
                lblinvoice.Text = "N/A";
                // lblnote.Text = "N/A";
                grdAnchor.Attributes.Clear();
            }
        }
    }
}