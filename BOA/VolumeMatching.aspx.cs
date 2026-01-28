using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;

public partial class BOA_LegStatus : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    long lngRegNo, lngRegNoIntro, lngIntroRegNo;
    static int ctr = 0;
    SqlCommand cmd = new SqlCommand();
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlDataReader sdr;
    DataTable dt;
    int roleID;
    int counter = 0;
    int active;
    long LChild, RChild;
    double KitPV = 0;
    long mregno = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] != null)
        {

        }
        else
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            try
            {
                Session["MaxReg1"] = null;
                if (Session["MaxReg1"] == null)
                {
                    mregno = Convert.ToInt64(Session["MaxReg"].ToString());
                }
                else
                {
                    mregno = Convert.ToInt64(Session["MaxReg1"].ToString());
                }
                long ChildLeft = 0, ChildRight = 0;
                try
                {
                    ChildLeft = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + mregno + " and parentSideB='L'").ToString());
                }
                catch
                {
                    ChildLeft = 0;
                }
                try
                {
                    ChildRight = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + mregno + " and parentSideB='R'").ToString());
                }
                catch
                {
                    ChildRight = 0;
                }
                if (mregno != 0)
                {
                    BindFirst(mregno);
                    if (ChildLeft != 0)
                    {
                        BindSecond(ChildLeft);
                        Img2.Enabled = true;
                        lblname2.Enabled = true;
                    }
                    else
                    {
                        fillsecond();
                        Img2.Enabled = false;
                        lblname2.Enabled = false;
                    }
                    if (ChildRight != 0)
                    {
                        BindThird(ChildRight);
                        Img3.Enabled = true;
                        Label38.Enabled = true;
                    }
                    else
                    {
                        fillThird();
                        Img3.Enabled = false;
                        Label38.Enabled = false;
                    }
                }
            }
            catch (Exception ex)
            {

            }
        }
    }
    protected void BindFirst(long regno)
    {
        counter = counter + 1;
        ImageButton hl = new ImageButton();
        string hp = "Img1";
        hl = (ImageButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(hp);
        hl.CommandArgument = regno.ToString();
        hl.ImageUrl = "../img/2.gif";
        LinkButton hl1 = new LinkButton();
        string hp1 = "lblname1";
        hl1 = (LinkButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(hp1);
        hl1.CommandArgument = regno.ToString();
        if (Convert.ToInt32(objDUT.GetScalar("select isnull(active,0) from member_master where regno=" + regno + "")) == 1)
        {
            int totalpv = Convert.ToInt32(objDUT.GetScalar("select top 1 rkid from recharge_transaction where regno=" + regno + " order by rid desc"));
            if (totalpv == 4)
            {
                hl.ImageUrl = "../img/BLUE_kit.gif";
            }
            if (totalpv == 3)
            {
                hl.ImageUrl = "../img/GREEN_kit.gif";
            }
            if (totalpv == 2)
            {
                hl.ImageUrl = "../img/yellow_kit.gif";
            }
            if (totalpv < 3)
            {
                double totalpv2 = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(pbv),0)/10 from member_payout where regno=" + regno + ""));
                if (totalpv2 > 0 && totalpv2 < 500)
                {
                    hl.ImageUrl = "../img/yellow_kit.gif";
                }

            }
        }
        else
        {
            hl.ImageUrl = "../img/Gray_kit.gif";
        }
        int maxPayId = Convert.ToInt32(objDUT.GetScalar("Select isnull(max(Payid),0) from Payout").ToString());
        maxPayId++;
        long ChildLeft = 0, ChildRight = 0;
        try
        {
            ChildLeft = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + regno + " and parentSideB='L'").ToString());
        }
        catch
        {
            ChildLeft = 0;
        }
        try
        {
            ChildRight = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + regno + " and parentSideB='R'").ToString());
        }
        catch
        {
            ChildRight = 0;
        }
        if (regno > 0)
        {
            DataTable dt = objDUT.GetDataTable("select top 5 invno1=isnull(invno,'N/A'),invdate,totalamount,totalbv,totalpv=(totalbv*10)/100 from product_order where isnull(status,0)=1 and regno=" + regno + " order by mpoid desc");
            if (dt.Rows.Count > 0)
            {
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
            else
            {
                GridView1.DataSource = null;
                GridView1.DataBind();
            }
        }
        try
        {
            DataTable _GPLP = objDUT.GetDataTable("Select  ISNULL( noofmembersgraycurrent  , 0) AS 'TotalGray' from Member_Downline where regno='" + regno + "' and childregno='" + ChildLeft + "'");
            if (_GPLP.Rows.Count > 0)
            {
                DataTable dtlT = objDUT.GetDataTable("Select  (noofmembers-noofmemberscurrent) as 'PreviousMemberL',  noofmemberscurrent  as 'CurrentMemberL' , noofmembers  as 'TotalMemberL' , remainingMembers as 'CFMemberL'  , noofmemberscurrent as 'CurrentL' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildLeft + "");
                if (dtlT.Rows.Count > 0)
                {
                    int TGML = 0, TGCL = 0, TGPL = 0;
                    TGML = Convert.ToInt32(objDUT.GetScalar(" Select noofmembersGraycurrent from Member_downline  where regno=" + regno + "  and childregno= " + ChildLeft));
                    TGCL = Convert.ToInt32(objDUT.GetScalar("Select  LGray from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'"));
                    TGPL = TGML - TGCL;
                    Label14.Text = TGPL.ToString();
                    if (Convert.ToInt32(Label14.Text) < 0)
                    {
                        Label14.Text = "0";
                    }
                }
                if (Convert.ToInt32(objDUT.GetScalar("Select  count(*) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString()) > 0)
                {
                    Label15.Text = objDUT.GetScalar("Select  isnull(LGray,0) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString();
                    if (Convert.ToInt32(Label15.Text) < 0)
                    {
                        Label15.Text = "0";
                    }
                }
                else
                {
                    Label15.Text = "0";
                }
                Label16.Text = _GPLP.Rows[0]["TotalGray"].ToString();
                if (Convert.ToInt32(Label16.Text) < 0)
                {
                    Label16.Text = "0";
                }
            }
            else
            {
                Label14.Text = "0";
                Label15.Text = "0";
                Label16.Text = "0";
            }
            DataTable _GPRP = objDUT.GetDataTable("Select ISNULL(noofmembersgraycurrent, 0) AS 'TotalGray' from Member_Downline where regno='" + regno + "' and childregno='" + ChildRight + "'");
            if (_GPRP.Rows.Count > 0)
            {
                DataTable dtrT = objDUT.GetDataTable("Select (noofmembers-noofmemberscurrent) as 'PreviousMemberR',  noofmemberscurrent  as 'CurrentMemberR' , noofmembers  as 'TotalMemberR' , remainingMembers as 'CFMemberR'  , noofmemberscurrent as 'CurrentR' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildRight + "");
                if (dtrT.Rows.Count > 0)
                {
                    int TGMR = 0, TGCR = 0, TGPR = 0;
                    TGMR = Convert.ToInt32(objDUT.GetScalar(" Select noofmembersGraycurrent from Member_downline  where regno=" + regno + "  and childregno= " + ChildRight));
                    TGCR = Convert.ToInt32(objDUT.GetScalar("Select  RGray from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'"));
                    TGPR = TGMR - TGCR;
                    Label17.Text = TGPR.ToString();
                    if (Convert.ToInt32(Label17.Text) < 0)
                    {
                        Label17.Text = "0";
                    }
                }
                if (Convert.ToInt32(objDUT.GetScalar("Select  count(*) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString()) > 0)
                {
                    Label18.Text = objDUT.GetScalar("Select  isnull(RGray,0) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString();
                    if (Convert.ToInt32(Label18.Text) < 0)
                    {
                        Label18.Text = "0";
                    }
                }
                else
                {
                    Label18.Text = "0";
                }
                Label19.Text = _GPRP.Rows[0]["TotalGray"].ToString();
                if (Convert.ToInt32(Label19.Text) < 0)
                {
                    Label19.Text = "0";
                }
            }
            else
            {
                Label19.Text = "0";
                Label18.Text = "0";
                Label17.Text = "0";
            }
            // Active Member Details
            DataTable dtlT2 = objDUT.GetDataTable("Select (noofmembers-noofmemberscurrent) as 'PreviousMemberL',  noofmemberscurrent  as 'CurrentMemberL' , noofmembers  as 'TotalMemberL' , remainingMembers as 'CFMemberL'  , noofmemberscurrent as 'CurrentL' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildLeft + "");
            DataTable dtrT2 = objDUT.GetDataTable("Select (noofmembers-noofmemberscurrent) as 'PreviousMemberR',  noofmemberscurrent  as 'CurrentMemberR' , noofmembers  as 'TotalMemberR' , remainingMembers as 'CFMemberR'  , noofmemberscurrent as 'CurrentR' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildRight + "");
            if (dtlT2.Rows.Count > 0)
            {
                Label2.Text = dtlT2.Rows[0]["PreviousMemberL"].ToString();
                Label3.Text = dtlT2.Rows[0]["CurrentMemberL"].ToString();
                Label4.Text = dtlT2.Rows[0]["TotalMemberL"].ToString();
                aACTTOTL1.HRef = "TeamList.aspx?ID="+regno+"&Type=A&Side=L&Pay=all";
                aACTL1.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=L&Pay=current";
            }
            else
            {
                Label2.Text = "0";
                Label3.Text = "0";
                Label4.Text = "0";

            }
            if (dtrT2.Rows.Count > 0)
            {
                Label5.Text = dtrT2.Rows[0]["PreviousMemberR"].ToString();
                Label6.Text = dtrT2.Rows[0]["CurrentMemberR"].ToString();
                Label7.Text = dtrT2.Rows[0]["TotalMemberR"].ToString();
                aACTTOTR1.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=R&Pay=all";
                aACTR1.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=R&Pay=current";
            }
            else
            {
                Label5.Text = "0";
                Label6.Text = "0";
                Label7.Text = "0";
            }
            /// End Of Active Member
            /// Detailos O fPV
            DataTable pvLT = objDUT.GetDataTable("Select (totalPV - totalPvCurrent) as 'PPV' ,  totalPV as 'CPV' , totalPvCurrent as 'TPV' from Member_downline where regno=" + regno + " and  childregno=" + ChildLeft + "");
            DataTable pvRT = objDUT.GetDataTable("Select (totalPV - totalPvCurrent) as 'PPV' ,  totalPV as 'CPV' , totalPvCurrent as 'TPV' from Member_downline where regno=" + regno + " and  childregno=" + ChildRight + "");
            if (pvLT.Rows.Count > 0)
            {
                Label8.Text = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["PPV"].ToString()));
                Label9.Text = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["TPV"].ToString()));
                Label10.Text = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["CPV"].ToString()));
                achL1.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=L&pay=current&type=A";
                aTOTL1.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=L&pay=all&type=A";
            }
            else
            {
                Label8.Text = "0";
                Label9.Text = "0";
                Label10.Text = "0";
            }
            if (pvRT.Rows.Count > 0)
            {
                Label11.Text = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["PPV"].ToString()));
                Label12.Text = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["TPV"].ToString()));
                Label13.Text = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["CPV"].ToString()));
                aR1.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=R&pay=current&type=A";
                aTOTR1.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=R&pay=all&type=A";
            }
            else
            {
                Label11.Text = "0";
                Label12.Text = "0";
                Label13.Text = "0";
            }
            // End Of PV
            ///  Activation Details 
            ///  
            DataTable Details1 = objDUT.GetDataTable("select name=(isnull(mm.title,'')+' '+mm.fname+' '+isnull(mm.lname,'')),mm.doc,mm.regdate,mm.loginid,mm.ocity,mm.ostate,mm.pincode,introname=(select (isnull(mm.title,'')+' '+mm.fname+' '+isnull(mm.lname,'')) from member_master where regno=mm.introregno),introloginid=(select loginid from member_master where regno=mm.introregno) from member_master mm where mm.regno=" + regno + "");
            if (Details1.Rows.Count > 0)
            {
                lblname1.Text = Details1.Rows[0]["name"].ToString() + " (" + Details1.Rows[0]["loginid"].ToString() + ")";
                lbllocation1.Text = Details1.Rows[0]["ocity"].ToString();
                if (Details1.Rows[0]["doc"].ToString() == "" || Details1.Rows[0]["doc"].ToString() == null)
                {
                    lblcity1.Text = string.Format("{0:dd/MM/yyyy}", Details1.Rows[0]["regdate"]) + ", <b>DOC:</b>N/A";
                }
                else
                {
                    lblcity1.Text = string.Format("{0:dd/MM/yyyy}", Details1.Rows[0]["regdate"]) + ", <b>DOC:</b>" + string.Format("{0:dd/MM/yyyy}", Details1.Rows[0]["doc"]);
                }
                lblspname1.Text = Details1.Rows[0]["introname"].ToString() + "(" + Details1.Rows[0]["introloginid"].ToString() + ")";
            }
            else
            {
                lblname1.Text = "N/A";
                lbllocation1.Text = "N/A";
                lblcity1.Text = "N/A";
                lblspname1.Text = "N/A";
            }
        }
        catch (Exception exce)
        {
        }
    }
    protected void BindSecond(long regno)
    {
        counter = counter + 1;
        ImageButton hl = new ImageButton();
        string hp = "Img2";
        hl = (ImageButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(hp);
        hl.CommandArgument = regno.ToString();
        hl.ImageUrl = "../img/2.gif";
        LinkButton hl1 = new LinkButton();
        string hp1 = "lblname2";
        hl1 = (LinkButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(hp1);
        hl1.CommandArgument = regno.ToString();
        if (Convert.ToInt32(objDUT.GetScalar("select isnull(active,0) from member_master where regno=" + regno + "")) == 1)
        {
            int totalpv = Convert.ToInt32(objDUT.GetScalar("select top 1 rkid from recharge_transaction where regno=" + regno + " order by rid desc"));
            if (totalpv == 4)
            {
                hl.ImageUrl = "../img/BLUE_kit.gif";
            }
            if (totalpv == 3)
            {
                hl.ImageUrl = "../img/GREEN_kit.gif";
            }
            if (totalpv == 2)
            {
                hl.ImageUrl = "../img/yellow_kit.gif";
            }
            if (totalpv < 3)
            {
                double totalpv2 = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(pbv),0)/10 from member_payout where regno=" + regno + ""));
                if (totalpv2 > 0 && totalpv2 < 500)
                {
                    hl.ImageUrl = "../img/yellow_kit.gif";
                }

            }
        }
        else
        {
            hl.ImageUrl = "../img/Gray_kit.gif";
        }
        int maxPayId = Convert.ToInt32(objDUT.GetScalar("Select isnull(max(Payid),0) from Payout").ToString());
        maxPayId++;
        long ChildLeft = 0, ChildRight = 0;
        if (regno > 0)
        {
            DataTable dt = objDUT.GetDataTable("select top 5 invno1=isnull(invno,'N/A'),invdate,totalamount,totalbv,totalpv=(totalbv*10)/100 from product_order where isnull(status,0)=1 and regno=" + regno + " order by mpoid desc");
            if (dt.Rows.Count > 0)
            {
                GridView2.DataSource = dt;
                GridView2.DataBind();
            }
            else
            {
                GridView2.DataSource = null;
                GridView2.DataBind();
            }
        }
        try
        {
            ChildLeft = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + regno + " and parentSideB='L'").ToString());
        }
        catch
        {
            ChildLeft = 0;
        }
        try
        {
            ChildRight = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + regno + " and parentSideB='R'").ToString());
        }
        catch
        {
            ChildRight = 0;
        }
        //DataTable _datatable1 = objDUT.GetDataTable("Select  isnull(mm.title, '')+' '+isnull(mm.fname, '')+' '+ isnull(mm.lname, '')  + '  ('+ cast(mm.memcode as varchar)+')' as 'Name' , Convert(date ,  regDate,111) as 'DOJ' , ocity as 'City'  from Member_master mm  where regno='" + regno + "'");
        //DataTable _datatable2 = objDUT.GetDataTable("Select mm.loginid as 'SponsorLoginid' ,isnull(mm.fname, '')+' '+isnull(mm.lname,'')  as 'SponsorName'  ,  isnull(mm.title, '')+' '+isnull(mm.fname, '')+' '+ isnull(mm.lname, '')  + '  ('+ cast(mm.memcode as varchar)+')' as 'SponsorFullName'     from member_Master mm where regno = (Select introregno  from Member_Master where regno='" + regno + "')");
        try
        {
            DataTable _GPLP = objDUT.GetDataTable("Select  ISNULL( noofmembersgraycurrent  , 0) AS 'TotalGray' from Member_Downline where regno='" + regno + "' and childregno='" + ChildLeft + "'");

            if (_GPLP.Rows.Count > 0)
            {
                DataTable dtlT = objDUT.GetDataTable("Select  (noofmembers-noofmemberscurrent) as 'PreviousMemberL',  noofmemberscurrent  as 'CurrentMemberL' , noofmembers  as 'TotalMemberL' , remainingMembers as 'CFMemberL'  , noofmemberscurrent as 'CurrentL' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildLeft + "");
                if (dtlT.Rows.Count > 0)
                {
                    int TGML = 0, TGCL = 0, TGPL = 0;
                    TGML = Convert.ToInt32(objDUT.GetScalar(" Select noofmembersGraycurrent from Member_downline  where regno=" + regno + "  and childregno= " + ChildLeft));
                    TGCL = Convert.ToInt32(objDUT.GetScalar("Select  LGray from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'"));
                    TGPL = TGML - TGCL;
                    Label20.Text = TGPL.ToString();
                    if (Convert.ToInt32(Label20.Text) < 0)
                    {
                        Label20.Text = "0";
                    }
                }
                else
                {
                    Label20.Text = "0";
                }
                if (Convert.ToInt32(objDUT.GetScalar("Select  count(*) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString()) > 0)
                {
                    Label21.Text = objDUT.GetScalar("Select  isnull(LGray,0) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString();
                    if (Convert.ToInt32(Label21.Text) < 0)
                    {
                        Label21.Text = "0";
                    }
                }
                else
                {
                    Label21.Text = "0";
                }
                Label22.Text = _GPLP.Rows[0]["TotalGray"].ToString();
                if (Convert.ToInt32(Label22.Text) < 0)
                {
                    Label22.Text = "0";
                }
            }
            else
            {
                Label20.Text = "0";
                Label21.Text = "0";
                Label22.Text = "0";
            }
            DataTable _GPRP = objDUT.GetDataTable("Select ISNULL( noofmembersgraycurrent  , 0) AS 'TotalGray' from Member_Downline where regno='" + regno + "' and childregno='" + ChildRight + "'");
            if (_GPRP.Rows.Count > 0)
            {
                DataTable dtrT = objDUT.GetDataTable("Select (noofmembers-noofmemberscurrent) as 'PreviousMemberR',  noofmemberscurrent  as 'CurrentMemberR' , noofmembers  as 'TotalMemberR' , remainingMembers as 'CFMemberR'  , noofmemberscurrent as 'CurrentR' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildRight + "");
                if (dtrT.Rows.Count > 0)
                {
                    int TGMR = 0, TGCR = 0, TGPR = 0;
                    TGMR = Convert.ToInt32(objDUT.GetScalar(" Select noofmembersGraycurrent from Member_downline  where regno=" + regno + "  and childregno= " + ChildRight));
                    TGCR = Convert.ToInt32(objDUT.GetScalar("Select  RGray from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'"));
                    TGPR = TGMR - TGCR;
                    Label23.Text = TGPR.ToString();
                    if (Convert.ToInt32(Label23.Text) < 0)
                    {
                        Label23.Text = "0";
                    }
                }
                else
                {
                    Label23.Text = "0";
                }
                if (Convert.ToInt32(objDUT.GetScalar("Select count(*) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString()) > 0)
                {
                    Label24.Text = objDUT.GetScalar("Select isnull(RGray,0) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString();
                    if (Convert.ToInt32(Label24.Text) < 0)
                    {
                        Label24.Text = "0";
                    }
                }
                else
                {
                    Label24.Text = "0";
                }
                Label25.Text = _GPRP.Rows[0]["TotalGray"].ToString();
                if (Convert.ToInt32(Label25.Text) < 0)
                {
                    Label25.Text = "0";
                }
            }
            else
            {
                Label23.Text = "0";
                Label24.Text = "0";
                Label25.Text = "0";
            }
            // Active Member Details
            DataTable dtlT2 = objDUT.GetDataTable("Select (noofmembers-noofmemberscurrent) as 'PreviousMemberL',  noofmemberscurrent  as 'CurrentMemberL' , noofmembers  as 'TotalMemberL' , remainingMembers as 'CFMemberL'  , noofmemberscurrent as 'CurrentL' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildLeft + "");
            DataTable dtrT2 = objDUT.GetDataTable("Select (noofmembers-noofmemberscurrent) as 'PreviousMemberR',  noofmemberscurrent  as 'CurrentMemberR' , noofmembers  as 'TotalMemberR' , remainingMembers as 'CFMemberR'  , noofmemberscurrent as 'CurrentR' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildRight + "");

            if (dtlT2.Rows.Count > 0)
            {
                Label26.Text = dtlT2.Rows[0]["PreviousMemberL"].ToString();
                Label27.Text = dtlT2.Rows[0]["CurrentMemberL"].ToString();
                Label28.Text = dtlT2.Rows[0]["TotalMemberL"].ToString();
                aACTTOTL2.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=L&Pay=all";
                aACTL2.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=L&Pay=current";
            }
            else
            {
                Label26.Text = "0";
                Label27.Text = "0";
                Label28.Text = "0";
            }
            if (dtrT2.Rows.Count > 0)
            {
                Label29.Text = dtrT2.Rows[0]["PreviousMemberR"].ToString();
                Label30.Text = dtrT2.Rows[0]["CurrentMemberR"].ToString();
                Label31.Text = dtrT2.Rows[0]["TotalMemberR"].ToString();
                aACTTOTR2.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=R&Pay=all";
                aACTR2.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=R&Pay=current";
            }
            else
            {
                Label29.Text = "0";
                Label30.Text = "0";
                Label31.Text = "0";
            }

            /// End Of Active Member
            /// Detailos O fPV
            DataTable pvLT = objDUT.GetDataTable("Select (totalPV - totalPvCurrent) as 'PPV' ,  totalPV as 'CPV' , totalPvCurrent as 'TPV' from Member_downline where regno=" + regno + " and  childregno=" + ChildLeft + "");
            DataTable pvRT = objDUT.GetDataTable("Select (totalPV - totalPvCurrent) as 'PPV' ,  totalPV as 'CPV' , totalPvCurrent as 'TPV' from Member_downline where regno=" + regno + " and  childregno=" + ChildRight + "");
            if (pvLT.Rows.Count > 0)
            {
                Label32.Text = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["PPV"].ToString()));
                Label33.Text = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["TPV"].ToString()));
                Label34.Text = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["CPV"].ToString()));
                aL2.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=L&pay=current&type=A";
                aTOTL3.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=L&pay=all&type=A";
            }
            else
            {
                Label32.Text = "0";
                Label33.Text = "0";
                Label34.Text = "0";
            }
            if (pvRT.Rows.Count > 0)
            {
                Label35.Text = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["PPV"].ToString()));
                Label36.Text = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["TPV"].ToString()));
                Label37.Text = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["CPV"].ToString()));
                aR3.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=R&pay=current&type=A";
                atot4.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=R&pay=all&type=A";
            }
            else
            {
                Label35.Text = "0";
                Label36.Text = "0";
                Label37.Text = "0";
            }
            DataTable Details1 = objDUT.GetDataTable("select name=(isnull(mm.title,'')+' '+mm.fname+' '+isnull(mm.lname,'')),mm.regdate,mm.loginid,mm.doc,mm.ocity,mm.ostate,mm.pincode,introname=(select (isnull(mm.title,'')+' '+mm.fname+' '+isnull(mm.lname,'')) from member_master where regno=mm.introregno),introloginid=(select loginid from member_master where regno=mm.introregno) from member_master mm where mm.regno=" + regno + "");
            if (Details1.Rows.Count > 0)
            {
                lblname2.Text = Details1.Rows[0]["name"].ToString() + " (" + Details1.Rows[0]["loginid"].ToString() + ")";
                lbllocation2.Text = Details1.Rows[0]["ocity"].ToString();
                if (Details1.Rows[0]["doc"].ToString() == "" || Details1.Rows[0]["doc"].ToString() == null)
                {
                    lblcity2.Text = string.Format("{0:dd/MM/yyyy}", Details1.Rows[0]["regdate"]) + ", <b>DOC:</b>N/A";
                }
                else
                {
                    lblcity2.Text = string.Format("{0:dd/MM/yyyy}", Details1.Rows[0]["regdate"]) + ", <b>DOC:</b>" + string.Format("{0:dd/MM/yyyy}", Details1.Rows[0]["doc"]);
                }
                
                lblspname2.Text = Details1.Rows[0]["introname"].ToString() + "(" + Details1.Rows[0]["introloginid"].ToString() + ")";
            }
            else
            {
                lblname2.Text = "N/A" + "(N/A)";
                lbllocation2.Text = "N/A";
                lblcity2.Text = "N/A";
                lblspname2.Text = "N/A" + "(N/A)";
            }
        }
        catch (Exception exce)
        {
        }
    }
    protected void BindThird(long regno)
    {
        counter = counter + 1;
        ImageButton hl = new ImageButton();
        string hp = "Img3";
        hl = (ImageButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(hp);
        hl.CommandArgument = regno.ToString();
        hl.ImageUrl = "../img/2.gif";
        LinkButton hl1 = new LinkButton();
        string hp1 = "Label38";
        hl1 = (LinkButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(hp1);
        hl1.CommandArgument = regno.ToString();
        if (Convert.ToInt32(objDUT.GetScalar("select isnull(active,0) from member_master where regno=" + regno + "")) == 1)
        {
            int totalpv = Convert.ToInt32(objDUT.GetScalar("select top 1 rkid from recharge_transaction where regno=" + regno + " order by rid desc"));
            if (totalpv == 4)
            {
                hl.ImageUrl = "../img/BLUE_kit.gif";
            }
            if (totalpv == 3)
            {
                hl.ImageUrl = "../img/GREEN_kit.gif";
            }
            if (totalpv == 2)
            {
                hl.ImageUrl = "../img/yellow_kit.gif";
            }
            if (totalpv < 3)
            {
                double totalpv2 = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(pbv),0)/10 from member_payout where regno=" + regno + ""));
                if (totalpv2 > 0 && totalpv2 < 500)
                {
                    hl.ImageUrl = "../img/yellow_kit.gif";
                }

            }
        }
        else
        {
            hl.ImageUrl = "../img/Gray_kit.gif";
        }
        int maxPayId = Convert.ToInt32(objDUT.GetScalar("Select isnull(max(Payid),0) from Payout").ToString());
        maxPayId++;

        if (regno > 0)
        {
            DataTable dt = objDUT.GetDataTable("select top 5 invno1=isnull(invno,'N/A'),invdate,totalamount,totalbv,totalpv=(totalbv*10)/100 from product_order where isnull(status,0)=1 and regno=" + regno + " order by mpoid desc");
            if (dt.Rows.Count > 0)
            {
                GridView3.DataSource = dt;
                GridView3.DataBind();
            }
            else
            {
                GridView3.DataSource = null;
                GridView3.DataBind();
            }
        }
        long ChildLeft = 0, ChildRight = 0;
        try
        {
            ChildLeft = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + regno + " and parentSideB='L'").ToString());
        }
        catch
        {
            ChildLeft = 0;
        }
        try
        {
            ChildRight = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + regno + " and parentSideB='R'").ToString());
        }
        catch
        {
            ChildRight = 0;
        }
        //DataTable _datatable1 = objDUT.GetDataTable("Select  isnull(mm.title, '')+' '+isnull(mm.fname, '')+' '+ isnull(mm.lname, '')  + '  ('+ cast(mm.memcode as varchar)+')' as 'Name' , Convert(date ,  regDate,111) as 'DOJ' , ocity as 'City'  from Member_master mm  where regno='" + regno + "'");
        //DataTable _datatable2 = objDUT.GetDataTable("Select mm.loginid as 'SponsorLoginid' ,isnull(mm.fname, '')+' '+isnull(mm.lname,'')  as 'SponsorName'  ,  isnull(mm.title, '')+' '+isnull(mm.fname, '')+' '+ isnull(mm.lname, '')  + '  ('+ cast(mm.memcode as varchar)+')' as 'SponsorFullName'     from member_Master mm where regno = (Select introregno  from Member_Master where regno='" + regno + "')");
        try
        {
            DataTable _GPLP = objDUT.GetDataTable("Select  ISNULL( noofmembersgraycurrent  , 0) AS 'TotalGray' from Member_Downline where regno='" + regno + "' and childregno='" + ChildLeft + "'");

            if (_GPLP.Rows.Count > 0)
            {
                DataTable dtlT = objDUT.GetDataTable("Select  (noofmembers-noofmemberscurrent) as 'PreviousMemberL',  noofmemberscurrent  as 'CurrentMemberL' , noofmembers  as 'TotalMemberL' , remainingMembers as 'CFMemberL'  , noofmemberscurrent as 'CurrentL' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildLeft + "");

                if (dtlT.Rows.Count > 0)
                {
                    int TGML = 0, TGCL = 0, TGPL = 0;
                    TGML = Convert.ToInt32(objDUT.GetScalar(" Select noofmembersGraycurrent from Member_downline  where regno=" + regno + "  and childregno= " + ChildLeft));
                    TGCL = Convert.ToInt32(objDUT.GetScalar("Select  LGray from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'"));
                    TGPL = TGML - TGCL;

                    Label42.Text = TGPL.ToString();
                    if (Convert.ToInt32(Label42.Text) < 0)
                    {
                        Label42.Text = "0";
                    }
                }
                else
                {
                    Label42.Text = "0";
                }
                if (Convert.ToInt32(objDUT.GetScalar("Select count(*) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString()) > 0)
                {
                    Label43.Text = objDUT.GetScalar("Select isnull(Lgray,0) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString();
                    if (Convert.ToInt32(Label43.Text) < 0)
                    {
                        Label43.Text = "0";
                    }
                }
                else
                {
                    Label43.Text = "0";
                }

                Label44.Text = _GPLP.Rows[0]["TotalGray"].ToString();
                if (Convert.ToInt32(Label44.Text) < 0)
                {
                    Label44.Text = "0";
                }
            }
            else
            {
                Label42.Text = "0";
                Label43.Text = "0";
                Label44.Text = "0";
            }
            DataTable _GPRP = objDUT.GetDataTable("Select ISNULL( noofmembersgraycurrent  , 0) AS 'TotalGray' from Member_Downline where regno='" + regno + "' and childregno='" + ChildRight + "'");

            if (_GPRP.Rows.Count > 0)
            {
                DataTable dtrT = objDUT.GetDataTable("Select (noofmembers-noofmemberscurrent) as 'PreviousMemberR',  noofmemberscurrent  as 'CurrentMemberR' , noofmembers  as 'TotalMemberR' , remainingMembers as 'CFMemberR'  , noofmemberscurrent as 'CurrentR' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildRight + "");
                if (dtrT.Rows.Count > 0)
                {
                    int TGMR = 0, TGCR = 0, TGPR = 0;

                    TGMR = Convert.ToInt32(objDUT.GetScalar(" Select noofmembersGraycurrent from Member_downline  where regno=" + regno + "  and childregno= " + ChildRight));
                    TGCR = Convert.ToInt32(objDUT.GetScalar("Select  RGray from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'"));
                    TGPR = TGMR - TGCR;

                    Label45.Text = TGPR.ToString();
                    if (Convert.ToInt32(Label45.Text) < 0)
                    {
                        Label45.Text = "0";
                    }
                }
                else
                {
                    Label45.Text = "0";
                }
                if (Convert.ToInt32(objDUT.GetScalar("Select count(*) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString()) > 0)
                {
                    Label46.Text = objDUT.GetScalar("Select isnull(RGray,0) from member_payout where payid='" + maxPayId + "' and regno='" + regno + "'").ToString();
                    if (Convert.ToInt32(Label46.Text) < 0)
                    {
                        Label46.Text = "0";
                    }
                }
                else
                {
                    Label46.Text = "0";
                }
                Label59.Text = _GPRP.Rows[0]["TotalGray"].ToString();
                if (Convert.ToInt32(Label59.Text) < 0)
                {
                    Label59.Text = "0";
                }
            }
            else
            {
                Label46.Text = "0";
                Label24.Text = "0";
                Label59.Text = "0";
            }
            // Active Member Details
            DataTable dtlT2 = objDUT.GetDataTable("Select (noofmembers-noofmemberscurrent) as 'PreviousMemberL',  noofmemberscurrent  as 'CurrentMemberL' , noofmembers  as 'TotalMemberL' , remainingMembers as 'CFMemberL'  , noofmemberscurrent as 'CurrentL' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildLeft + "");
            DataTable dtrT2 = objDUT.GetDataTable("Select (noofmembers-noofmemberscurrent) as 'PreviousMemberR',  noofmemberscurrent  as 'CurrentMemberR' , noofmembers  as 'TotalMemberR' , remainingMembers as 'CFMemberR'  , noofmemberscurrent as 'CurrentR' from Member_Downline    where regno=" + regno + "  and childregno= " + ChildRight + "");

            if (dtlT2.Rows.Count > 0)
            {
                Label47.Text = dtlT2.Rows[0]["PreviousMemberL"].ToString();
                Label48.Text = dtlT2.Rows[0]["CurrentMemberL"].ToString();
                Label49.Text = dtlT2.Rows[0]["TotalMemberL"].ToString();
                aACTTOTL3.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=L&Pay=all";
                aACTL3.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=L&Pay=current";

            }
            else
            {
                Label47.Text = "0";
                Label48.Text = "0";
                Label49.Text = "0";
            }
            if (dtrT2.Rows.Count > 0)
            {
                Label50.Text = dtrT2.Rows[0]["PreviousMemberR"].ToString();
                Label51.Text = dtrT2.Rows[0]["CurrentMemberR"].ToString();
                Label52.Text = dtrT2.Rows[0]["TotalMemberR"].ToString();
                aACTTOTR3.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=R&Pay=all";
                aACTR3.HRef = "TeamList.aspx?ID=" + regno + "&Type=A&Side=R&Pay=current";
            }
            else
            {
                Label50.Text = "0";
                Label51.Text = "0";
                Label52.Text = "0";
            }

            /// End Of Active Member
            /// Detailos O fPV
            DataTable pvLT = objDUT.GetDataTable("Select (totalPV - totalPvCurrent) as 'PPV' ,  totalPV as 'CPV' , totalPvCurrent as 'TPV' from Member_downline where regno=" + regno + " and  childregno=" + ChildLeft + "");
            DataTable pvRT = objDUT.GetDataTable("Select (totalPV - totalPvCurrent) as 'PPV' ,  totalPV as 'CPV' , totalPvCurrent as 'TPV' from Member_downline where regno=" + regno + " and  childregno=" + ChildRight + "");
            if (pvLT.Rows.Count > 0)
            {
                Label53.Text = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["PPV"].ToString()));
                Label54.Text = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["TPV"].ToString()));
                Label55.Text = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["CPV"].ToString()));
                aL4.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=L&pay=current&type=A";
                AtotL5.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=L&pay=all&type=A";
            }
            else
            {
                Label53.Text = "0";
                Label54.Text = "0";
                Label55.Text = "0";
            }
            if (pvRT.Rows.Count > 0)
            {
                Label56.Text = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["PPV"].ToString()));
                Label57.Text = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["TPV"].ToString()));
                Label58.Text = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["CPV"].ToString()));
                aR5.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=R&pay=current&type=A";
                aTOTR7.HRef = "DownlinePurchaseDetails.aspx?id=" + regno + "&side=R&pay=all&type=A";
            }
            else
            {
                Label56.Text = "0";
                Label57.Text = "0";
                Label58.Text = "0";
            }
            DataTable Details1 = objDUT.GetDataTable("select name=(isnull(mm.title,'')+' '+mm.fname+' '+isnull(mm.lname,'')),mm.regdate,mm.doc,mm.loginid,mm.ocity,mm.ostate,mm.pincode,introname=(select (isnull(mm.title,'')+' '+mm.fname+' '+isnull(mm.lname,'')) from member_master where regno=mm.introregno),introloginid=(select loginid from member_master where regno=mm.introregno) from member_master mm where mm.regno=" + regno + "");
            if (Details1.Rows.Count > 0)
            {
                Label38.Text = Details1.Rows[0]["name"].ToString() + " (" + Details1.Rows[0]["loginid"].ToString() + ")";
                Label39.Text = Details1.Rows[0]["ocity"].ToString();
                if (Details1.Rows[0]["doc"].ToString() == "" || Details1.Rows[0]["doc"].ToString() == null)
                {
                    Label40.Text = string.Format("{0:dd/MM/yyyy}", Details1.Rows[0]["regdate"]) + ", <b>DOC:</b>N/A";
                }
                else
                {
                    Label40.Text = string.Format("{0:dd/MM/yyyy}", Details1.Rows[0]["regdate"]) + ", <b>DOC:</b>" + string.Format("{0:dd/MM/yyyy}", Details1.Rows[0]["doc"]);
                }
                Label41.Text = Details1.Rows[0]["introname"].ToString() + "(" + Details1.Rows[0]["introloginid"].ToString() + ")";
            }
            else
            {
                Label38.Text = "N/A";
                Label39.Text = "N/A";
                Label40.Text = "N/A";
                Label41.Text = "N/A";
            }

        }
        catch (Exception exce)
        {
        }
    }
    protected void blank()
    {
        Label14.Text = "0";
        Label15.Text = "0";
        Label16.Text = "0";
        Label17.Text = "0";
        Label18.Text = "0";
        Label19.Text = "0";
        Label2.Text = "0";
        Label3.Text = "0";
        Label4.Text = "0";
        Label5.Text = "0";
        Label6.Text = "0";
        Label7.Text = "0";
        Label8.Text = "0";
        Label9.Text = "0";
        Label10.Text = "0";
        Label11.Text = "0";
        Label12.Text = "0";
        Label13.Text = "0";
        Label20.Text = "0";
        Label21.Text = "0";
        Label22.Text = "0";
        Label23.Text = "0";
        Label24.Text = "0";
        Label25.Text = "0";
        Label26.Text = "0";
        Label27.Text = "0";
        Label28.Text = "0";
        Label29.Text = "0";
        Label30.Text = "0";
        Label31.Text = "0";
        Label32.Text = "0";
        Label33.Text = "0";
        Label34.Text = "0";
        Label35.Text = "0";
        Label36.Text = "0";
        Label37.Text = "0";
        Label42.Text = "0";
        Label43.Text = "0";
        Label44.Text = "0";
        Label45.Text = "0";
        Label46.Text = "0";
        Label47.Text = "0";
        Label48.Text = "0";
        Label49.Text = "0";
        Label50.Text = "0";
        Label51.Text = "0";
        Label52.Text = "0";
        Label53.Text = "0";
        Label54.Text = "0";
        Label55.Text = "0";
        Label56.Text = "0";
        Label57.Text = "0";
        Label58.Text = "0";
        Label59.Text = "0";
        Label38.Text = "N/A";
        Label39.Text = "N/A";
        Label40.Text = "N/A";
        Label41.Text = "N/A";
        lblname1.Text = "N/A";
        lblcity1.Text = "N/A";
        lbllocation1.Text = "N/A";
        lblspname1.Text = "N/A";
        lblname2.Text = "N/A";
        lblcity2.Text = "N/A";
        lbllocation2.Text = "N/A";
        lblspname2.Text = "N/A";
        Img1.ImageUrl = "../img/blank.gif";
        Img1.Enabled = false;
        lblname2.Enabled = false;
        Label38.Enabled = false;
        lblname1.Enabled = false;
        Img2.ImageUrl = "../img/blank.gif";
        Img2.Enabled = false;

        Img3.ImageUrl = "../img/blank.gif";
        Img3.Enabled = false;
        GridView3.DataSource = null;
        GridView3.DataBind();
        GridView2.DataSource = null;
        GridView2.DataBind();
        GridView1.DataSource = null;
        GridView1.DataBind();
    }
    protected void fillsecond()
    {
        Label20.Text = "0";
        Label21.Text = "0";
        Label22.Text = "0";
        Label23.Text = "0";
        Label24.Text = "0";
        Label25.Text = "0";
        Label26.Text = "0";
        Label27.Text = "0";
        Label28.Text = "0";
        Label29.Text = "0";
        Label30.Text = "0";
        Label31.Text = "0";
        Label32.Text = "0";
        Label33.Text = "0";
        Label34.Text = "0";
        Label35.Text = "0";
        Label36.Text = "0";
        Label37.Text = "0";
        lblname2.Text = "N/A";
        lblcity2.Text = "N/A";
        lbllocation2.Text = "N/A";
        lblspname2.Text = "N/A";
        Img2.ImageUrl = "../img/blank.gif";
        Img2.Enabled = false;
        lblname2.Enabled = false;
        GridView2.DataSource = null;
        GridView2.DataBind();

    }
    protected void fillThird()
    {
        Label42.Text = "0";
        Label43.Text = "0";
        Label44.Text = "0";
        Label45.Text = "0";
        Label46.Text = "0";
        Label47.Text = "0";
        Label48.Text = "0";
        Label49.Text = "0";
        Label50.Text = "0";
        Label51.Text = "0";
        Label52.Text = "0";
        Label53.Text = "0";
        Label54.Text = "0";
        Label55.Text = "0";
        Label56.Text = "0";
        Label57.Text = "0";
        Label58.Text = "0";
        Label59.Text = "0";
        Label38.Text = "N/A";
        Label39.Text = "N/A";
        Label40.Text = "N/A";
        Label41.Text = "N/A";
        Img3.ImageUrl = "../img/blank.gif";
        Img3.Enabled = false;
        Label38.Enabled = false;
        GridView3.DataSource = null;
        GridView3.DataBind();
    }
    protected void Img2_Click(object sender, ImageClickEventArgs e)
    {
        blank();
        ImageButton I = new ImageButton();
        I = (ImageButton)(sender);
        Session["MaxReg1"] = I.CommandArgument;
        ViewState["DownlineRegno"] = Session["MaxReg1"];
        long mregno = Convert.ToInt64(Session["MaxReg1"].ToString());
        long ChildLeft = 0, ChildRight = 0;
        try
        {
            ChildLeft = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + mregno + " and parentSideB='L'").ToString());
        }
        catch
        {
            ChildLeft = 0;
        }
        try
        {
            ChildRight = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + mregno + " and parentSideB='R'").ToString());
        }
        catch
        {
            ChildRight = 0;
        }
        if (mregno != 0)
        {
            BindFirst(mregno);
            if (ChildLeft != 0)
            {
                BindSecond(ChildLeft);
                Img2.Enabled = true;
                lblname2.Enabled = true;
            }
            else
            {
                fillsecond();
                Img2.Enabled = false;
                lblname2.Enabled = false;
            }
            if (ChildRight != 0)
            {
                BindThird(ChildRight);
                Img3.Enabled = true;
                Label38.Enabled = true;
            }
            else
            {
                fillThird();
                Img3.Enabled = false;
                Label38.Enabled = false;
            }
        }
    }

    protected void lblname1_Click(object sender, EventArgs e)
    {
        blank();
        LinkButton I = new LinkButton();
        I = (LinkButton)(sender);
        Session["MaxReg1"] = I.CommandArgument;
        ViewState["DownlineRegno"] = Session["MaxReg1"];
        long mregno = Convert.ToInt64(Session["MaxReg1"].ToString());
        long ChildLeft = 0, ChildRight = 0;
        try
        {
            ChildLeft = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + mregno + " and parentSideB='L'").ToString());
        }
        catch
        {
            ChildLeft = 0;
        }
        try
        {
            ChildRight = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + mregno + " and parentSideB='R'").ToString());
        }
        catch
        {
            ChildRight = 0;
        }
        if (mregno != 0)
        {
            BindFirst(mregno);
            if (ChildLeft != 0)
            {
                BindSecond(ChildLeft);
                Img2.Enabled = true;
                lblname2.Enabled = true;
            }
            else
            {
                fillsecond();
                Img2.Enabled = false;
                lblname2.Enabled = false;
            }
            if (ChildRight != 0)
            {
                BindThird(ChildRight);
                Img3.Enabled = true;
                Label38.Enabled = true;
            }
            else
            {
                fillThird();
                Img3.Enabled = false;
                Label38.Enabled = false;
            }
        }
    }
   
}