using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_Rank : System.Web.UI.Page
{
    Utility objUT = new Utility();
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString.Count > 0)
        {
            Session["MaxReg"] = Request.QueryString[0];
            Session["MloginiD"] = objDUT.GetScalar("select LoginID from member_master where regno='"+ Session["MaxReg"] +"'").ToString();
        }

        if (Session["MloginiD"] == null)
        {
            Response.Redirect("GetDistID.aspx?id=R");
        }

        getdetails();
    }
    private void getdetails() {
        
        string regno = string.Empty;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = Session["MloginiD"].ToString();
        SqlDataReader sdr = objDUT.GetDataReaderSP(param, "Sp_MemberDetails");
        Member_Details mdetails = new Member_Details();
        while (sdr.Read())
        {
            lbl_userid.Text = sdr["Username"].ToString();
            lbl_usrename.Text = sdr["Name"].ToString();
            lbl_doj.Text = Convert.ToDateTime(sdr["DOJ"].ToString()).ToString("dd/MM/yyyy");
            lbl_designation.Text = sdr["Designation"].ToString();
            lbl_suserid.Text = sdr["SpoUsername"].ToString();
            lbl_susername.Text = sdr["Sponsorname"].ToString();
         
        }
        sdr.Close();
        int pay = Convert.ToInt32(objDUT.GetScalar("Select max(payid) from payout").ToString());
        pay++;
        DataTable d = objDUT.GetDataTable("select PBV, pPoint, (pbv+GBV) as GBV, (pPoint+gPoint) as gPoint from member_payout where payid='"+ pay +"' and regno='"+ Session["MaxReg"].ToString() + "'");
        if (d.Rows.Count > 0)
        {
            lblPSBV.Text = d.Rows[0]["PBV"].ToString() + "/" + d.Rows[0]["pPoint"].ToString();
            lblGSBV.Text = d.Rows[0]["GBV"].ToString() + "/" + d.Rows[0]["gPoint"].ToString();
        }
    }
}