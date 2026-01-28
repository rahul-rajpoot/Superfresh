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
using System.Web.UI.HtmlControls;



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
    TOPOManagement OBJTOPO = new TOPOManagement();
    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    decimal totalmrp = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["FRID"] != null)
        {
        }
        else
        {
            Response.Redirect("../Store/Login.aspx");
        }
        Hf_Sessionval.Value = Convert.ToString(Session["FRID"]);
        if (!this.Page.IsPostBack)
        {
            txtfromdate.Text = string.Format("{0:dd/MM/yyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = string.Format("{0:dd/MM/yyy}", IndianTime.GetIndianTime());
            ddTware.Items.Insert(0, new ListItem("--- C&F ---", "0"));
            ddlMSP.Items.Insert(0, new ListItem("--- C&F ---", "0"));
            bindwarehouse();
            //BindMSP();
            bindBranch();
            BindRETurnLIST();

        }
    }
    private void bindwarehouse()
    {
        ddTware.Items.Clear();
        string wareHs = "";
        wareHs = "select brid ,brname=brname+'( '+brcode+')' from branch_master where bractive=1 and franchisee=1 and brid='" + Session["FRID"] + "'";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddTware.DataSource = dtware;
            ddTware.DataTextField = "brname";
            ddTware.DataValueField = "brid";
            ddTware.DataBind();
        }
        ddTware.Items.Insert(0, new ListItem("--- DSP ---", "0"));
        //dtware.Dispose();
    }

    protected void bindBranch()
    {
        DataTable dtWare = new DataTable();
        dtWare = getSellerData.GetStoreData(Convert.ToInt32(Session["FRID"]), 4, 0);

        if (dtWare.Rows.Count > 0)
        {
            ddlwarehouse.DataSource = dtWare;
            ddlwarehouse.DataTextField = "BrName";
            ddlwarehouse.DataValueField = "BRID";
            ddlwarehouse.DataBind();
        }
        ddlwarehouse.Items.Insert(0, "-- MSP --");
        ddlwarehouse.Enabled = false;
        ddlwarehouse.SelectedValue = Session["FRID"].ToString();
        
        dtWare.Dispose();

        string str = "select brid ,brname=brname+'( '+brcode+')' from branch_master where bractive=1 and franchisee=3 and brid in(select parentid from branch_master where brid='" + ddlwarehouse.SelectedValue + "')";
       
        DataTable dt5 = objdut.GetDataTable(str);
        if (dt5.Rows.Count > 0)
        {           
            ddlbranch.DataSource = dt5;
            ddlbranch.DataTextField = "BrName";
            ddlbranch.DataValueField = "BRID";
            ddlbranch.DataBind();
        }
        ddlwarehouse.Items.Insert(0, "-- MSP --");
    }
    private void BindRETurnLIST()
    {
        int ParentFranchisee = Convert.ToInt32(objdut.GetScalar("select Franchisee from Branch_master where BRID=(select Parentid from branch_master where brid=" + Session["FRID"].ToString() + ")").ToString());
        string str = "";
        if (ParentFranchisee > 1)
        {
            int PrenntID = Convert.ToInt32(objdut.GetScalar("select Parentid from branch_master where brid=" + Session["FRID"].ToString() + "").ToString());
            if (PrenntID == 1)
            {
                str = "select distinct po.PONumber,po.POAmount,po.TotalNet,po.TaxAmount,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid)AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,Status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferFrom=b.brid and po.vid=0 and  b.Parentid=b1.brid  AND po.transferfrom=" + Session["FRID"].ToString() + " and po.transferto in (select BRID from Branch_master where Franchisee=2) ";
            }
            else
            {
                str = "select distinct po.PONumber,po.POAmount,po.TotalNet,po.TaxAmount,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid)AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,Status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferFrom=b.brid and po.vid=0 and  b.Parentid=b1.brid  AND po.transferfrom=" + Session["FRID"].ToString() + " and po.transferto=b.parentID ";
            }
        }
        else
            str = "select distinct po.PONumber,po.POAmount,po.TotalNet,po.TaxAmount,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid)AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,Status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferFrom=b.brid and po.vid=0 and  b.Parentid=b1.brid  AND po.transferfrom=" + Session["FRID"].ToString() + " and po.transferto in (select BRID from Branch_master where Franchisee=2) ";
        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            DateTime fromdate = dateformat(txtfromdate.Text.Trim());
            DateTime todate = dateformat(txttodate.Text.Trim());

            if (fromdate > todate)
            {
                lblerror.Text = "From date cannot be greater than  todate";
                lblerror.ForeColor = System.Drawing.Color.Red;

                return;
            }

            todate = todate.AddDays(1);

            str = str + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

        }

        if (ddlbranch.SelectedIndex != 0)
        {
            str = str + " and b1.brid = '" + ddlbranch.SelectedValue + "'";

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
        if(ddlMSP.SelectedIndex==0)
        {
            Label1.Text = "Please Select Consignee";
            return;
        }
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
        taxrate = 0;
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

            taxrate = taxrate + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lblTaxAmount.Text)));
            totalmrp += Convert.ToDecimal(lblPrice.Text.Trim()) * Convert.ToDecimal(txtQTY.Text.Trim());

            totaltaxamount = taxrate;
            lblTax.Text = String.Format("{0:f}", totaltaxamount);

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
            ViewState["pDATA"] = dt;
        }

        dt = (DataTable)ViewState["pDATA"];

        int rowcount = dt.Rows.Count;
        int FromSID = 0, ToSID = 0;
        //TABFOOTER.Visible = true;
        dt2 = dt;
        int countp = 0;
        tblStateGrid.Visible = true;
        FromSID = OBJTOPO.GetSID(Convert.ToInt32(ddTware.SelectedValue), "BRANCH");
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
                //if (FForm.Checked == true)
                //   fformV = 1;
                BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddlMSP.SelectedValue), cFormV, fformV, "TO", Convert.ToInt64(ViewState["pid"].ToString()), Convert.ToDecimal(txtmargin.Text), Convert.ToInt32(txtquantity.Text.Trim()));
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
            /// if (FForm.Checked == true)
            // fformV = 1;
            BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddlMSP.SelectedValue), cFormV, fformV, "TO", Convert.ToInt64(ViewState["pid"].ToString()), Convert.ToDecimal(txtmargin.Text), Convert.ToInt32(txtquantity.Text.Trim()));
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
            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,city c where w.distid=c.CTID and  w.brid=" + ddTware.SelectedValue + " and w.SID=s.SID");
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
        ddlMSP.Items.Clear();
        string str = "select brid ,brname=brname+'( '+brcode+')' from branch_master where bractive=1 and franchisee=2";
        DataTable dtwaree = objdut.GetDataTable(str);
        if (dtwaree.Rows.Count > 0)
        {
            ddlMSP.DataSource = dtwaree;
            ddlMSP.DataTextField = "brname";
            ddlMSP.DataValueField = "brid";
            ddlMSP.DataBind();
        }
        ddlMSP.Items.Insert(0, new ListItem("--- C&F ---", "0"));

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
                    parram[8] = new SqlParameter("@opGeneratedDate", SqlDbType.DateTime);
                    parram[8].Value = IndianTime.GetIndianTime().AddDays(7).ToString();
                    parram[9] = new SqlParameter("@handlingCharge", SqlDbType.Money);
                    parram[9].Value = Convert.ToDecimal(lblhandling.Text);
                    int Result =  objdut.ExecuteSqlSP(parram, spName);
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
                Label lblPrice = (Label)ri.FindControl("lblPrice");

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
                childNode.SetAttribute("UnitPrice", lblPrice.Text);

                childNode.SetAttribute("Qty", txtQTY.Text);
                childNode.SetAttribute("pstatus", productstatus.ToString());
                childNode.SetAttribute("TaxHead", lbltaxhead.Text);
                childNode.SetAttribute("TaxRate", lbltaxrate.Text);

                RootNode.AppendChild(childNode);

            }

        }
        XMLD = xmldoc.OuterXml;
        return XMLD;

    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblGtaxAmount = (Label)e.Row.FindControl("lblGtaxAmount");
            Label lblTEWP = (Label)e.Row.FindControl("lblTEWP");
            Label Netamount = (Label)e.Row.FindControl("Netamount");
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
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label lblPrice = (Label)e.Item.FindControl("lblPrice");
            Label showTaxType = (Label)e.Item.FindControl("showTaxType");
            Label lblTaxAmount = (Label)e.Item.FindControl("lblTaxAmount");
            Label lbltaxhead = (Label)e.Item.FindControl("lbltaxhead");
            Label lbltaxrate = (Label)e.Item.FindControl("lbltaxrate");
            Label lbltotalAmount = (Label)e.Item.FindControl("lbltotalAmount");
            TextBox txtquantityGRID = (TextBox)e.Item.FindControl("txtquantityGRID");

            int iscombo = Convert.ToInt32(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid='" + lblpid.Text + "'"));
            if (iscombo == 1)
            {
                lbltaxhead.Text = "N/A";
                lbltaxrate.Text = "0";
                showTaxType.Text = "N/A";

                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                ComboTax = 0; amountdiscount = 0; ComboTax = 0; ComboFPSum = 0; ComboTotalFPSum = 0; ComboTotalMargin = 0;
                string uu = "";
                int FromSID = OBJTOPO.GetSID(Convert.ToInt32(ddTware.SelectedValue), "BRANCH");
                int ToSID = OBJTOPO.GetSID(Convert.ToInt32(ddlMSP.SelectedValue), "BRANCH");

                if (ToSID == FromSID)
                {
                    //uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,ptc.class,CMRP=Cd.MRP,DP=cd.DP,SMagin=Cd.DA,CMargin=Cd.DA,SDP=Cd.DP-Cd.DA,CDP=Cd.Quantity*(Cd.DP-Cd.DA),TEWPSP=cd.Quantity*((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))), TaxAmount=cd.Quantity*((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100)),TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    //uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,Taxhead=ptc.class,CMRP=Cd.MRP,DP=case when cd.DP=0 then 0 else cd.DP end,SMagin=case when cd.DP=0 then 0 else Cd.DA end,CMargin=case when cd.DP=0 then 0 else Cd.DA end ,SDP=Cd.DP-Cd.DA,CDP=case when cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.DP=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100))end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                }
                else
                {
                    if (cform.Checked == true)
                    {
                        uu = @"Select p.pcode,p.Pname,TDP=(cd.DP)*cd.Quantity,Cd.Quantity,Taxhead='CST',CMRP=Cd.MRP,DP=cd.DP,SMagin=case when cd.DP=0 then 0 else p.Dmargin end,CMargin=case when cd.DP=0 then 0 else p.Dmargin end,SDP=Cd.DP,CNF_Price=case when cd.dp=0 then 0 else cd.dp-p.Dmargin end ,CDP=case when cd.DP=0 then 0 else Cd.Quantity*(Cd.DP-p.Dmargin) end,TEWPSP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102) end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*100/(102))*2/100 end,TaxRate=2 from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    }
                    else
                    {
                        uu = @"Select p.pCode,p.Pname,TDP=(cd.DP)*cd.Quantity, Cd.Quantity,Taxhead=ptc.class,CMRP=Cd.MRP,DP=case when cd.DP=0 then 0 else cd.DP end,SMagin=case when cd.DP=0 then 0 else Cd.DA end,CMargin=case when cd.DP=0 then 0 else Cd.DA end ,SDP=Cd.DP-Cd.DA,CDP=case when cd.DP=0 then 0 else (Cd.DP-Cd.DA) end,TEWPSP=case when cd.DP=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))))end, TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0))/100))end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + FromSID + ",cd.dp),0)) from Combo_Details CD, Combo_master C, Product_master p  ,productTaxClass ptc where p.ptcid=ptc.ptcid and p.pid=cd.pid and C.coid=Cd.Coid and C.ComboPID=" + lblpid.Text + " order by cd.dp desc";
                    }
                }

                DataTable DtCombo = objdut.GetDataTable(uu);
                GridView GridView1 = (GridView)e.Item.FindControl("GridView1");
                if (DtCombo.Rows.Count > 0)
                {
                    GridView1.DataSource = DtCombo;
                    GridView1.DataBind();
                    GridView1.Visible = true;
                    trcombo.Visible = true;
                }
                lblPrice.Text = string.Format("{0:f}", ComboFPSum);
                lblTaxAmount.Text = string.Format("{0:f}", ComboTax);
                lbltotalAmount.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(txtquantityGRID.Text));
            }
            else
            {

            }
        }
    }
}