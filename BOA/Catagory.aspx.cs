using AjaxControlToolkit;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_Category : System.Web.UI.Page
{
    string strtable;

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
        if (Session["User"] == null)
        {
            Response.Redirect("~/BOA/Login.aspx?id=" + Request.Url.ToString());
        }

        if (!IsPostBack)
        {
            // tView.Attributes.Add("onclick", "return OnTreeClick(event)");

            string strsql1 = "select categoryid,categoryname from category where active=1 and parentid=0 order by categoryid asc";
            DataSet ds = new DataSet();
            SqlDataAdapter da = new SqlDataAdapter(strsql1, con);
            da.Fill(ds);
            tView.Nodes.Clear();

           BuildTree(ds.Tables[0], tView.Nodes);
        }
    }


    protected void fff_Click(object sender, EventArgs e)
    {

        Upload_Click();

    }

    public void Upload_Click()
    {
        string Image1 = "";

        string[] validfiletypes = { "pdf", "jpg", "png", "jpeg", "PNG", "JPG" };
        string str = FileUpload3.FileName;
        string strpath = System.IO.Path.GetExtension(str);
        bool isvalidfile = false;
        for (int i = 0; i < validfiletypes.Length; i++)
        {
            if (strpath == "." + validfiletypes[i])
            {
                isvalidfile = true;
                break;
            }
            //else
            //{
            //    isvalidfile = false;
            //    Response.Write("<script> alert('Please Enter Your Image in Correct Formate')</script>");
            //}
        }
        if (isvalidfile == false)
        {
            Response.Write("<script> alert('Please Enter Your Image in Correct Formate')</script>");
        }
        //if (strpath != ".jpg" || strpath != ".JPG" && strpath != ".jpeg" || strpath != ".JPEG" && strpath != ".gif" || strpath != ".GIF" && strpath != ".png" || strpath != ".PNG")
        //{
        //    Response.Write("error");
        //   // lblmsg.Text = " Please choose only jpeg , jpg and png  image types! ";
        //  //  lblmsg.ForeColor = System.Drawing.Color.Red;

        //}

        FileUpload3.PostedFile.SaveAs(Server.MapPath("~/categoryimage/" + hdffield.Value + strpath));
        Image1 = "../categoryimage/" + hdffield.Value + strpath;
        int intResult = objDUT.ExecuteSql("Update categoryimage_master Set imgurl='" + Image1 + "' ,imgname = '" + str + "' where cid='" + hdffield.Value + "'");


        //if (FileUpload3.PostedFile != null && FileUpload3.PostedFile.FileName != "")
        //{
        //    int size = FileUpload3.PostedFile.ContentLength;
        //    if (size <= 5242880)
        //    {
        //        string[] validfiletypes = { "pdf", "jpg", "png", "jpeg", "PNG", "JPG" };
        //        string ext = System.IO.Path.GetExtension(FileUpload3.PostedFile.FileName);
        //        bool isvalidfile = false;
        //        for (int i = 0; i < validfiletypes.Length; i++)
        //        {
        //            if (ext == "." + validfiletypes[i])
        //            {
        //                isvalidfile = true;
        //                break;
        //            }

        //        }
        //        if (isvalidfile == false)
        //        {
        //            //lblMessage.Text = "Invalid File uploaded by you!!";
        //            return;

        //        }
        //    }


        //}
        //else
        //{
        //    //lblMessage.Text = "Invalid File uploaded by you!!";
        //    return;
        //}
        //if (FileUpload3.HasFile)
        //{

        //    if (FileUpload3.PostedFile != null && FileUpload3.PostedFile.FileName != "")
        //    {
        //        string fileName = Path.GetFileName(FileUpload3.PostedFile.FileName);
        //        string ext = System.IO.Path.GetExtension(FileUpload3.PostedFile.FileName);
        //        string str = Path.GetExtension(FileUpload3.PostedFile.FileName);
        //        string folder1 =Server.MapPath("~/categoryimage/");
        //        string filename1 = hdffield.Value + "" + ext + "";
        //        string NotesUrl1 = "categoryimage/" + filename1 + "";
        //        int intResult = objDUT.ExecuteSql("Update categoryimage_master Set imgurl='" + NotesUrl1 + "' where cid='" + hdffield.Value + "'");
        //        if (intResult > 0)
        //        {
        //            FileUpload3.PostedFile.SaveAs(Path.Combine(folder1, filename1).ToString());

        //            //lblMessage.Text = "Uploaded Profile Image Successfully. Close the popup. ";
        //        }


        //    }

        //}
    }
    [WebMethod]
    [System.Web.Script.Services.ScriptMethod]
    public static CascadingDropDownNameValue[] ddlcountryServices(string knownCategoryValues, string category)
    {
        DataUtility objDut = new DataUtility();
        DataTable countrydt = new DataTable();
        string strcountry = "select * from catalog Where active=1";
        countrydt = objDut.GetDataTable(strcountry);
        List<CascadingDropDownNameValue> country = new List<CascadingDropDownNameValue>();
        foreach (DataRow dr in countrydt.Rows)
        {
            string CountryID = dr["catalogid"].ToString();
            string CountryName = dr["catalogname"].ToString();
            country.Add(new CascadingDropDownNameValue(CountryName, CountryID));
        }
        return country.ToArray();
    }


    public void BuildTree(DataTable dt, TreeNodeCollection nodes)
    {
        foreach (DataRow dr in dt.Rows)
        {

            TreeNode tn = new TreeNode();
            if (dt != null)
            {
                GetDetails(dr["categoryid"].ToString());
                tn.Text = "<div width=lenght onmouseout='hideddrivetip()'  onmouseover='" + strtable + "';><a href='#' onClick='javascript: NodeClick(" + dr["categoryid"].ToString() + ")'>" + dr["categoryname"].ToString() + "</a></div>";

                tn.Value = dr["categoryid"].ToString();

                tn.ToolTip = dr["categoryname"].ToString();


                // Attributes["class"] = "tooltip1";
                // span.Visible = true;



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
            tn1.Value = dr["categoryid"].ToString();
            GetDetails(tn1.Value);
            tn1.Text = "<div width=lenght onmouseout='hideddrivetip()'  onmouseover='" + strtable + "';><a href='#'  onClick='javascript: NodeClick(" + dr["categoryid"].ToString() + ")'>" + dr["categoryname"].ToString() + "</a></div>";


            tn1.ToolTip = dr["categoryname"].ToString();


            //tn1.ShowCheckBox = true;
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
            tn1.Value = dr["categoryid"].ToString();
            GetDetails(tn1.Value);
            tn1.Text = "<div width=lenght onmouseout='hideddrivetip()'  onmouseover='" + strtable + "';><a href='#'  onClick='javascript: NodeClick(" + dr["categoryid"].ToString() + ")'>" + dr["categoryname"].ToString() + "</a></div>";

            tn1.ToolTip = dr["categoryname"].ToString();

            //tn1.ShowCheckBox = true;



            parentnode.ChildNodes.Add(tn1);
            tn1.SelectAction = TreeNodeSelectAction.Select;

            PopulateSubSubLevel(tn1.Value.ToString(), tn1);
        }
    }

    protected void tView_SelectedNodeChanged(object sender, EventArgs e)
    {


        // bindvalue();

    }

    protected void bindvalue()
    {
        string nodeVal = tView.SelectedNode.Value;
        string st = tView.SelectedValue;


        Session["catid"] = nodeVal.ToString();
        hdffield.Value = nodeVal;
        DataTable dt = objDUT.GetDataTable("select categoryid,categoryname,catstatus=(case when active=1 then 'Active' else 'De-Active' end),status1=(case when onhome=1 then 'Show'else 'NotShow' End),showinmenue=(case when inNavigation=1 then 'Show In Menu'else 'Not Show In Menu' End),caturl from category where categoryid=" + nodeVal + "   ORDER BY CATEGORYID asc");

        if (dt.Rows.Count > 0)
        {


        }
    }


    protected void GetDetails(string catid)
    {
        DataTable dt = objDUT.GetDataTable("select categoryid,categoryname,catstatus=(case when active=1 then 'Active' else 'De-Active' end),status1=(case when onhome=1 then 'Show'else 'NotShow' End),showinmenue=(case when inNavigation=1 then 'Show In Menu'else 'Not Show In Menu' End),rewardcat=(case when rewardcat=1 then 'Yes'else 'No' End),paircategory=(case when paircategory=1 then 'Yes'else 'No' End),caturl,cart_margin,hcharge,shipcharge,ME,subdiscount,discount from category where categoryid=" + catid + " ");

        if (dt.Rows.Count > 0)
        {




            strtable = "ddrivetip(\"<div style= font: normal 12px/150% Arial, Helvetica, sans-serif;  ><table cellpadding=0 cellspacing=0  >";
            strtable += "<thead><tr  ><th  colspan=3  style=border-bottom-color:#0099CC; border-bottom:1px solid #0099CC; ;text-align:center >Selected Category Details</th> </tr></thead>";
            strtable += "<tr style=Padding-left:10px  ><td style= font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>Category Name</font></td><td>    &nbsp;:    &nbsp;</td><td>" + dt.Rows[0]["categoryname"].ToString() + "</td></tr>";
            strtable += "<tr   ><td style= padding: 3px 10px; color: #00496B; border-left: 1px solid #E1EEF4;font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>Status</font></td><td>&nbsp;:&nbsp;</td><td>" + dt.Rows[0]["catstatus"].ToString() + "</td></tr>";

//            strtable += "<tr style= padding: 3px 10px;  ><td style=  color: #00496B; border-left: 1px solid #E1EEF4;font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>On Home</font></td><td>&nbsp;:&nbsp;</td><td>" + dt.Rows[0]["status1"].ToString() + "</td></tr>";
///
   //         strtable += "<tr style= padding: 3px 10px;  ><td style=  color: #00496B; border-left: 1px solid #E1EEF4;font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>Show In Menu</font></td><td style=text-align:center;>:</td><td>" + dt.Rows[0]["showinmenue"].ToString() + "</td></tr>";
     //       strtable += "<tr style= padding: 3px 10px;  ><td style=  color: #00496B; border-left: 1px solid #E1EEF4;font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>URL</font></td><td style=text-align:center;>:</td><td>" + dt.Rows[0]["caturl"].ToString() + "</td></tr>";

       //     strtable += "<tr style= padding: 3px 10px;  ><td style=  color: #00496B; border-left: 1px solid #E1EEF4;font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>Life Style</font></td><td style=text-align:center;>:</td><td>" + dt.Rows[0]["rewardcat"].ToString() + "</td></tr>";

         //   strtable += "<tr style= padding: 3px 10px;  ><td style=  color: #00496B; border-left: 1px solid #E1EEF4;font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>5th Pair</font></td><td style=text-align:center;>:</td><td>" + dt.Rows[0]["paircategory"].ToString() + "</td></tr>";
          /*  strtable += "<tr style=Padding-left:10px  ><td style= font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>TC Margin</font></td><td>    &nbsp;:    &nbsp;</td><td>" + string.Format("{0:f}", dt.Rows[0]["cart_margin"]).ToString() + "</td></tr>";
            strtable += "<tr style=Padding-left:10px  ><td style= font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>TC Handling Charge</font></td><td>    &nbsp;:    &nbsp;</td><td>" + string.Format("{0:f}", dt.Rows[0]["hcharge"]).ToString() + "</td></tr>";
            strtable += "<tr style=Padding-left:10px  ><td style= font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>Courier Charge</font></td><td>    &nbsp;:    &nbsp;</td><td>" + string.Format("{0:f}", dt.Rows[0]["shipcharge"]).ToString() + "</td></tr>";
            strtable += "<tr style=Padding-left:10px  ><td style= font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>M.E(marketing Expense)</font></td><td>    &nbsp;:    &nbsp;</td><td>" + string.Format("{0:f}", dt.Rows[0]["ME"]).ToString() + "</td></tr>";
            strtable += "<tr style=Padding-left:10px  ><td style= font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>Subscription Discount</font></td><td>    &nbsp;:    &nbsp;</td><td>" + string.Format("{0:f}", dt.Rows[0]["subdiscount"]).ToString() + "</td></tr>";
            strtable += "<tr style=Padding-left:10px  ><td style= font-size: 12px;font-weight: normal;   >&nbsp;<font color=black>Discount</font></td><td>    &nbsp;:    &nbsp;</td><td>" + string.Format("{0:f}", dt.Rows[0]["discount"]).ToString() + "</td></tr>";
            */
            strtable += "<tfoot> <tr> <td colspan= 4  style= border-top: 1px solid #006699;background: #E1EEF4; padding: 0; font-size: 12px > </tr> </tfoot>";

            strtable += "</table></div>\")";

        }


    }

}