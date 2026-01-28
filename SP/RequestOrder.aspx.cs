using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Drawing;

public partial class SP_RequestOrder : System.Web.UI.Page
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
            Response.Redirect("../Store/Login.aspx");
        }
        if (!IsPostBack)
        {
            Session.Remove("Data");
            Session.Remove("ROData");
            ddlrequestOrderList.Items.Insert(0, "-- RO No. --");
            bindCompanydetails();
            FillGrid("");
            // bindTempdetails();
        }


    }

    # region Execl
    protected void FillGrid(string q)
    {
        getSellerData objgetS = new getSellerData();
        Int64 ParentID = Convert.ToInt64(objdut.GetScalar("select ParentID from branch_master where BRID=" + Session["BFID"] + "").ToString());
        DataTable dt = objgetS.GetROList(ParentID, Convert.ToInt64(Session["BFID"]), "ROLIST", 0, Convert.ToDateTime("01-01-1900"), Convert.ToDateTime("01-01-1900"));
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
        //if (dtcom.Rows.Count > 0)
        //{
        //    conpanylogo.ImageUrl = dtcom.Rows[0]["com_logo"].ToString();
        //    lblcompanyaddress.Text = dtcom.Rows[0]["com_name"].ToString() + ", " + dtcom.Rows[0]["com_address"].ToString();

        //}
    }

    // Perform Approval for saving details
    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        int countcheck = 0;
        if (StateGrid.Items.Count > 0)
        {
            foreach (RepeaterItem ri in StateGrid.Items)
            {
                CheckBox checkrow = (CheckBox)ri.FindControl("checkrow");
                if (checkrow.Checked == true)
                {
                    countcheck = countcheck + 1;

                    Label lblproductname = (Label)ri.FindControl("lblproductname");
                    Label lblsKuno = (Label)ri.FindControl("lblsKuno");
                    Label lblpid = (Label)ri.FindControl("lblpid");
                    Label lblMRP = (Label)ri.FindControl("lblMRP");

                    Label lbldp = (Label)ri.FindControl("lbldp");

                    Label lblBV = (Label)ri.FindControl("lblfp");
                    Label lblminqty = (Label)ri.FindControl("lblminqty");
                    //Label lblreorderlevel = (Label)ri.FindControl("lblreorderlevel");
                    //Label lblMaxqty = (Label)ri.FindControl("lblMaxqty");
                    //Label lblavergqty = (Label)ri.FindControl("lblavergqty");
                    Label lblQS = (Label)ri.FindControl("lblQS");
                    TextBox txtquantity = (TextBox)ri.FindControl("txtquantity");

                    if (txtquantity.Text.Trim() != "" && Convert.ToInt32(txtquantity.Text.Trim()) > 0)
                    {
                        int QIS = getSellerData.getInventory(Convert.ToInt32(Session["BFID"]), Convert.ToInt32(lblpid.Text), "QuantityInStock");
                        int CountOld = Convert.ToInt32(objdut.GetScalar("select Count(*) from tempROdetails where BRID=" + Session["BFID"] + " and PID=" + lblpid.Text + " "));
                        if (CountOld == 0)
                        {
                            int result = objdut.ExecuteSql(@"insert into tempROdetails (BRID,PID,Pname,Pcode,MRP,OfferPrice,DP,BV,totalBV,TotalMRP,TotalDP,PDP_Min_QTY ,PDP_Reorder_qty ,PDP_Max_QTY ,PDP_Avr_QTY ,QuantityInStock,requestQTY) 
 values (" + Session["BFID"] + "," + lblpid.Text + ",'" + lblproductname.Text + "','" + lblsKuno.Text.Trim() + "'," + lblMRP.Text.Trim() + "," + lbldp.Text.Trim() + "," + lbldp.Text.Trim() + "," + lblBV.Text.Trim() + "," + Convert.ToDecimal(lblBV.Text.Trim()) * Convert.ToDecimal(txtquantity.Text.Trim()) + "," + Convert.ToDecimal(lblMRP.Text.Trim()) * Convert.ToDecimal(txtquantity.Text.Trim()) + "," + Convert.ToDecimal(lbldp.Text.Trim()) * Convert.ToDecimal(txtquantity.Text.Trim()) + "," + 0 + "," + 0 + "," + 0 + "," + 0 + "," + QIS + "," + txtquantity.Text.Trim() + ")");
                        }
                        else
                        {
                            CountOld = objdut.ExecuteSql("Update tempROdetails set requestQTY=" + txtquantity.Text.Trim() + ",totalBV=" + Convert.ToDecimal(lblBV.Text.Trim()) * Convert.ToDecimal(txtquantity.Text.Trim()) + ",totalMRP=" + Convert.ToDecimal(lblMRP.Text.Trim()) * Convert.ToDecimal(txtquantity.Text.Trim()) + ", totalDP=" + Convert.ToDecimal(lbldp.Text.Trim()) * Convert.ToDecimal(txtquantity.Text.Trim()) + " where BRID=" + Session["BFID"] + " and PID=" + lblpid.Text + " ");
                        }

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



        if (countcheck > 0)
        {

            Response.Redirect("ROPlaceOrder.aspx");
        }
        else
        {
            lblMsg.Text = "Please select atlease one product!";
        }

    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

    private bool checkval()
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;


        lblMsg.ForeColor = System.Drawing.Color.Green;
        return true;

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
            Label lblfp = (Label)ri.FindControl("lbldp");
            Label lbldp = (Label)ri.FindControl("lbldp");
            Label lblmarginamount = (Label)ri.FindControl("lblmarginamount");
            Label lbltotalfranchissAmount = (Label)ri.FindControl("lbltotalfranchissAmount");
            totalmrp = totalmrp + (Convert.ToDecimal(lblMRP.Text) * Convert.ToDecimal(txtquantity.Text.Trim()));
            lbltotalfranchissAmount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblfp.Text) * Convert.ToDecimal(txtquantity.Text.Trim())));
            totalMargin = totalMargin + (Convert.ToDecimal(lblfp.Text) * Convert.ToDecimal(txtquantity.Text.Trim()));


        }

        lbltotalMRP.Text = totalmrp.ToString();
        lbltotalmargin.Text = totalMargin.ToString();
    }
    private void bindgrid()
    {

        TABFOOTER.Visible = true;
        dt2 = dt;
        tblStateGrid.Visible = true;
        string ROIDD = "";
        if (radioNextOrderStatus.SelectedValue == "SAMEASPREVIOUS")
        {
            if (ddlrequestOrderList.SelectedIndex > 0)
            {
                if (ddlrequestOrderList.SelectedIndex > 0)
                {
                    ROIDD = ddlrequestOrderList.SelectedValue.ToString();
                }
            }
        }
        //Bind Data List
        DataTable ROdtDetails = getSellerData.GetDataPDetailsReqOrder(Convert.ToInt64(Session["BFID"].ToString()), radioNextOrderStatus.SelectedValue.ToString(), Convert.ToInt32(0), ROIDD);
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
        Response.Redirect("RequestOrder.aspx");
    }
    protected void searchbt_Click(object sender, ImageClickEventArgs e)
    {
        FIELDSET1.Visible = true;

        bindTempdetails();
    }
    protected void bindTempdetails()
    {
        if (radioNextOrderStatus.SelectedIndex > -1)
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
            DataTable ROdtDetails = getSellerData.GetDataPDetailsReqOrder(Convert.ToInt64(Session["BFID"].ToString()), radioNextOrderStatus.SelectedValue.ToString(), Convert.ToInt32(0), ROID);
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
        }
        else
        {
            DataTable dtTemp = objdut.GetDataTable("select * from tempROdetails where brid=" + Session["BFID"].ToString() + " order by sno");
            StateGrid.DataSource = dtTemp;
            StateGrid.DataBind();
            showDetails();
        }
    }

    protected void txtquantity_TextChanged1(object sender, EventArgs e)
    {
        TextBox txtquantity = (TextBox)sender as TextBox;
        int j = txtquantity.TabIndex;
        if (txtquantity.Text != "" && txtquantity.Text != "0")
        {
            //Label lblreorderlevel = (Label)StateGrid.Items[j].FindControl("lblreorderlevel");
            //if (Convert.ToInt32(txtquantity.Text) > Convert.ToInt32(lblreorderlevel.Text))
            //{
            //    txtquantity.Text = 0.ToString();
            //    txtquantity.Focus();
            //    lblMsg.Text = "Quantity can't request greater than Re-Order quantity!";
            //    return;
            //}
            showDetails();
        }
    }
    protected void gridview_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}