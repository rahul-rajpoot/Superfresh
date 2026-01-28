using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_AddTree : System.Web.UI.Page
{
    Utility ul = new Utility();
    DataUtility objDUT = new DataUtility();
    SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.AppSettings["ConnectionString"].ToString());
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            SecureUrl url = new SecureUrl(Request.Url.PathAndQuery);

            string sid = url["sid"];
            string spside = url["spside"];
            string pid = url["pid"];
            string pside = url["pside"];
            string g = url["g"];
            


            // this will check the parent have a vacent side or not If not the it will return 1
            SqlParameter[] objMemInsert = new SqlParameter[4];

            objMemInsert[0] = new SqlParameter("@icode", SqlDbType.BigInt, 8);
            objMemInsert[0].Value = sid;

            objMemInsert[1] = new SqlParameter("@pcode", SqlDbType.BigInt, 8);
            objMemInsert[1].Value = pid;


            objMemInsert[2] = new SqlParameter("@pside", SqlDbType.Char, 1);
            objMemInsert[2].Value = Convert.ToChar(pside);

            objMemInsert[3] = new SqlParameter("@intResult", SqlDbType.Int);
            objMemInsert[3].Direction = ParameterDirection.Output;

            int inTreeResult = objDUT.ExecuteSqlSP(objMemInsert, "uspValidateParent");

            //*********************************
            con.Open();
            SqlCommand cmd = new SqlCommand("usp_FindIntroSide", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@i", sid);
            cmd.Parameters.AddWithValue("@p", pid);

            cmd.Parameters.Add("@pside", SqlDbType.Char, 5);
            cmd.Parameters["@pside"].Direction = ParameterDirection.Output;
            cmd.ExecuteNonQuery();
            Session["S_side"] = cmd.Parameters["@pside"].Value.ToString().Trim();
            con.Close();		
			
			if(Session["S_side"].ToString()=="N")
				Session["S_side"] = pside;
        //_______________ 
            lblSPSide.Text = Session["S_side"].ToString();
            if (Session["S_side"].ToString() == "L")
                lblSPSide.Text = "LEFT";
            if (Session["S_side"].ToString() == "R")
                lblSPSide.Text = "RIGHT";

            

            DataTable s = objDUT.GetDataTable("Select LoginID, (fname+' '+lname) as name from member_master where regno='"+ sid +"'");
            if (s.Rows.Count > 0)
            {
                lblSP.Text = s.Rows[0]["LoginID"].ToString();
                lblSPName.Text = s.Rows[0]["name"].ToString();
            }
            DataTable p = objDUT.GetDataTable("Select LoginID, (fname+' '+lname) as name from member_master where regno='" + pid + "'");
            if (p.Rows.Count > 0)
            {
                lblParent.Text = p.Rows[0]["LoginID"].ToString();
                lblParentName.Text = p.Rows[0]["name"].ToString();
            }
            if(pside=="L")
                lblParentSide.Text = "Left";
            if (pside == "R")
                lblParentSide.Text = "Right";

            DataTable dtC = objDUT.GetDataTable("Select LoginID, regNo from member_master where introregno='" + Session["MaxReg"] + "' and parentregnoB=0 and isnull(confBy,0)>0 and ConfPayno>0 and Active=1  and regno=groupid");
            ddlChild.DataTextField = "LoginID";
            ddlChild.DataValueField = "regNo";
            ddlChild.DataSource = dtC;
            ddlChild.DataBind();

            ddlChild.Items.Insert(0, new ListItem("-- Select --", "0"));

        }
    }

    protected void btS_Click(object sender, EventArgs e)
    {
        if(ddlChild.SelectedIndex==0)
        {
            rrr.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error: Select child details.</strong>";
            rrr.Attributes.Add("class", "alert alert-danger");
            rrr.Visible = true;
            return;
        }
        try
        {

            SecureUrl url = new SecureUrl(Request.Url.PathAndQuery);

            string sid = url["sid"];
            string spside = url["spside"];
            string pid = url["pid"];
            string pside = url["pside"];
            string g = url["g"];


            SqlParameter[] objMemInsert = new SqlParameter[5];

            objMemInsert[0] = new SqlParameter("@mRegNo", SqlDbType.BigInt, 8);
            objMemInsert[0].Value = Convert.ToInt64(ddlChild.SelectedValue);

            objMemInsert[1] = new SqlParameter("@pCode", SqlDbType.BigInt, 8);
            objMemInsert[1].Value = Convert.ToInt64(pid);


            objMemInsert[2] = new SqlParameter("@iSide", SqlDbType.Char, 1);
            objMemInsert[2].Value = Convert.ToChar(Session["S_side"].ToString());

            objMemInsert[3] = new SqlParameter("@pSide", SqlDbType.Char,1);
            objMemInsert[3].Value = Convert.ToChar(pside);

            objMemInsert[4] = new SqlParameter("@intResult", SqlDbType.Int);
            objMemInsert[4].Direction = ParameterDirection.Output;

            int intResult = objDUT.ExecuteSqlSP(objMemInsert, "usp_makeBinary");
            if (intResult == 0)
            {
                rrr.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Success:</strong>Tree placed";
                rrr.Attributes.Add("class", "alert alert-success");
                rrr.Visible = true;
                btS.Enabled = false;
            }
            if (intResult == 1)
            {
                rrr.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error:</strong>This position not vacant";
                rrr.Attributes.Add("class", "alert alert-danger");
                rrr.Visible = true;
            }
            if (intResult == 2)
            {
                rrr.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error:</strong>This position not vacant";
                rrr.Attributes.Add("class", "alert alert-danger");
                rrr.Visible = true;
            }

            if (intResult == 3)
            {
                rrr.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error:</strong>Some issue in tree placement"+intResult.ToString();
                rrr.Attributes.Add("class", "alert alert-danger");
                rrr.Visible = true;
            }
            if (intResult == 4)
            {
                rrr.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error:</strong>Some issue in tree placement" + intResult.ToString();
                rrr.Attributes.Add("class", "alert alert-danger");
                rrr.Visible = true;
            }


        }
        catch (Exception ex)
        {
            rrr.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <strong>Error:</strong>"+ex.Message+"-"+ Session["S_side"].ToString();
            rrr.Attributes.Add("class", "alert alert-danger");
            rrr.Visible = true;
            return;
        }
    }

    protected void btN_Click(object sender, EventArgs e)
    {

    }
}