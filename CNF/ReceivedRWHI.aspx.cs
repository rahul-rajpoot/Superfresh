using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class MDSS_ReceivedRWHI : System.Web.UI.Page
{
    string query = "";
    DataUtility objDUT = new DataUtility();
    Utility objut = new Utility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["CNF"] == null)
            {
                Response.Redirect("~/Store/Login.aspx");
            }
            ddrop();
            txtfromdate.Text = string.Format("{0:dd/MM/yyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = string.Format("{0:dd/MM/yyy}", IndianTime.GetIndianTime());
            bindorder();

        }
    }

    protected void ddrop()
    {
        ddlbranch.Items.Clear();
        ddlwarehouse.Items.Clear();
        string vendor = "select brid,brname=brname+'('+brcode+')' from branch_master where franchisee=3 and  bractive = 1 and brid=" + Session["CNF"] + " order by brname";
        DataTable dttax1 = objDUT.GetDataTable(vendor);
        if (dttax1.Rows.Count > 0)
        {
            ddlbranch.DataSource = dttax1;
            ddlbranch.DataTextField = "brname";
            ddlbranch.DataValueField = "brid";
            ddlbranch.DataBind();
        }
        ddlbranch.Items.Insert(0, new ListItem("--- CNF  ---", "0"));

        dttax1.Dispose();

        string MSP = "select brid,brname=brname+'('+brcode+')' from branch_master where franchisee=1 and brid in (select brid from branch_master where parentID=" + Session["CNF"] + ") and bractive = 1 order by brname";
        DataTable dttax = objDUT.GetDataTable(MSP);
        if (dttax.Rows.Count > 0)
        {
            ddlwarehouse.DataSource = dttax;
            ddlwarehouse.DataTextField = "brname";
            ddlwarehouse.DataValueField = "brid";
            ddlwarehouse.DataBind();
            ddlwarehouse.Items.Insert(0, new ListItem("---- Franchisee ----", "0"));
        }
        
       // ddlwarehouse.SelectedValue = Session["CNF"].ToString();
        dttax.Dispose();
    }


    protected void bindorder()
    {
        string str = "select distinct po.PONumber,po.poGenerateddate,po.poid,b1.brname+'('+b1.brcode+')' as 'BranchName',po.postatus,b.brname+'('+b.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details pod where po.poid=pod.poid)AS 'ItemQty',(select sum(pod.qty) from purchase_order_details pod where po.poid=pod.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,  purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferfrom=b.brid and po.vid=0 and  po.transferto=b1.brid  AND po.transferto=" + Session["CNF"].ToString() + " and po.transferfrom in (select brid from branch_master where parentID=" + Session["CNF"].ToString() + ") ";
        if (txtfromdate.Text != "" && txttodate.Text != "")
        {
            DateTime fromdate = dateformat(txtfromdate.Text.Trim());
            DateTime todate = dateformat(txttodate.Text.Trim());

            if (fromdate > todate)
            {
                lblmsg.Text = "From date cannot be greater than todate";
                lblmsg.ForeColor = System.Drawing.Color.Red;

                return;
            }

            todate = todate.AddDays(1);

            str = str + " and po.poGenerateddate between '" + fromdate + "' and  '" + todate + "'";

        }

        if (ddlbranch.SelectedIndex != 0)
        {
            str = str + " and b.brid = '" + ddlbranch.SelectedValue + "'";

        }
        if (ddlwarehouse.SelectedIndex != 0)
        {
            str = str + " and b.brid = '" + ddlwarehouse.SelectedValue + "'";
        }
        str = str + "order by PONumber desc";

        DataTable dt = objDUT.GetDataTable(str);
        if (dt.Rows.Count > 0)
        {
            StateGrid.DataSource = dt;
            StateGrid.DataBind();
        }
        else
        {
            dt.Dispose();
            StateGrid.DataSource = null;
            StateGrid.DataBind();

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


    protected void btnSearch_Click(object sender, ImageClickEventArgs e)
    {
        bindorder();
    }

    protected void tbcreate_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("Default.aspx");
    }
    protected void btnReset_Click(object sender, ImageClickEventArgs e)
    {

    }
    protected void imageexcel_Click(object sender, ImageClickEventArgs e)
    {

    }
}