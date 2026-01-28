using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;

public partial class BOA_ActivateM : System.Web.UI.Page
{
    SqlDataReader sdr = null;
    DataUtility objDUT = new DataUtility();
    long regno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString.Count > 0)
        {
            regno = Convert.ToInt64(Request.QueryString[0].ToString());
            Session["MaxReg"] = regno;
        }
        if (!Page.IsPostBack)
        {
            int a = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where regno='" + Session["MaxReg"].ToString() + "' and confpayno=0").ToString());
            if (a <= 0)
            { 
                btUpdate.Enabled = false;            
                lblE.Visible = true;
                lblMsg.Text = "Account already active";
            }

            if (Session["ADID"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (Request.QueryString.Count <= 0)
            {
                Response.Redirect("Default.aspx");
            }
            LabelFill();
        }
    }

    private void LabelFill()
    {
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@regno", SqlDbType.VarChar, 100);
        param[0].Value = regno;
        sdr = objDUT.GetDataReaderSP(param, "Sp_viewprofile");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                lbl_fullname.Text = sdr["Name"].ToString();
                lblUsername.Text = sdr["loginid"].ToString();
                lbl_birthday.Text = sdr["birthday"].ToString();
                lbl_gender.Text = sdr["Gender"].ToString();
                lbl_fhname.Text = sdr["fat_husname"].ToString();
                lbl_regname.Text = sdr["RegistrationDate"].ToString();
                lbl_email.Text = sdr["emailID"].ToString();
                lbl_mobile.Text = sdr["mobile"].ToString();
                //lbl_pan.Text = sdr["panno"].ToString();
                //lbl_username.Text = sdr["loginid"].ToString();
                // lbl_answer.Text = sdr["firstS_ANS"].ToString();
                lbl_bankname.Text = sdr["coreBank"].ToString();
                // lbl_branchcode.Text = sdr["branchCode"].ToString();
                lbl_ifsccode.Text = sdr["IFSCCode"].ToString();
                lbl_accountno.Text = sdr["accountNo"].ToString();
                lbl_address.Text = sdr["address"].ToString();
                lbl_state.Text = sdr["ostate"].ToString();
                lbl_country.Text = sdr["CountryName"].ToString();
                // landmark.Text = sdr["landmark"].ToString();
                lbl_pincode.Text = sdr["pincode"].ToString();
                lbl_city.Text = sdr["oCity"].ToString();

                lblSPUser.Text = sdr["spLoginid"].ToString();
                lblSPName.Text = sdr["sName"].ToString();
                string image_name = sdr["profileImage"].ToString();
            }
        }
        sdr.Close();

        sdr.Dispose();

    }

    protected void btUpdate_Click(object sender, EventArgs e)
    {
        int a = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where regno='"+ Session["MaxReg"].ToString() +"' and confpayno=0").ToString());
        btUpdate.Enabled = false;
        Button1.Enabled = false;
        if (a > 0)
        {

            SqlParameter[] objMemInsert = new SqlParameter[4];

            objMemInsert[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt, 8);
            objMemInsert[0].Value = Convert.ToInt64(Session["MaxReg"].ToString());
            objMemInsert[1] = new SqlParameter("@activeBy", SqlDbType.BigInt, 8);
            objMemInsert[1].Value = Convert.ToInt64(Session["ADID"].ToString());
            objMemInsert[2] = new SqlParameter("@activateIP", SqlDbType.VarChar, 200);
            objMemInsert[2].Value = GetIpValue();
            objMemInsert[3] = new SqlParameter("@intResult", SqlDbType.Int);
            objMemInsert[3].Direction = ParameterDirection.Output;
            //objMemInsert[4] = new SqlParameter("@Status", SqlDbType.Int);
            //objMemInsert[4].Value = "1";
            int res = objDUT.ExecuteSqlSP(objMemInsert, "usp_activateM");

            lblE.Visible = true;

            if (res == 0)
                lblMsg.Text = "Account converted as active account";
            else
                lblMsg.Text = "Some issue";

            btUpdate.Enabled = false;
            Button1.Enabled = false;
        }
        else
        {
            lblMsg.Text = "Account already active";

        }
    }
    public string GetIpValue()
    {
        string ipAdd = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
        if (string.IsNullOrEmpty(ipAdd))
        {
            ipAdd = Request.ServerVariables["REMOTE_ADDR"];
        }
        return ipAdd;
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        int a = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where regno='" + Session["MaxReg"].ToString() + "' and confpayno=0 and active=0").ToString());
        btUpdate.Enabled = false;
        Button1.Enabled = false;
        if (a > 0)
        {

            SqlParameter[] objMemInsert = new SqlParameter[5];

            objMemInsert[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt, 8);
            objMemInsert[0].Value = Convert.ToInt64(Session["MaxReg"].ToString());
            objMemInsert[1] = new SqlParameter("@activeBy", SqlDbType.BigInt, 8);
            objMemInsert[1].Value = Convert.ToInt64(Session["ADID"].ToString());
            objMemInsert[2] = new SqlParameter("@activateIP", SqlDbType.VarChar, 200);
            objMemInsert[2].Value = GetIpValue();
            objMemInsert[3] = new SqlParameter("@intResult", SqlDbType.Int);
            objMemInsert[3].Direction = ParameterDirection.Output;
            objMemInsert[4] = new SqlParameter("@Status", SqlDbType.Int);
            objMemInsert[4].Value = "2";
            int res = objDUT.ExecuteSqlSP(objMemInsert, "usp_activateM");

            lblE.Visible = true;
            if (res == 0)
                lblMsg.Text = "Account declined";
            else
                lblMsg.Text = "Some issue";

            btUpdate.Enabled = false;
            Button1.Enabled = false;
        }
    }
}