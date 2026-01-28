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

public partial class LOC_StoreSalesReport : System.Web.UI.Page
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
    int brid = 0;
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
            bindBranch();

        }
    }


    protected void bindorder()
    {
        query = "select po.TotalAmount, Url= case when po.status=1 then 'PrintProductInvoice.aspx?id='+cast(po.mpoid as varchar)+'&n=I' else '#' end,UrlO='PrintProductInvoice.aspx?id='+cast(po.mpoid as varchar)+'&n=O',taxAmount=isnull(po.taxamt,0),po.regno,po.Semail,  po.orderno,invno=isnull(po.invno,'N/A'),po.companydiscount,case when isnull(convert(varchar(30),po.invdate,103),'')='' then 'N/A' else convert(varchar(30),po.invdate,103) end as InvoiceDate,po.mpoid,po.totalbv,mm.LoginID ,name=mm.fName+' '+mm.lName  ,mm.ocity, mm.mobile as mobile,loginid=mm.LoginID ,po.totalquantity,po.totaldp,po.totalbv,po.totalamount,po.orderdate,postatus=case when po.status=1 then 'Approved' when po.status=0 then 'Pending' when po.status=2 then 'Rejected' when po.status=5 then 'Partially Return' else 'Dispatched' end  , po.invoType from member_master  mm, product_order po where mm.regno=po.regno  ";

        string ddvalue = Request.QueryString["id"];
        string textvalue = Request.QueryString["text"];

        if (txtfromdate.Text != "")
        {

            query = query + "and po.orderdate>='" + dateformat(txtfromdate.Text) + "'";

        }
        if (txttodate.Text != "")
        {
            query = query + "and po.orderdate<='" + dateformat(txttodate.Text) + "'";
        }
     
        if (ddlstatus.SelectedIndex > 0)
        {
            query = query + "and po.Status=" + ddlstatus.SelectedValue + "";
        }
        if (ddlMSS.SelectedIndex > 0)
        {
            brid = Convert.ToInt32( ddlMSS.SelectedValue);
           
        }
        if (ddlDSP.SelectedIndex > 0)
        {
            brid = Convert.ToInt32(ddlDSP.SelectedValue);
          
        }
        if (ddlMSP.SelectedIndex > 0)
        {
            brid = Convert.ToInt32(ddlMSP.SelectedValue);
           
        }
        query = query + "and po.brid=" + brid + "";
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
            lblmessage.Text = "Record not found";
            lblmessage.ForeColor = System.Drawing.Color.Red;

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
       
        if (ddlMSS.SelectedIndex==0 && ddlDSP.SelectedIndex==0 && ddlMSP.SelectedIndex==0 )
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Please Select Stockist');", true); 
        }
           
        else
        {
            bindorder();
        }
    }


    protected void bindBranch()
    {
        DataTable dtTSS = getSellerData.GetStoreData(0, 4, 1);
        if (dtTSS.Rows.Count > 0)
        {
            ddlMSP.DataSource = dtTSS;
            ddlMSP.DataTextField = "BrName";
            ddlMSP.DataValueField = "BRID";
            ddlMSP.DataBind();
        }
        ddlMSP.Items.Insert(0, "-- MSP  --");
        ddlMSP.Dispose();


        DataTable dtTSS1 = getSellerData.GetStoreData(0, 1, 1);
        if (dtTSS1.Rows.Count > 0)
        {
            ddlDSP.DataSource = dtTSS1;
            ddlDSP.DataTextField = "BrName";
            ddlDSP.DataValueField = "BRID";
            ddlDSP.DataBind();
        }
        ddlDSP.Items.Insert(0, "-- DSP  --");
        ddlDSP.Dispose();


        DataTable dtTSS2 = getSellerData.GetStoreData(0, 3, 0);
        if (dtTSS2.Rows.Count > 0)
        {
            ddlMSS.DataSource = dtTSS2;
            ddlMSS.DataTextField = "BrName";
            ddlMSS.DataValueField = "BRID";
            ddlMSS.DataBind();
        }
        ddlMSS.Items.Insert(0, "-- MSS/DSS  --");
        ddlMSS.Dispose();
    }

    protected void ddlMSS_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlMSS.SelectedIndex > 0)
        {
            ddlMSP.Items.Clear();
            DataTable dtTSS = getSellerData.GetStoreData(0, 4, Convert.ToInt32(ddlMSS.SelectedValue));
           
            if (dtTSS.Rows.Count > 0)
            {
                ddlMSP.DataSource = dtTSS;
                ddlMSP.DataTextField = "BrName";
                ddlMSP.DataValueField = "BRID";
                ddlMSP.DataBind();
            }
            ddlMSP.Items.Insert(0, "-- MSP  --");
            ddlMSP.Dispose();

            ddlDSP.Items.Clear();
            DataTable dtTSS1 = getSellerData.GetStoreData(0, 1, Convert.ToInt32(ddlMSS.SelectedValue));
            if (dtTSS1.Rows.Count > 0)
            {
                ddlDSP.DataSource = dtTSS1;
                ddlDSP.DataTextField = "BrName";
                ddlDSP.DataValueField = "BRID";
                ddlDSP.DataBind();
            }
            ddlDSP.Items.Insert(0, "-- DSP  --");
            ddlDSP.Dispose();

        }
        else {

           
        }
    }
}