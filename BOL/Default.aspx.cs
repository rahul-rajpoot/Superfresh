using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Reflection;
using System.Collections;
using AjaxControlToolkit;
using System.Collections;
using System.Collections.Specialized;
using System.Web.Services;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Text;
using System.Net.Mail;
using System.Configuration;
using System.Globalization;
using System.Text.RegularExpressions;
using System.Web.UI.WebControls;
using System.Web.Security;
using System.Web.UI.HtmlControls;
using System.Configuration;

using System.Security.Cryptography;
using System.IO;
using AdminCurrency;

public partial class _Default : System.Web.UI.Page
{
    string query = string.Empty;
    DataUtility objDUT = new DataUtility();
    // DataUtility_Service objDUT_grahak = new DataUtility_Service();
    Utility objut = new Utility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LOGID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            bindorder();
            //  // bindrecentmember();
            bindPOpending();
           // bindtopproducts();
            bindGridInventory();
            bindddl();
        }
    }
    protected void bindGridInventory()
    {
        DataTable dt = getSellerData.getInventory_datatalbe(Convert.ToInt32(2), 0, "");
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
        DataTable dt = getSellerData.GetStoreData(0,2,0);
        if (dt.Rows.Count > 0)
        {
            ddwarehouse.DataSource = dt;
            ddwarehouse.DataTextField = "BRNAME";
            ddwarehouse.DataValueField = "BRID";
            ddwarehouse.DataBind();
            ddwarehouse.Items.Insert(0, new ListItem("-- Select --", ""));
        }

    }

    protected void bindorder()
    {
        query = "select top 8 r.PONumber, TOPODate=convert(varchar(20),r.pogenerateddate,103),NoOfItems=(select count(poid) from purchase_order_details where poid=r.poid),NoofQty=(select sum(qty) from purchase_order_details where poid=r.poid),r.* from recent_Logistics r where r.vid=0 order by r.POID desc";
         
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
    public override void VerifyRenderingInServerForm(Control control)
    {
        /* Confirms that an HtmlForm control is rendered for the specified ASP.NET
           server control at run time. */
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
        GridView3.GridLines = GridLines.Both;
        GridView3.HeaderStyle.Font.Bold = true;
        GridView3.RenderControl(htmltextwrtter);
        Response.Write(strwritter.ToString());
        Response.End();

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
    
    protected void bindPOpending()
    {

        string str = "select top 5 p.POID,p.PONUmber,p.qty,p.poGeneratedDate,p.podate,FmName=brF.brname+' '+(brF.Brcode),o.sstatus from purchase_order p, orderstatus_master o,branch_master brF where p.postatus=o.id and brF.brid=p.TransferFrom and   p.Postatus in (select id from  orderstatus_master where oCaption  in ('Shipped','Dispatched') and WHActive=1)  order by p.poid desc ";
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
 
    protected void ddcategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        searchInventory();
    }
    protected void searchInventory()
    {
        string searchitems = "";
        int countsearchinCat = 0, countsearchInQty = 0, countsearchInPcode = 0;

        DataTable dt2 = getSellerData.getInventory_datatalbe(int.Parse(ddwarehouse.SelectedValue), 0, "");

        if (dt2.Rows.Count > 0)
        {
            DataView dvStores = new DataView(dt2);
            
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
            //if (ddwarehouse.SelectedIndex > 0)
            //{
            //    searchitems = searchitems + " BRID=" + ddwarehouse.SelectedValue + "";
            //}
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
        Response.Redirect("Logistics.aspx");
    }
    protected void GridView3_RowDataBound(object sender, GridViewRowEventArgs e)
    {
       
    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
       
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("top_selling_products.aspx");
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        searchInventory();
    }



    protected void gvLastTransaction_RowDataBound(object sender, System.Web.UI.WebControls.GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            HtmlAnchor anchorDetailsofAmount = (HtmlAnchor)e.Row.FindControl("anchorDetailsofAmount");
            Label lblAmountDetails = (Label)e.Row.FindControl("lblAmountDetails");
            anchorDetailsofAmount.Attributes["bubbletooltip"] = lblAmountDetails.Text;
        }
    }
}