using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.Web.UI.HtmlControls;
using System.IO;
public partial class BO_Default : System.Web.UI.Page
{
    string query = string.Empty;
    DataUtility objDUT = new DataUtility();
   // DataUtility_Service objDUT_grahak = new DataUtility_Service();
    Utility objut = new Utility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["BFID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            bindorder();
         //  // bindrecentmember();
            bindPOpending();
            bindtopproducts();
            bindGridInventory();
            bindddl();
        }
    }
    protected void bindGridInventory()
    {
        DataTable dt = getSellerData.getInventory_datatalbe(Convert.ToInt32(Session["BFID"].ToString()), 0, "");
        if (dt.Rows.Count > 0)
        {
            GridView3.DataSource = dt;
            GridView3.DataBind();
        }
        else
        {
            GridView3.DataSource = null;
            GridView3.DataBind();
        }
    }
    protected void bindddl()
    {
        /// Bind Category
        ///  string str = "usp_getproduct";

        DataTable dt = objDUT.GetDataTable(@"select distinct c.categoryname,c.categoryId from category_product p,category c,store_inventory_master BR ,branch_master bm where  br.brid=bm.brid and bm.franchisee=0 and BR.PID=p.pid and p.categoryId=c.categoryId  and BR.BRID=" + Session["BFID"].ToString() + " ");
        if (dt.Rows.Count > 0)
        {
            ddcategory.DataSource = dt;
            ddcategory.DataTextField = "categoryname";
            ddcategory.DataValueField = "categoryId";
            ddcategory.DataBind();
            ddcategory.Items.Insert(0, new ListItem("-- Select --",""));
        }
        
    }
    public override void VerifyRenderingInServerForm(Control control)
    {
        //required to avoid the runtime error "  
        //Control 'GridView1' of type 'GridView' must be placed inside a form tag with runat=server."  
    }
    private void ExportGridToExcel()
    {
        Response.Clear();
        Response.Buffer = true;
        Response.ClearContent();
        Response.ClearHeaders();
        Response.Charset = "";
        string FileName = "Logistics" + DateTime.Now + ".xls";
        StringWriter strwritter = new StringWriter();
        HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);
        Response.Cache.SetCacheability(HttpCacheability.NoCache);
        Response.ContentType = "application/vnd.ms-excel";
        Response.AddHeader("Content-Disposition", "attachment;filename=" + FileName);
        gvLastTransaction.GridLines = GridLines.Both;
        gvLastTransaction.HeaderStyle.Font.Bold = true;
        // enableEventValidation = "false";;
        gvLastTransaction.RenderControl(htmltextwrtter);
        Response.Write(strwritter.ToString());
        Response.End();

    }
    protected void btnExport_Click(object sender, EventArgs e)
    {
        ExportGridToExcel();

    }
    protected void topselling_Click(object sender, EventArgs e)
    {
        Response.Clear();
        Response.Buffer = true;
        Response.ClearContent();
        Response.ClearHeaders();
        Response.Charset = "";
        string FileName = "Selling Prouducts" + DateTime.Now + ".xls";
        StringWriter strwritter = new StringWriter();
        HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);
        Response.Cache.SetCacheability(HttpCacheability.NoCache);
        Response.ContentType = "application/vnd.ms-excel";
        Response.AddHeader("Content-Disposition", "attachment;filename=" + FileName);
        GridView2.GridLines = GridLines.Both;
        GridView2.HeaderStyle.Font.Bold = true;
        // enableEventValidation = "false";;
        GridView2.RenderControl(htmltextwrtter);
        Response.Write(strwritter.ToString());
        Response.End();

    }
    protected void Inventory_Click(object sender, EventArgs e)
    {
        Response.Clear();
        Response.Buffer = true;
        Response.ClearContent();
        Response.ClearHeaders();
        Response.Charset = "";
        string FileName = "Inventory" + DateTime.Now + ".xls";
        StringWriter strwritter = new StringWriter();
        HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);

        Response.Cache.SetCacheability(HttpCacheability.NoCache);
        Response.ContentType = "application/vnd.ms-excel";
        Response.AddHeader("Content-Disposition", "attachment;filename=" + FileName);



        //StringBuilder sb = new StringBuilder(StringWriter.ToString());
        //sb = sb.Replace("</table>", "<tr><td>Column1</td><td>Column2</td></tr></table>");

        //Response.Write(sb);



        GridView3.GridLines = GridLines.Both;
        GridView3.HeaderStyle.Font.Bold = true;
        GridView3.RenderControl(htmltextwrtter);
        Response.Write(strwritter.ToString());
        Response.End();

    }

    protected void bindorder()
    {
        query = "select top 5 POstatus=po.status,po.TotalAmount,City=mm.oCity, Url='PrintProductInvoice.aspx?id='+cast(po.mpoid as varchar)+'&n=I',UrlO='PrintProductInvoice.aspx?id='+cast(po.mpoid as varchar)+'&n=O',taxAmount=isnull(po.taxamt,0),po.regno,po.Semail,  po.orderno,invno=isnull(po.invno,'N/A'),po.companydiscount,po.invdate,po.mpoid,po.totalbv,mm.LoginID as custid,mm.fName+' '+mm.lName as name , mm.mobile as mobile,(mm.LoginID) as loginid,po.totalquantity,po.totaldp,po.totalbv,po.totalamount,po.orderdate,case when po.status=1 then 'Approved' when po.status=0 then 'Pending' when po.status=2 then 'Rejected' when po.status=5 then 'Partially Return' else 'Dispatched' end as status, po.invoType from member_master  mm, product_order po where mm.regno=po.regno and po.brid=" + Session["BFID"] + " ";

        string ddvalue = Request.QueryString["id"];
        string textvalue = Request.QueryString["text"];

        if (textvalue != null)
        {

            if (ddvalue.Trim() == "Invoice")
            {
                query = query + "and po.invno='" + textvalue + "'";
            }
            if (ddvalue.Trim() == "Order")
            {
                query = query + "and po.orderno='" + textvalue + "'";
            }
            if (ddvalue.Trim() == "UID")
            {
                //query = query + "and mm.custemail='" + textvalue + "'";
                int index = textvalue.IndexOf("@");
                if (index != -1)
                {
                    query = query + "and mm.Semail='" + textvalue + "'";

                }
                else
                {
                    query = query + "and mm.LoginID='" + textvalue + "'";
                }
            }
            if (ddvalue.Trim() == "Mobile")
            {
                query = query + "and mm.mobile='" + textvalue + "'";
            }

        }



        // Gets a reference to a Label control that is not in a 
        // ContentPlaceHolder control
        query = query + " order by po.mpoid desc";

        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            gvLastTransaction.DataSource = dt;
            gvLastTransaction.DataBind();
        }
        else
        {
            dt.Dispose();
            gvLastTransaction.DataSource = null;
            gvLastTransaction.DataBind();
            gvLastTransaction.EmptyDataText = "No Details Available";
        }



    }

    protected void gvLastTransaction_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        string commandName = e.CommandName;
        string commandArgrument = e.CommandArgument.ToString();
        if (commandName == "confirm")
        {
           // Response.Redirect("confirmpayment.aspx?id=" + commandArgrument);
        }
        if (commandName == "cancel")
        {
           // Response.Redirect("confirmpayment.aspx?id=" + commandArgrument);
        }
        if (commandName == "edit")
        {

           // Response.Redirect("reverseINVOICE.aspx?id=" + commandArgrument);
        }
      
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void gvLastTransaction_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            ImageButton imagecancel = e.Row.FindControl("imagecancel") as ImageButton;
            ImageButton imageedit = e.Row.FindControl("imageedit") as ImageButton;
            LinkButton bbb = e.Row.FindControl("LinkButton3") as LinkButton;
            HiddenField hf = e.Row.FindControl("hf") as HiddenField;
            HiddenField HFStatus = e.Row.FindControl("HFStatus") as HiddenField;
            HiddenField hdfieldmpoid = e.Row.FindControl("hdfieldmpoid") as HiddenField;
            HiddenField hfcustid = e.Row.FindControl("hfcustid") as HiddenField;
            HiddenField dhsubcriptionid = e.Row.FindControl("dhsubcriptionid") as HiddenField;
            Label lblagentid = e.Row.FindControl("lblagentid") as Label;
            Label lblinvoicedate = e.Row.FindControl("lblinvoicedate") as Label;
            Label lblorder = e.Row.FindControl("lblorderno") as Label;
            Label lblRmpoid = e.Row.FindControl("lblRmpoid") as Label;
            HtmlAnchor anchorInvoice = e.Row.FindControl("anchorInvoice") as HtmlAnchor;
            //DateTime InvoiceDate = dateformat(lblinvoicedate.Text);
            //DateTime Currentdate = IndianTime.GetIndianTime();
            int SettingDays = Convert.ToInt32(objDUT.GetScalar("select pslimits from product_settings where pscaption='InvoiceCancel'").ToString());
            int days = 15;// (Currentdate - InvoiceDate).Days;

            if (bbb.Text == "Approved" || bbb.Text == "Partially Return")
            {  
                bbb.ForeColor = System.Drawing.Color.Green;
                bbb.Enabled = false;
                imageedit.Visible = true;
                if (SettingDays>days )
                {
                    anchorInvoice.Attributes["rel"] = "gb_page_center[1100,850]";
                    anchorInvoice.Attributes["href"] = "BillingForm.aspx?id=" + hdfieldmpoid.Value;
                    // Check it is reverse In voice
                    //int countItsReverse = Convert.ToInt32(lblRmpoid.Text);
                    //if (countItsReverse > 0)
                    //{
                    //    anchorInvoice.Attributes.Clear();
                    //    imageedit.Enabled = false;
                    //    anchorInvoice.Attributes["onclick"] = "javascript:return alert('Sorry this Order can not edit !');";
                    //}
                }
                else
                {
                    //anchorInvoice.Attributes["onclick"] = "javascript:return alert('Sorry this Order can not edit !');";
                }
            }
            if (bbb.Text == "Rejected")
            {
                bbb.ForeColor = System.Drawing.Color.Gray;
                bbb.Enabled = false;
            }
            if (bbb.Text == "Partially Return")
            {
                bbb.ForeColor = System.Drawing.Color.Brown;
                bbb.Enabled = false;
            }


            //if (bbb.Text == "Pending")
            //{
            //    imagecancel.Visible = true;
            //    //bbb.Enabled = true;
            //    bbb.ForeColor = System.Drawing.Color.Red;
            //}
            if (Convert.ToInt32(HFStatus.Value) == 0)
            {
                imagecancel.Visible = true;
                anchorInvoice.Attributes["rel"] = "gb_page_center[1100,850]";
                anchorInvoice.Attributes["href"] = "BillingForm.aspx?id=" + hdfieldmpoid.Value;
                anchorInvoice.Attributes["title"] = "Edit Order";
                imageedit.Enabled = true;
                imageedit.ToolTip = "Edit Order";
            }
            else
            {
                anchorInvoice.Attributes.Clear();
                imageedit.ToolTip = "Edit Invoice";
                imageedit.Enabled = false;
            }
            


        }
    }

    protected void bindPOpending()
    {

        string str = "select p.POID,p.PONUmber,p.qty,p.poGeneratedDate,p.podate,FmName=brF.brname+' '+(brF.Brcode),o.sstatus from purchase_order p, orderstatus_master o,branch_master brF where p.postatus=o.id and brF.brid=p.TransferFrom and   p.Postatus in (select id from  orderstatus_master where oCaption not in ('reject','received') and WHActive=1) and brF.brid="+Session["BFID"].ToString()+"";
        DataTable dtt = objDUT.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            GridView1.DataSource = dtt;
            GridView1.DataBind();
        }
        else
        {
            GridView1.DataSource = null;
            GridView1.DataBind();
        }

    }

    protected void bindtopproducts()
    {
        string str = @"select top 5 sum(pod.quantity) as count,pm.pcode,pm.pname  from  product_order_details pod,product_master pm, product_order po,branch_master bm
                       where po.mpoid=pod.mpoid and  po.brid=bm.brid and pm.pid = pod.productid and  po.brid=" + Session["BFID"] + "   group by pm.pname ,pm.pcode order by sum(pod.quantity) desc";
        DataTable dtt = objDUT.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            GridView2.DataSource = dtt;
            GridView2.DataBind();
        }
        else
        {
            GridView2.DataSource = null;
            GridView2.DataBind();
        }

    }

    protected void ddcategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        searchInventory();
    }
    protected void searchInventory()
    {
        string searchitems = "";
        int countsearchinCat = 0, countsearchInQty = 0, countsearchInPcode = 0;
        DataTable dt2 = getSellerData.getInventory_datatalbe(Convert.ToInt32(Session["BFID"].ToString()), 0, "");
      
        if (dt2.Rows.Count > 0)
        {
            DataView dvStores = new DataView(dt2);
            if (ddcategory.SelectedIndex > 0 )
            {
                if (countsearchInQty == 1 || countsearchInPcode == 1)
                {
                    searchitems = searchitems + " and Pcat = " + ddcategory.SelectedValue + "";
                }
                else
                {
                    searchitems = searchitems + " Pcat = " + ddcategory.SelectedValue + "";
                }
                countsearchinCat = 1;
               // dvStores.RowFilter = "Pcat = " + ddcategory.SelectedValue + " and ";

               // GridView3.DataSource = dvStores;
               // GridView3.DataBind();
            }
            if (ddqty.SelectedIndex > 0)
            {
                if (ddqty.SelectedValue == "Reorder")
                {
                    if (countsearchinCat == 1 || countsearchInPcode==1)
                    {
                        searchitems = searchitems + " and PDP_reorder_qty >= QuantityInStock";
                    }
                    else
                    {
                        searchitems = searchitems + "PDP_reorder_qty >= QuantityInStock";
                    }
                    countsearchInQty = 1;
                  
                }
                if (ddqty.SelectedValue == "Min")
                {
                    if (countsearchinCat == 1 || countsearchInPcode == 1)
                    {
                        searchitems = searchitems + " and PDP_reorder_qty >= QuantityInStock";
                    }
                    else
                    {
                        searchitems = searchitems + " PDP_reorder_qty >= QuantityInStock";
                    }
                   
                    countsearchInQty = 1;
                   
                }
                if (ddqty.SelectedValue == "Max")
                {
                    if (countsearchinCat == 1 || countsearchInPcode == 1)
                    {
                        searchitems = searchitems + " and PDP_reorder_qty  <= QuantityInStock";
                    }
                    else
                    {
                        searchitems = searchitems + " PDP_reorder_qty  <= QuantityInStock";
                    }
                    countsearchInQty = 1;
                
                }
                
                //GridView3.DataSource = dvStores;
                //GridView3.DataBind();
            }
            if (txtskucode.Text != "")
            {
                if (countsearchinCat == 1 || countsearchInQty == 1)
                {
                    searchitems = searchitems + " and PCode like '%" + txtskucode.Text + "%' or Pname like '%" + txtskucode.Text + "%' or BRName like '%" + txtskucode.Text + "%' or CategoryName like '%" + txtskucode.Text + "%' or ScatName like '%" + txtskucode.Text + "%' or ScatName like '%" + txtskucode.Text + "%' ";
                }
                else
                {
                    searchitems = searchitems + " PCode like '%" + txtskucode.Text + "%' or Pname like '%" + txtskucode.Text + "%' or BRName like '%" + txtskucode.Text + "%' or CategoryName like '%" + txtskucode.Text + "%' or ScatName like '%" + txtskucode.Text + "%' or ScatName like '%" + txtskucode.Text + "%' ";

                }
                countsearchInPcode = 1;
            }
            dvStores.RowFilter = searchitems;
            GridView3.DataSource = dvStores;
            GridView3.DataBind();
        }   

    }
    protected void ddqty_SelectedIndexChanged(object sender, EventArgs e)
    {
        searchInventory();
    }
   
    protected void Recentordermore_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("SalesReport.aspx");
    }
    protected void GridView3_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        //foreach (GridViewRow a in GridView3.Rows)
        //{

        //    HyperLink lblqtyInstock = a.FindControl("lblqtyInstock") as HyperLink;
        //    HyperLink lblqtyQtyInhand = a.FindControl("lblqtyQtyInhand") as HyperLink;
        //    HyperLink lblpandingstock = a.FindControl("lblpandingstock") as HyperLink;
        //    HiddenField hfpid = a.FindControl("hfpid") as HiddenField;

        //    int qtyhand = CurrentInventory.getInventory(Convert.ToInt32(Session["BFID"]), Convert.ToInt32(hfpid.Value), "QuantityInHand");
        //    lblqtyQtyInhand.Text = Convert.ToString(qtyhand);
        //    int qtyStock = CurrentInventory.getInventory(Convert.ToInt32(Session["BFID"]), Convert.ToInt32(hfpid.Value), "QuantityInStock");
        //    lblqtyInstock.Text = Convert.ToString(qtyStock);
        //    if (qtyStock == 0)
        //    {
        //        a.Attributes["bgcolor"] = "#EA7676";
        //    }
        //    int pandingStock = CurrentInventory.getInventory(Convert.ToInt32(Session["BFID"]), Convert.ToInt32(hfpid.Value), "QuantityOnorder");
        //    lblqtyInstock.Text = Convert.ToString(pandingStock);
        //}
    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
       /* foreach (GridViewRow a in GridView1.Rows)
        {

            HiddenField hdpoid = a.FindControl("hdpoid") as HiddenField;
            Label lblorderno = a.FindControl("lblorderno") as Label;
           // DataTable dt = objDUT.GetDataTable("select ");

        }*/
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("top_selling_products.aspx");       
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        searchInventory();
    }
}