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

public partial class HO_Customersourcewisesell : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    DataUtility_Service objDUT_grahak = new DataUtility_Service();
    Utility objUT = new Utility();
    string StrQuery;
    long regNo;
    int count = 0, srno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["CNF"] != null)
        {
            //if (int.Parse(Session["RoleID"].ToString()) > 5)
            //{
            //    Response.Redirect("Login.aspx");
            //}
        }
        else
        {
            Response.Redirect("~/Store");
        }
        if (!IsPostBack)
        {
            txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));             
            bindcustomersource();
            //bindorder();
            lblMsg.Visible = false;
            ddlpdpsell.Items.Insert(0, new ListItem("--Franchisee--"));
            ddlStockPoint.Items.Insert(0, new ListItem("--Stock Point"));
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

    string query = "";
    protected void bindorder()
     {
        try
        {
            if (txtcustomer.Text != "")
            {
                query = "select sub.CompanyName,DIDCID='',Url=case when po.RMPOID=0 then 'PrintProductinvoice.aspx?id='+cast(po.MPOID as varchar) else 'PrintProductRinvoice.aspx?id='+cast(po.MPOID as varchar) end,po.orderno,po.orderdate,po.Saddress,Smail=po.Semail,(po.SName)as Sname,Sphone=po.SPhone,SPincode=po.spincode,cm.subid,cm.custid,po.brid,po.regno,po.mpoid,pdpmall=b.brcode,cm.custemail,cm.custmobile,points=po.totalbv,offerprice=po.totaldp,po.companydiscount as TotalDiscount,taxvalue='0.00',po.totalquantity,case when po.status=1 then po.invNo when po.status=0 then 'Pending' when po.status=2 then 'Rejected' else 'Dispatched' end as Invoice,case when isnull(convert(varchar(30),po.invdate,103),'')='' then 'N/A' else convert(varchar(30),po.invdate,103) end as InvoiceDate,po.status ,Address='PDP (B) Name: '+b.brname,Address2=b.braddress,Address1=(c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode)  from product_order po ,customer_master cm,branch_master b,state s,city c ,district d,subscription_master sub where sub.subid=cm.subid and s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid=po.brid  and cm.custid=po.custid and po.status=1  ";

                ViewState["Asc"] = "desc";
                ViewState["export"] = query;
                if (txttodate.Text != "" && txtfromdate.Text != "")
                {
                    DateTime loantodate = dateformat(txttodate.Text.Trim()).AddDays(1);
                    query = query + " and  po.orderdate>'" + dateformat(txtfromdate.Text.Trim()) + "' and po.orderdate<'" + loantodate + "'";


                }
                if (ddlpdpsell.SelectedIndex > 0 && ddlsource.SelectedIndex == 0 && ddlStockPoint.SelectedIndex == 0)
                {
                    query = query + " and po.brid=" + ddlpdpsell.SelectedValue + "";
                }
                else if (ddlpdpsell.SelectedIndex > 0 && ddlsource.SelectedIndex > 0 && ddlStockPoint.SelectedIndex == 0)
                {
                    query = query + "and po.brid=" + ddlsource.SelectedValue + "";
                }
                else if (ddlsource.SelectedIndex > 0 && ddlStockPoint.SelectedIndex > 0)
                {
                    query = query + "and po.brid in(" + ddlsource.SelectedValue + "," + ddlStockPoint.SelectedValue + ")";
                }
                if (txtcustomer.Text != "")
                {
                    Int64 Regno = Convert.ToInt64(objDUT_grahak.GetScalar("select regno from Member_master where loginID ='" + txtcustomer.Text + "' "));
                    query = query + "and po.regno=" + Regno + "";
                }
                query = query + " order by po.orderdate desc";

                DataTable dt = objdut.GetDataTable(query);
                DataView dvDatewise = new DataView(dt);
                if (dt.Rows.Count > 0)
                {
                    Repeater1.DataSource = dt;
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
                }

            }
            else
            {
                lblMsg.Text = "Type Customer ID";
                lblMsg.Visible = true;
                txtcustomer.Focus();
                return;
            }

        }
        catch(Exception ex)
        {
            lblMsg.Text = ex.Message;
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
                lblcidDid.Text = objUT.GetLoginId(Convert.ToInt64(hf_regno.Value)).ToString();
            }
            else if (Convert.ToInt32(hidnsubid.Value) == 1)
            {
                lblcidDid.Text = Hiddencustid.Value;
            }
            else
            {
                lblcidDid.Text = "N/A";
            }
            /*   if (LinkButton3.Text.Trim() == "Pending")
              {
                  LinkButton3.ForeColor = System.Drawing.Color.Gray;
                  LinkButton3.PostBackUrl = "../common/confirmpayment.aspx?id=" + LinkButton3.CommandArgument.ToString();
              }
              else if (LinkButton3.Text.Trim() == "Rejected")
              {
                  LinkButton3.ForeColor = System.Drawing.Color.Red;
                  LinkButton3.Enabled = false;
              }
              else
              {
                  LinkButton3.ForeColor = System.Drawing.Color.Green;
                  LinkButton3.Enabled = false;
              }*/
            anchorPDPMALL.Attributes["bubbletooltip"] = lblpdpdetails1.Text + "\n" + lblpdpdetails2.Text;
            anchorDIDCID.Attributes["bubbletooltip"] = "Name: " + hf_Sname.Value + "\n" + "Email: " + hf_Smail.Value + "\n" + "Address: " + hf_Saddress.Value; ;
        }
    }

    private void bindcustomersource()
    {
        string query = "select brid,brname=brname+'('+brcode+')' from branch_master where bractive=1 and franchisee=3 and isnull(Parentid,0)=0 and isdeleted=0 and brid="+Session["CNF"]+" order by brname";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddlsource.DataSource = dt;
            ddlsource.DataTextField = "brname";
            ddlsource.DataValueField = "brid";
            ddlsource.DataBind();
            ddlsource.Items.Insert(0, new ListItem("--Select C & F --"));
            //ddlsource.SelectedValue = "2";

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

    protected void ImageButton4_Click(object sender, ImageClickEventArgs e)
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
        bindorder();
    }
    protected void Button1_Click(object sender, ImageClickEventArgs e)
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
                lblcidDid.Text = objUT.GetLoginId(Convert.ToInt64(hf_regno.Text)).ToString();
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
    protected void ddlsource_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlsource.SelectedIndex > 0)
        {
            ddlpdpsell.Items.Clear();
            string query = "select brid,name=brname+'('+brcode+')' from branch_master where franchisee in(1,4) and parentid='" + ddlsource.SelectedValue + "' and bractive=1 order by brname";
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                ddlpdpsell.DataSource = dt;
                ddlpdpsell.DataTextField = "name";
                ddlpdpsell.DataValueField = "brid";
                ddlpdpsell.DataBind();
                ddlpdpsell.Items.Insert(0, new ListItem("--Store--"));

            }
        }
    }
    protected void ddlpdpsell_SelectedIndexChanged(object sender, EventArgs e)
    {
        if(ddlpdpsell.SelectedIndex>0)
        {
            ddlStockPoint.Items.Clear();
            string strSTP = "select brid,name=brname+'('+brcode+')' from branch_master where franchisee=4 and parentid='" + ddlpdpsell.SelectedValue + "' and bractive=1 order by brname";
            DataTable dtSTP = objdut.GetDataTable(strSTP);
            if (dtSTP.Rows.Count > 0)
            {
                ddlStockPoint.DataSource = dtSTP;
                ddlStockPoint.DataTextField = "name";
                ddlStockPoint.DataValueField = "brid";
                ddlStockPoint.DataBind();

                ddlStockPoint.Items.Insert(0, new ListItem("--Stock Point"));
            }
        }
    }
}