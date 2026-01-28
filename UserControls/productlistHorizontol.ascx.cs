using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.Security;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections.Specialized;
public partial class UserControls_productlistVertical : System.Web.UI.UserControl
{
    SqlCommand cmd = new SqlCommand();
    string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRoot"];
    DataUtility objdut = new DataUtility();
    TreeNode tn = new TreeNode();
    string ProductName;
    string str,proname;
    int i, pcatid;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillcookie();
            //if (Request.QueryString.Count > 0)
            //{
            ProductName = this.Page.RouteData.Values["ProductName"].ToString();
            ProductName = ProductName.Replace("-", " ");
            ViewState["pname"] = ProductName;
            long pid = Convert.ToInt32(objdut.GetScalar("select pid from product_master where pname='" + ProductName + "'"));
            ViewState["pid"] = pid.ToString();
            //}
        }
    }

    string group= null;
    public void fillcookie()
    {
        if (Request.Cookies["productcookie"] != null)
        {
            string strData = Request.Cookies["productcookie"]["productID"];
            char[] separator = new char[] { ',' };

            string[] strSplitArr = strData.Split(separator);

          
            for (int a = 0; a < strSplitArr.Length; a++)
            {
                if ((strSplitArr[a] == "0") || (strSplitArr[a] == null) || (strSplitArr[a] == "") || (strSplitArr[a] == ","))
                {
                  
                }
                else
                {
                     group += strSplitArr[a] + ",";
                   
                }
            }
            Bind_Image(group);
        }
        else
        {
           
        }   
    }

    public void Bind_Image(string pid)
    {

        int length = Convert.ToInt32(pid.Length);
        string p = pid.Substring(0, length - 1);
        str = "select  pm.pid, pm.pname, replace( pm.pname,'.','|')+'@'+cast(pm.pid as varchar) as prodname, pm.pcode,pm.mrp, pm.dp,pm.pdesc, isnull(pf.imgurl,'N/A') as imgurl from product_master pm left outer join productimage_master pf on pm.pid = pf.pid where pf.defaultimg=1 and pm.pid in (" + p + ") ";
        DataTable dtt = objdut.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            DataList1.DataSource = dtt;
            DataList1.DataBind();
        }
        else
        {
 
        }
    }


    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {
        if (e.CommandName == "detail")
        {
            int pid = Convert.ToInt32(e.CommandArgument);
            string pname = objdut.GetScalar("select  replace( pname,'.','|')+'@'+cast(pid as varchar) as pname from product_master where pid=" + pid).ToString();
            Response.Redirect(webRoot + "/Product/" + pname + "");
        }
        else
        {
            HiddenField hfpid = (HiddenField)e.Item.FindControl("hfpid");
            Response.Redirect("~/Product/" + ViewState["pname"]);
        }
    }

    protected void DataList1_ItemDataBound1(object sender, DataListItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Label lblcurrency = e.Item.FindControl("Label1") as Label;
            Label lblcurrency1 = e.Item.FindControl("lbcurrency1") as Label;
            Label lblpname = e.Item.FindControl("lblpname") as Label;
            HiddenField hfpid = e.Item.FindControl("hfpid") as HiddenField;
            ViewState["hfpid"] = hfpid.Value;
            AjaxControlToolkit.Rating rtng = (AjaxControlToolkit.Rating)e.Item.FindControl("ratingControl");
            DataTable dtt = objdut.GetDataTable("select * from product_master where pid = " + hfpid.Value + "");

            if (dtt.Rows.Count > 0)
            {

                lblpname.Text = dtt.Rows[0]["pname"].ToString();
            }
            if (Session["currency"] != null)
            {
                lblcurrency1.Text = Session["currency"].ToString();
                lblcurrency.Text = string.Format("{0:f}", Convert.ToDouble(Convert.ToDouble(lblcurrency.Text) * CurrentBalance.ConvertCurrency(Session["Currency"].ToString())));
              
            }
            else
            {
                lblcurrency1.Text = objdut.GetScalar("select currency from company_setting").ToString();
            }
        }
    }

    protected void imgaddtocart_Click1(object sender, EventArgs e)
    {
        Response.Redirect("~/cart/" + ViewState["pname"]);
    }
}