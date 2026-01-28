using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml;

public partial class BOA_SaveProduct : System.Web.UI.Page
{
    int Result;
    long lngRegNo, lngRegNoIntro, lngIntroRegNo;
    static int ctr = 0;
    SqlCommand cmd = new SqlCommand();
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlDataReader sdr;
    DataTable dt;
    int roleID, payid = 0;
    DataUtility objDUT = new DataUtility();
    Utility ObjUT = new Utility();
    Company cm = null;
    string query = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["ADID"] == null)
        {
            Response.Redirect("login.aspx");
        }
        if (!IsPostBack)
        {
            TextBox4.Text = Session["A_CurrencySymbol"].ToString();
            TextBox2.Text = Session["A_CurrencySymbol"].ToString();
            TextBox3.Text = Session["A_CurrencySymbol"].ToString();
            TextBox6.Text = Session["A_CurrencySymbol"].ToString();
            TextBox18.Text = Session["A_CurrencySymbol"].ToString();

            TextBox14.Text = Session["A_CurrencySymbol"].ToString();
            TextBox7.Text = Session["A_CurrencySymbol"].ToString();
            TextBox9.Text = Session["A_CurrencySymbol"].ToString();
            TextBox13.Text = Session["A_CurrencySymbol"].ToString();
            TextBox17.Text = Session["A_CurrencySymbol"].ToString();

            // tView.Attributes.Add("onclick", "return OnTreeClick(event)");

            string strsql1 = "select categoryid,categoryname from category where active=1 and parentid=0 and onhome=1 order by categoryid asc";
            DataSet ds = new DataSet();
            SqlDataAdapter da = new SqlDataAdapter(strsql1, con);
            da.Fill(ds);
            tView.Nodes.Clear();
            TreeView1.Nodes.Clear();
            BuildTreeup(ds.Tables[0], TreeView1.Nodes);
            BuildTree(ds.Tables[0], tView.Nodes);
        }
    }
    public void BuildTree(DataTable dt, TreeNodeCollection nodes)
    {
        foreach (DataRow dr in dt.Rows)
        {
            TreeNode tn = new TreeNode();
            if (dt != null)
            {

                tn.Text = dr["categoryname"].ToString();
                tn.Value = dr["categoryid"].ToString();
                tn.ToolTip = dr["categoryname"].ToString();
                tn.ShowCheckBox = true;
                tn.SelectAction = TreeNodeSelectAction.Select;
                nodes.Add(tn);
            }
            PopulateSubLevel(tn.Value, tn);
        }
    }
    public void BuildTreeup(DataTable dt, TreeNodeCollection nodes)
    {
        foreach (DataRow dr in dt.Rows)
        {
            TreeNode tn = new TreeNode();
            if (dt != null)
            {

                tn.Text = dr["categoryname"].ToString();
                tn.Value = dr["categoryid"].ToString();
                tn.ToolTip = dr["categoryname"].ToString();
                tn.ShowCheckBox = true;





                tn.SelectAction = TreeNodeSelectAction.Select;
                nodes.Add(tn);
            }
            PopulateSubLevel(tn.Value, tn);
        }
    }
    private void PopulateSubLevel(string parentid, TreeNode parentnode)
    {
        string strsql2 = "select categoryid,categoryname from category where active=1 and parentid in(" + parentid + ") order by categoryid asc ";
        DataSet ds1 = new DataSet();
        SqlDataAdapter da = new SqlDataAdapter(strsql2, con);
        da.Fill(ds1);
        parentnode.ChildNodes.Clear();
        foreach (DataRow dr in ds1.Tables[0].Rows)
        {
            TreeNode tn1 = new TreeNode();

            //----- Member Payout 


            tn1.Text = dr["categoryname"].ToString();
            tn1.Value = dr["categoryid"].ToString();
            tn1.ToolTip = dr["categoryname"].ToString();


            tn1.ShowCheckBox = true;
            parentnode.ChildNodes.Add(tn1);
            tn1.SelectAction = TreeNodeSelectAction.Select;

            PopulateSubSubLevel(tn1.Value.ToString(), tn1);
        }
    }
    private void PopulateSubSubLevel(string parentid, TreeNode parentnode)
    {
        string strsql2 = "select categoryid,categoryname from category where active=1 and parentid in(" + parentid + ") order by categoryid asc ";
        DataSet ds1 = new DataSet();
        SqlDataAdapter da = new SqlDataAdapter(strsql2, con);
        da.Fill(ds1);
        foreach (DataRow dr in ds1.Tables[0].Rows)
        {
            TreeNode tn1 = new TreeNode();

            //----- Member Payout 
            tn1.Text = dr["categoryname"].ToString();
            tn1.Value = dr["categoryid"].ToString();
            tn1.ToolTip = dr["categoryname"].ToString();
            tn1.ShowCheckBox = true;



            parentnode.ChildNodes.Add(tn1);
            tn1.SelectAction = TreeNodeSelectAction.Select;

            PopulateSubSubLevel(tn1.Value.ToString(), tn1);
        }
    }

    protected void tView_SelectedNodeChanged(object sender, EventArgs e)
    {


        bindvalue();

    }

    protected void bindvalue()
    {
        string nodeVal = tView.SelectedNode.Value;
        string st = tView.SelectedValue;
        //if (Session["catid"] == null)
        // {

        Session["catid"] = nodeVal.ToString();
        //  hdffield.Value = nodeVal;
        //ManageProductBox.Visible = true;
        //   }
        //else
        //   {
        //    Session.Remove("catid");
        //     Session["catid"] = nodeVal.ToString();
        //  }

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        displayvalue(0);

        //xmldatas = xmldocc.OuterXml;
    }


    protected int displayvalue(int pids)
    {
        string str = "";


        string xmldatas = "";
        string val = hdfproductimgpid.Value;
        XmlDocument xmldoc = new XmlDocument();
        XmlElement RootNode = xmldoc.CreateElement("Inst");
        xmldoc.AppendChild(RootNode);

        foreach (TreeNode rn in tView.CheckedNodes)
        {



            XmlElement childNode = xmldoc.CreateElement("P_Relation");

            if (val != "")
            {
                childNode.SetAttribute("pid", val);
            }
            else
            {
                childNode.SetAttribute("pid", "0");
            }
            childNode.SetAttribute("catid", rn.Value);
            childNode.SetAttribute("active", "1");


            RootNode.AppendChild(childNode);

        }
        xmldatas = xmldoc.OuterXml;

        if (xmldatas != "<Inst />")
        {
            string spName = "sp_ManageProductRelation_seller";
            SqlParameter[] parram = new SqlParameter[5];

            parram[0] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            parram[0].Direction = ParameterDirection.Output;

            parram[1] = new SqlParameter("@XMLdoc", SqlDbType.Xml);
            parram[1].Value = xmldatas;
            parram[2] = new SqlParameter("@active", SqlDbType.Bit);
            parram[2].Value = 1;
            parram[3] = new SqlParameter("@slid", SqlDbType.Int);
            parram[3].Value = Convert.ToInt32(Session["slid"].ToString());
            parram[4] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
            parram[4].Value = "Insert";
            Result = objDUT.ExecuteSqlSP(parram, spName);

            if (Result == 1)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Record Added Successfully!');", true);


            }
            else if (Result == 2)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Record Already Exist!');", true);

            }
            else if (Result == 0)
            {

                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Record Not Added!');", true);
            }
            else if (Result == 3)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('First Add Product');", true);



            }

        }
        return Result;
    }

}