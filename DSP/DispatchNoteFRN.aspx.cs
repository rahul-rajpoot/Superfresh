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

public partial class HO_DispatchNoteFRN : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    int i = 0, iD = 0, stid = 0, noofproduct = 0;
    int noofcheck = 0;
    DataTable dtsdr;
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    decimal totalvendorcost = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    int vendorid = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["FRID"] != null)
        {
        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            ddrop1();
            ddrop();
            Session.Remove("Data");
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            string query = @"select p.pogenerateddate, URL=(case when P.transferTo in (select Brid from branch_master where franchisee=2) then 'GeneratetoWhdetails.aspx?id='+cast(P.poid as varchar(10))  else  'GeneratetotoBdetails.aspx?id='+cast(P.poid as varchar(10)) end), (select count(*) from re_de_note_Details RDN where RDN.RE_DE_ID=R.RE_DE_ID) as Q,  r.NoteCode as PDN, p.qty,p.ponumber, (B.brname+'('+b.Brcode+')') as brName, B.brid,r.RE_DE_ID, (Bf.brname+'('+bf.Brcode+')') as brFName, p.podate, R.recievedOn, p.postatus, p.poid, Sstatus=case when r.[status]=0 then 'Pending'  when r.[status]=1 then 'Dispatched'  when r.[status]=2 then 'Received' end  from re_de_note r,branch_master B, purchase_order p, Branch_master BF where P.transferTo=B.brid and r.poid=p.poid and p.transferFrom=BF.brid and r.note_type='TDN' and b.Franchisee=1";
            if (Request.QueryString.Count > 0)
            {
                query = query + " and b.brid=" + Request.QueryString[0].ToString() + " order by poid desc";
            }
            if (txtfromdate.Text != "" && txttodate.Text != "")
            {
                DateTime fromdate = dateformat(txtfromdate.Text.Trim());
                DateTime todate = dateformat(txttodate.Text.Trim());

                if (fromdate > todate)
                {
                    lblMsg.Text = "From date cannot be greater than todate";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    imageexcel.Visible = false;
                    return;
                }

                todate = todate.AddDays(1);

                query = query + " and p.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

            }
            
                query = query + " order by poid desc";
             
            ViewState["query"] = query;
           
            FillGrid(query);
           
           
          
        }
    }

    # region Execl
    protected void FillGrid(string q)
    {
        DataTable dt = objdut.GetDataTable(q);

        if (dt.Rows.Count > 0)
        {

            repeter1.DataSource = dt;
            repeter1.DataBind();

            gridview.DataSource = dt;
            gridview.DataBind();
            repeter1.Visible = true;

        }
        else
        {
            repeter1.Visible = false;
            lblMsg.Text = "No Records Found For Selected Parameter";
            lblMsg.ForeColor = Color.Red;
            imageexcel.Visible = false;

        }
    }


    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        if (gridview.Rows.Count > 0)
        {
            string filename = "DispatchedList.xls";
            GridViewExportUtil.Export(filename, gridview);
        }
        else
        {
            lblMsg.Text = "No Record found To Export";

        }

    }
    #endregion

    protected void btnReset_Click(object sender, ImageClickEventArgs e)
    {
        txtfromdate.Text = String.Format("{0:dd/MM/yyyy}",IndianTime.GetIndianTime().AddDays(-7));
        txttodate.Text = String.Format("{0:dd/MM/yyyy}",IndianTime.GetIndianTime());
        ddlwarehouse.SelectedIndex = 0;
        ddlbranch.SelectedIndex = 0;

        repeter1.Visible = true;
        //lblMsg.Text = "";

    }
    //protected void FillGrid1(string r)
    //{
    //    DataTable dt = objdut.GetDataTable(r);

    //    if (dt.Rows.Count > 0)
    //    {

    //        repeter1.DataSource = dt;
    //        repeter1.DataBind();

    //        gridview.DataSource = dt;
    //        gridview.DataBind();
    //        repeter1.Visible = true;

    //    }
    //    else
    //    {
    //        repeter1.DataSource = dt;
    //        repeter1.DataBind();

    //        gridview.DataSource = dt;
    //        gridview.DataBind();
    //        lblMsg.Text = "No Records Found For Selected Parameter";
    //        lblMsg.ForeColor = Color.Red;
    //        repeter1.Visible = false;
    //        imageexcel.Visible = false;

    //    }
    //}

    protected void btnSearch_Click1(object sender, ImageClickEventArgs e)
    {
        string str = "select p.pogenerateddate, URL=(case when P.transferTo in (select Brid from branch_master where franchisee=2) then 'GeneratetoWhdetails.aspx?id='+cast(P.poid as varchar(10)) else  'GeneratetotoBdetails.aspx?id='+cast(P.poid as varchar(10)) end), (select  count(*) from re_de_note_Details RDN where RDN.RE_DE_ID=R.RE_DE_ID) as Q, r.NoteCode as PDN, p.qty,p.ponumber, (B.brname+'('+b.Brcode+')') as brName, B.brid,r.RE_DE_ID, (Bf.brname+'('+bf.Brcode+')') as brFName, p.podate, R.recievedOn, p.postatus, p.poid, Sstatus=case when r.[status]=0 then 'Pending'  when r.[status]=1 then 'Dispatched'  when r.[status]=2 then 'Received' end  from re_de_note r,branch_master B,purchase_order p,Branch_master BF where P.transferTo=B.brid and r.poid=p.poid and p.transferFrom=BF.brid and r.note_type='TDN' ";
        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            DateTime fromdate = dateformat(txtfromdate.Text.Trim());
            DateTime todate = dateformat(txttodate.Text.Trim());

            if (fromdate > todate)
            {
                lblMsg.Text = "From date cannot be greater than todate";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                imageexcel.Visible = false;
                return;
            }
            
            todate = todate.AddDays(1);

            str = str  + " and p.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

        }

        if (ddlbranch.SelectedIndex != 0)
        {
            str = str  + " and b.brid = '" + ddlbranch.SelectedValue + "'";

        }
        if (ddlwarehouse.SelectedIndex != 0)
        {
            str = str  + " and bf.brid = '" + ddlwarehouse.SelectedValue + "'";
        }
           str = str + "order by r.re_de_ID desc";
           FillGrid(str);
           //repeter1.Visible = true;
 
    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('/', '-');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

    protected void ddrop()
    {
        string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where isnull(franchisee,0)<>2 and bractive = 1 order by brname";

        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddlbranch.DataSource = dttax;
            ddlbranch.DataTextField = "brname";
            ddlbranch.DataValueField = "brid";
            ddlbranch.DataBind();
            ddlbranch.Items.Insert(0, "- Mall -");
        }

    }

    protected void ddrop1()
    {
        string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where isnull(franchisee,0)=2 and bractive = 1 order by brname";

        DataTable dttax = objdut.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddlwarehouse.DataSource = dttax;
            ddlwarehouse.DataTextField = "brname";
            ddlwarehouse.DataValueField = "brid";
            ddlwarehouse.DataBind();
            ddlwarehouse.Items.Insert(0, "- Warehouse -");
        }

    }

}