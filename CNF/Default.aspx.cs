using System.Configuration;
using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Data;
using System.Text;
using System.IO;

public partial class CNF_Default : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    DataUtility objDUT = new DataUtility();
    SqlCommand com = new SqlCommand();
    Utility objUT = new Utility();
    SqlDataAdapter da = new SqlDataAdapter();
    DataUtility_Service objDUT_grahak = new DataUtility_Service();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"];
        url = Request.Url.ToString();
        pageName = Utility.GetCurrentPagename();
        if (Session["CNF"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            bindGridInventory();
            searchInventory();
            bindorder();
            bindActiveMember();
            bindtopproducts();
            bindrecentmember();
            bindrecentmember2();
            //divPageContent.Visible = true;
            bindddl();
        }
    }

    protected void bindorder()
    {
        query = "select top 10 taxAmount=isnull(po.taxamt,0),mm.SubID,po.regno,po.RMPOID,Url=case when po.RMPOID=0 then 'PrintProductinvoice.aspx?id='+cast(po.MPOID as varchar) else 'PrintProductRinvoice.aspx?id='+cast(po.MPOID as varchar) end , po.orderno,po.invno,po.companydiscount,po.invdate,po.mpoid,po.totalbv,mm.custid as custid,mm.custname as name , mm.custmobile as mobile,(mm.custemail) as loginid,po.totalquantity,po.totaldp,po.totalbv,po.totalamount,po.orderdate,case when po.status=1 then 'Approved' when po.status=0 then 'Pending' when po.status=2 then 'Rejected' when po.status=4 then 'Partially Return' else 'Dispatched' end as status, po.invoType from customer_master  mm, product_order po where mm.custid=po.custid and po.brid=" + Session["CNF"] + " ";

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
            if (ddvalue.Trim() == "Useremail")
            {
                //query = query + "and mm.custemail='" + textvalue + "'";
                int index = textvalue.IndexOf("@");
                if (index != -1)
                {
                    query = query + "and mm.custemail='" + textvalue + "'";

                }
                else
                {
                    query = query + "and po.regno=" + objDUT_grahak.GetScalar("select regno from member_master where loginId='" + textvalue + "'").ToString() + "";
                }
            }
            if (ddvalue.Trim() == "Mobile")
            {
                query = query + "and mm.custmobile='" + textvalue + "'";
            }

        }



        // Gets a reference to a Label control that is not in a 
        // ContentPlaceHolder control
        query = query + " order by po.mpoid desc";

        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            gvlasttransaction.DataSource = dt;
            gvlasttransaction.DataBind();
        }
        else
        {
            dt.Dispose();
            gvlasttransaction.DataSource = null;
            gvlasttransaction.DataBind();
            gvlasttransaction.EmptyDataText = "No Details Available";
        }



    }
    protected void bindddl()
    {
        /// Bind Category
        ///  string str = "usp_getproduct";

        ddcategory.Items.Clear();
        DataTable dt = objDUT.GetDataTable("select distinct c.categoryname,c.categoryId from product_master p,category c,store_inventory_master BR ,branch_master bm,category_product cp where  br.brid=bm.brid and bm.franchisee=3 and BR.PID=p.pid and cp.pid=p.pid and cp.categoryid=c.categoryid");
        if (dt.Rows.Count > 0)
        {
            ddcategory.DataSource = dt;
            ddcategory.DataTextField = "categoryname";
            ddcategory.DataValueField = "categoryId";
            ddcategory.DataBind();
        }
        ddcategory.Items.Insert(0, new ListItem("-- Category --", "0"));
        dt.Dispose();
        ddwarehouse.Items.Clear();
        string wareHs = "select brid,brcode,brname=brname+' ('+brcode+')' from branch_master where BrActive=1 and parentid='" + Session["CNF"].ToString() + "'";
        DataTable dtware = objDUT.GetDataTable(wareHs);
        if (dtware.Rows.Count > 0)
        {
            ddwarehouse.DataSource = dtware;
            ddwarehouse.DataTextField = "brname";
            ddwarehouse.DataValueField = "brid";
            ddwarehouse.DataBind();
        }
        ddwarehouse.Items.Insert(0, new ListItem("--- All Store ---", "0"));
        dtware.Dispose();
    }
    protected void ddcategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        searchInventory();
    }
    protected void searchInventory()
    {

        string searchitems = "";
        int countsearchinCat = 0, countsearchInQty = 0, countsearchInPcode = 0;
        DataTable dt2 = CurrentInventory.getInventory_datatalbe(Convert.ToInt32(Session["CNF"].ToString()), 0, "");
        if (ddwarehouse.SelectedIndex > 0)
        {
            dt2.Dispose();
            dt2 = CurrentInventory.getInventory_datatalbe(Convert.ToInt32(ddwarehouse.SelectedValue), 0, "");
        }
        if (dt2.Rows.Count > 0)
        {
            DataView dvStores = new DataView(dt2);
            if (ddcategory.SelectedIndex > 0)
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
        dt2.Dispose();
    }
    protected void ddwarehouse_SelectedIndexChanged(object sender, EventArgs e)
    {
        searchInventory();
    }
    protected void txtskucode_TextChanged(object sender, EventArgs e)
    {

        searchInventory();

    }
    protected void popularorder()
    {


    }

    protected string levelmember(long regno, int count, int depts, int confstatus)
    {
        con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());

        com = new SqlCommand();
        com.CommandText = "usp_depthMember";
        com.Connection = con;
        com.CommandType = CommandType.StoredProcedure;
        com.Parameters.AddWithValue("@mregno", regno);
        com.Parameters.AddWithValue("@count", count);
        com.Parameters.AddWithValue("@depths", depts);
        com.Parameters.AddWithValue("@confstatus", confstatus);
        SqlParameter strP = new SqlParameter("@result", SqlDbType.VarChar, 4000);
        strP.Direction = ParameterDirection.Output;
        com.Parameters.Add(strP);
        con.Open();
        SqlDataReader sdr = com.ExecuteReader();
        string memb = (strP.Value.ToString());
        con.Close();
        return memb;

    }
    SqlDataReader sdr;

    protected void bindActiveMember()
    {
        if (Session["AssTO"] == "101")
        {
            query = "select top 10 M.regno,(Replace(M.Title,'-Select Title-','')+' '+M.fname+' '+M.lname) as name, M.Loginid, M.DOC from MEMBER_Master  M where and confPayno>0 and brid=" + ((User)Session["User"]).brid + " and regno>2 order by regno desc";
        }
        else
        { query = "select top 10 M.regno,(Replace(M.Title,'-Select Title-','')+' '+M.fname+' '+M.lname) as name, M.Loginid, M.DOC from MEMBER_Master M where regno>2 and confPayno>0 order by regno desc"; }
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {

        }
        else
        {
            dt.Dispose();

        }


    }




    protected void bindGridInventory()
    {
        DataTable dt = objDUT.GetDataTable("select * from Grid_Inventory");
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
    protected void image1_Click(object sender, ImageClickEventArgs e)
    {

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
        StateGrid.GridLines = GridLines.Both;
        StateGrid.HeaderStyle.Font.Bold = true;
       // enableEventValidation = "false";;
        StateGrid.RenderControl(htmltextwrtter);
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
   
    protected void bindrecentmember()
    {
        //string str = "select * from recent_member where '" + Session["CNF"] + "' in (Transferto,TransferFrom)";
        string query = "";// "select top 10 atd.Amount,head=atd.transtype,atd.Account,atd.ATID,atd.transdate,atd.Paymentmode,atd.descriptions,atd.transStatus,Ledger=atd.Account,PartyName=case when atd.Account='Vendor' then v.vname  when atd.Account='sub' then sub.CompanyName else br.brname+' ('+br.brcode+')' end from Account_Transaction_Details atd left outer join vendor_master v on atd.partyId=v.vid left outer join branch_master br on  atd.PartyId=br.brid left outer join subscription_master sub on sub.subid=atd.PartyID where atd.isActive=1     and " + Session["CNF"] + " in (PartyID,AID) order by atd.ATID desc";
        query = "select top 10 r.PONumber, TOPODate=convert(varchar(20),r.pogenerateddate,103),NoOfItems=(select count(poid) from purchase_order_details where poid=r.poid),NoofQty=(select sum(qty) from purchase_order_details where poid=r.poid),r.* from recent_Logistics r where     " + Session["CNF"] + " in (r.TransferFrom,r.Transferto) order by r.POID desc";
         
        DataTable dtt = objDUT.GetDataTable(query);
        if (dtt.Rows.Count > 0)
        {
            StateGrid.DataSource = dtt;
            StateGrid.DataBind();
        }
    }

    protected void bindrecentmember2()
    {
        //string str = "select top 5 * from recent_member where '" + Session["CNF"] + "' in (Transferto,TransferFrom)";        
        //DataTable dtt = objDUT.GetDataTable(str);
        //if (dtt.Rows.Count > 0)
        //{
        //    //GridView1.DataSource = dtt;
        //    //GridView1.DataBind();
        //}
    }


    protected void bindtopproducts()
    {
        string str = "select top 10 sum(pod.quantity) as count,pm.pname,c.categoryname  from  product_order_details pod,product_master pm, category c,category_product cp where pm.pid = pod.productid and c.categoryid = cp.categoryid and cp.pid=pm.pid group by pm.pname,c.categoryname order by sum(pod.quantity) desc";
        DataTable dtt = objDUT.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            GridView2.DataSource = dtt;
            GridView2.DataBind();
        }

    }
    protected void Recentordermore_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("DatewisesellReport.aspx");
    }
    protected void onlineselldetails_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("ReceivedOrderDetail.aspx");
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        searchInventory();
    }
    protected void imagadatasyn_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("Process.aspx");
    }
    protected void gvlasttransaction_RowCommand(object sender, GridViewCommandEventArgs e)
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
    protected void gvlasttransaction_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            ImageButton imagecancel = e.Row.FindControl("imagecancel") as ImageButton;
            ImageButton imageedit = e.Row.FindControl("imageedit") as ImageButton;
            LinkButton bbb = e.Row.FindControl("LinkButton3") as LinkButton;
            HiddenField hf = e.Row.FindControl("hf") as HiddenField;
            HiddenField hdfieldmpoid = e.Row.FindControl("hdfieldmpoid") as HiddenField;
            HiddenField hfcustid = e.Row.FindControl("hfcustid") as HiddenField;
            HiddenField dhsubcriptionid = e.Row.FindControl("dhsubcriptionid") as HiddenField;
            Label lblagentid = e.Row.FindControl("lblagentid") as Label;
            Label lblinvoicedate = e.Row.FindControl("lblinvoicedate") as Label;
            Label lblorder = e.Row.FindControl("lblorderno") as Label;
            Label lblRmpoid = e.Row.FindControl("lblRmpoid") as Label;
            HtmlAnchor anchorInvoice = e.Row.FindControl("anchorInvoice") as HtmlAnchor;
            DateTime InvoiceDate = dateformat(lblinvoicedate.Text);
            DateTime Currentdate = IndianTime.GetIndianTime();
            int SettingDays = Convert.ToInt32(objDUT.GetScalar("select pslimits from product_settings where pscaption='InvoiceCancel'").ToString());
            int days = (Currentdate - InvoiceDate).Days;

            if (bbb.Text == "Approved" || bbb.Text == "Partially Return")
            {
                bbb.ForeColor = System.Drawing.Color.Green;
                bbb.Enabled = false;
                imageedit.Visible = true;
                if (SettingDays > days)
                {
                    anchorInvoice.Attributes["rel"] = "gb_page_center[1000,800]";
                    anchorInvoice.Attributes["href"] = "reverseINVOICE.aspx?id=" + hdfieldmpoid.Value;
                    // Check it is reverse In voice
                    int countItsReverse = Convert.ToInt32(lblRmpoid.Text);
                    if (countItsReverse > 0)
                    {
                        anchorInvoice.Attributes.Clear();
                        imageedit.Enabled = false;
                        anchorInvoice.Attributes["onclick"] = "javascript:return alert('Sorry this Order can not edit !');";
                    }
                }
                else
                {
                    anchorInvoice.Attributes["onclick"] = "javascript:return alert('Sorry this Order can not edit !');";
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


            if (bbb.Text == "Pending")
            {
                imagecancel.Visible = true;
                bbb.Enabled = true;
                bbb.ForeColor = System.Drawing.Color.Red;
            }
            int SUBID = Convert.ToInt32(dhsubcriptionid.Value);
            if (SUBID == 2)
            {
                //Grahak Power SUBID=1 by using Custid>>SubID(Custumer_master), LoginID >> regno(Product_order (regno))
                // lblDistributortype.Text = "Distributor ID";
                lblagentid.Text = "";// objUT.GetLoginId_grahak(Convert.ToInt64(hf.Value)).ToString();
            }
            else if (SUBID == 1)
            {
                //MFA Retails SUBID=2
                // lblDistributortype.Text = "Customer Email";
                lblagentid.Text = objDUT.GetScalar("select custemail from customer_master where custid=" + hfcustid.Value + "").ToString();// objut.GetLoginId_grahak(Convert.ToInt64(hf.Value)).ToString();
            }
            else
            {
                //Golden Marketing SUBID=3 using Custid>>SubID(Custumer_master), LoginID >> regno(Product_order (regno))
                // lblDistributortype.Text = "MFA ID";
                lblagentid.Text = "N/A";
            }
        }
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
}
