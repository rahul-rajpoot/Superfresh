using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class HO_vendorlist : System.Web.UI.Page
{
    int i = 0, iD = 0, stid = 0;
    string couid;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    int count = 0;
    double BVinRs = 0, PUCinP = 0;
    int roleID;
    string query;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            btCreate.Visible = true;
            div1.Visible = false;
            div2.Visible = true;
            fillstate();
            string str = "select (case when isactive = 0 then 'Not Acive' else 'Active' end) as status, v.vcode,v.vname,v.vaddress,s.statename,c.cityname as city,v.vpincode,v.vmobile,v.vphone,v.vpassword,v.vid from vendor_master v,state s,city c where v.vsid = s.sid and v.vctid = c.ctid";
            ViewState["query"] = str.ToString();
            this.ViewState["ps"] = 50;
            this.ViewState["_CurrentPage"] = 1;
            FillGrid(str, ViewState["ps"].ToString(), ViewState["_CurrentPage"].ToString());

        }
    }


    protected void FillGrid(string q, string ps, string pnc)
    {

        DataTable ds = objDUT.GetDataTable(q);

        //-----------------------------------
        // Populate the repeater control with the Items DataSet
        PagedDataSource objPds = new PagedDataSource();
        objPds.DataSource = SortDataTable(ds, true);
        // objPds.DataSource = sor


        // Indicate that the data should be paged
        objPds.AllowPaging = true;


        // Set the number of items you wish to display per page

        objPds.PageSize = Convert.ToInt32(ps);



        dropPcount.Items.Clear();
        for (int b = 1; b <= objPds.PageCount; b++)
        {
            ListItem li = new ListItem(b.ToString(), b.ToString());
            dropPcount.Items.Add(li);
        }
        dropPcount.Items.Insert(0, "Page");
        dropPcount.SelectedIndex = CurrentPage;
        //-------CurrentPage 

        lblCount.Text = CurrentPage.ToString() + " of " + objPds.PageCount.ToString();



        // Set the PagedDataSource's current page
        objPds.CurrentPageIndex = Convert.ToInt32(pnc) - 1;

        //------Enable ------------


        imgFirst.Enabled = !objPds.IsFirstPage;
        imgPre.Enabled = !objPds.IsFirstPage;
        imgLast.Enabled = !objPds.IsLastPage;
        imgNext.Enabled = !objPds.IsLastPage;


        //-----------------------

        if (ds.Rows.Count > 0)
        {
            repvendor.DataSource = objPds;
            repvendor.DataBind();
            tbl1.Visible = true;

        }
        else
        {
            tbl1.Visible = false;
        }


    }

    protected void dropPage_SelectedIndexChanged(object sender, EventArgs e)
    {

        this.ViewState["ps"] = dropPage.SelectedValue;
        CurrentPage = 1;
        FillGrid(this.ViewState["query"].ToString(), this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());

    }
    protected void dropPcount_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (dropPcount.SelectedIndex != 0)
        {
            this.ViewState["ps"] = dropPage.SelectedValue;
            int c = int.Parse(dropPcount.SelectedValue);
            this.ViewState["_CurrentPage"] = c;
            int pagesize = int.Parse(this.ViewState["ps"].ToString());
            i = (c - 1) * pagesize;
            FillGrid(this.ViewState["query"].ToString(), this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());
        }
    }

    protected void imgFirst_Click(object sender, ImageClickEventArgs e)
    {
        this.ViewState["ps"] = dropPage.SelectedValue;
        this.ViewState["_CurrentPage"] = 1;
        CurrentPage = 1;
        int pagesize = int.Parse(this.ViewState["ps"].ToString());
        i = (CurrentPage - 1) * pagesize;
        FillGrid(this.ViewState["query"].ToString(), this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());
    }
    protected void imgLast_Click(object sender, ImageClickEventArgs e)
    {

        this.ViewState["ps"] = dropPage.SelectedValue;
        int c = dropPcount.Items.Count - 1;
        this.ViewState["_CurrentPage"] = c;

        //----------- Reset Serial Number
        CurrentPage = c;
        int pagesize = int.Parse(this.ViewState["ps"].ToString());
        i = (CurrentPage - 1) * pagesize;


        FillGrid(this.ViewState["query"].ToString(), this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());

    }
    protected void imgPre_Click(object sender, ImageClickEventArgs e)
    {
        this.ViewState["ps"] = dropPage.SelectedValue;
        int c = Convert.ToInt32(this.ViewState["_CurrentPage"].ToString()) - 1;
        this.ViewState["_CurrentPage"] = c;

        //----------- Reset Serial Number
        CurrentPage = c;
        int pagesize = int.Parse(this.ViewState["ps"].ToString());
        i = (CurrentPage - 1) * pagesize;

        FillGrid(this.ViewState["query"].ToString(), this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());

    }
    protected void imgNext_Click(object sender, ImageClickEventArgs e)
    {
        try
        {
            this.ViewState["ps"] = dropPage.SelectedValue;
            int c = Convert.ToInt32(this.ViewState["_CurrentPage"].ToString()) + 1;
            this.ViewState["_CurrentPage"] = c;

            //----------- Reset Serial Number
            CurrentPage = c;
            int pagesize = int.Parse(this.ViewState["ps"].ToString());
            i = (CurrentPage - 1) * pagesize;

            FillGrid(this.ViewState["query"].ToString(), this.ViewState["ps"].ToString(), this.ViewState["_CurrentPage"].ToString());
        }
        catch
        { }
    }


    public int CurrentPage
    {
        get
        {

            object o = this.ViewState["_CurrentPage"];
            if (o == null)
                return 0;
            else
                return (int)o;
        }

        set
        {
            this.ViewState["_CurrentPage"] = value;
        }
    }
    private string GridViewSortExpression
    {

        get { return ViewState["SortExpression"] as string ?? string.Empty; }

        set { ViewState["SortExpression"] = value; }

    }


    private string GridViewSortDirection
    {

        get { return ViewState["SortDirection"] as string ?? "ASC"; }

        set { ViewState["SortDirection"] = value; }

    }

    private string GetSortDirection()
    {

        switch (GridViewSortDirection)
        {

            case "ASC":

                GridViewSortDirection = "DESC";

                break;



            case "DESC":

                GridViewSortDirection = "ASC";

                break;

        }



        return GridViewSortDirection;

    }



    protected DataView SortDataTable(DataTable dataTable, bool isPageIndexChanging)
    {

        if (dataTable != null)
        {

            DataView dataView = new DataView(dataTable);

            if (GridViewSortExpression != string.Empty)
            {
                if (isPageIndexChanging)
                {
                    dataView.Sort = string.Format("{0} {1}", GridViewSortExpression, GridViewSortDirection);
                }

                else
                {
                    dataView.Sort = string.Format("{0} {1}", GridViewSortExpression, GetSortDirection());
                }
            }

            return dataView;
        }

        else
        {
            return new DataView();
        }

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        btCreate.Visible = false;
        div1.Visible = true;
        div2.Visible = false;
        btnsubmit.Text = "Submit";
    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        
        if (txtvendorcode.Text == "")
        {
            lblmsg.Text = "Enter the Vendor code";
            return;
        }


        if (txtvendorname.Text == "")
        {
            lblmsg.Text = "Enter the Vendor Name";
            return;
        }


        if (ddlstate.SelectedIndex == 0)
        {
            lblmsg.Text = "Select the state";
            return;
        }

        if (ddlcity.SelectedIndex == 0)
        {
            lblmsg.Text = "Select the city";
            return;
        }

        if (txtpincode.Text == "")
        {
            lblmsg.Text = "Enter the pincode";
            return;
        }

        if (txtmobile.Text == "")
        {
            lblmsg.Text = "Enter the mobile";
            return;
        }




        if (btnsubmit.Text == "Submit")
        {

            SqlParameter[] addvendor = new SqlParameter[14];

            addvendor[0] = new SqlParameter("@vcode", SqlDbType.VarChar, 20);
            addvendor[0].Value = txtvendorcode.Text.ToString();
            ViewState["vcode"] = txtvendorcode.Text.ToString();
            addvendor[1] = new SqlParameter("@vname", SqlDbType.VarChar, 50);
            addvendor[1].Value = txtvendorname.Text.ToString();
            addvendor[2] = new SqlParameter("@vaddress", SqlDbType.VarChar, 50);
            addvendor[2].Value = txtaddress.Text.ToString();
            addvendor[3] = new SqlParameter("@vsid", SqlDbType.Int);
            addvendor[3].Value = Convert.ToInt32(ddlstate.SelectedValue);
            addvendor[4] = new SqlParameter("@vctid", SqlDbType.Int);
            addvendor[4].Value = Convert.ToInt32(ddlcity.SelectedValue);
            addvendor[5] = new SqlParameter("@vpincode", SqlDbType.VarChar, 20);
            addvendor[5].Value = txtpincode.Text.ToString();
            addvendor[6] = new SqlParameter("@vemail", SqlDbType.VarChar, 20);
            addvendor[6].Value = "";
            addvendor[7] = new SqlParameter("@vmobile", SqlDbType.VarChar, 20);
            addvendor[7].Value = txtmobile.Text.ToString();
            addvendor[8] = new SqlParameter("@vphone", SqlDbType.VarChar, 20);
            addvendor[8].Value = txtlandlinenumber.Text.ToString();
            addvendor[9] = new SqlParameter("@vfax", SqlDbType.VarChar, 20);
            addvendor[9].Value = txtfax.Text.ToString();
            addvendor[10] = new SqlParameter("@vdate", SqlDbType.DateTime);
            addvendor[10].Value = Convert.ToDateTime(DateTime.UtcNow);
            addvendor[11] = new SqlParameter("@vactive", SqlDbType.Int);
            addvendor[11].Value = Convert.ToInt32(rbstatuslist.SelectedValue);

            addvendor[12] = new SqlParameter("@intresult", SqlDbType.Int);
            addvendor[12].Direction = ParameterDirection.Output;
            addvendor[13] = new SqlParameter("@query", SqlDbType.VarChar, 20);
            addvendor[13].Value = "insert";

            int intres = objDUT.ExecuteSqlSP(addvendor, "addnewvendor");

            if (intres > 0)
            {
                string pass = objDUT.GetScalar("select vpassword from vendor_master where vcode = '" + ViewState["vcode"] + "'").ToString();
                lblmsg.Text = "Vendor Created Succesfully, and Vendor password  is " + pass;
                lblmsg.ForeColor = System.Drawing.Color.Green;
                FillGrid(ViewState["query"].ToString(), ViewState["ps"].ToString(), ViewState["_CurrentPage"].ToString());
            }

        }


        else
        {
            SqlParameter[] addvendor = new SqlParameter[15];

            addvendor[0] = new SqlParameter("@vcode", SqlDbType.VarChar, 20);
            addvendor[0].Value = txtvendorcode.Text.ToString();
            ViewState["vcode"] = txtvendorcode.Text.ToString();
            addvendor[1] = new SqlParameter("@vname", SqlDbType.VarChar, 50);
            addvendor[1].Value = txtvendorname.Text.ToString();
            addvendor[2] = new SqlParameter("@vaddress", SqlDbType.VarChar, 50);
            addvendor[2].Value = txtaddress.Text.ToString();
            addvendor[3] = new SqlParameter("@vsid", SqlDbType.Int);
            addvendor[3].Value = Convert.ToInt32(ddlstate.SelectedValue);
            addvendor[4] = new SqlParameter("@vctid", SqlDbType.Int);
            addvendor[4].Value = Convert.ToInt32(ddlcity.SelectedValue);
            addvendor[5] = new SqlParameter("@vpincode", SqlDbType.VarChar, 20);
            addvendor[5].Value = txtpincode.Text.ToString();
            addvendor[6] = new SqlParameter("@vemail", SqlDbType.VarChar, 20);
            addvendor[6].Value = "";
            addvendor[7] = new SqlParameter("@vmobile", SqlDbType.VarChar, 20);
            addvendor[7].Value = txtmobile.Text.ToString();
            addvendor[8] = new SqlParameter("@vphone", SqlDbType.VarChar, 20);
            addvendor[8].Value = txtlandlinenumber.Text.ToString();
            addvendor[9] = new SqlParameter("@vfax", SqlDbType.VarChar, 20);
            addvendor[9].Value = txtfax.Text.ToString();
            addvendor[10] = new SqlParameter("@vdate", SqlDbType.DateTime);
            addvendor[10].Value = Convert.ToDateTime(DateTime.UtcNow);
            addvendor[11] = new SqlParameter("@vactive", SqlDbType.Int);
            addvendor[11].Value = Convert.ToInt32(rbstatuslist.SelectedValue);

            addvendor[12] = new SqlParameter("@intresult", SqlDbType.Int);
            addvendor[12].Direction = ParameterDirection.Output;
            addvendor[13] = new SqlParameter("@query", SqlDbType.VarChar, 20);
            addvendor[13].Value = "update";
            addvendor[14] = new SqlParameter("@vid", SqlDbType.Int);
            addvendor[14].Value = Convert.ToInt32(ViewState["vid"]);

            int intres = objDUT.ExecuteSqlSP(addvendor, "addnewvendor");

            if (intres > 0)
            {
                lblmsg.Text = "Record Succesfully Updated";
                lblmsg.ForeColor = System.Drawing.Color.Green;
                FillGrid(ViewState["query"].ToString(), ViewState["ps"].ToString(), ViewState["_CurrentPage"].ToString());
            }
        }







    }
    protected void btncancel_Click(object sender, EventArgs e)
    {
        btCreate.Visible = true;
        div1.Visible = false;
        div2.Visible = true;
        FillGrid(ViewState["query"].ToString(), ViewState["ps"].ToString(), ViewState["_CurrentPage"].ToString());

    }


    protected void fillstate()
    {
        string str = "select sid,statename from state where sactive <>0 order by sid";
        DataTable dtt = objDUT.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            
            ddlstate.DataSource = dtt;
            ddlstate.DataTextField = "statename";
            ddlstate.DataValueField = "sid";
            ddlstate.DataBind();
            ddlstate.Items.Insert(0, new ListItem("--Select--"));
        }
    }
    protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlstate.SelectedIndex == 0)
        {
            ddlcity.Items.Clear();
            ddlcity.Items.Insert(0, new ListItem("--Select--"));
            return;
        }

        bindcity(Convert.ToInt32(ddlstate.SelectedValue));


    }


    protected void bindcity(int ctid)
    {
        string str = "select ctid,cityname from city where active = 1 and sid = " + ctid + " order by ctid";
        DataTable dtt = objDUT.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            ddlcity.Items.Clear();
            ddlcity.DataSource = dtt;
            ddlcity.DataTextField = "cityname";
            ddlcity.DataValueField = "ctid";
            ddlcity.DataBind();
            ddlcity.Items.Insert(0, new ListItem("--Select--"));
            
        }
    }
    protected void repvendor_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int vid = Convert.ToInt32(e.CommandArgument);
        if (e.CommandName == "edit")
        {
            
            ViewState["vid"] = vid.ToString();
            bindseletedvendor(vid);

        }


        else
        {
            int result = objDUT.ExecuteSql("update vendor_master set vactive = 0,vdeleted = 1 where vid = " + vid + "");

            if (result > 0)
            {
                FillGrid(ViewState["query"].ToString(), ViewState["ps"].ToString(), ViewState["_CurrentPage"].ToString());
                
            }
        }
    }


    protected void bindseletedvendor(int vid)
    {
        DataTable dtt = objDUT.GetDataTable("select * from vendor_master where vid = " + vid + "");
        txtvendorcode.Text = dtt.Rows[0]["vcode"].ToString();
        txtvendorname.Text = dtt.Rows[0]["vname"].ToString();
        txtaddress.Text = dtt.Rows[0]["vaddress"].ToString();
        txtfax.Text = dtt.Rows[0]["vfax"].ToString();
        txtlandlinenumber.Text = dtt.Rows[0]["vphone"].ToString();
        txtmobile.Text = dtt.Rows[0]["vmobile"].ToString();
        txtpincode.Text = dtt.Rows[0]["vpincode"].ToString();
        ddlstate.SelectedValue = dtt.Rows[0]["vsid"].ToString();
        bindcity(Convert.ToInt32(ddlstate.SelectedValue));
        ddlcity.SelectedValue = dtt.Rows[0]["vctid"].ToString();
        div2.Visible = false;
        div1.Visible = true;
        btCreate.Visible = false;
        btnsubmit.Text = "Update";
        rbstatuslist.SelectedValue = dtt.Rows[0]["vactive"].ToString();

    }
}