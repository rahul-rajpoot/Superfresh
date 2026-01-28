using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class UserControls_memberDetail : System.Web.UI.UserControl
{
    DataUtility objDUT = new DataUtility();
    long lngIntroRegNo;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            try
            {
                //long lngRegNo = Convert.ToInt64(Session["MaxReg"].ToString());

                string strSQL = "select isnull(sum(totaldp),0)  as dtt from product_order WHERE OrderDate BETWEEN DATEADD(mm,-1,GETDATE()) AND DATEADD(mm,0,GETDATE()) ";
                DataTable dt = objDUT.GetDataTable(strSQL);
                if (dt.Rows.Count > 0)
                {
                    if (dt.Rows[0][0].ToString() != "0")
                    {
                        lblmonthlysale1.Text = " Rs " + dt.Rows[0]["dtt"].ToString();
                    }
                    else
                    {
                        lblmonthlysale1.Text = "Rs.00.00";
                    }
                    //string strDOJ = dt.Rows[0]["dtt"].ToString();
                    //if (strDOJ != "")
                    //{
                    //    DateTime dtDOJ = Convert.ToDateTime(dt.Rows[0]["regDate"]);
                    //    lblweeklysale1.Text = dtDOJ.ToString("MM-dd-yyyy");
                    //}
                    //Labeldalysale.Text = dt.Rows[0]["emailid"].ToString();
                    //lngIntroRegNo = Convert.ToInt64(dt.Rows[0]["introregno"]);
                    //lblLoginID.Text = dt.Rows[0]["LoginId"].ToString();
                    //if (dt.Rows[0]["LoginId"].ToString() == "1")
                    //{
                    //    lbljtype.Text = "Distributor";
                    //}
                    //else
                    //{
                    //    lbljtype.Text = "Customer";
                    //}
                }
                else
                {
                    Labeldalysale.Text = "No Record Found";
                }

                string strSQLLD = "select isnull(sum(totaldp),0)  as dtt from product_order WHERE OrderDate BETWEEN DATEADD(dd,-7,GETDATE()) AND DATEADD(dd,0,GETDATE()) ";
                DataTable dtTD = objDUT.GetDataTable(strSQLLD);
                if (dtTD.Rows.Count > 0)
                {
                   if (dtTD.Rows[0][0].ToString() != "0")
                    { 
                    lblweeklysale1.Text = " Rs " +dtTD.Rows[0]["dtt"].ToString() ;
                    }
                   else
                   {
                       lblweeklysale1.Text = "Rs.00.00";
                   }
                }
                else
                {
                    Labeldalysale.Text = "No Record Found";
                }
                //Labeldalysale.Text = "Rs.00.00";
                string strSQLL =  "select isnull(sum(totaldp),0) as dtt  from Product_order   where OrderDate=GETDATE() and Status='1' and PaymentStatus='1' ";
                DataTable dtT = objDUT.GetDataTable(strSQLL);
                if (dtT.Rows.Count > 0)
                {
                    if (dtT.Rows[0][0].ToString() != "0")
                    { //lblAssociateID.Text = dt.Rows[0]["memcode"].ToString();
                        Labeldalysale.Text = " Rs " + string.Format("{0:f}", dtT.Rows[0]["dtt"]);
                    }
                    else
                    {
                        Labeldalysale.Text = "Rs.00.00";
                    }
                }

                else
                {
                    Labeldalysale.Text = "Rs.00.00";
                }
                //if (dtt > 1)
                //{
                //    string strSQL1 = "select LoginId,(fname+' '+isnull(lname,''))  as name from member_master where regno=" + lngIntroRegNo;
                //    DataTable dt1 = new DataTable();
                //    dt1 = objDUT.GetDataTable(strSQL1);
                //    if (dt1.Rows.Count > 0)
                //    {
                //        lblReferrerId.Text = dt1.Rows[0]["LoginId"].ToString();
                //        lblReferrerName.Text = dt1.Rows[0]["name"].ToString();

                //    }
                //}
                //else
                //{
                //    lblReferrerId.Text = "Root ID";
                //    lblReferrerName.Text = "Root ID";

                //}
            }
            catch
            { 
            
            }
        }
    }
}