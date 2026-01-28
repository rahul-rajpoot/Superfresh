using System;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BO_PrintOption : System.Web.UI.Page
{
    string mpoid = string.Empty;
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString.Count > 0)
        {
            mpoid = Request.QueryString["id"].ToString();
            ViewState["mpoid"] = mpoid;
            fillOrder_detail(mpoid);


            //Response.Redirect("printPOSprinter.aspx?id=" + ViewState["OrderNo"] + "&n=0");
            //form1.Target = "_blank";
        }

    }
    protected void fillOrder_detail(string OrderNo)
    {
        DataTable dt = objDUT.GetDataTable("select invno,ReceiptNo from product_order where mpoid=" + mpoid + "");
        if (dt.Rows.Count > 0)
        {
            linkbtnInvoNo.Text = dt.Rows[0]["invno"].ToString();
            likbtnReceiptNo.Text = "#"+dt.Rows[0]["ReceiptNo"].ToString();
        }
    }

    protected void linkbtnInvoNo_Click(object sender, EventArgs e)
    {
        //Response.Redirect("PrintProductinvoice.aspx?id=" + ViewState["mpoid"] + "&n=0");
        Response.Redirect("PrintProductinvoice.aspx?id=" + ViewState["mpoid"].ToString());
    }
    protected void likbtnReceiptNo_Click(object sender, EventArgs e)
    {
        Response.Redirect("printPOSprinter.aspx?id=" + ViewState["mpoid"] + "&n=0");
    }
}