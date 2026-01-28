using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using  System.Data.SqlClient ;

public partial class BOA_UserControl_DistributorDetails : System.Web.UI.UserControl
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        //if (Session["MaxRegn"] != null)
        //{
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
               Session["MaxRegn"] = sdr["regno"].ToString();
            }
      //  }
    }
}