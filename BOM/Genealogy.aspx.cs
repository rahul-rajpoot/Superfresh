using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_deduct_accnt : System.Web.UI.Page
{
    string strtable;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    long lngRegNo, lngRegNoIntro, lngIntroRegNo;
    string col = System.Drawing.Color.Green.ToString();
    string l, r, lc, rc;
    SqlCommand cmd = new SqlCommand();
    SqlCommand cmd1 = new SqlCommand();
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    double currpbvC;
    double currpbvP;
    string color = string.Empty;
    string color2 = string.Empty;
    string color3 = string.Empty;
    string color4 = string.Empty;
    double currpbv;
    double currpbv1;
    DateTime todaydate = new DateTime();
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"];
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("login.aspx");
        }
        if (!IsPostBack)
        {
            lngRegNo = Convert.ToInt64(Session["MaxReg"]);
            lngRegNoIntro = lngRegNo;// Convert.ToInt64(objDUT.GetScalar("Select regno From member_master Where regno=" + lngRegNo).ToString());
            string strsql1 = "select m.regno, m.active, K.KitCode, m.lvlid, m.memberShip, m.nextmembership, m.parentregnob, m.introregno, m.DOC, m.inboard, (isnull(m.title,'')+' '+m.fname+' '+isnull(m.lname,'')) as name, m.loginid, m.memcode, m.randomID, isnull(m.chk_dft_date,'1/1/1900')as chk_dft_date, m.ocity, m.ostate, m.introposm, m.confpayno, s.DesigName, s.slab, ss.LoginID as SLoginID  from member_master m, Kit_master K, Slabrates S, member_master SS where SS.regNo=M.introregno and S.Levels=m.lvlid and m.kid=K.Kid and m.regno=" + lngRegNoIntro + " order by regno";
            DataSet ds = new DataSet();
            ds = objDUT.GetDataSet(strsql1);
            tView.Nodes.Clear();
            BuildTree(ds.Tables[0], tView.Nodes);
        }

    }
    public void BuildTree(DataTable dt, TreeNodeCollection nodes)
    {
        foreach (DataRow dr in dt.Rows)
        {
            TreeNode tn = new TreeNode();
            if (dt != null)
            {
                TreeNode tn1 = new TreeNode();
                string color1 = "Green";
                string color2 = "Green";
                string color3 = "#929A3B";
                string color4 = "#00005D";
                string color5 = "Maroon";
                if (Convert.ToInt32(dr["confpayno"].ToString()) ==0 )
                { //kyc member
                    color1 = "Red";
                    color2 = "#787070";
                    color3 = "Red";
                    color4 = "#787070";
                    color5 = "#787070";
                }
                else if (Convert.ToInt32(dr["confpayno"].ToString())>0)
                {//forcefuly activated
                    color1 = "Green";
                    color2 = "Green";
                    color3 = "blue";
                    color4 = "#00005d";
                    color5 = "Maroon";
                }
                //else if (Convert.ToInt32(dr["membership"].ToString()) == 3 && Convert.ToInt32(dr["nextmembership"].ToString()) == 4)
                //{ //distributor
                //    color1 = "black";
                //    color2 = "Green";
                //    color3 = "Green";
                //    color4 = "#00005d";
                //    color5 = "Maroon";
                //}//select count(regno) from product_order where regno =3 and status=1 
                //if (Convert.ToBoolean(dr["active"].ToString()) == false)
                //{
                //    color1 = "#3B3737";
                //    color2 = "#3B3737";
                //    color3 = "#3B3737";
                //    color4 = "#3B3737";
                //    color5 = "#3B3737";
                //}
                //int count = Convert.ToInt32(objDUT.GetScalar("select count(regno) from product_order where regno ='" + Session["MaxReg"] + "' and status=1 "));
                //if (count == 1)
                //{
                //    color1 = "Gray";
                //    color2 = "Green";
                //    color3 = "orange";
                //    color4 = "#00005d";
                //    color5 = "Maroon";
                //}


                int currentpayid = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0) from payout").ToString());
                currentpayid = currentpayid + 1;
                int previouspayid = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0) from payout").ToString());

                double PBVR_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid< " + currentpayid + ""));
                double PBVA_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid< " + currentpayid + ""));
                double GBVR_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(gbvA),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + "and  payid< " + currentpayid + ""));
                double GBVA_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(gbva),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + " and payid< " + currentpayid + ""));

                double PBVR_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));
                double PBVA_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));
                double GBVR_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(gbvA),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));
                double GBVA_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(+sum(gbva),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));

                GetDetails(dr["regno"].ToString(), color1, color3, color2, previouspayid, currentpayid, PBVR_Previous, PBVA_Previous, GBVR_Previous, GBVA_Previous, PBVR_Current, PBVA_Current, GBVR_Current, GBVA_Current);

                tn.Text = "<div style='color:" + color1 + "' >" + dr["name"].ToString() + " (<span style='color:" + color1 + "' onmouseout='hideddrivetip()'>" + dr["loginid"].ToString() + "</span>)-<span style='color:" + color1 + "'>[" + dr["DesigName"].ToString() + " (" + string.Format("{0:0}", dr["slab"]) + "%)]</span>=> <span style='color:" + color3 + "'>(PPoint=" + string.Format("{0:f}", Convert.ToDouble(PBVR_Previous)) + ", GPoint=" + string.Format("{0:f}", Convert.ToDouble(GBVR_Previous)) + "</span> / <span style='color:" + color1 + "'> PPoint=" + string.Format("{0:f}", Convert.ToDouble(PBVR_Current)) + ", GPoint=" + string.Format("{0:f}", Convert.ToDouble(GBVR_Current)) + ")</span></div>";
                tn.ToolTip = "Sponsor: " + dr["sLoginID"].ToString();
                tn.Value = dr["regno"].ToString();
                tn.SelectAction = TreeNodeSelectAction.None;
                nodes.Add(tn);

            }
            PopulateSubLevel(tn.Value, tn);
            tView.CollapseAll();

            //  Div1.InnerHtml = "<div onmouseout='hideddrivetip()'  onmouseover='" + strtable + "'>sdvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv</div>";
        }
    }
    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    private void PopulateSubLevel(string parentid, TreeNode parentnode)
    {

        string strsql2 = "  select M.regno, M.active, M.lvlid, M.memberShip, M.nextmembership, M.doc, M.parentregnob, M.parentsideb, M.chk_dft_date, M.oCity, M.introregno, (isnull(M.Title,'')+ ' '+M.fname +' '+isnull(M.lname,'')) as name, M.memcode, M.randomID, L.loginid, K.kitcode, K.Kitprice, isnull(m.chk_dft_date,'1/1/1900')as chk_dft_date, m.ocity, m.ostate, m.introposm, m.confpayno, s.DesigName, s.slab, SS.LoginID as SLoginID  from member_master m, member_Login L, Kit_master K, Slabrates S, member_master SS where SS.regno=M.introregno and S.Levels=m.lvlid and M.regno=L.regno and K.kid=M.kid and M.introregno in(" + parentid + ") order by M.regNo asc";
        parentnode.ChildNodes.Clear();
        DataSet ds1 = new DataSet();
        SqlDataAdapter da = new SqlDataAdapter(strsql2, con);
        da.Fill(ds1);

        foreach (DataRow dr in ds1.Tables[0].Rows)
        {
            TreeNode tn1 = new TreeNode();
            string color1 = "Green";
            string color2 = "Green";
            string color3 = "#929A3B";
            string color4 = "#00005D";
            string color5 = "Maroon";
            if (Convert.ToInt32(dr["confpayno"].ToString()) ==0)
            { //kyc member
                color1 = "Red";
                color2 = "#787070";
                color3 = "Red";
                color4 = "#787070";
                color5 = "#787070";
            }

            else if (Convert.ToInt32(dr["confpayno"].ToString()) >0)
            {//forcefuly activated
                color1 = "Green";
                color2 = "Green";
                color3 = "blue";
                color4 = "#00005d";
                color5 = "Maroon";
            }
            //else if (Convert.ToInt32(dr["membership"].ToString()) == 3 && Convert.ToInt32(dr["nextmembership"].ToString()) == 4)
            //{ //distributor
            //    color1 = "black";
            //    color2 = "Green";
            //    color3 = "Green";
            //    color4 = "#00005d";
            //    color5 = "Maroon";
            //}//select count(regno) from product_order where regno =3 and status=1 
            //if (Convert.ToBoolean(dr["active"].ToString()) == false)
            //{
            //    color1 = "#3B3737";
            //    color2 = "#3B3737";
            //    color3 = "#3B3737";
            //    color4 = "#3B3737";
            //    color5 = "#3B3737";
            //}
            //int count = Convert.ToInt32(objDUT.GetScalar("select count(regno) from product_order where regno ='" + Session["MaxReg"] + "' and status=1 "));
            //if (count == 1)
            //{
            //    color1 = "Gray";
            //    color2 = "Green";
            //    color3 = "orange";
            //    color4 = "#00005d";
            //    color5 = "Maroon";
            //}

            Int64 r = Convert.ToInt64(dr["regno"].ToString());
            int currentpayid = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0) from payout").ToString());
            currentpayid = currentpayid + 1;
            int previouspayid = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0) from payout").ToString());

            double PBVR_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid< " + currentpayid + ""));
            double PBVA_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid< " + currentpayid + ""));
            double GBVR_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(gbvA),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + "and  payid< " + currentpayid + ""));
            double GBVA_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(gbva),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + " and payid< " + currentpayid + ""));

            double PBVR_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));
            double PBVA_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));
            double GBVR_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(gbvA),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));
            double GBVA_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(+sum(gbva),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));

            GetDetails(dr["regno"].ToString(), color1, color3, color2, previouspayid, currentpayid, PBVR_Previous, PBVA_Previous, GBVR_Previous, GBVA_Previous, PBVR_Current, PBVA_Current, GBVR_Current, GBVA_Current);

            tn1.Text = "<div style='color:" + color1 + "' >" + dr["name"].ToString() + " (<span style='color:" + color1 + "' onmouseout='hideddrivetip()' >" + dr["loginid"].ToString() + "</span>)-<span style='color:" + color1 + "'>[" + dr["DesigName"].ToString() + " (" + string.Format("{0:0}", dr["slab"]) + "%)]</span>=> <span style='color:" + color3 + "'>(PPoint=" + string.Format("{0:f}", Convert.ToDouble(PBVR_Previous)) + ", GPoint=" + string.Format("{0:f}", Convert.ToDouble(GBVR_Previous)) + "</span> / <span style='color:" + color1 + "'>PPoint=" + string.Format("{0:f}", Convert.ToDouble(PBVR_Current)) + ", GPoint=" + string.Format("{0:f}", Convert.ToDouble(GBVR_Current)) + ")</span></div>";
            tn1.ToolTip = "Sponsor: " + dr["SLoginID"].ToString();
            tn1.Value = dr["regno"].ToString();

            parentnode.ChildNodes.Add(tn1);

            tn1.SelectAction = TreeNodeSelectAction.None;

            PopulateSubChildLevel(tn1.Value.ToString(), tn1);
        }
    }

    private void PopulateSubChildLevel(string parentid, TreeNode parentnode)
    {
        string strsql2 = "select M.regno,M.active, M.memberShip,M.nextmembership,M.doc,M.parentregnob,M.parentsideb,M.chk_dft_date,M.oCity,M.introregno,(isnull(M.Title,'')+ ' '+M.fname +' '+isnull(M.lname,'')) as name,M.memcode,M.randomID,L.loginid,K.kitcode, K.Kitprice,isnull(m.chk_dft_date,'1/1/1900')as chk_dft_date,m.ocity,m.ostate,m.introposm,m.confpayno, s.DesigName, s.slab, SS.Loginid as SLoginID  from member_master m,  member_Login L, Kit_master K, Slabrates S, member_master SS where SS.regno=M.introregno and S.Levels=m.lvlid and M.regno=L.regno and K.kid=M.kid and M.introregno in(" + parentid + ") order by M.regNo asc";
        DataSet ds1 = new DataSet();
        SqlDataAdapter da = new SqlDataAdapter(strsql2, con);
        da.Fill(ds1);
        foreach (DataRow dr in ds1.Tables[0].Rows)
        {
            TreeNode tn1 = new TreeNode();
            string color1 = "Green";
            string color2 = "Green";
            string color3 = "#929A3B";
            string color4 = "#00005D";
            string color5 = "Maroon";
            if (Convert.ToInt32(dr["confpayno"].ToString()) == 0)
            { 
                //kyc member
                color1 = "Red";
                color2 = "#787070";
                color3 = "Red";
                color4 = "#787070";
                color5 = "#787070";
            }

            else if (Convert.ToInt32(dr["confpayno"].ToString()) >0)
            {//forcefuly activated
                color1 = "Green";
                color2 = "Green";
                color3 = "blue";
                color4 = "#00005d";
                color5 = "Maroon";
            }
            //else if (Convert.ToInt32(dr["membership"].ToString()) == 3 && Convert.ToInt32(dr["nextmembership"].ToString()) == 4)
            //{ //distributor
            //    color1 = "black";
            //    color2 = "Green";
            //    color3 = "Green";
            //    color4 = "#00005d";
            //    color5 = "Maroon";
            //}//select count(regno) from product_order where regno =3 and status=1 
            //if (Convert.ToBoolean(dr["active"].ToString()) == false)
            //{
            //    color1 = "#3B3737";
            //    color2 = "#3B3737";
            //    color3 = "#3B3737";
            //    color4 = "#3B3737";
            //    color5 = "#3B3737";
            //}
            //int count = Convert.ToInt32(objDUT.GetScalar("select count(regno) from product_order where regno ='" + Session["MaxReg"] + "' and status=1 "));
            //if (count == 1)
            //{
            //    color1 = "Gray";
            //    color2 = "Green";
            //    color3 = "orange";
            //    color4 = "#00005d";
            //    color5 = "Maroon";
            //}
            Int64 r = Convert.ToInt64(dr["regno"].ToString());
            int currentpayid = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0) from payout").ToString());
            currentpayid = currentpayid + 1;
            int previouspayid = Convert.ToInt32(objDUT.GetScalar("select isnull(max(payid),0) from payout").ToString());

            double PBVR_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid< " + currentpayid + ""));
            double PBVA_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid< " + currentpayid + ""));
            double GBVR_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(gbvA),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + "and  payid< " + currentpayid + ""));
            double GBVA_Previous = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(gbva),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + " and payid< " + currentpayid + ""));

            double PBVR_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));
            double PBVA_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(PBVA),0) FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));
            double GBVR_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(sum(gbvA),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));
            double GBVA_Current = Convert.ToDouble(objDUT.GetScalar("SELECT isnull(+sum(gbva),0.00)  FROM member_payout where regno=" + dr["regno"].ToString() + " and payid=" + currentpayid + ""));

            GetDetails(dr["regno"].ToString(), color1, color3, color2, previouspayid, currentpayid, PBVR_Previous, PBVA_Previous, GBVR_Previous, GBVA_Previous, PBVR_Current, PBVA_Current, GBVR_Current, GBVA_Current);
            tn1.Text = "<div style='color:" + color1 + "' >" + dr["name"].ToString() + " (<span style='color:" + color1 + "' onmouseout='hideddrivetip()'>" + dr["loginid"].ToString() + "</span>)-<span style='color:" + color1 + "'>[" + dr["DesigName"].ToString() + " (" + string.Format("{0:0}", dr["slab"]) + "%)]</span>=> <span style='color:" + color3 + "'>(PPoint=" + string.Format("{0:f}", Convert.ToDouble(PBVR_Previous)) + ", GPoint=" + string.Format("{0:f}", Convert.ToDouble(GBVR_Previous)) + "</span> / <span style='color:" + color1 + "'> PPoint=" + string.Format("{0:f}", Convert.ToDouble(PBVR_Current)) + ", GPoint=" + string.Format("{0:f}", Convert.ToDouble(GBVR_Current)) + ")</span></div>";
            tn1.ToolTip = "Sponsor: " + dr["SLoginID"].ToString();
            tn1.Value = dr["regno"].ToString();

            parentnode.ChildNodes.Add(tn1);
            tn1.SelectAction = TreeNodeSelectAction.None;
        }
    }
    protected void tView_TreeNodeExpanded(object sender, TreeNodeEventArgs e)
    {
        e.Node.ChildNodes.Clear();
        PopulateSubLevel(e.Node.Value, e.Node);
    }

    protected void GetDetails(string regno, string color1, string color3, string color2, int payid, int maxpayid, double PBVR_Previous, double PBVA_Previous, double GBVR_Previous, double GBVA_Previous, double PBVR_Current, double PBVA_Current, double GBVR_Current, double GBVA_Current)
    {






        string DQualified = "";
        string DLine = "";


        string loginid = objDUT.GetScalar("select loginid +' / '+ randomid from  member_master where regno='" + regno + "' ").ToString();
        string sponid = objDUT.GetScalar(" select loginid from member_master where regno=(select introregno from member_master where regno='" + regno + "') ").ToString();
        int count = Convert.ToInt32(objDUT.GetScalar("select count(payid) from member_payout where regno='" + regno + "' and payid=" + payid + ""));
        if (count > 0)
        {
            //DQualified = objDUT.GetScalar("select case when qualifieddirect=1 then 'Yes' else 'No' end from member_payout where regno='" + regno + "' and payid=" + payid + " ").ToString();
            //DLine = objDUT.GetScalar("select qualifiedDLeg from member_payout where regno='" + regno + "' and payid=" + payid + " ").ToString();
        }
        else
        {
            DQualified = "No";
            DLine = "No";

        }






        strtable = "ddrivetip(\"<div ><table cellpadding=0 cellspacing=0 width=100% >";
        strtable += "<thead><tr  ><th  colspan=3  ><Table width=100% >";
        strtable += " <tr  ><th    >User Name:</th> ";
        strtable += " <th  style=color:" + color3 + "   >" + loginid + "</th></TR> ";
        strtable += "<tr  ><th  >Sponsor ID:</th> ";
        strtable += " <th  >" + sponid + "</th></tr> ";

        strtable += "</th></tr><tr  ><th  colspan=3   ><hr></th></tr></thead>";
        strtable += "<tr   ><td  style=color:#00005D;   >  &nbsp;Last Month Business</span> </td><td>   </td><td style=color:green;>  Current Month Business  </td></tr>";
        strtable += "</th></tr><tr  ><td  colspan=3   ><hr></td></tr> ";
        strtable += "<tr  ><td  colspan=3  > ";
        strtable += "<Table width=100%><tr><td><Table width=100%> ";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;PBVR</font></td><td>" + PBVR_Previous + " </td></tr>";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;PBVA</font></td><td>" + PBVA_Previous + " </td></tr>";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;OBVR</font></td><td>" + GBVR_Previous + " </td></tr>";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;OBVA</font></td><td>" + GBVA_Previous + " </td></tr>";
        strtable += "</Table></TD><td>";

        strtable += "<Table width=100%>";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;PBVR</font></td><td>" + PBVR_Current + " </td></tr>";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;PBVA</font></td><td> " + PBVA_Current + "</td></tr>";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;OBVR</font></td><td>" + GBVR_Current + " </td></tr>";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;OBVA</font></td><td> " + GBVA_Current + "</td></tr>";
        strtable += "</Table></TD>";
        strtable += "</tr></td></tr></table></td></tr>";
        strtable += "</th></tr><tr  ><th  colspan=3   ><hr></th></tr></thead>";
        strtable += "<tr  ><td  colspan=3  > ";
        strtable += "<Table width=100%><tr><td><Table width=100%> ";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;D-Qualified</font></td><td>" + DQualified + "  </td></tr>";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;D-Line</font></td><td>" + DLine + " </td></tr>";

        strtable += "</Table></TD><td>";

        strtable += "<Table width=100%>";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;D-Qualified</font></td><td>XXXXX </td></tr>";
        strtable += "<tr   ><td    >&nbsp;<font color=black>&nbsp;D-Line</font></td><td> XXXXX</td></tr>";

        strtable += "</Table></TD>";
        strtable += "</tr></td></tr></table></td></tr>";


        strtable += "</table></div>\")";




    }
}