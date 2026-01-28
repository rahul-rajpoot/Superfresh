using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AdminCurrency;
public partial class GetDistID : System.Web.UI.Page
{
    Utility objUT = new Utility();
    DataUtility objDUT = new DataUtility();
    protected System.Web.UI.WebControls.TextBox txtSearch1;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            txtSearch.Attributes.Add("onKeyPress", "doClick('" + SchButton.ClientID + "'),event");
            topRow();
        }
        if (Request.QueryString.Count > 0)
        {
            if (Request.QueryString[0].ToString().ToUpper() == "TBR")
            {
                page_title.Text = "Team-Month Business";
                small_page_title.Text = "View Team-Month Business";
                lbl_menuname.Text = "Team-Month Business";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=DL";
                lbl_menuname1.Text = "Network Manager";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "Team-Month Business";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "AAC")
            {
                page_title.Text = "Activate Membership";
                small_page_title.Text = "View Active Member";
                lbl_menuname.Text = "Activate Membership";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=AAC";
                lbl_menuname1.Text = "Memberview";
                acnker2.HRef = "#";
                lbl_boxheader.Text = "Activate Membership";
            }

            if (Request.QueryString[0].ToString().ToUpper() == "DL")
            {
                page_title.Text = "Team Business";
                small_page_title.Text = "View Team Business";
                lbl_menuname.Text = "Downline List";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=DL";
                lbl_menuname1.Text = "Network Manager";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "Team Business";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "LS")
            {
                page_title.Text = "Team Count";
                small_page_title.Text = "View Team Count";
                lbl_menuname.Text = "Team Count";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=LS";
                lbl_menuname1.Text = "Network Manager";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "Team Count";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "VM")
            {
                page_title.Text = "Volume Matching";
                small_page_title.Text = "View Volume Matching";
                lbl_menuname.Text = "Volume Matching";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=VM";
                lbl_menuname1.Text = "Network Manager";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "Volume Matching";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "GL")
            {
                lblBread1.Text = "Network Manager";
                lblBread2.Text = "My Structure";
                lblPTitle1.Text = "My Structure";
                lblPTitle2.Text = "Enter user id to view direct sales tree";

                page_title.Text = "My Structure";
                small_page_title.Text = "View Structure";
                lbl_menuname.Text = "My Structure";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=GL";
                lbl_menuname1.Text = "Network Manager";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "My Structure";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "SL")
            {
                lblBread1.Text = "Network Manager";
                lblBread2.Text = "Introducer List";
                lblPTitle1.Text = "Introducer List";
                lblPTitle2.Text = "Enter user id to view Introducer list";

                page_title.Text = "Introducer List";
                small_page_title.Text = "Introducer List of Member";
                lbl_menuname.Text = "Introducer List";
                acnker1.HRef = "~/BOA/GetdistID.aspx?id=SL";
                lbl_menuname1.Text = "Introducer List";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "Introducer List";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "BH")
            {
                page_title.Text = "Board History";
                small_page_title.Text = "View Board History of Member";
                lbl_menuname.Text = "Board History";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=BH";
                lbl_menuname1.Text = "Board Details";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "Board History";
            }

            if (Request.QueryString[0].ToString().ToUpper() == "VP")
            {
                lblBread1.Text = "Profile Manager";
                lblBread2.Text = "View Profile";
                lblPTitle1.Text = "View Profile";
                lblPTitle2.Text = "Enter user id to view profile";

                page_title.Text = "View Profile";
                small_page_title.Text = "View Profile of Member";
                lbl_menuname.Text = "View Profile";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=VP";
                lbl_menuname1.Text = "Member View";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "View Profile";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "LD")
            {
                lblBread1.Text = "User Network";
                lblBread2.Text = "Level Details";
                lblPTitle1.Text = "Level Details";
                lblPTitle2.Text = "Enter user id to view Level Details";

                page_title.Text = "Level Details";
                small_page_title.Text = "Level Details of Member";
                lbl_menuname.Text = "Level Details";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=LD";
                lbl_menuname1.Text = "Level Details";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "Level Details";

            }
            if (Request.QueryString[0].ToString().ToUpper() == "BT")
            {
                lblBread1.Text = "Network Manager";
                lblBread2.Text = "Matching Tree";
                lblPTitle1.Text = "Matching Tree";
                lblPTitle2.Text = "Enter user id to view matching tree";

                page_title.Text = "Matching Tree";
                small_page_title.Text = "View Matching Tree";
                lbl_menuname.Text = "Matching Tree";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=BT";
                lbl_menuname1.Text = "MemberView";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "Matching Tree";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "SP")
            {
                page_title.Text = "Sell Product";
                small_page_title.Text = "Sell product to member";
                lbl_menuname.Text = "Sell Product";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "Product Manager";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=SP";
                lbl_boxheader.Text = "Sell Product";

            }
            // EdProfile
            if (Request.QueryString[0].ToString().ToUpper() == "EP")
            {
                lblBread1.Text = "Profile Manager";
                lblBread2.Text = "Edit Profile";
                lblPTitle1.Text = "Edit Profile";
                lblPTitle2.Text = "Enter user id to edit profile";

                page_title.Text = "Edit Profile";
                small_page_title.Text = "edit member profile";
                lbl_menuname.Text = "Edit Profile";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "Profile Manager";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=EP";
                lbl_boxheader.Text = "Edit Profile";

            }
            //Ewalat
            if (Request.QueryString[0].ToString().ToUpper() == "EW")
            {
                lblBread1.Text = "Reports";
                lblBread2.Text = "Wallet";
                lblPTitle1.Text = "Wallet";
                lblPTitle2.Text = "Enter user id to view wallet";

                page_title.Text = "Wallet";
                small_page_title.Text = "View Wallet";
                lbl_menuname.Text = "Wallet";
                acnker1.HRef = "~/BOA/GetdistID.aspx?id=EW";
                lbl_menuname1.Text = "Wallet";
                acnker2.HRef = "~/BOA/Default.aspx";
                lbl_boxheader.Text = "Wallet";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "CW")
            {
                page_title.Text = "C-wallet";
                small_page_title.Text = "View Summary of Member";
                lbl_menuname.Text = "Summary";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "C-wallet";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=CW";
                lbl_boxheader.Text = "Summary";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "WL")
            {
                lblBread1.Text = "Profile Manager";
                lblBread2.Text = "Welcome Letter";
                lblPTitle1.Text = "Welcome Letter";
                lblPTitle2.Text = "Enter user id to view welcome letter";

                page_title.Text = "Welcome Letter";
                small_page_title.Text = "Member Welcome Letter";
                lbl_menuname.Text = "Welcome Letter";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "Profile Manager";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=WL";
                lbl_boxheader.Text = "Welcome Letter";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "SPS")
            {
                page_title.Text = "Payout Statement";
                small_page_title.Text = "Payout Statement";
                lbl_menuname.Text = "Payout Statement";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "Payout Statement";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=SPS";
                lbl_boxheader.Text = "Payout Statement";

            }
            if (Request.QueryString[0].ToString().ToUpper() == "POD")
            {
                page_title.Text = "Payout Deduction";
                small_page_title.Text = "Member Payout Deduction";
                lbl_menuname.Text = "Payout Deduction";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "Payout Wise";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=POD";
                lbl_boxheader.Text = "Payout Deduction";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "TDS")
            {
                page_title.Text = "TDS Report";
                small_page_title.Text = "TDS Report of Member";
                lbl_menuname.Text = "TDS Report";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=tds";
                lbl_menuname1.Text = "Member Wise";
                acnker2.HRef = "#";
                lbl_boxheader.Text = "TDS Report";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "DP")
            {
                lblBread1.Text = "Network Manager";
                lblBread2.Text = "Team List";
                lblPTitle1.Text = "Team List";
                lblPTitle2.Text = "Enter user id to view team list";

                page_title.Text = "Team List";
                small_page_title.Text = "Team List of Member";
                lbl_menuname.Text = "Team List";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=DP";
                lbl_menuname1.Text = "Network Manager";
                acnker2.HRef = "#";
                lbl_boxheader.Text = "Team List";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "REWARD")
            {
                page_title.Text = "Reward & Award";
                small_page_title.Text = "Reward & Award of Member";
                lbl_menuname.Text = "Reward & Award";
                acnker1.HRef = "~/BOA/GetdistrictID.aspx?id=REWARD";
                lbl_menuname1.Text = "Member Wise";
                acnker2.HRef = "#";
                lbl_boxheader.Text = "Reward & Award";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "KYCFRM")
            {
                page_title.Text = "KYC Form";
                small_page_title.Text = "View & Download KYC Form";
                lbl_menuname.Text = "KYC Form";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "Profile Manager";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=KYCFRM";
                lbl_boxheader.Text = "KYC Form";
            }
            if (Request.QueryString[0].ToString().ToUpper() == "WS")
            {
                page_title.Text = "V-Wallet Summary";
                small_page_title.Text = "View V-Wallet Summary of member";
                lbl_menuname.Text = "V-Wallet Summary";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "V-Wallet";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=WS";
                lbl_boxheader.Text = "V-Wallet";

            }
            if (Request.QueryString[0].ToString().ToUpper() == "VM")
            {
                page_title.Text = "Matching Tree";
                small_page_title.Text = "View Matching Tree of Member";
                lbl_menuname.Text = "Matching Tree";
                acnker1.HRef = "javascript:;";
                lbl_menuname1.Text = "Network Manager";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=VM";
                lbl_boxheader.Text = "Matching Tree";

            }
            if (Request.QueryString[0].ToString().ToUpper() == "EWS")
            {
                lblBread1.Text = "Financial Manager";
                lblBread2.Text = "Wallet Statement";
                lblPTitle1.Text = "Wallet Statement";
                lblPTitle2.Text = "Enter user id to view wallet statement";

                page_title.Text = "Wallet Statement";
                small_page_title.Text = "Wallet Statement";
                lbl_menuname.Text = "Wallet Statement";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "Financial Manager";
                acnker2.HRef = "~/BOA/GetdistID.aspx?id=EWS";
                lbl_boxheader.Text = "Wallet Statement";

            }
            if (Request.QueryString[0].ToString().ToUpper() == "BC")
            {
                page_title.Text = "Billionaire Club";
                small_page_title.Text = "Billionaire Club";
                lbl_menuname.Text = "Billionaire Club";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "Billionaire Club";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=BC";
                lbl_boxheader.Text = "Billionaire Club";
            }
            // EdProfile
            if (Request.QueryString[0].ToString().ToUpper() == "A")
            {
                lblBread1.Text = "User Network";
                lblBread2.Text = "Activate Account";
                lblPTitle1.Text = "Activate Account";
                lblPTitle2.Text = "Enter user id to activate";

                page_title.Text = "Activate Account";
                small_page_title.Text = "Activate member profile";
                lbl_menuname.Text = "Activate Account";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "User Network";
                acnker2.HRef = "~/BOA/GetdistrictID.aspx?id=A";
                lbl_boxheader.Text = "Activate Account";

            }
            if (Request.QueryString[0].ToString().ToUpper() == "R")
            {
                lblBread1.Text = "Reports";
                lblBread2.Text = "Month Business Report";
                lblPTitle1.Text = "Month Business Report";
                lblPTitle2.Text = "Enter user id to Month Business Report";

                page_title.Text = "Month Business Report";
                small_page_title.Text = "Month Business Report";
                lbl_menuname.Text = "Month Business Report";
                acnker1.HRef = "#";
                lbl_menuname1.Text = "Reports";
                acnker2.HRef = "~/BOA/GetdistID.aspx?id=R";
                lbl_boxheader.Text = "Month Business Report";

            }
        }
    }

    protected void topRow()
    {
        double income = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(TotalAmount),0) from product_order where status=1 ").ToString());
        income = income + Convert.ToDouble(objDUT.GetScalar("select isnull(sum(SEAmount),0) from SoldEpin").ToString());
        lblTotalAmount.Text = string.Format("{0:f}", income);
        lblTotalAmount.Text = lblTotalAmount._ConvertCurrency();
        lblAmountDistributed.Text = String.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("Select isnull(Sum(Credit),0) from Member_Account where trStatus=1")));
    }

    protected void GetDistributorRegNo(object sender, EventArgs e)
    {
    string txtSearch2 = txtSearch.Value;// Request.Form["txtSearch"];
      if(txtSearch2.Trim().Length <= 0 )
        {
            errorDiv.Attributes.Clear();
            errorDiv.Attributes.Add("class", "alert alert-error");
            errorDiv.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <Strong> Required : </strong>  *  Please Enter  Username or DistributorID. !!! ";
            return;
        }
        try
        {
            string strAssociateId = txtSearch2.Trim();
            long regno = objUT.GetRegistrationNo(txtSearch2.Trim());
           
            if (regno > 1)
            {
                Session["MaxReg1"] = regno;
                Session["MaxReg"] = regno;
                Session["MloginiD"] = objUT.GetLoginId(regno);

                if (Request.QueryString[0].ToString().ToUpper() == "A")
                {
                    Response.Redirect("ActivateM.aspx?id="+regno);
                }
                if (Request.QueryString[0].ToString().ToUpper() == "SL")
                {
                    Response.Redirect("sponsorList.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "TBR")
                {
                    Response.Redirect("TeamMonthBusinessReport.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "AAC")
                {
                    Response.Redirect("upgradeAccount.aspx?regno=" + regno);
                }
                if (Request.QueryString[0].ToString().ToUpper() == "DL")
                {
                    Response.Redirect("TeambusinessReport.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "LS")
                {
                    Response.Redirect("TeamStatus.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "BH")
                {
                    Response.Redirect("Board_History.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "GL")
                {
                    Response.Redirect("Genealogy.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "VP")
                {
                    Response.Redirect("ProfileView.aspx?regno=" + regno);
                }
                if (Request.QueryString[0].ToString().ToUpper() == "LD")
                {
                    Response.Redirect("earndetails.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "SP")
                {
                    Response.Redirect("SellProduct.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "BT")
                {
                    Response.Redirect("BinaryTree.aspx");
                }
                // Edit Profile  
                if (Request.QueryString[0].ToString().ToUpper() == "EP")
                {
                    Response.Redirect("ProfileEdit.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "EW")
                {
                    Response.Redirect("Wallet.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "CW")
                {
                    Response.Redirect("rewardsummary.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "WL")
                {
                    Response.Redirect("welcomeletter.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "SPS")
                {
                    Response.Redirect("GetPayids.aspx?id=SPS");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "POD")
                {
                    Response.Redirect("PayDeductionsMeberwise.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "TDS")
                {
                    Response.Redirect("TDSreportsM.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "DP")
                {
                    Response.Redirect("TeamList.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "VM")
                {
                    Response.Redirect("VolumeMatching.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "REWARD")
                {
                    Response.Redirect("Member_Reward.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "KYCFRM")
                {
                    Response.Redirect("KYCForm.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "WS")
                {
                    Response.Redirect("WalletSummary.aspx?id=" + Session["MloginiD"].ToString() + "&catid=0");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "VM")
                {
                    Response.Redirect("binarytree.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "EWS")
                {
                    Response.Redirect("statement1.aspx");
                }
				if (Request.QueryString[0].ToString().ToUpper() == "BC")
                {
                    Response.Redirect("StartersPoolBOM.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "R")
                {
                    Response.Redirect("Rank.aspx");
                }
                if (Request.QueryString[0].ToString().ToUpper() == "ORD")
                {
                    Session["Data"] = null;
                    Response.Redirect("Sell2.aspx");
                }
            }
            else
            {
                errorDiv.Attributes.Clear();
                errorDiv.Attributes.Add("class", "alert alert-error");
                errorDiv.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <Strong> Error : </strong> * Sorry ,Wrong  Username or DistributorID. !!! ";
            }
        }
        catch (Exception excep)
        {
            errorDiv.Attributes.Clear();
            errorDiv.Attributes.Add("class", "alert alert-error");
            errorDiv.InnerHtml = "<button data-dismiss='alert' class='close'>×</button>  <Strong> System Exception : </strong> There are some technical problem please try again.. !!! ";
            return;
        }
    }
}