using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class BOM_newupgradeaccount : System.Web.UI.Page
{
    long lngRegNo;
    int payid, result1 = 0;
    DataUtility objDUT = new DataUtility();
    Utility oobj = new Utility();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("login.aspx");
        }

        if (!IsPostBack)
        {
            bindkit();
            txtPayDate.Text = IndianTime.GetIndianTime().ToString("MM/dd/yyyy");
            checkstatusofpendingorder();
            //    getD(10);            
            //            lblMaintenance.Text = String.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"]), 0));
        }
    }
    protected void btnstep2_Click(object sender, EventArgs e)
    {
        error_back.Visible = true;
        //if (!btnstep2.Enabled)
        //{
        //    return;
        //}

        if (ddlkit.SelectedIndex == 0)
        {
            error_back.Attributes.Add("Class", "col-md-12 alert alert-warning");
            error_div.Text = "Select upgrade package.";
            error_div.Visible =true;
            return;
        }

        //if (ddlPay.SelectedIndex == 0)
        //{
        //    error_back.Attributes.Add("Class", "col-md-12 alert alert-warning");
        //    error_div.Text = "Select Payment mode";
        //    error_div.Visible = true;
        //    return;
        //}
        //if (ddlPay.SelectedValue == "E-Pin")
        //{
        //    if (txtEpin.Text == "")
        //    {
        //        error_back.Attributes.Add("Class", "col-md-12 alert alert-warning");
        //        error_div.Text = "Enter E-Pin";
        //        error_div.Visible = true;
        //        return;
        //    }

        //    int k = Convert.ToInt32(objDUT.GetScalar("select Count(*) from epin_master where epinNumber='" + txtEpin.Text.Trim() + "' and eActive=1 and regNo=0 and sepinid>0").ToString());
        //    if (k == 0)
        //    {
        //        error_back.Attributes.Add("Class", "col-md-12 alert alert-warning");
        //        error_div.Text = "Enter Valid E-Pin";
        //        error_div.Visible = true;
        //        return;
        //    }

        //    k = Convert.ToInt32(objDUT.GetScalar("select kid from epin_master where epinNumber='" + txtEpin.Text.Trim() + "' and eActive=1").ToString());
        //    if (k != Convert.ToInt32(ddlkit.SelectedValue))
        //    {
        //        error_back.Attributes.Add("Class", "col-md-12 alert alert-warning");
        //        error_div.Text = "Enter Valid E-Pin for selected product";
        //        error_div.Visible = true;
        //        return;
        //    }



        int intResult =Convert.ToInt32(objDUT.ExecuteSql("Update member_master set kid='" + ddlkit.SelectedValue + "', packageid='" + ddlkit.SelectedValue + "' where regno=" + Convert.ToInt32(Session["MaxReg"]) + "").ToString());
        Response.Redirect("Sell2.aspx");

        SqlParameter[] objMemInsert = new SqlParameter[5];

            objMemInsert[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt, 8);
            objMemInsert[0].Value = Convert.ToInt32(Session["MaxReg"]);
            objMemInsert[1] = new SqlParameter("@kid", SqlDbType.Int);
            objMemInsert[1].Value = Convert.ToInt32(ddlkit.SelectedValue);
            objMemInsert[2] = new SqlParameter("@payMode", SqlDbType.VarChar, 30);
            objMemInsert[2].Value = ddlPay.SelectedItem.Text;
            objMemInsert[3] = new SqlParameter("@epinno", SqlDbType.VarChar, 25);
            objMemInsert[3].Value = txtEpin.Text;
            objMemInsert[4] = new SqlParameter("@intResult", SqlDbType.Int);
            objMemInsert[4].Direction = ParameterDirection.Output;
            int intResult1 = objDUT.ExecuteSqlSP(objMemInsert, "Sp_recharge");

            if (intResult == 1)
            {
                error_back.Attributes.Add("Class", "col-md-12 alert alert-warning");
                error_div.Text = "Enter valid E-Pin";
                error_div.Visible = true;
                return;
            }
            if (intResult == 0)
            {
                error_back.Attributes.Add("Class", "col-md-12 alert alert-success");
                error_div.Text = "Account successfuly activated";
                error_div.Visible = true;
                btnstep2.Enabled = false;
                btnstep2.Enabled = false;
                return;
            }
            if (intResult == 3)
            {
                error_back.Attributes.Add("Class", "col-md-12 alert alert-warning");
                error_div.Text = "Your last request already pending, wait for admin approval";
                error_div.Visible = true;
                return;
            }
            if (intResult == 2)
            {
                error_back.Attributes.Add("Class", "col-md-12 alert alert-warning");
                error_div.Text = "There are some issue, try after sometime";
                error_div.Visible = true;
                return;
            }
        //}
        //else {
        //    Session["VMaxReg"] = Session["MaxReg"].ToString();
        //    Session["VKid"] = ddlkit.SelectedValue;            
        //    Response.Redirect("../Payment/PayU/Payrequest.aspx?id=J");            
        //}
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

    public void checkstatusofpendingorder()
    {
        int a = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where regno='" + Session["MaxReg"].ToString() +"' and confpayno>0").ToString());
        if (a >0)
        {
			error_back.Attributes.Add("Class", "col-md-12 alert alert-warning");
            error_div.Text = "Your account already activated";
            error_div.Visible = true;
			btnstep2.Enabled=false;
        }
        
    }

    public void bindkit()
    {

        DataTable dtt = objDUT.GetDataTable("select kid, kitcode, KitPrice from kit_master where kittype=1 and kitActive=1");
        if (dtt.Rows.Count > 0)
        {
            ddlkit.DataSource = dtt;
            ddlkit.DataTextField = "kitcode";
            ddlkit.DataValueField = "kid";
            ddlkit.DataBind();
            ddlkit.Items.Insert(0, "--Select Package--");
            ddlkit.SelectedIndex = 1;
        }
        lblKitPrice.Text = String.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["KitPrice"].ToString()));
        //int c = 0;
        //c = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where groupid='"+ Session["MaxReg"].ToString() +"' and kid=1").ToString());
        //if (c == 0)
        //{
        //    c = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where RegNo='" + Session["MaxReg"].ToString() + "' and kid=1").ToString());
        //}

        //for (int a = 1; a <= c; a++)
        //{
        //    ddlNoOfA.Items.Add(new ListItem(a.ToString(), a.ToString()));
        //}
        //ddlNoOfA.Items.Insert(0,new ListItem("Select no of account", "0"));
    }

    public void checkforupgrade()
    {

        int chekupgrade = Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where membership > 1 and confpayno = 1 and regno  = " + Session["MaxReg"] + " "));
        if (chekupgrade < 1)
        {
            error_div.Visible = true;
            error_div.Text = "You are not active member, please activate your account first by purchasing our products .!!! ";
            btnstep2.Enabled = false;
            di.Visible = true;
            return;
        }
        else
        {
            error_back.Visible = false;

        }
    }
    private void getD(int a)
    {
        DataTable dtt = objDUT.GetDataTable("select * from kit_master where kid=" + a + " ");
        if (dtt.Rows.Count > 0)
        {
            //lblkitpv.Text = String.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["boardBV"].ToString()));
            lblInDirectIncome.Text = String.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["kitBV"].ToString())/100);
            //lblInDirectIncome.Text = String.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["indirectIncome"].ToString()));
         //   lblkitprice.Text = String.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["KitPrice"].ToString()));
            lbldirectIncome.Text = String.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["directIncome"].ToString()));
            lblDailyPair.Text = String.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["PairRate"].ToString()));
  //          lblMaintenance.Text = String.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["productRequirement"].ToString()));
        }
    }

    protected void ddlkit_SelectedIndexChanged(object sender, EventArgs e)
    {
        error_back.Visible = false;
        if (ddlkit.SelectedIndex > 0)
        {
            

            DataTable d = objDUT.GetDataTable("select Km.kitPrice, km.kitCode from kit_master km where km.kid='" + ddlkit.SelectedValue + "'");
            //lblKitPrice.Text = d.Rows[0]["kitPrice"].ToString();
            if (d.Rows.Count > 0)
            {
                lblKitPrice.Text = String.Format("{0:f}", Convert.ToDouble(d.Rows[0]["KitPrice"].ToString()));
                GV.DataSource = d;
                GV.DataBind();
            }
            else
            {
                getD(Convert.ToInt32(ddlkit.SelectedValue));
            }

        }
        else
        {
            //lblkitpv.Text = "";
            //lblkitprice.Text = "";
            lbldirectIncome.Text = "";
            lblDailyPair.Text = "";
            //lblMaintenance.Text = "";
        }

    }

 
}