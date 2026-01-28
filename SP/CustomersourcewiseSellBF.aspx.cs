using System;
using System.Data;
using System.Configuration;
using System.Collections;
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
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text;
using ShoppingCart;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using System.Web.Services;
using System.IO;
using System.Net;

public partial class HO_CustomersourcewiseSellBF : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    DataUtility_Service objDUT_grahak = new DataUtility_Service();
    Utility objUT = new Utility();
    string StrQuery;
    long regNo;
    int count = 0, srno = 0;
    string query = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["BFID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-2));
            bindcustomersource();
            bindorder();
        }
    }
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> grahakMember(string prefixText, int count)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString_Services"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select top 10 regno,loginid from member_login where active=1  and loginid like @SearchText + '%' order by loginid";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);

                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> GmemberList = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        GmemberList.Add(sdr["loginid"].ToString());
                    }
                }
                conn.Close();
                return GmemberList;
            }
        }
    }
    //[System.Web.Script.Services.ScriptMethod()]
    //[System.Web.Services.WebMethod]

    //public static List<string> GrahakMemeber(string Prifix, int count)
    //{
    //    using(SqlConnection conn=new SqlConnection())
    //    {
    //        conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString_Services"].ToString();
    //        using (SqlCommand cmd=new SqlCommand())
    //        {
    //            string str = "select top 10 regno,loginid from member_login where active=1  and loginid like @SearchText + '%' order by loginid";
    //            cmd.Parameters.AddWithValue("@SearchText", Prifix);

    //            cmd.CommandText = str;
    //            cmd.Connection = conn;
    //            conn.Open();

    //            List<string> Memberlist = new List<string>();
    //            using(SqlDataReader sdr=cmd.ExecuteReader())
    //            {
    //                while(sdr.Read())
    //                {
    //                    Memberlist.Add(sdr["loginid"].ToString());
    //                }
    //            }
    //            conn.Close();
    //            return Memberlist;
    //        }
    //    }
    //}
    protected void bindorder()
    {
        string searchitems = "";
        int subid = 0, pdpmall = 0;
        query = "select sub.CompanyName,DIDCID='',Url=case when po.RMPOID=0 then 'PrintProductinvoice.aspx?id='+cast(po.MPOID as varchar) else 'PrintProductRinvoice.aspx?id='+cast(po.MPOID as varchar) end,po.orderno,po.orderdate,po.Saddress,Smail=po.Semail,(po.SName)as Sname,Sphone=po.SPhone,SPincode=po.spincode,cm.subid,cm.custid,po.brid,po.regno,po.mpoid,pdpmall=b.brcode,cm.custemail,cm.custmobile,points=po.totalbv,offerprice=po.totaldp,po.companydiscount as TotalDiscount,taxvalue=isnull(po.TaxAmt,0),po.totalquantity,case when po.status=1 then po.invNo when po.status=0 then 'Pending' when po.status=2 then 'Rejected' else 'Dispatched' end as Invoice,case when isnull(convert(varchar(30),po.invdate,103),'')='' then 'N/A' else convert(varchar(30),po.invdate,103) end as InvoiceDate,po.status ,Address='PDP (B) Name: '+b.brname,Address2=b.braddress,Address1=(c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode)  from product_order po ,customer_master cm,branch_master b,state s,city c ,district d,subscription_master sub where sub.subid=cm.subid and s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid=po.brid  and cm.custid=po.custid and po.status=1 and b.brid='" + Convert.ToString(Session["BFID"]) + "' order by po.mpoid desc";

        ViewState["Asc"] = "desc";
        ViewState["export"] = query;

        DataTable dt = objdut.GetDataTable(query);
        DataView dvDatewise = new DataView(dt);
        if (dt.Rows.Count > 0)
        {
            if (ddlsource.SelectedIndex > 0)
            {
                if (pdpmall > 0)
                {
                    searchitems = searchitems + " and subid=" + ddlsource.SelectedValue + "";
                }
                else
                {
                    searchitems = searchitems + " subid=" + ddlsource.SelectedValue + "";
                }
                subid = 1;
            }
            if (txttodate.Text != "" && txtfromdate.Text != "")
            {
                DateTime loantodate = dateformat(txttodate.Text.Trim()).AddDays(1);

                searchitems = searchitems + " and orderdate>'" + dateformat(txtfromdate.Text.Trim()) + "' and orderdate<'" + loantodate + "'";
            }

            dvDatewise.RowFilter = searchitems;
            Repeater1.DataSource = dvDatewise;
            Repeater1.DataBind();
            //GridView2.DataSource = searchitems;
            //GridView2.DataBind();
        }
        else
        {
            GridView2.DataSource = null;
            GridView2.DataBind();
            Repeater1.DataSource = null;
            Repeater1.DataBind();
            lblMsg.Text = "No Record Found";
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
                lblcidDid.Text = objUT.GetRegistrationNo((hf_regno.Value)).ToString();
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

    private void bindcustomersource()
    {
        string query = "select subid,companyname from subscription_master where active=1";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddlsource.DataSource = dt;
            ddlsource.DataTextField = "companyname";
            ddlsource.DataValueField = "subid";
            ddlsource.DataBind();
            ddlsource.Items.Insert(0, new ListItem("--Select Company--"));
            ddlsource.SelectedValue = "2";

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

    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        try
        {
            if (ViewState["export"].ToString() != "")
            {
                FillGrid(ViewState["export"].ToString());
                GridViewExportUtil.Export("Sourcewisesellreport.xls", GridView2);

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
        if (ddlsource.SelectedIndex > 0)
        {
           // bindorder();
        }
        else
        {
            lblMsg.Text = "Select Source !!";
        }
        bindorder();
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("CustomersourcewiseSell.aspx");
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
                lblcidDid.Text = objUT.GetRegistrationNo((hf_regno.Text)).ToString();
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
}