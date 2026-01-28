using BusinessObjects.Entity;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_ModulePermissions : System.Web.UI.Page
{
    #region Global Veriable
    //CommonManger objCommonManager = new CommonManger();
    DataUtility objDUT = new DataUtility();
    DataTable dsUserListRightData = new DataTable();
    List<Right> ListRight = new List<Right>();
    DataSet dsPageData = new DataSet();
    string url;
    #endregion

    #region Page_Load
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    #endregion

    #region addeventInRepeater
    public void addeventInRepeater()
    {
        string rpt1 = rptModule.ClientID;
        string chkpage = "chkpage";
        int rptModuleItemIndex = 0;
        foreach (RepeaterItem ri in rptModule.Controls)
        {
            if (ri.ItemType == ListItemType.Item || ri.ItemType == ListItemType.AlternatingItem)
            {
                CheckBox chkmod = (CheckBox)ri.FindControl("chkmodule");
                Repeater rptForm1 = (Repeater)ri.FindControl("rptForm");
                int count = rptForm1.Items.Count;
                chkmod.Attributes.Add("onclick", "checkModule('" + rpt1 + "', " + count + ",'" + rptForm1.ClientID + "','" + chkmod.ClientID + "','" + chkpage + "');");
                int rptFormItemIndex = 0;
                foreach (RepeaterItem ri1 in rptForm1.Controls)
                {
                    if (ri1.ItemType == ListItemType.Item || ri1.ItemType == ListItemType.AlternatingItem)
                    {
                        string rpt2 = rptForm1.ClientID;
                        CheckBox chkp = (CheckBox)ri1.FindControl("chkpage");
                        chkp.Attributes.Add("onclick", "checkPage('" + rpt1 + "'," + rptModuleItemIndex + "," + rptFormItemIndex + ",'" + rptForm1.ClientID + "','" + chkmod.ClientID + "','" + chkpage + "');");
                        rptFormItemIndex++;
                    }
                }
            }
            rptModuleItemIndex++;
        }
    }
    #endregion

    #region BindModuleDatalist
    private void BindModuleDatalist(int userGroup)
    {
        //rptModule.DataSource = objCommonManager.GetTableWithParameter("[uspModulePermission]", "@userid", ddlUserName.SelectedValue.ToString(), "@QueryType", "GetAllModule");

        SqlParameter[] param = new SqlParameter[4];
        param[0] = new SqlParameter("@userid", SqlDbType.BigInt);
        param[0].Value = Convert.ToInt64(ddlUserName.SelectedValue);
        param[1] = new SqlParameter("@roleid", SqlDbType.BigInt);
        param[1].Value = Convert.ToInt64(ddlrole.SelectedValue);
        param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[2].Value = "GetAllModule";
        param[3] = new SqlParameter("@associatedToID", SqlDbType.Int);
        param[3].Value = userGroup;

        rptModule.DataSource = objDUT.GetDataTableSP(param, "uspModulePermission");
        rptModule.DataBind();
        addeventInRepeater();
    }
    #endregion

    #region ddlUserName_SelectedIndexChanged
    protected void ddlUserName_SelectedIndexChanged(object sender, EventArgs e)
    {
        chkGroupPermission.Checked = false;
        int assocaiedto = Convert.ToInt32(objDUT.GetScalar("select associatedtoid from tblrole where roleid=" + ddlrole.SelectedValue + "").ToString());
        BindModuleDatalist(assocaiedto);
    }
    #endregion

    #region "rptModule_ItemDataBound"
    protected void rptModule_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            DataTable dt = new DataTable();
            string moduleId = ((Label)e.Item.FindControl("lblModuleId")).Text;
            //Label1.Text = Label1.Text + ",";
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@userid", SqlDbType.BigInt);
            param[0].Value = Convert.ToInt64(ddlUserName.SelectedValue);
            param[1] = new SqlParameter("@roleid", SqlDbType.BigInt);
            param[1].Value = Convert.ToInt64(ddlrole.SelectedValue);
            param[2] = new SqlParameter("@moduleid", SqlDbType.VarChar, 50);
            param[2].Value = moduleId;
            param[3] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
            param[3].Value = "GetAllPage";
            dt = objDUT.GetDataTableSP(param, "uspModulePermission");

            Repeater rptForm1 = (Repeater)e.Item.FindControl("rptForm");
            rptForm1.DataSource = dt;
            rptForm1.DataBind();
            dt.Dispose();
        }
    }
    #endregion

    #region imgSubmit_Click
    protected void imgSubmit_Click(object sender, EventArgs e)
    {
        if ((ddlUserName.SelectedIndex == 0) && (chkGroupPermission.Checked == false))
        {
            Utility.showAlertMessage(Page, "Please Select User Name First.");
        }
        else if (((ddlUserName.SelectedIndex == 0) && (chkGroupPermission.Checked == true)) || ((ddlUserName.SelectedIndex != 0) && (chkGroupPermission.Checked == false)))
        {
            int count = 0;
            foreach (RepeaterItem ri in rptModule.Items)
            {
                if (ri.ItemType == ListItemType.Item || ri.ItemType == ListItemType.AlternatingItem)
                {
                    CheckBox chkmodule = (CheckBox)ri.FindControl("chkmodule");
                    if (chkmodule != null && chkmodule.Checked)
                    {
                        count++;
                        break;
                    }
                }
            }
            if (count <= 0)
            {
                Utility.showAlertMessage(Page, "Please Select At Least One Module To Assign Permission.");
            }
            else
            {
                MenuManager objRightManager = new MenuManager();
                foreach (RepeaterItem ri in rptModule.Items)
                {
                    Right objright = new Right();
                    if (ri.ItemType == ListItemType.Item || ri.ItemType == ListItemType.AlternatingItem)
                    {
                        CheckBox chkmodule = (CheckBox)ri.FindControl("chkmodule");
                        Label lblmoduleid = (Label)ri.FindControl("lblmoduleid");
                        Repeater rptForm = (Repeater)ri.FindControl("rptForm");
                        objright.ModuleId = Int16.Parse(lblmoduleid.Text.Trim());
                        objright.UserId = Int16.Parse(ddlUserName.SelectedValue.Trim());
                        objright.IsActive = chkmodule.Checked;
                        ListRight.Add(objright);
                        foreach (RepeaterItem ri1 in rptForm.Items)
                        {
                            objright = new Right();
                            if (ri1.ItemType == ListItemType.Item || ri1.ItemType == ListItemType.AlternatingItem)
                            {
                                CheckBox chkpage = (CheckBox)ri1.FindControl("chkpage");
                                Label lblpageid = (Label)ri1.FindControl("lblpageid");
                                objright.ModuleId = Int16.Parse(lblpageid.Text.Trim());
                                objright.UserId = Int16.Parse(ddlUserName.SelectedValue.Trim());
                                objright.IsActive = chkpage.Checked;
                                ListRight.Add(objright);
                            }
                        }
                    }
                }
                int returnedStudentID = objRightManager.SaveRightInformation(ListRight);
                if (returnedStudentID == 1)
                {
                    Utility.showAlertMessage(Page, "Record Save Successfully.");
                    Session.Remove("RootNode");
                    Session.Remove("Page");
                }
                else
                {
                    Utility.showAlertMessage(Page, "Error while saving the record.");
                }
                UncheckAll();
            }
        }
    }
    #endregion

    #region chkGroupPermission_CheckedChanged
    protected void chkGroupPermission_CheckedChanged(object sender, EventArgs e)
    {
        if (chkGroupPermission.Checked == true)
        {
            ddlUserName.SelectedIndex = 0;
            Utility.showAlertMessage(Page, "You are going to give permission to particular module to all user.");
            BindModuleDatalist(int.Parse(dropUserGroup.SelectedValue));
        }
    }
    #endregion

    #region UncheckAll
    private void UncheckAll()
    {
        foreach (RepeaterItem ri in rptModule.Items)
        {
            if (ri.ItemType == ListItemType.Item || ri.ItemType == ListItemType.AlternatingItem)
            {
                CheckBox chkmodule = (CheckBox)ri.FindControl("chkmodule");
                Repeater rptForm = (Repeater)ri.FindControl("rptForm");
                if (chkmodule != null && chkmodule.Checked)
                {
                    chkmodule.Checked = false;
                    foreach (RepeaterItem ri1 in rptForm.Items)
                    {
                        if (ri1.ItemType == ListItemType.Item || ri1.ItemType == ListItemType.AlternatingItem)
                        {
                            CheckBox chkpage = (CheckBox)ri1.FindControl("chkpage");
                            if (chkpage != null && chkpage.Checked)
                            {
                                chkpage.Checked = false;
                            }
                        }
                    }
                }
            }
        }
        if (ddlUserName.SelectedIndex != 0)
        {
            ddlUserName.SelectedIndex = 0;
        }
        if (chkGroupPermission.Checked == true)
        {
            chkGroupPermission.Checked = false;
        }
    }
    #endregion

    #region imgClear_Click
    protected void imgClear_Click(object sender, EventArgs e)
    {
        UncheckAll();
    }
    #endregion

    protected void ddlrole_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlrole.SelectedIndex > 0)
        {
            ddlUserName.DataTextField = "UserName";
            ddlUserName.DataValueField = "UserId";
            string str = "Select Userid, UserName from tblUser where IsActive=1 and IsDeleted = 0 and roleid=" + ddlrole.SelectedValue + "";
            DataTable dtable = objDUT.GetDataTable(str);
            ddlUserName.DataSource = dtable;
            ddlUserName.DataBind();
            ListItem li = new ListItem("--Select--", "0");
            ddlUserName.Items.Insert(0, li);
        }
    }
    protected void bindrole()
    {

        string str = "Select rolename,roleid from tblrole where IsActive=1 and IsDeleted = 0 and roleid not in(1,2)";

        DataTable drole = objDUT.GetDataTable(str);
        ddlrole.DataSource = drole;
        ddlrole.DataTextField = "rolename";
        ddlrole.DataValueField = "roleid";
        ddlrole.DataBind();
        ListItem li = new ListItem("--Select--", "0");
        ddlrole.Items.Insert(0, li);
    }
    protected void dropUserGroup_SelectedIndexChanged(object sender, EventArgs e)
    {
        bindrole();
    }

}