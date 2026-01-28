using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_DirectTree : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    long lngRegNo, lngRegNoIntro, lngIntroRegNo;
    
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"];
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("login.aspx");
        }
        
        if (!IsPostBack)
        {
            Session["MaxReg1"] = null;
            if (Session["MaxReg1"] == null)
            {
                lngRegNoIntro = Convert.ToInt64(Session["MaxReg"].ToString());
            }
            else
            {
                lngRegNoIntro = Convert.ToInt64(Session["MaxReg1"].ToString());
            }

            getData(lngRegNoIntro.ToString());

            //Response.Write(strsql1);
        }

    }
    private void getData(string reg)
    {
        lngRegNo = Convert.ToInt64(reg);
        string strsql1 = "select regno, (isnull(title,'')+' '+fname+' '+isnull(lname,'')) as name, loginid, case when confpayno>0 then '../img/1.png' else '../img/0.png' end as imgUrl  from member_master where  parentregnom=" + lngRegNo + " order by regno";
        DataSet ds = new DataSet();
        ds = objDUT.GetDataSet(strsql1);
        rep1.DataSource = ds;
        rep1.DataBind();

        
        DataTable dt = new DataTable();
        dt = objDUT.GetDataTable("select regno, (isnull(title,'')+' '+fname+' '+isnull(lname,'')) as name, loginid, case when confpayno>0 then '../img/1.png' else '../img/0.png' end as imgUrl  from member_master where regno=" + lngRegNo + " order by regno");
        DataList1.DataSource = dt;
        DataList1.DataBind();

    }
    protected void rep1_ItemCommand(object source, DataListCommandEventArgs e)
    {
        string r = e.CommandArgument.ToString();
        Session["MaxReg1"] = r;
        getData(r);
    }
}