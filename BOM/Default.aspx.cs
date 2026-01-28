using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Text;
public partial class BOM_nEWDefault : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty, maxregCookies = string.Empty;
    long leftChild = 0, rightChild=0;
    protected void Page_Load(object sender, EventArgs e)
    {

        if (Session["Mloginid"]==null)
        {
            Response.Redirect("login.aspx?redirectUrl=" + url);
        }
        string regno = string.Empty;
        SqlParameter[] param = new SqlParameter[1];
        param[0] = new SqlParameter("@loginid", SqlDbType.VarChar, 50);
        param[0].Value = Session["Mloginid"].ToString();
        DataTable sdr = objDUT.GetDataTableSP(param, "Sp_NewMemberDetails");
        Member_Details mdetails = new Member_Details();
        int counting = Convert.ToInt32(objDUT.GetScalar("select limits from settings where caption='CompanyID'"));
        
        if (sdr.Rows.Count > 0)
        {
            string image_name = sdr.Rows[0]["profileImage"].ToString();
            imgc_d.Src = "../" + image_name + "";
            lbl_userid.Text = sdr.Rows[0]["Username"].ToString();
            lbl_usrename.Text = sdr.Rows[0]["Name"].ToString();
            lbl_Package.Text = sdr.Rows[0]["PACKAGE"].ToString();
            lbl_doj.Text = sdr.Rows[0]["DOJ"].ToString();
            lbl_SponsorID.Text = sdr.Rows[0]["SpoUsername"].ToString();// +"/"+ sdr.Rows[0]["introSide"].ToString();
            lbl_ParentID.Text = sdr.Rows[0]["ParentUsername"].ToString() + "/" + sdr.Rows[0]["parentSideB"].ToString();
            Session["MaxRegn"] = sdr.Rows[0]["regno"].ToString();
            lbl_Direct.Text = Convert.ToString(objDUT.GetScalar("select count(*) from member_master where introregno=" + Session["MaxRegn"] + "  and confpayno>0"));
            lblgreen.Text = Convert.ToString(objDUT.GetScalar("select count(*) from member_master where introregno=" + Session["MaxRegn"] + ""));

            lblPack.Text = sdr.Rows[0]["PACKAGE"].ToString();
            lblPMR.Text =String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select pvForComm from slabrates where Levels=(Select lvlid from member_master where regno='" + Session["MaxRegn"].ToString() + "')").ToString()));

            //____________
            /*
            DateTime lastOD;
            Double r = Convert.ToDouble(lblPMR.Text);
            DateTime toDate = DateTime.UtcNow.AddHours(8.00);
            int a = 0;
            try
            {
                if (Convert.ToInt32(objDUT.GetScalar("Select Count(orderdate) from product_order where regno='" + Session["MaxRegn"].ToString() + "' and status not in(0,2)").ToString()) > 0)
                {
                    SqlParameter[] objMemInsert = new SqlParameter[2];
                    objMemInsert[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt, 8);
                    objMemInsert[0].Value = Convert.ToInt64(Session["MaxReg"].ToString());
                    objMemInsert[1] = new SqlParameter("@intResult", SqlDbType.Int);
                    objMemInsert[1].Direction = ParameterDirection.Output;

                    a = Convert.ToInt32(objDUT.ExecuteSqlSP(objMemInsert, "usp_lastMaintenanceDate"));
                }
                else
                {
                    lastOD = Convert.ToDateTime(objDUT.GetScalar("Select regdate from Member_master where regno='" + Session["MaxRegn"].ToString() + "'").ToString());
                    TimeSpan dif = toDate.Subtract(lastOD);
                    a = dif.Days;
                }
            }
            catch
            {
                a = 0;
            }
            //lastOD = DateTime.Now.AddDays(-20);
            
            
            int day = 28 - a;
            if (day < 0)
                day = 0;

            double dp = 100 * day / 28;
            
            //____________
            pp.Attributes.Add("data-percent", dp.ToString());
            pp.Attributes.Add("data-title", day.ToString());
            */
            //************* get balance
            lblW1.Text =String.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"].ToString()), 0));
            lblSignupIncome.Text = String.Format("{0:f}", lblW1.Text);
            lblMerit.Text = String.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"].ToString()), 1));
            
        }

        topRow();
        bindofferimg();
    }
    protected void topRow()
    {
        int payid = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0) from payout").ToString());
        payid++;


        string t = objDUT.GetScalar("select count(regno) from member_master where introregno= '" + Session["MaxReg"] + "'").ToString();
        lblTotalMember.Text = t;

        lblTodayMemberR.Text = objDUT.GetScalar("select  count(*)  from  member_master where introregno='" + Session["MaxReg"] + "' and ConfpayNo>0").ToString();

        lblCPBV.Text = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select  PBV  from  member_payout where regno='" + Session["MaxReg"] + "' and payid='"+ payid +"'"))).ToString();
        lblTPBV.Text = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select  sum(PBV)  from  member_payout where regno='" + Session["MaxReg"] + "'"))).ToString();

        lblCGBV.Text = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select  (PBV+GBV)  from  member_payout where regno='" + Session["MaxReg"] + "' and payid='" + payid + "'"))).ToString();
        lblTGBV.Text = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select  sum(GBV+PBV)  from  member_payout where regno='" + Session["MaxReg"] + "'"))).ToString();

        lblCPoint.Text = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select  (PBVA+GBVA)  from  member_payout where regno='" + Session["MaxReg"] + "' and payid='" + payid + "'"))).ToString();
        lblTPoint.Text = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select  sum(PBVA+GBVA)  from  member_payout where regno='" + Session["MaxReg"] + "'"))).ToString();

        lbltotalOrder.Text = objDUT.GetScalar("select  count(mpoid) from  product_order  where    regno='" + Session["MaxReg"] + "'").ToString();
        lbltotalOrderC.Text = objDUT.GetScalar("select  count(mpoid) from  product_order  where  Status=1  and regno='" + Session["MaxReg"] + "'").ToString();

		//***************************************************************
		
        //*********** Incomes *************
        lblMissedEarning.Text = objDUT.GetScalar("Select Designame from Slabrates where levels=(select lvlid from member_master where regno='" + Session["MaxReg"].ToString() + "')").ToString();

        int maxPay = Convert.ToInt32(objDUT.GetScalar("select (isnull(max(payid),0)+1) from payout").ToString());

        lblDirectIncome.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(sum(credit),0) from member_account where regno='"+ Session["MaxReg"].ToString() +"' and walletType=0 and transtype='directIncome'").ToString()));        
//        lblIndirectIncome.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(sum(credit),0) from member_account where regno='" + Session["MaxReg"].ToString() + "' and walletType=0 and transtype='indirectIncome' and payid='" + maxPay + "'").ToString()));


  //      lblCarIncome.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(sum(credit),0) from member_account where regno='" + Session["MaxReg"].ToString() + "' and walletType=0 and transtype not in('directIncome','deposit')").ToString()));
		
		//lblSignupIncome.Text=String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(sum(credit),0) from member_account where regno='" + Session["MaxReg"].ToString() + "' and walletType=0 and transtype='SignUpincome' and payid='" + maxPay + "'").ToString()));
		
        

        lblLevelIncome.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(sum(credit),0) from member_account where regno='" + Session["MaxReg"].ToString() + "' and walletType=0 and transtype='levelIncome' and payid='" + maxPay + "'").ToString()));
		
        if (CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"].ToString()), 0)<= 0)
        {
            lblDirectIncome.Text = "0.00";
    //        lblIndirectIncome.Text = "0.00";
      //      lblCarIncome.Text = "0.00";
            //lblLeadershipBonus.Text = "0.00";
            lblLevelIncome.Text = "0.00";
        }

        
        //****************************

        lblavailcard.Text = objDUT.GetScalar("select count(epinid) from epin_master em inner join soldepin sp on em.sepinid=sp.sepinid where sp.sepinid>0 and em.regno=0 and sp.RefRegNo='" + Session["MaxReg"] + "'").ToString();
        lbllnkcard.Text = objDUT.GetScalar("select count(epinid) from epin_master em inner join soldepin sp on em.sepinid=sp.sepinid where sp.sepinid>0 and em.regno>0  and sp.RefRegNo='" + Session["MaxReg"] + "'").ToString();
        lblallotcard.Text = objDUT.GetScalar("select count(epinid) from epin_master em inner join soldepin sp on em.sepinid=sp.sepinid where sp.sepinid>0   and sp.RefRegNo='" + Session["MaxReg"] + "'").ToString();

        string a =objDUT.GetScalar("Select S.DesigName from member_master M, slabrates S where M.regno='" + Session["MaxReg"].ToString() + "' and M.lvlid=S.levels").ToString();
        if (a == "Distributor")
        {
            lblActive.Text = a;
            ac.Attributes.Remove("class");
            ac.Attributes.Add("class", "color20");
        }
        else {
            lblActive.Text = a;
            ac.Attributes.Remove("class");
            ac.Attributes.Add("class","color12");
        }

    }

    public void bindofferimg()
    {
        //  return;
        int cnt = 0;
        DataUtility _objdut = new DataUtility();
        DataTable dt = _objdut.GetDataTable("select Types ,imgid from offerImg where  isactive =1 and isdeleted= 0 ");
        if (dt.Rows.Count > 0)
        {
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                if (Convert.ToInt32(dt.Rows[i]["Types"]) == 2 || Convert.ToInt32(dt.Rows[i]["Types"]) == 3)
                {
                    string img = Convert.ToString(_objdut.GetScalar("select Imgurl from offerImg where  isactive =1  and imgid='" + Convert.ToInt32(dt.Rows[i]["imgid"]) + "' and Types='" + Convert.ToInt32(dt.Rows[i]["Types"]) + "' "));
                    //imgg.ImageUrl = img;
                    bindpopup(img);
                    cnt++;
                }
            }
        }
        else
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "Close Modal Popup", "Closepopup();", true);
        }
        if (cnt < 1)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "Close Modal Popup", "Closepopup();", true);
        }
    }
    public void bindpopup(string msg)
    {
        StringBuilder strb = new StringBuilder();
        strb.Append("<div class='modal fade' id='myModal' role='dialog' data-backdrop='static' data-keyboard='false'>");
        strb.Append("<div class='modal-dialog'>");
        //  <!-- Modal content-->
        strb.Append("<div class='modal-content'>");
        strb.Append("<div class='modal-body' style='padding: 0px;'>");
        strb.Append("<button type='button' class='close' data-dismiss='modal' style='position: absolute;right: 0px;background: #fff;opacity: 1;padding: 5px 10px;   border-radius: 50%;margin-right: -20px;margin-top: -10px;'>×</button>");
        //strb.Append("<asp:Image ID='"+ msg +"' runat='server' Style='width:100%' />");
        strb.Append("<img src=" + msg + " Style='width:100%' />");
        strb.Append("</div>");
        strb.Append("</div>");
        strb.Append("</div>");
        strb.Append("</div>");
        litpopup.Text = strb.ToString();
    }

}