using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class BOA_UserControl_DistributorDetails : System.Web.UI.UserControl
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            //if (Session["MaxReg"] != null)
            //{
            string regno = string.Empty;
            SqlParameter[] param = new SqlParameter[1];
            param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
            param[0].Value = Session["Mloginid"].ToString();
            DataTable sdr = objDUT.GetDataTableSP(param, "Sp_MemberDetails");
            Member_Details mdetails = new Member_Details();
            int counting = Convert.ToInt32(objDUT.GetScalar("select limits from settings where caption='CompanyID'"));
            string check = "";
            try
            {
                check = objDUT.GetScalar("select DesigName from member_master mm , slabrates slr  where mm.lvlid=slr.levels and loginid='" + Session["Mloginid"].ToString() + "'").ToString();
            }
            catch (Exception ex)
            {
                check = "N/A";
            }
            //string rank = string.Format("{0:0}", objDUT.GetScalar("select slab from member_master mm , slabrates slr  where mm.lvlid=slr.levels and loginid='" + Session["Mloginid"].ToString() + "'"));
            string randomid = objDUT.GetScalar("select randomid from member_master where loginid='" + Session["Mloginid"].ToString() + "'").ToString();
            //Label1.Text = check + " (" + rank + "%)";
            if (sdr.Rows.Count > 0)
            {
                lbl_userid.Text = sdr.Rows[0]["Username"].ToString();
                lbl_usrename.Text = sdr.Rows[0]["Name"].ToString();
                lbl_package.Text = sdr.Rows[0]["PACKAGE"].ToString();
                lbl_doj.Text = Convert.ToDateTime(sdr.Rows[0]["DOJ"].ToString()).ToString("dd/MMM/yyyy");
                lbl_designation.Text = objDUT.GetScalar("select CONVERT(VARCHAR,DOC,106) from member_master  where regno=" + Session["MaxReg"] + "   ").ToString();
                if (lbl_designation.Text == "")
                {
                    lbl_designation.Text = "N/A";
                }

                Session["MaxRegn"] = sdr.Rows[0]["regno"].ToString();
                lbldirectred.Text = Convert.ToString(objDUT.GetScalar("select count(*) from member_master where introregno=" + Session["MaxRegn"] + "  and confpayno>0"));
                lblgreen.Text = Convert.ToString(objDUT.GetScalar("select count(*) from member_master where introregno=" + Session["MaxRegn"] + ""));


                if (Convert.ToInt32(sdr.Rows[0]["regno"].ToString()) > counting)
                {
                    lbl_suserid.Text = sdr.Rows[0]["SpoUsername"].ToString();
                    lbl_susername.Text = sdr.Rows[0]["Sponsorname"].ToString();
                }
                else
                {
                    lbl_suserid.Text = "N/A";
                    lbl_susername.Text = "N/A";
                }

            }

        }
        catch
        { }
    }
}