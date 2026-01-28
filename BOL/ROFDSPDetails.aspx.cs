using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class LOC_ROFDSPDetails : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    decimal totalmrp = 0, totalMargin = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LOGID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        if (!this.Page.IsPostBack)
        {
            bindgrid();
        }
    }
    private void bindgrid()
    {
        
        tblStateGrid.Visible = true;
        string OrderType = "";
        //Bind Data List
      
        DataTable dtTemp = new DataTable();
        if (Request.QueryString.Count > 0)
        {
            string u = "select RO.EntryDAte,RO.RONumber,p.pcode,p.pid,p.pname,ROD.MRP,ROD.BV,ROD.DP,QuantityInStock=0,requestQTY=ROD.QTY from  requestOrder_details ROD, Product_master P, RequestOrder Ro where ro.ROID=ROD.ROID and ROD.PID=p.pid and  RO.ROID=" + Request.QueryString[0].ToString() + " order by P.Pname";
            dtTemp = objdut.GetDataTable(u);
          string q = "select FROMName=BRF.BRNAME+' ('+BRF.BRCODE+')',TOName=BRT.BRNAME+' ('+BRT.BRCODE+')', RO.ROID, RO.EntryDate,RO.RequireDate,RO.Remark,RO.PONumber,RO.POID,RO.RONumber,RO.RequestID,RO.FromID,RO.ToID,RO.TotalItems,RO.TotalQty,RO.TotalDP,RO.TotalMRP,RO.TotalBV,RO.PayAmount,StatusText=case when RO.Status=0 then 'Pending' when RO.Status=2 then 'Rejected' else 'Approved' end from RequestOrder RO, Branch_master BRT, BRanch_master BRF  where BRF.BRID=RO.FromID and RO.ToID=BRT.BRID and RO.ROID="+Request.QueryString[0].ToString()+" ";
             DataTable dtName = objdut.GetDataTable(q);
            if(dtName.Rows.Count>0)
            {
                lblrequestedby.Text = dtName.Rows[0]["TOName"].ToString();
                lblROnumber.Text = dtName.Rows[0]["RONumber"].ToString();
                lblrequestedate.Text = string.Format("{0:dd/MM/yyyy}", dtName.Rows[0]["EntryDate"]);
            }
            //trsumitRO.Visible = false;
        }
        StateGrid.DataSource = dtTemp;
        StateGrid.DataBind();
        StateGrid.Visible = true;
        tblStateGrid.Visible = true;
        showDetails();
    }
    protected void showDetails()
    {
        totalmrp = 0;
        totalMargin = 0;
        int j = 0;
        foreach (RepeaterItem ri in StateGrid.Items)
        {
            Label lblpid = (Label)ri.FindControl("lblpid");
            Label lblMRP = (Label)ri.FindControl("lblMRP");
            Label lbldp = (Label)ri.FindControl("lbldp");
            Label lblfp = (Label)ri.FindControl("lblfp");           
            Label lblQS = (Label)ri.FindControl("lblQS");
            TextBox TextBox1 = (TextBox)ri.FindControl("TextBox1");
            Label lbltotalfranchissAmount = (Label)ri.FindControl("lbltotalfranchissAmount");
            totalmrp = totalmrp + (Convert.ToDecimal(lblMRP.Text) * Convert.ToDecimal(TextBox1.Text.Trim()));
            lbltotalfranchissAmount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblfp.Text) * Convert.ToDecimal(TextBox1.Text.Trim())));
            totalMargin = totalMargin + (Convert.ToDecimal(lblfp.Text) * Convert.ToDecimal(TextBox1.Text.Trim()));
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
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            Label lblpid = (Label)StateGrid.Items[i].FindControl("lblpid");
            int result = objdut.ExecuteSql("delete requestOrder_details where pid=" + lblpid.Text + " and ROID=" + Request.QueryString[0].ToString() + "");
            string u = "select p.pcode,p.pid,p.pname,ROD.MRP,ROD.BV,ROD.DP,QuantityInStock=0,requestQTY=ROD.QTY from  requestOrder_details ROD, Product_master P, RequestOrder Ro where ro.ROID=ROD.ROID and ROD.PID=p.pid and  RO.ROID=" + Request.QueryString[0].ToString() + " order by P.Pname";
            DataTable dtTemp = objdut.GetDataTable(u);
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
    protected void btnsubmit_Click2(object sender, ImageClickEventArgs e)
    {

    }
    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {

    }
}