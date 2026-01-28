using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;

public partial class BOA_Offerimage : System.Web.UI.Page
{
    DataUtility objdat = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
              topRow();
        }
    }

    protected void topRow()
    {
        lblTotalAmount.Text = string.Format("{0:f}", objdat.GetScalar("select isnull(sum(TotalAmount),0) from product_order where status=1 "));
        lblTotalAmount.Text = lblTotalAmount._ConvertCurrency();
        lblAmountDistributed.Text = String.Format("{0:f}", Convert.ToDouble(objdat.GetScalar("Select isnull(Sum(Credit),0) from Member_Account where trStatus=1")));
    }
    protected void btnUpload_Click(object sender, EventArgs e)
    {
        if (txtimgname.Text == "")
        {
            lblmsg.Text = " Please Enter Image Name . ";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (FileUpload1.HasFile)
        {
            string Image = "";

            string str = FileUpload1.FileName;
            string strpath = System.IO.Path.GetExtension(str);
            if (strpath != ".jpg" && strpath != ".jpeg" && strpath != ".gif" && strpath != ".png")
            {
                lblmsg.Text = " Please choose only jpeg , jpg and png  image types! ";
                lblmsg.ForeColor = System.Drawing.Color.Red;
                return;
            }
            int count = 0;
            if (rbthome.Checked == true) { count = 1; }
            if (rbtmember.Checked == true) { count = 2; }
            if (rblBoth.Checked == true) { count = 3; }
            //if (rbthome.Checked==true && rbtmember.Checked==true){count = 3;}
            if (count == 0)
            {
                lblmsg.Text = " Please choose atleast one select types! ";
                lblmsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            Int32 iddd = Convert.ToInt32(objdat.GetScalar("select isnull(max(imgid),0)+1 from offerimg"));
            FileUpload1.PostedFile.SaveAs(Server.MapPath("~/OfferImg/" + iddd + strpath));
            Image = "../OfferImg/" + iddd + strpath;

            string strinsert = "insert into offerimg(Imgname,imgurl,isactive,Types,isdeleted) values(@ImgName,@img,0,@count,0)";
            SqlParameter[] param = new SqlParameter[3];
            param[0] = new SqlParameter("@img", SqlDbType.VarChar, 100);
            param[0].Value = Image;
            param[1] = new SqlParameter("@ImgName", SqlDbType.VarChar, 100);
            param[1].Value = txtimgname.Text;
            param[2] = new SqlParameter("@count", SqlDbType.Int);
            param[2].Value = count;
            objdat.ExecuteSql(param, strinsert);
            lblmsg.Text = "Image Uploaded";
            lblmsg.ForeColor = System.Drawing.Color.ForestGreen;
            txtimgname.Text = "";
            rbthome.Checked = false;
            rbtmember.Checked = false;
            Image = "";

        }

        else
        {
            lblmsg.Text = "Please Upload your Image";
            lblmsg.ForeColor = System.Drawing.Color.Red;
        }

    }

    [WebMethod]
    public static List<OfferImg> bindimg()
    {
        DataUtility objdat = new DataUtility();
        List<OfferImg> imgdata = new List<OfferImg>();
        SqlDataReader sdr = objdat.GetDataReader("select Imgid,Imgname,ImgUrl, Types=case when types=1 then 'Home' when types=2 then 'Member' else 'Both' end, Isactive= case when Isactive = 1 then 'Active' else 'Deactive' end ,BtnIsactive= case when Isactive = 1 then 'Deactive' else 'Active' end  from offerimg WHERE ISDELETED=0 ");
        while (sdr.Read())
        {
            OfferImg objimg = new OfferImg();
            objimg.Imgid = Convert.ToInt32(sdr["Imgid"].ToString());
            objimg.Imgname = sdr["Imgname"].ToString();
            objimg.Imgurl = sdr["ImgUrl"].ToString();
            objimg.Active = sdr["Isactive"].ToString();
            objimg.Types = sdr["Types"].ToString();
            objimg.btnActive = sdr["BtnIsactive"].ToString();
            imgdata.Add(objimg);
        }
        return imgdata;

    }

    [WebMethod]
    public static int updatestatus(Int32 idd)
    {
        DataUtility objdat = new DataUtility();
        int ut = 0;
        if (idd > 0)
        {
            int isactive = Convert.ToInt32(objdat.GetScalar("select isactive from offerimg where imgid='" + idd + "'"));
            if (isactive == 1)
            {

                int istypes = Convert.ToInt32(objdat.GetScalar("select types from offerimg where imgid='" + idd + "'"));
                if (istypes == 1)
                {
                    objdat.ExecuteSql("update offerimg set isactive=0 where types in(1,3)");
                    ut = 1;
                }

                if (istypes == 2)
                {
                    objdat.ExecuteSql("update offerimg set isactive=0 where  types in(2,3)");
                    ut = 1;
                }

                if (istypes == 3)
                {
                    objdat.ExecuteSql("update offerimg set isactive=0 where types in(1,2,3)");
                    ut = 1;
                }
            }
            else
            {

                int isactive1 = Convert.ToInt32(objdat.GetScalar("select isactive from offerimg where imgid='" + idd + "'"));
                if (isactive1 == 0)
                {

                    int istypes = Convert.ToInt32(objdat.GetScalar("select types from offerimg where imgid='" + idd + "'"));
                    if (istypes == 1)
                    {
                        objdat.ExecuteSql("update offerimg set isactive=0 where types in(1,3)");
                        objdat.ExecuteSql("update offerimg set isactive=1 where imgid='" + idd + "' and types in(1)");
                        ut = 1;
                    }

                    if (istypes == 2)
                    {
                        objdat.ExecuteSql("update offerimg set isactive=0 where  types in(2,3)");
                        objdat.ExecuteSql("update offerimg set isactive=1 where imgid='" + idd + "' and types in(2)");
                        ut = 1;
                    }

                    if (istypes == 3)
                    {
                        objdat.ExecuteSql("update offerimg set isactive=0 where types in(1,2,3)");
                        objdat.ExecuteSql("update offerimg set isactive=1 where imgid='" + idd + "' and types in(3)");
                        ut = 1;
                    }

                }

            }

        }
        return ut;
    }

    [WebMethod]
    public static int actiondelete(Int32 idd)
    {
        DataUtility objdat = new DataUtility();
        int ut = 0;
        if (idd > 0)
        {
            objdat.ExecuteSql("update offerimg set isdeleted=1 where imgid='" + idd + "'");
            ut = 1;
        }
        return ut;
    }
}