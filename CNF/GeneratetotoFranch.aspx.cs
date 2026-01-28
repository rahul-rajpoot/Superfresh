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

public partial class CNF_GeneratetotoFranch : System.Web.UI.Page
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
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.Pname+' || '+pm.pcode+' || '+sm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pname like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);               
                cmdText += " group by pm.pid,pm.pname,pm.pcode,sm.barcode,pm.mrp  order by pm.pname";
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
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+pm.pcode+' || '+pm.pname+' || '+sm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                cmdText += " group by pm.pid,pm.pname,pm.pcode,sm.barcode,pm.mrp order by pm.pname";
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
                string cmdText = "select pm.pid,(pm.pname) as pcode,('**'+sm.barcode+' || '+pm.pname+' || '+pm.pcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and sm.barcode like '%' +@SearchText  + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                cmdText += " group by pm.pid,pm.pname,pm.pcode,sm.barcode,pm.mrp order by pm.pname";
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
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    CompanySettings comSettings;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["CNF"] == null)
        {
            Response.Redirect("Login.aspx");
        }
       
        if (!IsPostBack)
        {
            comSettings = Session["CompanySettings"] as CompanySettings;

            txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
            txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            ddrop2();

            ddTware.Items.Insert(0, new ListItem("--- C&F ---", "0"));
            ddlunittype.Items.Insert(0, new ListItem("- Select Unit -", "0"));
            ddbranch.Items.Insert(0, new ListItem("-- Store --", "0"));
            bindCompanydetails();
            string query = "select distinct po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',(select sum(red.qty) from purchase_order_details red where red.poid=po.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto in (select brid from branch_master where franchisee=1) and b1.brid='"+Session["CNF"].ToString()+"'";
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
           
            //if (tbcreate.Visible == true && Table2.Visible == true)
            //{
                FillGrid(query);
                imageexcel.Visible = true;
            //}
            ddlFromID.SelectedIndex = 1;
            fill();
            search();
        }
    }



    protected void ddrop2()
    {
        ddlbranch.Items.Clear();
        string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where isnull(franchisee,1) in(1,4) and parentid='" + Session["CNF"].ToString() + "' and bractive = 1 order by brname";

        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddlbranch.DataSource = dttax;
            ddlbranch.DataTextField = "brname";
            ddlbranch.DataValueField = "brid";
            ddlbranch.DataBind();
        }
        ddlbranch.Items.Insert(0, new ListItem("--- Franchisee ---", "0"));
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
     
            //string filename = "Purchaseorderlist.xls";
            //GridViewExportUtil.Export(filename, gridview);


            Response.Clear();
            Response.Buffer = true;
            Response.ClearContent();
            Response.ClearHeaders();
            Response.Charset = "";
            string FileName = "Purchaseorderlist" + DateTime.Now + ".xls";
            StringWriter strwritter = new StringWriter();
            HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);

            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.ContentType = "application/vnd.ms-excel";
            Response.AddHeader("Content-Disposition", "attachment;filename=" + FileName);

            repeter1.RenderControl(htmltextwrtter);
            Response.Write(strwritter.ToString());
            Response.End();
      
    }
    #endregion

    // Bind Form Id

    // Bind Branch 
    private void bindBranch()
    {
        string query;
        ddbranch.Items.Clear();
        if (ddlFromID.SelectedValue == "0")
        {
            query = "select brid,brname1=brname+'( '+brcode+')' from branch_master where BrActive=1 and franchisee in(1,4) and isnull(offlinemode,0)<>1 and parentid='" + Convert.ToString(ddTware.SelectedValue) + "' order by brname";
        }
        else
        {
            query = "select brid,brname1=brname+'( '+brcode+')' from branch_master where BrActive=1 and isnull(offlinemode,0)=0 and franchisee in(1,4) and parentid='" + Convert.ToString(ddTware.SelectedValue) + "' order by brname";
        }
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddbranch.DataSource = dt;
            ddbranch.DataTextField = "brname1";
            ddbranch.DataValueField = "brid";
            ddbranch.DataBind();
        }
        ddbranch.Items.Insert(0, new ListItem("--- Store ---", "0"));
    }
    // Binding WareHouse **
    private void bindwarehouse(string Fromname)
    {
        ddTware.Items.Clear();
        string wareHs = "";
        wareHs = "select brid ,brname=brname+'( '+brcode+')' from branch_master where bractive=1 and brid='" + Convert.ToString(Session["CNF"]) + "' order by brname";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddTware.DataSource = dtware;
            ddTware.DataTextField = "brname";
            ddTware.DataValueField = "brid";
            ddTware.DataBind();
        }
        ddTware.Items.Insert(0, new ListItem("--- C&F ---", "0"));
        ddTware.SelectedValue = Convert.ToString(Session["CNF"]);
        fillCNF();
    }

    // Bind Company Details **
    protected void bindCompanydetails()
    {
        string comdts = " select * from company_setting";
        DataTable dtcom = objdut.GetDataTable(comdts);
        if (dtcom.Rows.Count > 0)
        {
            conpanylogo.ImageUrl = dtcom.Rows[0]["com_logo"].ToString();
            lblcompanyaddress.Text = dtcom.Rows[0]["com_name"].ToString() + "<br/> " + dtcom.Rows[0]["com_address"].ToString() + "<br/>GSTIN: " + dtcom.Rows[0]["com_tinno"].ToString();
            lblBCN.Text = dtcom.Rows[0]["com_name"].ToString();


        }
    }


    protected void btnSearch_Click1(object sender, ImageClickEventArgs e)
    {
        search();
    }
    protected void search()
    {
        string str = "select distinct po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',(select sum(red.qty) from purchase_order_details red where red.poid=po.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto in (select brid from branch_master where franchisee in(1,4)) and b1.brid='" + Session["CNF"].ToString() + "'";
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

        str = str + "order by PONumber desc";
        FillGrid(str);
    }
    protected void btnReset_Click(object sender, ImageClickEventArgs e)
    {
        txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
        txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
     
        ddlbranch.SelectedIndex = 0;

        repeter1.Visible = true;
        //lblMsg.Text = "";

    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("Default.aspx");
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
                    string spName = "usp_generateTO_Franch";
                    SqlParameter[] parram = new SqlParameter[10];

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
                    parram[6].Value = Convert.ToInt64(Session["UserID"].ToString());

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
                    parram[9].Value =Convert.ToDateTime(txtrequiredby.Text).ToString("MM-dd-yyyy"); //dateformat(txtrequiredby.Text);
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
                lblMsg.Text = ex.Message+"..";
                btnsubmit.Enabled = true;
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
                Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
                Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
                Label lblIGST = (Label)ri.FindControl("lblIGST");
                Label lblCGST = (Label)ri.FindControl("lblCGST");
                Label lblSGST = (Label)ri.FindControl("lblSGST");
                productstatus = 1;
                XmlElement childNode = xmldoc.CreateElement("Branch");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UID", "1");

                childNode.SetAttribute("Qty", txtQTY.Text);
                childNode.SetAttribute("pstatus", productstatus.ToString());
                childNode.SetAttribute("TaxHead", lbltaxhead.Text);
                childNode.SetAttribute("TaxRate", lbltaxrate.Text);
                childNode.SetAttribute("TEWP", lblfp.Text);
                childNode.SetAttribute("IGST", lblIGST.Text);
                childNode.SetAttribute("CGST", lblCGST.Text);
                childNode.SetAttribute("SGST", lblSGST.Text);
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
        ddlunittype.Enabled = false;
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
             
        }

    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {       
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblGtaxAmount = (Label)e.Row.FindControl("lblGtaxAmount");
            Label lblTEWP = (Label)e.Row.FindControl("lblTEWP");
            Label Netamount = (Label)e.Row.FindControl("Netamount");
            Label lblGmargin = (Label)e.Row.FindControl("lblGmargin");
            Label lblquantityG = (Label)e.Row.FindControl("lblquantityG");
            Label lbltaxrateG = (Label)e.Row.FindControl("lbltaxrateG");
            Label lblcnfmarginG = (Label)e.Row.FindControl("lblcnfmarginG");
            Label lbldp = (Label)e.Row.FindControl("lbldp");

            ComboTax = ComboTax + Convert.ToDecimal(lblGtaxAmount.Text) * Convert.ToDecimal(lblquantityG.Text);
            ComboFPSum = ComboFPSum + (Convert.ToDecimal(lblTEWP.Text) * Convert.ToDecimal(lblquantityG.Text));            
            Netamount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblTEWP.Text) + Convert.ToDecimal(lblGtaxAmount.Text)) * Convert.ToDecimal(lblquantityG.Text));
            ComboTotalFPSum = ComboTotalFPSum + (Convert.ToDecimal(Netamount.Text));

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
                }
                else
                {
                    lblstatetsnmessage.Visible = false;
                    cform.Checked = false;
                 
                }
            }

            string query = "select b.contactPerson, b.brid, b.brcode, b.brname, b.MobileNo, b.EmailId, s.sid, b.TIN, Address=(b.braddress+' '+s.statename+', '+b.oCity +'-'+b.pincode)  from branch_master b, state s where s.sid = b.sid and b.brid=" + ddbranch.SelectedValue + "";
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                lblbaranchc.Text = dt.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dt.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dt.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dt.Rows[0]["Address"].ToString();
                txtbillingaddress.Text = dt.Rows[0]["Address"].ToString() + "<br/><br>GSTIN: " + dt.Rows[0]["TIN"].ToString();
            }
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
    protected void ddTware_SelectedIndexChanged(object sender, EventArgs e)
    {
        fillCNF();
    }
    protected void fillCNF()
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
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["brAddress"].ToString()+", "+dtwarehouseInfo.Rows[0]["statename"].ToString() + ", Pin-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString();//," + ;
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                bindunit();
                txtbillingaddress.Text = lblcompanyaddress.Text;// lblwareHaddressT.Text;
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
        if (cform.Checked == true && FForm.Checked == true)
        {
            lblMsg.Text = "Please tick one of the given form!";
            FForm.Focus();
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
        ddlFromID.Enabled = false;
        ddbranch.Enabled = false;
        ddTware.Enabled = false;
        cform.Enabled = false;
        FForm.Enabled = false;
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
        txtTEVP.Text = "0";
    }
    protected void showDetails()
    {
        totalmrp = 0;
        totalhandling = 0;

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
            decimal taxrate1 = 0;
            taxrate = taxrate + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lbltaxAmount.Text)));

            totaltaxamount = taxrate;
            lblTax.Text = String.Format("{0:f}", totaltaxamount);

            totalmrp += Convert.ToDecimal(lblfb.Text.Trim()) * Convert.ToDecimal(txtQTY.Text.Trim());
            lblSubT.Text = Convert.ToString(String.Format("{0:f}", totalmrp));
        }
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
            dt.Columns.Add("DMARGIN", typeof(decimal));
            dt.Columns.Add("TaxHead", typeof(string));
            dt.Columns.Add("TaxRate", typeof(decimal));
            dt.Columns.Add("ShowTax", typeof(string));
            dt.Columns.Add("taxAmount", typeof(decimal));
            dt.Columns.Add("NetAmount", typeof(decimal));
            dt.Columns.Add("requestQTY", typeof(Int32));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("PTCID", typeof(Int32));
            dt.Columns.Add("COMOID", typeof(Int32));
            dt.Columns.Add("IGST", typeof(decimal));
            dt.Columns.Add("CGST", typeof(decimal));
            dt.Columns.Add("SGST", typeof(decimal)); 
            //dt.Columns.Add();

            ViewState["pDATA"] = dt;
        }

        dt = (DataTable)ViewState["pDATA"];

        int rowcount = dt.Rows.Count;
        int FromSID = 0, ToSID = 0;

        TABFOOTER.Visible = true;
        dt2 = dt;
        int countp = 0;
        tblStateGrid.Visible = true;
        int TransferStateId = 0;
        int TransToStateID = 0;
        TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
        TransToStateID = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddbranch.SelectedValue + "").ToString());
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
                 
                BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddbranch.SelectedValue), 0, 0, "TO", Convert.ToInt32(ViewState["pid"].ToString()), Convert.ToDecimal(txtTEVP.Text), Convert.ToInt32(txtquantity.Text.Trim()));
                foreach (var list in BillingValues)
                {
                    DataRow newrow = dt.NewRow();
                    rowcount = rowcount + 1;
                    newrow["SNo"] = rowcount;
                    newrow["pname"] = list.PName;
                    newrow["pcode"] = list.SKUNo;
                    newrow["MRP"] = list.MRP;
                    newrow["OfferPrice"] = list.DP;
                    newrow["DP"] = list.DP;
                    newrow["FP"] = list.TEWP;
                    newrow["DMARGIN"] = list.Dmargin;
                    newrow["TaxHead"] = list.TaxHead;
                    newrow["TaxRate"] = list.TaxRate;
                    newrow["ShowTax"] = list.ShowTax;
                    newrow["taxAmount"] = list.TaxAmount;
                    newrow["NetAmount"] = list.TotalNetAmount;
                    newrow["requestQTY"] = txtquantity.Text.Trim();
                    newrow["pid"] = list.PID;
                    newrow["PTCID"] = list.PTCID;
                    newrow["COMOID"] = list.Comodity_ID;
                    newrow["IGST"] = list.IGSTRate;
                    newrow["CGST"] = list.CGSTRate;
                    newrow["SGST"] = list.SGSTRate; 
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
                lblMsg.ForeColor = Color.Red;
                lblMsg.Text = "Already added !";
            }
        }
        else
        {
            List<BillingDetails> BillingValues = new List<BillingDetails>();
            
            BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddbranch.SelectedValue), 0, 0, "TO", Convert.ToInt32(ViewState["pid"].ToString()), Convert.ToDecimal(txtTEVP.Text), Convert.ToInt32(txtquantity.Text.Trim()));
            
            foreach (var list in BillingValues)
            {
                DataRow newrow = dt.NewRow();
                rowcount = rowcount + 1;
                newrow["SNo"] = rowcount;
                newrow["pname"] = list.PName;
                newrow["pcode"] = list.SKUNo;
                newrow["MRP"] = list.MRP;
                newrow["OfferPrice"] = list.DP;
                newrow["DP"] = list.DP;
                newrow["FP"] = list.TEWP;
                newrow["DMARGIN"] = list.Dmargin;
                newrow["TaxHead"] = list.TaxHead;
                newrow["TaxRate"] = list.TaxRate;
                newrow["ShowTax"] = list.ShowTax;
                newrow["taxAmount"] = list.TaxAmount;
                newrow["NetAmount"] = list.TotalNetAmount;
                newrow["requestQTY"] = txtquantity.Text.Trim();
                newrow["pid"] = list.PID;
                newrow["PTCID"] = list.PTCID;
                newrow["COMOID"] = list.Comodity_ID;
                newrow["IGST"] = list.IGSTRate;
                newrow["CGST"] = list.CGSTRate;
                newrow["SGST"] = list.SGSTRate; 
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
        fill();

    }
    protected void fill()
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
        setDetails("", "",txtbarcode.Text, Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void txtprodname_TextChanged1(object sender, EventArgs e)
    {
        setDetails(txtprodname.Text,"", "", Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void txtskuno_TextChanged(object sender, EventArgs e)
    {
        setDetails("", txtskuno.Text, "", Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void setDetails(string Pname,string SKUNO,string BARCODE,int BRID)
    {
        List<BillingDetails> getPname = new List<BillingDetails>();
        getPname = OBJTOPO.GetPnameDetails(Pname, SKUNO, BARCODE, BRID, "TO");
        foreach(var list in getPname)
        {
            txtprodname.Text = list.PName;
            txtskuno.Text = list.SKUNo;
            txtbarcode.Text = list.Barcode;
            txtmrpshow.Text =string.Format("{0:f}",list.MRP);
            txtTEVP.Text = string.Format("{0:f}", list.DP);
            txtavqty.Text = string.Format("{0:f}", list.Qty);
            ViewState["pid"] = list.PID;
        }
    }
    protected void repeter1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpoid = (Label)e.Item.FindControl("lblpoid");
            Label lblinvoice = (Label)e.Item.FindControl("lblinvoice");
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
                    lblinvoice.Text = "GET INVOICES";
                    grdAnchor.Attributes["href"] = "getInvoice.aspx?id=" + lblpoid.Text;
                }
            }
            else
            {
                lblinvoice.Text ="N/A";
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
    
    protected void lblhandling_TextChanged(object sender, EventArgs e)
    {
        lblshipcharge.Text = lblhandling.Text;
       if(lblhandling.Text!="")
       {
           gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
           lblGT.Text = String.Format("{0:f}", gtotal);
       }
    }
 
   
    protected void checkrow_CheckedChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void cform_CheckedChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void repeter1_ItemDataBound1(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpoid = (Label)e.Item.FindControl("lblpoid");
            Label lblinvoice = (Label)e.Item.FindControl("lblinvoice");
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
                    lblinvoice.Text = "GET INVOICES";
                    grdAnchor.Attributes["href"] = "getInvoice.aspx?id=" + lblpoid.Text;
                }
            }
            else
            {
                lblinvoice.Text = "N/A";
                grdAnchor.Attributes.Clear();
            }
        }
    }
    protected void FForm_CheckedChanged(object sender, EventArgs e)
    {
        if(FForm.Checked==true)
        {
            txtTEVP.Enabled = true;
        }
        else
        {
            txtTEVP.Enabled = false;
        }
    }
}