using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.Web.UI.HtmlControls;

public partial class SP_ConfirmOrder : System.Web.UI.Page
{
    string query = "";
    DataUtility objDUT = new DataUtility();
    // DataUtility_Service objDUT_grahak = new DataUtility_Service();
    Utility objut = new Utility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["BFID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        else
        {
            if (!IsPostBack)
            {
                txtfromdate.Text = string.Format("{0:dd/MM/yyyy}",IndianTime.GetIndianTime().AddDays(-7));
                txttodate.Text = string.Format("{0:dd/MM/yyyy}",IndianTime.GetIndianTime());
                bindorder();
            }
        }
    }

    protected void bindorder()
    {
        query = "select po.paymentmode,po.TotalAmount, Url= case when po.status=0 then 'ConfirmOrderDetails.aspx?id='+cast(po.mpoid as varchar)+'' else '#' end,taxAmount=isnull(po.taxamt,0),po.regno,po.Semail,  po.orderno,invno=isnull(po.invno,'N/A'),po.companydiscount,po.invdate,po.mpoid,po.totalbv,mm.LoginID as custid,mm.fName+' '+mm.lName as name , mm.mobile as mobile,(mm.LoginID) as loginid,po.totalquantity,po.totaldp,po.totalbv,po.totalamount,po.orderdate,case when po.status=1 then 'Approved' when po.status=0 then 'Pending' when po.status=2 then 'Rejected' when po.status=5 then 'Partially Return' else 'Dispatched' end as status, po.invoType from member_master  mm, product_order po where mm.regno=po.regno and po.brid=" + Session["BFID"] + " ";

        //if)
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
                    query = query + "and mm.Semail='" + textvalue + "'";

                }
                else
                {
                    query = query + "and mm.LoginID='" + textvalue + "";
                }
            }
            if (ddvalue.Trim() == "Mobile")
            {
                query = query + "and mm.mobile='" + textvalue + "'";
            }

        }



        // Gets a reference to a Label control that is not in a 
        // ContentPlaceHolder control
        query = query + " order by po.mpoid desc";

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

    protected void gvLastTransaction_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        string commandName = e.CommandName;
        string commandArgrument = e.CommandArgument.ToString();
        if (commandName == "confirm")
        {

        }
        if (commandName == "cancel")
        {

        }
        if (commandName == "edit")
        {


        }

    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void gvLastTransaction_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblagentid = e.Row.FindControl("lblagentid") as Label;
            HiddenField hfcustid = e.Row.FindControl("hfcustid") as HiddenField;
            lblagentid.Text = hfcustid.Value.ToString();
        }
    }
    protected void gvLastTransaction_PageIndexChanged(object sender, EventArgs e)
    {

    }
    protected void gvLastTransaction_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvLastTransaction.PageIndex = e.NewPageIndex;
        bindorder();
    }
}