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


public partial class SP_ROPlaceOrder : System.Web.UI.Page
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
                string cmdText = "select pm.pid,(pm.pname) as pcode,(pm.Pname+' || '+pm.pcode+' || '+sm.barcode+' || (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp' from product_master pm,store_inventory_master sm where pm.pid=sm.pid and sm.transstatus=1 and pm.pActive=1 and pm.pname like '%'+@SearchText+'%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                //if (contextKey != "0" || contextKey != null)
                //{
                //    cmdText += " and sm.brid=@brid";
                //    cmd.Parameters.AddWithValue("@brid", contextKey);
                //}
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
                //if (contextKey != "0")
                //{
                //    //cmdText += " and Country = @Country"; 
                //    // cmdText += " and s.brid=@brid group by p.pcode,p.Mrp having (sum(s.credit)-sum(s.debit))>0 order by p.pcode";
                //    cmdText += " and sm.brid=@brid";
                //    cmd.Parameters.AddWithValue("@brid", contextKey);

                //}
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
                //if (contextKey != "0")
                //{
                //    //cmdText += " and Country = @Country"; 
                //    // cmdText += " and s.brid=@brid group by p.pcode,p.Mrp having (sum(s.credit)-sum(s.debit))>0 order by p.pcode";
                //    cmdText += " and sm.brid=@brid";
                //    cmd.Parameters.AddWithValue("@brid", contextKey);

                //}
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


    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    int i = 0, iD = 0, stid = 0, noofproduct = 0;
    int noofcheck = 0;
    DataTable dtsdr;
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    decimal totalmrp = 0, totalMargin = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    int vendorid = 0;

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
            bindgrid();

        }


    }
    private void bindgrid()
    {
        TABFOOTER.Visible = true;
        //dt2 = dt;
        Table1.Visible = true;
        tblStateGrid.Visible = true;
        string OrderType = "";
        //Bind Data List
        DataTable dtTemp = new DataTable();
        if (Request.QueryString.Count > 0)
        {
            string u = "select p.pcode,p.pid,p.pname,ROD.MRP,ROD.BV,ROD.DP,QuantityInStock=0,requestQTY=ROD.QTY from  requestOrder_details ROD, Product_master P, RequestOrder Ro where ro.ROID=ROD.ROID and ROD.PID=p.pid and RO.RequestID=" + Session["BFID"].ToString() + " and RO.ROID=" + Request.QueryString[0].ToString() + " order by P.Pname";
            dtTemp = objdut.GetDataTable(u);
            trsumitRO.Visible = false;
        }
        else
        {
            dtTemp = objdut.GetDataTable("select * from tempROdetails where brid=" + Session["BFID"].ToString() + " order by sno");
            trsumitRO.Visible = true;
        }
        StateGrid.DataSource = dtTemp;
        StateGrid.DataBind();
        StateGrid.Visible = true;
        tblStateGrid.Visible = true;
        showDetails();
    }

    private void bindgrid1(string roid)
    {
        tbladd.Visible = false;
        dt2 = dt;
        Table1.Visible = true;
        tblStateGrid.Visible = true;
        string OrderType = "";


        if (Session["ROData"] == null)
        {
            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("pCode", typeof(string));
            dt.Columns.Add("MRP", typeof(decimal));

            dt.Columns.Add("DP", typeof(decimal));
            dt.Columns.Add("BV", typeof(decimal));
            dt.Columns.Add("totalFP", typeof(decimal));

            dt.Columns.Add("PDP_Min_QTY", typeof(Int32));
            dt.Columns.Add("PDP_Reorder_qty", typeof(Int32));
            dt.Columns.Add("PDP_Max_QTY", typeof(Int32));
            dt.Columns.Add("PDP_Avr_QTY", typeof(Int32));

            dt.Columns.Add("QuantityInStock", typeof(Int32));
            dt.Columns.Add("requestQTY", typeof(Int32));
            dt.Columns.Add("pid", typeof(Int64));
            Session["ROData"] = dt;

        }



        //Bind Data List
        DataTable ROdtDetails = objdut.GetDataTable(@"select  ROW_NUMBER() OVER(ORDER BY POD.PODID ) AS 'SNO',requestQTY=pod.qty,MarginAmount=(p.MRP*p.DMARGIN/100),p.ptcid,p.pcode, p.commodity_id,p.Dmargin,(p.MRP-(p.MRP*p.directDiscount/100)) as OfferPrice,DP=((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))) ,FP=(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))))-(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100)))*p.dmargin/100),POD.QTY,POD.PID,p.Pname,P.MRP,UID=1,UnitType=case when POD.QTY>1 then 'Pieces' else 'Piece' end,totalMRP=POD.QTY*(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))))-(((p.MRP-(p.MRP*p.directDiscount/100))-((p.MRP-(p.MRP*p.directDiscount/100))*(p.CompanyDiscount/100)))*p.dmargin/100),P.PDP_Max_QTY,p.PDP_Min_QTY,p.PDP_Avr_QTY,p.PDP_Reorder_qty, isnull(((select Sum(Credit)as 'credit' from Store_Inventory_Master S where S.PID=p.PID and BRID=po.transferTO and IsActive=1 and TransStatus=1 group by pid)-(    
			select Sum(Debit) as 'debit' from Store_Inventory_Master C where C.PID=p.PID and BRID=po.transferto and IsActive=1 and  TransStatus in (0,1) group by pid)),0)  as 'QuantityInStock' from product_master p, purchase_order_details POD,purchase_order po where pod.poid=po.poid and POD.PID=P.pid and POD.POID=" + roid + "");

        if (ROdtDetails.Rows.Count > 0)
        {

            StateGrid.DataSource = ROdtDetails;
            StateGrid.DataBind();
            StateGrid.Visible = true;
            tblStateGrid.Visible = true;
            showDetails();
        }


    }


    // Perform Approval for saving details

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
                    string datetimeof = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
                    HttpRequest IPaddress = base.Request;
                    getSellerData ObjSeller = new getSellerData();
                    Int64 ParentID = Convert.ToInt64(objdut.GetScalar("select ParentID from branch_master where BRID=" + Session["BFID"] + "").ToString());
                    int ResultOut = ObjSeller.SaveRequestRO("INSERT", xmldocument, Convert.ToInt64(Session["BFID"]), ParentID, Convert.ToInt64(Session["BFID"]), 0, 0, dateformat(datetimeof), Convert.ToDecimal(ViewState["PayAmount"]), IPaddress.UserHostAddress, "Request Order From DSP Side", 0);
                    if (ResultOut > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Request TO  Successfully !!";
                        int res = objdut.ExecuteSql("delete tempROdetails where brid=" + Session["BFID"].ToString() + "");
                        Session.Remove("ROData");
                        Response.Redirect("RequestOrder.aspx");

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

        foreach (RepeaterItem ri in StateGrid.Items)
        {

            TextBox txtquantity = (TextBox)ri.FindControl("TextBox1");
            Label lblMaxqty = (Label)ri.FindControl("lblMaxqty");

            if (txtquantity.Text != "" || txtquantity.Text != "0")
            {
                //int max_PDP_qty = Convert.ToInt32(lblMaxqty.Text.Trim());
                //int ROQTY = Convert.ToInt32(txtquantity.Text.Trim());

                //if (ROQTY > max_PDP_qty)
                //{
                //    Session.Remove("ROData");
                //    txtquantity.Focus();
                //    lblMsg.Text = "Request quanity can't greater than Max.quantity !";
                //    return false;

                //}
            }
            else
            {
                txtquantity.Focus();
                lblMsg.Text = "Enter Require Quantity !";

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
        XmlElement RootNode = xmldoc.CreateElement("Product");
        xmldoc.AppendChild(RootNode);

        foreach (RepeaterItem ri in StateGrid.Items)
        {

            TextBox TextBox1 = (TextBox)ri.FindControl("TextBox1");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            XmlElement childNode = xmldoc.CreateElement("Branch");
            if (TextBox1.Text.Trim() != "" && Convert.ToInt32(TextBox1.Text.Trim()) > 0)
            {
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("Qty", TextBox1.Text.Trim());
                childNode.SetAttribute("UID", "1");
                RootNode.AppendChild(childNode);
            }
        }
        XMLD = xmldoc.OuterXml;
        return XMLD;

    }


    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            Label lblpid = (Label)StateGrid.Items[i].FindControl("lblpid");
            int result = objdut.ExecuteSql("delete tempROdetails where pid=" + lblpid.Text + " and brid=" + Session["BFID"] + "");
            //  DataTable dt = (DataTable)Session["ROData"];
            //dt.Rows[i].Delete();
            //dt.AcceptChanges();
            //Session["i"] = (int)Session["i"] - 1;
            DataTable dtTemp = objdut.GetDataTable("select * from tempROdetails where brid=" + Session["BFID"].ToString() + " order by sno");
            StateGrid.DataSource = dtTemp;// (DataTable)Session["ROData"];
            if (dtTemp.Rows.Count > 0)
            {
                StateGrid.DataSource = dtTemp;
                StateGrid.DataBind();

            }
            else
            {
                StateGrid.Visible = false;
                tblStateGrid.Visible = false;
            }
            if (StateGrid.Items.Count < 1)
            {
                Session["ROData"] = null;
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

        }

    }



    protected void showDetails()
    {
        totalmrp = 0;
        totalMargin = 0;
        int j = 0;
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblsKuno = (Label)ri.FindControl("lblsKuno");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lblMRP = (Label)ri.FindControl("lblMRP");

            Label lbldp = (Label)ri.FindControl("lbldp");


            Label lblfp = (Label)ri.FindControl("lblfp");
            Label lblminqty = (Label)ri.FindControl("lblminqty");
            Label lblreorderlevel = (Label)ri.FindControl("lblreorderlevel");
            Label lblMaxqty = (Label)ri.FindControl("lblMaxqty");
            Label lblavergqty = (Label)ri.FindControl("lblavergqty");
            Label lblQS = (Label)ri.FindControl("lblQS");
            TextBox TextBox1 = (TextBox)ri.FindControl("TextBox1");
            Label lbltotalfranchissAmount = (Label)ri.FindControl("lbltotalfranchissAmount");



            totalmrp = totalmrp + (Convert.ToDecimal(lblMRP.Text) * Convert.ToDecimal(TextBox1.Text.Trim()));
            lbltotalfranchissAmount.Text = string.Format("{0:f}", (Convert.ToDecimal(lbldp.Text) * Convert.ToDecimal(TextBox1.Text.Trim())));
            totalMargin = totalMargin + (Convert.ToDecimal(lbldp.Text) * Convert.ToDecimal(TextBox1.Text.Trim()));


        }

        lbltotalMRP.Text = totalmrp.ToString();
        lbltotalmargin.Text = totalMargin.ToString();
    }


    protected void txtquantity_TextChanged(object sender, EventArgs e)
    {
        TextBox ChangeQTY = (TextBox)sender;
        int j = ChangeQTY.TabIndex;
        if (ChangeQTY.Text != "" || ChangeQTY.Text != "0")
        {
            Label lblproductname = (Label)StateGrid.Items[j].FindControl("lblproductname");
            Label lblsKuno = (Label)StateGrid.Items[j].FindControl("lblsKuno");
            Label lblpid = (Label)StateGrid.Items[j].FindControl("lblpid");
            Label lblMRP = (Label)StateGrid.Items[j].FindControl("lblMRP");
            Label lbloffer = (Label)StateGrid.Items[j].FindControl("lbloffer");
            Label lbldp = (Label)StateGrid.Items[j].FindControl("lbldp");
            Label lblmargin = (Label)StateGrid.Items[j].FindControl("lblmargin");
            Label lblmarginamount = (Label)StateGrid.Items[j].FindControl("lblmarginamount");
            Label lblfp = (Label)StateGrid.Items[j].FindControl("lblfp");
            Label lblminqty = (Label)StateGrid.Items[j].FindControl("lblminqty");
            Label lblreorderlevel = (Label)StateGrid.Items[j].FindControl("lblreorderlevel");
            Label lblMaxqty = (Label)StateGrid.Items[j].FindControl("lblMaxqty");
            Label lblavergqty = (Label)StateGrid.Items[j].FindControl("lblavergqty");
            Label lblQS = (Label)StateGrid.Items[j].FindControl("lblQS");
            TextBox txtquantity = (TextBox)StateGrid.Items[j].FindControl("txtquantity");
            Label lbltotalfranchissAmount = (Label)StateGrid.Items[j].FindControl("lbltotalfranchissAmount");
            if (Convert.ToInt32(ChangeQTY.Text) > Convert.ToInt32(lblreorderlevel.Text))
            {
                ChangeQTY.Text = 0.ToString();
                ChangeQTY.Focus();
                lblMsg.Text = "Quantity can't request greater than Re-Order quantity!";
                return;
            }

            int result = objdut.ExecuteSql("Update tempROdetails set requestQTY=" + Convert.ToInt32(ChangeQTY.Text) + " where pid=" + lblpid.Text + " and brid=" + Session["BFID"].ToString() + "");
            DataTable dtTemp = objdut.GetDataTable("select * from tempROdetails where brid=" + Session["BFID"].ToString() + " order by sno");
            StateGrid.DataSource = dtTemp;// (DataTable)Session["ROData"];
            //dt = (DataTable)Session["ROData"];

            //DataRow myrow = dt.NewRow();
            showDetails();
        }
    }


    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {
        int pidInTemp = 0;
        pidInTemp = Convert.ToInt32(objdut.GetScalar("select count(*) from tempROdetails where Pcode='" + txtskuno.Text.Trim() + "' and brid=" + Session["BFID"].ToString() + "").ToString());
        if (pidInTemp > 0)
        {
            txtproductname.Focus();
            Label1.Text = "Product is already added!";
            return;
        }

        /*
                int REOquantity = Convert.ToInt32(objdut.GetScalar("select PDP_Reorder_qty from product_master where pcode='" + txtskuno.Text.Trim() + "'").ToString());
                if (Convert.ToInt32(txtquantity.Text.Trim()) > REOquantity)
                {
                    txtquantity.Text = 0.ToString();
                    txtquantity.Focus();
                    Label1.Text = "Quantity can't request greater than Re-Order quantity of " + REOquantity + "!";
                    return;
                }*/
        if (Session["ROData"] == null)
        {

            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("pCode", typeof(string));
            dt.Columns.Add("MRP", typeof(decimal));

            dt.Columns.Add("DP", typeof(decimal));
            dt.Columns.Add("BV", typeof(decimal));
            dt.Columns.Add("TotalDP", typeof(decimal));

            dt.Columns.Add("pid", typeof(Int64));
            Session["ROData"] = dt;
        }
        //if (Session["Pdata1"] != null)
        //{
        if (txtproductname.Text != "")
        {
            if (txtquantity.Text != "" && txtquantity.Text != "0")
            {
                //DataTable Plist = (DataTable)Session["Pdata1"];
                DataTable Plist = objdut.GetDataTable("Select pid,pname,pcode,bv,DP,MRP,Barcode,PDP_Min_QTY,PDP_Reorder_qty ,PDP_Max_QTY ,PDP_Avr_QTY from product_master where pcode='" + txtskuno.Text.Trim() + "'");
                dt = (DataTable)Session["ROData"];
                DataRow myrow = dt.NewRow();
                int rows = StateGrid.Items.Count;
                myrow["SNo"] = rows + 1;
                myrow["pname"] = Plist.Rows[0]["pname"].ToString();
                myrow["pCode"] = Plist.Rows[0]["pCode"].ToString();
                myrow["MRP"] = Plist.Rows[0]["MRP"].ToString();

                myrow["DP"] = Plist.Rows[0]["DP"].ToString();
                myrow["BV"] = Plist.Rows[0]["BV"].ToString();
                myrow["TotalDP"] = (Convert.ToInt32(txtquantity.Text.Trim()) * Convert.ToDecimal(Plist.Rows[0]["DP"].ToString())).ToString();


                myrow["pid"] = Plist.Rows[0]["pid"].ToString();


                dt.Rows.Add(myrow);
                dt.AcceptChanges();
                Session["ROData"] = dt;
                int QIS = getSellerData.getInventory(Convert.ToInt32(Session["BFID"]), Convert.ToInt32(Plist.Rows[0]["PID"]), "QuantityInStock");
                int result = objdut.ExecuteSql(@"insert into tempROdetails (BRID,PID,Pname,Pcode,MRP,OfferPrice,DP,BV,totalBV,TotalMRP,TotalDP,PDP_Min_QTY ,PDP_Reorder_qty ,PDP_Max_QTY ,PDP_Avr_QTY ,QuantityInStock,requestQTY) 
 values (" + Session["BFID"] + "," + Plist.Rows[0]["pid"].ToString() + ",'" + Plist.Rows[0]["pname"].ToString().Replace("'", "") + "','" + Plist.Rows[0]["pCode"].ToString() + "'," + Plist.Rows[0]["MRP"].ToString() + "," + Plist.Rows[0]["DP"].ToString() + "," + Plist.Rows[0]["DP"].ToString() + "," + Plist.Rows[0]["BV"].ToString() + "," + Convert.ToDecimal(Plist.Rows[0]["BV"]) * Convert.ToDecimal(txtquantity.Text.Trim()) + "," + Convert.ToDecimal(Plist.Rows[0]["MRP"]) * Convert.ToDecimal(txtquantity.Text.Trim()) + "," + Convert.ToDecimal(Plist.Rows[0]["DP"]) * Convert.ToDecimal(txtquantity.Text.Trim()) + "," + Plist.Rows[0]["PDP_Min_QTY"].ToString() + "," + Plist.Rows[0]["PDP_Reorder_qty"].ToString() + "," + Plist.Rows[0]["PDP_Max_QTY"].ToString() + "," + Plist.Rows[0]["PDP_Avr_QTY"].ToString() + "," + QIS + "," + txtquantity.Text.Trim() + ")");


                bindgrid();
                // Session.Remove("Pdata1");
                txtbarcode.Text = "";
                txtproductname.Text = "";
                txtskuno.Text = "";
                txtquantity.Text = "0";
            }
            else
            {
                Label1.Text = "Enter require quantity!";
                txtquantity.Focus();
                return;
            }
        }
        else
        {
            Label1.Text = "Type product name !";
            txtproductname.Focus();
            return;
        }
        //}


    }
    protected void btnsubmit_Click2(object sender, ImageClickEventArgs e)
    {

        decimal CreditValues = Convert.ToDecimal(objdut.GetScalar("select dbo.UDF_getCreditStatus_Ledger(" + Convert.ToInt64(Session["BFID"]) + ")"));

        if (Convert.ToDecimal(lbltotalmargin.Text) > CreditValues)
        {
            lblMsg.Text = "Available credit value is Rs. " + CreditValues + ",you can't exceed this value.!";
            tabdetails.Visible = true;
            trsumitRO.Visible = false;
            btnsubmit.Enabled = false;
            return;
        }
        savedetails();


    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        int res = objdut.ExecuteSql("delete tempROdetails where brid=" + Session["BFID"].ToString() + "");
        Session.Remove("ROData");
        Response.Redirect("Default.aspx");
    }
    protected void ddlmodeofpayment_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlmodeofpayment.SelectedIndex > 0)
        {
            if (ddlmodeofpayment.SelectedValue != "Cash")
            {
                trbank.Visible = true;
            }
            else
            {
                trbank.Visible = false;
            }
        }
    }
    protected DateTime DateFormat1(string str)
    {
        string[] str1;
        str1 = str.Split('/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected bool ISValidate()
    {
        return true;
    }
    protected void PaymentButton_Click(object sender, ImageClickEventArgs e)
    {
        if (ISValidate())
        {
            HttpRequest request = base.Request;

            try
            {
                int ResultOut = getSellerData.Payment_Transaction("MSP", "Recharge", Convert.ToInt64(Session["BFID"]), Convert.ToDecimal(txtamount.Text.Trim()), DateFormat1(txtdate.Text), ddlmodeofpayment.SelectedValue.ToString(), txtbankname.Text, txtreferno.Text, DateFormat1(txtdate.Text), txtdesc.Text, txttransferby.Text, request.UserHostAddress, radioTRstatus.SelectedValue, "Payment", 0, Convert.ToInt64(Session["BFID"]));
                if (ResultOut > 0)
                {
                    btnsubmit.Enabled = false;
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                    lblMsg.Text = "Transaction is successed";
                    tabdetails.Visible = false;
                    trsumitRO.Visible = true;
                    btnsubmit.Enabled = true;
                }
                if (ResultOut == -2)
                {
                    btnsubmit.Enabled = false;
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    lblMsg.Text = "Please wait 2 minutes then proceed again";
                }

            }
            catch { }
        }
        else
        {

        }
    }
    protected void StateGrid_ItemDataBound1(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpid = (Label)e.Item.FindControl("lblpid");
            Label lblQS = (Label)e.Item.FindControl("lblQS");
            int QIS = getSellerData.getInventory(Convert.ToInt32(Session["BFID"]), Convert.ToInt32(lblpid.Text), "QuantityInStock");
            lblQS.Text = QIS.ToString();
        }
    }
}