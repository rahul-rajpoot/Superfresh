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

public partial class HO_GeneratetotoCNF : System.Web.UI.Page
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
                cmdText += " group by pm.pid,pm.pname,pm.pcode,sm.barcode,pm.mrp order by pm.pname";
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

    //_______________________________________________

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
    double totalAmts = 0;
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["CNF"] != null)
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
             
            ddTware.Items.Insert(0, new ListItem("- Select -", "0"));
            ddlunittype.Items.Insert(0, new ListItem("- Select Unit -", "0"));
            ddbranch.Items.Insert(0, new ListItem("---- C&F ----", "0"));
            bindCompanydetails();
            ddrop1();
            ddrop2();
            string query = "select distinct po.PONumber,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid)AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end,urls=(case when po.postatus=0 then '' else 'GeneratetotoCNFdetails.aspx?id='+cast(po.poid as varchar(20)) end)  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto in (select brid from branch_master where franchisee=3) and b.brid='" + Session["CNF"].ToString() + "'";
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

            ViewState["query"] = query;


            if (tbcreate.Visible == true && Table2.Visible == true)
            {
                FillGrid(query);
                imageexcel.Visible = true;
            }
            search();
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

    protected void ddrop1()
    {
        ddlwarehouse.Items.Clear();
        string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where isnull(franchisee,0)=2 and bractive = 1 order by brname";
        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddlwarehouse.DataSource = dttax;
            ddlwarehouse.DataTextField = "brname";
            ddlwarehouse.DataValueField = "brid";
            ddlwarehouse.DataBind();
        
            ddlwarehouse.Items.Insert(0, new ListItem("--- Ware House ---", "0"));
        }
        dttax.Dispose();
    }

    protected void ddrop2()
    {
        ddlbranch.Items.Clear();
        string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where isnull(franchisee,0)=3 and bractive = 1 and brid=" + Session["CNF"] + " order by brname";
        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddlbranch.DataSource = dttax;
            ddlbranch.DataTextField = "brname";
            ddlbranch.DataValueField = "brid";
            ddlbranch.DataBind();
        
           // ddlbranch.Items.Insert(0, new ListItem("---- CNF ----", "0"));
        }
        dttax.Dispose();
    }

    private void bindBranch()
    {
        string query;
        ddbranch.Items.Clear();
        query = "select brid,brname1=brname+'( '+brcode+')' from branch_master where BrActive=1 and franchisee=3 and brid="+Session["CNF"]+" order by brname";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddbranch.DataSource = dt;
            ddbranch.DataTextField = "brname1";
            ddbranch.DataValueField = "brid";
            ddbranch.DataBind();
        }
        ddbranch.Items.Insert(0, new ListItem("---- C&F ----", "0"));
        dt.Dispose();
    }

    protected void btnSearch_Click1(object sender, ImageClickEventArgs e)
    {

        search();
    }
    protected void search()
    {
        string str = "select distinct po.PONumber,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid)AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto in (select brid from branch_master where franchisee=3) and b1.brid='"+ Session["CNF"].ToString() + "'";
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
        lblmsg1.Visible = false;
        repeter1.Visible = true;      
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
                    string spName = "usp_generateTO_CNF";
                    SqlParameter[] parram = new SqlParameter[11];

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
                    parram[9].Value = dateformat(txtrequiredby.Text);

                    parram[10] = new SqlParameter("@HandlingCharge", SqlDbType.Money);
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
                        btnsubmit.Enabled = true;
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                        lblMsg.Text = "Please Try After Some Time..!!";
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
                Label lblpid = (Label)ri.FindControl("lblpid");
                Label lblproductname = (Label)ri.FindControl("lblproductname");
                Label lblQTY = (Label)ri.FindControl("lblquantity");
                Label lblptcid = (Label)ri.FindControl("lblptcid");
                Label lblcomoid = (Label)ri.FindControl("lblcomoid");
                Label lblfp = (Label)ri.FindControl("lblfp");
                Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
                Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
                Label lblunitid = (Label)ri.FindControl("lblunitid");
                Label lblIGSTRate = (Label)ri.FindControl("lblIGSTRate");
                Label lblCGSTRate = (Label)ri.FindControl("lblCGSTRate");
                Label lblSGSTRate = (Label)ri.FindControl("lblSGSTRate");
                
                productstatus = 1;
                XmlElement childNode = xmldoc.CreateElement("Branch");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("Qty", txtQTY.Text);
                childNode.SetAttribute("UID", "1");
                childNode.SetAttribute("pstatus", productstatus.ToString());
                childNode.SetAttribute("TaxHead", lbltaxhead.Text);
                childNode.SetAttribute("TaxRate", lbltaxrate.Text);
                childNode.SetAttribute("TEWP", lblfp.Text);
                childNode.SetAttribute("IGSTRate", lblIGSTRate.Text);
                childNode.SetAttribute("SGSTRate", lblSGSTRate.Text);
                childNode.SetAttribute("CGSTRate", lblCGSTRate.Text);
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
            Label lblfb = (Label)e.Item.FindControl("lblfp");
            Label lblproductname = (Label)e.Item.FindControl("lblproductname");
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label showTaxType = (Label)e.Item.FindControl("showTaxType");
            Label lblmargin = (Label)e.Item.FindControl("lblmargin");
            Label lbltaxAmount = (Label)e.Item.FindControl("lbltaxAmount");
            Label lbltaxhead = (Label)e.Item.FindControl("lbltaxhead");
            Label lbltaxrate = (Label)e.Item.FindControl("lbltaxrate");
            Label lblTotalAmount = (Label)e.Item.FindControl("lblTotalAmount");
            TextBox txtQTY = (TextBox)e.Item.FindControl("txtquantity");
            Label lblquantity = (Label)e.Item.FindControl("lblquantity");
            int iscombo = Convert.ToInt32(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid='" + lblpid.Text + "'"));
            
            //DropDownList ddunit = (DropDownList)e.Item.FindControl("ddunit");
            //string unitst = "select uid,U_code,U_contains,Show=U_code+'('+U_contains+' Pieces'+')' from unit_master where u_active=1 order by uid";
            //DataTable dtunit = objdut.GetDataTable(unitst);
            //if (dtunit.Rows.Count > 0)
            //{
            //    ddunit.DataSource = dtunit;
            //    ddunit.DataTextField = "U_code";
            //    ddunit.DataValueField = "uid";
            //    ddunit.DataBind();
            //    ddunit.Items.Insert(0, "- Select Unit -");
            //}
            //Label PID = (Label)e.Item.FindControl("lblpid");
            //TextBox lblQTY = (TextBox)e.Item.FindControl("lblQTY");
            //CheckBox chkbxstatus = (CheckBox)e.Item.FindControl("chkbxstatus");
        }

    }

    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        //ComboTax = 0;
        //ComboFPSum = 0;
        //ComboTotalFPSum = 0;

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
            ComboTotalMargin = ComboTotalMargin + Convert.ToDecimal(lblGmargin.Text) * Convert.ToDecimal(lblquantityG.Text);
            lblcnfmarginG.Text = string.Format("{0:f}", Convert.ToDecimal(lbldp.Text) - Convert.ToDecimal(lblGmargin.Text));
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
                    lblstatetsnmessage.Text = "(Inter State)";
                    cform.Checked = true;
 
                }
                else
                {
                    lblstatetsnmessage.Visible = false;
                    cform.Checked = false;
                  
                }
            }

            string query = "select b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and isnull(franchisee,3)=3 and b.brid=" + ddbranch.SelectedValue + "";
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                lblbaranchc.Text = dt.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dt.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dt.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dt.Rows[0]["Address"].ToString();
            }

            FForm.Visible = false;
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
        StateGrid.DataSource = null;
        StateGrid.DataBind();

        if (ddTware.SelectedIndex > 0)
        {
            bindBranch();

            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,district d,city c where w.sid=s.sid and s.sid=d.sid and d.DistID=c.distid and w.brid='" + ddTware.SelectedValue + "'");
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblwarenameT.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblwaremobileT.Text = dtwarehouseInfo.Rows[0]["mobileno"].ToString();
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["statename"].ToString() + "," + dtwarehouseInfo.Rows[0]["Cityname"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString() + "," + dtwarehouseInfo.Rows[0]["brAddress"].ToString();
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                bindunit();
                txtbillingaddress.Text = lblwareHaddressT.Text;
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
            Label1.Text = "Please tick one of the given form!";
            FForm.Focus();
            return;
        }
        if (FForm.Checked == true)
        {
            if (txtTEVP.Text == "")
            {
                lblMsg.Text = "Please enter vendor exclusive price!";
                Label1.Text = "Please enter vendor exclusive price!";
                txtTEVP.Focus();
                return;
            }
            else
            {
                if (Convert.ToDecimal(txtTEVP.Text.Trim()) > Convert.ToDecimal(txtmrpshow.Text.Trim()))
                {
                    lblMsg.Text = "Vendor price can't greater than MRP!";
                    Label1.Text = "Vendor price can't greater than MRP!";
                    txtTEVP.Focus();
                    return;
                }
            }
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
    }
    protected void showDetails()
    {
        totalmrp = 0;
        totalhandling = 0;
        taxrate = 0;

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            Label lbldp = (Label)ri.FindControl("lbldp");

            TextBox txtQTY = (TextBox)ri.FindControl("txtquantity");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfb = (Label)ri.FindControl("lblfp");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblptcid = (Label)ri.FindControl("lblptcid");
            Label lblcomoid = (Label)ri.FindControl("lblcomoid");
            Label lblcnfmargin = (Label)ri.FindControl("lblcnfmargin");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label showTaxType = (Label)ri.FindControl("showTaxType");
            Label lblmargin = (Label)ri.FindControl("lblmargin");
            Label lbltaxAmount = (Label)ri.FindControl("lbltaxAmount");
            Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            decimal taxrate1 = 0;

            taxrate = taxrate + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lbltaxAmount.Text)));

            totaltaxamount = taxrate;
            lblTax.Text = String.Format("{0:f}", totaltaxamount);

            totalAmts += Convert.ToDouble(lblfb.Text.Trim()) * Convert.ToDouble(txtQTY.Text.Trim());
            lblSubT.Text = Convert.ToString(String.Format("{0:f}", totalAmts));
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
            dt.Columns.Add("cnfPrice", typeof(decimal));
            dt.Columns.Add("DMARGIN", typeof(decimal));
            dt.Columns.Add("FP", typeof(decimal));
            dt.Columns.Add("TaxHead", typeof(string));
            dt.Columns.Add("TaxRate", typeof(decimal));
            dt.Columns.Add("taxAmount", typeof(decimal));
            dt.Columns.Add("ShowTax", typeof(string));
            dt.Columns.Add("NetAmount", typeof(decimal));
            dt.Columns.Add("requestQTY", typeof(Int32));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("PTCID", typeof(Int32));
            dt.Columns.Add("COMOID", typeof(Int32));

            dt.Columns.Add("CGST", typeof(string));
            dt.Columns.Add("CGSTRate", typeof(decimal));
            dt.Columns.Add("SGST", typeof(string));
            dt.Columns.Add("SGSTRate", typeof(decimal));
            dt.Columns.Add("IGST", typeof(string));
            dt.Columns.Add("IGSTRate", typeof(decimal));
          
            ViewState["pDATA"] = dt;
        }

        dt = (DataTable)ViewState["pDATA"];

        int rowcount = dt.Rows.Count;
        int FromSID = 0, ToSID = 0;
        TABFOOTER.Visible = true;
        dt2 = dt;
        int countp = 0;
        tblStateGrid.Visible = true;
        FromSID = OBJTOPO.GetSID(Convert.ToInt32(ddTware.SelectedValue), "BRANCH");
        ToSID = OBJTOPO.GetSID(Convert.ToInt32(ddbranch.SelectedValue), "BRANCH");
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
                if (FForm.Checked == true)
                    fformV = 1;
                BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddbranch.SelectedValue), cFormV, fformV, "TO", Convert.ToInt64(ViewState["pid"].ToString()), Convert.ToDecimal(txtTEVP.Text), Convert.ToInt32(txtquantity.Text.Trim()));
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
                    newrow["cnfPrice"] = list.BasicPrice;
                    newrow["TaxHead"] = list.TaxHead;
                    newrow["TaxRate"] = list.TaxRate;
                    newrow["Showtax"] = list.ShowTax;
                    newrow["NetAmount"] = list.TotalNetAmount;
                    newrow["DMARGIN"] = list.Dmargin;
                    newrow["taxAmount"] = list.TaxAmount;
                    newrow["requestQTY"] = txtquantity.Text.Trim();
                    newrow["pid"] = list.PID;
                    newrow["PTCID"] = list.PTCID;
                    newrow["COMOID"] = list.Comodity_ID;
                    newrow["CGST"] = list.CGST;
                    newrow["CGSTRate"] = list.CGSTRate;
                    newrow["IGST"] = list.IGST;
                    newrow["IGSTRate"] = list.IGSTRate;
                    newrow["SGST"] = list.SGST;
                    newrow["SGSTRate"] = list.SGSTRate;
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
                Label1.Text = "Already added !";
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
                        Label1.Text = "You have no chosen C Form !";
                    Label1.Visible = true;
                }
            }
            if (FForm.Checked == true)
                fformV = 1;
            BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddbranch.SelectedValue), cFormV, fformV, "TO", Convert.ToInt64(ViewState["pid"].ToString()), Convert.ToDecimal(txtTEVP.Text), Convert.ToInt32(txtquantity.Text.Trim()));
            foreach (var list in BillingValues)
            {
                DataRow newrow = dt.NewRow();
                rowcount = rowcount + 1;
                newrow["SNo"] = rowcount;
                newrow["SNo"] = rowcount;
                newrow["pname"] = list.PName;
                newrow["pCode"] = list.SKUNo;
                newrow["MRP"] = list.MRP;
                newrow["OfferPrice"] = list.DP;
                newrow["DP"] = list.DP;
                newrow["FP"] = list.TEWP;
                newrow["cnfPrice"] = list.BasicPrice;
                newrow["TaxHead"] = list.TaxHead;
                newrow["TaxRate"] = list.TaxRate;
                newrow["Showtax"] = list.ShowTax;
                newrow["NetAmount"] = list.TotalNetAmount;
                newrow["DMARGIN"] = list.Dmargin;
                newrow["taxAmount"] = list.TaxAmount;
                newrow["requestQTY"] = txtquantity.Text.Trim();
                newrow["pid"] = list.PID;
                newrow["PTCID"] = list.PTCID;
                newrow["COMOID"] = list.Comodity_ID;
                newrow["CGST"] = list.CGST;
                newrow["CGSTRate"] = list.CGSTRate;
                newrow["IGST"] = list.IGST;
                newrow["IGSTRate"] = list.IGSTRate;
                newrow["SGST"] = list.SGST;
                newrow["SGSTRate"] = list.SGSTRate;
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
        SetDetails("", "", txtbarcode.Text, Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void txtprodname_TextChanged1(object sender, EventArgs e)
    {
        SetDetails(txtprodname.Text, "", "", Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void txtskuno_TextChanged(object sender, EventArgs e)
    {
        SetDetails("", txtskuno.Text, "", Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void SetDetails(string Pname,string SKUNO,string BARCODE,int BRID)
    {
        List<BillingDetails> getPname = new List<BillingDetails>();
        getPname=OBJTOPO.GetPnameDetails(Pname,SKUNO,BARCODE,BRID,"TO");
        foreach(var list in getPname)
        {
            txtprodname.Text=list.PName;
            txtskuno.Text=list.SKUNo;
            txtbarcode.Text=list.Barcode;
            txtmrpshow.Text=string.Format("{0:f}",list.MRP);
            txtTEVP.Text=string.Format("{0:f}",list.DP);
            txtavqty.Text = string.Format("{0:f}", list.Qty);
            ViewState["pid"] = list.PID;
        }
    }
    protected void txtdiscount_TextChanged(object sender, EventArgs e)
    {
        showDetails();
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
    protected void checkrow_CheckedChanged(object sender, EventArgs e)
    {
        showDetails();
    }
    protected void cform_CheckedChanged(object sender, EventArgs e)
    {
        
        showDetails();
    }
    protected void FForm_CheckedChanged(object sender, EventArgs e)
    {
        if (FForm.Checked == true)
        {
            txtTEVP.Enabled = true;
        }
        else
            txtTEVP.Enabled = false;
    }
}