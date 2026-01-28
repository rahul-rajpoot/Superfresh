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

public partial class TLC_Admin_MsgSelector : System.Web.UI.Page
{
    string EmailID;
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    MemberMaster objMemberMaster = new MemberMaster();
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"];

        if (!Page.IsPostBack)
        {
            Label1.Visible = false;
            Label2.Visible = false;
            DropDownList1.Visible = false;
            tr1.Visible = false;
            //Label3.Text = ConfigurationManager.AppSettings["MemberHeading"].ToString();
        }
    }
    private void checkWing()
    {
        string side = objDUT.GetScalar("Select count(IntroRegNo) from member_Master where RegNo='" + Session["MaxReg"].ToString() + "'").ToString();
        if (side != "0")
        {
            DropDownList1.Items.Clear();
            for (int a = 1; a <= int.Parse(side); a++)
            {
                DropDownList1.Items.Add("Side " + a);
            }
            DropDownList1.Items.Insert(0, "Select");
            DropDownList1.Visible = true;
            Label1.Visible = true;
            Label2.Visible = true;
        }
        else
        {

            DropDownList1.Visible = false;
            Label1.Visible = false;
            Label2.Visible = false;
        }
    }


    protected void RadioButton3_CheckedChanged(object sender, EventArgs e)
    {
        long longRegNo = objUT.GetRegistrationNo(txtUserName.Text.Trim());
       
        if (longRegNo > 1)
        {
           
            string side = objDUT.GetScalar("Select count(*) from member_Master where parentregnoB='" + longRegNo + "'").ToString();

            if (side != "0")
            {
                DropDownList1.Items.Clear();
                string strSQL = "Select regno from member_Master where parentregnoB=" + longRegNo;
                DataTable dt = objDUT.GetDataTable(strSQL);

                for (int a = 1; a <= int.Parse(side); a++)
                {
                    ListItem li = new ListItem(a.ToString(), dt.Rows[a - 1][0].ToString());
                    DropDownList1.Items.Add(li);
                }
                DropDownList1.Items.Insert(0, "Select");


                DropDownList1.Visible = true;
               
                Label1.Text = "Select Side";
                Label1.Visible = true;
                Label2.Visible = true;
            }
            else
            {

                DropDownList1.Visible = false;
                Label1.Visible = false;
                Label2.Visible = false;
                lblMsg.Text = "No side exist";
            }
        }
        else
        {
            lblMsg.Text = "Distributor Does Not Exist";
        }
    }
    protected void RadioButton2_CheckedChanged(object sender, EventArgs e)
    {
        txtUserName.Text = "";
        Response.Redirect("ComposeMsg.aspx?to=1&f=admin");
    }





    protected void RadioButton4_CheckedChanged(object sender, EventArgs e)
    {
       
    }

    protected void Button4_Click(object sender, EventArgs e)
    {






    }
    protected void Button3_Click1(object sender, EventArgs e)
    {
        Response.Redirect("SentMail.aspx");

    }
    protected void Button2_Click1(object sender, EventArgs e)
    {
        Response.Redirect("inbox.aspx");
    }
    protected void RadioButton1_CheckedChanged(object sender, EventArgs e)
    {
        tr1.Visible = true;
    }
    protected void RadioButton4_CheckedChanged1(object sender, EventArgs e)
    {
        tr1.Visible = false;
        lblMsg.Text = "";
   
        Response.Redirect("ComposeMsg.aspx?to=All&f=indicenter&w=");



       
    }
    protected void RadioButton2_CheckedChanged1(object sender, EventArgs e)
    {
        tr1.Visible = true;

    }



    protected bool function()
    {

        if (txtUserName.Text == "")
        {
            lblMsg.Text = "Enter User Name!!";
            return false;
        }

        return true;
    }



    protected void Button4_Click(object sender, ImageClickEventArgs e)
    {try
    
    
  {
      if (RadioButton2.Checked)
      {

          if (function())
          {



              int reg = Convert.ToInt32(objDUT.GetScalar("select count(scode) from seller_master where scode='" + txtUserName.Text + "'"));
              if (reg == 0)
              {
                  lblMsg.Text = "Enter  Correct User Name ";
                  return;
              }

          }
      }
        
           



        if(function())
        {


        lblMsg.Text = "";
        if ((RadioButton2.Checked))
        {
            string strSponsorIdLoginid = txtUserName.Text.Trim();

            //******* if Individual selected then fetch maiid

            //int regno=objDUT.GetScalar("select slid from seller_master 

            // //long longRegNo = objUT.GetRegistrationNo(strSponsorIdLoginid);
            // Session["slid"] = longRegNo.ToString();
            // string strSqlIsSponsorExists = " select count(RandomID) from member_master where regno=" + longRegNo.ToString();

            if (RadioButton2.Checked)
            {
                //EmailID = objDUT.GetScalar("Select scode  From seller_master  where slid=" + strSponsorIdLoginid.ToString()).ToString();

                //int slid = "select slid from seller_master where scode ='" + strSponsorIdLoginid + "'";

                int emailid = Convert.ToInt32(objDUT.GetScalar("select slid from seller_master where scode='" + strSponsorIdLoginid + "'"));

                Session["EmailID"] = emailid;
                Response.Redirect("ComposeMsg.aspx?to=" + emailid + "&f=seller&w=");
            }
            else
            {
                lblMsg.Text = "Please Fill LoginID";
                return;
            }




        }






















        lblMsg.Text = "";
        if ((RadioButton1.Checked))
        {
            string strSponsorIdLoginid = txtUserName.Text.Trim();

            //******* if Individual selected then fetch maiid

            long longRegNo = objUT.GetRegistrationNo(strSponsorIdLoginid);
            Session["MaxReg"] = longRegNo.ToString();
            string strSqlIsSponsorExists = " select count(RandomID) from member_master where regno=" + longRegNo.ToString();
            if (objDUT.IsExist(strSqlIsSponsorExists))
            {
                if (RadioButton1.Checked)
                {
                    EmailID = objDUT.GetScalar("Select Emailid From member_Master where regNo=" + longRegNo.ToString()).ToString();
                    Session["EmailID"] = EmailID;
                    Response.Redirect("ComposeMsg.aspx?to=" + longRegNo + "&f=indicenter&w=");
                }
                else
                {
                    Response.Redirect("ComposeMsg.aspx?to=" + longRegNo + "&f=wingcenter&w=" + DropDownList1.SelectedValue);
                }
            }
            else
            {
                lblMsg.Text = " Fill Correct User Name";
                return;
            }
        }
        if ((RadioButton4.Checked))
        {

            lblMsg.Text = "";
            Response.Redirect("ComposeMsg.aspx?to=All&f=indicenter&w=");
        }

    }
    }


catch(Exception ex)
{
    Response.Write(ex.Message);
}

    }
}

