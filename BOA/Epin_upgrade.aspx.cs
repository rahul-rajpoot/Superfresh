using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class BOA_upgradeAccount : System.Web.UI.Page
{
    long lngRegNo;
    int payid, result1 = 0;
    DataUtility objDUT = new DataUtility();
    DataTable dt;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            if (Session["Akid"] != null)
            {
                dt = objDUT.GetDataTable("select * from kit_master where kid='" + Session["Akid"].ToString() + "'");


            }
            else
            {
                Response.Redirect("Login.aspx");
            }

        }
    }

    protected void btnstep2_Click(object sender, System.EventArgs e)
    {
        try
        {
            if (txt_evoucherno.Text != "")
            {
                if (objDUT.GetScalar("Select count(*) from kit_master k,Epin_master e  where k.kid=e.kid and k.kid='" + Session["Akid"].ToString() + "' and  e.Epinnumber='" + txt_evoucherno.Text + "' and e.RegNo=0 and e.eActive=1  and e.sepinid>0").ToString()!= "1")
                {
                    lblMsg.Text = "invalid Evoucher number";
                    return;
                }
                Save();

            }
            else
            {
                lblMsg.Visible = true;
                lblMsg.Text = "Please enter Evoucher number";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }
        }
        catch
        {
            lblMsg.Visible = true;
            lblMsg.Text = "Please Fill Correct Details";
            lblMsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

    }

    private void Save()
    {

        lngRegNo = Convert.ToInt64(Session["MaxReg"]);
        string strSqlMaxRegDetails = "select * from kit_master km left outer join  epin_master em on em.kid=km.kid where em.EpinNumber='" + txt_evoucherno.Text.Trim() + "'";
        DataTable dtRegDetails = objDUT.GetDataTable(strSqlMaxRegDetails);
        DateTime dd1 = DateTime.Now;
        string paymode = "E-Pin";
        string rdate = Convert.ToDateTime(dd1).ToString("dd/MM/yyyy");
        //rpayoutid = int.Parse(objDUT.GetScalar("Select max(payid+1) From payout").ToString());
        payid = int.Parse(objDUT.GetScalar("select isnull(max(payid),0) from payout").ToString());
        payid++;

        if (int.Parse(objDUT.GetScalar("Select count(*) From recharge_transaction where epinno = '" + txt_evoucherno.Text.Trim() + "'").ToString()) == 0)
        {
            SqlParameter[] objMemInsert = new SqlParameter[8];
            objMemInsert[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt, 8);
            objMemInsert[0].Value = Convert.ToInt64(Session["MaxReg"]);
            objMemInsert[1] = new SqlParameter("@kid", SqlDbType.Int, 8);
            objMemInsert[1].Value = Convert.ToInt32(Session["Akid"].ToString());            
            objMemInsert[2] = new SqlParameter("@paymentmode", SqlDbType.VarChar, 20);
            objMemInsert[2].Value ="E-Pin";
            objMemInsert[3] = new SqlParameter("@epinno", SqlDbType.VarChar, 20);
            objMemInsert[3].Value = txt_evoucherno.Text.Trim();
            
            objMemInsert[4] = new SqlParameter("@frid", SqlDbType.Int, 4);
            objMemInsert[4].Value = 0;
            objMemInsert[5] = new SqlParameter("@Pcollectby", SqlDbType.VarChar, 50);
            objMemInsert[5].Value = "";

            objMemInsert[6] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            objMemInsert[6].Direction = ParameterDirection.Output;
            objMemInsert[7] = new SqlParameter("@SPID", SqlDbType.Int, 4);
            objMemInsert[7].Value = 0;

            result1 = objDUT.ExecuteSqlSP(objMemInsert, "SP_UpgradeAccount");
          
            try
            {
                if (result1 ==0)
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "Member has been Activated Sucessfully";
                    lblMsg.ForeColor = System.Drawing.Color.Blue;
                    btnsave.Attributes.Add("disabled", "disabled");
                    //---------------- Send SMS
                    // HttpWebRequest myReq = (HttpWebRequest)WebRequest.Create("http://www.txtguru.in/imobile/api.php?username=moneylife&password=15033119&source=MLife&dmobile=91" + dtRegDetails.Rows[0]["mobile"].ToString() + "&message=Dear, " + dtRegDetails.Rows[0]["name"].ToString() + " Your Account has been Recharged Successfully . Visit http://www.MoneyLifeMarketing.com");
                    // WebResponse MyResponse = myReq.GetResponse();

                    Response.Redirect("success.aspx");



                }
                else
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "Please Retry";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }
                //sendEmail();
                //sendmailtoadmin();
                // sendmailtofranchisee();
            }
            catch (Exception ex)
            {
                lblMsg.Visible = true;
                lblMsg.Text = ex.Message;
            }
        }
        else
        {
            lblMsg.Visible = true;
            lblMsg.Text = "Epin Already Used ";
            lblMsg.ForeColor = System.Drawing.Color.Red;
        }
    }

    protected void btnstep3_Click(object sender, EventArgs ev)
    {
        Response.Redirect("upgradeAccount.aspx");
    }
}