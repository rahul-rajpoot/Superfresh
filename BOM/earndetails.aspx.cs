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
using Currency;

public partial class earndetails : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    string re = "";
    protected void Page_Load(object sender, EventArgs e)
    {
		this.Page.Title = ConfigurationManager.AppSettings["titleBar"];

		if (Session["Mloginid"] == null)
			{
                Response.Redirect("login.aspx");
            }	
       
        if (!Page.IsPostBack)
        {
            //DataTable d = objdut.GetDataTable("select Payid from payout");
            //ddlPay.DataTextField = "Payid";
            //ddlPay.DataValueField = "Payid";
            //ddlPay.DataSource = d;
            //ddlPay.DataBind();
            //ddlPay.Items.Insert(0, new ListItem("Current Payout", Convert.ToString(d.Rows.Count + 1)));
            //ddlPay.SelectedIndex = 0;
            fill();
        }

    }


    public void fill()
    {
		DataTable d = objdut.GetDataTable("select * from Level_Slab order by LSID");
		int z=0;
        for (int a = 1; a<= 10; a++)
        {
            string M = "lbllevelmem1" + a.ToString();
            string R = "lblRate1" + a.ToString();
            string I = "lblAmount1" + a.ToString();

            Label M1 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(M);
            Label R1 = (Label)this.Master.FindControl("ContentPlaceHolder1").FindControl(R);
            HyperLink I1 = (HyperLink)this.Master.FindControl("ContentPlaceHolder1").FindControl(I);

            M1.Text = "0";
            R1.Text =String.Format("{0}", d.Rows[z]["Silver"]);
            I1.Text = "0.00";
			z=z+1;
        }

        string query = "Select * from member_Level L, Level_Slab S where L.regno='" + Session["MaxReg"].ToString() + "' and L.Levels=S.Levels order by L.Levels";
        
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
            R1.Text = String.Format("{0}", dr["Silver"]);
            I1.Text = string.Format("{0:f}", Convert.ToDouble(dr["rlIncome"].ToString()));
            I1.NavigateUrl= "levelDetails.aspx?level="+ dr["Levels"] +"";
        }       
        if (objdut.GetScalar("select sum(tlIncome) from MEMBER_Level where regno='" + Session["MaxReg"].ToString() + "'") != DBNull.Value)
        {
            lbltotal10.Text = string.Format("{0:f}", Convert.ToDouble(objdut.GetScalar("select isnull(sum(rlIncome),0) from MEMBER_Level where regno='" + Session["MaxReg"].ToString() + "'").ToString()));
            lbltotal10.Text = lbltotal10._ConvertCurrency();
        }
    }


    protected void ddlPay_SelectedIndexChanged(object sender, EventArgs e)
    {
        fill();
    }
}