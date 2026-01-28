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
using System.Drawing;


public partial class HO_ReceivingNoteFRN : System.Web.UI.Page
{
    string couid;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    int count = 0;
    double BVinRs = 0, PUCinP = 0;
    int roleID;
    string query;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["FRID"] == null)
        {
            Response.Redirect("~/Login.aspx");
        }
     
        if (!IsPostBack)
        {
            txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
            query = @"select  p.pogenerateddate,URL=(case when P.transferTo in (select Brid from branch_master where franchisee=2) then 'GeneratetoWhdetails.aspx?id='+cast(P.poid as varchar(10))  else  'GeneratetotoBdetails.aspx?id='+cast(P.poid as varchar(10)) end), (select count(*) from re_de_note_Details RDN where RDN.RE_DE_ID=R.RE_DE_ID) as Q, r.NoteCode as PDN, p.qty,p.ponumber, (B.brname+'('+b.Brcode+')') as brName, B.brid,r.RE_DE_ID, (Bf.brname+'('+bf.Brcode+')') as brFName, p.podate, R.recievedOn, p.postatus, p.poid, Sstatus=case when r.[status]=0 then 'Pending'  when r.[status]=1 then 'Received'  end  from re_de_note r,branch_master B, purchase_order p, Branch_master BF where P.transferTo=B.brid and r.poid=p.poid and p.transferFrom=BF.brid and r.note_type='TRN' and b.Franchisee=1 ";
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
            this.ViewState["ps"] = 50;
            this.ViewState["_CurrentPage"] = 1;
            ViewState["query"] = query;
            
            ddrop1();
            ddrop();
           FillGrid(query);
           
        }

    }
    protected void btnSearch_Click1(object sender, ImageClickEventArgs e)
    {
        string str = "select  p.pogenerateddate,URL=(case when P.transferTo in (select Brid from branch_master where franchisee=2) then 'GeneratetoWhdetails.aspx?id='+cast(P.poid as varchar(10))  else  'GeneratetotoBdetails.aspx?id='+cast(P.poid as varchar(10)) end), (select count(*) from re_de_note_Details RDN where RDN.RE_DE_ID=R.RE_DE_ID) as Q, r.NoteCode as PDN, p.qty,p.ponumber, (B.brname+'('+b.Brcode+')') as brName, B.brid,r.RE_DE_ID, (Bf.brname+'('+bf.Brcode+')') as brFName, p.podate, R.recievedOn, p.postatus, p.poid, Sstatus=case when r.[status]=0 then 'Pending'  when r.[status]=1 then 'Received'  end  from re_de_note r,branch_master B, purchase_order p, Branch_master BF where P.transferTo=B.brid and r.poid=p.poid and p.transferFrom=BF.brid and r.note_type='TRN' and b.Franchisee=1 ";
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

            str = str + " " + " and p.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

        }

        if (ddlbranch.SelectedIndex != 0)
        {
            str = str + " " + " and b.brid = '" + ddlbranch.SelectedValue + "'";

        }
        str = str + "order by r.re_de_ID desc";
        FillGrid(str);
        
    }
    protected void btnReset_Click(object sender, ImageClickEventArgs e)
    {
        txtfromdate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime().AddDays(-7));
        txttodate.Text = String.Format("{0:dd/MM/yyyy}", IndianTime.GetIndianTime());
        ddlbranch.SelectedIndex = 0;
        ddlwarehouse.SelectedIndex = 0;
        repeter1.Visible = true;
        lblMsg.Text = "";
    }
    
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('/', '-');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    
    
    protected void FillGrid(string q )
    {

        DataTable ds = objDUT.GetDataTable(q);

        //-----------------------------------
        // Populate the repeater control with the Items DataSet
        //PagedDataSource objPds = new PagedDataSource();
        //objPds.DataSource = SortDataTable(ds, true);
        //// objPds.DataSource = sor


        //// Indicate that the data should be paged
        //objPds.AllowPaging = true;


        //// Set the number of items you wish to display per page

        //objPds.PageSize = Convert.ToInt32(ps);


        //// Set the PagedDataSource's current page
        //objPds.CurrentPageIndex = Convert.ToInt32(pnc) - 1;

        //------Enable ------------

        //-----------------------


        if (ds.Rows.Count > 0)
        {
            // TABLE1.Visible = true;
            repeter1.DataSource = ds;
            repeter1.DataBind();
            lblMsg.Visible = false;
            gridview.DataSource = ds;
            gridview.DataBind();
            repeter1.Visible = true;
            // TABLE3.Visible = false;
            //lblMsg.Text += " " + objPds.Count.ToString();
        }
        else
        {
            //TABLE1.Visible = false;
            //TABLE3.Visible = true;
            lblMsg.Text = "No Records Found For Selected Parameter";
            lblMsg.ForeColor = Color.Red;
            repeter1.Visible = false;
            imageexcel.Visible = false;

        }
    }
    protected void ddrop()
    {
        string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where isnull(franchisee,0)=1 and bractive = 1 order by brname";

        DataTable dttax = objDUT.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddlbranch.DataSource = dttax;
            ddlbranch.DataTextField = "brname";
            ddlbranch.DataValueField = "brid";
            ddlbranch.DataBind();
            ddlbranch.Items.Insert(0, "- To -");
        }

    }

    protected void ddrop1()
    {
        string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where isnull(franchisee,0)=2 and bractive = 1 order by brname";

        DataTable dttax = objDUT.GetDataTable(vendor);
        if (dttax.Rows.Count > 0)
        {
            ddlwarehouse.DataSource = dttax;
            ddlwarehouse.DataTextField = "brname";
            ddlwarehouse.DataValueField = "brid";
            ddlwarehouse.DataBind();
            ddlwarehouse.Items.Insert(0, "- From -");
        }

    }

    protected DataView SortDataTable(DataTable dataTable, bool isPageIndexChanging)
    {

        if (dataTable != null)
        {

            DataView dataView = new DataView(dataTable);

            if (GridViewSortExpression != string.Empty)
            {
                if (isPageIndexChanging)
                {
                    dataView.Sort = string.Format("{0} {1}", GridViewSortExpression, GridViewSortDirection);
                }

                else
                {
                    dataView.Sort = string.Format("{0} {1}", GridViewSortExpression, GetSortDirection());
                }
            }

            return dataView;
        }

        else
        {
            return new DataView();
        }

    }
    private string GridViewSortExpression
    {

        get { return ViewState["SortExpression"] as string ?? string.Empty; }

        set { ViewState["SortExpression"] = value; }

    }


    private string GridViewSortDirection
    {

        get { return ViewState["SortDirection"] as string ?? "ASC"; }

        set { ViewState["SortDirection"] = value; }

    }

    private string GetSortDirection()
    {

        switch (GridViewSortDirection)
        {

            case "ASC":

                GridViewSortDirection = "DESC";

                break;



            case "DESC":

                GridViewSortDirection = "ASC";

                break;
        }

        return GridViewSortDirection;
    }

    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {
        if (gridview.Rows.Count > 0)
        {
            string filename = "Receivinglist.xls";
            GridViewExportUtil.Export(filename, gridview);
        }
        else
        {
            lblMsg.Text = "No Record found To Export";

        }

    }
    
}