using System;
using System.Data;
using System.Data.SqlClient;
using AdminCurrency;
public partial class BOA_Default : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        url = Request.Url.ToString();

        if (Session["User"] == null && Session["username"]==null)
        {
            Response.Redirect("~/BOA/Login.aspx?redirectUrl=" + url);
        }
        userName.Text = Session["username"].ToString();
        pageName = Utility.GetCurrentPagename();
        if (!IsPostBack)
        {
            bindMember();
            statics();
        }
        topRow();

    }
    protected void btn_click(object sender, EventArgs e)
    {
        string query = "select count(*) from member_master where   emailid='" + txtemail.Text.Trim() + "'";
        int code = Convert.ToInt32(objDUT.GetScalar(query));
        if (code > 0)
        {
            query = "select top (1) code from tmpedit_master where usestatus=0 and edittype=0 and emailid='" + txtemail.Text.Trim() + "'";
            int checkact = Convert.ToInt32(objDUT.GetScalar(query));
            if (checkact != 0)
            {

                lblmsg.Text = "";
            }
            else
            {
                lblmsg.Text = "Member is already activated";
            }
        }
        else
        {
            lblmsg.Text = "Email id not exist";
        }
    }

    protected void statics()
    {

        lbltodayOrderA.Text = objDUT.GetScalar(" select count(*)   from  member_Account where trStatus=0 and transtype='withdraw' and wallettype=0").ToString();
        lbltodaysPendingOrderA.Text = objDUT.GetScalar(" select count(*)   from  member_Account where trStatus=0 and transtype='withdraw' and wallettype=1").ToString();
        //lbltodaysPurchaseA.Text = string.Format("{0:f}", objDUT.GetScalar(" select isnull(sum(totalamount),0)  from  product_order where Status=1 and brid <> 2 and convert(date,orderdate,103)>=convert(date,getdate(),103) ").ToString());
        
        lblstoreorder.Text = string.Format("{0:0}", objDUT.GetScalar(" select count(*)   from  member_Account where trstatus=0 and transtype='withdraw' "));
        lblonlineorder.Text = string.Format("{0:0}", objDUT.GetScalar(" select count(*)   from  member_Account where transtype='withdraw' "));

        //------Amount Collected
        double d =Convert.ToDouble(objDUT.GetScalar("select isnull(sum(TotalAmount),0) from product_order where status=1 "));
       // d = d + Convert.ToDouble(objDUT.GetScalar("select isnull(sum(rkPrice),0) from recharge_transaction"));
        lblTotalAmount.Text = string.Format("{0:f}", d);
        lblTotalAmount.Text = lblTotalAmount._ConvertCurrency();
        lblTotalAmountM.Text = lblTotalAmount.Text;

        lblTotalAmountM.Text = lblTotalAmountM._ConvertCurrency();

        lblTodayOrderR.Text = objDUT.GetScalar(" select count(*)   from  member_master where   convert(date,regdate,103)>=convert(date,getdate(),103)").ToString();
        lblTodaypendingOrderR.Text = objDUT.GetScalar(" select count(*)   from  member_master where confpayno=0  and convert(date,regdate,103)>=convert(date,getdate(),103) ").ToString();
        lblTodayPurchaseR.Text = string.Format("{0:0}", objDUT.GetScalar(" select Count(*)  from  member_master where confpayno>0  and convert(date,regdate,103)>=convert(date,getdate(),103) ").ToString());
        
        lbltodaysTotalOrder.Text = string.Format("{0:0}", objDUT.GetScalar("select Count(*) from product_order where status=0 and convert(date,orderdate,105)>= convert(date,getdate(),105)"));
        lbltodaysConfirmOrder.Text = string.Format("{0:0}", objDUT.GetScalar("select Count(*) from product_order where status=1 and convert(date,orderdate,105)>= convert(date,getdate(),105)"));
        lblTotalLiveBoardM.Text = lbltodaysTotalOrder.Text;

        Labelcnfrm2.Text = string.Format("{0:0}", objDUT.GetScalar("select Count(*) from member_master where Confpayno>0 and convert(date,regdate,105)>= convert(date,getdate(),105)"));
        Labelpndng2.Text = objDUT.GetScalar(" select count(*)   from  member_master where confpayno=0 and convert(date,regdate,103)>=convert(date,getdate(),103) ").ToString();
        Label7.Text = Labelcnfrm2.Text;
        Label8.Text = Labelpndng2.Text;

        lbl1.Text = string.Format("{0}", objDUT.GetScalar("select Count(*) from member_master where confpayno>0 and kid=1"));
        lbl2.Text = string.Format("{0}", objDUT.GetScalar("select Count(*) from member_master where confpayno>0 and kid=2"));
        lbl3.Text = string.Format("{0}", objDUT.GetScalar("select Count(*) from member_master where confpayno>0 and kid=3"));
        lbl4.Text = string.Format("{0}", objDUT.GetScalar("select Count(*) from member_master where confpayno>0 and kid=4"));
        lbl5.Text = string.Format("{0}", objDUT.GetScalar("select Count(*) from member_master where confpayno>0 and kid=5"));

    }

    protected void topRow()
    {

        lblTotalMember.Text = objDUT.GetScalar("select count(regNo) from member_master where regno>1").ToString();
        lbltotalActivation.Text = objDUT.GetScalar("select count(regNo) from member_master where regno>1 and confpayno>0").ToString();
        lblTotal.Text = lblTotalMember.Text;

        lblTodayMember.Text = objDUT.GetScalar("Select count(regNo) from member_master where regno>1 and convert(date,regDate,105)>=convert(date,getdate(),105)").ToString();
        lbltodayMActive.Text = objDUT.GetScalar("Select count(regNo) from member_master where regno>1 and confpayno>0 and convert(date,regDate,105)>=convert(date,getdate(),105)").ToString();
        lblToday.Text = lblTodayMember.Text;
        //  lblTodayMember.Text = "XX";
        lblTodayMember.ToolTip = lblTodayMember.Text;

        //------------- Board Counting
        //_____ Live Board

        //  lblTotalLiveBoardM.Text = "XX";
        //_____ Mature Board



        lblAmountDistributed.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(Sum(Credit),0) from Member_Account where trStatus=1 and walletType=0 and regno>1 and transtype<>'Deposit'")));
        lblTotalAmountM.Text = lblAmountDistributed.Text;

        lblTotalAmountM.ToolTip = lblAmountDistributed.Text;


    }
    protected void bindMember()
    {
        query = "select top 10 ROW_NUMBER() OVER(ORDER BY regno desc) AS Row, regno, (Replace(Title,'-Select Title-','')+' '+fname+' '+lname) as name, replace(oCity,'-District Name-','') as oCity, Loginid, Regdate, emailid, active=(case when Confpayno = 0 then 'Pending ' else 'Active' end  ), pack=(select kitCode from kit_master K where K.kid=M.Kid )  from MEMBER_Master M where regno>2 order by regno desc";
        DataTable dt = objDUT.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            RepNew.DataSource = dt;
            RepNew.DataBind();
        }
        else
        {
            dt.Dispose();
            RepNew.DataSource = dt;
            RepNew.DataBind();
        }
    }
    public string bindgraphdate(string val)
    {
        string data="";
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@id", SqlDbType.Int);
        param[0].Value = 10;
        DataTable _dt = objDUT.GetDataTableSP(param, "Sp_dashboardgraph");
        if (_dt.Rows.Count > 0)
        {
            foreach (DataRow item in _dt.Rows)
            {
                if (val=="Value1")
                    data = data + item["Value1"].ToString() + ",";
                else if(val=="Value2")
                    data = data + item["Value2"].ToString() + ",";
                else
                    data = data + item["days"].ToString() + ",";
            }
            
        }
        return data;
    }

}