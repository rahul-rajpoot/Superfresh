using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.UI.HtmlControls;

using System.Globalization;
using System.Data.SqlClient;

public partial class Purc_de_TaxReport : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objut = new Utility();
    DataUtility_Service objDUT_grahak = new DataUtility_Service();
    decimal TotalpointsFooter = 0, TotalDiscountFooter = 0, TotaltaxFooter = 0, TotalofferFooter = 0, TotalMEFooter = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        string url = Request.Url.ToString();
        if (Session["ADID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {

            tttble.Visible = false;
            //bindorder();
            ddrop();
            ddropfranchise();

            year();

        }
    }


    string query;

    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        if (DDyear.SelectedIndex == 0)
        {
            DDyear.Focus();
            lblmessage.Text = "Select Year !";
            return;
        }
        if (DDwarehouse.SelectedIndex == 0)
        {
            DDwarehouse.Focus();
            lblmessage.Text = "Select Vendor !";
            return;
        }
        
        tttble.Visible = true;

      

        string searchitems = "";
        int didcid = 0,pdpmall=0;
        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@WHID", SqlDbType.Int);
        param[0].Value = Convert.ToInt32(DDwarehouse.SelectedValue);
        param[1] = new SqlParameter("@POID", SqlDbType.BigInt);
        param[1].Value = 0;
        param[2] = new SqlParameter("@TaxHead", SqlDbType.Int);
        if (DDtaxhead.SelectedIndex > 0)
        {
            param[2].Value = Convert.ToInt32(DDtaxhead.SelectedValue);
        }
        else 
        {
            param[2].Value = 0;
        }
        param[3] = new SqlParameter("@YearInput", SqlDbType.Int);
        if (DDyear.SelectedIndex > 0)
        {
            param[3].Value = Convert.ToInt32(DDyear.SelectedItem.Text);
        }
        else
        {
            param[3].Value =0;
        }
        param[4] = new SqlParameter("@VendorInvoiceNo", SqlDbType.Int);
        param[4].Value = 0;
        param[5] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[5].Value = "GETLASTPOLIST";
        //param[3] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        //param[3].Direction = ParameterDirection.Output;
      //  pdt2 = objDUT2.GetDataTableSP(param, "Sp_GetPOTAXDETAILS");
        //lblvendoremail.Text = DDwarehouse.SelectedValue.ToString();
        lbldate.Text = DateTime.Now.ToString("dd/MM/yyyy");
        if(DDyear.SelectedIndex>0)
            lblyear.Text = DDyear.SelectedValue.ToString();
        else
            lblyear.Text = "All";
        if(DDmonth.SelectedIndex>0)
        
            lblmonth.Text = DDmonth.SelectedItem.Text;
        else
            lblmonth.Text ="All";
       

        if (DDwarehouse.SelectedIndex > 0)
        {
           
            string query2 = " select  (b.brname+' ( '+b.brcode+' ) ') as Name, b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId, Address=b.braddress, Address1=c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode from branch_master b,state s,city c ,district d where s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid= '" + DDwarehouse.SelectedValue.ToString() + "' ";
            DataTable PDPdt = objDUT.GetDataTable(query2);
            if (PDPdt.Rows.Count > 0)
            {

                lblPDPAddress2.Text = "Mobile:" + PDPdt.Rows[0]["MobileNo"].ToString() + ", Email:" + PDPdt.Rows[0]["EmailId"].ToString();
                lblPDPAddress1.Text = PDPdt.Rows[0]["Address"].ToString() + ", " + PDPdt.Rows[0]["Address1"].ToString();
                lblPDPName.Text = PDPdt.Rows[0]["Name"].ToString();


            }
            else
            {

            }
        }

        DataTable dt = objDUT.GetDataTableSP(param, "Sp_GetPOTAXDETAILS");
       
         if (dt.Rows.Count > 0)
         {
            
       

          //  dvDatewise.RowFilter = searchitems;
             gridview12.DataSource = dt;
             gridview12.DataBind();
            Repeater1.DataSource = dt;
            Repeater1.DataBind();


             //string  total = Sum Convert.ToInt32(netamount)
        }
        else
        {
            gridview12.DataSource = null;
            gridview12.DataBind();
            Repeater1.DataSource = null;
            Repeater1.DataBind();
        }
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void Repeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {        
            //HtmlAnchor anchorPDPMALL = (HtmlAnchor)e.Item.FindControl("anchorPDPMALL") as HtmlAnchor;
            //Label lblpdpdetails1 = (Label)e.Item.FindControl("lblpdpdetails1") as Label;
            //Label lblpdpdetails2 = (Label)e.Item.FindControl("lblpdpdetails2") as Label;
       
            //anchorPDPMALL.Attributes["bubbletooltip"] = lblpdpdetails1.Text + "\n" + lblpdpdetails2.Text;
           
        }
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("PurchaseSaleTax.aspx");
        //ddlpdpmall.SelectedIndex = 0;
        //txtfromdate.Text = "";
        //txttodate.Text = "";
    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        try
        {

            GridViewExportUtil.Export("PurchaseDetailsReport.xls", gridview12);
        }
        catch (Exception ex)
        {
            //lbl.Text = ex.Message;
        }
    }

  
    protected void gridview_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gridview12.PageIndex = e.NewPageIndex;
        gridview12.DataBind();
    }

    protected void ddrop()
    {
        string vendor = "select brid,brname from branch_master where bractive=1 and franchisee=2";
        DataTable dt = objDUT.GetDataTable(vendor);
        if (dt.Rows.Count > 0)
        {
            DDwarehouse.DataSource = dt;
            DDwarehouse.DataTextField = "brname";
            DDwarehouse.DataValueField = "brid";
            DDwarehouse.DataBind();
            DDwarehouse.Items.Insert(0, "-- Warehouse --");
        }

    }

    protected void ddropfranchise()
    {
        string vendor = "select ptcid,class from producttaxclass where ptcid in (select ptcid from linkto_invoice iv,tax_transaction tt where iv.trans_id=tt.ttID and tt.IsActive=1  and tt.tt_type='PO') order by class ";
        DataTable dt = objDUT.GetDataTable(vendor);
        if (dt.Rows.Count > 0)
        {
            DDtaxhead.DataSource = dt;
            DDtaxhead.DataTextField = "class";
            DDtaxhead.DataValueField = "ptcid";
            DDtaxhead.DataBind();
            DDtaxhead.Items.Insert(0, "-- Tax Head --");
        }

    }
    //string f = DateTime.Now().Year;
    protected void year()
    {
        DateTime saveNow = DateTime.Now;
        for (int i = saveNow.Year; i > 2013; i--)
        {
            DDyear.Items.Add(new ListItem(i.ToString(), i.ToString()));
        }

        DDyear.Items.Insert(0, "-- Year --");
        DDmonth.Items.Insert(0, "-- Month --");

        //DDyear.Items.Insert(0, "---Select Year---");
        //int index = 1;
        //for (int i = 2021; i > 2013; i--)
        //{
        //    DDyear.Items.Insert(index, new ListItem(i.ToString(), i.ToString()));
        //    index++;
        //}
    }
    protected void DDyear_SelectedIndexChanged(object sender, EventArgs e)
    {
        int yearno = DateTime.Now.Year;
        int monthno = DateTime.Now.Month;
        if (Convert.ToInt32(DDyear.SelectedValue.ToString()) == yearno)
        {
            DDmonth.Items.Clear();
            DateTimeFormatInfo info = DateTimeFormatInfo.GetInstance(null);
            for (int i = 1; i < monthno + 1; i++)
            {
                DDmonth.Items.Add(new ListItem(info.GetMonthName(i), i.ToString()));
            }

            DDmonth.Items.Insert(0, "-- Month --");
        }
        else
        {
            DDmonth.Items.Clear();

            DateTimeFormatInfo info = DateTimeFormatInfo.GetInstance(null);

            for (int i = 1; i < 13; i++)
            {
                DDmonth.Items.Add(new ListItem(info.GetMonthName(i), i.ToString()));

            }

            DDmonth.Items.Insert(0, "-- Month --");
        }
    }
    protected void gridview12_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        //query = query + "and po.brid='" + DDwarehouse.SelectedValue + "'";
        string query3 = " select vtin=isnull(vm.vtin,'N/A') from vendor_master vm  , purchase_order po  where po.vid=vm.vid and po.transferto = '" + DDwarehouse.SelectedValue.ToString() + "' ";
        DataTable PDPdtt = objDUT.GetDataTable(query3);

        if (e.Row.RowType == DataControlRowType.Header)
        {
            Label lbltin = (Label)e.Row.FindControl("lbltin");
            Label lblyearr = (Label)e.Row.FindControl("lblyearr");
            Label lblfromdateG = (Label)e.Row.FindControl("lblfromdateG");

            Label lbldatee = (Label)e.Row.FindControl("lbldatee");
            //Label lblquantityQSG = (Label)e.Row.FindControl("lblquantityQSG");
            //Label lblquantityQHG = (Label)e.Row.FindControl("lblquantityQHG");


            //if (PDPdtt.Rows[0]["vTIN"].ToString() > 0)
            //{
                lbltin.Text = PDPdtt.Rows[0]["vTIN"].ToString();
            //}
            //else
            //{
            //    lbltin.Text = "N/A";
            //}



            if (DDyear.SelectedIndex > 0)
            {
                lblyearr.Text = DDyear.SelectedItem.Text;
            }
            else
            {

                lblyearr.Text = "ALL";
            }

            if (DDmonth.SelectedIndex > 0)
            {
                lblfromdateG.Text = DDmonth.SelectedItem.Text;
            }
            else
            {

                lblfromdateG.Text = "ALL";
            }
            lbldatee.Text = DateTime.Now.ToString("dd/MM/yyyy");

        }
        if (e.Row.RowType == DataControlRowType.Footer)
        {
            //Label footertotalcreditPlushQHG = (Label)e.Row.FindControl("footertotalcreditPlushQHG");
            //Label footertotaldebitplushoutG = (Label)e.Row.FindControl("footertotaldebitplushoutG");
            //Label lblbalanceINminudOUTG = (Label)e.Row.FindControl("lblbalanceINminudOUTG");
            //footertotalcreditPlushQHG.Text = footertotalcreditPlushQH.Text;
            //footertotaldebitplushoutG.Text = footertotaldebitplushout.Text;
            //lblbalanceINminudOUTG.Text = lblbalanceINminudOUT.Text;
        }
    }
}