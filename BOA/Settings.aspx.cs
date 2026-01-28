using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class BOA_Settings : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            bindtable();
        }

    }


    public void bindtable()
    {
        string query = "select * from settings where editable=1 and active=1";
        DataTable dt = objDUT.GetDataTable(query);
        repeter.DataSource = dt;
        repeter.DataBind();
    }
    protected void repeter_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "EDIT")
        {
            TextBox txtlimit = e.Item.FindControl("txtlimit") as TextBox;
            LinkButton save = e.Item.FindControl("lnkbtn_save") as LinkButton;
            LinkButton edit = e.Item.FindControl("lnkbtn_edit") as LinkButton;
            LinkButton cancel = e.Item.FindControl("lnkbtn_Cancel") as LinkButton;
            cancel.Visible = true;
            edit.Visible = false;
            txtlimit.Enabled = true;
            save.Visible = true;
        }
        if (e.CommandName == "SAVE")
        {
            //try
            //{
                TextBox txtlimit = e.Item.FindControl("txtlimit") as TextBox;
                string txt = txtlimit.Text;
                if (txt == "")
                {
                    return;
                }
                if (Convert.ToDecimal(txt) > -1)
                {
                    Response.Write(txt);
                    string sid = e.CommandArgument.ToString();
                    string query = "update settings set limits=" + txt + " where sid=" + sid + "";
                    int result = objDUT.ExecuteSql(query);
                }
            //}
            //catch(Exception ex)
            //{
            //    Response.Write(ex.Message);
            //}
            
            bindtable();
        }
        if (e.CommandName == "CANCEL")
        {
            bindtable();
        }
    }
}