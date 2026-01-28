using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

public partial class BOM_newBinarytree : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    long lngRegNo, lngRegNoIntro, lngIntroRegNo;
    int ctr = 0;
    SqlCommand cmd = new SqlCommand();
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlDataReader sdr;
    DataTable dt;
    int active;
    long LChild, RChild;
    double KitPV = 0;
    long mregno = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
           /* try
            {*/
                Session["MaxReg1"] = null;
                if (Session["MaxReg1"] == null)
                {
                    mregno = Convert.ToInt64(Session["MaxReg"].ToString());
                }
                else
                {
                    mregno = Convert.ToInt64(Session["MaxReg1"].ToString());
                }
                HiddenField1.Value = Session["MaxReg"].ToString();
                GetRegNo(mregno.ToString());
                BindRepLeftRight(mregno);
           /* }
            catch (Exception ex)
            {
				Response.Write(ex.Message);
            }
			*/
        }

    }
    protected void BindRepLeftRight(long strRegno)
    {
        int maxPayId = Convert.ToInt32(objDUT.GetScalar("Select isnull(max(Payid),0) from Payout").ToString());
        maxPayId++;
        long ChildLeft = 0, ChildRight = 0;

        try
        {
            ChildLeft = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + strRegno + " and parentSideB='L'").ToString());
        }
        catch
        {
            ChildLeft = 0;
        }

        try
        {
            ChildRight = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + strRegno + " and parentSideB='R'").ToString());
        }
        catch
        {
            ChildRight = 0;
        }


        GrayRP.Text = "N/A";
        GrayPL.Text = "N/A";
        DataTable dtl = objDUT.GetDataTable("Select noofmembers,remainingMembers,noofmembersCurrent,noofmembersgraycurrent,noofmembersgray  from Member_Downline    where regno=" + strRegno + "  and childregno= " + ChildLeft + "");
        DataTable dtr = objDUT.GetDataTable("Select  noofmembers,remainingMembers,noofmembersCurrent,noofmembersgraycurrent,noofmembersgray  from Member_Downline    where regno=" + strRegno + "  and childregno= " + ChildRight + "");
        if (dtl.Rows.Count > 0)
        {
            GrayCL.Text = dtl.Rows[0]["noofmembersgraycurrent"].ToString();
            GrayTL.Text = (Convert.ToInt32(dtl.Rows[0]["noofmembersgray"].ToString())).ToString();

            //LP.Text = (Convert.ToInt32(dtl.Rows[0]["remainingMembers"].ToString()) - Convert.ToInt32(dtl.Rows[0]["noofmembersCurrent"].ToString())).ToString();
            LC.Text = dtl.Rows[0]["noofmembersCurrent"].ToString();
            //LT.Text = dtl.Rows[0]["remainingMembers"].ToString();
        }
        else
        {
            GrayCL.Text = "0";
            GrayTL.Text = "0";

            //LP.Text = "0";
            LC.Text = "0";
            //LT.Text = "0";
        }
        if (dtr.Rows.Count > 0)
        {
            // GrayRC.Text = dtr.Rows[0]["noofmembersgraycurrent"].ToString();
            // GrayRT.Text =dtr.Rows[0]["noofmembersgray"].ToString();
            if (Convert.ToInt32(dtr.Rows[0]["noofmembersgraycurrent"].ToString()) > 0)
            {
                GrayRC.Text = dtr.Rows[0]["noofmembersgraycurrent"].ToString();
            }
            else
            {
                GrayRC.Text = "0";
            }

            if (Convert.ToInt32(dtr.Rows[0]["noofmembersgray"].ToString()) > 0)
            {
                GrayRT.Text = dtr.Rows[0]["noofmembersgray"].ToString();
            }
            else
            {
                GrayRT.Text = "0";
            }
            //RP.Text = (Convert.ToInt32(dtr.Rows[0]["remainingMembers"].ToString()) - Convert.ToInt32(dtr.Rows[0]["noofmembersCurrent"].ToString())).ToString();
            RC.Text = dtr.Rows[0]["noofmembersCurrent"].ToString();
            //RT.Text = dtr.Rows[0]["remainingMembers"].ToString();
        }
        else
        {
            GrayRC.Text = "0";
            GrayRT.Text = "0";
            //RP.Text = "0";
            RC.Text = "0";
            //RT.Text = "0";
        }

        DataTable pvL = objDUT.GetDataTable("Select BF=(remainingPV - totalPVCurrent) , totalpv=remainingPV  ,  totalpvcurrent   from Member_downline where regno=" + strRegno + " and  childregno=" + ChildLeft + "");
        DataTable pvR = objDUT.GetDataTable("Select BF=(remainingPV - totalPVCurrent) , totalpv=remainingPV  ,  totalpvcurrent   from Member_downline where regno=" + strRegno + " and  childregno=" + ChildRight + "");
		
        if (pvL.Rows.Count > 0)
        {
            LPVP.Text = string.Format("{0:f}", Convert.ToDouble(pvL.Rows[0]["totalpv"].ToString()));
            LPVC.Text = string.Format("{0:f}", Convert.ToDouble(pvL.Rows[0]["totalpv"].ToString()));
            LPVT.Text = string.Format("{0:f}", Convert.ToDouble(pvL.Rows[0]["totalpv"].ToString()));
			
        }
        else
        {
            LPVP.Text = "0.00";
            LPVC.Text = "0.00";
            LPVT.Text = "0.00";
        }
		
        if (pvR.Rows.Count > 0)
        {
            RPVP.Text = string.Format("{0:f}", Convert.ToDouble(pvR.Rows[0]["totalpv"].ToString()));
            RPVC.Text = string.Format("{0:f}", Convert.ToDouble(pvR.Rows[0]["totalpv"].ToString()));
            RPVT.Text = string.Format("{0:f}", Convert.ToDouble(pvR.Rows[0]["totalpv"].ToString()));
        }
        else
        {
            RPVP.Text = "0.00";
            RPVC.Text = "0.00";
            RPVT.Text = "0.00";
        }

    }
    protected void GetDetails(string strRegno)
    {
        try
        {
            ctr = Convert.ToInt32(HFctr.Value);
            DataTable dt;
            int payout1 = 0;
            dt = objDUT.GetDataTable("Select isnull(Max(PayId),0) From Payout");
            if ((dt.Rows.Count == 1) && (dt.Rows[0][0].ToString() == ""))
            {
                payout1 = 1; ;
            }
            else
            {
                payout1 = int.Parse(dt.Rows[0][0].ToString());
                payout1 = payout1 + 1;
            }
            string lbl1 = "lbl" + ctr + "1";
            string lbl2 = "lbl" + ctr + "2";
            string lbl3 = "lbl" + ctr + "3";
            string lbl4 = "LBLT" + ctr + "1";
            string span1 = "sp" + ctr + "1";
            string anch1 = "anc" + ctr + "1";
            Label l1 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl1);
            Label l2 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl2);
            Label l3 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl3);
            Label l4 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl4);
            HtmlAnchor anc = (HtmlAnchor)this.Master.FindControl("ContentPlaceHolder1").FindControl(anch1);
            HtmlControl span = (HtmlControl)this.Master.FindControl("ContentPlaceHolder1").FindControl(span1);
            ImageButton hl = new ImageButton();
            string hp = "Img" + ctr.ToString();
            hl = (ImageButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(hp);
            //string strSql = "select lvlid ,   regno, loginid=case when kid=-1 then 'Rollback' else loginid end,(isnull(title,'')+' '+fname+' '+isnull(lname,'')) as memname,memberlevel, confPayNo, introRegNo,introside, gender  from member_master where regno=" + strRegno;
            string strSql = "select regno, loginid=case when kid=-1 then 'Rollback' else loginid end,(isnull(title,'')+' '+fname+' '+isnull(lname,'')) as memname, confPayNo, introRegNo,introside, gender  from member_master where regno=" + strRegno;
            string hyperlinkName = "lbl" + ctr + "4";
            HyperLink myHyperLink = (HyperLink)this.Master.FindControl("ContentPlaceHolder1").FindControl(hyperlinkName);
            myHyperLink.Text = "";
            
            if (strRegno == "0")
            {
                
                l1.Text = "";
                string lbl11 = "lbl" + getPerentLevel(ctr) + "2";
                Label l11 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl11);
                
                string myLabelText = l11.Text;
                hl.ImageUrl = "../img/0.png";
                hl.CommandArgument = strRegno;
                hl.OnClientClick = "return false;";
                l1.Text = string.Empty;
                l2.Text = string.Empty;
                l3.Text = string.Empty;
                l4.Text = string.Empty;
                hl.ToolTip = "Available";
                string strtable = "showTooltip(event,'Available')";
                myHyperLink.Visible = false;
                myHyperLink.Style.Add("text-decoration", "none");
                myHyperLink.Style.Add("color", "red");
                myHyperLink.Style.Add("font-family", "Verdana");
                myHyperLink.Style.Add("font-size", "11px");
                myHyperLink.Style.Add("text-align", "center");
                anc.Attributes["class"] = "";
                
                if (myLabelText != "")
                {
                    string myHyperlinkText = myLabelText + "-" + getPerentLevel(ctr) + "-" + getPerentSide(ctr);

                    string lblP = "lbl" + getPerentLevel(ctr) + "1";
                    Label lp = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(lblP);


                    //myHyperLink.Visible = true;
                    string ParentRegNo = lp.Text;
                    string intro = HiddenField1.Value;
                    Session["pregno"] = lp.Text;
                    Session["pside"] = getPerentSide(ctr);
                    Session["FromTreeBT"] = "true";
                    string strValues = "sid=" + intro + "&spside=" + getPerentSide(ctr) + "&pid=" + ParentRegNo + "&pside=" + getPerentSide(ctr) + "&g=" + "true";
                    //SecureUrl url = new SecureUrl("~/AddNewBT.aspx?" + strValues);
                    SecureUrl url = new SecureUrl("AddTree.aspx?" + strValues);
                    myHyperLink.NavigateUrl = url.ToString();
                    myHyperLink.Text = "Add";
                    myHyperLink.Visible = false;
                }
            }
            else
            {
                hl.CommandArgument = strRegno;
                dt = objDUT.GetDataTable(strSql);
                hl.ImageUrl = "../img/1.png";
                if (Convert.ToInt32(objDUT.GetScalar("select isnull(active,0) from member_master where regno=" + strRegno + "")) == 1)
                {
                    int totalpv = Convert.ToInt32(objDUT.GetScalar("select top 1 rkid from recharge_transaction where regno=" + strRegno + " order by rid desc"));
					
                    if (totalpv >= 12)
                    {
                        hl.ImageUrl = "../img/12.png";
                    }
                    if (totalpv == 11)
                    {
                        hl.ImageUrl = "../img/11.png";
                    }
                    if (totalpv == 10)
                    {
                        hl.ImageUrl = "../img/10.png";
                    }

                    if (totalpv == 1)
                    {
                        hl.ImageUrl = "../img/1.png";
                    }

                    if (totalpv < 1)
                    {
                        double totalpv2 = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(pbv),0)/10 from member_payout where regno=" + strRegno + ""));
                        if (totalpv2 > 0 && totalpv2 < 500)
                        {
                            hl.ImageUrl = "../img/1.png";
                        }

                    }
                }
                else
                {
                    hl.ImageUrl = "../img/1.png";
                }
                l1.Text = "";
                //---------- Get Introducer Details--------------
                //------------------------
                int introregno = Convert.ToInt32(objDUT.GetScalar("select introregno from member_master where regno=" + strRegno + "").ToString());
                string loginidintro = objDUT.GetScalar("select loginid from member_master where regno=" + introregno + "").ToString();
                l2.Text = dt.Rows[0]["LoginId"].ToString();
                l2.Text = l2.Text + " / " + loginidintro;
                l1.Text = dt.Rows[0]["regno"].ToString();
                l1.Visible = false;
                myHyperLink.Text = "";
                myHyperLink.Visible = false;

                if (ctr != 1)
                {
                }
                if (ctr == 1)
                {

                    hl.OnClientClick = "return false;";
                }
                else
                {
                    hl.OnClientClick = "return true;";
                }
                try
                {
                    int maxPayId = Convert.ToInt32(objDUT.GetScalar("Select isnull(max(Payid),0) from Payout").ToString());
                    maxPayId++;
                    long ChildLeft = 0, ChildRight = 0;
                    try
                    {
                        ChildLeft = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + strRegno + " and parentSideB='L'").ToString());

                    }
                    catch
                    {
                        ChildLeft = 0;
                    }
                    try
                    {
                        ChildRight = Convert.ToInt64(objDUT.GetScalar("select isnull(regno,0) from member_master where parentregnoB=" + strRegno + " and parentSideB='R'").ToString());
                    }
                    catch
                    {
                        ChildRight = 0;
                    }

                    DataTable _datatable1 = objDUT.GetDataTable("Select   Package =( select kitcode from kit_master where kid in(select top 1 rkid from recharge_transaction where regno= '" + strRegno + "'  order by rid desc )),isnull(mm.title, '')+' '+isnull(mm.fname, '')+' '+ isnull(mm.lname, '')  as 'Name' , Convert(date ,  regDate,111) as 'DOJ' , ocity as 'City',package as 'Package' ,Rank=(Select Designame+ ' ('+Cast(slab as varchar)+'%)' from Slabrates where levels=mm.lvlid ),RewardPoint=(select isnull(sum(aPV),0) from member_Reward where regno=mm.regno) from Member_master mm  where regno='" + strRegno + "'");
                    DataTable _datatable2 = objDUT.GetDataTable("Select mm.loginid as 'SponsorLoginid' ,isnull(mm.fname, '')+' '+isnull(mm.lname,'')  as 'SponsorName'  ,  isnull(mm.title, '')+' '+isnull(mm.fname, '')+' '+ isnull(mm.lname, '')  + '  ('+ cast(mm.memcode as varchar)+')' as 'SponsorFullName'     from member_Master mm where regno = (Select introregno  from Member_Master where regno='" + strRegno + "')");

                    ViewState["LPKYC"] = "N/A"; ViewState["LCKYC"] = "0"; ViewState["LTotalKYC"] = "0";
                    ViewState["RPKYC"] = "N/A"; ViewState["RCKYC"] = "0"; ViewState["RTotalKYC"] = "0";

                    ViewState["LPA"] = "0"; ViewState["LCA"] = "0"; ViewState["LTotalA"] = "0";
                    ViewState["RPA"] = "0"; ViewState["RCA"] = "0"; ViewState["RTotalA"] = "0";


                    ViewState["LPPV"] = "0.0"; ViewState["LCPV"] = "0.0"; ViewState["LTotalPV"] = "0.0";
                    ViewState["RPPV"] = "0.0"; ViewState["RCPV"] = "0.0"; ViewState["RTotalPV"] = "0.0";
                    try
                    {


                        // Active Member Details
                        DataTable dtlT2 = objDUT.GetDataTable("Select noofmembers,remainingMembers,noofmembersCurrent,noofmembersgraycurrent,noofmembersgray   from Member_Downline    where regno=" + strRegno + "  and childregno= " + ChildLeft + "");
                        DataTable dtrT2 = objDUT.GetDataTable("Select  noofmembers,remainingMembers,noofmembersCurrent,noofmembersgraycurrent,noofmembersgray   from Member_Downline    where regno=" + strRegno + "  and childregno= " + ChildRight + "");

                        if (dtlT2.Rows.Count > 0)
                        {
                            ViewState["LCKYC"] = dtlT2.Rows[0]["noofmembersgraycurrent"].ToString();
                            ViewState["RPKYC"] = "N/A";
                            ViewState["LTotalKYC"] = dtlT2.Rows[0]["noofmembersgray"].ToString();
                            ViewState["LPA"] = (Convert.ToInt32(dtlT2.Rows[0]["remainingMembers"].ToString()) - Convert.ToInt32(dtlT2.Rows[0]["noofmemberscurrent"].ToString()));
                            ViewState["LCA"] = dtlT2.Rows[0]["noofmemberscurrent"].ToString();
                            ViewState["LTotalA"] = dtlT2.Rows[0]["remainingMembers"].ToString();

                        }

                        if (dtrT2.Rows.Count > 0)
                        {
                            //  ViewState["RCKYC"] = dtrT2.Rows[0]["noofmembersgraycurrent"].ToString();

                            if (Convert.ToInt32(dtrT2.Rows[0]["noofmembersgraycurrent"].ToString()) > 0)
                            {
                                ViewState["RCKYC"] = dtrT2.Rows[0]["noofmembersgraycurrent"].ToString();
                            }
                            else
                            {
                                ViewState["RCKYC"] = "0";
                            }
                            ViewState["RPKYC"] = "N/A";

                            if (Convert.ToInt32(dtrT2.Rows[0]["noofmembersgray"].ToString()) > 0)
                            {
                                ViewState["RTotalKYC"] = dtrT2.Rows[0]["noofmembersgray"].ToString();
                            }
                            else
                            {
                                ViewState["RTotalKYC"] = "0";
                            }
                            // ViewState["RTotalKYC"] = dtrT2.Rows[0]["noofmembersgray"].ToString();
                            ViewState["RPA"] = (Convert.ToInt32(dtrT2.Rows[0]["remainingMembers"].ToString()) - Convert.ToInt32(dtrT2.Rows[0]["noofmemberscurrent"].ToString()));
                            ViewState["RCA"] = dtrT2.Rows[0]["noofmemberscurrent"].ToString();
                            ViewState["RTotalA"] = dtrT2.Rows[0]["remainingMembers"].ToString();
                        }

                        /// End Of Active Member
                        /// Detailos O fPV
                        DataTable pvLT = objDUT.GetDataTable("Select BF=(remainingPV - totalPVCurrent) , totalpv=remainingPV  ,  totalpvcurrent  from Member_downline where regno=" + strRegno + " and  childregno=" + ChildLeft + "");
                        DataTable pvRT = objDUT.GetDataTable("Select BF=(remainingPV - totalPVCurrent) , totalpv=remainingPV  ,  totalpvcurrent  from Member_downline where regno=" + strRegno + " and  childregno=" + ChildRight + "");
                        if (pvLT.Rows.Count > 0)
                        {
                            ViewState["LPPV"] = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["BF"].ToString()));
                            ViewState["LCPV"] = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["totalpvcurrent"].ToString()));
                            ViewState["LTotalPV"] = string.Format("{0:f}", Convert.ToDouble(pvLT.Rows[0]["totalpv"].ToString()));
                        }
                        if (pvRT.Rows.Count > 0)
                        {
                            ViewState["RPPV"] = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["BF"].ToString()));
                            ViewState["RCPV"] = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["totalpvcurrent"].ToString()));
                            ViewState["RTotalPV"] = string.Format("{0:f}", Convert.ToDouble(pvRT.Rows[0]["totalpv"].ToString()));
                        }
                        // End Of PV
                        ///  Activation Details 
                        int confpnocount = Convert.ToInt32(objDUT.GetScalar("select confpayno from member_master where regno=" + strRegno + "").ToString());
                        if (confpnocount > 0)
                        {
                            DataTable ActivationDT = objDUT.GetDataTable("select k.Kitcode, k.kitprice,m.DOC from member_master m, kit_master k , recharge_transaction r where r.regno=m.regno and k.kid=r.rkid and r.RkitType=1 and m.regno=" + strRegno + "");
                            if (ActivationDT.Rows.Count > 0)
                            {
                                ViewState["KitCode"] = ActivationDT.Rows[0]["Kitcode"].ToString();
                                ViewState["KitPrice"] = string.Format("{0:f}", Convert.ToDouble(ActivationDT.Rows[0]["kitprice"]));
                                ViewState["DOC"] = string.Format("{0:MM/dd/yyyy}", ActivationDT.Rows[0]["DOC"]);
                            }
                        }
                        else
                        {
                            DataTable jointning = objDUT.GetDataTable("select k.kitcode,m.regdate from member_master m,kit_master k where m.kid=k.kid and  m.regno=" + strRegno + "");
                            if (jointning.Rows.Count > 0)
                            {
                                ViewState["KitCode"] = jointning.Rows[0]["Kitcode"].ToString();
                                ViewState["KitPrice"] = "0.00";
                                ViewState["DOC"] = string.Format("{0:MM/dd/yyyy}", jointning.Rows[0]["regdate"]);
                            }
                        }
                    }
                    catch (Exception exce)
                    {
                    }
                    bindpurchasing(strRegno);

                    DataTable dtDetails = objDUT.GetDataTable(" Select regno as memcode,'01/01/2014' as regdate,regno as oCity,regno as loginid,regno as memname,regno as name,regno as kitcode,regno as kitPrice,regno as DOA,regno as regdate,regno as regno,regno as kitPV,regno as DOA,regno as regdate, regno as DOA from Member_Master where regno=3");
                    DataTable dtspons = objDUT.GetDataTable(" Select regno as memcode,'01/01/2014' as regdate,regno as oCity,regno as loginid,regno as memname,regno as name,regno as kitcode,regno as kitPrice,regno as DOA,regno as regdate,regno as regno,regno as kitPV,regno as DOA,regno as regdate, regno as DOA from Member_Master where regno=3");


                    DateTime dj = Convert.ToDateTime(_datatable1.Rows[0]["DOJ"].ToString());
                    string strtable = "<table cellpadding='0' cellspacing='0' style='border-right: grey 1px solid;border-top: grey 1px solid; border-left: grey 1px solid; width: 100%; font-size:11px; border-bottom: grey 1px solid; height: 90px; color:black;'>";
                    strtable += "<tr><td align='center' style='height: 10px; background-color:grey; color:White;'>Details</td>";
                    strtable += "</tr><td style='width: 100%' valign='top'><table style='width: 100%; font-size:10px; height: 100%;' cellpadding='3' cellspacing='0'>";
                    strtable += "<tr style='background-color:#fff; color=maroon'><td align='left' style='width: 50px; color:black; height: 14px'><b>Name</b></td><td width='1px' align='center' style='height: 12px; border-left: grey 1px solid;'>:</td>";
                    strtable += "<td align='Left' colspan='8' style='height: 12px; color:black; border-left: grey 1px solid; '>" + _datatable1.Rows[0]["Name"].ToString() + "</td></tr>";
                    strtable += "<tr style='background-color:#fff; color=maroon'><td align='left' style='width: 50px; color:black; height: 14px'><b>Package</b></td><td width='1px' align='center' style='height: 12px; border-left: grey 1px solid;'>:</td>";
                    strtable += "<td align='Left' colspan='8' style='height: 12px; color:black; border-left: grey 1px solid; '>" + _datatable1.Rows[0]["Package"].ToString() + "</td></tr>";
                    // Rank and Total PV
                   /* strtable += "<tr style='background-color:#fff; color=maroon'><td align='left' style='width: 50px; color:black; height: 14px'><b>Rank</b></td><td width='1px' align='center' style='height: 12px; border-left: grey 1px solid;'>:</td>";
                    strtable += "<td align='Left' colspan='8' style='height: 12px; color:black; border-left: grey 1px solid; '>" + _datatable1.Rows[0]["Rank"].ToString() + "</td></tr>";
                    strtable += "<tr style='background-color:#fff; color=maroon'><td align='left' style='width: 50px; color:black; height: 14px'><b>Reward Point</b></td><td width='1px' align='center' style='height: 12px; border-left: grey 1px solid;'>:</td>";
                    strtable += "<td align='Left' colspan='8' style='height: 12px; color:black; border-left: grey 1px solid; '>" + _datatable1.Rows[0]["RewardPoint"].ToString() + "</td></tr>";
					*/
                    //
                    strtable += "<tr style='background-color:#fff; color=maroon'><td align='left' style='width: 50px; color:black; height: 14px'><b>Location</b></td><td width='1px' align='center' style='height: 12px; border-left: grey 1px solid;'>:</td>";
                    strtable += "<td align='Left' colspan='4' style='height: 12px; color:black; border-left: grey 1px solid; '>" + _datatable1.Rows[0]["City"].ToString() + "</td><td align='Left' colspan='4' style='height: 12px; color:black;'><b>(</b>" + dj.ToString("dd/MM/yyyy") + ")</td></tr>";
                    strtable += "<tr style='background-color:#fff; color=maroon'><td align='left' style='width: 50px; color:black; height: 14px'><b>Sp. Name</b></td><td width='1px' align='center' style='height: 12px; border-left: grey 1px solid;'>:</td>";
                    strtable += "<td align='Left' colspan='8' style='height: 12px; color:black; border-left: grey 1px solid; '>" + _datatable2.Rows[0]["SponsorName"].ToString() + "</td></tr>";

                    strtable += "<tr style='background-color:grey;'><td colspan='10' align='center' style='width: 86px; color:White'>Downline Details</td></tr>";
                    //---------------------
                    strtable += "<tr><td colspan='10' align='center' style='width: 100%;'>";
                    strtable += "<table width='100%' cellspacing='0' cellpadding='0'  >";
                    strtable += "<tr>";
                    strtable += "<td style='width:26%;border-left: grey 1px solid; border-top: grey 1px solid; border-right: grey 1px solid;'>&nbsp;</td>";
                    strtable += "<td style='width:2%; border-top: grey 1px solid;'></td>";
                    strtable += "<td align='center' style='width:12%; border-top: grey 1px solid;'></td>";
                    strtable += "<td align='center' style='width:12%; border-top: grey 1px solid;'>Left</td>";
                    strtable += "<td align='center' style='width:12%; border-top: grey 1px solid; border-right: grey 1px solid;'></td>";
                    strtable += "<td align='center' style='width:12%; border-top: grey 1px solid;'></td>";
                    strtable += "<td align='center' style='width:12%; border-top: grey 1px solid;'>Right</td>";
                    strtable += "<td align='center' style='width:12%; border-right: grey 1px solid; border-top: grey 1px solid;'></td>";
                    strtable += "</tr>";
                    strtable += "<tr style='display: none'>";
                    strtable += "<td style='width:26%;border: grey 1px solid;'>Member</td>";
                    strtable += "<td style='width:2%; border: grey 1px solid;'></td>";
                    //strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>B/F</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>Current</td>";
                    //strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>Total</td>";
                    //strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>B/F</td>";
                    //strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>Current</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>Total</td>";
                    strtable += "</tr>";
                    strtable += "<tr style='display: none'>";
                    strtable += "<td style='width:26%;border: grey 1px solid;'>Not Active</td>";
                    strtable += "<td style='width:2%; border: grey 1px solid;'>:</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["LPKYC"].ToString() + "</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["LCKYC"].ToString() + "</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["LTotalKYC"].ToString() + "</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["RPKYC"].ToString() + "</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["RCKYC"].ToString() + "</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["RTotalKYC"].ToString() + "</td>";
                    strtable += "</tr>";
                    strtable += "<tr style='display: none'>";
                    strtable += "<td style='width:26%;border: grey 1px solid;'>Active</td>";
                    strtable += "<td style='width:2%; border: grey 1px solid;'>:</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["LPA"].ToString() + "</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["LCA"].ToString() + "</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["LTotalA"].ToString() + "</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["RPA"].ToString() + "</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["RCA"].ToString() + "</td>";
                    strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["RTotalA"].ToString() + "</td>";
                    strtable += "</tr>";
                    strtable += "<tr>";
                    strtable += "<td style='width:26%;border: grey 1px solid;'>PV</td>";
                    strtable += "<td style='width:2%; border: grey 1px solid;'></td>";
                    //strtable += "<td align='center' style='width:10%; border: grey 1px solid;'>B/F</td>";
                    strtable += "<td colspan='3' align='center' style='width:10%; border: grey 1px solid;'>Total</td>";
                    //strtable += "<td align='center' style='width:16%; border: grey 1px solid;'>Total</td>";
                    //strtable += "<td align='center' style='width:10%; border: grey 1px solid;'>B/F</td>";
                    strtable += "<td colspan='3' align='center' style='width:10%; border: grey 1px solid;'>Total</td>";
                    //strtable += "<td align='center' style='width:16%; border: grey 1px solid;'>Total</td>";
                    strtable += "</tr>";
                    strtable += "<tr>";
                    strtable += "<td style='width:26%;border: grey 1px solid;'> </td>";
                    strtable += "<td style='width:2%; border: grey 1px solid;'>:</td>";
                    //strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["LPPV"].ToString() + "</td>";
                    //strtable += "<td align='center'  style='width:12%; border: grey 1px solid;'>" + ViewState["LCPV"].ToString() + "</td>";
                    strtable += "<td align='center' colspan='3' style='width:12%; border: grey 1px solid;'>" + ViewState["LTotalPV"].ToString() + "</td>";
                    //strtable += "<td align='center' style='width:12%; border: grey 1px solid;'>" + ViewState["RPPV"].ToString() + "</td>";
                    //strtable += "<td align='center' colspan='3' style='width:12%; border: grey 1px solid;'>" + ViewState["RCPV"].ToString() + "</td>";
                    strtable += "<td align='center' colspan='3' style='width:12%; border: grey 1px solid;'>" + ViewState["RTotalPV"].ToString() + "</td>";
                    strtable += "</tr>";
                    strtable += "</table>";
                    strtable += "</td></tr>";

                    //strtable += "<tr style='background-color:grey;'><td colspan='10' align='center' style='width: 86px;font-size:11px; color:White'>Last Purchasing</td></tr>";
                    //strtable += "<tr><td colspan='10' align='center' style='width: 100%;'>";
                    //strtable += "<table width='100%' cellspacing='0' cellpadding='0'  >";
                    //strtable += "<tr style='border: grey 1px solid;'>";
                    //strtable += "<td style='border-right: grey 1px solid;' align='center'>#</td>";
                    //strtable += "<td style='border-right: grey 1px solid;' align='center'><b>INV No.</b></td>";
                    //strtable += "<td style='border-right: grey 1px solid;' align='center'><b>INV Date</b></td>";
                    //strtable += "<td style='border-right: grey 1px solid;' align='center'><b>Amount</b></td>";
                    //strtable += "<td style='border-right: grey 1px solid;' align='center' ><b>BV</b></td>";
                    //strtable += "<td style='border-right: grey 1px solid;' align='center' ><b>PV</b></td>";
                   // strtable += "</tr>";
                   // strtable += ViewState["Table"];
                   // strtable += "</table>";
                    //strtable += "</td></tr>";

                    //strtable += "<tr style='background-color:grey; color:White'><td colspan='10' align='center' style='width: 86px'>Package Details</td></tr>";
                    //strtable += "<tr><td colspan='10' align='center' style='width: 100%;'>";
                    //strtable += "<table width='100%' cellspacing='0' cellpadding='0'>";
                    //strtable += "<tr style='border: grey 1px solid;'><td colspan='3' style='width: 30px; border-right: grey 1px solid;' align='center'><b>Kit</b></td>";
                    //strtable += "<td colspan='3' style='width: 30px; border-right: grey 1px solid;' align='center'><b>Price</b></td>";
                    //strtable += "<td colspan='2' style='width: 30px; border-right: grey 1px solid;' align='center' ><b>Date</b></td>";
                    //strtable += "</tr>";
                    //strtable += "<tr>";
                    //strtable += "<td colspan='3' style='width: 30px; border-right: grey 1px solid;' align='center'> " + ViewState["KitCode"].ToString() + " </td>";
                    //strtable += "<td colspan='3' style='width: 30px; border-right: grey 1px solid;' align='right' align='right'>" + ViewState["KitPrice"].ToString() + " </td>";
                    //strtable += "<td colspan='2' style='width: 30px; border-right: grey 1px solid;' align='center' align='right' > " + ViewState["DOC"].ToString() + "   &nbsp;</td>";
                    //strtable += "</tr>";
                    //strtable += "</table></td></tr>";
                    strtable += "</table></td></tr>";
                    strtable += "</table>";
                    l4.Text = strtable;
                    anc.Attributes["class"] = "tooltip1";
                    span.Visible = true;
                }
                catch (Exception ex)
                {
                    //  Response.Write("Popup Gen Message"+ex.Message);
                }
                hl.ToolTip = "";
            }
            ctr = ctr + 1;
            HFctr.Value = ctr.ToString();
        }
        catch (Exception ex)
        {
            Response.Write("GetDetails" + ex.Message);
        }
    }
    protected void GetLeftRight(long mRegno)
    {
        try
        {
            LChild = Convert.ToInt64(objDUT.GetScalar("Select isnull(regno,0) from member_master where parentRegnoB=" + mRegno + " and ParentSideB='L'").ToString());
            ViewState["llvalue"] = LChild;
        }
        catch
        {
            LChild = 0;
            ViewState["llvalue"] = 0;
        }
        try
        {
            RChild = Convert.ToInt64(objDUT.GetScalar("Select isnull(regno,0) from member_master where parentRegnoB=" + mRegno + " and ParentSideB='R'").ToString());
            ViewState["rrvalue"] = RChild;
        }
        catch
        {
            RChild = 0;
            ViewState["rrvalue"] = RChild;
        }
        int payid = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),1) from payout"));

        ViewState["lgray"] = "0";
        ViewState["Rgray"] = "0";
        ViewState["rightcfpv"] = "0";
        ViewState["leftcfpv"] = "0";
        ViewState["leftcfpv"] = "0";
    }

    protected void GetRegNo(string regNo)
    {
        try
        {
            HFctr.Value = "1";
            ctr = 1;
            string strSPName = "sp_downLineTree";
            SqlCommand cmd = new SqlCommand(strSPName, con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add(new SqlParameter("@regno", SqlDbType.Decimal)).Value = regNo;
            SqlParameter param = new SqlParameter("@downSpill", SqlDbType.VarChar, 4000);
            param.Direction = ParameterDirection.Output;
            cmd.Parameters.Add(param);
            con.Open();
            cmd.ExecuteReader();
            string strResult = cmd.Parameters["@downSpill"].Value.ToString();
            strResult = strResult.Trim('/');
            string[] arrRegNo;
            arrRegNo = strResult.Split('/');
            foreach (string sval in arrRegNo)
            {
                GetDetails(sval);
            }
        }
        catch (Exception ex)
        {
            con.Close();
            Response.Write(ex.Message);
        }
    }
    protected void bindpurchasing(string strRegno)
    {
        int i = 0;
        ViewState["Table"] = "";
        DataTable dt = objDUT.GetDataTable("select top 5 invno1=isnull(invno,'N/A'),invdate,totalamount,totalbv,totalpv=(totalbv*10)/100 from product_order where isnull(status,0)=1 and regno=" + strRegno + " order by mpoid desc");
        if (dt.Rows.Count > 0)
        {
            foreach (DataRow dr in dt.Rows)
            {
                i = i + 1;
                // string str = "<tr style='border: grey 1px solid;'><td style='border-right: grey 1px solid;' align='center'>" + i + "</td><td style='border-right: grey 1px solid;' align='center'>" + dr["invno1"] + "</td><td style='border-right: grey 1px solid;' align='center'>" + string.Format("{0:dd/MM/yyyy}", dr["invdate"]) + "</td><td style='border-right: grey 1px solid;' align='center'>" + string.Format("{0:f}", dr["totalamount"]) + "</td><td style='border-right: grey 1px solid;' align='center' >" + string.Format("{0:0}", dr["totalbv"]) + "</td><td style='border-right: grey 1px solid;' align='center' >" + string.Format("{0:0}", dr["totalpv"]) + "</td></tr>";
                string str = "<tr style='border: grey 1px solid;'><td style='border-right: grey 1px solid;' align='center'>" + i + "</td><td style='border-right: grey 1px solid;' align='center'>" + dr["invno1"] + "</td><td style='border-right: grey 1px solid;' align='center'>" + string.Format("{0:dd/MM/yyyy}", dr["invdate"]) + "</td><td style='border-right: grey 1px solid;' align='center'>" + string.Format("{0:f}", dr["totalamount"]) + "</td><td style='border-right: grey 1px solid;' align='center' >" + string.Format("{0:0}", dr["totalbv"]) + "</td></tr>";
                ViewState["Table"] = ViewState["Table"] + str;
            }
        }
    }

    public int getPerentLevel(int Level)
    {
        try
        {
            return (Level % 2 == 0 ? (Level / 2) : (Level - 1) / 2);
        }
        catch (Exception ex)
        {
            Response.Write(ex.Message);
            return 0;
        }
    }
    public string getPerentSide(int Level)
    {
        try
        {
            return (Level % 2 == 0 ? "L" : "R");

        }
        catch (Exception ex)
        {
            Response.Write(ex);
            return String.Empty;
        }
    }



    protected void Img2_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton I = new ImageButton();
        I = (ImageButton)(sender);
        Session["MaxReg1"] = I.CommandArgument;
        ViewState["DownlineRegno"] = Session["MaxReg1"];
        GetRegNo(Session["MaxReg1"].ToString());
        long mregno = Convert.ToInt64(Session["MaxReg1"].ToString());
        BindRepLeftRight(mregno);
    }
    protected void LinkButton1_Click(object sender, EventArgs e)
    {
        if (ViewState["rrvalue"].ToString() != "")
        {

            Session["DownlineSide"] = "R";
            if (ViewState["DownlineRegno"] != null)
            {
                Session["DownlineRegno"] = ViewState["DownlineRegno"];
                Response.Redirect("DownlineDetails.aspx?DR=" + ViewState["DownlineRegno"].ToString() + "");
            }
            else
            {
                Session["DownlineRegno"] = Session["MaxReg"];
                Response.Redirect("DownlineDetails.aspx");
            }

        }

    }
    protected void LinkButton2_Click(object sender, EventArgs e)
    {
        if (ViewState["llvalue"].ToString() != "")
        {
            Session["DownlineSide"] = "L";
            if (ViewState["DownlineRegno"] != null)
            {
                Session["DownlineRegno"] = ViewState["DownlineRegno"];
                Response.Redirect("DownlineDetails.aspx?DR=" + ViewState["DownlineRegno"].ToString() + "");
            }
            else
            {
                Session["DownlineRegno"] = Session["MaxReg"];
                Response.Redirect("DownlineDetails.aspx");
            }
        }
    }

    protected void btn_Click(object sender, EventArgs e)
    {


        if (TextBox1.Text != "")
        {
            int Mregno = Convert.ToInt32(Session["MaxReg"]);
            long regno = objUT.GetRegistrationNo(TextBox1.Text);
            if (regno <= 2)
            {
                errorDiv.Visible = true;
                lblErrorText.Text = "Invalid Distributor ID/User Name";
                return;
            }
            if (regno > 0)
            {
                Session["MaxReg1"] = regno;
                ViewState["DownlineRegno"] = Session["MaxReg1"];
                GetRegNo(Session["MaxReg1"].ToString());
                long mregno = Convert.ToInt64(Session["MaxReg1"].ToString());
                BindRepLeftRight(mregno);
            }
            else
            {
                errorDiv.Visible = true;
                lblErrorText.Text = "Please enter currect Distributor ID!!";
            }
        }
        else
        {
            errorDiv.Visible = true;
            lblErrorText.Text = "Please enter currect Distributor ID!!";
        }        //}
        //else
        //{
        //    errorDiv.Visible = true;
        //    lblErrorText.Text = "Please enter Distributor ID!!";
        //}

    }

    protected void Repeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lbl1 = e.Item.FindControl("left1caption") as Label;
            lbl1.ForeColor = lbl1.Text == "Pink" ? System.Drawing.Color.Pink : lbl1.Text == "Orange" ? System.Drawing.Color.Orange : lbl1.Text == "Green" ? System.Drawing.Color.Green : lbl1.Text == "Blue" ? System.Drawing.Color.Blue : System.Drawing.Color.Silver;

        }
    }
    protected void Repeater2_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

    }
    protected void Repeater2_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lbl2 = e.Item.FindControl("left2caption") as Label;
            lbl2.ForeColor = lbl2.Text == "Orange" ? System.Drawing.Color.Orange : lbl2.Text == "Green" ? System.Drawing.Color.Green : lbl2.Text == "Blue" ? System.Drawing.Color.Blue : System.Drawing.Color.Silver;
        }
    }

}