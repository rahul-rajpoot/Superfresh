using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_MIS : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {

            lblDate.Text = DateTime.Now.ToString("dd-MM-yyyy");
            lblJoining.Text = objDUT.GetScalar("select count(*) from member_master where regno>1").ToString();
            lblNotActive.Text = objDUT.GetScalar("select count(*) from member_master where regno>1 and Confpayno=0").ToString();
            lblActive.Text = objDUT.GetScalar("select count(*) from member_master where regno>1 and Confpayno>0").ToString();
            lblCollection.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select sum(totalAmount) from Product_Order where status=1").ToString()));
            lblDistributed.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select Sum(credit) from member_Account where regno>1 and trStatus=1").ToString()));

            lblSavedAmount.Text = String.Format("{0:f}", (Convert.ToDouble(lblCollection.Text) - Convert.ToDouble(lblDistributed.Text)));

        }

    }
}