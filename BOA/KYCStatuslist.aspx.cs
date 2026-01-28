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


public partial class BOA_KYCStatuslist : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    string strquery = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            strquery = @"select m.loginid,fullname=(m.fname+' '+isnull(m.lname,'')),m.mempan,m.mobile,m.emailid,
pancardstatus=( case when (select count(*) from member_kyc where kycpartid=2 and regno=m.regno)>0 then (select statusname from member_kyc  where kycpartid=2 and regno=m.regno) else 'Pending' end),
account_details_status=(case when (select count(*) from member_kyc where kycpartid=5 and regno=m.regno)>0 then (select statusname from member_kyc where kycpartid=5 and regno=m.regno) else 'Pending' end),
identity_status=(case when (select count(*) from member_kyc where kycpartid=4 and regno=m.regno)>0 then (select statusname from member_kyc where kycpartid=4 and regno=m.regno) else 'Pending' end),
Address_status=(case when (select count(*) from member_kyc where kycpartid=3 and regno=m.regno)>0 then (select statusname from member_kyc where kycpartid=3 and regno=m.regno) else 'Pending'end),
kyc_form_status=(case when (select count(*) from member_kyc where kycpartid=1 and regno=m.regno)>0 then (select statusname from member_kyc where kycpartid=1 and regno=m.regno) else 'Pending'end),
Payout_eligible=(select Status from vwpayoutrelease where regno=m.regno)
 from member_master m  where m.regno>2";
            DataTable dt = objDUT.GetDataTable(strquery);
            if (dt.Rows.Count > 0)
            {
                GridStateDetail.DataSource = dt;
                GridStateDetail.DataBind();
            }
        }

        importexecl();
    }


     protected void importexecl()
    {

        if (GridStateDetail.Rows.Count > 0)
        {
            lblmsg.Text = "";
            string filename = "KYCLIST.xls";
            GridViewExportUtil.Export(filename, GridStateDetail);
        }
        else
        {
            lblmsg.Text = "No Report For Exporting(Please Select Search Criteria)";
            return;

        }
    
    }
}