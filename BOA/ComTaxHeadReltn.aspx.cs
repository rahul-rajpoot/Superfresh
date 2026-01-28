using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Reflection;
using System.Collections;
using AjaxControlToolkit;
using System.Collections;
using System.Collections.Specialized;
using System.Web.Services;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Text;

public partial class BOA_ManageState : System.Web.UI.Page
{

    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        
        {
            bindTAXHEAD();
        }


} 

    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlcountryServices(string knownCategoryValues, string category)
    {
        DataUtility objDut = new DataUtility();
        DataTable countrydt = new DataTable();
        string strcountry = "select * from Commodity_master order by commodityname ";
        countrydt = objDut.GetDataTable(strcountry);
        List<CascadingDropDownNameValue> country = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in countrydt.Rows)
        {
            string CountryID = dr["Comoid"].ToString();
            string CountryName = dr["commodityname"].ToString();
            country.Add(new CascadingDropDownNameValue(CountryName, CountryID));
        }
        return country.ToArray();
    }

    protected void bindTAXHEAD()
    {
        DataTable dt_taxhead = objDUT.GetDataTable("select PTCID,Class,case isactive when '0' then 'De-Active' else 'Active' end as status from ProductTaxClass where IsActive=1 order by Class");
        if (dt_taxhead.Rows.Count > 0)
        {
            rptproductcosize.DataSource = dt_taxhead;
            rptproductcosize.DataBind();
        }
        else
        {

            rptproductcosize.DataSource = null;
            rptproductcosize.DataBind();
        }
    }
    string Message = "";
    private void Setsuccess(string errortext)
    {
  
        errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Congratulation : </strong>" + Message;
        errorT.Attributes.Add("class", "alert alert-success");
        errorT.Visible = true;
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        int iexec = 0;
        foreach (RepeaterItem item in rptproductcosize.Items)
        {
            CheckBox CheckBox1 = (CheckBox)item.FindControl("CheckBox1");
            if (CheckBox1.Checked == true)
            {
                HiddenField hf_ptcid = (HiddenField)item.FindControl("hf_ptcid");
                SqlParameter[] param = new SqlParameter[4];
                param[0] = new SqlParameter("@commodity_id", SqlDbType.BigInt, 8);
                param[0].Value = Convert.ToInt64(ddlcountry.SelectedValue);
                param[1] = new SqlParameter("@taxhead_id", SqlDbType.BigInt, 8);
                param[1].Value = Convert.ToInt64(hf_ptcid.Value);
                param[2] = new SqlParameter("@query", SqlDbType.VarChar, 50);
                param[2].Value = "save";
                param[3] = new SqlParameter("@intResult", SqlDbType.VarChar, 50);
                param[3].Direction = ParameterDirection.Output;
                int iresult = objDUT.ExecuteSqlSP(param, "sp_commodity_taxhead");
                if (iresult > 0)
                {
                    iexec++;
                }
            }
        }
        if (iexec > 0)
        {
            Message = "Commodity Assign  Successfully...";
            Setsuccess(Message);
                       
        }
        else
        {

        }
        
    }

}