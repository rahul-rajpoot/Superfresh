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

public partial class BO_RequestOrderPDP : System.Web.UI.Page
{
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
            Response.Redirect("~/Store");
        }
        if (!IsPostBack)
        {
            txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            Bindrepurchaseorder();
            contentPane.Visible = false;
            Session.Remove("Data");
            Session.Remove("ROData");
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";

            ddlrequestOrderList.Items.Insert(0, "-- RO No. --");
            bindCompanydetails();
            // txtrequiredby.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(10));
            string query = "select distinct po.PONumber,po.poGenerateddate,po.poid,b.brname as 'BranchName',po.postatus, warehousename='N/A',podate=Convert(varchar,po.podate,103),po.Qty AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New Request' else o.sstatus end  from branch_master b, purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=0 and po.transferto=" + Session["BFID"].ToString() + " order by poid desc";
            ViewState["query"] = query;
           // FillGrid(query);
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

            //gridview.DataSource = dt;
            //gridview.DataBind();
            repeter1.Visible = true;

        }
        else
        {

            lblMsg.Text = "No Records Found For Selected Parameter";
            lblMsg.ForeColor = Color.Red;
            repeter1.Visible = false;
            //imageexcel.Visible = false;

        }
    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        if (gridview.Rows.Count > 0)
        {
          
            GridViewExportUtil.Export("RequestOrder.xls", gridview);
          
        }
        else
        {
            lblMsg.Text = "No Record found To Export";

        }

    }
    #endregion

    // Bind Company Details **
    protected void bindCompanydetails()
    {
        string comdts = " select * from company_settings";
        DataTable dtcom = objdut.GetDataTable(comdts);
        if (dtcom.Rows.Count > 0)
        {
            //conpanylogo.ImageUrl = dtcom.Rows[0]["com_logo"].ToString();
            //lblcompanyaddress.Text = dtcom.Rows[0]["com_name"].ToString() + ", " + dtcom.Rows[0]["com_address"].ToString();

        }
    }

    // Perform Approval for saving details
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        int countcheck = 1;
        if (Session["ROData"] == null)
        {
            dt.Columns.Add("SNo", typeof(Int32));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("pCode", typeof(string));
            dt.Columns.Add("MRP", typeof(decimal));
            dt.Columns.Add("OfferPrice", typeof(decimal));
            dt.Columns.Add("DP", typeof(decimal));
            dt.Columns.Add("FP", typeof(decimal));
            dt.Columns.Add("DMARGIN", typeof(decimal));
            dt.Columns.Add("MARGINAmount", typeof(decimal));
            dt.Columns.Add("PDP_Min_QTY", typeof(Int32));
            dt.Columns.Add("PDP_Reorder_qty", typeof(Int32));
            dt.Columns.Add("PDP_Max_QTY", typeof(Int32));
            dt.Columns.Add("PDP_Avr_QTY", typeof(Int32));
            dt.Columns.Add("totalFP", typeof(decimal));
            dt.Columns.Add("QuantityInStock", typeof(Int32));
            dt.Columns.Add("requestQTY", typeof(Int32));
            dt.Columns.Add("pid", typeof(Int64));
            Session["ROData"] = dt;
        }

        dt = (DataTable)Session["ROData"];

        if (StateGrid.Items.Count > 0)
        {
            foreach (RepeaterItem ri in StateGrid.Items)
            {
                DataRow myrow = dt.NewRow();
                CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
                if (checkrow.Checked == true)
                {

                    Label lblproductname = (Label)ri.FindControl("lblproductname");
                    Label lblsKuno = (Label)ri.FindControl("lblsKuno");
                    Label lblpid = (Label)ri.FindControl("lblpid");
                    Label lblMRP = (Label)ri.FindControl("lblMRP");
                    Label lbloffer = (Label)ri.FindControl("lbloffer");
                    Label lbldp = (Label)ri.FindControl("lbldp");
                    Label lblmargin = (Label)ri.FindControl("lblmargin");
                    Label lblmarginamount = (Label)ri.FindControl("lblmarginamount");
                    Label lblfp = (Label)ri.FindControl("lblfp");
                    Label lblminqty = (Label)ri.FindControl("lblminqty");
                    Label lblreorderlevel = (Label)ri.FindControl("lblreorderlevel");
                    Label lblMaxqty = (Label)ri.FindControl("lblMaxqty");
                    Label lblavergqty = (Label)ri.FindControl("lblavergqty");
                    Label lblQS = (Label)ri.FindControl("lblQS");
                    TextBox txtquantity = (TextBox)ri.FindControl("txtquantity");

                    if (txtquantity.Text.Trim() != "" && Convert.ToInt32(txtquantity.Text.Trim()) > 0)
                    {
                        countcheck = countcheck + 1;
                        int max_PDP_qty = Convert.ToInt32(lblMaxqty.Text.Trim());
                        int ROQTY = Convert.ToInt32(txtquantity.Text.Trim());

                        if (ROQTY > max_PDP_qty)
                        {
                            Session.Remove("ROData");
                            txtquantity.Focus();
                            lblMsg.Text = "Request quanity can't greater than Max.quantity !";
                            return;
                        }

                        myrow["SNo"] = ri.ItemIndex;
                        myrow["pname"] = lblproductname.Text;
                        myrow["pCode"] = lblsKuno.Text.Trim();
                        myrow["MRP"] = lblMRP.Text.Trim();
                        myrow["OfferPrice"] = lbloffer.Text.Trim();
                        myrow["DP"] = lbldp.Text.Trim();
                        myrow["FP"] = lblfp.Text.Trim();
                        myrow["totalFP"] = lblfp.Text.Trim();
                        myrow["DMARGIN"] = lblmargin.Text.Trim();
                        myrow["MARGINAmount"] = lblmarginamount.Text.Trim();
                        myrow["PDP_Min_QTY"] = lblminqty.Text.Trim();
                        myrow["PDP_Reorder_qty"] = lblreorderlevel.Text.Trim();
                        myrow["PDP_Max_QTY"] = lblMaxqty.Text.Trim();
                        myrow["PDP_Avr_QTY"] = lblavergqty.Text.Trim();
                        myrow["QuantityInStock"] = lblQS.Text.Trim();
                        myrow["requestQTY"] = txtquantity.Text.Trim();
                        myrow["pid"] = lblpid.Text.Trim();


                        dt.Rows.Add(myrow);
                        dt.AcceptChanges();
                        //Session["ROData"] = dt;

                        int result = objdut.ExecuteSql(@"insert into tempROdetails (BRID,PID,Pname,Pcode,MRP,OfferPrice,DP,FP,TotalFP,DMARGIN,MARGINAmount,PDP_Min_QTY ,PDP_Reorder_qty ,PDP_Max_QTY ,PDP_Avr_QTY ,QuantityInStock,requestQTY) 
                        values (" + Session["BFID"] + "," + lblpid.Text + ",'" + lblproductname.Text + "','" + lblsKuno.Text.Trim() + "'," + lblMRP.Text.Trim() + "," + lbloffer.Text + "," + lbldp.Text + "," + lblfp.Text + "," + lblfp.Text + "," + lblmargin.Text + "," + lblmarginamount.Text + "," + lblminqty.Text + "," + lblreorderlevel.Text + "," + lblMaxqty.Text + "," + lblavergqty.Text + "," + lblQS.Text + "," + txtquantity.Text.Trim() + ")");
                        Session.Remove("ROData");
                    }
                    else
                    {
                        Session.Remove("ROData");
                        txtquantity.Focus();
                        lblMsg.Text = "Invalid Quantity !";
                        return;
                    }

                }
                else
                {
                    // checkrow.Checked = false;
                }
            }
        }
        else
        {
            countcheck = 1;
        }

        //int countInventoryProducts = Convert.ToInt32(objdut.GetScalar("select count(*) from  store_inventory_master where brid="+Session["BFID"].ToString()+"").ToString());
        //if (countInventoryProducts == 0)
        //    countcheck = 1;
      //  countcheck = StateGrid.Items.Count;

        if (countcheck >0)
        {

            Response.Redirect("ROPlaceOrder.aspx");
        }
        else
        {
            lblMsg.Text = "Please check atlease one product!";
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
        /*if (!checkval())
            return;
        else
        {

            string xmldocument = xmlBuild();
            try
            {
                if (xmldocument != "")
                {
                    string spName = "USP_REQUESTORDER";
                    SqlParameter[] parram = new SqlParameter[9];

                    parram[0] = new SqlParameter("@type", SqlDbType.VarChar, 50);
                    parram[0].Value = "INSERT";

                    parram[1] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    parram[1].Value = Convert.ToInt64(Session["BFID"]);

                    parram[2] = new SqlParameter("@Quantity", SqlDbType.Int);
                    parram[2].Value = noofproduct;

                    parram[3] = new SqlParameter("@WHID", SqlDbType.BigInt);
                    parram[3].Value = Convert.ToInt64(0);

                    parram[4] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                    parram[4].Direction = ParameterDirection.Output;

                    parram[5] = new SqlParameter("@ProductXML", SqlDbType.VarChar, 8000);
                    parram[5].Value = xmldocument;

                    parram[6] = new SqlParameter("@generatedBy", SqlDbType.BigInt);
                    parram[6].Value = Convert.ToInt64(Session["UserID"].ToString());

                    parram[7] = new SqlParameter("@cForm", SqlDbType.Int);
                    //if (cform.Checked == true)
                    //{
                    parram[7].Value = 1;
                    //}
                    //else
                    //{
                    //    parram[7].Value = 0;
                    //}
                    parram[8] = new SqlParameter("@opGeneratedDate", SqlDbType.DateTime);
                    parram[8].Value = dateformat(txtrequiredby.Text);
                    int Result = objdut.ExecuteSqlSP(parram, spName);
                    if (Result > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "Request TO  Successfully !!";

                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = ex.Message;
            }
        }*/
    }
    private bool checkval()
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;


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

            TextBox txtquantity = (TextBox)ri.FindControl("txtquantity");
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lblproductname = (Label)ri.FindControl("lblproductname");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            productstatus = 1;
            XmlElement childNode = xmldoc.CreateElement("Branch");
            if (txtquantity.Text != "" || txtquantity.Text != "0")
            {
                childNode.SetAttribute("PID", lblpid.Text.Trim());
                childNode.SetAttribute("ProductName", lblproductname.Text);
                childNode.SetAttribute("UID", "1");
                childNode.SetAttribute("UnitPrice", lblMRP.Text.Trim());

                childNode.SetAttribute("Qty", txtquantity.Text.Trim());
                childNode.SetAttribute("pstatus", productstatus.ToString());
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
       // showDetails();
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

        foreach (RepeaterItem ri in StateGrid.Items)
        {
            TextBox txtquantity = (TextBox)ri.FindControl("txtquantity");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lblfp = (Label)ri.FindControl("lblfp");
            Label lbldp = (Label)ri.FindControl("lbldp");
            Label lblmarginamount = (Label)ri.FindControl("lblmarginamount");
            Label lbltotalfranchissAmount = (Label)ri.FindControl("lbltotalfranchissAmount");
            totalmrp = totalmrp + (Convert.ToDecimal(lblMRP.Text) * Convert.ToDecimal(txtquantity.Text.Trim()));
            //lbltotalfranchissAmount.Text=string.Format("{0:f}",(Convert.ToDecimal(lblMRP.Text) * Convert.ToDecimal(txtquantity.Text.Trim())));
            lbltotalfranchissAmount.Text = string.Format("{0:f}", (Convert.ToDecimal(lbldp.Text) * Convert.ToDecimal(txtquantity.Text.Trim())));
           // totalMargin = totalMargin + (Convert.ToDecimal(lblfp.Text) * Convert.ToDecimal(txtquantity.Text.Trim()));
            totalMargin = totalMargin + (Convert.ToDecimal(lbldp.Text) * Convert.ToDecimal(txtquantity.Text.Trim()));


        }

        lbltotalMRP.Text = totalmrp.ToString();
        lbltotalmargin.Text = totalMargin.ToString();
    }
    private void bindgrid()
    {

        TABFOOTER.Visible = true;
        dt2 = dt;
        tblStateGrid.Visible = true;
        string ROID = "";
        if (radioNextOrderStatus.SelectedValue == "SAMEASPREVIOUS")
        {
            if (ddlrequestOrderList.SelectedIndex> 0)
            {
                if (ddlrequestOrderList.SelectedIndex > 0)
                {
                    ROID = ddlrequestOrderList.SelectedValue.ToString();
                }
            }
        }
        //Bind Data List
        DataTable ROdtDetails = CurrentInventory.GetRequestDetails(Convert.ToInt32(Session["BFID"].ToString()), ROID, radioNextOrderStatus.SelectedValue.ToString());
        if (ROdtDetails.Rows.Count > 0)
        {
            Session["Data"] = ROdtDetails;
            StateGrid.DataSource = ROdtDetails;
            StateGrid.DataBind();
            gridview.DataSource = ROdtDetails;
            gridview.DataBind();
            imageexcel.Enabled = true;
           // showDetails();
        }

        //End DATA LIST

        StateGrid.Visible = true;
        tblStateGrid.Visible = true;
        ROdtDetails.Dispose();
    }

    protected void repeter1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblpoid = (Label)e.Item.FindControl("lblpoid");
            Label status = (Label)e.Item.FindControl("lblpostatus");
            Label dispatchdate = (Label)e.Item.FindControl("lblconfirmdate");


        }
    }
    protected void radioNextOrderStatus_SelectedIndexChanged(object sender, EventArgs e)
    {
        Table2.Visible = false;
       
        if (radioNextOrderStatus.SelectedValue == "SAMEASPREVIOUS")
        {
            ddlrequestOrderList.Enabled = true;
            DataTable dtROID = objdut.GetDataTable("select poNumber, POID from purchase_order where transferto=" + Session["BFID"].ToString() + " and vid=0 and transferfrom=0 order by poid desc");
            if (dtROID.Rows.Count > 0)
            { 
                ddlrequestOrderList.Items.Clear();
                
                //tdshow.Visible = true;
                ddlrequestOrderList.DataSource = dtROID;
                ddlrequestOrderList.DataTextField = "poNumber";
                ddlrequestOrderList.DataValueField = "POID";
                ddlrequestOrderList.DataBind();
                ddlrequestOrderList.Items.Insert(0, "-- RO No. --");
            }
        }
        else
        {
            ddlrequestOrderList.Items.Clear();
            ddlrequestOrderList.Items.Insert(0, "-- RO No. --");
            ddlrequestOrderList.Enabled = false;
            //tdshow.Visible = false;
        }
    }
    protected void txtquantity_TextChanged(object sender, EventArgs e)
    {
        TextBox ChangeQTY = (TextBox)sender;
        if (ChangeQTY.Text != "" || ChangeQTY.Text != "0")
        {
           // showDetails();
        }
    }
   
   
   
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("RequestOrderPDP.aspx");
    }
    protected void searchbt_Click(object sender, ImageClickEventArgs e)
    {
        if (radioNextOrderStatus.SelectedValue == "SAMEASPREVIOUS")
        {
            if (ddlrequestOrderList.SelectedIndex == 0)
            {
                lblMsg.Text = "select the last Request Number!";
                return;

            }
        }
        Session.Remove("ROData");
        FIELDSET1.Visible = true;
        Table2.Visible = false;

        string ROID = "";
        if (radioNextOrderStatus.SelectedValue == "SAMEASPREVIOUS")
        {
            if (ddlrequestOrderList.SelectedIndex > 0)
            {
                if (ddlrequestOrderList.SelectedIndex > 0)
                {
                    ROID = ddlrequestOrderList.SelectedValue.ToString();
                }
            }
        }

        //Bind Data List
        DataTable ROdtDetails = CurrentInventory.GetRequestDetails(Convert.ToInt32(Session["BFID"].ToString()), ROID, radioNextOrderStatus.SelectedValue.ToString());
        if (ROdtDetails.Rows.Count > 0)
        {
            Session["Data"] = ROdtDetails;
            StateGrid.DataSource = ROdtDetails;
            StateGrid.DataBind();
            showDetails();
           // gridview.DataSource = ROdtDetails;
          //  gridview.DataBind();
            imageexcel.Enabled = true;
            // showDetails();
        }
        ROdtDetails.Dispose();



    }

    protected void txtquantity_TextChanged1(object sender, EventArgs e)
    {
        TextBox txtquantity = (TextBox)sender as TextBox;
        if (txtquantity.Text != "" && txtquantity.Text!="0")
        {
            showDetails();
        }
    }
    protected void tbcreate_Click(object sender, ImageClickEventArgs e)
    {

        tbcreate.Visible = false;
        Table2.Visible = false;

    }
  
    protected void repeter1_ItemDataBound1(object sender, RepeaterItemEventArgs e)
    {
        int count = 0;
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            LinkButton Ed1 = (LinkButton)e.Item.FindControl("Ed1");
            HyperLink hyp = (HyperLink)e.Item.FindControl("hyp");
            Label lblpoid = (Label)e.Item.FindControl("lblpoid");


            int DisQTY = 0;
            int ROQTY = 0;
            if (Convert.ToInt32(objdut.GetScalar("select count(*) from Purchase_Order where ReqID=" + lblpoid.Text + " ").ToString()) > 0)
            {
                DisQTY = Convert.ToInt32(objdut.GetScalar("select isnull(sum(QTY),0) from Purchase_order_details where POid in (select poid from Purchase_Order where ReqID=" + lblpoid.Text + " )").ToString());
            }
            ROQTY = Convert.ToInt32(objdut.GetScalar("select isnull(sum(QTY),0) from Purchase_order_details where POid =" + lblpoid.Text + "").ToString());
            if (DisQTY == ROQTY)
            {
                hyp.NavigateUrl = "#";
            }
            else
            {
                hyp.NavigateUrl = "GenarateTOfromRO.aspx?id=" + lblpoid.Text;
            }


        }

    }
    protected void repeter1_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int POID = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "Reject")
        {
            int result = objdut.ExecuteSql("Update Purchase_order set POStatus=10 where poid=" + POID + "");
        }
        FillGrid("sucess");
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        contentPane2.Visible = false;
        contentPane.Visible = true;
    }

    public void Bindrepurchaseorder()
    {
        
            Session.Remove("Data");
            Session.Remove("ROData");
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";




            string query = "select distinct po.PONumber,po.poGenerateddate,po.poid,b.brname as 'BranchName',po.postatus, warehousename='N/A',podate=Convert(varchar,po.podate,103),po.Qty AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New Request' else o.sstatus end  from branch_master b, purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and isnull(po.requisitioner,0)>0 and po.transferto=" + Session["BFID"] + "";
            if (txtfromdate.Text != "" && txttodate.Text != "")
            {
                DateTime fromdate = dateformat(txtfromdate.Text.Trim());
                DateTime todate = dateformat(txttodate.Text.Trim());

                

                todate = todate.AddDays(1);

                query = query + " " + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

            }
            query = query + " order by poid desc";
            DataTable dt = objdut.GetDataTable(query);

            if (dt.Rows.Count > 0)
            {

                repeter1.DataSource = dt;
                repeter1.DataBind();
                repeter1.Visible = true;
                imageexcel.Enabled = true;
            }
            else
            {
                lblMsg.Text = "No records found !";
           
                repeter1.Visible = false;
          
                imageexcel.Enabled = false;
              

            }
            dt.Dispose();
          
        }
   
    protected void searchbt_Click1(object sender, ImageClickEventArgs e)
    {
        Bindrepurchaseorder();
    }
}