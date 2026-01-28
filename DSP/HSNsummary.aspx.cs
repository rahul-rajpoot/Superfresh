using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class DSP_HSNsummary : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    DataUtility_Service objDUT_grahak = new DataUtility_Service();
    Utility objUT = new Utility();
    string StrQuery;
    long regNo;
    int count = 0, srno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        string url = Request.Url.ToString();
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["FRID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            txttodate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            txtfromdate.Text = string.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
          
            bindorder();
        }
    }



    string query = "";
    protected void bindorder()
    {
        string searchitems = "";

        if (txttodate.Text == "" && txtfromdate.Text == "")
        {

            txtfromdate.Focus();
            return;
        }
        DateTime loantodate = new DateTime();
        if (txttodate.Text != "" && txtfromdate.Text != "")
        {
            loantodate = dateformat(txttodate.Text.Trim()).AddDays(1);

        }
        //string searchitems = "";
        //int subid = 0, pdpmall = 0;
        //query = "select pm.sslno,Totalamount=sum(pod.totalamount),Quantity=sum(pod.quantity),IGST=0,SGST=sum(pod.vat)/2,CGST=sum(pod.vat)/2,vat=sum(pod.vat) from product_order po left outer join product_order_details pod on pod.mpoid=po.mpoid left outer join product_master pm on pm.pid=pod.productid group by pm.sslno";
        //if (txttodate.Text != "" && txtfromdate.Text != "")
        //{
        //   // query = query + " and po.orderdate>'" + dateformat(txtfromdate.Text.Trim()) + "' and po.orderdate<'" + loantodate + "'";

        //}
        //if (ddlsource.Text!="")
        //{
        //    query = query + " having pm.sslno='" + ddlsource.Text + "'";
        //}
        //else if (Request.QueryString.Count > 0 && Session["FromDate"] != null)
        //{
        //    query = query + "and po.BRID in (" + Request.QueryString[0].ToString() + ")";
        //}

        //else
        //{
        //    query = query + " and po.BRID  in (select brid from Branch_master where Parentid='" + Convert.ToInt64(Session["FRID"]) + "' union all select BRID from Branch_master where BRID=" + Convert.ToInt64(Session["FRID"]) + ")";
        //}
        //query = query + " order by sum(pod.quantity) desc ";
        //ViewState["Asc"] = "desc";
        //ViewState["export"] = query;

        string spName = "Sp_getHSNSummary";
        SqlParameter[] parram = new SqlParameter[3];


        parram[0] = new SqlParameter("@sslnos", SqlDbType.VarChar, 100);
        parram[0].Value = ddlsource.Text;

        parram[1] = new SqlParameter("@fromdate", SqlDbType.DateTime);
        parram[1].Value = dateformat(txtfromdate.Text.Trim());

        parram[2] = new SqlParameter("@Todate", SqlDbType.DateTime);
        parram[2].Value = dateformat(txttodate.Text.Trim()).AddDays(1);

      
        DataTable dt = objdut.GetDataTableSP(parram, spName);
        DataView dvDatewise = new DataView(dt);
        if (dt.Rows.Count > 0)
        {


            dvDatewise.RowFilter = searchitems;
            GridView2.DataSource = dvDatewise;
            //GridView2.DataBind();
            Repeater1.DataSource = dvDatewise;
            Repeater1.DataBind();
        }
        else
        {
            GridView2.DataSource = null;
            GridView2.DataBind();
            Repeater1.DataSource = null;
            Repeater1.DataBind();
        }
        
            //if (txttodate.Text != "" && txtfromdate.Text != "")
            //{
            //    DateTime loantodate = dateformat(txttodate.Text.Trim()).AddDays(1);

            //    searchitems = searchitems + " and po.orderdate>'" + dateformat(txtfromdate.Text.Trim()) + "' and po.orderdate<'" + loantodate + "'";
            //}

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
          
            Label lblpdpdetails1 = (Label)e.Item.FindControl("lblpdpdetails1") as Label;
            Label lblpdpdetails2 = (Label)e.Item.FindControl("lblpdpdetails2") as Label;
            //if (Convert.ToInt32(hidnsubid.Value) == 0)
            //{
            //    lblcidDid.Text = objUT.GetLoginId_grahak(Convert.ToInt64(hf_regno.Value)).ToString();
            //}
            //else if (Convert.ToInt32(hidnsubid.Value) == 1)
            //{
            //    lblcidDid.Text = Hiddencustid.Value;
            //}
            //else
            //{
            //    lblcidDid.Text = "N/A";
            //}


           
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
       
            bindorder();
       
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        txttodate.Text = "";
        txtfromdate.Text = "";
        bindorder();
        //Response.Redirect("CustomersourcewiseSell.aspx");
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

   
}