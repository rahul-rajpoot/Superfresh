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

public partial class HO_GeneratetotoB : System.Web.UI.Page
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
                ////if (contextKey != "0" || contextKey != null)
                ////{
                ////    cmdText += " and sm.brid=@brid";
                ////    cmd.Parameters.AddWithValue("@brid", contextKey);
                ////}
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
                ////if (contextKey != "0")
                ////{
                ////    cmdText += " and sm.brid=@brid";
                ////    cmd.Parameters.AddWithValue("@brid", contextKey);
                ////}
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
    string hour = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["BFID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        DateTime dateTime = DateTime.Now;
        hour = dateTime.ToString("HH");
        //Response.Redirect("Undermantance.aspx");
        if (!IsPostBack)
        {
            ViewState["ParentId"] = "1";
            txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
            txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
         
            ddTware.Items.Insert(0, new ListItem("--- Select ---", "0"));
            ddlunittype.Items.Insert(0, new ListItem("- Select Unit -", "0"));
            ddbranch.Items.Insert(0, new ListItem("-- Select --", "0"));
            bindCompanydetails();
            ddrop2();
            ddrop1();
          //  ddlwarehouse.SelectedValue = Session["BFID"].ToString();
         
            string query = "select distinct po.PONumber,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid)AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto in (select brid from branch_master where franchisee in(4,0)) and b.brid='" + Session["BFID"].ToString() + "' and isnull(po.requisitioner,0)=0";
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
        dt.Dispose();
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
        string vendor = "";
        if (ViewState["ParentId"].ToString() == "1")
            vendor = "select brid ,brname=brname+'( '+brcode+')' from branch_master where bractive=1 and Franchisee=2 order by brname";
        else
            vendor = "select brid ,brname=brname+'( '+brcode+')' from branch_master where bractive=1 and brid=(select ParentId from Branch_master where brid=" + Session["BFID"].ToString() + ") order by brname";
        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
           
            ddlwarehouse.DataSource = dttax;
            ddlwarehouse.DataTextField = "brname";
            ddlwarehouse.DataValueField = "brid";
            ddlwarehouse.DataBind();
        }
        ddlwarehouse.Items.Insert(0, new ListItem("--- From ---", "0"));

    }

    protected void ddrop2()
    {
        ddlbranch.Items.Clear();
        //string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where isnull(franchisee,0)=4 and bractive = 1 and parentid='"+Session["FRID"].ToString()+"' order by brname";
        string vendor = "select brid,brname=brname+'('+brcode+')',ParentId  from branch_master where Brid='" + Session["BFID"] + "' and  bractive = 1 order by brname";

        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        { ViewState["ParentId"] = dttax.Rows[0]["ParentId"].ToString();
            ddlbranch.DataSource = dttax;
            ddlbranch.DataTextField = "brname";
            ddlbranch.DataValueField = "brid";
            ddlbranch.DataBind();
        }
        ddlbranch.Items.Insert(0, new ListItem("--- MSP ---", "0"));
        dttax.Dispose();

    }

    private void bindBranch()
    {
        string query;
        ddbranch.Items.Clear();
        if (ddlFromID.SelectedIndex > 0)
        {
            query = "select brid,brname1=brname+'( '+brcode+')' from branch_master where BrActive=1 and  BRID=" + Session["BFID"].ToString() + " order by brname";

            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                ddbranch.DataSource = dt;
                ddbranch.DataTextField = "brname1";
                ddbranch.DataValueField = "brid";
                ddbranch.DataBind();
            }
            ddbranch.Items.Insert(0, new ListItem("--- To ---", "0"));
        }
    }

    protected void btnSearch_Click1(object sender, ImageClickEventArgs e)
    {
        string query = "select distinct po.PONumber,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid)AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto in (select brid from branch_master where franchisee=4) and b1.brid='" + Session["BFID"].ToString() + "' and isnull(po.requisitioner,0)=0";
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
        if (ddlbranch.SelectedIndex != 0)
        {
            query = query + " and b.brid = '" + ddlbranch.SelectedValue + "'";

        }
        if (ddlwarehouse.SelectedIndex != 0)
        {
            query = query + " and b1.brid = '" + ddlwarehouse.SelectedValue + "'";
        }
        query = query + " order by poid desc";
        ViewState["query"] = query;

       
     
        FillGrid(query);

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
        if (ViewState["ParentId"].ToString()=="1")
        wareHs = "select brid ,brname=brname+'( '+brcode+')' from branch_master where bractive=1 and Franchisee=2 order by brname";
        else
            wareHs = "select brid ,brname=brname+'( '+brcode+')' from branch_master where bractive=1 and brid=(select ParentId from Branch_master where brid=" + Session["BFID"].ToString() +") order by brname";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddTware.DataSource = dtware;
            ddTware.DataTextField = "brname";
            ddTware.DataValueField = "brid";
            ddTware.DataBind();
        }
        ddTware.Items.Insert(0, new ListItem("--- From ---", "0"));
      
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
                    string spName = "usp_generateTO_STP";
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
                    parram[9].Value = dateformat(txtrequiredby.Text);
                    parram[10] = new SqlParameter("@Handlingcharge", SqlDbType.Money);
                    parram[10].Value = Convert.ToDecimal(lblhandling.Text);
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
                Label lbltaxHead = (Label)ri.FindControl("lbltaxHead");
                Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
                Label GlblIGSTRate = (Label)ri.FindControl("GlblIGSTRate");
                Label GlblCGSTRate = (Label)ri.FindControl("GlblCGSTRate");
                Label GlblSGSTRate = (Label)ri.FindControl("GlblSGSTRate");
                productstatus = 1;
                XmlElement childNode = xmldoc.CreateElement("Branch");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UID", "1");                
                childNode.SetAttribute("Qty", txtQTY.Text);
                childNode.SetAttribute("pstatus", productstatus.ToString());
                childNode.SetAttribute("TaxHead", lbltaxHead.Text);
                childNode.SetAttribute("TaxRate", lbltaxrate.Text);
                childNode.SetAttribute("TEWP", lblfp.Text);
                childNode.SetAttribute("IGST", GlblIGSTRate.Text);
               
                childNode.SetAttribute("SGST", GlblSGSTRate.Text);
                childNode.SetAttribute("CGST", GlblCGSTRate.Text);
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
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label lblfp = (Label)e.Item.FindControl("lblfp");
            Label showTaxType = (Label)e.Item.FindControl("showTaxType");
            Label lbltaxHead = (Label)e.Item.FindControl("lbltaxHead");
            Label lbltaxrate = (Label)e.Item.FindControl("lbltaxrate");
            Label lblTaxamount = (Label)e.Item.FindControl("lblTaxamount");
            TextBox txtquantity = (TextBox)e.Item.FindControl("txtquantity");
            Label lblTotalamount = (Label)e.Item.FindControl("lblTotalamount");

            int iscombo = Convert.ToInt16(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + lblpid.Text + ""));
            if(iscombo==1)
            {
                lbltaxHead.Text = "N/A";
                lbltaxrate.Text = "0";
                showTaxType.Text = "N/A";

                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                ComboTax = 0;
                ComboFPSum = 0;
                ComboTotalFPSum = 0;
                ComboTotalMargin = 0;
                string uu = "";
                int ToSID = OBJTOPO.GetSID(Convert.ToInt16(ddbranch.SelectedValue), "BRANCH");
                int FromSID = OBJTOPO.GetSID(Convert.ToInt16(ddTware.SelectedValue), "BRANCH");
                if (ToSID == FromSID && cform.Checked == false)
                {
                    uu = "Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,TaxHead=ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=case when Cd.DP=0 then 0 else Cd.DP-Cd.DA end,CDP=case when Cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                else
                {
                    uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }

                GridView GridView1 = (GridView)e.Item.FindControl("GridView1");
                dt = objdut.GetDataTable(uu);
                GridView1.DataSource = dt;
                GridView1.DataBind();

                lblfp.Text = string.Format("{0:f}", ComboFPSum);
                lblTaxamount.Text = string.Format("{0:f}", ComboTax);
                lblTotalamount.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(txtquantity.Text));
            }            
           
        }

    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if(e.Row.RowType==DataControlRowType.DataRow)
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

                    int icnt = Convert.ToInt32(objdut.GetScalar("select count(*) from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type in ('TO','Product sell')) and class='CST'"));
                    if (icnt > 0)
                    {
                        //ddtax.SelectedValue = objdut.GetScalar("select ptcid from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type in ('TO','Product sell')) and class='CST' order by class").ToString();
                    }
                    //ddtax.Enabled = false;
                    //cform.Enabled = false;
                }
                else
                {
                    lblstatetsnmessage.Visible = false;
                    cform.Checked = false;
                    //ddtax.Enabled = false;
                    //ddtax.SelectedValue = objdut.GetScalar("select ptcid from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type in ('TO','Product sell')) and class='VAT' order by class").ToString();
                    //ddtax.Enabled = false;
                }
            }

            string query = "select b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and isnull(franchisee,4)=4 and b.brid=" + ddbranch.SelectedValue + "";
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                lblbaranchc.Text = dt.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dt.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dt.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dt.Rows[0]["Address"].ToString();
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
                txtbillingaddress.Text = lblwareHaddressT.Text;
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
            txtbillingaddress.Text = "N/A";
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
      ddTware.Enabled = false;
      ddbranch.Enabled = false;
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

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtquantity");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfb = (Label)ri.FindControl("lblfp");
            Label lbldp = (Label)ri.FindControl("lbldp");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblptcid = (Label)ri.FindControl("lblptcid");
            Label lblcomoid = (Label)ri.FindControl("lblcomoid");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label showTaxType = (Label)ri.FindControl("showTaxType");
            Label lbltaxHead = (Label)ri.FindControl("lbltaxHead");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lbltaxAmount = (Label)ri.FindControl("lbltaxAmount");
            Label lblTotalamount = (Label)ri.FindControl("lblTotalamount");
            decimal taxrate1 = 0;
            taxrate = taxrate + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lbltaxAmount.Text)));

            totaltaxamount = taxrate;
            lblTax.Text = String.Format("{0:f}", totaltaxamount);

            totalmrp += Convert.ToDecimal(lblfb.Text.Trim()) * Convert.ToDecimal(txtQTY.Text.Trim());
            lblSubT.Text = Convert.ToString(String.Format("{0:f}", totalmrp));
        }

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
            dt.Columns.Add("IGSTRate", typeof(decimal));
            dt.Columns.Add("CGSTRate", typeof(decimal));
            dt.Columns.Add("SGSTRate", typeof(decimal));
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
                //int CountRate = 0;
                //CountRate = Convert.ToInt32(objdut.GetScalar("select dbo.UDF_CheckTaxSettings(" + Convert.ToInt32(ViewState["pid"].ToString()) + "," + TransferStateId + ")").ToString());

                //if (CountRate == 0)
                //{
                //    Label1.Text = "Tax Rate is not set, please set taxrate of the state!";
                //}
                //else
                //{
                //    Label1.Text = "";
                //}
                //double dcommission = Convert.ToDouble(objdut.GetScalar("select commission from branch_master where brid='" + ddbranch.SelectedValue + "'"));
                //DataTable dtpdetails = objdut.GetDataTable("select p.commodity_id, p.PTCID, p.Pname, p.pcode, p.companydiscount, p.directdiscount, OfferPrice=p.dp,DP=p.dp, FP=p.dp,Taxhead=pod.taxname,taxrate=pod.taxrate, p.Pid,DMARGIN=(p.dcommission*" + dcommission + "/100), P.MRP from product_master p,purchase_order_details pod where p.pid='" + ViewState["pid"].ToString() + "' and p.pActive=1");
                //if (dtpdetails.Rows.Count > 0)
                //{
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
                BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddbranch.SelectedValue), cFormV, fformV, "TO", Convert.ToInt32(ViewState["pid"].ToString()), Convert.ToDecimal(txtTEVP.Text), Convert.ToInt32(txtquantity.Text.Trim()));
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
                    newrow["TaxHead"] = list.ShowTax;
                    newrow["TaxRate"] = list.TaxRate;
                    newrow["taxAmount"] = list.TaxAmount;
                    newrow["NetAmount"] = list.TotalNetAmount;
                    newrow["DMARGIN"] = list.Dmargin;
                    newrow["requestQTY"] = txtquantity.Text.Trim();
                    newrow["pid"] = list.PID;
                    newrow["IGSTRate"] = list.IGSTRate;
                    newrow["SGSTRate"] = list.SGSTRate;
                    newrow["CGSTRate"] = list.CGSTRate;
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
            //int CountRate = 0;
            //CountRate = Convert.ToInt32(objdut.GetScalar("select dbo.UDF_CheckTaxSettings(" + Convert.ToInt32(ViewState["pid"].ToString()) + "," + TransferStateId + ")").ToString());

            //if (CountRate == 0)
            //{
            //    Label1.Text = "Tax Rate is not set, please set taxrate of the state!";
            //}
            //else
            //{
            //    Label1.Text = "";
            //}
            //double dcommission = Convert.ToDouble(objdut.GetScalar("select commission from branch_master where brid='" + ddbranch.SelectedValue + "'"));
            //DataTable dtpdetails = objdut.GetDataTable("select p.commodity_id, p.PTCID, p.Pname, p.pcode, p.companydiscount, p.directdiscount, OfferPrice=p.dp,DP=p.dp, FP=p.dp-(p.dcommission-(p.dcommission*" + dcommission + "/100)), p.Pid, DMARGIN=(p.dcommission*" + dcommission + "/100), P.MRP from product_master p where p.pid='" + ViewState["pid"].ToString() + "' and p.pActive=1");
            //if (dtpdetails.Rows.Count > 0)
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
            BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddbranch.SelectedValue), cFormV, fformV, "TO", Convert.ToInt32(ViewState["pid"].ToString()), Convert.ToDecimal(txtTEVP.Text), Convert.ToInt32(txtquantity.Text.Trim()));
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
                newrow["TaxHead"] = list.ShowTax;
                newrow["TaxRate"] = list.TaxRate;
                newrow["taxAmount"] = list.TaxAmount;
                newrow["NetAmount"] = list.TotalNetAmount;
                newrow["DMARGIN"] = list.Dmargin;
                newrow["requestQTY"] = txtquantity.Text.Trim();
                newrow["pid"] = list.PID;
                newrow["IGSTRate"] = list.IGSTRate;
                newrow["SGSTRate"] = list.SGSTRate;
                newrow["CGSTRate"] = list.CGSTRate;
               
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
        setDetails("", "", txtbarcode.Text, Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void txtprodname_TextChanged1(object sender, EventArgs e)
    {
        setDetails(txtprodname.Text, "", "", Convert.ToInt16(ddTware.SelectedValue));
    }
    protected void txtskuno_TextChanged(object sender, EventArgs e)
    {
        setDetails("", txtskuno.Text, "", Convert.ToInt16(ddTware.SelectedValue));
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
            txtavqty.Text = string.Format("{0:f}", list.Qty);
            txtTEVP.Text = string.Format("{0:f}", list.DP);

            ViewState["pid"] = list.PID;
            txtavqty.Focus();
        }
    }
   
 
    protected void lblhandling_TextChanged(object sender, EventArgs e)
    {
        lblGT.Text =string.Format("{0:f}", (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text)));
        lblshipcharge.Text = lblhandling.Text;
        //showDetails();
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
        //ddtax.SelectedIndex = 0;
        //ddtax.Enabled = true;
        showDetails();
    }

     
    protected void ddlbranch_SelectedIndexChanged(object sender, EventArgs e)
    {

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