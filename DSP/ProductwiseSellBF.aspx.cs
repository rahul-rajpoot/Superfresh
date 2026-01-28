using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Text;
using System.IO;
using System.Collections.Generic;
using System.Data.SqlClient;

public partial class HO_ProductwiseSellBF : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    Utility objUT = new Utility();
    string StrQuery;
    long regNo;
    int count = 0, srno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["FRID"] != null)
        {
            hf_session.Value = Convert.ToString(Session["FRID"]);
        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            BindCategory();
            BindCommodity();
        }
    }
    
    private void BindCategory()
    {
        ddlcat.Items.Clear();
        string query = "select categoryid,categoryname from category where active=1 order by categoryname";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddlcat.DataSource = dt;
            ddlcat.DataTextField = "categoryname";
            ddlcat.DataValueField = "categoryid";
            ddlcat.DataBind();
        }
        ddlcat.Items.Insert(0, new ListItem("---- Category ----", "-1"));
    }
    private void BindCommodity()
    {
        ddlcommodity.Items.Clear();
        string query = "select c.comoid,c.commodityname from commodity_master c,product_master p where p.commodity_id=c.comoid and c.isactive=1 group by c.comoid,c.commodityname order by c.commodityname";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddlcommodity.DataSource = dt;
            ddlcommodity.DataTextField = "commodityname";
            ddlcommodity.DataValueField = "comoid";
            ddlcommodity.DataBind();
        }
        ddlcommodity.Items.Insert(0, new ListItem("---- Commodity ----","0"));
    }
   
    string query = "";
    protected void bindorder()
    {
        //query = "select com.commodityname,p.pcode,p.pname,cat.categoryID, pod.productID, cat.categoryname, DIDCID='',Url=case when po.RMPOID=0 then 'PrintProductinvoice.aspx?id='+cast(po.MPOID as varchar) else 'PrintProductRinvoice.aspx?id='+cast(po.MPOID as varchar) end,po.orderno,po.orderdate,po.Saddress,Smail=po.Semail,(po.SName)as Sname,Sphone=po.SPhone,SPincode=po.spincode,cm.subid,cm.custid,po.brid,po.regno,po.mpoid,pdpmall=b.brcode,cm.custemail,cm.custmobile,points=po.totalbv,offerprice=po.totaldp,po.discount as TotalDiscount,taxvalue='0.00',pod.quantity,case when po.status=1 then po.invNo when po.status=0 then 'Pending' when po.status=2 then 'Rejected' else 'Dispatched' end as Invoice,case when isnull(convert(varchar(30),po.invdate,103),'')='' then 'N/A' else convert(varchar(30),po.invdate,103) end as InvoiceDate,po.status ,Address='Store Name: '+b.brname,Address2=b.braddress,Address1=(c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode)  from product_order po , product_order_details pod,product_master p, customer_master cm,branch_master b,state s,city c ,district d,category cat,commodity_master com where pod.mpoid=po.mpoid and pod.productId=p.pid and s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid=po.brid  and cm.custid=po.custid and p.subcat=cat.categoryid and po.status=1 and p.pactive=1 and com.comoid=p.commodity_id and b.brid='" + Convert.ToString(Session["FRID"]) + "'";
        query = "select cm.custMobile,cm.custid,cm.subid,p.pcode,p.pname,cat.categoryID,com.commodityname, pod.productID, cat.categoryname, DIDCID='',Url=case when po.RMPOID=0 then 'PrintProductinvoice.aspx?id='+cast(po.MPOID as varchar) else 'PrintProductRinvoice.aspx?id='+cast(po.MPOID as varchar) end,po.orderno,po.orderdate,po.Saddress,Smail=po.Semail,(po.SName)as Sname,Sphone=po.SPhone,SPincode=po.spincode,po.brid,po.regno,po.mpoid,pdpmall=b.brcode,points=po.totalbv,offerprice=po.totaldp,po.discount as TotalDiscount,taxvalue='0.00',pod.quantity,case when po.status=1 then po.invNo when po.status=0 then 'Pending' when po.status=2 then 'Rejected' else 'Dispatched' end as Invoice,case when isnull(convert(varchar(30),po.invdate,103),'')='' then 'N/A' else convert(varchar(30),po.invdate,103) end as InvoiceDate,po.status ,Address='PDP (B) Name: '+b.brname,Address2=b.braddress from product_order po , product_order_details pod,product_master p,branch_master b,customer_master cm,category cat,commodity_master com  where po.mpoid=pod.mpoid and pod.productId=p.pid and b.brid=po.brid and p.subcat=cat.categoryid and po.custid=cm.custid and com.comoid=p.commodity_id and po.status=1 and p.pactive=1 and po.brid=" + Session["FRID"] + "";
        if (ddlcat.SelectedIndex > 0)
        {
            query += " and cat.categoryID='" + ddlcat.SelectedValue + "'";
        }
        if (ddlcommodity.SelectedIndex > 0)
        {
            query += " and p.commodity_id='" + ddlcommodity.SelectedValue + "'";
        }
        if (txtproductname.Text.Trim() != "")
        {
            query += " and p.pname = '" + txtproductname.Text.Trim() + "'";
        }
        query = query + " order by pod.mpoid desc";
        ViewState["Asc"] = "desc";
        ViewState["export"] = query;
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
            GridView2.DataSource = dt;
            GridView2.DataBind();
            Repeater1.Visible = true;
            ImageButton4.Enabled = true;
        }
        else
        {
            ImageButton4.Enabled = false;
            Repeater1.DataSource = null;
            Repeater1.DataBind();
        }
        dt.Dispose();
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
            //LinkButton LinkButton3 = (LinkButton)e.Item.FindControl("LinkButton3");
            Label lblcidDid = (Label)e.Item.FindControl("lblcidDid");
            HiddenField hf_regno = (HiddenField)e.Item.FindControl("hf_regno");
            HiddenField Hiddencustid = (HiddenField)e.Item.FindControl("Hiddencustid");
            HiddenField hf_Sname = (HiddenField)e.Item.FindControl("hf_Sname");
            HiddenField hf_Smail = (HiddenField)e.Item.FindControl("hf_Smail");
            HiddenField hf_Saddress = (HiddenField)e.Item.FindControl("hf_Saddress");
            HiddenField hidnsubid = (HiddenField)e.Item.FindControl("hidnsubid");
            HtmlAnchor anchorDIDCID = (HtmlAnchor)e.Item.FindControl("anchorDIDCID") as HtmlAnchor;
            HtmlAnchor anchorPDPMALL = (HtmlAnchor)e.Item.FindControl("anchorPDPMALL") as HtmlAnchor;
            Label lblpdpdetails1 = (Label)e.Item.FindControl("lblpdpdetails1") as Label;
            Label lblpdpdetails2 = (Label)e.Item.FindControl("lblpdpdetails2") as Label;
            if (Convert.ToInt32(hidnsubid.Value) == 2)
            {
                lblcidDid.Text = objUT.GetLoginId_grahak(Convert.ToInt64(hf_regno.Value)).ToString();
            }
            else if (Convert.ToInt32(hidnsubid.Value) == 1)
            {
                lblcidDid.Text = Hiddencustid.Value;
            }
            else
            {
                lblcidDid.Text = "N/A";
            }
            anchorDIDCID.Attributes["bubbletooltip"] = "Name: " + hf_Sname.Value + "\n" + "Email: " + hf_Smail.Value + "\n" + "Address: " + hf_Saddress.Value; ;
        }
    }
    private void createQuery(string vTemp)
    {
        StrQuery = StrQuery + vTemp;

    }

    protected bool checkdate(string date1)
    {
        DateTime ddd;
        bool flag;
        try
        {
            ddd = Convert.ToDateTime(date1);
            flag = false;
        }
        catch
        {
            flag = true;
        }
        return flag;

    }
    private void fillResult(string q, string cpi, string sOrder)
    {
        lblMsg.Text = "";
        Repeater1.DataSource = null;
        ViewState["query"] = q;
        DataSet dst = new DataSet();
        dst = objdut.GetDataSet(q + " Order by " + sOrder + " " + ViewState["Asc"].ToString());
        ViewState["export"] = (q + " Order by " + sOrder + " " + ViewState["Asc"].ToString());
        Repeater1.DataSource = dst;
        Repeater1.DataBind();
        if (dst.Tables[0].Rows.Count <= 0)
        {
            lblMsg.Text = "No Result Found for These Parameters.";
        }
        int a = int.Parse(cpi);
        a = a + 1;
    }

    protected void ImageButton4_Click(object sender, ImageClickEventArgs e)
    {
        try
        {
            if (ViewState["export"].ToString() != "")
            {
                FillGrid(ViewState["export"].ToString());
                GridViewExportUtil.Export("ProductWiseSell_List.xls", GridView2);
            }
        }
        catch (Exception ex)
        {
            lblMsg.Text = ex.Message;
        }
    }

    private void FillGrid(string strquery)
    {

        DataTable dt = objdut.GetDataTable(strquery);
        if (dt.Rows.Count > 0)
        {
            GridView2.DataSource = dt;
            GridView2.DataBind();

        }
    }
    protected void btnSearch_Click(object sender, ImageClickEventArgs e)
    {
        bindorder();
    }
    protected void Button1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("ProductwiseSell.aspx");
    }
   
    
    protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {

            Label lblcidDid = (Label)e.Row.FindControl("lblcidDidffff");
            Label hf_regno = (Label)e.Row.FindControl("hf_regno");
            Label Hiddencustid = (Label)e.Row.FindControl("Hiddencustid");
            Label hidnsubid = (Label)e.Row.FindControl("hidnsubid");
            if (Convert.ToInt32(hidnsubid.Text) == 1)
            {
                lblcidDid.Text = objUT.GetLoginId_grahak(Convert.ToInt64(hf_regno.Text)).ToString();
            }
            else if (Convert.ToInt32(hidnsubid.Text) == 2)
            {
                lblcidDid.Text = Hiddencustid.Text;
            }
            else
            {
                lblcidDid.Text = "N/A";
            }
        }
    }

    //___________Product_________________
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> CategoryWiseproductList(string prefixText, int count, string contextKey)
    {
        string cmdText = string.Empty;
        string[] splitvalue = contextKey.Split('/');
        string session = splitvalue[0];
        string catid = splitvalue[1];
        string comoid = splitvalue[2];


        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {

                cmdText = "select distinct p.pid,p.pname from product_master p,store_inventory_master sm where p.pid=sm.pid and sm.transstatus=1 and p.pActive=1 and sm.brid='" + session + "' and (p.pname like @SearchText + '%' OR p.pcode=@SearchText)";


                cmd.Parameters.AddWithValue("@SearchText", prefixText);

                if (catid.Trim() != "-1")
                {
                    cmdText += " and p.pcat=@pcat";
                    cmd.Parameters.AddWithValue("@pcat", catid);
                }

                if (comoid.Trim() != "0")
                {
                    cmdText += " and p.commodity_id=@comoid";
                    cmd.Parameters.AddWithValue("@comoid", comoid);
                }
                cmdText += " order by p.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> cproducts = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        cproducts.Add(AjaxControlToolkit.AutoCompleteExtender.CreateAutoCompleteItem(sdr["pname"].ToString(), sdr["pid"].ToString()));
                    }
                }
                conn.Close();
                return cproducts;
            }
        }
    }
}