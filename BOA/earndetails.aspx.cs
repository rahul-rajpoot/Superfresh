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
using AdminCurrency;

public partial class earndetails : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    string re = "";
    protected void Page_Load(object sender, EventArgs e)
    {
		this.Page.Title = ConfigurationManager.AppSettings["titleBar"];

        
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("GetDistID.aspx?ID=LD");
        }
        if (!Page.IsPostBack)
        {
            fill();
        }

    }

    public void fill()
    {
        DataTable d = objdut.GetDataTable("select * from Level_Slab order by LSID");
        int z = 0;
        for (int a = 1; a <= 10; a++)
        {
            string M = "lbllevelmem1" + a.ToString();
            string R = "lblRate1" + a.ToString();
            string I = "lblAmount1" + a.ToString();

            Label M1 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(M);
            Label R1 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(R);
            HyperLink I1 = (HyperLink)this.Master.FindControl("ContentPlaceHolder1").FindControl(I);

            M1.Text = "0";
            R1.Text = String.Format("{0}", d.Rows[z]["Silver"]);
            I1.Text = "0.00";
            z = z + 1;
        }

        string query = "Select * from member_Level where regno='" + Session["MaxReg"].ToString() + "' order by Levels";

        DataTable dt = objdut.GetDataTable(query);
        foreach (DataRow dr in dt.Rows)
        {
            string M = "lbllevelmem1" + dr["Levels"].ToString();
            string R = "lblRate1" + dr["Levels"].ToString();
            string I = "lblAmount1" + dr["Levels"].ToString();
            Label M1 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(M);
            Label R1 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(R);
            HyperLink I1 = (HyperLink)this.Master.FindControl("ContentPlaceHolder1").FindControl(I);
            M1.Text = string.Format("{0:f}", Convert.ToDouble(dr["tlBusiness"].ToString()));
            R1.Text = string.Format("{0}", Convert.ToDouble(objdut.GetScalar("select Silver from Level_Slab where Levels='" + dr["Levels"].ToString() + "'").ToString()));
            I1.Text = string.Format("{0:f}", Convert.ToDouble(dr["rlIncome"].ToString()));
           I1.NavigateUrl = "levelDetails.aspx?level=" + dr["Levels"] + "";
        }
        if (objdut.GetScalar("select sum(tlIncome) from MEMBER_Level where regno='" + Session["MaxReg"].ToString() + "'") != DBNull.Value)
        {
            lbltotal10.Text = string.Format("{0:f}", Convert.ToDouble(objdut.GetScalar("select isnull(sum(rlIncome),0) from MEMBER_Level where regno='" + Session["MaxReg"].ToString() + "'").ToString()));
            lbltotal10.Text = lbltotal10._ConvertCurrency();
        }
    }


}