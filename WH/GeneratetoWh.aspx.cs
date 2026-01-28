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

public partial class HO_GeneratetoWh : System.Web.UI.Page
{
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
        if (Session["WH"] != null)
        {
        }
        else
        {
            Response.Redirect("~/BOL/Login.aspx");
        }
        if (!IsPostBack)
        {
            Session.Remove("Data");
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            bindBranch();
            // bindFromId();

            bindCompanydetails();
            txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
            //  string query = "select po.poid,b.Brname,po.postatus,storename=case when po.transferto=0 then 'N/A' else b1.brname end,podate=Convert(varchar,po.podate,103),po.qty,status=case when po.postatus=0 then 'New order' else o.sstatus end from purchase_order po , orderstatus_master o ,branch_master b,branch_master b1 where  po.postatus=o.id and  po.transferfrom=b1.brid and po.transferto=b.brid  and  isnull(po.transferfrom,0)>0 order by po.poid desc";         
            string query = "select distinct po.PONumber,po.poGenerateddate,po.poid,b.brname as 'BranchName',po.postatus,b1.brname as 'warehousename',podate=Convert(varchar,po.podate,103),po.Qty AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND po.transferfrom>0 and po.transferto in (select brid from branch_master where franchisee=2) order by poid desc";
            ViewState["query"] = query;
            FillGrid(query);
            binddll();
        }
        if (ddTware.SelectedIndex > 0 && ddbranch.SelectedIndex > 0)
        {
            int sourseSID = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + ddTware.SelectedValue + "").ToString());
            int ToSID = Convert.ToInt32(objdut.GetScalar("select SID from branch_master where brid=" + ddbranch.SelectedValue + "").ToString());
            if (sourseSID != ToSID)
            {
                lblstatetsnmessage.Visible = true;
                lblstatetsnmessage.Text = "(Inter State Transfer)";
            }
            else
            {
                lblstatetsnmessage.Visible = false;
            }
        }
    }
    protected void binddll()
    {
        ddTware.Items.Insert(0, new ListItem("- Select -", "-1"));
        // ddbranch.Items.Insert(0, "-- Select PDP --");
        ddcategory.Items.Insert(0, new ListItem("- Select -", "-1"));
        ddproduct.Items.Insert(0, new ListItem("- Select -", "-1"));
        ddlunittype.Items.Insert(0, "- Select Unit -");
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
           // imageexcel.Visible = false;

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

        if (ddlFromID.SelectedValue == "0")
        {
            string query = "";
            ddbranch.Items.Clear();
            if (ddTware.SelectedIndex > 0)
            {
                query = "select brid,brcode, brname=brname+'( '+brcode+' )' from branch_master where BrActive=1 and franchisee=2 and brid<>" + ddTware.SelectedValue + " order by brname";
            }
            else
            {
                query = "select brid,brcode, brname=brname+'( '+brcode+' )' from branch_master where BrActive=1 and franchisee=2 order by brname";
            }
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                ddbranch.DataSource = dt;
                ddbranch.DataTextField = "brname";
                ddbranch.DataValueField = "brid";
                ddbranch.DataBind();

            }
        }
        else
        {
            string query = "";
          //  ddbranch.Items.Clear();
            if (ddTware.SelectedIndex > 0)
            {
                query = "select brid,brcode,  brname=brname+'( '+brcode+' )' from branch_master where BrActive=1 and franchisee=2 and brid<>" + ddTware.SelectedValue + " order by brname";
            }
            else
            {
                query = "select brid,brcode, brname=brname+'( '+brcode+' )' from branch_master where BrActive=1 and franchisee=2 order by brname";
            }
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                ddbranch.DataSource = dt;
                ddbranch.DataTextField = "brname";
                ddbranch.DataValueField = "brid";
                ddbranch.DataBind();

            }
        }
        ddbranch.Items.Insert(0, "-- Warehouse --");
    }
    // Binding WareHouse **
    private void bindwarehouse(string Fromname)
    {
        string wareHs = "";
        wareHs = "select brid, brname=brname+'( '+brcode+' )' from branch_master where bractive=1 and franchisee=" + Fromname + "   and isnull(offlinemode,0)=0 order by brname";
        DataTable dtware = objdut.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddTware.DataSource = dtware;
            ddTware.DataTextField = "brname";
            ddTware.DataValueField = "brid";
            ddTware.DataBind();
            if (Fromname == "2")
            {
                ddTware.Items.Insert(0, new ListItem("- Select -", "-1"));
            }
            else if (Fromname == "0")
            {
                ddTware.Items.Insert(0, new ListItem("- Select -", "-1"));
            }
        }

    }
    //Bind Product Category **
    private void bindcategory()
    {
        // DataTable dtwarePIdcat = objdut.GetDataTable("select distinct c.categoryid,c.categoryname from  category c,subcategory sc , BR_inventory_master w ,product_master p where p.pid=w.pid and p.CategoryId=c.categoryid and p.subcat=sc.scid  and  w.BRID=" + ddTware.SelectedValue + "");
        DataTable dtwarePIdcat = objdut.GetDataTable("select distinct c.categoryid,c.categoryname from  category c where c.Active=1");
        if (dtwarePIdcat.Rows.Count > 0)
        {
            ddcategory.DataSource = dtwarePIdcat;
            ddcategory.DataTextField = "categoryname";
            ddcategory.DataValueField = "categoryid";
            ddcategory.DataBind();
            ddcategory.Items.Insert(0, "--- Select Category --- ");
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
            lblcompanyaddress.Text = dtcom.Rows[0]["com_name"].ToString() + "<br/> " + dtcom.Rows[0]["com_address"].ToString() + "<br/>GSTIN: " + dtcom.Rows[0]["com_tinno"].ToString(); ;
            txtbillingaddress.Text = dtcom.Rows[0]["com_name"].ToString() + "<br/> " + dtcom.Rows[0]["com_address"].ToString() + "<br/>GSTIN: " + dtcom.Rows[0]["com_tinno"].ToString(); ;
        }
    }
    // Some Functionality on Category Change
    protected void ddcategory_SelectedIndexChanged(object sender, EventArgs e)
    {

        if (ddcategory.SelectedIndex > 0)
        {
            bindp(Convert.ToInt32(ddcategory.SelectedValue));
        }
    }

    //protected void bindsc(int catid)
    //{
    //    ddsubcategory.Items.Clear();
    //    DataTable dtwarePIdsub = objdut.GetDataTable("select distinct sc.scid,sc.scatname from  category c,subcategory sc , product_master p where  p.CategoryId=c.categoryid and p.subcat=sc.scid and c.categoryid =" + catid + "");
    //    if (dtwarePIdsub.Rows.Count > 0)
    //    {
    //        ddsubcategory.DataSource = dtwarePIdsub;
    //        ddsubcategory.DataTextField = "scatname";
    //        ddsubcategory.DataValueField = "scid";
    //        ddsubcategory.DataBind();
          
    //    }
    //    ddsubcategory.Items.Insert(0, "-- Select Subcategory --");
    //}
    //Some Functionality On Sub Category
   
    protected void bindp(int scate)
    {
        //DataTable dtwarePId = objdut.GetDataTable("select distinct p.pid,p.pname from  category c,subcategory sc , BR_inventory_master w ,product_master p where p.pid=w.pid and p.CategoryId=c.categoryid and p.subcat=sc.scid and sc.scid=" + scate + " and  w.BRID=" + ddTware.SelectedValue + "");
        DataTable dtwarePId = objdut.GetDataTable("select distinct p.pid, p.pname from  product_master p where  p.categoryid=" + scate + " ");
        if (dtwarePId.Rows.Count > 0)
        {
            ddproduct.DataSource = dtwarePId;
            ddproduct.DataTextField = "pname";
            ddproduct.DataValueField = "pid";
            ddproduct.DataBind();
            ddproduct.Items.Insert(0, "-- Select Product --");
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
        //lblMsg.Text = "Under Process !";
        //   return;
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

        if (StateGrid.Items.Count < 0)
        {
            lblMsg.Text = "Enter atleast one product !";
            return;
        }
        else
        {
            noofproduct = StateGrid.Items.Count;
        }
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            Label PID = (Label)ri.FindControl("lblpid");
            Label lblQTY = (Label)ri.FindControl("lblquantity");
            int qty = Convert.ToInt32(lblQTY.Text);
            // DataTable dtPcount = objdut.GetDataTable("select AvailableQTY=(isnull(QuantityInStock,0)-isnull(QuantityOnOrder,0)) from BR_Inventory_master where pid=" + PID.Text + " and brid=" + ddTware.SelectedValue + "");
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(PID.Text), "QuantityInStock");

            if (avaible > 0)
            {
                string Unit = "select u_Contains from unit_master where uid=" + ddlunittype.SelectedValue + "";
                int u_Contains = Convert.ToInt32(objdut.GetScalar(Unit));

                if (qty > avaible)
                {
                    lblMsg.Text = "Sorry ! only " + avaible.ToString() + " Quantity available in stock";
                    Label1.Text = "Sorry ! only " + avaible.ToString() + " Quantity available in stock";
                    lblQTY.Focus();
                    return;
                }
            }
            else
            {
                lblMsg.Text = "There is no quantity in stock !";
                Label1.Text = "There is no quantity in stock !";
                lblQTY.Focus();
                return;

            }
        }

        savedetails();

    }
    protected void tbcreate_Click(object sender, ImageClickEventArgs e)
    {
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
            //try
            //{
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
                    parram[6].Value = Convert.ToInt64(Session["LOGID"].ToString());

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
            //}
            //catch (Exception ex)
            //{
            //    lblMsg.Text = ex.Message;
            //}
        }
    }
    private bool checkval()
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;
        int count = 0;
        foreach (RepeaterItem re in StateGrid.Items)
        {
            Label lblQTY = (Label)re.FindControl("lblquantity");
            Label lblpid = (Label)re.FindControl("lblpid");
            Label lblproductname = (Label)re.FindControl("lblproductname");
            Label lblunitid = (Label)re.FindControl("lblunitid");
            int qty = Convert.ToInt32(lblQTY.Text);
            //DataTable dtPcount = objdut.GetDataTable("select AvailableQTY=isnull(QuantityInStock,0)-isnull(QuantityOnOrder,0) from br_Inventory_master where pid=" + lblpid.Text + " and brid=" + ddTware.SelectedValue.ToString() + "");
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(lblpid.Text), "QuantityInStock");

            if (avaible > 0)
            {
                if (ddlunittype.SelectedIndex > 0)
                {
                    string Unit = "select u_Contains from unit_master where uid=" + ddlunittype.SelectedValue + "";
                    int u_Contains = Convert.ToInt32(objdut.GetScalar(Unit));

                    if (qty > avaible)
                    {
                        lblMsg.Text = "Sorry ! only " + avaible.ToString() + " Quantity available in stock";
                        Label1.Text = "Sorry ! only " + avaible.ToString() + " Quantity available in stock";

                    }
                }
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

            Label lblQTY = (Label)ri.FindControl("lblquantity");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblunitid = (Label)ri.FindControl("lblunitid");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblTaxRate = (Label)ri.FindControl("lblTaxRate");
            Label lblTax = (Label)ri.FindControl("lblTax");

            productstatus = 1;
            XmlElement childNode = xmldoc.CreateElement("Branch");
            childNode.SetAttribute("PID", lblpid.Text.Trim());
            childNode.SetAttribute("ProductName", lblproductname.Text);
            childNode.SetAttribute("UID", lblunitid.Text);
            childNode.SetAttribute("UnitPrice", lblMRP.Text);
            childNode.SetAttribute("Qty", lblQTY.Text);
            childNode.SetAttribute("TaxRate", lblTaxRate.Text);
            childNode.SetAttribute("TaxHead", "GST");

            childNode.SetAttribute("pstatus", productstatus.ToString());
            RootNode.AppendChild(childNode);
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
            //DataTable dtPcount = objdut.GetDataTable("select AvailableQTY=(isnull(QuantityInStock,0)-isnull(QuantityOnOrder,0)) from BR_Inventory_master where pid=" + PID.Text + " and brid=" + ddTware.SelectedValue + "");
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
        string unitst = "select uid,U_code,U_contains,Show=U_code+'('+U_contains+' Pieces'+')' from unit_master where u_active=1 order by uid";
        DataTable dtunit = objdut.GetDataTable(unitst);
        if (dtunit.Rows.Count > 0)
        {
            ddlunittype.DataSource = dtunit;
            ddlunittype.DataTextField = "U_code";
            ddlunittype.DataValueField = "uid";
            ddlunittype.DataBind();
            ddlunittype.Items.Insert(0, "- Select Unit -");
        }
    }
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            DataTable dt = (DataTable)Session["Data"];
            dt.Rows[i].Delete();
            dt.AcceptChanges();
            //Session["i"] = (int)Session["i"] - 1;
            Session["data"] = dt;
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
                Session["Data"] = null;
            }

        }
        if (e.CommandName == "recalculate")
        {
            int i = int.Parse(e.CommandArgument.ToString());

        }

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
            // DataTable dtPcount = objdut.GetDataTable("select AvailableQTY=(isnull(QuantityInStock,0)-isnull(QuantityOnOrder,0)) from BR_Inventory_master where pid=" + PID.Text + " and BRID=" + ddTware.SelectedValue + "");
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(PID.Text), "QuantityInStock");

            if (avaible > 0)
            {

                if (avaible > 0)
                {
                    //chkbxstatus.Enabled = true;
                    //chkbxstatus.Checked = true;
                    //lblQTY.ReadOnly = false;

                }
                else
                {
                    //lblQTY.ReadOnly = true;
                    //chkbxstatus.Enabled = false;
                    //chkbxstatus.Checked = false;

                }
            }

        }

    }
    protected void ddbranch_SelectedIndexChanged(object sender, EventArgs e)
    {

        StateGrid.DataSource = null;
        StateGrid.DataBind();
        if (ddbranch.SelectedIndex > 0)
        {
            string query = "select b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId,s.sid, Address=s.statename+' '+c.Cityname +'-'+b.pincode  from branch_master b,state s,city c where s.sid=b.sid and b.Distid=c.CTID and franchisee=2 and b.brid=" + ddbranch.SelectedValue + "";
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                lblbaranchc.Text = dt.Rows[0]["contactPerson"].ToString();
                lblbranchEmail.Text = dt.Rows[0]["EmailId"].ToString();
                lblbranchmobile.Text = dt.Rows[0]["MobileNo"].ToString();
                lblbranchAddress.Text = dt.Rows[0]["Address"].ToString();
            }
            
            
        }
    }
    protected void ddTware_SelectedIndexChanged(object sender, EventArgs e)
    {
        ddcategory.Items.Clear();
        ddproduct.Items.Clear();
        StateGrid.DataSource = null;
        StateGrid.DataBind();

        if (ddTware.SelectedIndex > 0)
        {

            ddbranch.Items.Clear();
            bindBranch();

            DataTable dtwarehouseInfo = objdut.GetDataTable("select w.brname,w.ContactPerson,w.brAddress,w.Emailid,w.mobileno,w.pincode,s.sid,s.statename,c.Cityname from  branch_master w,state s,city c where w.distid=c.CTID and  w.brid=" + ddTware.SelectedValue + " and w.SID=s.SID");
            if (dtwarehouseInfo.Rows.Count > 0)
            {
                lblwarenameT.Text = dtwarehouseInfo.Rows[0]["ContactPerson"].ToString();
                lblwaremobileT.Text = dtwarehouseInfo.Rows[0]["mobileno"].ToString();
                lblwareHaddressT.Text = dtwarehouseInfo.Rows[0]["statename"].ToString() + "," + dtwarehouseInfo.Rows[0]["Cityname"].ToString() + "-" + dtwarehouseInfo.Rows[0]["Pincode"].ToString() + "," + dtwarehouseInfo.Rows[0]["brAddress"].ToString();
                lblwareemailT.Text = dtwarehouseInfo.Rows[0]["Emailid"].ToString();
                bindcategory();
                bindunit();
                ViewState["stateidofCsgner"] = dtwarehouseInfo.Rows[0]["sid"].ToString();
                // bindgridview();
            }
        }
        else
        {
            ddcategory.Items.Clear();
            ddproduct.Items.Clear();
            StateGrid.DataSource = null;
            StateGrid.DataBind();
            lblwarenameT.Text = "N/A";
            lblwaremobileT.Text = "N/A";
            lblwareHaddressT.Text = "N/A";
            lblwareemailT.Text = "N/A";
        }
    }
    protected void repeter1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpoid = (Label)e.Item.FindControl("lblpoid");
            Label status = (Label)e.Item.FindControl("lblpostatus");
            Label dispatchdate = (Label)e.Item.FindControl("lblconfirmdate");
            //Label lblshipped = (Label)e.Item.FindControl("lblshipped");
            //DataTable dtshipcheck = objdut.GetDataTable("select Updateddate from order_status_history where poid=" + lblpoid.Text + " and oCAption in ('shipped','partiallyshipped') order by oshid");
            //if (dtshipcheck.Rows.Count > 0)
            //{
            //    lblshipped.Text = string.Format("{0:dd/MM/yyyy}", dtshipcheck.Rows[0][0]);

            //}
            //else
            //{
            //    lblshipped.Text = "No";
            //}

        }
    }
    protected void ddproduct_SelectedIndexChanged(object sender, EventArgs e)
    {
        try
        {
            int qty = Convert.ToInt32(ddproduct.SelectedValue);
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(ddproduct.SelectedValue), "QuantityInStock");
            txtavqty.Text = avaible.ToString();
        }
        catch
        { }
    }
    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {
        //ddTware.Enabled = false;
        //ddlFromID.Enabled = false;
        //ddbranch.Enabled = false;

        if (ddcategory.SelectedIndex == 0 || ddcategory.SelectedIndex == -1)
        {
            Label1.Text = "Please Select Category";
            return;
        }
        if (ddproduct.SelectedIndex == 0 || ddproduct.SelectedIndex == -1)
        {
            Label1.Text = "Please Select Product";
            return;
        }

        if (txtquantity.Text == "" || txtquantity.Text == "0")
        {
            txtquantity.Focus();
            Label1.Text = "Enter the Product Quantity!!";
            return;
        }
        else
        {
            if (Convert.ToInt32(txtquantity.Text) == 0)
            {
                txtquantity.Focus();
                Label1.Text = "Enter the Product Quantity!!";
                return;
            }
            //showtable();
        }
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
            // DataTable dtPcount = objdut.GetDataTable("select AvailableQTY=isnull(QuantityInStock,0)-isnull(QuantityOnOrder,0) from br_Inventory_master where pid=" + ddproduct.SelectedValue + " and brid=" + ddTware.SelectedValue.ToString() + "");
            int avaible = CurrentInventory.getInventory(Convert.ToInt32(ddTware.SelectedValue), Convert.ToInt32(ddproduct.SelectedValue), "QuantityInStock");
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
    }
    protected void showDetails()
    {
        totalmrp = 0;
        totalhandling = 0;

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            Label lblquantity = (Label)ri.FindControl("lblquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblrowMRP = (Label)ri.FindControl("lblrowMRP");
            // lblrowMRP.Text = (Convert.ToDecimal(lblMRP.Text) * Convert.ToDecimal(lblquantity.Text)).ToString();
            totalmrp = totalmrp + Convert.ToDecimal(lblrowMRP.Text); //(Convert.ToDecimal(lblMRP.Text) * Convert.ToDecimal(lblquantity.Text));


        }

        lnltransfervalues.Text = totalmrp.ToString();
    }
    private void bindgrid()
    {

        if (Session["Data"] == null)
        {

            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("categoryname", typeof(string));
            //dt.Columns.Add("scatname", typeof(string));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("MRP", typeof(decimal));
            dt.Columns.Add("UID", typeof(string));
            dt.Columns.Add("UnitType", typeof(string));
            dt.Columns.Add("Qty", typeof(string));
            dt.Columns.Add("totalMRP", typeof(decimal));
            dt.Columns.Add("pid", typeof(Int64));
            dt.Columns.Add("TAXRate", typeof(decimal));
            dt.Columns.Add("TAX", typeof(decimal));
            Session["Data"] = dt;
        }

        dt = (DataTable)Session["Data"];

        int rowcount = dt.Rows.Count;
        string productquery = "";
        if (rowcount == 0)
        {
            productquery = "select c.categoryname,  p.pname, p.Pid, p.TAXrate from product_master p,category c where p.CategoryId=c.categoryid and p.pactive=1 and p.pid in (select Distinct Pid from Store_Inventory_master  where brid=" + ddTware.SelectedValue.ToString() + ") ";
        }
        else
        {
            string pidindata = "";
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                if (pidindata == "")
                {
                    pidindata = dt.Rows[i]["pid"].ToString();
                }
                else
                {
                    pidindata = pidindata + "," + dt.Rows[i]["pid"].ToString();
                }
            }
            productquery = "select c.categoryname, p.pname, p.Pid, p.TAXrate from product_master p, category c where p.CategoryId=c.categoryid and  p.pactive=1 and p.pid in (select Distinct Pid from Store_Inventory_master  where brid=" + ddTware.SelectedValue.ToString() + ") and p.pid not in (" + pidindata + ") ";
        }

        if (ddcategory.SelectedIndex > 0)
        {
            productquery += " and p.CategoryId=" + ddcategory.SelectedValue + "";
        }

        if (ddproduct.SelectedIndex > 0)
        {
            productquery += " and p.pid=" + ddproduct.SelectedValue + "";
        }
        productquery += " order by p.pname";
        int countp = 0;
        DataTable productresult = objdut.GetDataTable(productquery);
        if (productresult.Rows.Count > 0)
        {
            TABFOOTER.Visible = true;
            dt2 = dt;
            tblStateGrid.Visible = true;
            for (int j = 0; j < productresult.Rows.Count; j++)
            {
                if (dt2.Rows.Count > 0)
                {
                    for (int i = 0; i < dt2.Rows.Count; i++)
                    {
                        if (Convert.ToInt32(productresult.Rows[j]["pid"].ToString()) == Convert.ToInt32(dt2.Rows[i]["pid"].ToString()))
                        {
                            countp = 1;
                        }
                    }
                    if (countp == 0)
                    {
                        decimal mrp = Convert.ToDecimal(objdut.GetScalar("select top 1 vendorCost from vendor_product_master where pid=" + ddproduct.SelectedValue + " order by vpmid desc").ToString());
                    
                        decimal taxRate = Convert.ToDecimal(productresult.Rows[j]["TAXrate"].ToString());
                        decimal tax = (mrp * taxRate / 100) * Convert.ToInt32(txtquantity.Text.Trim());

                        DataRow newrow = dt.NewRow();
                        rowcount = rowcount + 1;
                        newrow[0] = rowcount;
                        newrow[1] = productresult.Rows[j]["categoryname"];
                        //newrow[2] = productresult.Rows[j]["scatname"];
                        newrow[2] = productresult.Rows[j]["pname"];
                        newrow[3] = mrp;
                        newrow[4] = ddlunittype.SelectedValue;
                        newrow[5] = ddlunittype.SelectedItem.Text;
                        string Unit = "";
                        int u_Contains = 0;
                        if (ddlunittype.SelectedIndex > 0)
                        {
                            Unit = "select u_Contains from unit_master where uid=" + ddlunittype.SelectedValue + "";
                            u_Contains = Convert.ToInt32(objdut.GetScalar(Unit));
                        }
                        newrow[6] = (Convert.ToInt32(txtquantity.Text.Trim())).ToString();
                        newrow[7] = (Convert.ToInt32(txtquantity.Text.Trim()) * mrp)+ (Convert.ToInt32(txtquantity.Text.Trim()) * tax);
                        newrow[8] = productresult.Rows[j]["pid"];
                        newrow[9] = taxRate;
                        newrow[10] = tax;


                        dt.Rows.Add(newrow);
                        dt.AcceptChanges();

                        Session["Data"] = dt;
                        StateGrid.DataSource = dt;
                        StateGrid.DataBind();
                    }

                }
                else
                {
                    decimal mrp = Convert.ToDecimal(objdut.GetScalar("select top 1 vendorCost from vendor_product_master where pid=" + ddproduct.SelectedValue + " order by vpmid desc").ToString());
                    decimal taxRate = Convert.ToDecimal(productresult.Rows[j]["TAXrate"].ToString());
                    decimal tax = (mrp * taxRate / 100) * Convert.ToInt32(txtquantity.Text.Trim());
                    DataRow newrow = dt.NewRow();
                    rowcount = rowcount + 1;
                    newrow[0] = rowcount;
                    newrow[1] = productresult.Rows[j]["categoryname"];
                    //newrow[2] = productresult.Rows[j]["scatname"];
                    newrow[2] = productresult.Rows[j]["pname"];

                    newrow[3] = mrp;
                    newrow[4] = ddlunittype.SelectedValue;
                    newrow[5] = ddlunittype.SelectedItem.Text;
                    string Unit = "";
                    int u_Contains = 0;
                    if (ddlunittype.SelectedIndex > 0)
                    {
                        Unit = "select u_Contains from unit_master where uid=" + ddlunittype.SelectedValue + "";
                        u_Contains = Convert.ToInt32(objdut.GetScalar(Unit));
                    }
                    newrow[6] = (Convert.ToInt32(txtquantity.Text.Trim())).ToString();
                    newrow[7] = (Convert.ToInt32(txtquantity.Text.Trim()) * mrp)+(Convert.ToInt32(txtquantity.Text.Trim()) * tax);
                    newrow[8] = productresult.Rows[j]["pid"];
                    newrow[9] = taxRate;
                    newrow[10] = tax;

                    dt.Rows.Add(newrow);
                    dt.AcceptChanges();
                    Session["Data"] = dt;
                    StateGrid.DataSource = dt;
                    StateGrid.DataBind();
                    StateGrid.Visible = true;
                    tblStateGrid.Visible = true;
                }
            }
        }
        else
        {
            TABFOOTER.Visible = false;
        }

    }
    protected void ddlFromID_SelectedIndexChanged(object sender, EventArgs e)
    {

        txtavqty.Text = "";
        ddcategory.Items.Clear();
        ddproduct.Items.Clear();
        StateGrid.DataSource = null;
        StateGrid.DataBind();
        if (ddlFromID.SelectedIndex > 0)
        {
            bindwarehouse(ddlFromID.SelectedValue.ToString());
        }
    }

}