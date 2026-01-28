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
using System.Text;
using System.IO;
using System.Text.RegularExpressions;

public partial class BOA_DownlinePurchaseDetails : System.Web.UI.Page
{
    double Totalamount1 = 0.00;
    double totaldiscount = 0.00;
    double totalbv = 0.00;
    double totalpv = 0.00;
    int i = 0, j = 0;
    Decimal tdv = 0;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    long lngRegNo, lngIntroRegNo;
    string iSide;
    SqlCommand cmd;
    SqlDataReader sdr;
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    decimal TotalDV = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        if (!Page.IsPostBack)
        {
            try
            {
                if (Request.QueryString.Count > 0)
                {
                    if (Request.QueryString["side"].ToString() == "L")
                    {
                        Label1.Text = "Left Side  Team Business List:";
                        iSide = "L";
                    }
                    else if (Request.QueryString["side"].ToString() == "R")
                    {
                        Label1.Text = "Right Side  Team Business List:";
                        iSide = "R";
                    }
                    else if (Request.QueryString["pside"] == "T")
                    {
                        Label1.Text = "Both Side  Team Business List:";
                        iSide = "T";
                        Session["Side"] = "T";
                    }
                    else
                    {
                        Label1.Text = "Both Side  Team Business List:";
                        iSide = " ";
                    }
                    if (Request.QueryString["type"] != null)
                    {
                        Session["type"] = Request.QueryString["type"].ToString();
                    }
                    Session["side"] = Request.QueryString["side"].ToString();
                    
                    
                    string heck=Request.QueryString["pay"].ToString();
                    if (heck == "all")
                     
                      Session["payoutno"] = Request.QueryString["pay"].ToString();
                    lngRegNo = Convert.ToInt32( Session["MaxReg"]) ;
                }
                // TABLE1.Visible = false;
                CurrentPage = 1;
                this.ViewState["ps"] = 50;
                this.ViewState["_CurrentPage"] = 1;
                this.ViewState["_asc"] = " ASC";
                //------------------------------------
                Fillddl();
                FillGrid();
                FillSerialNumber();
                GetRepeaterValue();
                // BindData();
            }
            catch (Exception Ex)
            {
                errorDiv.Style.Add("display", "");
                lblErrorText.Text = "<Strong> * </strong> Sorry, Please Try again letter !!";
                return;
            }
        }
    }
    public int CurrentPage
    {
        get
        {
            // look for current page in ViewState
            object o = this.ViewState["_CurrentPage"];
            if (o == null)
                return 0; // default page index of 0
            else
                return (int)o;
        }
        set
        {
            this.ViewState["_CurrentPage"] = value;
        }
    }
    protected void Fillddl()
    {
        int currentpayid = 0;
        int payid = 0;
        if (Session["MaxReg"] != null)
        {
            // payid = Convert.ToInt32(objDUT.GetScalar("select max(payid) from member_payout where regno=" + Session["MaxReg"]));
            currentpayid = Convert.ToInt32(objDUT.GetScalar("	select isnull(max(payid),0)+1 from payout").ToString());
            payid = currentpayid  ;

        }
      //  DateTime dtmPayFromCurrent = Convert.ToDateTime(objDUT.GetScalar("select payto from payout where payid=" + currentpayid + "").ToString());
        string strSqlDDL = "select P.* from Payout P   order by Payid desc ";
        DataTable dtPayouts = objDUT.GetDataTable(strSqlDDL);
        ListItem li1 = new ListItem("Current Month", payid.ToString());
        ddlPayoutNo.Items.Add(li1);
        if (dtPayouts.Rows.Count > 0)
        {
            for (int i = 0; i < dtPayouts.Rows.Count; i++)
            {
                string strPayno = dtPayouts.Rows[i]["payid"].ToString();
                DateTime dtmPayFrom = Convert.ToDateTime(dtPayouts.Rows[i]["payFrom"]);
                string strPayFrom = dtmPayFrom.Day.ToString() + "/" + dtmPayFrom.Month.ToString() + "/" + dtmPayFrom.Year.ToString();
                DateTime dtmPayTo = Convert.ToDateTime(dtPayouts.Rows[i]["payTo"]);
                string strPayTo = dtmPayTo.Day.ToString() + "/" + dtmPayTo.Month.ToString() + "/" + dtmPayTo.Year.ToString();
                ListItem li = new ListItem(strPayno + "->(" + strPayFrom + "-" + strPayTo + ")", strPayno);
                ddlPayoutNo.Items.Add(li);
            }
            ListItem li11 = new ListItem("ALL", "0");
            ddlPayoutNo.Items.Insert(0, li11);
            if (Request.QueryString["pay"].ToString() == "all")
            {
                ddlPayoutNo.SelectedValue = "0";
            }
            else if (Request.QueryString["pay"].ToString() == "current")
            {
                ddlPayoutNo.SelectedValue = Convert.ToString(payid);
             
            }
            else if (Request.QueryString["pay"].ToString() == "all1")
            {
                ddlPayoutNo.SelectedValue = "0";
            }
            else
            {
                ddlPayoutNo.SelectedValue = "0";
            }
            lblbv.Text = ddlPayoutNo.SelectedItem.Text;
        }
        else
        {
            lblbv.Text = ddlPayoutNo.SelectedItem.Text;
            FillGrid();

        }

    }
    protected string Getno()
    {
        ++i;
        return i.ToString();
    }
    protected string FillSerialNumber()
    {
        j++;
        return j.ToString();
    }
    protected void FillGrid()
    {
        SqlParameter[] sqlp = new SqlParameter[4];
        sqlp[0] = new SqlParameter("@mregno", SqlDbType.BigInt, 8);
        if (Session["DownlineRegno"] != null)
        {
            sqlp[0].Value = Convert.ToInt64(Session["DownlineRegno"]);
        }
        else
        {
            sqlp[0].Value = Convert.ToInt64(Session["MaxReg"]);
        }
        sqlp[1] = new SqlParameter("@side", SqlDbType.VarChar, 1);
        if (Session["Side"].ToString().ToUpper() == "T")
        {
            sqlp[1].Value = "";
        }
        else
        {
            sqlp[1].Value = Convert.ToChar(Session["Side"]);
        }
        sqlp[2] = new SqlParameter("@payid", SqlDbType.Int);
        if (Convert.ToInt32(ddlPayoutNo.SelectedValue.ToString()) == 0)
        {
            sqlp[2].Value = 0;
        }
        else
        {
            sqlp[2].Value = Convert.ToInt32(ddlPayoutNo.SelectedValue);
        }
        sqlp[3] = new SqlParameter("@type", SqlDbType.VarChar, 20);

        sqlp[3].Value = Session["type"].ToString();
        DataTable ds = objDUT.GetDataTableSP(sqlp, "[usp_GetDownlinePurchase_Details]");

        if (ds.Rows.Count == 0)
        {
            errorDiv.Style.Add("display", "");
            lblErrorText.Text = "<Strong> * </strong> Sorry,No Downline found. !!";
            return;
        }
        else
        {
            errorDiv.Visible = false;
        }
        //-----------------------------------
        // Populate the repeater control with the Items DataSet
        PagedDataSource objPds = new PagedDataSource();
        // objPds.DataSource = SortDataTable(ds, false);
        // objPds.AllowPaging = true;
        repeater1.DataSource = ds;
        repeater1.DataBind();
    }
    protected void repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

    }
    double dblTotalInc;
    protected double GetTotalTotalInc()
    {
        dblTotalInc = Math.Round(dblTotalInc);
        return dblTotalInc;
    }
    protected void repeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {

        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label Totalamount = e.Item.FindControl("lblTOTALAMOUNT") as Label;
            Label Totaldiscount = e.Item.FindControl("lblCompanyDiscount") as Label;
            Label TotalBv = e.Item.FindControl("lblITV") as Label;
            Label TotalPv = e.Item.FindControl("lblIP") as Label;
            Totalamount1 = Totalamount1 + Convert.ToDouble(Totalamount.Text);
            totaldiscount = totaldiscount + Convert.ToDouble(Totaldiscount.Text);

            totalpv = totalpv + Convert.ToDouble(TotalPv.Text);
            
        }
        if (e.Item.ItemType == ListItemType.Footer || e.Item.ItemType == ListItemType.Footer)
        {
            lbltotalamount.Text = Totalamount1.ToString();
            // lbltotaldiscount.Text = totaldiscount.ToString();
            
            lblpv.Text = totalpv.ToString();
        }




    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        lblbv.Text = ddlPayoutNo.SelectedItem.Text;
        FillGrid();
    }

    protected void GetRepeaterValue()
    {
        foreach (RepeaterItem item in repeater1.Items)
        {
            
        }
        

    }
}