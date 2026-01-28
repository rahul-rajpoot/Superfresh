using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text;
using ShoppingCart;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using System.Web.Services;
using System.Xml;


public partial class LOC_quickPOandTO : System.Web.UI.Page
{

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    //[WebMethod(EnableSession = true)]
    public static List<string> GetSku(string prefixText)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection();

        //   string brid = Session["BFID"].ToString();
        con.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
        con.Open();
        SqlCommand cmd = new SqlCommand();

        //string ddcate= ddlcategory.se
        cmd = new SqlCommand("select Pcode from Product_master where PActive=1 and  Pcode like @Pcode+'%' ", con);
        cmd.Parameters.AddWithValue("@Pcode", prefixText);
        //  cmd.Parameters.AddWithValue("@pidin", prefixText);
        SqlDataAdapter adp = new SqlDataAdapter(cmd);
        adp.Fill(dt);
        List<string> Pcode = new List<string>();
        for (int i = 0; i < dt.Rows.Count; i++)
        {
            Pcode.Add(dt.Rows[i]["Pcode"].ToString());
        }
        return Pcode;
    }
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    //[WebMethod(EnableSession = true)]
    public static List<string> GetPname(string prefixText)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection();

        con.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
        con.Open();
        SqlCommand cmd = new SqlCommand();

        //string ddcate= ddlcategory.se
        cmd = new SqlCommand("select Pname from Product_master where PActive=1 and  Pname like '%'+ @Pname+'%' ", con);
        cmd.Parameters.AddWithValue("@Pname", prefixText);
        //  cmd.Parameters.AddWithValue("@pidin", prefixText);
        SqlDataAdapter adp = new SqlDataAdapter(cmd);
        adp.Fill(dt);
        List<string> Pname = new List<string>();
        for (int i = 0; i < dt.Rows.Count; i++)
        {
            Pname.Add(dt.Rows[i]["Pname"].ToString());
        }
        return Pname;
    }



    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    //[WebMethod(EnableSession = true)]
    public static List<string> GetVendor(string prefixText)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection();

        //   string brid = Session["BFID"].ToString();
        con.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
        con.Open();
        SqlCommand cmd = new SqlCommand();

        //string ddcate= ddlcategory.se
        cmd = new SqlCommand("select vName from Vendor_master where isActive=1 and  vName like @vName+'%' ", con);
        cmd.Parameters.AddWithValue("@vName", prefixText);
        //  cmd.Parameters.AddWithValue("@pidin", prefixText);
        SqlDataAdapter adp = new SqlDataAdapter(cmd);
        adp.Fill(dt);
        List<string> Vname = new List<string>();
        for (int i = 0; i < dt.Rows.Count; i++)
        {
            Vname.Add(dt.Rows[i]["vName"].ToString());
        }
        return Vname;
    }
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    //[WebMethod(EnableSession = true)]
    public static List<string> GetPOnumber(string prefixText)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection();

        //   string brid = Session["BFID"].ToString();
        con.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
        con.Open();
        SqlCommand cmd = new SqlCommand();

        //string ddcate= ddlcategory.se
        cmd = new SqlCommand("select PONumber from Purchase_order where  PONumber like @PONumber+'%' ", con);
        cmd.Parameters.AddWithValue("@PONumber", prefixText);
        //  cmd.Parameters.AddWithValue("@pidin", prefixText);
        SqlDataAdapter adp = new SqlDataAdapter(cmd);
        adp.Fill(dt);
        List<string> PONumber = new List<string>();
        for (int i = 0; i < dt.Rows.Count; i++)
        {
            PONumber.Add(dt.Rows[i]["PONumber"].ToString());
        }
        return PONumber;
    }
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> GetWarehouse(string prefixText)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection();

        //   string brid = Session["BFID"].ToString();
        con.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
        con.Open();
        SqlCommand cmd = new SqlCommand();

        //string ddcate= ddlcategory.se
        cmd = new SqlCommand("select Brname,Show=BrName+' ('+Brcode+')' from Branch_master where BrActive=1 and Franchisee=2 and  (BRcode like @BRTYPE +'%') or (BrName like @BRTYPE+ '%') ", con);
        // cmd = new SqlCommand("select Show=BrName+' ('+Brcode+')' from Branch_master where BrActive=1 and Franchisee=2 and  (BRcode like '% @BRTYPE %') or (BrName like '% @BRTYPE %') ", con);

        cmd.Parameters.AddWithValue("@BRTYPE", prefixText);
        //  cmd.Parameters.AddWithValue("@pidin", prefixText);
        SqlDataAdapter adp = new SqlDataAdapter(cmd);
        adp.Fill(dt);
        List<string> WBRCODE = new List<string>();
        for (int i = 0; i < dt.Rows.Count; i++)
        {
            WBRCODE.Add(dt.Rows[i]["Brname"].ToString());
        }
        return WBRCODE;
    }
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> GetBranch(string prefixText)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection();

        //   string brid = Session["BFID"].ToString();
        con.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
        con.Open();
        SqlCommand cmd = new SqlCommand();

        //string ddcate= ddlcategory.se
        cmd = new SqlCommand("select Brcode,Brname,Show=BrName+' ('+Brcode+')' from Branch_master where BrActive=1 and Franchisee=0 and  (BRcode like @BRTYPE +'%') or (BrName like @BRTYPE+ '%') ", con);
        cmd.Parameters.AddWithValue("@BRTYPE", prefixText);
        //  cmd.Parameters.AddWithValue("@pidin", prefixText);
        SqlDataAdapter adp = new SqlDataAdapter(cmd);
        adp.Fill(dt);
        List<string> BRCODE = new List<string>();
        for (int i = 0; i < dt.Rows.Count; i++)
        {
            BRCODE.Add(dt.Rows[i]["Brcode"].ToString());
        }
        return BRCODE;
    }




    DataTable tempTableDoc = new DataTable();
    DataTable tempTableDocS = new DataTable();
    DataUtility objDUT = new DataUtility();
    decimal totalvendorcost = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0, totalDP = 0, totalVC = 0;
    decimal totalhandling = 0;
    int noofproduct = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            lblVendorORpo.Text = "Supplier Name";
            //Session.Remove("Data");
            binddll();
            //if (Session["Data"] != null)
            //{
            //    GrdDoc.DataSource = (DataTable)Session["Data"];
            //    GrdDoc.DataBind();
            //}

        }
        if (GrdDoc.Rows.Count > 0)
        {
            FIELDSET1.Visible = true;
        }
        else
        { FIELDSET1.Visible = false; }
    }
    protected void binddll()
    {
        string vendor = "select Vid, vname from vendor_master where isactive=1 order by vname";
        DataTable dt = objDUT.GetDataTable(vendor);
        if (dt.Rows.Count > 0)
        {
            ddvendor.DataSource = dt;
            ddvendor.DataTextField = "Vname";
            ddvendor.DataValueField = "VID";
            ddvendor.DataBind();
            ddvendor.Items.Insert(0, "-- Select Supplier --");
        }
        dt.Dispose();


        string wareHs = "select BRID, show= brname+ ' ('+brcode+')',brname,brcode from branch_master where bractive=1 and franchisee=2 order by brname";
        DataTable dtware = objDUT.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddlwarehouse.DataSource = dtware;
            ddlwarehouse.DataTextField = "BRname";
            ddlwarehouse.DataValueField = "BRID";
            ddlwarehouse.DataBind();
            ddlwarehouse.Items.Insert(0, "- Select WareHouse -");
        }
        dtware.Dispose();
        string branch = "select BRID,show= brname+ ' ('+brcode+')', brname,brcode from branch_master where bractive=1 and franchisee in (0,1) and parentid=0 order by brname";
        DataTable dtbr = objDUT.GetDataTable(branch);
        if (dtbr.Rows.Count > 0)
        {
            ddlbranch.DataSource = dtbr;
            ddlbranch.DataTextField = "BRname";
            ddlbranch.DataValueField = "BRID";
            ddlbranch.DataBind();
            ddlbranch.Items.Insert(0, "- Select NSP/DSP -");
        }
        dtbr.Dispose();
        //--- MSP
        string branchMSP = "select BRID,show= brname+ ' ('+brcode+')', brname,brcode from branch_master where bractive=1 and franchisee=3 order by brname";
        DataTable dtbrMSP = objDUT.GetDataTable(branchMSP);
        if (dtbrMSP.Rows.Count > 0)
        {
            ddlMSP.DataSource = dtbrMSP;
            ddlMSP.DataTextField = "BRname";
            ddlMSP.DataValueField = "BRID";
            ddlMSP.DataBind();
            ddlMSP.Items.Insert(0, "- Select MSS -");
        }
        dtbrMSP.Dispose();
        string sttax = "select pc.ptcid,tax.Rate,pc.class+' ('+cast(tax.Rate as varchar)+')' as taxheadname from producttaxclass pc join TaxRate tax on tax.ptcid=pc.ptcid where tax.isactive=1 and pc.isactive=1 group by pc.ptcid,pc.class,tax.Rate order by pc.class";
        DataTable dttax = objDUT.GetDataTable(sttax);
        if (dttax.Rows.Count > 0)
        {
            ddtax.DataSource = dttax;
            ddtax.DataTextField = "taxheadname";
            ddtax.DataValueField = "Rate";
            ddtax.DataBind();
            ddtax.Items.Insert(0, new ListItem(" Tax Rate  ", "0"));
        }
        ddtax.SelectedIndex = 1;
        dttax.Dispose();
    }
    protected void radioPOtype_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (radioPOtype.SelectedValue == "0")
        {
            ddvendor.Visible = true;
            ddlpo.Visible = false;
            //txtvendor.Visible = true;
            //txtPONo.Visible = false;
            lblVendorORpo.Text = "Supplier Name";
        }
        else
        {
            lblVendorORpo.Text = "PO No.";
            ddvendor.Visible = false;
            ddlpo.Visible = true;
            //txtvendor.Visible = false;
            //txtPONo.Visible = true;
        }
    }
    protected void ImbAddnew_Click(object sender, ImageClickEventArgs e)
    {
        if (radioPOtype.SelectedValue == "0")
        {
            if (ddvendor.SelectedIndex == 0)
            {
                ddvendor.Focus();
                lblerror.Text = "Select Supplier Name!";
                return;
            }
            else
            {
                ddvendor.Enabled = false;
            }
            if (ddlwarehouse.SelectedIndex == 0)
            {
                ddlwarehouse.Focus();
                lblerror.Text = "Select Warehouse Name!";
                return;
            }
            else
            {
                ddlwarehouse.Enabled = false;
            }
            if (ddlbranch.SelectedIndex == 0)
            {
                //ddlbranch.Enabled = false;

                // txtbranch.Text = "N/A";
            }
            else
            {
                ddlbranch.Enabled = false;
                //ddlbranch.Enabled = false;
            }
            if (ddlMSP.SelectedIndex == 0)
            {

                ddlMSP.Focus();
                lblerror.Text = "Select MSS!";
                return;
            }
            //if (ddlMSP.SelectedIndex > 0)
            //{
            //    if (ddlbranch.SelectedIndex == 0 && ddlDSPMSP.SelectedIndex == 0)
            //    {

            //        ddlbranch.Focus();
            //        lblerror.Text = "Select DSP/NSP/MSP!";
            //        return;
            //    }
            //    else
            //    {
            //        ddlMSP.Enabled = false;
            //        ddlDSPMSP.Enabled = false;
            //    }

            //}

        }
        if (GrdDoc.Rows.Count == 0)
        {
            FillTempGrid();

        }
        else
        {
            if (!checkval())
                return;
            else
            {

                FillTempGrid();

            }
        }
        int lastIndex = GrdDoc.Rows.Count;
        if (lastIndex > 1)
        {
            TextBox txtskuLastIndex = (TextBox)GrdDoc.Rows[lastIndex - 1].FindControl("txtskuno");
            txtskuLastIndex.Focus();
        }

    }
    protected void FillFirstRow()
    {
        try
        {
            int Row = GrdDoc.Rows.Count;

            if (Row == 0)
            {
                Row = 0;
            }
            else if (Row > 0)
            {
                Row = Row + 1;
            }
            ////-------- Create Temp Datatable ---------------
            tempTableDoc.Columns.Add(new DataColumn("Vname", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("WRName", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("BRName", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("Pcode", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("Pname", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("VCost", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("MRP", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("OfferP", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("BatchNo", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("ME", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("ManuFTD", typeof(System.DateTime)));
            tempTableDoc.Columns.Add(new DataColumn("ExpiryDate", typeof(System.DateTime)));
            tempTableDoc.Columns.Add(new DataColumn("Qty", typeof(System.String)));

            tempTableDoc.Columns.Add(new DataColumn("Sno", typeof(System.Int32)));

            if (Row == 0)
            {
                ViewState["i"] = 1.ToString();
                DataRow de2 = tempTableDoc.NewRow();

                de2["Vname"] = ddvendor.SelectedItem.Text; //ViewState["VName"].ToString();
                de2["WRName"] = ddlwarehouse.SelectedItem.Text;// ViewState["WName"].ToString();
                de2["BRName"] = ddlbranch.SelectedItem.Text; //ViewState["BName"].ToString();
                de2["Pcode"] = "";
                de2["Pname"] = "";
                de2["VCost"] = "0";
                de2["MRP"] = "0";
                de2["OfferP"] = "0";
                de2["BatchNo"] = "";
                de2["ME"] = "0";
                de2["ManuFTD"] = "01/01/2021";
                de2["ExpiryDate"] = "01/01/2016";

                de2["Qty"] = "0";
                de2["Sno"] = ViewState["i"].ToString();
                tempTableDoc.Rows.Add(de2);
                //  Session["Data"] = tempTableDoc;




            }
            if (tempTableDoc.Rows.Count > 0)
            {
                //GrdDoc.Visible = true;
                GrdDoc.DataSource = tempTableDoc;
                GrdDoc.DataBind();
                Session["Data"] = tempTableDoc;
            }

        }
        catch
        {

        }
    }
    protected void FillTempGrid()
    {
        try
        {

            int Row = GrdDoc.Rows.Count;
            if (Row == 0)
            {
                FillFirstRow();
                Row = GrdDoc.Rows.Count;
                //Row = 1;
            }
            else if (Row > 0)
            {
                Row = Row + 1;
            }

            ////-------- Create Temp Datatable ---------------
            tempTableDoc.Columns.Add(new DataColumn("Vname", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("WRName", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("BRName", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("Pcode", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("Pname", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("VCost", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("MRP", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("OfferP", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("BatchNo", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("ME", typeof(System.String)));
            tempTableDoc.Columns.Add(new DataColumn("ManuFTD", typeof(System.DateTime)));
            tempTableDoc.Columns.Add(new DataColumn("ExpiryDate", typeof(System.DateTime)));
            tempTableDoc.Columns.Add(new DataColumn("Qty", typeof(System.String)));

            tempTableDoc.Columns.Add(new DataColumn("Sno", typeof(System.Int32)));

            if (Row > 1)
            {
                foreach (GridViewRow G_DOC in GrdDoc.Rows)
                {
                    TextBox txtskuno = (TextBox)G_DOC.FindControl("txtskuno");
                    TextBox txtproductname = (TextBox)G_DOC.FindControl("txtproductname");

                    TextBox txtmrp = (TextBox)G_DOC.FindControl("txtmrp");
                    TextBox txtoffer = (TextBox)G_DOC.FindControl("txtoffer");
                    TextBox txtbatchno = (TextBox)G_DOC.FindControl("txtbatchno");
                    TextBox txtME = (TextBox)G_DOC.FindControl("txtME");
                    TextBox txtManuFTure = (TextBox)G_DOC.FindControl("txtManuFTure");
                    TextBox txtExpDate = (TextBox)G_DOC.FindControl("txtExpDate");
                    TextBox txtqty = (TextBox)G_DOC.FindControl("txtqty");
                    //  Label lblVendorname = (Label)G_DOC.FindControl("lblVendorname");
                    TextBox txtVCOST = (TextBox)G_DOC.FindControl("txtVCOST");
                    // Label lblWareName = (Label)G_DOC.FindControl("lblWareName");
                    //Label lblBranchName = (Label)G_DOC.FindControl("lblBranchName");
                    Label slno = (Label)G_DOC.FindControl("slno");

                    DataRow de2 = tempTableDoc.NewRow();
                    de2["Vname"] = ddvendor.SelectedItem.Text; //ViewState["VName"].ToString();
                    de2["WRName"] = ddlwarehouse.SelectedItem.Text;// ViewState["WName"].ToString();
                    de2["BRName"] = ddlbranch.SelectedItem.Text;//ViewState["BName"].ToString();
                    de2["Pcode"] = txtskuno.Text;
                    de2["Pname"] = txtproductname.Text;
                    de2["VCost"] = txtVCOST.Text;
                    de2["MRP"] = txtmrp.Text;
                    de2["OfferP"] = txtoffer.Text;
                    de2["BatchNo"] = txtbatchno.Text;
                    de2["ME"] = txtME.Text;
                    de2["ManuFTD"] = dateformat(txtManuFTure.Text);
                    de2["ExpiryDate"] = dateformat(txtExpDate.Text);

                    de2["Qty"] = txtqty.Text;
                    de2["Sno"] = slno.Text;
                    tempTableDoc.Rows.Add(de2);
                    Session["Data"] = tempTableDoc;

                }
            }

            if (Row > 0)
            {
                ViewState["i"] = (Convert.ToInt32(ViewState["i"].ToString()) + 1).ToString();
                DataRow de2 = tempTableDoc.NewRow();

                de2["Vname"] = ddvendor.SelectedItem.Text; //ViewState["VName"].ToString();
                de2["WRName"] = ddlwarehouse.SelectedItem.Text;// ViewState["WName"].ToString();
                de2["BRName"] = ddlbranch.SelectedItem.Text; //ViewState["BName"].ToString();
                de2["Pcode"] = "";
                de2["Pname"] = "";
                de2["VCost"] = "0";
                de2["MRP"] = "0.0";
                de2["OfferP"] = "0.0";
                de2["BatchNo"] = "";
                de2["ME"] = "0.0";
                de2["ManuFTD"] = "01/01/2021";
                de2["ExpiryDate"] = "01/01/2016";
                de2["Qty"] = "0.0";
                de2["Sno"] = ViewState["i"].ToString();


                tempTableDoc.Rows.Add(de2);

            }
            if (tempTableDoc.Rows.Count > 0)
            {
                //  GrdDoc.Visible = true;
                GrdDoc.DataSource = tempTableDoc;
                Session["Data"] = tempTableDoc;
                GrdDoc.DataBind();
                showtable();
                // Enablefalse();
            }

        }
        catch
        {

        }
    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

    protected void Enablefalse()
    {
        foreach (GridViewRow G_DOC in GrdDoc.Rows)
        {
            TextBox txtskuno = (TextBox)G_DOC.FindControl("txtskuno");
            TextBox txtproductname = (TextBox)G_DOC.FindControl("txtproductname");
            TextBox txtskuno2 = (TextBox)G_DOC.FindControl("txtskuno2");
            TextBox txtproductname2 = (TextBox)G_DOC.FindControl("txtproductname2");
            TextBox txtmrp = (TextBox)G_DOC.FindControl("txtmrp");
            TextBox txtoffer = (TextBox)G_DOC.FindControl("txtoffer");
            // TextBox txtdiscount = (TextBox)G_DOC.FindControl("txtdiscount");
            TextBox txtME = (TextBox)G_DOC.FindControl("txtME");
            TextBox txtqty = (TextBox)G_DOC.FindControl("txtqty");
            Label lblVendorname = (Label)G_DOC.FindControl("lblVendorname");
            Label lblWareName = (Label)G_DOC.FindControl("lblWareName");
            Label lblBranchName = (Label)G_DOC.FindControl("lblBranchName");
            Label slno = (Label)G_DOC.FindControl("slno");

            //txtskuno.Enabled = false;
            //txtproductname.Enabled = false;
            //txtmrp.Enabled = false;
            //txtoffer.Enabled = false;
            //txtdiscount.Enabled = false;
            //txtME.Enabled = false;
            //txtqty.Enabled = false;


        }
    }
    protected void txtPONo_TextChanged(object sender, EventArgs e)
    {
        //PONumber
    }
    protected void txtvendor_TextChanged(object sender, EventArgs e)
    {
        // Vendor
        if (ddvendor.SelectedIndex > 0)
        {
            DataTable dtV = objDUT.GetDataTable("select VID,Vname from vendor_master where VID='" + ddvendor.SelectedValue + "'");
            if (dtV.Rows.Count > 0)
            {
                ViewState["VID"] = dtV.Rows[0]["VID"].ToString();

                ViewState["Vname"] = dtV.Rows[0]["Vname"].ToString();
            }
        }
    }
    protected void txtwarehouse_TextChanged(object sender, EventArgs e)
    {
        if (ddlwarehouse.SelectedIndex > 0)
        {

        }
    }
    protected void txtbranch_TextChanged(object sender, EventArgs e)
    {

    }
    protected void GRDDocument_RowDataBound(object sender, GridViewRowEventArgs e)
    {

    }

    protected void GrdDoc_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            DataTable temp = (DataTable)Session["Data"];
            string pid = e.CommandArgument.ToString();
            //foreach (GridViewRow G_DOC in GrdDoc.Rows)
            //{
            //    Label slno = (Label)G_DOC.FindControl("slno");
            //    if (slno.Text == pid)
            //    {
            //        GrdDoc.Rows[G_DOC].d
            //    }

            //} GrdDoc.Rows[i]["SNo"].ToString()


            for (int i = 0; i < temp.Rows.Count; i++)
            {
                temp.Rows[i].BeginEdit();
                if (pid == temp.Rows[i]["SNo"].ToString())
                {
                    temp.Rows[i].Delete();
                }
                temp.AcceptChanges();

            }
            //tempTableDoc = (DataTable)Session["Data"];
            GrdDoc.DataSource = temp;
            GrdDoc.DataBind();
            if (temp.Rows.Count > 0)
            {
                // GrdDoc.Visible = true;
                tempTableDoc = temp;
                GrdDoc.DataSource = temp;
                Session["Data"] = temp;
                GrdDoc.DataBind();

                // Enablefalse();
            }

            //Checkoutshowtable();
            //lblAddtolist.Text = "";
            showtable();
        }
        // FillTempGrid();
    }
    protected void GrdDoc_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        //GrdDoc.DeleteRow(e.RowIndex);
        //GrdDoc.DataBind();
    }
    protected void txtskuno_TextChanged(object sender, EventArgs e)
    {
        tempTableDoc = (DataTable)Session["Data"];
        TextBox txtskunoG = (TextBox)sender as TextBox;
        if (txtskunoG.Text != "")
        {
            GridViewRow gridRow = ((GridViewRow)((TextBox)sender).NamingContainer);
            int index = gridRow.RowIndex;

            // Checking Product is Already Added.
            for (int i = 0; i < GrdDoc.Rows.Count; i++)
            {
                TextBox txtskunoold = (TextBox)GrdDoc.Rows[i].FindControl("txtskuno");
                if (index != i)
                {
                    if (txtskunoold.Text == txtskunoG.Text)
                    {
                        txtskunoG.Focus();
                        txtskunoold.ForeColor = System.Drawing.Color.Green;
                        lblerror.Text = txtskunoG.Text + "is added already!";
                        return;
                    }
                }
            }

            TextBox txtVCOST = (TextBox)GrdDoc.Rows[index].FindControl("txtVCOST");
            TextBox txtmrp = (TextBox)GrdDoc.Rows[index].FindControl("txtmrp");
            TextBox txtproductname = (TextBox)GrdDoc.Rows[index].FindControl("txtproductname");

            TextBox txtskuno = (TextBox)GrdDoc.Rows[index].FindControl("txtskuno");

            TextBox txtoffer = (TextBox)GrdDoc.Rows[index].FindControl("txtoffer");
            //TextBox txtdiscount = (TextBox)GrdDoc.Rows[index].FindControl("txtdiscount");
            TextBox txtME = (TextBox)GrdDoc.Rows[index].FindControl("txtME");
            TextBox txtQty = (TextBox)GrdDoc.Rows[index].FindControl("txtQty");
            DataTable dtVproduct = objDUT.GetDataTable("select p.pname,p.expenserate,p.BV, p.pid,p.pcode,offprice=p.DP,p.barcode,p.companyDiscount,p.directdiscount,p.MRP,'QTY'=0 from product_master p where p.pcode='" + txtskunoG.Text.Trim() + "' or p.barcode='" + txtskunoG.Text.Trim() + "'");
            if (dtVproduct.Rows.Count > 0)
            {
                int i = Convert.ToInt32(objDUT.GetScalar("select count(*) from vendor_product_master where pid=" + dtVproduct.Rows[0]["pid"] + " and vid=" + ddvendor.SelectedValue + "").ToString());
                if (i > 0)
                {
                    txtVCOST.Text = objDUT.GetScalar("select vendorcost from vendor_product_master where pid=" + dtVproduct.Rows[0]["pid"] + " and vid=" + ddvendor.SelectedValue + "").ToString();
                }
                else
                {
                    txtVCOST.Text = "0.0";
                }


                // txtmrp.Text = string.Format("{0:f}", dtVproduct.Rows[0]["MRP"]);
                //
                txtoffer.Text = string.Format("{0:f}", dtVproduct.Rows[0]["offprice"]);
                txtQty.Text = "0";
                txtproductname.Text = dtVproduct.Rows[0]["pname"].ToString();
                txtskuno.Text = dtVproduct.Rows[0]["pcode"].ToString();

                txtME.Text = string.Format("{0:f}", dtVproduct.Rows[0]["BV"]);
                //ViewState["tempTableDocS"] = dtVproduct;

                //  Exclusive Price
                decimal TaxExclFp = 0, taxrate1 = 0;

                int TransferStateId = 0;
                int TransToStateID = 0;
                int pid = 0, ptcid = 0;

                TransToStateID = Convert.ToInt32(objDUT.GetScalar("select sid from branch_master where brid=" + ddlwarehouse.SelectedValue + "").ToString());
                TransferStateId = Convert.ToInt32(objDUT.GetScalar("select sid from branch_master where brid=" + ddlMSP.SelectedValue + "").ToString());
                if (TransToStateID == TransferStateId)
                {
                    pid = Convert.ToInt32(objDUT.GetScalar("select pid from product_master where pcode='" + txtskuno.Text.Trim() + "'").ToString());
                    ptcid = Convert.ToInt32(objDUT.GetScalar("select ptcid from product_master where pcode='" + txtskuno.Text.Trim() + "'").ToString());
                    string[] strrate = new string[2];
                    int count = 0;
                    count = Convert.ToInt32(objDUT.GetScalar("select count(*) from taxrate where stateid in (" + TransToStateID + ",0) and ptcid=" + ptcid + "  and isActive=1 ").ToString());
                    if (count > 0)
                    {
                        string TaxamountNrate = objDUT.GetScalar("select dbo.UDF_getTaxAmountNRate(" + pid + "," + TransToStateID + "," + txtoffer.Text + ")").ToString();
                        if (TaxamountNrate != "0.00,0.00")
                        {
                            strrate = TaxamountNrate.Split(',');
                            taxrate1 = Convert.ToDecimal(strrate[1].ToString());
                            txtmrp.Text = string.Format("{0:f}", Convert.ToDecimal(txtoffer.Text) - Convert.ToDecimal(strrate[0]));

                        }
                        else
                        {
                            taxrate1 = 0;
                        }

                    }
                    else
                    {
                        txtmrp.Text = string.Format("{0:f}", Convert.ToDecimal(txtoffer.Text));

                    }

                }
                else
                {
                    string[] strrate = new string[2];
                    string TaxamountNrate = objDUT.GetScalar("select dbo.UDF_getTaxAmountNRate(" + pid + "," + TransToStateID + "," + txtoffer.Text + ")").ToString();
                    if (TaxamountNrate != "0.00,0.00")
                    {
                        strrate = TaxamountNrate.Split(',');
                        taxrate1 = Convert.ToDecimal(strrate[1].ToString());
                        txtmrp.Text = string.Format("{0:f}", Convert.ToDecimal(txtoffer.Text) - Convert.ToDecimal(strrate[0]));
                    }
                    if (taxrate1 == 0)
                    {
                        txtmrp.Text = string.Format("{0:f}", Convert.ToDecimal(txtoffer.Text));
                    }
                    else
                    {
                        taxrate1 = 2;
                        taxrate1 = Convert.ToDecimal((Convert.ToDecimal(txtoffer.Text) * taxrate1) / 100);
                        txtmrp.Text = string.Format("{0:f}", taxrate1);


                    }
                }



                txtQty.Focus();
                tempTableDoc.AcceptChanges();
                //Enablefalse();
                Session["Data"] = tempTableDoc;

            }
        }
    }
    protected void txtproductname_TextChanged(object sender, EventArgs e)
    {


        tempTableDoc = (DataTable)Session["Data"];
        TextBox txtproductnameG = (TextBox)sender as TextBox;
        if (txtproductnameG.Text != "")
        {
            GridViewRow gridRow = ((GridViewRow)((TextBox)sender).NamingContainer);
            int index = gridRow.RowIndex;

            // Checking Product is Already Added.
            for (int i = 0; i < GrdDoc.Rows.Count; i++)
            {
                TextBox txtproductnameOLD = (TextBox)GrdDoc.Rows[i].FindControl("txtproductname");
                if (index != i)
                {
                    if (txtproductnameOLD.Text == txtproductnameG.Text)
                    {
                        txtproductnameOLD.ForeColor = System.Drawing.Color.Green;
                        txtproductnameG.Focus();
                        lblerror.Text = txtproductnameG.Text + "is added already!";
                        return;
                    }
                }
            }
            TextBox txtVCOST = (TextBox)GrdDoc.Rows[index].FindControl("txtVCOST");
            TextBox txtmrp = (TextBox)GrdDoc.Rows[index].FindControl("txtmrp");
            TextBox txtproductname = (TextBox)GrdDoc.Rows[index].FindControl("txtproductname");

            TextBox txtskuno = (TextBox)GrdDoc.Rows[index].FindControl("txtskuno");

            TextBox txtoffer = (TextBox)GrdDoc.Rows[index].FindControl("txtoffer");
            //TextBox txtdiscount = (TextBox)GrdDoc.Rows[index].FindControl("txtdiscount");
            TextBox txtME = (TextBox)GrdDoc.Rows[index].FindControl("txtME");
            TextBox txtQty = (TextBox)GrdDoc.Rows[index].FindControl("txtQty");


            DataTable dtVproduct = objDUT.GetDataTable("select p.pname,p.expenserate,p.BV, p.pid,p.pcode,offprice=p.DP,p.barcode,p.companyDiscount,p.directdiscount,p.MRP,'QTY'=0 from product_master p where replace(p.pname,'''','@')='" + txtproductnameG.Text.Trim().Replace("'", "@") + "'");
            if (dtVproduct.Rows.Count > 0)
            {


                int i = Convert.ToInt32(objDUT.GetScalar("select count(*) from vendor_product_master where pid=" + dtVproduct.Rows[0]["pid"] + " and vid=" + ddvendor.SelectedValue + "").ToString());
                if (i > 0)
                {
                    txtVCOST.Text = objDUT.GetScalar("select vendorcost from vendor_product_master where pid=" + dtVproduct.Rows[0]["pid"] + " and vid=" + ddvendor.SelectedValue + "").ToString();
                }
                else
                {
                    txtVCOST.Text = "0.0";
                }


                //txtmrp.Text = string.Format("{0:f}", dtVproduct.Rows[0]["MRP"]);
                //
                txtoffer.Text = string.Format("{0:f}", dtVproduct.Rows[0]["offprice"]);
                txtQty.Text = "0";
                txtproductname.Text = dtVproduct.Rows[0]["pname"].ToString();
                txtskuno.Text = dtVproduct.Rows[0]["pcode"].ToString();

                txtME.Text = string.Format("{0:f}", dtVproduct.Rows[0]["BV"]);
                //ViewState["tempTableDocS"] = dtVproduct;

                //  Exclusive Price
                decimal TaxExclFp = 0, taxrate1 = 0;

                int TransferStateId = 0;
                int TransToStateID = 0;
                int pid = 0, ptcid = 0;

                TransToStateID = Convert.ToInt32(objDUT.GetScalar("select sid from branch_master where brid=" + ddlwarehouse.SelectedValue + "").ToString());
                TransferStateId = Convert.ToInt32(objDUT.GetScalar("select sid from branch_master where brid=" + ddlMSP.SelectedValue + "").ToString());
                if (TransToStateID == TransferStateId)
                {
                    pid = Convert.ToInt32(objDUT.GetScalar("select pid from product_master where pcode='" + txtskuno.Text.Trim() + "'").ToString());
                    ptcid = Convert.ToInt32(objDUT.GetScalar("select ptcid from product_master where pcode='" + txtskuno.Text.Trim() + "'").ToString());
                    string[] strrate = new string[2];
                    int count = 0;
                    count = Convert.ToInt32(objDUT.GetScalar("select count(*) from taxrate where stateid in (" + TransToStateID + ",0) and ptcid=" + ptcid + "  and isActive=1 ").ToString());
                    if (count > 0)
                    {
                        string TaxamountNrate = objDUT.GetScalar("select dbo.UDF_getTaxAmountNRate(" + pid + "," + TransToStateID + "," + txtoffer.Text + ")").ToString();
                        if (TaxamountNrate != "0.00,0.00")
                        {
                            strrate = TaxamountNrate.Split(',');
                            taxrate1 = Convert.ToDecimal(strrate[1].ToString());
                            txtmrp.Text = string.Format("{0:f}", Convert.ToDecimal(txtoffer.Text) - Convert.ToDecimal(strrate[0]));

                        }
                        else
                        {
                            taxrate1 = 0;
                        }

                    }
                    else
                    {
                        txtmrp.Text = string.Format("{0:f}", Convert.ToDecimal(txtoffer.Text));

                    }

                }
                else
                {
                    string[] strrate = new string[2];
                    string TaxamountNrate = objDUT.GetScalar("select dbo.UDF_getTaxAmountNRate(" + pid + "," + TransToStateID + "," + txtoffer.Text + ")").ToString();
                    if (TaxamountNrate != "0.00,0.00")
                    {
                        strrate = TaxamountNrate.Split(',');
                        taxrate1 = Convert.ToDecimal(strrate[1].ToString());
                        txtmrp.Text = string.Format("{0:f}", Convert.ToDecimal(txtoffer.Text) - Convert.ToDecimal(strrate[0]));
                    }
                    if (taxrate1 == 0)
                    {
                        txtmrp.Text = string.Format("{0:f}", Convert.ToDecimal(txtoffer.Text));
                    }
                    else
                    {
                        taxrate1 = 2;
                        taxrate1 = Convert.ToDecimal((Convert.ToDecimal(txtoffer.Text) * taxrate1) / 100);
                        txtmrp.Text = string.Format("{0:f}", taxrate1);


                    }
                }





                // txtdiscount.Text = string.Format("{0:f}", dtVproduct.Rows[0]["directdiscount"]);

                txtQty.Focus();
                tempTableDoc.AcceptChanges();
                //Enablefalse();
                Session["Data"] = tempTableDoc;

            }

            else
            {
                txtmrp.Focus();
            }
        }

        showtable();
    }
    protected void txtqty_TextChanged(object sender, EventArgs e)
    {
        GridViewRow gridRow = ((GridViewRow)((TextBox)sender).NamingContainer);
        int index = gridRow.RowIndex;
        TextBox txtmrp = (TextBox)GrdDoc.Rows[index].FindControl("txtmrp");
        TextBox txtoffer = (TextBox)GrdDoc.Rows[index].FindControl("txtoffer");
        if (txtmrp.Text == "" || Convert.ToDouble(txtmrp.Text) <= 0)
        {
            txtmrp.Text = txtoffer.Text;
        }
        TextBox txtqtyG = (TextBox)sender as TextBox;
        if (txtqtyG.Text != "")
        {
            if (Convert.ToInt32(txtqtyG.Text.Trim()) > 0)
            {
                ViewState["Added"] = "Added";
                // txtqtyG.Enabled = false;
                Enablefalse();
            }
            else
            {
                lblerror.Text = "Enter valid quantity!";
                txtqtyG.Focus();
            }
        }
        else
        {
            lblerror.Text = "Enter quantity!";
            txtqtyG.Focus();
        }
        showtable();

    }
    protected void GrdDoc_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        //GridViewRow row = GrdDoc.Rows[e.RowIndex];
        //Label1.Text = ((TextBox)(GrdDoc.Rows[GrdDoc.EditIndex]).Cells[2].Controls[0]).Text;

        //GrdDoc.EditIndex = -1;
        //FillTempGrid2();
    }

    protected void txtdiscount_TextChanged(object sender, EventArgs e)
    {
        showtable();
    }
    protected void imageplus_Click(object sender, ImageClickEventArgs e)
    {
        if (txtpriceadjust.Text != "")
        {
            //showtable();
            adamountp = Convert.ToDecimal(txtpriceadjust.Text);
            adamountm = 0;
            lbladjust.Text = "(+)" + string.Format("{0:f}", adamountp);
            ViewState["adjustTp"] = "P";
            showtable();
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
            showtable();
            //--
        }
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
        showtable();
    }
    # region Start
    // Tap Indexing inside Gridview


    private int _TabIndexOfManuFture = 0;

    public int TabIndexOfManuFture
    {
        get
        {
            _TabIndexOfManuFture++;
            return _TabIndexOfManuFture;
        }
    }

    private int _TabIndexOfExpDate = 0;

    public int TabIndexOfExpDate
    {
        get
        {
            _TabIndexOfExpDate++;
            return _TabIndexOfExpDate;
        }
    }

    private int _tabIndex = 0;

    public int TabIndexOfSKUno
    {
        get
        {
            _tabIndex++;
            return _tabIndex;
        }
    }

    private int _tabIndexOfPname = 0;

    public int TabIndexOfpname
    {
        get
        {
            _tabIndexOfPname++;
            return _tabIndexOfPname;
        }
    }

    private int _tabIndexOfMRP = 0;

    public int TabIndexOfMRP
    {
        get
        {
            _tabIndexOfMRP++;
            return _tabIndexOfMRP;
        }
    }
    private int _tabIndexOfoffer = 0;

    public int TabIndexOfoffer
    {
        get
        {
            _tabIndexOfoffer++;
            return _tabIndexOfoffer;
        }
    }

    private int _tabIndexOfdiscount = 0;

    public int TabIndexOfdiscount
    {
        get
        {
            _tabIndexOfdiscount++;
            return _tabIndexOfdiscount;
        }
    }

    private int _TabIndexOfBatchNO = 0;

    public int TabIndexOfBatchNO
    {
        get
        {
            _TabIndexOfBatchNO++;
            return _TabIndexOfBatchNO;
        }
    }

    private int _tabIndexOfME = 0;

    public int TabIndexOfME
    {
        get
        {
            _tabIndexOfME++;
            return _tabIndexOfME;
        }
    }

    private int _tabIndexOfdelete = 0;

    public int TabIndexOfdelete
    {
        get
        {
            _tabIndexOfdelete++;
            return _tabIndexOfdelete;
        }
    }
    private int _tabIndexOfqty = 0;
    public int TabIndexOfqty
    {
        get
        {
            _tabIndexOfqty++;
            return _tabIndexOfqty;
        }
    }
    private int _tabIndexOfVCOST = 0;
    public int TabIndexOfVCOST
    {
        get
        {
            _tabIndexOfVCOST++;
            return _tabIndexOfVCOST;
        }
    }
    // End Of Tap Indexing
    # endregion


    protected void showtable()
    {

        foreach (GridViewRow ri in GrdDoc.Rows)
        {
            TextBox txtqty = (TextBox)ri.FindControl("txtqty");
            TextBox txtdiscountG = (TextBox)ri.FindControl("txtdiscount");
            TextBox txtmrp = (TextBox)ri.FindControl("txtmrp");
            TextBox txtVCOST = (TextBox)ri.FindControl("txtVCOST");
            TextBox txtoffer = (TextBox)ri.FindControl("txtoffer");
            totalvendorcost = totalvendorcost + (Convert.ToDecimal(txtmrp.Text) * Convert.ToDecimal(txtqty.Text));

            totalDP = totalDP + (Convert.ToDecimal(txtoffer.Text) * Convert.ToDecimal(txtqty.Text));
            totalVC = totalVC + (Convert.ToDecimal(txtVCOST.Text) * Convert.ToDecimal(txtqty.Text));
            //totalhandling = totalhandling + (Convert.ToDecimal(lblHandCharge.Text) * Convert.ToDecimal(lblQTY.Text));
        }
        lbltotalhandlingFooter.Text = string.Format("{0:f}", totalhandling);
        //lblhandling.Text = string.Format("{0:f}", (totalvendorcost * Convert.ToDecimal(lbltotalhandlingFooter.Text) / 100));
        lblfootertotal.Text = string.Format("{0:f}", totalvendorcost);
        lblSubT.Text = lblfootertotal.Text;

        if (txtdiscount.Text != "")
        {
            int txamount = Convert.ToInt32(txtdiscount.Text);
            if (txamount > 99)
            {
                txtdiscount.Focus();
                lblDiscountmsg.Text = "Discount should be less than 100!";
            }
            else
            {

                lblDiscount.Text = string.Format("{0:f}", (Convert.ToDouble(lblSubT.Text) * txamount / 100));
                amountdiscount = Convert.ToDecimal(lblDiscount.Text);

            }
        }

        if (ddtax.SelectedIndex > 0)
        {
            lblTax.Text = string.Format("{0:f}", (Convert.ToDouble(lblSubT.Text) * (Convert.ToDouble(ddtax.SelectedValue)) / 100));
            amounttax = Convert.ToDecimal(lblTax.Text);
        }
        else
        {
            lblTax.Text = "0.0";
            amounttax = 0;
        }
        lblTax.Text = "0.0";
        amounttax = 0;
        //sumtotal

        // //Discount



        lblTotalvcost.Text = string.Format("{0:f}", totalVC);
        lbltotalDP.Text = string.Format("{0:f}", totalDP);
        lbltotalnet.Text = string.Format("{0:f}", (Convert.ToDecimal(lblSubT.Text) - amountdiscount + amounttax));

        gtotal = (Convert.ToDecimal(lbltotalDP.Text) + Convert.ToDecimal(txthandling.Text));

        gtotal = gtotal - adamountm + adamountp;
        lblGT.Text = gtotal.ToString();
    }
    private bool checkval()
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;

        if (ddvendor.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Supplier Cost !";
            ddvendor.Focus();
            return false;
        }
        if (ddlwarehouse.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Warehouse !";
            lblerror.Text = "Select Warehouse !";
            ddlwarehouse.Focus();
            return false;
        }

        if (ddtax.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Tax Head !";
            lblerror.Text = "Select Tax Head !";
            ddtax.Focus();
            return false;
        }

        foreach (GridViewRow ri in GrdDoc.Rows)
        {
            int PID = 0;
            // noofproduct = noofproduct + 1;
            TextBox txtskuno = (TextBox)ri.FindControl("txtskuno");
            TextBox txtproductname = (TextBox)ri.FindControl("txtproductname");
            TextBox txtmrp = (TextBox)ri.FindControl("txtmrp");
            TextBox txtoffer = (TextBox)ri.FindControl("txtoffer");
            //TextBox txtdiscount = (TextBox)ri.FindControl("txtdiscount");
            TextBox txtVCOST = (TextBox)ri.FindControl("txtVCOST");
            TextBox txtME = (TextBox)ri.FindControl("txtME");
            TextBox txtManuFTure = (TextBox)ri.FindControl("txtManuFTure");
            TextBox txtExpDate = (TextBox)ri.FindControl("txtExpDate");


            if (txtVCOST.Text == "" || Convert.ToDouble(txtVCOST.Text) <= 0)
            {
                txtVCOST.Focus();
                lblerror.Text = "Enter the Supplier cost!";
                return false;
            }
            else
            {
                if (Convert.ToDouble(txtoffer.Text) < Convert.ToDouble(txtVCOST.Text))
                {
                    txtVCOST.Focus();
                    lblerror.Text = "Supplier cost can not be greater than DP!";
                    return false;
                }
            }

            if (txtmrp.Text == "" || Convert.ToDouble(txtmrp.Text) <= 0)
            {
                txtmrp.Text = txtoffer.Text;
            }

            TextBox txtqty = (TextBox)ri.FindControl("txtqty");

            if (txtproductname.Text == "")
            {
                txtproductname.Focus();
                lblerror.Text = "Enter the product!";
                return false;
            }





            if (txtoffer.Text == "")
            {
                txtoffer.Focus();
                lblerror.Text = "Enter the valid Offerprice!";
                return false;
            }


            if (Convert.ToDouble(txtoffer.Text.Trim()) <= 0)
            {
                txtoffer.Focus();
                lblerror.Text = "Enter the valid Offerprice!";
                return false;
            }
            //else
            //{
            //    if (Convert.ToDouble(txtmrp.Text) < Convert.ToDouble(txtoffer.Text))
            //    {
            //        txtoffer.Focus();
            //        lblerror.Text = "DP can not be greater than MRP!";
            //        return false;
            //    }
            //}
            if (txtmrp.Text == "")
            {
                txtmrp.Focus();
                lblerror.Text = "Enter the valid TEWP!";
                return false;
            }
            if (Convert.ToDouble(txtmrp.Text.Trim()) <= 0)
            {
                txtmrp.Focus();
                lblerror.Text = "Enter the valid TEWP!";
                return false;
            }
            //if (Convert.ToDouble(txtmrp.Text.Trim()) < Convert.ToDouble(txtoffer.Text.Trim()))
            //{
            //    txtoffer.Focus();
            //    lblerror.Text = "Offer price can't be greater than MRP!";
            //    return false;
            //}
            if (txtManuFTure.Text == "")
            {
                txtManuFTure.Focus();
                lblerror.Text = "Enter manufacture date!";
            }

            if (txtExpDate.Text == "")
            {
                txtExpDate.Focus();
                lblerror.Text = "Enter expiry date!";
            }
            if (txtqty.Text == "")
            {
                txtqty.Focus();
                lblerror.Text = "Enter the valid quantity!";
                return false;
            }
            if (Convert.ToInt32(txtqty.Text.Trim()) <= 0)
            {
                txtqty.Focus();
                lblerror.Text = "Enter the valid quantity!";
                return false;
            }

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

        foreach (GridViewRow ri in GrdDoc.Rows)
        {
            int PID = 0;
            noofproduct = noofproduct + 1;
            TextBox txtskuno = (TextBox)ri.FindControl("txtskuno");
            TextBox txtproductname = (TextBox)ri.FindControl("txtproductname");
            TextBox txtmrp = (TextBox)ri.FindControl("txtmrp");
            TextBox txtVCOST = (TextBox)ri.FindControl("txtVCOST");
            TextBox txtoffer = (TextBox)ri.FindControl("txtoffer");
            TextBox txtbatchno = (TextBox)ri.FindControl("txtbatchno");
            TextBox txtME = (TextBox)ri.FindControl("txtME");
            TextBox txtManuFTure = (TextBox)ri.FindControl("txtManuFTure");
            TextBox txtExpDate = (TextBox)ri.FindControl("txtExpDate");

            TextBox txtqty = (TextBox)ri.FindControl("txtqty");
            if (txtskuno.Text != "")
            {
                if (Convert.ToInt32(objDUT.GetScalar("select count(*) from product_master where pcode='" + txtskuno.Text.Trim() + "' or Barcode='" + txtskuno.Text.Trim() + "'").ToString()) > 0)
                {
                    PID = Convert.ToInt32(objDUT.GetScalar("select PID from product_master where pcode='" + txtskuno.Text.Trim() + "' or Barcode='" + txtskuno.Text.Trim() + "'").ToString());
                }
                else
                { }
            }
            else
            {

            }
            XmlElement childNode = xmldoc.CreateElement("Order");

            childNode.SetAttribute("PID", PID.ToString());
            childNode.SetAttribute("ProductName", txtproductname.Text);
            childNode.SetAttribute("MRP", txtmrp.Text);
            childNode.SetAttribute("DP", txtoffer.Text);
            childNode.SetAttribute("BV", txtME.Text);
            childNode.SetAttribute("ME", txtME.Text);
            childNode.SetAttribute("MFDate", dateformat(txtManuFTure.Text).ToString());
            childNode.SetAttribute("EXPDate", dateformat(txtExpDate.Text).ToString());
            childNode.SetAttribute("QTY", txtqty.Text);

            childNode.SetAttribute("PCODE", txtskuno.Text);
            childNode.SetAttribute("VCOST", txtVCOST.Text);
            childNode.SetAttribute("BATCHNO", txtbatchno.Text);

            RootNode.AppendChild(childNode);
        }
        XMLD = xmldoc.OuterXml;
        return XMLD;

    }

    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Session.Remove("Data");
        Response.Redirect("quickPOandTO.aspx");
    }
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        //lblMsg.Text = "Temporary stop this process, you can use this process from Logistics Panel!";
        //lblerror.Text = "Temporary stop this process, you can use this process from Logistics Panel!";

        //return;

        if (!checkval())
            return;
        else
        {
            if (txtremark.Text == "")
            {
                lblMsg.Text = "Enter remark !";
                lblerror.Text = "Enter remark !";
                txtremark.Focus();
                return;
            }
            if (txtTerms.Text == "")
            {
                lblMsg.Text = "Enter Terms !";
                lblerror.Text = "Enter Terms !";
                txtTerms.Focus();
                return;
            }

            string xmldocument = xmlBuild();
            try
            {
                if (xmldocument != "")
                {
                    string spName = "Usp_directInventory_PO_TO";
                    SqlParameter[] parram = new SqlParameter[20];

                    parram[0] = new SqlParameter("@query", SqlDbType.VarChar, 50);
                    parram[0].Value = "INSERT";

                    parram[1] = new SqlParameter("@VID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(ddvendor.SelectedValue);

                    parram[2] = new SqlParameter("@Remarks", SqlDbType.VarChar, 500);
                    parram[2].Value = txtremark.Text;

                    parram[3] = new SqlParameter("@NoOfItems", SqlDbType.Int);
                    parram[3].Value = GrdDoc.Rows.Count;

                    parram[4] = new SqlParameter("@Terms", SqlDbType.VarChar, 500);
                    parram[4].Value = txtTerms.Text;

                    parram[5] = new SqlParameter("@cForm", SqlDbType.Int);
                    parram[5].Value = 0;

                    parram[6] = new SqlParameter("@WHID", SqlDbType.BigInt);
                    parram[6].Value = Convert.ToInt64(ddlwarehouse.SelectedValue);

                    parram[7] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    if (ddlbranch.SelectedIndex > 0)
                    {
                        parram[7].Value = Convert.ToInt64(ddlbranch.SelectedValue);
                    }
                    else
                    {
                        parram[7].Value = 0;
                    }
                    parram[8] = new SqlParameter("@PTCID", SqlDbType.Int);
                    if (ddtax.SelectedIndex > 0)
                    {
                        int ptcid = 1;
                        string sttax = "select isnull(pc.ptcid,1) from producttaxclass pc join TaxRate tax on tax.ptcid=pc.ptcid where tax.Rate=" + ddtax.SelectedValue + " and  tax.isactive=1 and pc.isactive=1 group by pc.ptcid,pc.class,tax.Rate order by pc.class";
                        ptcid = Convert.ToInt32(objDUT.GetScalar(sttax).ToString());

                        parram[8].Value = ptcid;
                    }
                    else
                    {
                        parram[8].Value = 0;
                    }

                    parram[9] = new SqlParameter("@DiscountTotal", SqlDbType.Money);
                    parram[9].Value = Convert.ToDouble(lblDiscount.Text);

                    parram[10] = new SqlParameter("@TotalGrand", SqlDbType.Money);
                    parram[10].Value = Convert.ToDouble(lblGT.Text);

                    parram[11] = new SqlParameter("@ProductXML", SqlDbType.VarChar, 800000);
                    parram[11].Value = xmldocument;

                    parram[12] = new SqlParameter("@ADID", SqlDbType.BigInt);
                    parram[12].Value = Convert.ToInt64(Session["LOGID"].ToString());



                    parram[13] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[13].Direction = ParameterDirection.Output;


                    parram[14] = new SqlParameter("@SubTotal", SqlDbType.Money);
                    parram[14].Value = Convert.ToDouble(lblSubT.Text);

                    parram[15] = new SqlParameter("@MSS", SqlDbType.BigInt);
                    if (ddlMSP.SelectedIndex > 0)
                    {
                        parram[15].Value = Convert.ToInt64(ddlMSP.SelectedValue);
                    }
                    else
                    {
                        parram[15].Value = 0;
                    }

                    parram[16] = new SqlParameter("@TaxRate", SqlDbType.Money);
                    parram[16].Value = Convert.ToDouble(ddtax.SelectedValue);

                    parram[17] = new SqlParameter("@TaxHead", SqlDbType.VarChar, 100);
                    if (ddtax.SelectedIndex > 0)
                    {
                        string Class = "";
                        string sttax = "select isnull(pc.Class,'VAT') from producttaxclass pc join TaxRate tax on tax.ptcid=pc.ptcid where tax.Rate=" + ddtax.SelectedValue + " and  tax.isactive=1 and pc.isactive=1 group by pc.ptcid,pc.class,tax.Rate order by pc.class";
                        Class = objDUT.GetScalar(sttax).ToString();

                        parram[17].Value = Class;
                    }
                    else
                    {
                        parram[17].Value = "VAT";
                    }


                    parram[18] = new SqlParameter("@handlingcharge", SqlDbType.Money);
                    parram[18].Value = Convert.ToDouble(txthandling.Text);


                    parram[19] = new SqlParameter("@DSPMSP", SqlDbType.BigInt);
                    if (ddlDSPMSP.SelectedIndex > 0)
                    {
                        parram[19].Value = Convert.ToInt64(ddlDSPMSP.SelectedValue);
                    }
                    else
                    {
                        parram[19].Value = 0;
                    }
                    int Result = objDUT.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        Session.Remove("Data");
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Record save successfully !!";

                    }
                    if (Result == -1)
                    {
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                        lblMsg.Text = "Please confirm after 3 mintues !!";
                    }
                    if (Result == -3)
                    {
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                        lblMsg.Text = "Insufficient balance in MSS account !!";
                    }
                    if (Result == -10)
                    {
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                        lblMsg.Text = "Insufficient balance in DSP account !!";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = ex.Message;
            }
        }
    }
     
    protected void ddlMSP_SelectedIndexChanged(object sender, EventArgs e)
    {
        ddlbranch.Items.Clear();
        if (ddlMSP.SelectedIndex > 0)
        {
            string branch = "select BRID,show= brname+ ' ('+brcode+')', brname,brcode from branch_master where bractive=1 and franchisee in (0,1) and parentiD=" + ddlMSP.SelectedValue + " order by brname";
            DataTable dtbr = objDUT.GetDataTable(branch);
            if (dtbr.Rows.Count > 0)
            {
                ddlbranch.DataSource = dtbr;
                ddlbranch.DataTextField = "show";
                ddlbranch.DataValueField = "BRID";
                ddlbranch.DataBind();

            }
            ddlbranch.Items.Insert(0, "- Select NSP/DSP -");
            dtbr.Dispose();
        }

        ddlDSPMSP.Items.Clear();
        if (ddlMSP.SelectedIndex > 0)
        {
            string branch = "select BRID,show= brname+ ' ('+brcode+')', brname,brcode from branch_master where bractive=1 and franchisee in (4) and parentiD=" + ddlMSP.SelectedValue + " order by brname";
            DataTable dtbr = objDUT.GetDataTable(branch);
            if (dtbr.Rows.Count > 0)
            {
                ddlDSPMSP.DataSource = dtbr;
                ddlDSPMSP.DataTextField = "show";
                ddlDSPMSP.DataValueField = "BRID";
                ddlDSPMSP.DataBind();

            }
            ddlDSPMSP.Items.Insert(0, "- Select MSP -");
            dtbr.Dispose();
        }

    }
    protected void txthandling_TextChanged(object sender, EventArgs e)
    {
        if (txthandling.Text != "")
        {
            showtable();
        }
    }
    protected void ddlbranch_SelectedIndexChanged(object sender, EventArgs e)
    {
        ddlDSPMSP.Items.Clear();
        if (ddlbranch.SelectedIndex > 0)
        {
            string branch = "select BRID,show= brname+ ' ('+brcode+')', brname,brcode from branch_master where bractive=1 and franchisee in (4) and parentiD=" + ddlbranch.SelectedValue + " order by brname";
            DataTable dtbr = objDUT.GetDataTable(branch);
            if (dtbr.Rows.Count > 0)
            {
                ddlDSPMSP.DataSource = dtbr;
                ddlDSPMSP.DataTextField = "show";
                ddlDSPMSP.DataValueField = "BRID";
                ddlDSPMSP.DataBind();

            }
            ddlDSPMSP.Items.Insert(0, "- Select MSP -");
            dtbr.Dispose();
        }
    }
}