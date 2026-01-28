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
public partial class HO_CNFPurchaseOrder : System.Web.UI.Page
{
    //___________________product List__________________________
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
   
    public static List<string> getproductList(string prefixText, int count, string contextKey)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select top 20 pm.pid,pm.pcode,(pm.Pname+' |(MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp',pm.pname from product_master pm,vendor_product_master sm where pm.pid=sm.pid and sm.active=1 and pm.pActive=1 and pm.pname like + '%' + @SearchText + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0" || contextKey != null)
                {
                    cmdText += " and sm.vid=@vid";
                    cmd.Parameters.AddWithValue("@vid", contextKey);
                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.mrp order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> productnames = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        //productnames.Add(sdr["pcode"].ToString());
                        productnames.Add(AjaxControlToolkit.AutoCompleteExtender.CreateAutoCompleteItem(sdr["pnamemrp"].ToString(), sdr["pid"].ToString()));
                    }
                }
                conn.Close();
                return productnames;
            }
        }
    }

    //____________________________________________________________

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
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.pcode+' || '+pm.pname+' || '+pm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,vendor_product_master  sm where pm.pid=sm.pid and sm.active=1 and pm.pActive=1 and pm.pcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {

                    cmdText += " and sm.vid=@vid";
                    cmd.Parameters.AddWithValue("@vid", contextKey);

                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.barcode,pm.mrp order by pm.pname";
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
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.barcode+' || '+pm.pname+' || '+pm.pcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,vendor_product_master sm where pm.pid=sm.pid and sm.active=1 and pm.pActive=1 and pm.barcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {

                    cmdText += " and sm.vid=@vid";
                    cmd.Parameters.AddWithValue("@vid", contextKey);

                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.barcode,pm.mrp   order by pm.pname";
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
    decimal a = 0;
    decimal b = 0;
    decimal totalvendorcost = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    int vendorid = 0;
    string query = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            HiddenField1.Value = "0";
            Session.Remove("Data");
            this.ViewState["ps"] = 50;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            ddrop();
            bindCompanydetails();
            txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
            tblStateGrid.Visible = false;
            query = "select tu.username,v.vid,v.vname,po.poGeneratedDate,po.poid, po.ponumber,po.remark,po.podate,Amount=isnull(po.GrantAmount,0), Quantity=isnull(po.Qty,0),sstatus=case when POstatus=0 then 'New Order' else osm.sstatus end,(wh.brname+'  ('+ wh.brcode +') ') as 'brname', osm.colorCode from  purchase_order po left outer join orderstatus_master osm on po.postatus=osm.id, vendor_master v,tbluser tu, branch_master wh where po.vid=v.vid and tu.userid=po.Generatedby and wh.brid=po.transferto and isnull(po.reqid,0)=0 and po.transferfrom=0 order by po.poid desc";
            ViewState["query"] = query;

            Table1.Visible = true;
            tbcreate.Visible = false;
            tblpgrid.Visible = false;
        }
    }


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
    protected void ddrop()
    {

        //string sttax = "select taxid,TC_Name,show=TC_Name+'('+convert(varchar,TC_rate)+'%)' from TAX_CATEGORY where active=1 order by TC_Name";
        string vendor = "select ptcid,class from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type='PO') and class in ('VAT','CST') order by class";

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
    protected void tickall_CheckedChanged(object sender, EventArgs e)
    {
        CheckBox chk = (CheckBox)sender;
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            CheckBox check = (CheckBox)ri.FindControl("check");
            if (chk.Checked == true)
                check.Checked = true;
            else
                check.Checked = false;
        }
    }
    protected string Getno()
    {
        ++i;
        return i.ToString();

    }
    protected void txtsameQty_TextChanged(object sender, EventArgs e)
    {
        TextBox txtQTY = (TextBox)sender;
    }
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        if (Request.Form[ddvendor.UniqueID] == "0")
        {
            ddvendor.Focus();
            Label1.Text = "Select Vendor !!";
            return;
        }
        if (Request.Form[ddwarehouse.UniqueID] == "0")
        {
            ddwarehouse.Focus();
            Label1.Text = "Select Ware House !!";
            return;
        }
        if (ddtax.SelectedIndex == 0)
        {
            ddtax.Focus();
            Label1.Text = "Select Tax!";
            return;
        }
        if (ddtax.SelectedItem.Text.Trim() == "CST")
        {
            if (cform.Checked == false)
            {
                cform.Focus();
                Label1.Text = "Please tick C-Form!";
                return;
            }
        }
        if (StateGrid.Items.Count < 0)
        {
            lblMsg.Text = "Enter atleast one product!";
            return;
        }
        //int stateIDforVendor = Convert.ToInt32(objdut.GetScalar("select osid from vendor_master where vid=" + Request.Form[ddvendor.UniqueID] + ""));
        //int stateIDforWare = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + Request.Form[ddwarehouse.UniqueID] + "").ToString());

        //if (stateIDforVendor != stateIDforWare)
        //{
        //    if (cform.Checked == false)
        //    {
        //        lblMsg.Text = "Tick the C-Form!";
        //        cform.Focus();
        //        return;
        //    }
        //}
        if (HiddenField1.Value == "0")
        {
            savedetails();
        }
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
                    parram[1].Value = Convert.ToInt64(Request.Form[ddvendor.UniqueID]);

                    parram[2] = new SqlParameter("@Remark", SqlDbType.VarChar, 500);
                    parram[2].Value = txtremark.Text;

                    parram[3] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[3].Value = noofproduct;

                    parram[4] = new SqlParameter("@Terms", SqlDbType.VarChar, 500);
                    parram[4].Value = txtTerms.Text;

                    parram[5] = new SqlParameter("@requisitioner", SqlDbType.VarChar, 500);
                    parram[5].Value = "";

                    parram[6] = new SqlParameter("@cForm", SqlDbType.Int);
                    if (cform.Checked==true)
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
                    parram[9].Value = txtOrderno.Text;

                    parram[10] = new SqlParameter("@PODate", SqlDbType.DateTime);
                    parram[10].Value = dateformat(txtrequiredby.Text);


                    parram[11] = new SqlParameter("@TransferTo", SqlDbType.BigInt);
                    parram[11].Value = Convert.ToInt64(Request.Form[ddwarehouse.UniqueID]);

                    parram[12] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[12].Direction = ParameterDirection.Output;

                    parram[13] = new SqlParameter("@ProductXML", SqlDbType.VarChar, 8000);
                    parram[13].Value = xmldocument;

                    parram[14] = new SqlParameter("@generatedby", SqlDbType.BigInt);
                    parram[14].Value = Convert.ToInt64(Session["UserID"].ToString());

                    parram[15] = new SqlParameter("@POAmount", SqlDbType.Money);
                    parram[15].Value = Convert.ToDouble(lblSubT.Text);

                    parram[16] = new SqlParameter("@TaxID", SqlDbType.Int);
                    if (ddtax.SelectedIndex > 0)
                    {
                        parram[16].Value = Convert.ToInt32(ddtax.SelectedValue);
                    }
                    else
                    {
                        parram[16].Value = 0;
                    }
                    parram[17] = new SqlParameter("@DisAmount", SqlDbType.Money);
                    parram[17].Value = Convert.ToDouble(txtdiscount.Text);

                    parram[18] = new SqlParameter("@TotalNet", SqlDbType.Money);
                    parram[18].Value = Convert.ToDouble(lbltotalnet.Text);

                    parram[19] = new SqlParameter("@HandlingAmount", SqlDbType.Money);
                    parram[19].Value = Convert.ToDouble(lblhandling.Text);

                    parram[20] = new SqlParameter("@AdjustAmount", SqlDbType.Money);
                    parram[21] = new SqlParameter("@AdjustType", SqlDbType.Char);

                    if (txtpriceadjust.Text != "")
                    {
                        parram[20].Value = Convert.ToDouble(txtpriceadjust.Text);
                        if (ViewState["adjustTp"] != null)
                        {
                            parram[21].Value = ViewState["adjustTp"].ToString();
                        }
                        else
                        {
                            parram[21].Value = 'N';
                        }
                    }
                    else
                    {
                        parram[20].Value = 0;
                        parram[21].Value = 'N';
                    }
                    parram[22] = new SqlParameter("@GrantAmount", SqlDbType.Money);
                    parram[22].Value = Convert.ToDouble(lblGT.Text);

                    parram[23] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 25);
                    parram[23].Value = Request.UserHostAddress.ToString();

                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Purchase Order Successfully Generated.";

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
        if (txtOrderno.Text == "")
        {
            lblMsg.Text = "Enter Order No. !";
            Label1.Text = "Enter Order No. !";
            txtOrderno.Focus();
            return false;
        }
        if (ddvendor.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Vendor !";
            ddvendor.Focus();
            return false;
        }
        if (ddwarehouse.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Ware House !";
            Label1.Text = "Select Ware House !";
            ddwarehouse.Focus();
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
        decimal taxrate1 = 0;
        int stateIDforVendor = Convert.ToInt32(objdut.GetScalar("select oSID from vendor_master where vid=" + Request.Form[ddvendor.UniqueID] + "").ToString());
        int stateIDforWare = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + Request.Form[ddwarehouse.UniqueID] + "").ToString());


        foreach (RepeaterItem ri in StateGrid.Items)
        {
            noofproduct = noofproduct + 1;
            Label lbltaxHead = (Label)ri.FindControl("lbltaxHead");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            TextBox lblQTY = (TextBox)ri.FindControl("lblQTY");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblunitid = (Label)ri.FindControl("lblunitid");
            Label lblVCost = (Label)ri.FindControl("lblVCost");
            Label lblHandCharge = (Label)ri.FindControl("lblHandCharge");
            if (lblQTY.Text != "" && lblQTY.Text != "0")
            {
                XmlElement childNode = xmldoc.CreateElement("Order");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UnitPrice", lblVCost.Text);
                if (ddtax.SelectedIndex > 0)
                {
                    if (ddtax.SelectedItem.ToString() == "CST")
                    {
                        childNode.SetAttribute("TaxName", ddtax.SelectedItem.ToString());
                        int count =Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where isactive=1 and ptcid=" + ddtax.SelectedValue + " and stateid in(" + stateIDforVendor + ",0)  ").ToString());
                        if (count > 0)
                        {
                            taxrate1 = Convert.ToDecimal(objdut.GetScalar("select isnull(Rate,0) from taxrate where isactive=1 and ptcid=" + ddtax.SelectedValue + "  and stateid in(" + stateIDforVendor + ",0) order by stateid").ToString());
                           // childNode.SetAttribute("Taxrate", taxrate1.ToString());
                        }
                        else
                        {
                            taxrate1 = 2;
                            
                        }
                        childNode.SetAttribute("Taxrate", "0");

                    }
                    else
                    {
                        //childNode.SetAttribute("TaxName", lbltaxHead.Text);
                        childNode.SetAttribute("TaxName", ddtax.SelectedItem.ToString());
                        string TaxamountNrate = objdut.GetScalar("select dbo.UDF_getTaxAmountNRate(" + lblpid.Text + "," + stateIDforVendor + "," + lblVCost.Text + ")").ToString();
                        if (TaxamountNrate != "0.00,0.00")
                        {
                            string[] strrate = TaxamountNrate.Split(',');
                            taxrate = Convert.ToDecimal(strrate[1].ToString());
                        }
                        else
                        {

                            taxrate = 0;
                        }
                        childNode.SetAttribute("Taxrate", taxrate.ToString());
                    }
                }
                else
                {
                    childNode.SetAttribute("TaxName", "");
                    childNode.SetAttribute("Taxrate", 0.ToString());
                }
                childNode.SetAttribute("Qty", lblQTY.Text);
                childNode.SetAttribute("UID", lblunitid.Text);
                childNode.SetAttribute("HC", lblHandCharge.Text);
                RootNode.AppendChild(childNode);
            }
        }


        XMLD = xmldoc.OuterXml;
        return XMLD;

    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("PurchaseOrder.aspx");
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        if (Request.Form[ddvendor.UniqueID] == "0")
        {
            ddvendor.Focus();
            Label1.Text = "Select Vendor !!";
            return;
        }
        if (Request.Form[ddwarehouse.UniqueID] == "0")
        {
            ddwarehouse.Focus();
            Label1.Text = "Select Ware House !!";
            return;
        }
        decimal VC = 0;
        if (!decimal.TryParse(txtVC.Text, out VC))
        {
            txtsameQty.Focus();
            Label1.Text = "Enter valid vendor rate!";
            return;
        }
        int stateIDforVendor = Convert.ToInt32(objdut.GetScalar("select osid from vendor_master where vid=" + Request.Form[ddvendor.UniqueID] + ""));
        int stateIDforWare = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + Request.Form[ddwarehouse.UniqueID] + "").ToString());

        if (stateIDforVendor != stateIDforWare)
        {
            cform.Checked = true;
        }

        int count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where isactive=1 and stateid in (" + stateIDforVendor + ",0)"));
        if (count == 0)
        {
            ddvendor.Focus();
            Label1.Text = "Tax rate is not defined!!";
            return;
        }
        if (txtsameQty.Text == "")
        {
            txtsameQty.Focus();
            Label1.Text = "Enter the Product Quantity!!";
            return;
        }
        else
        {
            if (Convert.ToInt32(txtsameQty.Text) == 0)
            {
                txtsameQty.Focus();
                Label1.Text = "Enter the Product Quantity!!";
                return;
            }
            bindgridview();
            showtable(1);
            txtsameQty.Text = "0";
            txtskuno.Text = "";
            txtProductname.Text = "";
            txtbarcode.Text = "";
            txtVC.Text = "";
        }

    }
    private void bindgridview()
    {
        int a;
        taxrate = 0;
        if (!int.TryParse(txtsameQty.Text, out a))
        {
            return;
        }
        if (int.Parse(txtsameQty.Text) <= 0)
        {
            return;
        }

        if (Session["Data"] == null)
        {

            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("pname", typeof(string));

            dt.Columns.Add("vendorcost", typeof(decimal));
            dt.Columns.Add("commission", typeof(decimal));
            dt.Columns.Add("handlingcharge", typeof(decimal));
            dt.Columns.Add("UID", typeof(string));
            dt.Columns.Add("UnitType", typeof(string));
            dt.Columns.Add("Qty", typeof(string));
            dt.Columns.Add("TotalHandling", typeof(decimal));
            dt.Columns.Add("TotalVcost", typeof(decimal));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("TAXHEAD", typeof(string));
            dt.Columns.Add("RATE", typeof(decimal));
            Session["Data"] = dt;
        }

        int stateIDforVendor = Convert.ToInt32(objdut.GetScalar("select osid from vendor_master where vid=" + Request.Form[ddvendor.UniqueID] + ""));
        int stateIDforWare = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + Request.Form[ddwarehouse.UniqueID] + "").ToString());

        if (stateIDforVendor == stateIDforWare)
        {
            ddtax.SelectedValue = objdut.GetScalar("select ptcid from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type='PO') and class='VAT' order by class").ToString();
            ddtax.Enabled = false;
        }
        else
        {
            ddtax.SelectedValue = objdut.GetScalar("select ptcid from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type='PO') and class='CST' order by class").ToString();
            ddtax.Enabled = false;
        }

        dt = (DataTable)Session["Data"];

        int rowcount = dt.Rows.Count;

        int countp = 0;

        dt2 = dt;
        tblStateGrid.Visible = true;

        if (dt2.Rows.Count > 0)
        {
            for (int i = 0; i < dt2.Rows.Count; i++)
            {
                if (txtProductname.Text != "")
                {
                    if (txtProductname.Text.Trim() == dt2.Rows[i]["pname"].ToString())
                    {
                        countp = 1;
                    }
                }
            }
            if (countp == 0)
            {
                taxrate = 0;
                DataRow newrow = dt.NewRow();
                rowcount = rowcount + 1;
                newrow["SNo"] = rowcount;
                newrow["pname"] = txtProductname.Text;
                newrow["vendorcost"] = txtVC.Text;
                newrow["commission"] = "0";
                newrow["handlingcharge"] = "0";
                newrow["UID"] = "1";
                newrow["UnitType"] = "Peice";
                newrow["Qty"] = txtsameQty.Text;
                newrow["TotalHandling"] = "0";
                newrow["TotalVcost"] = (Convert.ToDecimal(txtVC.Text.Trim()) * Convert.ToInt32(txtsameQty.Text.Trim()));
                Int64 pid = Convert.ToInt64(objdut.GetScalar("select pid from product_master where pcode='" + txtskuno.Text.Trim() + "' and pActive=1"));
                newrow["pid"] = pid;
                string TaxamountNrate = objdut.GetScalar("select dbo.UDF_getTaxAmountNRate(" + pid + "," + stateIDforVendor + "," + txtVC.Text + ")").ToString();
                if (TaxamountNrate != "0.00,0.00")
                {
                    string[] strrate = TaxamountNrate.Split(',');
                    taxrate = Convert.ToDecimal(strrate[0].ToString());
                }
                else
                {

                    taxrate = 0;
                }
                newrow["TAXHEAD"] = ddtax.SelectedItem.ToString();
                newrow["RATE"] = taxrate;
                dt.Rows.Add(newrow);
                dt.AcceptChanges();
                Session["Data"] = dt;
                StateGrid.DataSource = dt;
                StateGrid.DataBind();

            }
            else
            {
                Session["Data"] = dt;
                StateGrid.DataSource = dt;
                StateGrid.DataBind();
            }

        }
        else
        {
            taxrate = 0;
            DataRow newrow = dt.NewRow();
            rowcount = rowcount + 1;
            newrow["SNo"] = rowcount;
            newrow["pname"] = txtProductname.Text;
            newrow["vendorcost"] = txtVC.Text;
            newrow["commission"] = "0";
            newrow["handlingcharge"] = "0";
            newrow["UID"] = "1";
            newrow["UnitType"] = "Peice";
            newrow["Qty"] = txtsameQty.Text;
            newrow["TotalHandling"] = "0";
            newrow["TotalVcost"] = (Convert.ToDecimal(txtVC.Text.Trim()) * Convert.ToInt32(txtsameQty.Text.Trim()));
            Int64 pid = Convert.ToInt64(objdut.GetScalar("select pid from product_master where pcode='" + txtskuno.Text.Trim() + "'"));
            newrow["pid"] = pid;
            string TaxamountNrate = objdut.GetScalar("select dbo.UDF_getTaxAmountNRate(" + pid + "," + stateIDforVendor + "," + txtVC.Text + ")").ToString();
            if (TaxamountNrate != "0.00,0.00")
            {
                string[] strrate = TaxamountNrate.Split(',');
                taxrate = Convert.ToDecimal(strrate[1].ToString());
            }
            else
            {

                taxrate = 0;
            }
            newrow["TAXHEAD"] ="VAT";
            newrow["RATE"] = taxrate;
            dt.Rows.Add(newrow);
            dt.AcceptChanges();
            Session["Data"] = dt;
            StateGrid.DataSource = dt;
            StateGrid.DataBind();
        }
    }
   
    protected void tbcreate_Click(object sender, ImageClickEventArgs e)
    {
        Table1.Visible = true;
        tbcreate.Visible = false;
        tblpgrid.Visible = false;
    }
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            // lblAddtolist.Text = "data has been deleted!!";
            DataTable dt = (DataTable)Session["Data"];
            dt.Rows[i].Delete();
            dt.AcceptChanges();
            //Session["i"] = (int)Session["i"] - 1;
            Session["data"] = dt;
            dt2 = dt;
            if (dt.Rows.Count > 0)
            {
                StateGrid.DataSource = dt;
                StateGrid.DataBind();
                showtable(1);
            }
            else
            {
                StateGrid.Visible = false;
                tblStateGrid.Visible = false;
            }
            if (StateGrid.Items.Count < 1)
            {
                Session["Data"] = null;
            }
        }
    }

    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lbltotaovencost = (Label)e.Item.FindControl("lbltotaovencost");
            Label lblHandCharge = (Label)e.Item.FindControl("lblHandCharge");
            decimal handlingrate = Convert.ToDecimal(lblHandCharge.Text);
            Label lblQTY = (Label)e.Item.FindControl("lblQTY");
            Label lblVCost = (Label)e.Item.FindControl("lblVCost");
            Label lbltotalhandingc = (Label)e.Item.FindControl("lbltotalhandingc");
            decimal totalvendorcost = Convert.ToDecimal(lblVCost.Text) * Convert.ToDecimal(lblQTY.Text);
            lbltotaovencost.Text = string.Format("{0:f}", totalvendorcost);
            decimal totalhandlingcharge = ((totalvendorcost * handlingrate) / 100);
            lbltotalhandingc.Text = string.Format("{0:f}", totalhandlingcharge);
        }
        showtable(1);

    }

    protected void txtdiscount_TextChanged(object sender, EventArgs e)
    {
        showtable(0);
    }
    protected void imageplus_Click(object sender, ImageClickEventArgs e)
    {
        if (txtpriceadjust.Text != "")
        {

            //++
        }
    }
    protected void imageminus_Click(object sender, ImageClickEventArgs e)
    {
        if (txtpriceadjust.Text != "")
        {
            adamountm = Convert.ToDecimal(txtpriceadjust.Text);
            adamountp = 0;
            lbladjust.Text = "(-)" + string.Format("{0:f}", adamountm);
            ViewState["adjustTp"] = "M";
            showtable(0);
            //--
        }
    }


    protected void showtable(int i)
    {
        totalvendorcost = 0;
        totalhandling = 0;

        int stateIDforVendor = Convert.ToInt32(objdut.GetScalar("select osid from vendor_master where vid=" + Request.Form[ddvendor.UniqueID] + ""));
        int stateIDforWare = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + Request.Form[ddwarehouse.UniqueID] + "").ToString());

        ddvendor.Enabled = false;
        ddwarehouse.Enabled = false;
       

        int WHICHWILLBEAPPLICABLE = 0;
        taxrate = 0;
        foreach (RepeaterItem ri in StateGrid.Items)
        {
           
            TextBox lblQTY = (TextBox)ri.FindControl("lblQTY");
            Label lblHandCharge = (Label)ri.FindControl("lblHandCharge");
            Label lblVCost = (Label)ri.FindControl("lblVCost");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label showTaxType = (Label)ri.FindControl("showTaxType");

            Label lbltaxHead = (Label)ri.FindControl("lbltaxHead");

         
            CheckBox chkbxstatus = (CheckBox)ri.FindControl("chkbxstatus");
            totalvendorcost = totalvendorcost + (Convert.ToDecimal(lblVCost.Text) * Convert.ToDecimal(lblQTY.Text));
            totalhandling = totalhandling + (Convert.ToDecimal(lblHandCharge.Text) * Convert.ToDecimal(lblQTY.Text));
            decimal rateshow = 0;

            if (ddtax.SelectedIndex > 0)
            {
                if (ddtax.SelectedItem.Text.Trim() == "CST")
                {
                    int count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where isactive=1 and ptcid=" + ddtax.SelectedValue + " and stateid in (" + stateIDforVendor + ",0) "));
                    if (count > 0)
                    {
                        rateshow = Convert.ToDecimal(objdut.GetScalar("select isnull(Rate,0) from taxrate where isactive=1 and ptcid=" + ddtax.SelectedValue + " and stateid in(" + stateIDforVendor + ",0)").ToString());
                        taxrate = totalvendorcost * rateshow / 100;
                    }
                    else
                    {
                        taxrate = 0;
                    }
                    showTaxType.Text = "N/A";// ddtax.SelectedItem.Text.Trim() + " " + string.Format("{0:f}", rateshow) + "%";
                    taxrate = 0;
                }
                else
                {
                    string TaxamountNrate = objdut.GetScalar("select dbo.UDF_getTaxAmountNRate(" + lblpid.Text + "," + stateIDforVendor + "," + lblVCost.Text + ")").ToString();
                    if (TaxamountNrate != "0.00,00.0")
                    {
                        string[] strrate = TaxamountNrate.Split(',');
                        taxrate = Convert.ToDecimal(strrate[0].ToString());
                        rateshow = Convert.ToDecimal(strrate[1].ToString());
                    }
                    else
                    {

                        taxrate = 0;
                    }
                   // taxrate = taxrate +( Convert.ToDecimal(lblVCost.Text)*(Convert.ToDecimal(lbltaxrate.Text)/100 * Convert.ToDecimal(lblQTY.Text)));
                    taxrate = totalvendorcost * rateshow / 100;
                    WHICHWILLBEAPPLICABLE = 1;
                    showTaxType.Text = ddtax.SelectedItem.Text.Trim() + " " + string.Format("{0:f}", rateshow) + "%";
                }

                
                //taxrate = Convert.ToDecimal(objdut.GetScalar("select TC_rate from tax_category where taxid=" + ddtax.SelectedValue + ""));
            }

            else
            {
                taxrate = 0;
            }


        }
        lbltotalhandlingFooter.Text = totalhandling.ToString();
        lblfootertotal.Text = totalvendorcost.ToString();

        //***********************
        if (i == 1)
        {
            lblhandling.Text = lbltotalhandlingFooter.Text;
        }
        lblSubT.Text = lblfootertotal.Text;
        decimal adjustamount = Convert.ToDecimal(lbladjust.Text);
        if (WHICHWILLBEAPPLICABLE == 0)
        {
            decimal diamount = (Convert.ToDecimal(lblSubT.Text) * Convert.ToDecimal(txtdiscount.Text)) / 100;
            lblDiscount.Text = diamount.ToString();

            totaltaxamount =  taxrate;
            lblTax.Text = String.Format("{0:f}", totaltaxamount);
            lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) - Convert.ToDecimal(lblDiscount.Text)).ToString();
            double subtotal = Convert.ToDouble(lblSubT.Text);
            double discount = Convert.ToDouble(lblDiscount.Text);
            double percentage = (discount * 100) / subtotal;
        }
        else
        {
            decimal diamount = (Convert.ToDecimal(lblSubT.Text) * Convert.ToDecimal(txtdiscount.Text)) / 100;
            lblDiscount.Text = diamount.ToString();
            totaltaxamount =  taxrate;
            //totaltaxamount = (((Convert.ToDecimal(lblSubT.Text) * taxrate)) / 100);
            lblTax.Text = String.Format("{0:f}", totaltaxamount);
            lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) - Convert.ToDecimal(lblDiscount.Text)).ToString();
            double subtotal = Convert.ToDouble(lblSubT.Text);
            double discount = Convert.ToDouble(lblDiscount.Text);
            double percentage = (discount * 100) / subtotal;
        }
        
        //txtdiscount.Text = Convert.ToString(percentage);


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

        }
        else
        {

            lblMsg.Text = "No Records Found For Selected Parameter";
            lblMsg.ForeColor = Color.Red;
            repeter1.Visible = false;
            imageexcel.Visible = false;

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
    protected void txtrequiredby_TextChanged(object sender, EventArgs e)
    {
        if (txtrequiredby.Text != "")
        {
            DateTime shdate = dateformat(txtrequiredby.Text);

        }

    }

    protected void txtpriceadjust_TextChanged(object sender, EventArgs e)
    {

        if (ddPM.SelectedValue == "0")
        {
            //showtable();
            sign.Text = "(+)";
            adamountp = Convert.ToDecimal(txtpriceadjust.Text);
            adamountm = 0;
            lbladjust.Text = string.Format("{0:f}", adamountp);
            ViewState["adjustTp"] = "P";
            showtable(0);
        }
        else
        {
            //showtable();
            sign.Text = "(-)";
            adamountm = Convert.ToDecimal(txtpriceadjust.Text);
            adamountp = 0;
            lbladjust.Text = string.Format("{0:f}", adamountm);
            ViewState["adjustTp"] = "M";
            showtable(0);
        }
    }

    protected void ddPM_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddPM.SelectedValue == "0")
        {
            //showtable();
            sign.Text = "(+)";
            adamountp = Convert.ToDecimal(txtpriceadjust.Text);
            adamountm = 0;
            lbladjust.Text = string.Format("{0:f}", adamountp);
            ViewState["adjustTp"] = "P";
            showtable(0);
        }
        else
        {
            //showtable();
            sign.Text = "(-)";
            adamountm = Convert.ToDecimal(txtpriceadjust.Text);
            adamountp = 0;
            lbladjust.Text = string.Format("{0:f}", adamountm);
            ViewState["adjustTp"] = "M";
            showtable(0);
        }

    }

    protected void lblhandling_TextChanged(object sender, EventArgs e)
    {
        showtable(0);
    }
    protected void repeter1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        //if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        //{
        //    Label lblstatus = (Label)e.Item.FindControl("lblstatus");
        //    lblstatus.ForeColor = System.Drawing.Color.FromName(lblstatus.ToolTip);
        //    lblstatus.ToolTip = "";
        //    TextBox lblQty = (TextBox)e.Item.FindControl("lblQty");
        //}
    }
    protected void Check_Clicked(object sender, EventArgs e)
    {

    }
    protected void ddtax_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddtax.SelectedIndex > 0)
        {

        }
        else
        {
            lblTax.Text = "0.0";

        }
        showtable(5);
    }
    protected void radioNextOrderStatus_SelectedIndexChanged(object sender, EventArgs e)
    {
        StateGrid.DataSource = null;
        StateGrid.DataBind();
        showtable(0);
        //ddtax.SelectedIndex = 0;
        if (Request.Form[ddvendor.UniqueID] == "0")
        {
            ddvendor.Focus();
            Label1.Text = "Select Vendor !!";
            radioNextOrderStatus.SelectedIndex = -1;
            return;
        }
        if (Request.Form[ddwarehouse.UniqueID] == "0")
        {
            ddwarehouse.Focus();
            Label1.Text = "Select Ware House !!";
            radioNextOrderStatus.SelectedIndex = -1;
            return;
        }
        int stateIDforVendor = Convert.ToInt32(objdut.GetScalar("select osid from vendor_master where vid=" + Request.Form[ddvendor.UniqueID] + ""));
        int stateIDforWare = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + Request.Form[ddwarehouse.UniqueID] + "").ToString());

        if (stateIDforVendor != stateIDforWare)
        {
            cform.Checked = true;
        }
        Session["Data"] = null;
        if (Session["Data"] == null)
        {

            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("pname", typeof(string));

            dt.Columns.Add("vendorcost", typeof(decimal));
            dt.Columns.Add("commission", typeof(decimal));
            dt.Columns.Add("handlingcharge", typeof(decimal));
            dt.Columns.Add("UID", typeof(string));
            dt.Columns.Add("UnitType", typeof(string));
            dt.Columns.Add("Qty", typeof(string));
            dt.Columns.Add("TotalHandling", typeof(decimal));
            dt.Columns.Add("TotalVcost", typeof(decimal));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("TAXHEAD", typeof(string));
            dt.Columns.Add("RATE", typeof(string));
            Session["Data"] = dt;
        }
        SqlParameter[] param = new SqlParameter[4];
        param[0] = new SqlParameter("@VID", SqlDbType.Int);
        param[0].Value = Request.Form[ddvendor.UniqueID];
        param[1] = new SqlParameter("@Pid", SqlDbType.Int);
        param[1].Value = 0;
        param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[2].Value =radioNextOrderStatus.SelectedValue.ToString();
        param[3] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[3].Direction = ParameterDirection.Output;
        DataTable dtLastPO = objdut.GetDataTableSP(param, "Sp_GetLastPOfmVendor");
        if (dtLastPO.Rows.Count > 0)
        {
            Session["Data"] = dtLastPO;
            int rowcount = 0;
            foreach (DataRow rw in dtLastPO.Rows)
            {
                DataRow newrow = dt.NewRow();
                rowcount = rowcount + 1;
                newrow["SNo"] = rowcount;
                newrow["pname"] = rw["pname"].ToString();
                newrow["vendorcost"] = rw["vendorCost"].ToString();
                newrow["commission"] = "0";
                newrow["handlingcharge"] = "0";
                newrow["UID"] = "1";
                newrow["UnitType"] = "Peice";
                newrow["Qty"] = rw["qty"].ToString();
                newrow["TotalHandling"] = "0";
                newrow["TotalVcost"] = rw["TotalVC"].ToString();
                newrow["pid"] = rw["pid"].ToString();

                string TaxamountNrate = rw["VAT"].ToString();
                if (TaxamountNrate != "0.00")
                {
                    string[] strrate = TaxamountNrate.Split(',');
                    taxrate = Convert.ToDecimal(strrate[0].ToString());
                }
                else
                {

                    taxrate = 0;
                }

                newrow["TAXHEAD"] = "VAT";
               
                newrow["RATE"] = taxrate;
                dt.Rows.Add(newrow);
                dt.AcceptChanges();
                Session["Data"] = dt;
                tblStateGrid.Visible = true;
            }
            StateGrid.DataSource = (DataTable)Session["Data"];
            StateGrid.DataBind();
           // bindgridview();
            showtable(1);

            //Session["LASTPOData"] = dtLastPO;
        }
    }
    protected void lblQTY_TextChanged(object sender, EventArgs e)
    {
        TextBox lblQTY = (TextBox)sender;
        RepeaterItem indexItem = ((RepeaterItem)((TextBox)sender).NamingContainer);
        int index = indexItem.ItemIndex;
        Label lblVCost = (Label)StateGrid.Items[index].FindControl("lblVCost");
        Label lbltotaovencost = (Label)StateGrid.Items[index].FindControl("lbltotaovencost");
        if (lblQTY.Text != "" || lblQTY.Text != "0")
        {
            lbltotaovencost.Text = (Convert.ToInt32(lblQTY.Text) * Convert.ToDecimal(lblVCost.Text)).ToString();
            showtable(1);
        }
        else
        {
            lblMsg.Text = "Enter valid quantity !";
        }

    }
    protected void cform_CheckedChanged(object sender, EventArgs e)
    {
        if (cform.Checked == true)
        {
            //string vendor = "select ptcid from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type='PO') and class='CST' order by class";

            int count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where isactive=1 and ptcid=" + ddtax.SelectedValue + " and stateid=" + HDVISD.Value + ""));
            if (count > 0)
            {
                ddtax.SelectedValue = objdut.GetScalar("select ptcid from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type='PO') and class='CST' order by class").ToString();
                decimal taxRateOnCST = Convert.ToDecimal(objdut.GetScalar("select isnull(Rate,0) from taxrate where isactive=1 and ptcid=" + ddtax.SelectedValue + " and stateid=" + HDVISD.Value + "").ToString());
                foreach (RepeaterItem ri in StateGrid.Items)
                {
                    Label showTaxType = (Label)ri.FindControl("showTaxType");
                    showTaxType.Text = ddtax.SelectedItem.ToString() + " " + taxRateOnCST.ToString() + "%";

                }
                showtable(1);
            }
            else
            {
                lblMsg.Text = "Tax Rate is not define in this state!";
                return;
            }
        }
        else
        {
            foreach (RepeaterItem ri in StateGrid.Items)
            {
                Label showTaxType = (Label)ri.FindControl("showTaxType");
                Label lbltaxHead = (Label)ri.FindControl("lbltaxHead");
                Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
                showTaxType.Text = lbltaxHead.Text + " " + lbltaxrate.Text + "%";

            }
            showtable(1);
        }
    }
}