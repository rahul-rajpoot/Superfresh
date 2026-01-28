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

public partial class Logistics_GenarateTOfromRO : System.Web.UI.Page
{
    TOPOManagement OBJTOPO = new TOPOManagement();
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
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["FRID"] != null)
        {

        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            ViewState["BRIDDelivery"] = "0";


            ddTware.Items.Insert(0, new ListItem("- Select -", "0"));

            ddbranch.Items.Insert(0, new ListItem("-- Select STP --", "0"));
            bindCompanydetails();
            txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
            //ddrop();
            if (Request.QueryString.Count > 0)
            {
                ViewState["ROID"] = Request.QueryString[0].ToString();
                DataTable PODT = objdut.GetDataTable("select podate,cform,fform,ponumber,transferfrom,transferTo,Postatus from purchase_order where POID=" + ViewState["ROID"].ToString() + "");
                if (PODT.Rows.Count > 0)
                {
                    if (Convert.ToBoolean(PODT.Rows[0]["cform"].ToString()) == true)
                    {
                        cform.Checked = true;
                        cform.Enabled = false;
                        FForm.Enabled = false;
                    }
                    else
                    {
                        cform.Checked = false;
                    }
                    if (Convert.ToInt32(PODT.Rows[0]["FForm"].ToString()) == 1)
                    {
                        FForm.Checked = true;
                        FForm.Enabled = false;
                        cform.Enabled = false;
                    }
                    else
                    {
                        FForm.Checked = false;
                        cform.Enabled = false;
                    }
                    bindwarehouse(Convert.ToInt32(PODT.Rows[0]["transferfrom"]));
                    bindBranch(Convert.ToInt32(PODT.Rows[0]["transferTO"]));
                    bindgrid(Convert.ToInt64(Request.QueryString[0].ToString()));
                    if (Convert.ToInt32(PODT.Rows[0]["POStatus"]) != 0)
                    {
                        ddlFromID.Enabled = false;
                        ddTware.Enabled = false;
                        ddbranch.Enabled = false;
                        txtrequiredby.Enabled = false;
                    }
                    int sourseSID = OBJTOPO.GetSID(Convert.ToInt64(ddTware.SelectedValue), "BRANCH");
                    int ToSID = OBJTOPO.GetSID(Convert.ToInt64(ddbranch.SelectedValue), "BRANCH");
                    if (sourseSID != ToSID)
                    {
                        lblstatetsnmessage.Text = " (Inter State)";
                    }
                    else
                    {
                        lblstatetsnmessage.Text = "";
                    }
                }
            }
        }
    }


    // Binding WareHouse **
    private void bindwarehouse(int warehouse)
    {
        //ddTware.Items.Clear();
        string wareHs = "";
        wareHs = "select brid ,brname1=brname+'( '+brcode+')' from branch_master where bractive=1 and brid=" + warehouse + " order by brname";
        //wareHs = "select brid ,brname1=brname+'( '+brcode+')' from branch_master where bractive=1 and brid=" + Session["FRID"] + " order by brname";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddTware.DataSource = dtware;
            ddTware.DataTextField = "brname1";
            ddTware.DataValueField = "brid";
            ddTware.DataBind();
        }
        ddTware.Items.Insert(0, new ListItem("- Select -", "0"));
        ddTware.SelectedValue = warehouse.ToString();
        dtware.Dispose();

        if (ddTware.SelectedIndex>0)
        {

            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.brname,w.franchisee,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,city c where w.distid=c.CTID and  w.brid=" + ddTware.SelectedValue + " and w.SID=s.SID");
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblwarenameT.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblwaremobileT.Text = dtwarehouseInfo.Rows[0]["mobileno"].ToString();
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["statename"].ToString() + "," + dtwarehouseInfo.Rows[0]["Cityname"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString() + "," + dtwarehouseInfo.Rows[0]["brAddress"].ToString();
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                ddlFromID.SelectedValue = dtwarehouseInfo.Rows[0]["Franchisee"].ToString();

                //int RecieveStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddbranch.SelectedValue + "").ToString());
                //int TransferStateId = Convert.ToInt32(objdut.GetScalar("select sid from branch_master where brid=" + ddTware.SelectedValue + "").ToString());                                
            }
        }
        else
        {
            lblwarenameT.Text = "N/A";
            lblwaremobileT.Text = "N/A";
            lblwareHaddressT.Text = "N/A";
            lblwareemailT.Text = "N/A";
        }
    }

    protected void bindBranch(int brid)
    {
        string query = "select brid,brname1=brname+'('+brcode+')' from branch_master where BrActive=1 and franchisee=4 and BrId=" + brid + "";
        DataTable dtPDP = objdut.GetDataTable(query);
        if (dtPDP.Rows.Count > 0)
        {
            ddbranch.DataSource = dtPDP;
            ddbranch.DataTextField = "brname1";
            ddbranch.DataValueField = "brid";
            ddbranch.DataBind();
            ddbranch.Items.Insert(0, "- Select STP -");
        }
        ddbranch.SelectedValue = brid.ToString();
        if (ddbranch.SelectedIndex > 0)
        {
            query = "select b.franchisee, brname1=b.brname+'( '+b.brcode+')' ,b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and isnull(franchisee,0)<>2 and b.brid=" + ddbranch.SelectedValue + "";
            dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                //ddbranch.SelectedValue = ViewState["brid"].ToString();
                lblbaranchc.Text = dt.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dt.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dt.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dt.Rows[0]["Address"].ToString();
            }
        }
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
        Response.Redirect("RequestOrderPDP.aspx");
    }

    // Bind 1st Gridview how much product are there in perticular warehouse

    // Perform Approval for saving details
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {

        if (ddTware.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Consignor Id !";
            return;
        }
        if (ddbranch.SelectedIndex == 0)
        {
            lblMsg.Text = "Select Consignee Id !";
            return;
        }
        
        if (StateGrid.Items.Count <= 0)
        {
            lblMsg.Text = "Enter atleast one product!";
            return;
        }
        else
        {

        }
        lblbalance.Text = objdut.GetScalar("select dbo.UDF_getCreditStatus(" + ddbranch.SelectedValue + ")").ToString();
        if (Convert.ToDecimal(lblGT.Text) > Convert.ToDecimal(lblbalance.Text))
        {
            lblMsg.Text = "Available credit value is Rs. " + lblbalance.Text + ",you can't exceed this value.!";
            return;
        }
        
        savedetails();

    }
    protected void tbcreate_Click(object sender, ImageClickEventArgs e)
    {

        Table1.Visible = true;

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
                    string spName = "usp_generateTOFinvoice";
                    SqlParameter[] parram = new SqlParameter[13];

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
                    parram[6].Value = Convert.ToInt64(Session["FRID"].ToString());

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
                    parram[9] = new SqlParameter("@ROID", SqlDbType.BigInt);
                    parram[9].Value = Convert.ToInt64(ViewState["ROID"].ToString());
                    parram[10] = new SqlParameter("@Terms", SqlDbType.NVarChar, 8000);
                    parram[10].Value = "";
                    parram[11] = new SqlParameter("@Remarks", SqlDbType.NVarChar, 8000);
                    parram[11].Value = "";

                    parram[12] = new SqlParameter("@FForm", SqlDbType.Int);
                    if (FForm.Checked == true)
                    {
                        parram[12].Value = 1;
                    }
                    else
                    {
                        parram[12].Value = 0;
                    }
                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Successfully Generated !!";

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
        lblMsg.ForeColor = System.Drawing.Color.Red;
        foreach (RepeaterItem re in StateGrid.Items)
        {
            Label lblQTY = (Label)re.FindControl("lblquantity");
            Label lblpid = (Label)re.FindControl("lblpid");
            Label lblproductname = (Label)re.FindControl("lblproductname");
            Label lblunitid = (Label)re.FindControl("lblunitid");
            int qty = Convert.ToInt32(lblQTY.Text);
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(lblpid.Text), "QuantityInStock");
            if (avaible > 0)
            {

            }
        }
        lblMsg.ForeColor = System.Drawing.Color.Green;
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
            TextBox txtQTY = (TextBox)ri.FindControl("txtQTY");
            CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
            if (checkrow.Checked == true)
            {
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
                    Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
                    Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
                    productstatus = 1;
                    XmlElement childNode = xmldoc.CreateElement("Branch");
                    childNode.SetAttribute("PID", lblpid.Text.Trim());
                    childNode.SetAttribute("ProductName", lblproductname.Text);
                    //childNode.SetAttribute("UID", lblunitid.Text);
                    childNode.SetAttribute("UnitPrice", lblfp.Text);
                    childNode.SetAttribute("TaxHead", lbltaxhead.Text);
                    childNode.SetAttribute("TaxRate", lbltaxrate.Text);
                  
                    childNode.SetAttribute("Qty", txtQTY.Text);
                    childNode.SetAttribute("pstatus", productstatus.ToString());
                    RootNode.AppendChild(childNode);
                }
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

    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

        if (e.CommandName == "Delete")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            Label lbpid = (Label)StateGrid.Items[i].FindControl("lblpid");
            int jdelete = objdut.ExecuteSql("delete purchase_order_details where pid=" + lbpid.Text + " and poid=" + ViewState["ROID"].ToString() + "");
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
        
    }
    protected void showDetails()
    {

        totalhandling = 0;
      
        decimal taxrate = 0;
        decimal totalmrp = 0;

        
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtQTY = (TextBox)ri.FindControl("txtQTY");
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfb = (Label)ri.FindControl("lblfp");
            Label lbldp = (Label)ri.FindControl("lbldp");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lbltaxrate = (Label)ri.FindControl("lbltaxrate");
            Label lbltaxhead = (Label)ri.FindControl("lbltaxhead");
            Label showTaxType = (Label)ri.FindControl("showTaxType");
            Label lblTaxAmount = (Label)ri.FindControl("lblTaxAmount");

            taxrate = taxrate + (Convert.ToDecimal(txtQTY.Text) * (Convert.ToDecimal(lblTaxAmount.Text)));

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
    private void bindgrid(Int64 poid)
    {
        dt2.Rows.Clear();
        dt.Rows.Clear();
        //dt = objdut.GetDataTable("select  ROW_NUMBER() OVER(ORDER BY POD.PODID ) AS 'SNO',MarginAmount=(p.dp-p.DMARGIN),p.ptcid, p.commodity_id,Dmargin=p.dcommission*" + ViewState["BRIDDelivery"] + "/100,(p.MRP-p.dp) as OfferPrice,DP=p.dp ,FP=p.dp-(p.dcommission*" + ViewState["BRIDDelivery"] + "/100),POD.QTY,POD.PID,p.Pname,P.MRP,UID=1,UnitType=case when POD.QTY>1 then 'Pieces' else 'Piece' end,totalMRP=POD.QTY*p.dp-(p.dcommission*" + ViewState["BRIDDelivery"] + "/100)  from product_master p, purchase_order_details POD where POD.PID=P.pid and POD.POID=" + poid + "");
        DataTable dt4 = objdut.GetDataTable("select ROW_NUMBER() OVER(ORDER BY POD.PODID ) AS 'SNO',MarginAmount=(p.dp-p.DMARGIN),p.ptcid,Dmargin=p.dcommission, TaxAmount=POD.UnitPrice*POD.taxRate/100,p.commodity_id,TaxRate=pod.taxrate,TaxHead=pod.taxname,taxAmount=pod.UnitPrice*pod.taxrate/100,(p.MRP-p.dp) as OfferPrice,DP=p.dp,FP=pod.unitprice,POD.QTY,POD.PID,p.Pname,P.MRP,UID=1,UnitType=case when POD.QTY>1 then 'Pieces' else 'Piece' end,totalMRP=pod.unitprice*POD.QTY from product_master p, purchase_order_details POD where POD.PID=P.pid and POD.POID=" + poid + "");
        if (dt4.Rows.Count > 0)
        {
            for (int I = 0; I < dt4.Rows.Count; I++)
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
                    dt.Columns.Add("Showtax", typeof(string)); ;
                    dt.Columns.Add("TaxHead", typeof(string));
                    dt.Columns.Add("TaxRate", typeof(decimal));
                    dt.Columns.Add("taxAmount", typeof(decimal));
                    dt.Columns.Add("totalMRP", typeof(decimal));
                    dt.Columns.Add("DMARGIN", typeof(decimal));
                    dt.Columns.Add("Qty", typeof(Int32));
                    dt.Columns.Add("pid", typeof(Int64));
                    dt.Columns.Add("PTCID", typeof(Int32));
                    dt.Columns.Add("commodity_id", typeof(Int32));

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
                        if (Convert.ToInt32(dt4.Rows[I]["PID"].ToString()) == Convert.ToInt32(dt2.Rows[i]["pid"].ToString()))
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
                        BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddbranch.SelectedValue), cFormV, fformV, "TO", Convert.ToInt32(dt4.Rows[I]["PID"].ToString()), Convert.ToDecimal(dt4.Rows[I]["DP"].ToString()), Convert.ToInt32(dt4.Rows[I]["qty"].ToString()));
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
                            newrow["TaxRate"] = list.TaxRate;
                            newrow["TaxHead"] = list.TaxHead;
                            newrow["taxAmount"] = list.TaxAmount;
                            newrow["totalMRP"] = list.TotalNetAmount;
                            newrow["DMARGIN"] = list.Dmargin;
                            newrow["Qty"] = dt4.Rows[I]["Qty"].ToString();
                            newrow["pid"] = list.PID;
                            newrow["PTCID"] = list.PTCID;
                            newrow["commodity_id"] = list.Commodity_ID;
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
                        lblMsg.Text = "Already Added !";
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
                    BillingValues = OBJTOPO.GetBillDetails(Convert.ToInt64(ddTware.SelectedValue), Convert.ToInt64(ddbranch.SelectedValue), cFormV, fformV, "TO", Convert.ToInt32(dt4.Rows[I]["PID"].ToString()), Convert.ToDecimal(dt4.Rows[I]["DP"].ToString()), Convert.ToInt32(dt4.Rows[I]["qty"].ToString()));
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
                        newrow["totalMRP"] = list.TotalNetAmount;
                        newrow["DMARGIN"] = list.Dmargin;
                        newrow["Qty"] = dt4.Rows[I]["Qty"].ToString();
                        newrow["pid"] = list.PID;
                        newrow["PTCID"] = list.PTCID;
                        newrow["commodity_id"] = list.Commodity_ID;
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
            TABFOOTER.Visible = true;
            tblStateGrid.Visible = true;
            // StateGrid.DataSource = dt;
            //StateGrid.DataBind();
            showDetails();
            dt.Dispose();

        }
    }
   
    protected void ddlFromID_SelectedIndexChanged(object sender, EventArgs e)
    {
        lblwarenameT.Text = "N/A";
        lblwaremobileT.Text = "N/A";
        lblwareemailT.Text = "N/A";
        lblwareHaddressT.Text = "N/A";


        if (ddlFromID.SelectedIndex > 0)
        {
            //bindwarehouse(ddlFromID.SelectedValue.ToString());
        }

    }

    protected void StateGrid_ItemDataBound1(object sender, RepeaterItemEventArgs e)
    {
        int count = 0;
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            ImageButton DE1 = (ImageButton)e.Item.FindControl("DE1");
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label lblfp = (Label)e.Item.FindControl("lblfp");
            TextBox txtQTY = (TextBox)e.Item.FindControl("txtQTY");
            Label lblrowMRP = (Label)e.Item.FindControl("lblrowMRP");
            Label lblquantity = (Label)e.Item.FindControl("lblquantity");
            Label lbldis = (Label)e.Item.FindControl("lbldis");
            Label lblTaxAmount=(Label)e.Item.FindControl("lblTaxAmount");
            Label lbltaxhead = (Label)e.Item.FindControl("lbltaxhead");
            Label lbltaxrate = (Label)e.Item.FindControl("lbltaxrate");
            Label showTaxType = (Label)e.Item.FindControl("showTaxType");
            CheckBox checkrow = (CheckBox)e.Item.FindControl("checkrow");
            int iscombo = Convert.ToInt16(objdut.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + lblpid.Text + ""));
            if (iscombo == 1)
            {
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                string uu = "";
                ComboTax = 0; 
                ComboFPSum = 0;
                ComboTotalFPSum = 0;
                ComboTotalMargin = 0;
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
                showTaxType.Text = "N/A";
                GridView GridView1 = (GridView)e.Item.FindControl("GridView1");
                dt = objdut.GetDataTable(uu);
                GridView1.DataSource = dt;
                GridView1.DataBind();

                lblfp.Text = string.Format("{0:f}", ComboFPSum);
                lblTaxAmount.Text = string.Format("{0:f}", ComboTax);
                lblrowMRP.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(txtQTY.Text));
            }
            else
            {
                showTaxType.Text =lbltaxhead.Text+" "+ lbltaxrate.Text+" %";
            }

            int DisQTY = 0;
            int ROQTY = 0;
            if (Convert.ToInt32(objdut.GetScalar("select count(*) from Purchase_Order where ReqID=" + ViewState["ROID"].ToString() + " ").ToString()) > 0)
            {
                DisQTY = Convert.ToInt32(objdut.GetScalar("select isnull(sum(QTY),0) from Purchase_order_details where POid in (select poid from Purchase_Order where ReqID=" + ViewState["ROID"].ToString() + " ) and pid=" + lblpid.Text.Trim() + " ").ToString());
            }
            lbldis.Text = DisQTY.ToString();
            ROQTY = Convert.ToInt32(lblquantity.Text.Trim());
            txtQTY.Text = (ROQTY - DisQTY).ToString();
            if (DisQTY == ROQTY)
            {
                checkrow.Enabled = false;
                checkrow.Checked = false;
                txtQTY.Enabled = false;
                DE1.Enabled = false;
            }
            else
            {
                checkrow.Enabled = true;
                checkrow.Checked = true;
                txtQTY.Enabled = true;
                DE1.Enabled = true;
            }
            if (DisQTY > 0)
            {
                DE1.Enabled = false;
            }
            //if (DisQTY > 0)
            //{
            //    count = count + 1;
            //}

        }

        if (e.Item.ItemType == ListItemType.Header)
        {
            count = Convert.ToInt32(objdut.GetScalar("select isnull(sum(QTY),0) from Purchase_order_details where POid in (select poid from Purchase_Order where ReqID=" + ViewState["ROID"].ToString() + ")  ").ToString());
            CheckBox chkAll = (CheckBox)e.Item.FindControl("chkAll");
            if (count > 0)
            {
                chkAll.Enabled = false;
                chkAll.Checked = false;
                chkAll.Text = "All";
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
}