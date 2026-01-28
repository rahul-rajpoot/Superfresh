using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using AdminCurrency;
using System.Web.UI.HtmlControls;
using System.Configuration;
using System.Data;
public partial class BOA_ViewStartPage1 : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string url = string.Empty, pageName = string.Empty, query = string.Empty;
    Int64 aa = 0;
    SqlCommand cmd = new SqlCommand();
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlDataReader sdr;
    string starid = "0";
    int ICount = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        string ss = "Contspan1";
        // HtmlContainerControl cdf = (HtmlContainerControl)this.Master.FindControl("ContentPlaceHolder1").FindControl(ss);
        //  cdf.Visible = true;
       
        if (!Page.IsPostBack)
        {
            Label12.Text = "0";
            Label11.Text = "0";
            Label21.Text = "0";
            Label22.Text = "0";
            Label31.Text = "0";
            Label32.Text = "0";
            if (Session["MaxReg"] == null)
            {
                Response.Redirect("logout.aspx");
            }
         
            if (Request.QueryString.Count > 0)
            {
                starid = Request.QueryString[0];
                if (Request.QueryString["show"] != null)
                {
                }
                else
                {
                    Session["regnoAG"] = objDUT.GetScalar("select regno from Member_Cycle_Master where starid=" + starid + "").ToString();
                }
            }
            Int32 CIM = 0;
            if (Request.QueryString.Count>1)
            {
                
                CIM = Convert.ToInt32(Request.QueryString[1]);
                hdCIM.Value =  Request.QueryString[1].ToString();
            }
            else
            {
                CIM = 1;
            }
            bindHeader(CIM);
            string strSPName = "sp_downPersonalStarTree_Live";
            SqlCommand cmd = new SqlCommand(strSPName, con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add(new SqlParameter("@regno", SqlDbType.Int)).Value = starid;
            cmd.Parameters.Add(new SqlParameter("@CIM", SqlDbType.Int)).Value = CIM;
            SqlParameter param = new SqlParameter("@downSpill", SqlDbType.VarChar, 8000);
            param.Direction = ParameterDirection.Output;
            cmd.Parameters.Add(param);
            con.Open();
            cmd.ExecuteReader();
            string Data = cmd.Parameters["@downSpill"].Value.ToString();
            DataTable dt = null;
            SqlParameter[] param2 = new SqlParameter[1];
            param2[0] = new SqlParameter("@Data", SqlDbType.VarChar, 8000);
            param2[0].Value = Data;
            dt = objDUT.GetDataTableSP(param2, "sp_gettablesdata");
            string[] RecordArr;
            string[] RecordArr2;
            for (int i = 0; i <= dt.Rows.Count-1; i++)
            {
                decimal vResult = 0;
                decimal Val = 100;
                string PerCentage = Val.ToString() + "%";
                if (dt.Rows[i]["Item"].ToString() == "0")
                {
                    ICount = ICount + 1;
                    vResult = 12 - ICount;
                    Val = (vResult / 12) * 100;
                }
                if (vResult == 0)
                {
                    lbl_member.Text = (12 - 12).ToString();
                    Val = 100;
                    PerCentage = Val.ToString() + "%";
                }
                else
                {
                    lbl_member.Text = (12 - vResult).ToString();
                    PerCentage = Val.ToString() + "%";
                }
                DivProgress.Style.Add("width", PerCentage);
                RecordArr = new string[5];
                RecordArr2 = new string[2];
                string imgID = "img" + dt.Rows[i]["id"].ToString();
                string anchorId = "anch" + dt.Rows[i]["id"].ToString();
                HtmlImage htmlimg = (HtmlImage)this.Master.FindControl("ContentPlaceHolder1").FindControl(imgID);
                HtmlAnchor anchortag = (HtmlAnchor)this.Master.FindControl("ContentPlaceHolder1").FindControl(anchorId);
                if (Convert.ToInt32(objDUT.GetScalar("select reentry from Member_Cycle_Master where starid=" + dt.Rows[i]["Item"].ToString() + "")) == 1)
                {
                    htmlimg.Src = "images/star-silver-90px.png";
                    if (Convert.ToInt64(objDUT.GetScalar("select regno from Member_Cycle_Master where starid=" + dt.Rows[i]["Item"].ToString() + "")) == Convert.ToInt64(Session["regnoAG"].ToString()))
                    {
                        htmlimg.Src = "images/starBluesliver.png";
                    }
                }
                else
                {
                    aa=Convert.ToInt64(objDUT.GetScalar("select regno from Member_Cycle_Master where starid=" + dt.Rows[i]["Item"].ToString() + ""));

                    if ( aa== Convert.ToInt64(Session["regnoAG"].ToString()))
                    {
                        htmlimg.Src = "images/star-blue-90px.png";
                    }
                    else
                    {                       
                           htmlimg.Src = i == 0 ? "images/star.png" : "images/star-90px.png";                        
                    }
                }
                if (Convert.ToInt32(dt.Rows[i]["Item"]) <= 0)
                {
                    if (i == 0)
                    {
                        htmlimg.Attributes.Add("class", "infinite bounceIn");
                    }
                    else
                    {
                        htmlimg.Attributes.Add("class", "image-fade");
                    }
                    string spanid = "Span" + dt.Rows[i]["id"].ToString();
					
                    for (int j = 0; j < 4; j++)
                    {
                        HtmlContainerControl spantextid = (HtmlContainerControl)this.Master.FindControl("ContentPlaceHolder1").FindControl(spanid + "" + (j + 1).ToString());
                        if (spantextid != null)
                        {
                            spantextid.Visible = true;
                        }
                    }
                }
                else
                {
                    if (i == 0)
                    {
                        htmlimg.Attributes.Add("class", "infinite bounceIn popovers");
                    }
                    else
                    {
                        htmlimg.Attributes.Remove("class");
                        htmlimg.Attributes.Add("class", "popovers");
                    }
                    RecordArr = filldata(dt.Rows[i]["Item"].ToString());
                    RecordArr2 = fillcountdata(dt.Rows[i]["Item"].ToString());
                    int sum = Convert.ToInt32(RecordArr2[2])+Convert.ToInt32(RecordArr2[1]) + Convert.ToInt32(RecordArr2[0]);

                    //-------------SHow Details in Popup
                    htmlimg.Attributes.Add("data-content", "<div style='height:50px'><div style='height:25px'><strong  > <i class='icon-credit-card'></i>  UserName.</strong> : " + RecordArr[1].ToString() + "   <br/></div><div style='height:25px'><strong style='height:20px'> <i class='icon-user' ></i>  Name</strong> : " + RecordArr[0].ToString() + "<br/></div></div>");
                    htmlimg.Attributes.Add("data-original-title", "<strong><img src='" + htmlimg.Src + "' width='20px'>   ID : " + RecordArr[4].ToString() + "</strong>");
                    htmlimg.Attributes.Add("data-html", "true");
                    htmlimg.Attributes.Add("data-placement", "top");
                    htmlimg.Attributes.Add("data-trigger", "hover");


                    anchortag.HRef = "ViewStarterPool.aspx?id=" + dt.Rows[i]["Item"].ToString() + "&show=" + hdCIM.Value.ToString() + "";
                    string spanid = "Span" + dt.Rows[i]["id"].ToString();
                    string labelid = "Label" + dt.Rows[i]["id"].ToString();
                    for (int j = 0; j < 3; j++)
                    {
                        HtmlContainerControl spantextid = (HtmlContainerControl)this.Master.FindControl("ContentPlaceHolder1").FindControl(spanid + "" + (j + 1).ToString());
                        Label Labeltextid = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(labelid + "" + (j + 1).ToString());
                        if (Labeltextid != null)
                        {
                            /* if (Convert.ToInt32(RecordArr2[j]) > 31)
                            {
                                Labeltextid.Text = "31";
                            }
                            else
                            { */
                                Labeltextid.Text = RecordArr2[j];
                            //}
                        }
                    }
                }
            }

        }
    }
    protected void bindHeader(int PoolType)
    {
    SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@regno", SqlDbType.BigInt);
        if (Session["regnoAG"]!= null)
        {
            param[0].Value = Convert.ToInt64(Session["regnoAG"]);
        }
        else
        {
            param[0].Value = 0;
        }
        param[1] = new SqlParameter("@pooltype", SqlDbType.BigInt);
        param[1].Value = PoolType;

        SqlDataReader sdr = objDUT.GetDataReaderSP(param, "usp_getStarCycle");
        while (sdr.Read())
        {
            hdCIM.Value = sdr["Stars"].ToString();
            lbl_boardname.Text = sdr["PoolName"].ToString();
            lbl_entrydate.Text = string.Format("{0:dd/MM/yyyy}", sdr["EntryDate"]);
            lbl_maturedate.Text =string.Format("{0:dd/MM/yyyy}", sdr["MatureDate"]);    
        }
        sdr.Dispose();
    }
    public string[] filldata(string regno)
    {
        /*
         * 0 = Full Name
         * 1 = Car no
         * 2 = Sp. Full Name
         * 3 = Sp. Card No
         */
        string[] RecordArr = new string[5];
        DataSet ds = objDUT.GetDataSet(@"
        Select isnull(title,'') +' '+ isnull(fname,'') + ' '+isnull(lname,'') as 'Name' , mm.LoginID as 'Cardno', loginid=case when mcm.entrycount>1 then mm.LoginID+'-'+ cast(mcm.entrycount-1 as varchar) else mm.LoginID end  from Member_master mm join member_Cycle_master mcm on mcm.regno = mm.regno where mcm.starid=" + regno + @"
      Select isnull(title,'') +' '+ isnull(fname,'') + ' '+isnull(lname,'') as 'Name' , Loginid as 'Cardno'  from Member_master where regno = (Select introregno from member_Cycle_master mcm join  member_master mm on mcm.regno = mm.regno where  mcm.starid=" + regno + @")
        ");

        RecordArr[0] = ds.Tables[0].Rows[0]["Name"].ToString();
        RecordArr[1] = ds.Tables[0].Rows[0]["Cardno"].ToString();
        RecordArr[2] = ds.Tables[1].Rows[0]["Name"].ToString();
        RecordArr[3] = ds.Tables[1].Rows[0]["Cardno"].ToString();
        RecordArr[4] = ds.Tables[0].Rows[0]["Loginid"].ToString();
        return RecordArr;
    }

    public string[] fillcountdata(string regno)
    {
        /*
         * 0 = left
         * 1 = Right
         */
        string[] RecordArr = new string[3];
        String starID_1 = "0";
        String starID_2 = "0";
        String starID_3 = "0";
        String CIM = "0";
        if (Request.QueryString.Count > 1)
        {
            CIM = Request.QueryString[1];
        }
        else
        {
            CIM = "1";
        }
        try
        {
            DataSet ds2 = objDUT.GetDataSet(@"
       --- 1 member Starid
        Select starid from member_Pool_Personal where introregno=" + regno + @" and ParentPosM=1 and CIM="+ CIM + @"
       --- 2 member Starid
        Select starid from member_Pool_Personal where   introregno=" + regno + @" and ParentPosM=2 and CIM=" + CIM + @"
        --- 3 member Starid
        Select starid from member_Pool_Personal where   introregno=" + regno + @" and ParentPosM=3 and CIM=" + CIM + @"
        --- 1 member Count
        Select  isnull(sum(isnull(tlCount, 0)), 0) as 'column1' from Member_Level_Star_Personal where levels<=1 and starid=( Select starid from member_Pool_Personal where introregno=" + regno + @" and ParentPosM=1 and cim=" + CIM + @") and cim=" + CIM + @"
        --- 2 member Count
        Select isnull(sum(isnull(tlCount, 0)), 0) as 'column2' from Member_Level_Star_Personal where levels<=1 and starid=( Select starid from member_Pool_Personal where introregno=" + regno + @" and ParentPosM=2 and cim=" + CIM + @") and cim=" + CIM + @"
        --- 3 member Count
        Select isnull(sum(isnull(tlCount, 0)), 0) as 'column3' from Member_Level_Star_Personal where levels<=1 and starid=( Select starid from member_Pool_Personal where introregno=" + regno + @" and ParentPosM=3 and cim=" + CIM + @") and cim=" + CIM + @"
      
        ");
            if (objDUT.IsExist("Select count(1) from member_Pool_Personal where introregno=" + regno + " and ParentPosM=1 and cim=" + CIM + @""))
            {
                starID_1 = ds2.Tables[0].Rows[0]["starid"].ToString();
                RecordArr[0] = (Convert.ToInt64(ds2.Tables[3].Rows[0]["column1"]) + 1).ToString();
            }
            else
            {
                RecordArr[0] = "0";
            }
            if (objDUT.IsExist("Select count(1) from member_Pool_Personal where introregno=" + regno + " and ParentPosM=2  and cim=" + CIM + @""))
            {
                starID_2 = ds2.Tables[1].Rows[0]["starid"].ToString();
                RecordArr[1] = (Convert.ToInt64(ds2.Tables[4].Rows[0]["column2"]) + 1).ToString();
            }
            else
            {
                RecordArr[1] = "0";
            }
            if (objDUT.IsExist("Select count(1) from member_Pool_Personal where introregno=" + regno + " and ParentPosM=3  and cim=" + CIM + @""))
            {
                starID_3 = ds2.Tables[1].Rows[0]["starid"].ToString();
                RecordArr[2] = (Convert.ToInt64(ds2.Tables[5].Rows[0]["column3"]) + 1).ToString();
            }
            else
            {
                RecordArr[2] = "0";
            }
        }
        catch
        {
            RecordArr[0] = "0";
            RecordArr[1] = "0";
            RecordArr[2] = "0";
        }

        return RecordArr;
    }
}