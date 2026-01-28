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
public partial class UserControls_productlistVertical : System.Web.UI.UserControl
{
    SqlCommand cmd = new SqlCommand();
    string webRoot = System.Configuration.ConfigurationManager.AppSettings["webRoot"];
    DataUtility objdut = new DataUtility();
    TreeNode tn = new TreeNode();
    string pname = "",pid="";
    string str,proname;
    int i, pcatid;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                long pid = Convert.ToInt64(Request.QueryString[0]);
                ViewState["pid"] = pid.ToString();

                str = "select distinct top 10 pm.pid, pm.pname,rp.rpid, pm.pcode,pm.mrp, pm.dp,pm.pdesc, isnull(pf.imgurl,'N/A') as imgurl from product_master pm left outer join productimage_master pf on pm.pid = pf.pid left outer join relatedproduct rp on rp.rpid=pm.pid where pm.pid>0 and pf.defaultimg=1 and pm.companyapproved = 1 and rp.pid=" + ViewState["pid"].ToString() + " ";

                DataTable dtt = objdut.GetDataTable(str);
                if (dtt.Rows.Count > 0)
                {
                    DataList1.DataSource = dtt;
                    DataList1.DataBind();

                    //DataList2.DataSource = dtt;
                    //DataList2.DataBind();
                }
                else
                {
                    str = "select top 6 pm.pid, pm.pname, pm.pcode,pm.mrp, pm.dp,pm.pdesc, isnull(pf.imgurl,'N/A') as imgurl from product_master pm left outer join productimage_master pf on pm.pid = pf.pid where pm.pid>0 and pf.defaultimg=1 and pm.companyapproved = 1 and pm.pcat=" + pcatid + " order by pm.pid desc";
                    DataTable dtt1 = objdut.GetDataTable(str);
                    if (dtt1.Rows.Count > 0)
                    {

                        DataList1.DataSource = dtt1;
                        DataList1.DataBind();
                    }
                    else
                    { }
                }
            }

            else
            {
                if (this.Page.RouteData.Values.Count > 0)
                {
                    pname =this.Page.RouteData.Values["ProductName"].ToString();
                    pname = pname.Replace("-", " ");
                    long pid = Convert.ToInt32(objdut.GetScalar("select pid from product_master where pname='" + pname + "'"));
                    ViewState["pid"] = pid;

                    str = "select distinct top 10 pm.pid, replace( pm.pname,'.','|')+'@'+cast(pm.pid as varchar) as pname,rp.rpid, pm.pcode,pm.mrp, pm.dp,pm.pdesc, isnull(pf.imgurl,'N/A') as imgurl from product_master pm left outer join productimage_master pf on pm.pid = pf.pid left outer join relatedproduct rp on rp.rpid=pm.pid where pm.pid>0 and pf.defaultimg=1 and pm.companyapproved = 1 and rp.pid=" + ViewState["pid"].ToString() + " ";

                    DataTable dtt = objdut.GetDataTable(str);
                    if (dtt.Rows.Count > 0)
                    {
                        DataList1.DataSource = dtt;
                        DataList1.DataBind();

                        //DataList2.DataSource = dtt;
                        //DataList2.DataBind();
                    }
                    else
                    {
                        str = "select top 6 pm.pid,replace( pm.pname,'.','|')+'@'+cast(pm.pid as varchar) as pname, pm.pcode,pm.mrp, pm.dp,pm.pdesc, isnull(pf.imgurl,'N/A') as imgurl from product_master pm left outer join productimage_master pf on pm.pid = pf.pid where pm.pid>0 and pf.defaultimg=1 and pm.companyapproved = 1 and pm.pcat=" + pcatid + " order by pm.pid desc";
                        DataTable dtt1 = objdut.GetDataTable(str);
                        if (dtt1.Rows.Count > 0)
                        {

                            DataList1.DataSource = dtt1;
                            DataList1.DataBind();
                        }
                        else
                        { }
                    }
                }
                else
                {

                }
            }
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
        //Response.Redirect("cart.aspx?id=" + ViewState["hfpid"].ToString() + "");
        Response.Redirect("http://kavirrretails.com/Product/" + ViewState["hfpid"].ToString() + "");
    }
}