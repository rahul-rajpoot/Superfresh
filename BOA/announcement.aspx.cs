using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
public partial class BOA_announcement : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            //topRow();
            bind_events();
            btUpdate.Visible = false;
        }
        
    }
    protected void topRow()
    {

        

        //------------- Board Counting
        //_____ Live Board

        //  lblTotalLiveBoardM.Text = "XX";
        //_____ Mature Board

        lblTotalAmount.Text = string.Format("{0:f}", objDUT.GetScalar("select isnull(sum(TotalAmount),0) from product_order where status=1 "));
        lblTotalAmount.Text = lblTotalAmount._ConvertCurrency();
      

        lblAmountDistributed.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(Sum(Credit),0) from Member_Account where trStatus=1")));
        


    }
    public void bind_events()
    {
        string str = "select format(newsdate,'dd-MMM-yyyy') as  newsdate,*,status=(case when activeFlag=1 then 'Active' else 'Deactive' end),'DisplayView' = case Display when '0' then 'Announcment' when '1' then 'News' when '2' then 'Both' end  from eventnews   order by Newsid desc";
        DataTable dt = objDUT.GetDataTable(str);
        if (dt.Rows.Count > 0)
        {
            repeter1.DataSource = dt;
            repeter1.DataBind();
            repeter1.Visible = true;


        }
        else
        {
            lblmessage.Text = "No Records Found !!";
            errorT.Visible = true;
            lblmessage.Focus();

        }
    }

    protected void lnkEdit_Click(object sender, EventArgs e)
    {
        RepeaterItem item = (sender as LinkButton).Parent as RepeaterItem;
        int id = Convert.ToInt32((item.FindControl("Id") as HiddenField).Value);
        DataTable dt = objDUT.GetDataTable("Select *from eventnews where Newsid=" + id + "");
        if (dt.Rows.Count > 0)
        {
            

            txtArea1.Text = dt.Rows[0]["News"].ToString();

            showon.SelectedValue = dt.Rows[0]["Display"].ToString();

            Conid.Value = dt.Rows[0]["Newsid"].ToString();
        }
        btUpdate.Visible = true;
        btSubmit.Visible = false;
    }

    protected void btSubmit_ServerClick(object sender, EventArgs e)
    {
       
        if (txtArea1.Text == "")
        {
            errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button> Enter Message";
            errorT.Attributes.Add("class", "alert alert-danger");
            errorT.Visible = true;
            errorT.Focus();
            return;
        }
        

        int show = Convert.ToInt32(showon.SelectedValue);
        
        objDUT.ExecuteSql("insert into eventnews (News,NewsDate,Display,activeflag) values('" + txtArea1.Text + "',getdate(),'" + show + "',1)");
        lblmessage.Text = "Record Inserted Successfully";
        errorT.Visible = false;
        errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>" + lblmessage.Text;
        errorT.Attributes.Add("class", "alert alert-success");
        errorT.Visible = true;
        bind_events();
        showon.SelectedValue = "0";
        txtArea1.Text = "";
        

    }
    protected void btUpdate_ServerClick(object sender, EventArgs e)
    {

        
        
        int show = Convert.ToInt32(showon.SelectedValue);
     

        objDUT.ExecuteSql("update eventnews set  News='" + txtArea1.Text + "',Display='" + show + "' where Newsid=" + Conid.Value + "");

        lblmessage.Text = "Record Update Successfully";
        errorT.Visible = false;
        errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>" + lblmessage.Text;
        errorT.Attributes.Add("class", "alert alert-success");
        errorT.Visible = true;
        bind_events();
        
        txtArea1.Text = "";
        
        showon.SelectedValue = "0";
        btUpdate.Visible = false;
        btSubmit.Visible = true;
    }

    protected void Status(object sender, EventArgs e)
    {
        RepeaterItem item = (sender as LinkButton).Parent as RepeaterItem;
        int id = Convert.ToInt32((item.FindControl("id") as HiddenField).Value);
        string status = objDUT.GetScalar("Select activeFlag from eventnews where Newsid='" + id + "' ").ToString();
        if (status == "False")
        {
            objDUT.ExecuteSql("Update eventnews set activeFlag=1 where Newsid='" + id + "' ").ToString();
        }
        else
        {
            objDUT.ExecuteSql("Update eventnews set activeFlag=0 where Newsid='" + id + "' ").ToString();
        }
        lblmessage.Text = "Status Update Successfully";
        errorT.Visible = false;
        errorT.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>" + lblmessage.Text;
        errorT.Attributes.Add("class", "alert alert-success");
        errorT.Visible = true;
        bind_events();
    }
}