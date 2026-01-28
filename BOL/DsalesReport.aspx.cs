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

public partial class SP_DsalesReport : System.Web.UI.Page
{


    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> grahakMember(string prefixText, int count)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select top 10 Brname,brcode from branch_master where bractive=1  and brid in (select brid from product_order where brid>2) and  brcode like '%' +@SearchText  + '%' order by BRname";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);

                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> GmemberList = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        GmemberList.Add(sdr["brcode"].ToString());
                    }
                }
                conn.Close();
                return GmemberList;
            }
        }
    }

    string query = "";
    DataUtility objDUT = new DataUtility();
    // DataUtility_Service objDUT_grahak = new DataUtility_Service();
    Utility objut = new Utility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["LOGID"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            txtfromdate.Text = string.Format("{0:dd/MM/yyy}", IndianTime.GetIndianTime().AddDays(-7));
            txttodate.Text = string.Format("{0:dd/MM/yyy}", IndianTime.GetIndianTime());
            //bindorder();

        }
    }


    protected void bindorder()
    {
        query = "select po.TotalAmount, Url= case when po.status=1 then 'PrintProductInvoice.aspx?id='+cast(po.mpoid as varchar)+'&n=I' else '#' end,UrlO='PrintProductInvoice.aspx?id='+cast(po.mpoid as varchar)+'&n=O',taxAmount=isnull(po.taxamt,0),po.regno,po.Semail,  po.orderno,invno=isnull(po.invno,'N/A'),po.companydiscount,case when isnull(convert(varchar(30),po.invdate,103),'')='' then 'N/A' else convert(varchar(30),po.invdate,103) end as InvoiceDate,po.mpoid,po.totalbv,mm.LoginID ,name=mm.fName+' '+mm.lName  ,mm.ocity, mm.mobile as mobile,loginid=mm.LoginID ,po.totalquantity,po.totaldp,po.totalbv,po.totalamount,po.orderdate,postatus=case when po.status=1 then 'Approved' when po.status=0 then 'Pending' when po.status=2 then 'Rejected' when po.status=5 then 'Partially Return' else 'Dispatched' end  , po.invoType from member_master  mm, product_order po where mm.regno=po.regno  ";

        string ddvalue = Request.QueryString["id"];
        string textvalue = Request.QueryString["text"];

        if (txtinvoiceno.Text != "")
        {
            query = query + "and po.invno='" + txtinvoiceno.Text.Trim() + "'";
        }
        if (txtorderno.Text != "")
        {
            query = query + "and po.orderno='" + txtorderno.Text.Trim() + "'";
        }
        if (txtfromdate.Text != "")
        {

            query = query + "and po.orderdate>='" + dateformat(txtfromdate.Text) + "'";

        }
        if (txttodate.Text != "")
        {
            query = query + "and po.orderdate<='" + dateformat(txttodate.Text) + "'";
        }
        if (GetUID.Text != "")
        {
            query = query + "and po.brid=(select Brid from branch_master where Brcode='" + GetUID.Text.Trim() + "')";
        }
        if (ddlstatus.SelectedIndex > 0)
        {
            query = query + "and po.Status=" + ddlstatus.SelectedValue + "";
        }


        // Gets a reference to a Label control that is not in a 
        // ContentPlaceHolder control
        query = query + " order by po.mpoid desc";

        DataTable dt = objDUT.GetDataTable(query);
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
            lblmessage.Text = "Recor not found";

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
        if (GetUID.Text.Trim() != "")
        {
            bindorder();
        }
        else {
            ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Please enter the DID/UID');", true);
        }
    }
}