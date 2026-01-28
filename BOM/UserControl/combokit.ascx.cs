using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.UI.HtmlControls;

public partial class UserControls_combokit : System.Web.UI.UserControl
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            Bindcombo();
        }
    }
    string str;
    private void Bindcombo()
    {
        str = "select coid,name,isnull(mrp,0) as price,isnull(BV,0) as BBV,combo_image,description from combo_master where isactive=1 order by coid desc";
        DataTable dt = objDUT.GetDataTable(str);
        if (dt.Rows.Count > 0)
        {
            DataList1.DataSource = dt;
            DataList1.DataBind();
        }
        else
        {
            DataList1.DataSource = null;
            DataList1.DataBind();
        }
    }
    protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            DataList DataList2 = (DataList)e.Item.FindControl("DataList2");
            HiddenField Hf_coid = (HiddenField)e.Item.FindControl("Hf_coid");
            HtmlAnchor ancbtn = (HtmlAnchor)e.Item.FindControl("ancbtn");
            DataTable dt = objDUT.GetDataTable("select c.catalogname,isnull(cd.MRP,0) as BV_Price,work='Worth' from combo_details cd join catalog c on c.catalogid=cd.catalogid where c.active=1 and cd.isactive=1 and cd.coid='" + Hf_coid.Value + "' order by cd.coid");
            if (dt.Rows.Count > 0)
            {
                DataList2.DataSource = dt;
                DataList2.DataBind();
                ancbtn.HRef = "../ComboSell.aspx?CID=" + Hf_coid.Value + "";
            }
            else
            {
                DataList2.DataSource = null;
                DataList2.DataBind();
            }
        }
    }
    protected void lnkAddtocart_Click(object sender, EventArgs e)
    {

    }
}