using System;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_transfer_Evoucher : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnreject_Click(object sender, EventArgs e)
    {
        if (Request.QueryString.Count > 0)
        {

            SqlParameter[] p = new SqlParameter[2];
            p[0] = new SqlParameter("@reqid", SqlDbType.BigInt);
            p[0].Value = Convert.ToInt64(Request.QueryString[0].ToString());
            p[1] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[1].Direction = ParameterDirection.Output;
            int returnValue = Convert.ToInt32(objdut.ExecuteSqlSP(p, "sp_RejectRequest").ToString());
            if (returnValue > 0)
            {
                Response.Redirect("requested_voucher.aspx");
            }
        }
        else
        {
            Response.Redirect("requested_voucher.aspx");
        }
    }
}