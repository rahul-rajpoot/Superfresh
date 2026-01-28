using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Text;
using System.IO;
using System.Data.SqlClient;
using System.Data;

public partial class BOM_cWallet : System.Web.UI.Page
{
    int ICount = 0;
    DataUtility OBj = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            //ICount = Convert.ToInt32(OBj.GetScalar("Select Count(*) from Log_Req_BTC where regno=" + Session["MaxReg"].ToString() + "  "));
            //if (ICount > 0)
            //{
            //    ICount = Convert.ToInt32(OBj.GetScalar("Select top 1 IsApprove from Log_Req_BTC where regno=" + Session["MaxReg"].ToString() + "  order by id desc"));
            //    if (ICount == 0)
            //    {
            //        errorT.Visible = true;
            //        errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button> Update request is pending! <strong></strong> ";
            //        errorT.Attributes.Add("class", "alert alert-error");
            //        errorT.Visible = true;
            //    }
            //    else
            //    {
            //        txtBTCAddress.Text = OBj.GetScalar("Select BTC_Address from member_Master where regno=" + Session["MaxReg"].ToString() + "").ToString();
            //        if (txtBTCAddress.Text != "")
            //        {
            //            txtBTCAddress.Enabled = false;
            //        }
            //    }
            //}
            //else
            //{
                txtBTCAddress.Text = OBj.GetScalar("Select BTC_Address from member_Master where regno=" + Session["MaxReg"].ToString() + "").ToString();
                txtTokenWallet.Text = OBj.GetScalar("Select tokenWallet from member_Master where regno=" + Session["MaxReg"].ToString() + "").ToString();
            //}
        }

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        if (txtBTCAddress.Text != "")
        {
            try
            {

                String U = "https://api.blockcypher.com/v1/btc/main/addrs/" + txtBTCAddress.Text.Trim();

                HttpWebRequest webReq = (HttpWebRequest)WebRequest.Create(U);
                webReq.Credentials = CredentialCache.DefaultCredentials;
                WebResponse webRes = webReq.GetResponse();
                Stream DataStream2 = webRes.GetResponseStream();
                StreamReader reader1 = new StreamReader(DataStream2);
                String responseFromServer = reader1.ReadToEnd();


                //ICount = Convert.ToInt32(OBj.GetScalar("Select Count(*) from Member_Master where regno=" + Session["MaxReg"].ToString() + " and isnull(BTC_Address,'')<>'' "));
                //if (ICount == 0)
                //{
                //    int IntBTCA = OBj.ExecuteSql("Insert into Log_Req_BTC (Regno,OldAddress, NewAddress ) values ( '" + Session["MaxReg"].ToString() + "','" + txtOldBTCAddress.Text.Trim() + "', '" + txtBTCAddress.Text.Trim() + "' )");
                //    int IntBTC = OBj.ExecuteSql("Update Member_Master Set BTC_Address='" + txtBTCAddress.Text.Trim() + "' where regno=" + Session["MaxReg"].ToString() + "");
                //    errorT.Visible = true;
                //    errorT.InnerText = "Update BTC Address, please wait confirmation from administrator!!";

                //    errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button> Updated BTC Address <strong></strong> ";
                //    errorT.Attributes.Add("class", "alert alert-success");
                //    errorT.Visible = true;
                //}
                //else
                //{
                        SqlParameter[] objMemInsert = new SqlParameter[4];

                        objMemInsert[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt, 8);
                        objMemInsert[0].Value = Convert.ToInt64(Session["MaxReg"].ToString());

                        objMemInsert[1] = new SqlParameter("@wAddress", SqlDbType.VarChar, 100);
                        objMemInsert[1].Value = txtBTCAddress.Text.Trim();

                        objMemInsert[2] = new SqlParameter("@IP", SqlDbType.VarChar, 200);
                        objMemInsert[2].Value = GetIpValue();

                        objMemInsert[3] = new SqlParameter("@intResult", SqlDbType.Int);
                        objMemInsert[3].Direction = ParameterDirection.Output;

                        int intResult = OBj.ExecuteSqlSP(objMemInsert, "usp_UpdateCryptoWallet");

                        if(intResult==0)
                        {

                            errorT.Visible = true;
                            errorT.InnerText = "BTC Address updated";
                            errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>BTC Address updated<strong></strong>";
                            errorT.Attributes.Add("class", "alert alert-success");
                            errorT.Visible = true;
                        }
                        if (intResult > 0)
                        {

                            errorT.Visible = true;
                            errorT.InnerText = "Some issue in updation, try after sometime";
                            errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>Some issue in updation, try after sometime<strong></strong>";
                            errorT.Attributes.Add("class", "alert alert-success");
                            errorT.Visible = true;
                        }

                //}
            }
            catch
            {
                errorT.Visible = true;
                errorT.InnerText = "Invalid BTC Address!!";

                errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error BTC : </strong>" + " Please Enter Valid BTC Address";
                errorT.Attributes.Add("class", "alert alert-error");
                errorT.Visible = true;


            }
        }
        else
        {

            txtBTCAddress.Focus();
            errorT.Visible = true;
            errorT.InnerText = "Enter BTC Address!!";

            errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Enter BTC Address </strong>";
            errorT.Attributes.Add("class", "alert alert-error");
            errorT.Visible = true;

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

    protected void Button2_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(txtTokenWallet.Text.Trim()))
        {
            errorT.Visible = true;
            errorT.InnerText = "Enter Token Wallet Address";
            errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>Enter Token Wallet Address<strong></strong>";
            errorT.Attributes.Add("class", "alert alert-success");
            errorT.Visible = true;
            txtTokenWallet.Focus();
            return;
        }
          try
            {

                SqlParameter[] objMemInsert = new SqlParameter[4];

                objMemInsert[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt, 8);
                objMemInsert[0].Value = Convert.ToInt64(Session["MaxReg"].ToString());

                objMemInsert[1] = new SqlParameter("@wAddress", SqlDbType.VarChar, 100);
                objMemInsert[1].Value = txtTokenWallet.Text.Trim();

                objMemInsert[2] = new SqlParameter("@IP", SqlDbType.VarChar, 200);
                objMemInsert[2].Value = GetIpValue();

                objMemInsert[3] = new SqlParameter("@intResult", SqlDbType.Int);
                objMemInsert[3].Direction = ParameterDirection.Output;

                int intResult = OBj.ExecuteSqlSP(objMemInsert, "usp_UpdateTokenWallet");

                if (intResult == 0)
                {

                    errorT.Visible = true;
                    errorT.InnerText = "Token Wallet Address updated";
                    errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>Token Wallet Address updated<strong></strong>";
                    errorT.Attributes.Add("class", "alert alert-success");
                    errorT.Visible = true;
                }
                if (intResult > 0)
                {

                    errorT.Visible = true;
                    errorT.InnerText = "Some issue in updation, try after sometime";
                    errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>Some issue in updation, try after sometime<strong></strong>";
                    errorT.Attributes.Add("class", "alert alert-success");
                    errorT.Visible = true;
                }

                //}
            }
            catch
            {
                errorT.Visible = true;
                errorT.InnerText = "Invalid Token Wallet";

                errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error Token: </strong>" + " Please Enter Valid Token Wallet Address";
                errorT.Attributes.Add("class", "alert alert-error");
                errorT.Visible = true;


            }
        
    }
}