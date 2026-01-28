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
using System.Net;
using System.Text;
using System.Net.Mail;


public partial class SP_ConfirmOrderDetails : System.Web.UI.Page
{
    string query = "", n1 = "";
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["BFID"] == null)
        {
            Response.Redirect("login.aspx");
        }
        else
        {
            if (!IsPostBack)
            {
                if (Request.QueryString[0] != null)
                {
                    n1 = Request.QueryString[0].ToString();
                    bindorder();
                    bindgrid();
                    ViewState["MPOID"] = n1;
                }
            }
        }
    }

    protected void bindorder()
    {
        query = @"select po.status,taxAmount=isnull(po.taxamt,0),po.paymentdate, po.TotalAmount,po.Semail,po.mpoid, mm.regno, mm.mobile as mobile,po.orderno,invno=isnull(po.invno,'N/A'),mm.LoginID as custid,mm.fName+' '+mm.lName as name ,po.totalquantity,po.totaldp,po.totalbv,po.totalamount,
po.orderdate, po.TotalAmount,po.paymentmode,bankname=isnull(po.bankname,'N/A'),refno=isnull(po.refno,'N/A') from product_order po,member_master mm where 
po.regno=mm.regno and po.mpoid=" + n1 + " ";

        query = query + " order by po.mpoid desc";

        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            lbluserid.Text = dt.Rows[0]["custid"].ToString();
            lblamount.Text = dt.Rows[0]["totalamount"].ToString();
            lblname.Text = dt.Rows[0]["name"].ToString();
            lblorderno.Text = dt.Rows[0]["orderno"].ToString();
            lblBV.Text = dt.Rows[0]["totalbv"].ToString();
            lblorderdate.Text = dt.Rows[0]["orderdate"].ToString();
            lblpaymentmode.Text = dt.Rows[0]["paymentmode"].ToString();
            lblqty.Text = dt.Rows[0]["totalquantity"].ToString();
            lblbankname.Text = dt.Rows[0]["bankname"].ToString();
            lblpaymentdate.Text = dt.Rows[0]["paymentdate"].ToString();
            //lblremark.Text = dt.Rows[0][""].ToString();
            lblrefno.Text = dt.Rows[0]["refno"].ToString();
            bindgrid();
        }
 
    }

    protected void bindgrid()
    {
        string query1 = @"select po.brid,po.mpoid,pm.pname,c.categoryname,pm.mrp,pod.totalamount,pod.quantity,totalbv=(pod.bv*pod.quantity) from product_order po, category c, product_master pm,product_order_details pod where pm.pid=pod.productid and 
                          c.categoryid=pm.categoryid and pod.mpoid=po.mpoid and pod.mpoid=" + n1 + "";

        DataTable dt1 = objDUT.GetDataTable(query1);
        if(dt1.Rows.Count > 0)
        {
            gvLastTransaction.DataSource = dt1;
            gvLastTransaction.DataBind();
        }
        else
        {
            dt1.Dispose();
            gvLastTransaction.DataSource = null;
            gvLastTransaction.DataBind();
            gvLastTransaction.EmptyDataText = "No Details Available";
        }
    }

    protected void btnsubmit_Click(object sender, ImageClickEventArgs e)
    {
        if (txtAWB.Text == "")
        {
            lblmsg.ForeColor = System.Drawing.Color.Red;
            lblmsg.Text = "Please Enter Remarks";
        }
        else
        {
            if (Convert.ToInt32(ddlstatus.SelectedValue) > 0)
            {
                string spName = "sp_changeOrderstatus";

                SqlParameter[] parram = new SqlParameter[3];

                parram[0] = new SqlParameter("@MPOID", SqlDbType.Int);
                parram[0].Value = Convert.ToInt32(ViewState["MPOID"]).ToString();

                parram[1] = new SqlParameter("@status", SqlDbType.Int);
                parram[1].Value = Convert.ToInt32(ddlstatus.SelectedValue);

                parram[2] = new SqlParameter("@intResult", SqlDbType.Int);
                parram[2].Direction = ParameterDirection.Output;

                int Result = objDUT.ExecuteSqlSP(parram, spName);
                if (Result > 0)
                {
                    string spName1 = "sp_Insertdispatch";

                    SqlParameter[] parram1 = new SqlParameter[8];

                    parram1[0] = new SqlParameter("@MPOID", SqlDbType.Int);
                    parram1[0].Value = Convert.ToInt32(ViewState["MPOID"]).ToString();

                    parram1[1] = new SqlParameter("@DispatchedMode", SqlDbType.VarChar, 200);
                    parram1[1].Value = Convert.ToString("By Hand");

                    parram1[2] = new SqlParameter("@Dispatcheddate", SqlDbType.DateTime);
                    parram1[2].Value = Convert.ToDateTime("01-01-1990");

                    parram1[3] = new SqlParameter("@CourierName", SqlDbType.VarChar, 50);
                    parram1[3].Value ="";

                    parram1[4] = new SqlParameter("@AWB_NO", SqlDbType.VarChar, 100);
                    parram1[4].Value = "";

                    parram1[5] = new SqlParameter("@Remarks", SqlDbType.VarChar, 500);
                    parram1[5].Value = Convert.ToString(txtAWB.Text);

                    parram1[6] = new SqlParameter("@BRID", SqlDbType.BigInt);
                    parram1[6].Value = Convert.ToInt64(Session["BFID"].ToString());

                    parram1[7] = new SqlParameter("@intResult", SqlDbType.Int);
                    parram1[7].Direction = ParameterDirection.Output;

                    int Result1 = objDUT.ExecuteSqlSP(parram1, spName1);
                    if (Result1 > 0)
                    {
                        btnsubmit.Enabled = false;
                        lblmsg.ForeColor = System.Drawing.Color.Green;
                        lblmsg.Text = "Successfully Updated..!!";

                    }

                }
               
            }
        }
    }
    
}