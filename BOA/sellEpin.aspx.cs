using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_SellEpin : System.Web.UI.Page
{
    DataUtility onjDUT = new DataUtility();
    Double Amount = 0;
    Utility objUT = new Utility();
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        txtDate.Value = IndianTime.GetIndianTime().ToString("MM/dd/yyyy");
    }
    protected void btSearch_ServerClick(object sender, EventArgs e)
    {

    }
    protected void btSubmit_ServerClick(object sender, EventArgs e)
    {

        string kitprice = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select kitprice from kit_master where kid='" + hfKitCode.Value + "' ")));
        string totalprice = Convert.ToString(Convert.ToDouble(kitprice) * Convert.ToInt32(txtNoOfEpin.Value));

        SqlParameter[] arrParam = new SqlParameter[17];

        arrParam[0] = new SqlParameter("@RefRegNo", SqlDbType.VarChar, 50);
        if (txtUserName.Value == "")
        {
            arrParam[0].Value = "0";
        }
        else
        {
            arrParam[0].Value = objUT.GetRegistrationNo(txtUserName.Value);
        }
        arrParam[1] = new SqlParameter("@SEName", SqlDbType.VarChar, 50);
        arrParam[1].Value = txtName.Value;
        arrParam[2] = new SqlParameter("@SEAddress", SqlDbType.VarChar, 250);
        arrParam[2].Value = ""; //txtAddress.Value;
        arrParam[3] = new SqlParameter("@SEMobile", SqlDbType.VarChar, 25);
        arrParam[3].Value = "";
        arrParam[4] = new SqlParameter("@SECity", SqlDbType.VarChar, 50);
        arrParam[4].Value = "";//txtLocation.Value;
        arrParam[5] = new SqlParameter("@SEState", SqlDbType.VarChar, 50);
        arrParam[5].Value = "";// txtProvince.Value;
        arrParam[6] = new SqlParameter("@SEQty", SqlDbType.Int, 4);
        arrParam[6].Value = txtNoOfEpin.Value;
        arrParam[7] = new SqlParameter("@SEPaymode", SqlDbType.VarChar, 20);
        arrParam[7].Value = selPayMode.Value;

        if (selPayMode.Value != "Cash")
        {
            arrParam[8] = new SqlParameter("@SEPayDate", SqlDbType.DateTime);
            arrParam[8].Value = txtDate.Value;
            arrParam[9] = new SqlParameter("@SERefNo", SqlDbType.VarChar, 30);
            arrParam[9].Value = txtRef.Value;
            arrParam[10] = new SqlParameter("@SEBankName", SqlDbType.VarChar, 30);
            arrParam[10].Value = sellBank.Value;
        }
        else
        {
            arrParam[8] = new SqlParameter("@SEPayDate", SqlDbType.DateTime);
            arrParam[8].Value = txtDate.Value;
            arrParam[9] = new SqlParameter("@SERefNo", SqlDbType.VarChar, 30);
            arrParam[9].Value = "";
            arrParam[10] = new SqlParameter("@SEBankName", SqlDbType.VarChar, 30);
            arrParam[10].Value = "";
        }
        arrParam[11] = new SqlParameter("@SEAmount", SqlDbType.Decimal);
        arrParam[11].Value = Convert.ToDecimal(totalprice);

        arrParam[12] = new SqlParameter("@kitCode", SqlDbType.VarChar, 50);
        arrParam[12].Value = hfKitCode.Value;
        arrParam[13] = new SqlParameter("@kprice", SqlDbType.Decimal);
        arrParam[13].Value = Convert.ToDecimal(kitprice);

        arrParam[14] = new SqlParameter("@reqid", SqlDbType.Int);
        if (Session["regNo"] != null)
        {
            arrParam[14].Value = Convert.ToInt32(Session["regNo"].ToString());
        }
        else
        {
            arrParam[14].Value = 0;
        }
        arrParam[15] = new SqlParameter("@sellby", SqlDbType.BigInt);
        if (Session["ADID"] != null)
        {

            arrParam[15].Value = Session["ADID"].ToString();
        }
        else
        {
            arrParam[15].Value = 0;
        }

        arrParam[16] = new SqlParameter("@intResult", SqlDbType.Int);
        arrParam[16].Direction = ParameterDirection.Output;



        //************* Save Details in Database
        int intResult = objDUT.ExecuteSqlSP(arrParam, "SP_SaleNewEpin");

        if (intResult == 1)
        {
            decimal transNumber = Convert.ToDecimal(objDUT.GetScalar("Select Max(Sepinid) from soldEpin").ToString());
            Session.Remove("regNo");
            //Response.Redirect("SoldEpin.aspx?id=" + transNumber + "&r=" + longRegNo);
            Response.Redirect("showEpin.aspx?id=" + ViewState["regno"].ToString() + "");
        }
        else
        {

            errorT.InnerText = "Some Error";
            errorT.Attributes.Add("class", "alert alert-error");
            errorT.Visible = true;

        }
        //}
        //catch (Exception EX)
        //{
        //    errorT.InnerText = EX.Message;
        //    errorT.Attributes.Add("class", "alert alert-error");
        //}

    }
}