using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Xml;
using System.IO;



public partial class SP_ReturnToWHI : System.Web.UI.Page
{
    //___________________product List__________________________
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> getproductList(string prefixText, int count, string contextKey)
    {
        List<string> productnames = new List<string>();


        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {

                // string cmdText = "select pm.pid,(pm.pname) as pcode,(pm.pcode+' (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pname like '%'+ @SearchText + '%'";
                string cmdText = "select pm.pid,(pm.pname) as pcode,(pm.Pname+' || '+pm.pcode+' || '+sm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pname like '%'+@SearchText+'%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0" || contextKey != null)
                {
                    cmdText += " and sm.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", contextKey);
                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,sm.barcode,pm.mrp   order by pm.pname";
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
                string cmdText = "select pm.pid,(pm.pname) as pcode,(pm.pcode+' || '+pm.pname+' || '+sm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pcode like '%'+@SearchText+'%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0" || contextKey != null)
                {
                    cmdText += " and sm.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", contextKey);
                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,sm.barcode,pm.mrp   order by pm.pname";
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
                string cmdText = "select pm.pid,(pm.pname) as pcode,(sm.barcode+' || '+pm.pname+' || '+pm.pcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and sm.barcode like '%'+@SearchText+'%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0" || contextKey != null)
                {
                    cmdText += " and sm.brid=@brid";
                    cmd.Parameters.AddWithValue("@brid", contextKey);
                }
                cmdText += " group by pm.pid,pm.pname,pm.pcode,sm.barcode,pm.mrp   order by pm.pname";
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
    decimal totalmrp = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["BFID"] != null)
        {
        }
        else
        {
            Response.Redirect("../Store/Login.aspx");
        }
        Hf_Sessionval.Value = Convert.ToString(Session["BFID"]);
        if (!this.Page.IsPostBack)
        {
            txtfromdate.Text = string.Format("{0:dd/MM/yyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = string.Format("{0:dd/MM/yyy}", IndianTime.GetIndianTime());
            bindBranch();
            BindRETurnLIST();

        }
    }
    protected void bindBranch()
    {

        DataTable dtWare = getSellerData.GetStoreData(Convert.ToInt32(Session["BFID"]), 4, 0);
        if (dtWare.Rows.Count > 0)
        {
            ddTware.DataSource = dtWare;
            ddTware.DataTextField = "BrName";
            ddTware.DataValueField = "BRID";
            ddTware.DataBind();
            ddlwarehouse.DataSource = dtWare;
            ddlwarehouse.DataTextField = "BrName";
            ddlwarehouse.DataValueField = "BRID";
            ddlwarehouse.DataBind();
        }
        ddTware.Items.Insert(0, "-- MSP --");
        ddTware.Enabled = false;
        ddTware.SelectedValue = Session["BFID"].ToString();
        ddlwarehouse.Items.Insert(0, "-- MSP --");
        ddlwarehouse.Enabled = false;
        ddlwarehouse.SelectedValue = Session["BFID"].ToString();
        if (ddTware.SelectedIndex > 0)
        {
            DataTable dtwarehouseInfo = getSellerData.GetStoreData(Convert.ToInt32(ddTware.SelectedValue), 4, 0);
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
        int ParentFranchisee = Convert.ToInt32(objdut.GetScalar("select Franchisee from Branch_master where BRID=(select Parentid from branch_master where brid="+Session["BFID"].ToString()+")").ToString());
        int ParentID = Convert.ToInt32(objdut.GetScalar("select Parentid from branch_master where brid=" + Session["BFID"].ToString() + "").ToString());
        DataTable dtTSS = new DataTable();
        if (ParentID > 1)
        {
            dtTSS = getSellerData.GetStoreData(ParentID, ParentFranchisee, 0);
        }
        else
        {
            dtTSS = getSellerData.GetStoreData(0, 2, 0);
        }
        if (dtTSS.Rows.Count > 0)
        {
            ddlMSP.DataSource = dtTSS;
            ddlMSP.DataTextField = "BrName";
            ddlMSP.DataValueField = "BRID";
            ddlMSP.DataBind();
            ddlbranch.DataSource = dtTSS;
            ddlbranch.DataTextField = "BrName";
            ddlbranch.DataValueField = "BRID";
            ddlbranch.DataBind();
        }
        if (ParentFranchisee == 1)
        {
            lblParenttype.Text = "DSP";
            ddlMSP.Items.Insert(0, "-- DSP  --");
            ddlbranch.Items.Insert(0, "-- DSP  --");
        }
        
        else
        {
            lblParenttype.Text = "Warehouse";
            ddlMSP.Items.Insert(0, "-- Warehouse  --");
            ddlbranch.Items.Insert(0, "-- Warehouse  --");
        }
        ddlMSP.Dispose();
    }
    private void BindRETurnLIST()
    {
        int ParentFranchisee = Convert.ToInt32(objdut.GetScalar("select Franchisee from Branch_master where BRID=(select Parentid from branch_master where brid=" + Session["BFID"].ToString() + ")").ToString());
        string str = "";
        if (ParentFranchisee > 1)
            str = "select distinct po.PONumber,po.POAmount,po.TotalNet,po.TaxAmount,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid)AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,Status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferFrom=b.brid and po.vid=0 and  b.Parentid=b1.brid  AND po.transferfrom=" + Session["BFID"].ToString() + " and po.transferto in (select BRID from Branch_master where Franchisee=2) ";
            
        else
            str = "select distinct po.PONumber,po.POAmount,po.TotalNet,po.TaxAmount,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid)AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,Status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferFrom=b.brid and po.vid=0 and  b.Parentid=b1.brid  AND po.transferfrom=" + Session["BFID"].ToString() + " and po.transferto=b.parentID ";
        
        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            DateTime fromdate = dateformat(txtfromdate.Text.Trim());
            DateTime todate = dateformat(txttodate.Text.Trim());

            if (fromdate > todate)
            {
                lblerror.Text = "From date cannot be greater than todate";
                lblerror.ForeColor = System.Drawing.Color.Red;

                return;
            }

            todate = todate.AddDays(1);

            str = str + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

        }

        if (ddlbranch.SelectedIndex != 0)
        {
            str = str + " and po.Transferfrom = '" + ddlbranch.SelectedValue + "'";

        }
        if (ddlwarehouse.SelectedIndex != 0)
        {
            str = str + " and b.brid = '" + ddlwarehouse.SelectedValue + "'";
        }
        str = str + "order by PONumber desc";

        DataTable dt = objdut.GetDataTable(str);
        if (dt.Rows.Count > 0)
        {
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }
        else
        {
            dt.Dispose();
            Repeater1.DataSource = null;
            Repeater1.DataBind();

        }

        
    }
    protected void tbcreate_Click(object sender, ImageClickEventArgs e)
    {
        
        tableforCreate.Visible = true;
        tableforlilst.Visible = false;
    }

    protected void txtbarcode_TextChanged1(object sender, EventArgs e)
    {
        string BARCODESub;

        int a = txtbarcode.Text.Trim().IndexOf('|');
        if (a > -1)
        {
            BARCODESub = txtbarcode.Text.Trim().Substring(0, a);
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
            txtavqty.Text = getSellerData.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(dtpdetails.Rows[0]["pid"].ToString()), "QuantityInStock").ToString();
            txtquantity.Text = "0";
            // ddlunittype.SelectedValue = "1";
        }
    }
    protected void txtskuno_TextChanged(object sender, EventArgs e)
    {
        string spSKUNO;

        int a = txtskuno.Text.Trim().IndexOf('|');
        if (a > -1)
        {
            spSKUNO = txtskuno.Text.Trim().Substring(0, a); 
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
            txtavqty.Text = getSellerData.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(dtpdetails.Rows[0]["pid"].ToString()), "QuantityInStock").ToString();
            txtquantity.Text = "0";
            // ddlunittype.SelectedValue = "1";
        }

    }
    protected void txtprodname_TextChanged1(object sender, EventArgs e)
    {
        string spPname;

        int a = txtprodname.Text.IndexOf('|');
        if (a > -1)
        {
            spPname = txtprodname.Text.Substring(0, a);
            txtprodname.Text = spPname;
        }
        string strp = "Select  pid,Dmargin,MRP,pcode,barcode,pname from product_master where replace(pname,'''','')='" + txtprodname.Text.Trim().Replace("'","") + "'";
        DataTable dtpdetails = objdut.GetDataTable(strp);
        if (dtpdetails.Rows.Count > 0)
        {
            ViewState["pid"] = dtpdetails.Rows[0]["pid"].ToString();

            txtmargin.Text = string.Format("{0:f}", dtpdetails.Rows[0]["Dmargin"]);
            txtmrpshow.Text = string.Format("{0:f}", dtpdetails.Rows[0]["MRP"]);
            txtprodname.Text = dtpdetails.Rows[0]["pname"].ToString();
            txtbarcode.Text = dtpdetails.Rows[0]["barcode"].ToString();
            txtskuno.Text = dtpdetails.Rows[0]["pcode"].ToString();
            txtavqty.Text = getSellerData.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(dtpdetails.Rows[0]["pid"].ToString()), "QuantityInStock").ToString();
            txtquantity.Text = "0";
            //ddlunittype.SelectedValue = "1";
        }

    }

    protected void Button1_Click(object sender, ImageClickEventArgs e)
    {

        //-----------------------------------------------------//

        if (txtquantity.Text != "" || txtquantity.Text != "0")
        {
            int qty = Convert.ToInt32(txtquantity.Text);
            int avaible = getSellerData.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(ViewState["pid"].ToString()), "QuantityInStock");
            if (avaible > 0)
            {
                if (qty > avaible)
                {
                    lblMsg.Text = "Sorry ! only " + avaible.ToString() + " Quantity available in stock";
                    Label1.Text = "Sorry ! only " + avaible.ToString() + " Quantity available in stock";
                    txtquantity.Focus();
                    return;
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
        ddlMSP.Enabled = false;
    }
    protected void Clearfield()
    {
        txtskuno.Text = "";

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
        int TransferStateId = 0, TransToStateID = 0;
        string FromVATno = "", ToVATno = "";

        TransToStateID = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddlMSP.SelectedValue + "").ToString());
        TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
        ToVATno = objdut.GetScalar("select TIN from branch_master where brid=" + ddlMSP.SelectedValue + "").ToString().Trim();
        FromVATno = objdut.GetScalar("select TIN from branch_master where brid=" + ddTware.SelectedValue + "").ToString().Trim();

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtquantityGRID");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfb = (Label)ri.FindControl("lbldp");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblptcid = (Label)ri.FindControl("lblptcid");
            Label lblcomoid = (Label)ri.FindControl("lblcomoid");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");

            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lbltotalAmount = (Label)ri.FindControl("lbltotalAmount");
            Label lblTaxAmount = (Label)ri.FindControl("lbltaxAmount");
            Label showTaxType = (Label)ri.FindControl("showTaxType");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
            Label lblPrice = (Label)ri.FindControl("lblPrice");

            decimal taxrate1 = 0;
            if (TransToStateID == TransferStateId)
            {
                string[] strrate = new string[2];
                int count = 0;
                count = Convert.ToInt32(objdut.GetScalar("select count(*) from taxrate where stateid in (" + TransToStateID + ",0) and ptcid=" + lblptcid.Text + "  and isActive=1 ").ToString());
                if (count > 0)
                {
                    string TaxamountNrate = objdut.GetScalar("select dbo.UDF_getTaxAmountNRate(" + lblpid.Text + "," + TransToStateID + "," + lblfb.Text + ")").ToString();
                    if (TaxamountNrate != "0.00,0.00")
                    {
                        strrate = TaxamountNrate.Split(',');
                        taxrate1 = Convert.ToDecimal(strrate[1].ToString());
                        lblPrice.Text = string.Format("{0:f}", Convert.ToDecimal(lblfb.Text) - Convert.ToDecimal(strrate[0]));
                        if (ToVATno == FromVATno)
                        {
                            lblTaxAmount.Text = "0";
                            taxrate1 = 0;
                        }
                        else
                        {
                            lblTaxAmount.Text = string.Format("{0:f}", Convert.ToDecimal(strrate[0]));
                        }
                        lbltotalAmount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblPrice.Text) + Convert.ToDecimal(lblTaxAmount.Text)) * Convert.ToDecimal(txtQTY.Text));

                    }
                    else
                    {

                        taxrate1 = 0;
                        lblPrice.Text = string.Format("{0:f}", Convert.ToDecimal(lblfb.Text) - taxrate1);
                    }
                    taxrate = taxrate + Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lblTaxAmount.Text));
                }
                else
                {
                    taxrate = taxrate + 0;
                    lblPrice.Text = string.Format("{0:f}", Convert.ToDecimal(lblfb.Text));
                    lblTaxAmount.Text = string.Format("{0:f}", 0);
                    lbltotalAmount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblfb.Text) * Convert.ToDecimal(txtQTY.Text)));

                }
                string TaxHead = objdut.GetScalar("select ptc.class from productTaxClass ptc, product_master p where p.ptcid=ptc.ptcid and p.pid=" + lblpid.Text + "").ToString();
                showTaxType.Text = TaxHead + " " + string.Format("{0:f}", taxrate1) + "%";
                lbltaxhead.Text = TaxHead.ToString();
                lbltaxrate.Text = string.Format("{0:f}", taxrate1);
            }
            else
            {
                string TaxHead = objdut.GetScalar("select ptc.class from productTaxClass ptc, product_master p where p.ptcid=ptc.ptcid and p.pid=" + lblpid.Text + "").ToString();

                taxrate1 = 2;
                lblTaxAmount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblfb.Text) * taxrate1 / 100));
                lbltotalAmount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblfb.Text) + (Convert.ToDecimal(lblfb.Text) * taxrate1 / 100)) * Convert.ToDecimal(txtQTY.Text));

                lblPrice.Text = string.Format("{0:f}", Convert.ToDecimal(lblfb.Text) - Convert.ToDecimal(lblTaxAmount.Text));
                taxrate = taxrate + Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lbltotalAmount.Text));
                showTaxType.Text = "CST " + taxrate1 + " %";
                lbltaxhead.Text = TaxHead.ToString();
                lbltaxrate.Text = string.Format("{0:f}", taxrate1);
                //}
            }
            totalmrp = totalmrp + (Convert.ToDecimal(lblPrice.Text) * Convert.ToDecimal(txtQTY.Text));
        }


        //}
        totaltaxamount = taxrate;
        // --- Excl. Tax Amount
        lblSubT.Text = string.Format("{0:f}", totalmrp);
        // tax Amount
        lblTax.Text = String.Format("{0:f}", totaltaxamount);
        // paid tax
        lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) - Convert.ToDecimal(lbltaxPaid.Text)).ToString();
        // handling Charge

        gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));

        if (gtotal <= 0)
        {
            lblGT.Text = String.Format("{0:f}", 0);
        }
        else
        {
            lblGT.Text = String.Format("{0:f}", gtotal);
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
            dt.Columns.Add("BV", typeof(decimal));
            dt.Columns.Add("DP", typeof(decimal));

            dt.Columns.Add("requestQTY", typeof(Int32));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("PTCID", typeof(Int32));
            dt.Columns.Add("COMOID", typeof(Int32));

            ViewState["pDATA"] = dt;
        }

        dt = (DataTable)ViewState["pDATA"];

        int rowcount = dt.Rows.Count;
        dt2 = dt;
        int countp = 0;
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
                DataTable dtpdetails = objdut.GetDataTable("select p.comodity_id,p.PTCID,p.Pname,p.pcode,p.dp,p.bv,p.Pid,P.DMARGIN,P.MRP from product_master p where p.pid=" + ViewState["pid"].ToString() + " and p.pActive=1");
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

                    newrow["requestQTY"] = txtquantity.Text.Trim();
                    newrow["pid"] = dtpdetails.Rows[0]["pid"].ToString();
                    newrow["PTCID"] = dtpdetails.Rows[0]["PTCID"].ToString();
                    newrow["COMOID"] = dtpdetails.Rows[0]["Comodity_ID"].ToString();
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
            DataTable dtpdetails = objdut.GetDataTable("select p.comodity_id,p.PTCID,p.Pname,p.pcode,p.dp,p.bv,p.Pid,P.DMARGIN,P.MRP from product_master p where p.pid=" + ViewState["pid"].ToString() + " and p.pActive=1");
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

                newrow["requestQTY"] = txtquantity.Text.Trim();
                newrow["pid"] = dtpdetails.Rows[0]["pid"].ToString();
                newrow["PTCID"] = dtpdetails.Rows[0]["PTCID"].ToString();
                newrow["COMOID"] = dtpdetails.Rows[0]["Comodity_ID"].ToString();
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
    protected void btnSearch_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void btnReset_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {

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
                cform.Checked = true;
                lblstatetsnmessage.Text = " (Inter State)";
            }
            
        }
        else
        {

            lblcontactCP.Text = "N/A";
            lblmobileT.Text = "N/A";
            lblCAddress.Text = "N/A";
            // lblwareemailT.Text = "N/A";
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
        //decimal CreditValues = Convert.ToDecimal(objdut.GetScalar("select dbo.UDF_getCreditStatus(" + Convert.ToInt64(ddlMSP.SelectedValue) + ")"));

        //if (Convert.ToDecimal(lblGT.Text) > CreditValues)
        //{
        //    lblMsg.Text = "Available credit value is Rs. " + CreditValues + ",you can't exceed this value.!";
        //    return;
        //}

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
                    string spName = "usp_generateTO";
                    SqlParameter[] parram = new SqlParameter[10];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "INSERT";

                    parram[1] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddlMSP.SelectedValue);

                    parram[2] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[2].Value = 0;

                    parram[3] = new SqlParameter("@WHID", SqlDbType.BigInt);
                   
                    parram[3].Value = Convert.ToInt64(ddTware.SelectedValue);

                    parram[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[4].Direction = ParameterDirection.Output;

                    parram[5] = new SqlParameter("@ProductXML", SqlDbType.VarChar, 800000);
                    parram[5].Value = xmldocument;

                    parram[6] = new SqlParameter("@generatedBy", SqlDbType.BigInt);
                    parram[6].Value = Convert.ToInt64(Session["BFID"].ToString());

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
                    parram[8].Value = IndianTime.GetIndianTime().AddDays(7).ToString();
                    parram[9] = new SqlParameter("@handlingCharge", SqlDbType.Money);
                    parram[9].Value = Convert.ToDecimal(lblhandling.Text);
                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Successfully Created Order.!!";

                    }
                    if (Result < 0)
                    {
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                        lblMsg.Text = "Please try after 2 minutes..!!";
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
            TextBox txtQTY = (TextBox)ri.FindControl("txtquantityGRID");

            if (txtQTY.Text != "" && txtQTY.Text != "0")
            {

                Label lblptcid = (Label)ri.FindControl("lblptcid");
                Label lblcomoid = (Label)ri.FindControl("lblcomoid");
                Label lblfp = (Label)ri.FindControl("lblPrice");

                Label lblQTY = (Label)ri.FindControl("lblquantity");
                Label lblpid = (Label)ri.FindControl("lblpid");
                Label lblproductname = (Label)ri.FindControl("lblproductname");
                Label lblunitid = (Label)ri.FindControl("lblunitid");
                Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
                Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
                productstatus = 1;
                XmlElement childNode = xmldoc.CreateElement("Branch");
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UID", "1");
                childNode.SetAttribute("UnitPrice", lblfp.Text);

                childNode.SetAttribute("Qty", txtQTY.Text);
                childNode.SetAttribute("pstatus", productstatus.ToString());
                childNode.SetAttribute("TaxHead", lbltaxhead.Text);
                childNode.SetAttribute("TaxRate", lbltaxrate.Text.ToString());

                RootNode.AppendChild(childNode);

            }

        }
        XMLD = xmldoc.OuterXml;
        return XMLD;

    }
}