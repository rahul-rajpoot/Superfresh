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

public partial class HO_Logistics : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LOGID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
            if (!IsPostBack)
            {
                txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
                txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());


                bindcnf();
                //dstatus();

                //string query = "select TOPODate=convert(varchar(20),pogenerateddate,103),* from recent_Logistics where vid=0";
                string query = "select TOPODate=convert(varchar(20),r.pogenerateddate,103),NoOfItems=(select count(poid) from purchase_order_details where poid=r.poid),NoofQty=(select sum(qty) from purchase_order_details where poid=r.poid),r.* from recent_Logistics r  where r.vid=0 and r.poid in (select POID from purchase_order where isnull(Requisitioner,0)=0)";
                if (Request.QueryString.Count > 0)
                {
                    query = query + " and transferto=" + Request.QueryString[0].ToString() + " and transferfrom=" + Request.QueryString[0].ToString() + " order by poid desc";
                }

                if (txtfromdate.Text != "" && txttodate.Text != "")
                {
                    DateTime fromdate = dateformat(txtfromdate.Text.Trim());
                    DateTime todate = dateformat(txttodate.Text.Trim());

                    if (fromdate > todate)
                    {
                        lblresult.Text = "From date cannot be greater than todate";
                        lblresult.ForeColor = System.Drawing.Color.Red;
                        imgexcel.Visible = false;
                        return;
                    }

                    todate = todate.AddDays(1);

                    query = query + " " + " and pogenerateddate between '" + fromdate + "' and  '" + todate + "'";

                }

                query = query + " order by vid desc";


                ViewState["query"] = query;
                if (ImageButton1.Visible == true && Repeater1.Visible == true)
                {
                    FillGrid(query);
                    imgexcel.Visible = true;
                }
            }
    }


    /*************************************************************************productlist*********************************************************************************************/

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]

    public static List<string> getponumberlist(string prefixText, int count, string contextKey)
    {
        List<string> ponumber = new List<string>();
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select top 10 ponumber from purchase_order where ponumber like + '%'  + @SearchText + '%' order by poid";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                //cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.mrp order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();

                List<string> PO = new List<string>();

                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        PO.Add(sdr["ponumber"].ToString());
                    }
                }
                conn.Close();
                return PO;
            }
        }

    }


    private void bindcnf()
    {
        string query = "select brid,name=brname+'('+brcode+')' from branch_master where franchisee=3 and bractive=1 order by brname";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddlcnf.DataSource = dt;
            ddlcnf.DataTextField = "name";
            ddlcnf.DataValueField = "brid";
            ddlcnf.DataBind();
            ddlcnf.Items.Insert(0, new ListItem("--C&F--"));
            ddlFanchisee.Items.Insert(0, new ListItem("--Franchisee--"));
            ddlStockPoint.Items.Insert(0, new ListItem("--Stock Point--"));

        }
    }
 
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

   
   
   
    
    protected void ImageButton4_Click(object sender, ImageClickEventArgs e)
    {
        ddlcnf.SelectedIndex = 0;
        txtfromdate.Text = "";
        txttodate.Text = "";
    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        try
        {

            //GridViewExportUtil.Export("DatewiseSellReport_List.xls", Repeater1);
            Response.AddHeader("content-disposition", "attachment;filename=RepeaterExport.xls");
            Response.Charset = "";
            Response.ContentType = "application/vnd.ms-excel";
            StringWriter sw = new StringWriter();
            HtmlTextWriter htw = new HtmlTextWriter(sw);
            Repeater1.RenderControl(htw);
            Response.Output.Write(sw.ToString());
            Response.Flush();
            Response.End();
            
        }
        catch (Exception ex)
        {
            lblresult.Text = ex.Message;
        }
    }
    protected void FillGrid(string q)
    {
        DataTable dt = objDUT.GetDataTable(q);
        if (dt.Rows.Count > 0)
        {
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
            //gridview.DataSource = dt;
            //gridview.DataBind();
            Repeater1.Visible = true;
            lblresult.Visible= false;

        }
        else
        {

            lblresult.Text = "No Records Found For Selected Parameter";
            lblresult.ForeColor = Color.Red;
            Repeater1.Visible = false;
            imgexcel.Visible = false;

        }
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        if (txtponumber.Text == "")
        {
            //string str = "select TOPODate=convert(varchar(20),pogenerateddate,103),* from recent_Logistics po where vid=0";
            string str = "select TOPODate=convert(varchar(20),r.pogenerateddate,103),NoOfItems=(select count(poid) from purchase_order_details where poid=r.poid),NoofQty=(select sum(qty) from purchase_order_details where poid=r.poid),r.* from recent_Logistics r where r.vid=0";
            if (txtfromdate.Text != "" && txttodate.Text != "")
            {
                DateTime fromdate = dateformat(txtfromdate.Text.Trim());
                DateTime todate = dateformat(txttodate.Text.Trim());

                if (fromdate > todate)
                {
                    lblresult.Text = "From date cannot be greater than todate";
                    lblresult.ForeColor = System.Drawing.Color.Red;
                    imgexcel.Visible = false;
                    return;
                }
                todate = todate.AddDays(1);

                str = str + " and pogenerateddate between '" + fromdate + "' and  '" + todate + "'";
            }
            if (ddlcnf.SelectedIndex > 0 && ddlFanchisee.SelectedIndex == 0 && ddlStockPoint.SelectedIndex == 0)
            {
                str = str + " and '" + ddlcnf.SelectedValue + "' in (transferto,TransferFrom)";
                if (ddlstatus.SelectedIndex != 0)
                {
                    //str = str + " and po.postatus = '" + ddlstatus.SelectedValue + "'";
                }
            }




            else if (ddlcnf.SelectedIndex > 0 && ddlFanchisee.SelectedIndex > 0 && ddlStockPoint.SelectedIndex > 0)
            {

                str = str + "and transferto = '" + ddlStockPoint.SelectedValue + "'and TransferFrom='" + ddlFanchisee.SelectedValue + "'";
            }
            else if (ddlcnf.SelectedIndex > 0 && ddlFanchisee.SelectedIndex > 0 && ddlStockPoint.SelectedIndex == 0)
            {
                str = str + "and transferto = '" + ddlFanchisee.SelectedValue + "'and TransferFrom='" + ddlcnf.SelectedValue + "'";
            }


            if (ddlstatus.SelectedIndex != 0)
            {
                //str = str + " " + " and po.postatus = '" + ddlstatus.SelectedValue + "'";
            }

            str = str + "order by poid desc";
            FillGrid(str);
        }



        else
        {
            //string[] sr22;
            //sr22 = txtponumber.Text.Trim().Split('|');
            //string ponumber = sr22[0].ToString();
            //string str = "select * from recent_logistics where PONumber='"+txtponumber.Text+"'";
            string str = "select r.PONumber, TOPODate=convert(varchar(20),r.pogenerateddate,103),NoOfItems=(select count(poid) from purchase_order_details where poid=r.poid),NoofQty=(select sum(qty) from purchase_order_details where poid=r.poid),r.* from recent_Logistics r where r.vid=0 and r.PONumber='" + txtponumber.Text + "'";

            DataTable dt = objDUT.GetDataTable(str);
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
        txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
        ddlcnf.SelectedIndex = 0;
        ddlFanchisee.SelectedIndex = 0;
        ddlStockPoint.SelectedIndex = 0;
        ddlstatus.SelectedIndex = 0;
        lblresult.Visible = false;
    }
    protected void ddlpdpsell_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlcnf.SelectedIndex > 0)
        {
            ddlFanchisee.Items.Clear();
            DataTable dt_mallF =objDUT.GetDataTable("select brid,brname=brname+'('+brcode+')' from branch_master where bractive=1 and franchisee=1 and Parentid=" + ddlcnf.SelectedValue + " and isdeleted=0 order by brname");
            if (dt_mallF.Rows.Count > 0)
            {
                ddlFanchisee.DataSource = dt_mallF;
                ddlFanchisee.DataTextField = "brname";
                ddlFanchisee.DataValueField = "brid";
                ddlFanchisee.DataBind();
            }
            ddlFanchisee.Items.Insert(0, new ListItem("---- Franchisee ----", "0"));
            //dstatus();
        }
    }
    protected void ddlFanchisee_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlFanchisee.SelectedIndex > 0)
        {
            ddlStockPoint.Items.Clear();
            DataTable dt_mallST =objDUT.GetDataTable("select brid,brname=brname+'('+brcode+')' from branch_master where bractive=1 and franchisee=4 and Parentid=" + ddlFanchisee.SelectedValue + " and isdeleted=0 order by brname");
            if (dt_mallST.Rows.Count > 0)
            {
                ddlStockPoint.DataSource = dt_mallST;
                ddlStockPoint.DataTextField = "brname";
                ddlStockPoint.DataValueField = "brid";
                ddlStockPoint.DataBind();
            }
            ddlStockPoint.Items.Insert(0, new ListItem("---- Stock Point ----", "0"));
            //dstatus();
        }

    }
    protected void Repeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblAmountDetails = (Label)e.Item.FindControl("lblAmountDetails");
            HtmlAnchor anchorDetailsofAmount = (HtmlAnchor)e.Item.FindControl("anchorDetailsofAmount");
            anchorDetailsofAmount.Attributes["bubbletooltip"] = lblAmountDetails.Text;
        }
    }
}