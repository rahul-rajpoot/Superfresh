using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_Manageusers : System.Web.UI.Page
{

    DataUtility objDUT = new DataUtility();
    int result = 0;
    Utility objUT = new Utility();
    int brid = 0;
    string brCode = string.Empty, pageName = string.Empty, url = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindRole(1);
            bindUserList();
            btn_updatere.Visible = false;
        }
    }
    private void BindRole(int userG)
    {
        Select1.DataTextField = "RoleName";
        Select1.DataValueField = "RoleID";
        Select1.DataSource = objDUT.GetDataReader("Select RoleName,RoleID  from tblRole where IsActive=1 and IsDeleted = 0 and RoleId<>1");
        Select1.DataBind();
        ListItem li = new ListItem("--Select Role --", "0");
        Select1.Items.Insert(0, li);
        Select1.SelectedValue = "0";
    }
    private void bindRO(int ro)
    {
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@ID", SqlDbType.Int);
        if (ro == 0)
        {
            param[0].Value = 0;
        }
        else
        {
            param[0].Value = ro;
        }
        param[1] = new SqlParameter("@master", SqlDbType.VarChar, 50);
        param[1].Value = "branch";
        Bankname.DataTextField = "brCode";
        Bankname.DataValueField = "brid";
        Bankname.DataSource = objDUT.GetMaster(param);
        Bankname.DataBind();
        Bankname.Items.Insert(0, new ListItem("--RO--", "0"));
    }




    protected void Bankname_SelectedIndexChanged(object sender, EventArgs e)
    {



        if (Bankname.SelectedIndex > 0)
        {

            BindRole(int.Parse(Bankname.SelectedValue));
            if (Bankname.SelectedValue == "10101")
            {
                bindRO(Convert.ToInt32(Bankname.SelectedValue));
                //  dropRO.Visible = true;
            }
            else
            {
                //  dropRO.Visible = true;
            }

        }

    }


    private void bindUserList()
    {

        DataTable dt = objDUT.GetDataTable("Select E.Name,isnull(U.UserId,0) as UserId, U.UserName, U.Password,R.RoleName from tblEmployee E Left Outer Join tblUser U on E.Eid=U.Eid Left outer Join tblRole R on R.roleId=U.roleID where U.username<>'superadmin' and  U.isactive=1 and U.isDeleted=0");
        rptCity.DataSource = dt;
        rptCity.DataBind();


    }





    protected void rptCity_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            HiddenField hfRmid = e.Item.FindControl("HiddenField1") as HiddenField;
            LinkButton Deact = e.Item.FindControl("DE1") as LinkButton;
            LinkButton Act = e.Item.FindControl("A1") as LinkButton;
            bool ad = Convert.ToBoolean(objDUT.GetScalar("select isactive from tbluser where userid=" + hfRmid.Value + ""));
            if (!ad)
            {
                Deact.Visible = false;
            }
            else
            {
                Act.Visible = false;
            }
        }
        brid = Convert.ToInt32(e.CommandArgument);
        if (e.CommandName == "Edit")
        {

            first_div.Visible = true;
            //Second_div.Visible = true;


            //FIELDSET1.Visible = true;
            //btCreate.Enabled = false;
            btn_updatere.Visible = true;
            //lblStatus.Text = "Update";
            btn_update.Visible = false;


            SqlParameter[] paramRO = new SqlParameter[13];

            paramRO[0] = new SqlParameter("@EmployeeID", SqlDbType.VarChar, 10);
            paramRO[0].Value = "";

            paramRO[1] = new SqlParameter("@Name", SqlDbType.VarChar, 100);
            paramRO[1].Value = "";

            paramRO[2] = new SqlParameter("UID", SqlDbType.Int);
            paramRO[2].Value = brid;

            paramRO[3] = new SqlParameter("@AssociatedToID", SqlDbType.Int);
            paramRO[3].Value = 0;

            paramRO[4] = new SqlParameter("@EID", SqlDbType.Int);
            paramRO[4].Value = 0;

            paramRO[5] = new SqlParameter("@UserName", SqlDbType.VarChar, 50);
            paramRO[5].Value = "";

            paramRO[6] = new SqlParameter("@Password", SqlDbType.VarChar, 50);
            paramRO[6].Value = "";

            paramRO[7] = new SqlParameter("@RoleId", SqlDbType.Int);
            paramRO[7].Value = 0;

            paramRO[8] = new SqlParameter("@CreatedByID", SqlDbType.Int);
            paramRO[8].Value = 0;

            paramRO[9] = new SqlParameter("@isActive", SqlDbType.Bit);
            paramRO[9].Value = 0;

            paramRO[10] = new SqlParameter("@queryType", SqlDbType.VarChar, 50);
            paramRO[10].Value = "GetUserByUserID";

            paramRO[11] = new SqlParameter("@brID", SqlDbType.Int);
            paramRO[11].Value = 0;

            paramRO[12] = new SqlParameter("@intResult", SqlDbType.Int);
            paramRO[12].Direction = ParameterDirection.Output;

            DataTable dt = objDUT.GetDataTableSP(paramRO, "uspUser");

            if (dt.Rows.Count > 0)
            {

                Bankname.SelectedValue = "1";// dt.Rows[0]["AssociatedToID"].ToString();
                Bankname.Enabled = false;
                BindRole(int.Parse(dt.Rows[0]["AssociatedToID"].ToString()));
                Select1.SelectedValue = dt.Rows[0]["RoleID"].ToString();
                Select1.Enabled = false;
                if (dt.Rows[0]["AssociatedToID"].ToString() == "101")
                {
                    bindRO(0);
                    //dropRO.SelectedValue = dt.Rows[0]["brID"].ToString();
                }

                Text1.Text = dt.Rows[0]["Name"].ToString();
                txtaccountno.Attributes.Add("value", dt.Rows[0]["Password"].ToString());
                txtbranchname.Text = dt.Rows[0]["UserName"].ToString();
                send_all_chk.Checked = Convert.ToBoolean(dt.Rows[0]["isActive"].ToString());

                HfUid.Value = dt.Rows[0]["UserId"].ToString();
                HfEID.Value = dt.Rows[0]["EId"].ToString();
                // ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "VieContainer();", true);
            }
        }
        if (e.CommandName == "Deactivate")
        {

            int i = objDUT.ExecuteSql("update tbluser set isactive=0 where userid=" + brid + "");
            if (i == 1)

                bindUserList();
            Utility.ViewAlertMessage(this.Master.Page, "Record Deactivate Successfully");
        }
        if (e.CommandName == "Activate")
        {
            int i = objDUT.ExecuteSql("update tbluser set isactive=1 where userid=" + brid + "");
            if (i == 1)

                bindUserList();
            Utility.ViewAlertMessage(this.Master.Page, "Record Activate Successfully");
        }
        if (e.CommandName == "Delete")
        {
            int i = objDUT.ExecuteSql("update tbluser set isDeleted=1 where userid=" + brid + "");
            if (i == 1)

                bindUserList();
            Utility.ViewAlertMessage(this.Master.Page, "Record Delete Successfully");
        }






    }
    protected void btn_update_Click(object sender, EventArgs e)
    {

        SqlParameter[] paramRO = new SqlParameter[13];

        paramRO[0] = new SqlParameter("@EmployeeID", SqlDbType.VarChar, 10);
        paramRO[0].Value = "";

        paramRO[1] = new SqlParameter("@Name", SqlDbType.VarChar, 100);
        paramRO[1].Value = Text1.Text.Trim();

        paramRO[2] = new SqlParameter("@UID", SqlDbType.Int);
        paramRO[2].Value = 0;

        paramRO[3] = new SqlParameter("@AssociatedToID", SqlDbType.Int);
        paramRO[3].Value = 0;

        paramRO[4] = new SqlParameter("@EID", SqlDbType.Int);
        paramRO[4].Value = 0;

        paramRO[5] = new SqlParameter("@UserName", SqlDbType.VarChar, 50);
        paramRO[5].Value = txtbranchname.Text.Trim();

        paramRO[6] = new SqlParameter("@Password", SqlDbType.VarChar, 50);
        paramRO[6].Value = txtaccountno.Text.Trim();

        paramRO[7] = new SqlParameter("@RoleId", SqlDbType.Int);
        paramRO[7].Value = Convert.ToInt32(Select1.SelectedValue);

        paramRO[8] = new SqlParameter("@CreatedByID", SqlDbType.Int);
        paramRO[8].Value = Convert.ToInt32(((User)Session["User"]).UserID);

        paramRO[9] = new SqlParameter("@isActive", SqlDbType.Bit);
        paramRO[9].Value = Convert.ToBoolean(send_all_chk.Checked);

        paramRO[10] = new SqlParameter("@queryType", SqlDbType.VarChar, 50);
        paramRO[10].Value = "SaveUserWithEmployee";

        paramRO[11] = new SqlParameter("@brID", SqlDbType.Int);

        paramRO[11].Value = 0;
        paramRO[12] = new SqlParameter("@intResult", SqlDbType.Int);
        paramRO[12].Direction = ParameterDirection.Output;

        result = objDUT.ExecuteSqlSP(paramRO, "uspUser");
        if (result == 0)
        {
            //bindROList();
            bindUserList();
            Utility.ViewAlertMessage(this.Master.Page, "User creared successfuly");
            lblmessage.Text = "User creared successfuly";

        }
        else if (result == 2)
        {

            Utility.ViewAlertMessage(this.Master.Page, "User Name already exists");
            lblmessage.Text = "User Name already exists";
        }
        else
        {

            lblmessage.Text = "Some Error!! Error code (" + result.ToString() + ")";
            string message = "Some Error!! Error code (" + result.ToString() + ")";
            Utility.ViewAlertMessage(this.Master.Page, message);
        }




    }
    //protected void btn1_Click(object sender, EventArgs e)
    //{

    //    btn1.Enabled = false;
    //    //btUpdate.Visible = false;
    //    lblStatus.Text = "Add New";
    //    btn_update.Visible = true;


    //}
    protected void btn_updatere_Click(object sender, EventArgs e)
    {

        SqlParameter[] paramRO = new SqlParameter[13];

        paramRO[0] = new SqlParameter("@EmployeeID", SqlDbType.VarChar, 10);
        paramRO[0].Value = "";

        paramRO[1] = new SqlParameter("@Name", SqlDbType.VarChar, 100);
        paramRO[1].Value = Text1.Text.Trim();

        paramRO[2] = new SqlParameter("UID", SqlDbType.Int);
        paramRO[2].Value = Convert.ToInt32(HfUid.Value);

        paramRO[3] = new SqlParameter("@AssociatedToID", SqlDbType.Int);
        paramRO[3].Value = 0;

        paramRO[4] = new SqlParameter("@EID", SqlDbType.Int);
        paramRO[4].Value = Convert.ToInt32(HfEID.Value);

        paramRO[5] = new SqlParameter("@UserName", SqlDbType.VarChar, 50);
        paramRO[5].Value = txtbranchname.Text.Trim();

        paramRO[6] = new SqlParameter("@Password", SqlDbType.VarChar, 50);
        paramRO[6].Value = txtaccountno.Text.Trim();

        paramRO[7] = new SqlParameter("@RoleId", SqlDbType.Int);
        paramRO[7].Value = Convert.ToInt32(Select1.SelectedValue);

        paramRO[8] = new SqlParameter("@CreatedByID", SqlDbType.Int);
        paramRO[8].Value = Convert.ToInt32(((User)Session["User"]).UserID);

        paramRO[9] = new SqlParameter("@isActive", SqlDbType.Bit);
        paramRO[9].Value = Convert.ToBoolean(send_all_chk.Checked);

        paramRO[10] = new SqlParameter("@queryType", SqlDbType.VarChar, 50);
        paramRO[10].Value = "UpdateUserWithEmployee";

        paramRO[11] = new SqlParameter("@brID", SqlDbType.Int);
        //if (dropRO.SelectedIndex > 0)
        //{
        //    paramRO[11].Value = Convert.ToInt32(dropRO.SelectedValue);
        //}
        //   else
        // {
        paramRO[11].Value = 0;
        //}
        paramRO[12] = new SqlParameter("@intResult", SqlDbType.Int);
        paramRO[12].Direction = ParameterDirection.Output;

        result = objDUT.ExecuteSqlSP(paramRO, "uspUser");
        if (result == 0)
        {
            //bindROList();
            bindUserList();
            lblmessage.Text = "User details updated successfuly";
            Utility.ViewAlertMessage(this.Master.Page, "User details updated successfuly");

        }
        else if (result == 2)
        {
            lblmessage.Text = "User Name already exists";
            Utility.ViewAlertMessage(this.Master.Page, "User Name already exists");
        }
        else
        {
            lblmessage.Text = "Some Error!!";
            Utility.ViewAlertMessage(this.Master.Page, "Some Error!!");
        }


    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        btn_updatere.Visible = false;
        btn_update.Visible = false;
        Bankname.Enabled = true;
    }

}