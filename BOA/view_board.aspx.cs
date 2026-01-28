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


public partial class BOA_view_board : System.Web.UI.Page
{
    SqlCommand cmd;
    SqlConnection cnn = new SqlConnection();
    SqlDataReader sdr;
    Utility objUT = new Utility();
    static long intSRegNo;
    long intReg, intReg1, intReg2;
    long lngRegNo, lngIntroRegNo;
    DataUtility objDUT = new DataUtility();
    string sp;
    int boardID = 0, PboardType;
    long SponsorRegno, iCode;
    long spill = 0;
    long r1, r2;
    int b,bt;
    long cpid = 0;


    #region Board Type Classess
    public string Silver_Board = "metro-overview red-color clearfix";
    public string Gold_Board = "metro-overview turquoise-color clearfix";
    public string Second_Board_RC = "metro-overview gray-color clearfix";
    public string Second_Board_RC_2 = "metro-overview green-color clearfix";
    public string Second_Board_RC_3 = "metro-overview blue-color clearfix";

    public string border1 = "metro-overview red-color clearfix";
    public string border2 = "metro-overview turquoise-color clearfix";
    public string border3 = "metro-overview gray-color clearfix";
    public string border4 = "metro-overview green-color clearfix";
    public string border5 = "metro-overview blue-color clearfix";
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        cnn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
        //this.Form.DefaultButton = this.Button1.UniqueID;
        if (!Page.IsPostBack)
        {
            int boardSize = Convert.ToInt32(objDUT.GetScalar("Select Limits from Settings where Caption='BoardSize'"));
            if (boardSize == 7)
            {
                Bord15.Visible = false;
            }
            if (boardSize == 15)
            {
                Bord15.Visible = false;
            }

            if (Request.QueryString["id"] == null)
            {
                if (Session["MaxReg"] == null)
                {
                    Response.Redirect("~/BOA/Default.aspx");
                }

            }

            else
            {
                int a = Convert.ToInt32(Request.QueryString[0]);

                Session["boardid"] = a - 1000;
            }

            callBoard();

            if (HiddenField1.Value == "")
            { }
            else
            {

                if (Convert.ToInt16(HiddenField1.Value) >= 1)
                {
                    TABLE17.Visible = true;
                    DataTable dtTemp = new DataTable();
                    DataColumn dc = new DataColumn();
                    dc.ColumnName = "regNo";
                    dc.DataType = System.Type.GetType("System.Int64");
                    dtTemp.Columns.Add(dc);

                    string strSPName = "sp_FollowerMemberas";
                    SqlCommand cmd = new SqlCommand(strSPName, cnn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add(new SqlParameter("@mRegNo", SqlDbType.BigInt)).Value = Convert.ToInt64(Session["MaxReg1"].ToString());
                    SqlParameter param = new SqlParameter("@folowers", SqlDbType.VarChar, 8000);
                    param.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(param);
                    cnn.Open();
                    cmd.ExecuteReader();
                    string strResult = cmd.Parameters["@folowers"].Value.ToString();
                    cnn.Close();
                    string[] arrRegNo;
                    arrRegNo = strResult.Split(',');
                    foreach (string sval in arrRegNo)
                    {
                        DataRow rd = dtTemp.NewRow();
                        rd[0] = Convert.ToInt64(sval);
                        dtTemp.Rows.Add(rd);
                    }
                    ////DataTable dtF = objDUT.GetDataTable("select b.* From member_board B, board_master M where m.bdid=B.bdid and M.bstatus=0 and B.bpos=1 and B.regno in(Select regno from member_master where depthsm>(select depthsM from member_master where regno='" + Session["MaxReg1"].ToString() + "')) and B.regno in(select regno from member_spillgen where spillgencode like '%/" + Session["MaxReg1"].ToString() + "/%' and treecode=0) order by bpos asc,boardchild desc");
                    /* 
                     when need  then user
                     */
                    //DataList1.DataSource = dtTemp;
                    //DataList1.DataBind();
                    int hours = Convert.ToInt32(objDUT.GetScalar("select limits from settings where caption='gmt'"));
                    DateTime d = DateTime.UtcNow.AddHours(hours);
                    lblTime.Text = d.ToString("MM-dd-yyyy") + " " + d.ToString("HH:mm");
                }
            }



            FillMember();


        }

    }


    public void FillMember()
    {
    }
    private void callBoard()
    {
        try
        {

            if (Request.QueryString.Count > 0)
            {
                DataTable dtBD = objDUT.GetDataTable("Select distinct B.boardType, mb.bdid,mb.parentBoard, mm.cid from board_master B, member_board mb, member_master mm where mb.bdid=b.bdid and mb.RegNo=mm.regNo and mb.bdid ='" + Session["boardid"].ToString() + "'");
                int bdid = Convert.ToInt32(dtBD.Rows[0]["bdid"].ToString());
                ViewState["bdid"] = bdid;
                DataTable dtt = objDUT.GetDataTable("Select top 1 B.boardType, mb.bdid,mb.parentBoard, mm.cid from board_master B, member_board mb, member_master mm where mb.bdid=b.bdid and mb.RegNo=mm.regNo and mb.bdid ='" + Session["boardid"].ToString() + "' order by MBid ");
                int pBbid = Convert.ToInt32(dtt.Rows[0]["parentBoard"].ToString());
                lblPbdid.Text = (pBbid + 1000).ToString();
                int board = Convert.ToInt32((Session["boardid"].ToString()));
                lblbdid.Text = (board + 1000).ToString();
                //  memberDetail1.Visible = true;
                FillBoard1(dtBD.Rows[0]["boardType"].ToString());
            }

            else
            {
                DataTable dtBD = objDUT.GetDataTable("Select distinct B.boardType, mb.bdid,mb.parentBoard, mm.cid from board_master B, member_board mb, member_master mm where mb.bdid=b.bdid and mb.RegNo=mm.regNo and mb.bdid=(Select top 1 bdid from member_board where regno='" + Session["MaxReg1"].ToString() + "' order by MBid desc)");
                int bdid = Convert.ToInt32(dtBD.Rows[0]["bdid"].ToString());
                int paretn = Convert.ToInt32(dtBD.Rows[0]["parentBoard"].ToString());
                bdid = bdid + 1000;
                int parent = Convert.ToInt32(paretn + 1000);
                lblbdid.Text = bdid.ToString();
                int pBdid = Convert.ToInt32(dtBD.Rows[0]["parentBoard"].ToString());
                pBdid = pBdid + 1000;
                lblPbdid.Text = pBdid.ToString();
                HiddenField1.Value = dtBD.Rows[0]["boardType"].ToString();
                FillBoard(dtBD.Rows[0]["boardType"].ToString());
            }
            
        }
        catch (Exception ex)
        {

        }
    }

    private void FillBoard(string bid)
    {
        try
        {
            //string strAssociateId = Session["MaxReg1"].ToString();
            //bool Flag = objUT.IsNumeric(strAssociateId);
            //if (Flag)
            //{
            //objMemberMaster.RegistrationNumber = Convert.ToInt64(Session["MaxReg1"].ToString());
            string strSql = " select count(*) from member_master where Regno=@MemberCode";
            SqlParameter[] arrParam = new SqlParameter[1];
            arrParam[0] = new SqlParameter("@MemberCode", SqlDbType.BigInt, 8);
            arrParam[0].Value = Convert.ToInt64(Session["MaxReg1"].ToString());
            if (!objDUT.IsExist(arrParam, strSql))
            {
                lblMsg.Text = objUT.ShowMsg(MsgType.BOARD);
                lblMsg.ForeColor = System.Drawing.Color.Blue;
            }
            else
            {
                // long regno;
                //regno = objUT.GetRegistrationNo(Session["MaxReg1"].ToString());
                // string strSqlSelect = " select regno,bpos,reflection1,reflection2 from member_board where bdid  in ( select top 1 bdid from member_board where regno=" + Session["MaxReg1"].ToString() + " order by MBid desc) order by bpos ";
                string strSqlSelect = " select mb.regno,mb.bpos,mb.reflection1,mb.reflection2,mm.mbentry,mb.cpid from member_board mb,member_master mm where  mb.BDid  in ( select top 1 bdid from member_board mb where mb.regno=" + Session["MaxReg1"].ToString() + "  order by mb.MBid desc) and mm.regno = mb.regno order by bpos ";
                //string strSqlSelect = " select distinct mcm.regno ,mcm.cpid,mcm.loginid, mb.bpos,mb.reflection1,mb.reflection2,mm.mbentry,mb.cpid from member_board mb,member_master mm,member_cycle_master mcm where  mb.BDid  in ( select top 1 bdid from member_board mb where mb.regno=" + Session["MaxReg1"].ToString() + "  order by mb.MBid desc) and mcm.cpid = mb.cpid and mm.regno=mb.regno  order by bpos ";
                string BoardGen = "/";
                //string strimg = " select mm.regno, mm.cid, c.flag from MEMBER_Master mm, COUNTRY c where mm.CID=c.CID and mm.regNo=" + Session["MaxReg1"].ToString();


                SqlDataReader dReader = objDUT.GetDataReader(strSqlSelect);
                while (dReader.Read())
                {
                    BoardGen = BoardGen + dReader["regno"].ToString();
                    BoardGen = BoardGen + ",";
                    BoardGen = BoardGen + dReader["bpos"].ToString();
                    BoardGen = BoardGen + ",";
                    BoardGen = BoardGen + dReader["reflection1"].ToString();
                    BoardGen = BoardGen + ",";
                    BoardGen = BoardGen + dReader["reflection2"].ToString();
                    BoardGen = BoardGen + ",";
                    BoardGen = BoardGen + dReader["mbentry"].ToString();
                    BoardGen = BoardGen + ",";
                    BoardGen = BoardGen + dReader["cpid"].ToString();
                    BoardGen = BoardGen + "/";

                }
                dReader.Close();
                Context.Items["BGen"] = BoardGen;
                Session["BGen"] = BoardGen;
                GenerateBoard(bid);

            }


        }
        catch (Exception ex)
        {
            lblMsg.Text = objUT.ShowMsg(MsgType.ERROR).ToString();
        }

    }



    private void FillBoard1(string bid)
    {
        try
        {

            string strSqlSelect = "select mb.regno,mb.bpos,mb.reflection1,mb.reflection2,mm.introRegno,mm.mbentry,mm.mbentry,mb.cpid from member_board mb join member_master mm on mb.regno = mm.regno where bdid  = '" + Session["boardid"] + "' order by MBid desc";


            //string strSqlSelect = " select mb.regno,mb.bpos,mb.reflection1,mb.reflection2  from member_board mb where  mb.BDid  in ( select top 1 bdid from member_board mb where mb.regno=" + Session["MaxReg1"].ToString() + "  order by mb.MBid desc) order by bpos ";
            string BoardGen = "/";
            // string strimg = " select mm.regno, mm.cid, c.flag from MEMBER_Master mm, COUNTRY c where mm.CID=c.CID and mm.regNo=" + Session["MaxReg1"].ToString();


            string bid1 = Session["boardid"].ToString();
            SqlDataReader dReader = objDUT.GetDataReader(strSqlSelect);
            while (dReader.Read())
            {

                BoardGen = BoardGen + dReader["introRegno"].ToString();
                BoardGen = BoardGen + ",";
                BoardGen = BoardGen + dReader["regno"].ToString();
                BoardGen = BoardGen + ",";
                BoardGen = BoardGen + dReader["bpos"].ToString();
                BoardGen = BoardGen + ",";
                BoardGen = BoardGen + dReader["reflection1"].ToString();
                BoardGen = BoardGen + ",";
                BoardGen = BoardGen + dReader["reflection2"].ToString();
                BoardGen = BoardGen + ",";
                BoardGen = BoardGen + dReader["mbentry"].ToString();
                BoardGen = BoardGen + ",";
                BoardGen = BoardGen + dReader["cpid"].ToString();
                BoardGen = BoardGen + "/";

            }
            dReader.Close();
            Context.Items["BGen"] = BoardGen;
            Session["BGen"] = BoardGen;
            GenerateBoard1(bid);
            //}       




        }


        catch (Exception ex)
        {
            lblMsg.Text = objUT.ShowMsg(MsgType.ERROR).ToString();
        }

    }


    private void GenerateBoard(string btype)
    {
        int mbentry = Convert.ToInt32(objDUT.GetScalar("select mbentry from member_master where regno = " + Session["MaxReg1"] + ""));
        string BoardGen = Session["BGen"].ToString();
        string delimStr = "/";
        char[] delimiter = delimStr.ToCharArray();
        BoardGen = BoardGen.Trim(delimiter);
        string[] arrGen;
        arrGen = BoardGen.Split(delimiter);

        TbBoard.Visible = true;
        lblMsg.Text = "";
        foreach (string sval in arrGen)
        {
            FillValues(sval, btype);

        }


    }


    private void GenerateBoard1(string btype)
    {

        int mbentry = Convert.ToInt32(objDUT.GetScalar("select mbentry from member_master where regno = " + Session["MaxReg"] + ""));
        string BoardGen = Session["BGen"].ToString();
        string delimStr = "/";
        char[] delimiter = delimStr.ToCharArray();
        BoardGen = BoardGen.Trim(delimiter);
        string[] arrGen;
        arrGen = BoardGen.Split(delimiter);

        TbBoard.Visible = true;
        lblMsg.Text = "";
        foreach (string sval in arrGen)
        {
            FillValues1(sval, btype);

        }


    }

    public void FillValues1(string sval, string boardType)
    {
        //try
        //{


        string delimStr = ",", bdtype = "", bdOType = "";
        char[] delimiter = delimStr.ToCharArray();
        string[] arrval = sval.Split(delimiter);
        string lbl1 = "lbl" + arrval[2] + "1";
        string lbl2 = "lbl" + arrval[2] + "2";
        string lbl3 = "lbl" + arrval[2] + "3";
        int mbentry = Convert.ToInt32(arrval[4]);

        string l = "l" + arrval[2];
        string r = "r" + arrval[2];
        Label ld = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(l);
        Label rd = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(r);
        Label l1 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl1);
        LinkButton l2 = (LinkButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl2);
        LinkButton l3 = (LinkButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl3);
        //-----------------------------------------------To display flag on board
        string img1 = "Img" + arrval[2] + "1";
        string img2 = "Img" + arrval[2] + "2";
        string img3 = "Img" + arrval[2] + "3";

        Image Im1 = (Image)this.Master.FindControl("ContentPlaceHolder1").FindControl(img1);
        Image Im2 = (Image)this.Master.FindControl("ContentPlaceHolder1").FindControl(img2);
        Image Im3 = (Image)this.Master.FindControl("ContentPlaceHolder1").FindControl(img3);

        Im1.ImageUrl = "../images/box.PNG";
        Im2.ImageUrl = "../images/box.PNG";
        Im3.ImageUrl = "../images/box.PNG";
        //------------------------

        HtmlTable t = (HtmlTable)this.Master.FindControl("ContentPlaceHolder1").FindControl("table" + arrval[1]);
        HtmlContainerControl Divtable = (HtmlContainerControl)this.Master.FindControl("ContentPlaceHolder1").FindControl("Divtable" + arrval[1]);

        DataTable dt = objDUT.GetDataTable("select b.boardTypename, b.boardType, b.boardname,boardincome from board_income_master b where boardtype = (select mbentry from member_master where regno = " + Session["MaxReg"].ToString() + ")");
        if (dt.Rows.Count > 0)
        {
            lblBoardType.Text = dt.Rows[0]["boardTypename"].ToString();
            lblBoard.Text = dt.Rows[0]["boardname"].ToString();
            lblBoard1.Text = dt.Rows[0]["boardincome"].ToString();
        }


        if (mbentry == 0)
        {

            t.Attributes.Add("Class", "border1");
            bdOType = "currentborderd1";
            Divtable.Attributes.Add("class", Silver_Board);
        }
        else if (mbentry == 1)
        {

            t.Attributes.Add("Class", "border2");
            bdOType = "currentborderd2";
            Divtable.Attributes.Add("class", Gold_Board);
        }
        else if (mbentry == 2)
        {

            t.Attributes.Add("Class", "border3");
            bdOType = "currentborderd3";
            Divtable.Attributes.Add("class", Second_Board_RC);

        }
        else if (mbentry == 3)
        {

            t.Attributes.Add("Class", "border4");
            bdOType = "currentborderd4";
            Divtable.Attributes.Add("class", Second_Board_RC_2);
        }

        else if (mbentry == 4)
        {

            t.Attributes.Add("Class", "border5");
            bdOType = "currentborderd5";
            Divtable.Attributes.Add("class", Second_Board_RC_3);
        }

        //********************
        intSRegNo = Convert.ToInt64(arrval[0]);

        intReg = Convert.ToInt64(arrval[1]);
        intReg1 = Convert.ToInt64(arrval[3]);
        intReg2 = Convert.ToInt64(arrval[4]);
        cpid = Convert.ToInt64(arrval[6]);

        if (intReg == intSRegNo)
        {
            int tpos = Convert.ToInt32(arrval[1]);

            switch (tpos)
            {

                case 1:
                    table1.Attributes.Add("Class", bdOType);
                    break;
                case 2:
                    table2.Attributes.Add("Class", bdOType);
                    break;
                case 3:
                    table3.Attributes.Add("Class", bdOType);
                    break;
                case 4:
                    table4.Attributes.Add("Class", bdOType);
                    break;
                case 5:
                    table5.Attributes.Add("Class", bdOType);
                    break;
                case 6:
                    table6.Attributes.Add("Class", bdOType);
                    break;
                case 7:
                    table7.Attributes.Add("Class", bdOType);
                    break;
                case 8:
                    table8.Attributes.Add("Class", bdOType);
                    break;
                case 9:
                    table9.Attributes.Add("Class", bdOType);
                    break;
                case 10:
                    table10.Attributes.Add("Class", bdOType);
                    break;
                case 11:
                    table11.Attributes.Add("Class", bdOType);
                    break;
                case 12:
                    table12.Attributes.Add("Class", bdOType);
                    break;
                case 13:
                    table13.Attributes.Add("Class", bdOType);
                    break;
                case 14:
                    table14.Attributes.Add("Class", bdOType);
                    break;
                case 15:
                    table15.Attributes.Add("Class", bdOType);
                    break;
                default:
                    break;

            }
        }
        //*******end***********
        //---------------------- Get Upline Board Details
        if (arrval[1] == "1")
        {
            if (intReg > 2)
            {
                iCode = Convert.ToInt64(objDUT.GetScalar("Select introRegNo from Member_Master where regno=" + intReg + "").ToString());

                boardID = Convert.ToInt32(objDUT.GetScalar("Select top 1 bdid from member_board where regno='" + iCode + "' order by mbid desc").ToString());

                DataTable upBoard = objDUT.GetDataTable("Select M.cid, M.Loginid,M.mbentry,M.introRegNo,B.*, bm.boardtype from member_master M, member_board B, board_master bm where b.bdid=bm.bdid and b.regno=M.regno and B.regno='" + iCode + "' and B.bdid='" + boardID + "'");
                Label1.Text = upBoard.Rows[0]["Loginid"].ToString();
                Label1.CommandArgument = upBoard.Rows[0]["regno"].ToString();
                Label1.ToolTip = "Sponsored By : " + objUT.GetLoginId(Convert.ToInt64(upBoard.Rows[0]["introregno"].ToString()));
                int cntid = Convert.ToInt32(upBoard.Rows[0]["cid"]);
                Image3.ImageUrl = "Handler.ashx?ID=" + cntid + "";
                Image3.Style["display"] = "block";
                int btype = Convert.ToInt32(upBoard.Rows[0]["mbentry"].ToString());
                btype++;
                Table16.Attributes.Add("Class", "border" + btype.ToString());

                string class_values = "";
                if (btype.ToString() == "1")
                {
                    class_values = Silver_Board;
                }
                else if (btype.ToString() == "2")
                {
                    class_values = Gold_Board;
                }
                else if (btype.ToString() == "3")
                {
                    class_values = Second_Board_RC;
                }
                else if (btype.ToString() == "4")
                {
                    class_values = Second_Board_RC_2;
                }
                else if (btype.ToString() == "5")
                {
                    class_values = Second_Board_RC_3;
                }
                DivTable16.Attributes.Add("Class", class_values);

                if (upBoard.Rows[0]["Reflection1"].ToString() != "0")
                {
                    LinkButton1.CommandArgument = upBoard.Rows[0]["Reflection1"].ToString();
                    string strLogx = objUT.GetLoginIdbycpid(Convert.ToInt64(upBoard.Rows[0]["Reflection1"].ToString()), Convert.ToInt64(upBoard.Rows[0]["cpid"].ToString())).ToString();
                    LinkButton1.Text = strLogx;
                    spill = Convert.ToInt64(objDUT.GetScalar("Select cid, introRegNo from Member_Master where regno=" + Convert.ToInt64(upBoard.Rows[0]["Reflection1"].ToString()) + "").ToString());
                    if (spill != SponsorRegno)
                        LinkButton1.Text = LinkButton1.Text + "<sup>*</sup>";
                    sp = objDUT.GetScalar("Select Loginid from Member_Master where regno=(Select introregno From member_Master where regno=" + Convert.ToInt64(upBoard.Rows[0]["Reflection1"].ToString()) + ")").ToString();
                    LinkButton1.ToolTip = "Sponsor By : " + sp;
                    int cid = Convert.ToInt32(objDUT.GetScalar("Select cid from Member_Master where loginid='" + strLogx + "'"));
                    Image1.ImageUrl = "Handler.ashx?ID=" + cid + "";
                    Image1.Style["display"] = "block";

                }
                if (upBoard.Rows[0]["Reflection2"].ToString() != "0")
                {
                    LinkButton2.CommandArgument = upBoard.Rows[0]["Reflection2"].ToString();
                    string strLogx = objUT.GetLoginIdbycpid(Convert.ToInt64(upBoard.Rows[0]["Reflection2"].ToString()), Convert.ToInt64(upBoard.Rows[0]["cpid"].ToString())).ToString();
                    LinkButton2.Text = strLogx;
                    spill = Convert.ToInt64(objDUT.GetScalar("Select introRegNo from Member_Master where regno=" + Convert.ToInt64(upBoard.Rows[0]["Reflection2"].ToString()) + "").ToString());
                    if (spill != SponsorRegno)
                        LinkButton2.Text = LinkButton2.Text + "<sup>*</sup>";
                    sp = objDUT.GetScalar("Select Loginid from Member_Master where regno=(Select introregno From member_Master where regno=" + Convert.ToInt64(upBoard.Rows[0]["Reflection2"].ToString()) + ")").ToString();
                    LinkButton2.ToolTip = "Sponsor By : " + sp;

                    int cid = Convert.ToInt32(objDUT.GetScalar("Select  isnull(max(cid),0) from Member_Master where loginid='" + strLogx + "'"));
                    Image2.ImageUrl = "Handler.ashx?ID=" + cid + "";
                    Image2.Style["display"] = "block";
                }
                boardID = boardID + 1000;
                Label2.Text = boardID.ToString();
            }
            //}
        }


        if (intReg != 0)
        {

            string strLog1 = objUT.GetLoginIdbycpid(intReg,cpid).ToString();
            l1.Text = strLog1;
            sp = objDUT.GetScalar("Select Loginid from Member_Master where regno=(Select introregno From member_Master where regno=" + intReg + ")").ToString();
            l1.ToolTip = "Sponsor By : " + sp;
            int cid = Convert.ToInt32(objDUT.GetScalar("Select isnull(max(cid),0) from Member_Master where regno=" + intReg + ""));
            Im1.Style["display"] = "block";
            Im1.ImageUrl = "Handler.ashx?ID=" + cid + "";
        }
        else
        {
            l1.Text = String.Empty;
            Im1.ImageUrl = "../images/box.PNG";
        }
        if (intReg1 != 0)
        {
            l2.CommandArgument = intReg1.ToString();
            string strLog2 = objUT.GetLoginIdbycpid(intReg1,cpid).ToString();
            l2.Text = strLog2;
            spill = Convert.ToInt64(objDUT.GetScalar("Select introRegNo from Member_Master where regno=" + intReg1 + "").ToString());
            if (spill != intReg)
                l2.Text = l2.Text + "<sup>*</sup>";
            sp = objDUT.GetScalar("Select Loginid from Member_Master where regno=(Select introregno From member_Master where regno=" + intReg1 + ")").ToString();
            l2.ToolTip = "Sponsor By : " + sp;
            int cid = Convert.ToInt32(objDUT.GetScalar("Select isnull(max(cid),0) from Member_Master where regno=" + intReg1 + ""));
            Im2.Style["display"] = "block";
            Im2.ImageUrl = "Handler.ashx?ID=" + cid + "";
        }
        else
        {
            l2.Text = String.Empty;
            Im2.ImageUrl = "../images/box.PNG";
        }
        if (intReg2 != 0)
        {
            l3.CommandArgument = intReg2.ToString();
            string strLog3 = objUT.GetLoginIdbycpid(intReg2,cpid).ToString();
            l3.Text = strLog3;
            spill = Convert.ToInt64(objDUT.GetScalar("Select introRegNo from Member_Master where regno=" + intReg2 + "").ToString());
            if (spill != intReg)
                l3.Text = l3.Text + "<sup>*</sup>";
            sp = objDUT.GetScalar("Select Loginid from Member_Master where regno=(Select introregno From member_Master where regno=" + intReg2 + ")").ToString();
            l3.ToolTip = "Sponsor By : " + sp;
            int cid = Convert.ToInt32(objDUT.GetScalar("Select cid from Member_Master where regno=" + intReg2 + ""));
            Im3.Style["display"] = "block";
            Im3.ImageUrl = "Handler.ashx?ID=" + cid + "";

        }
        else
        {
            l3.Text = String.Empty;
            Im3.ImageUrl = "../images/box.PNG";
        }
        //}
        //catch (Exception ex)
        //{
        //    lblMsg.Text = objUT.ShowMsg(MsgType.ERROR).ToString();
        //}


    }


    public void FillValues(string sval, string boardType)
    {
        //try
        //{


        string delimStr = ",", bdOType = "";
        char[] delimiter = delimStr.ToCharArray();
        string[] arrval = sval.Split(delimiter);

        string lbl1 = "lbl" + arrval[1] + "1";
        string lbl2 = "lbl" + arrval[1] + "2";
        string lbl3 = "lbl" + arrval[1] + "3";
        int mbentry = Convert.ToInt32(arrval[4]);
        string l = "l" + arrval[1];
        string r = "r" + arrval[1];
        Label ld = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(l);
        Label rd = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(r);
        Label l1 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl1);
        LinkButton l2 = (LinkButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl2);
        LinkButton l3 = (LinkButton)this.Master.FindControl("ContentPlaceHolder1").FindControl(lbl3);
        //-----------------------------------------------To display flag on board
        string img1 = "Img" + arrval[1] + "1";
        string img2 = "Img" + arrval[1] + "2";
        string img3 = "Img" + arrval[1] + "3";

        Image Im1 = (Image)this.Master.FindControl("ContentPlaceHolder1").FindControl(img1);
        Image Im2 = (Image)this.Master.FindControl("ContentPlaceHolder1").FindControl(img2);
        Image Im3 = (Image)this.Master.FindControl("ContentPlaceHolder1").FindControl(img3);

        Im1.ImageUrl = "../images/box.PNG";
        Im2.ImageUrl = "../images/box.PNG";
        Im3.ImageUrl = "../images/box.PNG";
        //------------------------

        HtmlTable t = (HtmlTable)this.Master.FindControl("ContentPlaceHolder1").FindControl("table" + arrval[1]);
        HtmlContainerControl Divtable = (HtmlContainerControl)this.Master.FindControl("ContentPlaceHolder1").FindControl("Divtable" + arrval[1]);
        DataTable dt = objDUT.GetDataTable("select b.boardTypename, b.boardType ,b.boardname,boardincome from board_income_master b where boardtype = (select mbentry from member_master where regno = " + Session["MaxReg1"].ToString() + ")");

        if (dt.Rows.Count > 0)
        {
            lblBoardType.Text = dt.Rows[0]["boardTypename"].ToString();
            lblBoard.Text = dt.Rows[0]["boardname"].ToString();
            lblBoard1.Text = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["boardincome"].ToString())).ToString();
        }



        if (mbentry == 0)
        {

            t.Attributes.Add("Class", "border1");
            bdOType = "currentborderd1";
            Divtable.Attributes.Add("Class", Silver_Board);
        }
        else if (mbentry == 1)
        {

            t.Attributes.Add("Class", "border2");
            bdOType = "currentborderd2";
            Divtable.Attributes.Add("Class", Gold_Board);
        }
        else if (mbentry == 2)
        {

            t.Attributes.Add("Class", "border3");
            bdOType = "currentborderd3";
            Divtable.Attributes.Add("Class", Second_Board_RC);
        }
        else if (mbentry == 3)
        {

            t.Attributes.Add("Class", "border4");
            bdOType = "currentborderd4";
            Divtable.Attributes.Add("Class", Second_Board_RC_2);
        }

        else if (mbentry == 4)
        {

            t.Attributes.Add("Class", "border5");
            bdOType = "currentborderd5";
            Divtable.Attributes.Add("Class", Second_Board_RC_3);

        }

        intSRegNo = Convert.ToInt64(Session["MaxReg1"].ToString());

        intReg = Convert.ToInt64(arrval[0]);
        intReg1 = Convert.ToInt64(arrval[2]);
        intReg2 = Convert.ToInt64(arrval[3]);
        cpid = Convert.ToInt64(arrval[5]);

        if (intReg == intSRegNo)
        {
            int tpos = Convert.ToInt32(arrval[1]);

            switch (tpos)
            {

                case 1:
                    table1.Attributes.Add("Class", bdOType);
                    break;
                case 2:
                    table2.Attributes.Add("Class", bdOType);
                    break;
                case 3:
                    table3.Attributes.Add("Class", bdOType);
                    break;
                case 4:
                    table4.Attributes.Add("Class", bdOType);
                    break;
                case 5:
                    table5.Attributes.Add("Class", bdOType);
                    break;
                case 6:
                    table6.Attributes.Add("Class", bdOType);
                    break;
                case 7:
                    table7.Attributes.Add("Class", bdOType);
                    break;
                case 8:
                    table8.Attributes.Add("Class", bdOType);
                    break;
                case 9:
                    table9.Attributes.Add("Class", bdOType);
                    break;
                case 10:
                    table10.Attributes.Add("Class", bdOType);
                    break;
                case 11:
                    table11.Attributes.Add("Class", bdOType);
                    break;
                case 12:
                    table12.Attributes.Add("Class", bdOType);
                    break;
                case 13:
                    table13.Attributes.Add("Class", bdOType);
                    break;
                case 14:
                    table14.Attributes.Add("Class", bdOType);
                    break;
                case 15:
                    table15.Attributes.Add("Class", bdOType);
                    break;
                default:
                    break;

            }
        }
        //*******end***********
        //---------------------- Get Upline Board Details
        if (arrval[1] == "1")
        {
            if (intReg > 2)
            {
                iCode = Convert.ToInt64(objDUT.GetScalar("Select introRegNo from Member_Master where regno=" + intReg + "").ToString());

                boardID = Convert.ToInt32(objDUT.GetScalar("Select top 1 bdid from member_board where regno='" + iCode + "' order by mbid desc").ToString());

                DataTable upBoard = objDUT.GetDataTable("Select M.cid, M.Loginid,M.mbentry,M.introRegNo,B.*, bm.boardtype from member_master M, member_board B, board_master bm where b.bdid=bm.bdid and b.regno=M.regno and B.regno='" + iCode + "' and B.bdid='" + boardID + "'");
                Label1.Text = upBoard.Rows[0]["Loginid"].ToString();
                Label1.CommandArgument = upBoard.Rows[0]["regno"].ToString();
                Label1.ToolTip = "Sponsored By : " + objUT.GetLoginId(Convert.ToInt64(upBoard.Rows[0]["introregno"].ToString()));
                int cntid = Convert.ToInt32(upBoard.Rows[0]["cid"]);
                Image3.ImageUrl = "Handler.ashx?ID=" + cntid + "";
                Image3.Style["display"] = "block";
                int btype = Convert.ToInt32(upBoard.Rows[0]["mbentry"].ToString());
                btype++;
                Table16.Attributes.Add("Class", "border" + btype.ToString());
                string class_values = "";
                if (btype.ToString() == "1")
                {
                    class_values = Silver_Board;
                }
                else if (btype.ToString() == "2")
                {
                    class_values = Gold_Board;
                }
                else if (btype.ToString() == "3")
                {
                    class_values = Second_Board_RC;
                }
                else if (btype.ToString() == "4")
                {
                    class_values = Second_Board_RC_2;
                }
                else if (btype.ToString() == "5")
                {
                    class_values = Second_Board_RC_3;
                }
                DivTable16.Attributes.Add("Class", class_values);
                if (upBoard.Rows[0]["Reflection1"].ToString() != "0")
                {
                    LinkButton1.CommandArgument = upBoard.Rows[0]["Reflection1"].ToString();
                    string strLogx = objUT.GetLoginIdbycpid(Convert.ToInt64(upBoard.Rows[0]["Reflection1"].ToString()), Convert.ToInt64(upBoard.Rows[0]["cpid"].ToString())).ToString();
                    LinkButton1.Text = strLogx;
                    spill = Convert.ToInt64(objDUT.GetScalar("Select cid, introRegNo from Member_Master where regno=" + Convert.ToInt64(upBoard.Rows[0]["Reflection1"].ToString()) + "").ToString());
                    if (spill != SponsorRegno)
                        LinkButton1.Text = LinkButton1.Text + "<sup>*</sup>";
                    sp = objDUT.GetScalar("Select Loginid from Member_Master where regno=(Select introregno From member_Master where regno=" + Convert.ToInt64(upBoard.Rows[0]["Reflection1"].ToString()) + ")").ToString();
                    LinkButton1.ToolTip = "Sponsor By : " + sp;
                    int cid = Convert.ToInt32(objDUT.GetScalar("Select cid from Member_Master where loginid='" + strLogx + "'"));
                    Image1.ImageUrl = "Handler.ashx?ID=" + cid + "";
                    Image1.Style["display"] = "block";

                }
                if (upBoard.Rows[0]["Reflection2"].ToString() != "0")
                {
                    LinkButton2.CommandArgument = upBoard.Rows[0]["Reflection2"].ToString();
                    string strLogx = objUT.GetLoginIdbycpid(Convert.ToInt64(upBoard.Rows[0]["Reflection2"].ToString()), Convert.ToInt64(upBoard.Rows[0]["cpid"].ToString())).ToString();
                    LinkButton2.Text = strLogx;
                    spill = Convert.ToInt64(objDUT.GetScalar("Select introRegNo from Member_Master where regno=" + Convert.ToInt64(upBoard.Rows[0]["Reflection2"].ToString()) + "").ToString());
                    if (spill != SponsorRegno)
                        LinkButton2.Text = LinkButton2.Text + "<sup>*</sup>";
                    sp = objDUT.GetScalar("Select Loginid from Member_Master where regno=(Select introregno From member_Master where regno=" + Convert.ToInt64(upBoard.Rows[0]["Reflection2"].ToString()) + ")").ToString();
                    LinkButton2.ToolTip = "Sponsor By : " + sp;

                    int cid = Convert.ToInt32(objDUT.GetScalar("Select  isnull(max(cid),0) from Member_Master where loginid='" + strLogx + "'"));
                    Image2.ImageUrl = "Handler.ashx?ID=" + cid + "";
                    Image2.Style["display"] = "block";
                }
                boardID = boardID + 1000;
                Label2.Text = boardID.ToString();
            }
            //}
        }


        if (intReg != 0)
        {

            string strLog1 = objUT.GetLoginIdbycpid(intReg, cpid).ToString();
            if (l1.Text == "")
            {
                l1.Text = objDUT.GetScalar("Select Loginid from Member_Master where regno=" + intReg).ToString();
            }
            else
            {
                l1.Text = strLog1;
            }
            sp = objDUT.GetScalar("Select Loginid from Member_Master where regno=(Select introregno From member_Master where regno=" + intReg + ")").ToString();
            l1.ToolTip = "Sponsor By : " + sp;
            int cid = Convert.ToInt32(objDUT.GetScalar("Select isnull(max(cid),0) from Member_Master where regno=" + intReg + ""));
            Im1.Style["display"] = "block";
            Im1.ImageUrl = "Handler.ashx?ID=" + cid + "";
        }
        else
        {
            l1.Text = String.Empty;
            Im1.ImageUrl = "../images/box.PNG";
        }
        if (intReg1 != 0)
        {
            l2.CommandArgument = intReg1.ToString();
            string strLog2 = objUT.GetLoginIdbycpid(intReg1, cpid).ToString();
            if (strLog2 == "")
            {
                l2.Text = objDUT.GetScalar("Select Loginid from Member_Master where regno=" + intReg1).ToString();
            }
            else
            {
                l2.Text = strLog2;
            }
           
            spill = Convert.ToInt64(objDUT.GetScalar("Select introRegNo from Member_Master where regno=" + intReg1 + "").ToString());
            if (spill != intReg)
                l2.Text = l2.Text + "<sup>*</sup>";
            sp = objDUT.GetScalar("Select Loginid from Member_Master where regno=(Select introregno From member_Master where regno=" + intReg1 + ")").ToString();
            l2.ToolTip = "Sponsor By : " + sp;
            int cid = Convert.ToInt32(objDUT.GetScalar("Select isnull(max(cid),0) from Member_Master where regno=" + intReg1 + ""));
            Im2.Style["display"] = "block";
            Im2.ImageUrl = "Handler.ashx?ID=" + cid + "";
        }
        else
        {
            l2.Text = String.Empty;
            Im2.ImageUrl = "../images/box.PNG";
        }
        if (intReg2 != 0)
        {
            l3.CommandArgument = intReg2.ToString();
            string strLog3 = objUT.GetLoginIdbycpid(intReg2, cpid).ToString();
            if (strLog3 == "")
            {
                l3.Text = objDUT.GetScalar("Select Loginid from Member_Master where regno=" + intReg2).ToString();
            }
            else
            {
                l3.Text = strLog3;
            }
        
            spill = Convert.ToInt64(objDUT.GetScalar("Select introRegNo from Member_Master where regno=" + intReg2 + "").ToString());
            if (spill != intReg)
                l3.Text = l3.Text + "<sup>*</sup>";
            sp = objDUT.GetScalar("Select Loginid from Member_Master where regno=(Select introregno From member_Master where regno=" + intReg2 + ")").ToString();
            l3.ToolTip = "Sponsor By : " + sp;
            int cid = Convert.ToInt32(objDUT.GetScalar("Select cid from Member_Master where regno=" + intReg2 + ""));
            Im3.Style["display"] = "block";
            Im3.ImageUrl = "Handler.ashx?ID=" + cid + "";

        }
        else
        {
            l3.Text = String.Empty;
            Im3.ImageUrl = "../images/box.PNG";
        }
        //}
        //catch (Exception ex)
        //{
        //    lblMsg.Text = objUT.ShowMsg(MsgType.ERROR).ToString();
        //}
    }
    protected void Button1_Click(object sender, EventArgs e)
    {



        Literal1.Text = "";
        if (TextBox1.Text == "")
        {
            Session["MaxReg1"] = Session["MaxReg"].ToString();
            callBoard();
            lblMsg.Text = "Enter Member ID";
            Literal1.Text = "<script>alert('Enter Member ID');</script>";
            return;
        }

        long newBoard = objUT.GetRegistrationNo(TextBox1.Text.Trim());
        //**************Check for exist in Downline or not
        int count = Convert.ToInt32(objDUT.GetScalar("select  count(regno) from member_spillgen where spillgencode like '%/" + Session["MaxReg"].ToString() + "/%' and treecode=0 and regno=" + newBoard + "").ToString());
        if (count == 0)
        {
            if (newBoard.ToString() != Session["MaxReg"].ToString())
            {
                // lblMsg.Text = "Member Not Exists in your Downline";
                //return;
            }
            else
            {
                lblMsg.Text = "";
            }
        }
        if (newBoard > 1)
        {
            Session["MaxReg1"] = newBoard.ToString();

            Response.Redirect("getBoard.aspx?id=" + Session["MaxReg1"].ToString());
        }
        else
        {
            Session["MaxReg1"] = Session["MaxReg"].ToString();
            callBoard();
            Literal1.Text = "<script>alert('Invalid Member ID');</script>";
            lblMsg.Text = "Invalid Member ID";
            return;
        }
    }


    protected void lbl12_Click(object sender, CommandEventArgs e)
    {
        Session["MaxReg1"] = e.CommandArgument;
        Response.Redirect("getBoard.aspx?id=" + Session["MaxReg1"].ToString());
    }
    protected void LinkButton1_Click(object sender, EventArgs e)
    {

    }

    protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            HiddenField hd1 = (HiddenField)e.Item.FindControl("hf1");

            if (hd1.Value != "0")
            {
                string strSqlSelect = " select top 1 regno,reflection1,reflection2,bdid from member_board where regno=" + hd1.Value + " order by MBid desc";
                SqlDataReader dReader = objDUT.GetDataReader(strSqlSelect);
                while (dReader.Read())
                {

                    r1 = Convert.ToInt64(dReader["reflection1"].ToString());
                    r2 = Convert.ToInt64(dReader["reflection2"].ToString());
                    b = Convert.ToInt32(dReader["bdid"].ToString());

                }
                dReader.Close();
                dReader.Dispose();
                //-------------

                bt = Convert.ToInt32(objDUT.GetScalar("Select boardType from board_master where bdid=" + b + "").ToString());
                HtmlTable t = (HtmlTable)e.Item.FindControl("T");

                if (bt == 0)
                {
                    t.Attributes.Add("Class", "border1");

                }
                else if (bt == 1)
                {
                    t.Attributes.Add("Class", "border2");

                }
                else if (bt == 2)
                {
                    t.Attributes.Add("Class", "border3");

                }
                else if (bt == 3)
                {
                    t.Attributes.Add("Class", "border4");

                }
                else if (bt == 4)
                {
                    t.Attributes.Add("Class", "border5");

                }

                //----------------
                LinkButton l1 = (LinkButton)e.Item.FindControl("l1");
                l1.Text = objDUT.GetScalar("Select loginid from member_master where regno='" + hd1.Value + "'").ToString();
                l1.ToolTip = "Sponsored By : " + objDUT.GetScalar("Select loginid from member_master where regno=(Select introregno from member_master where regno='" + hd1.Value + "')").ToString();
                l1.CommandArgument = hd1.Value;
                if (r1 > 0)
                {
                    LinkButton l2 = (LinkButton)e.Item.FindControl("l2");
                    l2.Text = objDUT.GetScalar("Select loginid from member_master where regno='" + r1 + "'").ToString();
                    l2.CommandArgument = r1.ToString();
                    l2.ToolTip = "Sponsored By : " + objDUT.GetScalar("Select loginid from member_master where regno=(Select introregno from member_master where regno='" + r1 + "')").ToString();

                    spill = Convert.ToInt64(objDUT.GetScalar("Select introRegNo from Member_Master where regno=" + r1 + "").ToString());
                    if (spill != Convert.ToInt64(hd1.Value))
                        l2.Text = l2.Text + "<sup>*</sup>";
                }
                if (r2 > 0)
                {
                    LinkButton l3 = (LinkButton)e.Item.FindControl("l3");
                    l3.Text = objDUT.GetScalar("Select loginid from member_master where regno='" + r2 + "'").ToString();
                    l3.CommandArgument = r2.ToString();
                    l3.ToolTip = "Sponsored By : " + objDUT.GetScalar("Select loginid from member_master where regno=(Select introregno from member_master where regno='" + r2 + "')").ToString();
                    spill = Convert.ToInt64(objDUT.GetScalar("Select introRegNo from Member_Master where regno=" + r2 + "").ToString());
                    if (spill != Convert.ToInt64(hd1.Value))
                        l3.Text = l3.Text + "<sup>*</sup>";
                }
                // Label lblBDID = (Label)e.Item.FindControl("lblBDID");
                b = b + 1000;
                //lblBDID.Text = "Board # " + b.ToString();
            }

        }
    }
    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {
        Session["MaxReg1"] = e.CommandArgument;
        Response.Redirect("getBoard.aspx?id=" + Session["MaxReg1"].ToString());
    }




    protected void SearchButton(object sender, EventArgs e)
    {

    }
}