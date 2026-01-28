using Shopping;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_newProductsell : System.Web.UI.Page
{
    public string action1 = string.Empty;
    public string hash1 = string.Empty;
    public string txnid1 = string.Empty;
    CurrentBalance objbalance = new CurrentBalance();
    DataUtility objDUT = new DataUtility();
    productSave objproductsave = new productSave();
    DataTable tempTableDoc = new DataTable();
    List<Product> productList1 = new List<Product>();
    int productid;
    int categoryid;
    double TA = 0;
    double TBV = 0;
    long lngRegNo = 0;
    DataTable dt;
    DataTable dt1;
    CompanySettings comSettings;
    decimal totalamout = 0;
    decimal totalamout1 = 0;
    string dobdt;
    DateTime Test;
    decimal taxamount = 0;
    decimal actualcast = 0;
    decimal shipping = 0;
    decimal shippingamt = 0;
    decimal shippingper = 0;
    double gbrp, lrp;
    decimal Amount = 0;
    decimal vatrate = 0;
    int firstbill = 0;
    int membersip = 0;
    decimal vat = 0, shippingpertr = 0;
    int ResponseCode = 1; string DateCreated; long PaymentID = 5880;
    int BRID = 0, cid=0;
    string MerchantRefNo = "1200", Mode, BillingName, BillingAddress, BillingCity, BillingState, BillingPostalCode, BillingCountry, BillingPhone, BillingEmail, DeliveryName, DeliveryAddress, DeliveryCity, DeliveryState, DeliveryPostalCode, DeliveryCountry, DeliveryPhone, Description, IsFlagged, TransactionID, PaymentMethod, queryType;
   
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        
            lblDisPer.Text = "0.00";
        
        if (!this.IsPostBack)
        {
            //if (Convert.ToInt32(objDUT.GetScalar("select count(*) from member_master where regno='"+ Session["MaxReg"].ToString() + "' and address='' and Pincode=''").ToString()) > 0)
            //{

            //    Div11.Visible = true;
            //    Label6.Text = "Update your profile, before making orders";
            //    ManageProductBox.Visible = false;
            //    return;

            //}
            if (Convert.ToInt32(objDUT.GetScalar("select count(*) from Product_order where regno='" + Session["MaxReg"].ToString() + "' and BVType='A' and status=0").ToString()) > 0)
            {

                Div11.Visible = true;
                Label6.Text = "You already placed activation order, kindly wait for approval";
                ManageProductBox.Visible = false;
                return;

            }
            ManageProductBox.Visible = true;


            checkstatusofpendingorder();
            if (Request.QueryString.Count > 0)
            {
                ViewState["categoryid"] = Convert.ToInt32(Request.QueryString["cid"]);
                ViewState["productid"] = Convert.ToInt32(Request.QueryString["id"]);
            }
            else
            {
                ViewState["categoryid"] = "0";
                ViewState["productid"] = "0";
                //Response.Redirect("Sell2.aspx");
            }
            ViewState["BRID"] = objDUT.GetScalar("select BRID from branch_master where onlinestore=1 and franchisee=0").ToString();
            txtcode.Visible = false;
            chkcheckbox.Checked = true;

            ViewState["name"] = objDUT.GetScalar("select isnull(title,'')+ ' '+ fname +' ' +isnull(lname,'') as name from  member_master where regno=" + Session["MaxReg"] + "").ToString();
            membersip = Convert.ToInt32(objDUT.GetScalar("select membership from member_master where regno=" + Session["Maxreg"].ToString() + "").ToString());
            if (membersip == 1)
            {
                firstbill = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_order where regno=" + Session["MaxReg"] + "").ToString());
                if (firstbill == 0)
                {
                    Session["firstbill"] = "1";
                }
                else
                {
                    int status = Convert.ToInt32(objDUT.GetScalar("select  Count(*) from product_order where regno=" + Session["MaxReg"] + " and firstorder=1 and status=2").ToString());
                    if (status == 0)
                    {
                        Session["firstbill"] = "2";
                    }
                    else
                    {
                        int status1 = Convert.ToInt32(objDUT.GetScalar("select  Count(*) from product_order where regno=" + Session["MaxReg"] + " and firstorder=1 and status<>2").ToString());
                        if (status1 == 0)
                        {
                            Session["firstbill"] = "1";
                        }
                        else
                        {
                            Session["firstbill"] = "2";
                        }
                    }
                }
            }
            else
            {
                Session["firstbill"] = "2";
            }

            comSettings = Session["CompanySettings"] as CompanySettings;
            DataTable dtproduct = objDUT.GetDataTable("select pid, pname, mrp, dp, bv, (bv/25000) as point, shortdesc=left(shortdesc,600)+'...', shortdesc as fulldesc from product_master where pid=" + ViewState["productid"] + "");
            if (dtproduct.Rows.Count > 0)
            {
                lblProductname.Text = dtproduct.Rows[0]["pname"].ToString();
                lblmrp.Text = string.Format("{0:f}", dtproduct.Rows[0]["mrp"]);
                Label12.Text = string.Format("{0:f}", dtproduct.Rows[0]["mrp"]);

                if (Session["billOn"].ToString() == "2" || Session["billOn"].ToString() == "0")
                {
                    del1.Visible = false;
                    // sp1.Visible = true;
                    sprs.Visible = false;
                    //  Label12.Visible = true;

                    lbldp.Text = string.Format("{0:f}", dtproduct.Rows[0]["dp"]);
                }
                else
                {
                    del1.Visible = true;
                    sp1.Visible = false;
                    Label12.Visible = false;
                    lbldp.Text = string.Format("{0:f}", dtproduct.Rows[0]["dp"]);
                }
                lblbv.Text = string.Format("{0:f}", dtproduct.Rows[0]["bv"]);
  //              lblPoint.Text = string.Format("{0:f}", dtproduct.Rows[0]["point"]);
                lbldesc.Text = dtproduct.Rows[0]["shortdesc"].ToString();
                lbldescpop.Text = dtproduct.Rows[0]["fulldesc"].ToString();
                int avaible = getSellerData.getInventory(Convert.ToInt32(ViewState["BRID"].ToString()), Convert.ToInt32(ViewState["productid"].ToString()), "QuantityInStock");
                //if (avaible <= 0)
                //{
                //    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "GenPopUp2();", true);

                //    Div11.Visible = true;
                //    Button1.Enabled = false;
                //    txtamount.Focus();
                //    txtamount.BackColor = System.Drawing.Color.LightPink;
                //    Label6.Text = "Quantity Out Of Stock !!";
                //    txtamount.Text = "0";
                //    //return;
                //}
            }
            else
            {
                //Response.Redirect("sell2.aspx");
            }
            bindcategory(0);
            ddlcategory.Enabled = false;

            if (Convert.ToInt32(ViewState["productid"]) > 0)
            {
                int count = Convert.ToInt32(objDUT.GetScalar("select count(*) from productimage_master where pid=" + ViewState["productid"] + ""));
                if (count > 1)
                {
                    Image2.ImageUrl = objDUT.GetScalar("select top 1 imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg<>1").ToString();
                    Image3.ImageUrl = objDUT.GetScalar("select top 2 imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg<>1 order by imgid desc").ToString();
                    Image4.ImageUrl = objDUT.GetScalar("select top 3 imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg<>1 order by imgid desc").ToString();
                    Image5.ImageUrl = objDUT.GetScalar("select imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg=1").ToString();
                    imglogo.ImageUrl = objDUT.GetScalar("select imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg=1").ToString();
                    imglogo.Attributes["xoriginal"] = objDUT.GetScalar("select imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg=1").ToString();
                }
                else
                {
                    Image2.ImageUrl = objDUT.GetScalar("select top 1 imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg=1").ToString();
                    Image3.ImageUrl = objDUT.GetScalar("select top 2 imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg=1 order by imgid desc").ToString();
                    Image4.ImageUrl = objDUT.GetScalar("select top 3 imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg=1 order by imgid desc").ToString();
                    Image5.ImageUrl = objDUT.GetScalar("select imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg=1").ToString();
                    imglogo.ImageUrl = objDUT.GetScalar("select imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg=1").ToString();
                    imglogo.Attributes["xoriginal"] = objDUT.GetScalar("select imgurl from productimage_master where pid=" + ViewState["productid"] + " and defaultimg=1").ToString();
                
                }

                txtlabelshow.Visible = true;
                Button1.Enabled = true;
            }
            else
            {
                viewcart();
            }
        }
        dt1 = new DataTable();
        dt1.Columns.Add("categoryid", typeof(int));
        dt1.Columns.Add("productid", typeof(int));
        dt1.Columns.Add("quantity", typeof(int));
        dt1.Columns.Add("mrp", typeof(Double));
        dt1.Columns.Add("amount", typeof(Double));
        dt1.Columns.Add("bv", typeof(Double));
        dt1.Columns.Add("sc", typeof(Double));
        dt1.Columns.Add("DP", typeof(Double));
   
    }
    public void checkstatusofpendingorder()
    {
        SqlParameter[] param = new SqlParameter[2];
        param[0] = new SqlParameter("@regno", SqlDbType.BigInt);
        param[0].Value = Convert.ToInt64(Session["MaxReg"].ToString());
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        int result = objDUT.ExecuteSqlSP(param, "dbo.usp_checkupgrademember");

        Session["billOn"] = result.ToString();

    }
    public string Generatehash512(string text)
    {

        byte[] message = Encoding.UTF8.GetBytes(text);

        UnicodeEncoding UE = new UnicodeEncoding();
        byte[] hashValue;
        SHA512Managed hashString = new SHA512Managed();
        string hex = "";
        hashValue = hashString.ComputeHash(message);
        foreach (byte x in hashValue)
        {
            hex += String.Format("{0:x2}", x);
        }
        return hex;

    }

    protected void bindcategory(int catalogid)
    {
        dt1 = objDUT.GetDataTable("select * from category order by categoryid");
        if (dt1.Rows.Count > 0)
        {
            ddlcategory.DataSource = dt1;
            ddlcategory.DataTextField = "categoryname";
            ddlcategory.DataValueField = "categoryid";
            ddlcategory.DataBind();
            ddlcategory.Items.Insert(0, "--Select--");
            lblcaption.Text = "Category";
            Div11.Visible = false;
            ddlcategory.SelectedValue = ViewState["categoryid"].ToString();
        }
        else
        {
            Button1.Enabled = false;
            Div11.Visible = true;
        }
    }

    protected void btnpayment_Click(object sender, EventArgs e)
    {
        DataTable dtM = objDUT.GetDataTable("select confpayno, isnull(packageid,0), CID from member_master where regno='" + Session["MaxReg"].ToString() + "'");
        int confpayno =Convert.ToInt32(dtM.Rows[0][0].ToString());
        int packageid = Convert.ToInt32(dtM.Rows[0][1].ToString());
        cid = Convert.ToInt32(dtM.Rows[0][2].ToString());
        double kitprice = Convert.ToInt32(objDUT.GetScalar("select isnull(KitPV,0) from kit_master where kid='" + packageid + "'"));
        int partialorder = Convert.ToInt32(objDUT.GetScalar("select isnull(partialOrder,0) from kit_master where kid='" + packageid + "'"));
        if (confpayno == 0)
        {
            if (partialorder == 0)
            {
                if (kitprice > Convert.ToDouble(lbl_Grandtotal.Text))
                {
                    Div12.Visible = true;
                    Label4.Text = "Please select the order equal or more than your package (" + kitprice + ")";
                    return;
                }

            }
        }
       
        string status = Convert.ToString(objDUT.GetScalar("select status from product_order where regno='" + Session["MaxReg"].ToString() + "' order by orderdate desc"));
        int intStr;

        bool intResultTryParse = int.TryParse(status, out intStr);
       
        int joiningstop = Convert.ToInt32(objDUT.GetScalar("select limits from settings where caption='UnderMaintenance'"));
        if (joiningstop > 0)
        {
            Response.Redirect("~/Stopwesite.htm");
        }
        if (Convert.ToDouble(lbl_Grandtotal.Text) == 0)
        {
            Div12.Visible = true;
            Label4.Text = "Please add atleast one items in your cart !!";
            return;
        }
        else
        {

        }
        if (Convert.ToInt32(Session["firstbill"]) == 1)
        {
            double fbil = Convert.ToDouble(objDUT.GetScalar("select bill_on from Bill_master where active=1"));
            if (Convert.ToDouble(lblsubtotal.Text) < fbil)
            {
                Div12.Visible = true;
                Label4.Text = "First bill can't be less than " + (fbil) + ".";
                return;
            }
        }

        Div21.Visible = false;
        divshipping.Visible = true;
        bindstate(cid);
        bindstockpoint();
        bindmeberdetails();
        divbillto.Visible = true;
        bindmeberdetailsS();
        divshipping.Visible = true;
        divshipto.Visible = false;
        txtamount1.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()));
        txtTotalBV.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBV"].ToString()));
        ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "getPendingdispatch();", true);
    }
    protected void bindstockpoint()
    {
        if (ddlstatett.SelectedIndex > 0)
        {
            //
            DataTable dtstockpoint = objDUT.GetDataTable("select brid,(brname+'-'+brcode+' ('+d.StateName+')') as bname from Branch_master b, State d where b.sid=d.sid and franchisee in(4) and bractive=1 and b.sid='" + ddlstatett.SelectedValue + "' order by brname asc");
            if (dtstockpoint.Rows.Count > 0)
            {
                ddlstockpoint.DataSource = dtstockpoint;
                ddlstockpoint.DataTextField = "bname";
                ddlstockpoint.DataValueField = "brid";
                ddlstockpoint.DataBind();
                ddlstockpoint.Items.Insert(0, "--select--");
            }
            else
            {
                ddlstockpoint.Items.Clear();
            }
        }
        else
        {
            DataTable dtstockpoint = objDUT.GetDataTable("select brid,(brname+'-'+brcode+' ('+d.StateName+')') as bname from Branch_master b, State d where b.sid=d.sid and franchisee in(4) and bractive=1 order by brname asc");
            if (dtstockpoint.Rows.Count > 0)
            {
                ddlstockpoint.DataSource = dtstockpoint;
                ddlstockpoint.DataTextField = "bname";
                ddlstockpoint.DataValueField = "brid";
                ddlstockpoint.DataBind();
                ddlstockpoint.Items.Insert(0, "--select--");
            }
        }

    }
    protected void bindstate(int cid)
    {
        DataTable dtstate = objDUT.GetDataTable("select Sid,Statename from state where CID='"+ cid + "' and sActive=1 order by statename");
        if (dtstate.Rows.Count > 0)
        {
            ddlstate.DataSource = dtstate;
            ddlstate.DataTextField = "StateName";
            ddlstate.DataValueField = "SID";
            ddlstate.DataBind();
            ddlstate.Items.Insert(0, "--State--");
            ddlstateS.DataSource = dtstate;
            ddlstateS.DataTextField = "StateName";
            ddlstateS.DataValueField = "SID";
            ddlstateS.DataBind();
            ddlstateS.Items.Insert(0, "--State--");
            ddlstatett.DataSource = dtstate;
            ddlstatett.DataTextField = "StateName";
            ddlstatett.DataValueField = "SID";
            ddlstatett.DataBind();
            ddlstatett.Items.Insert(0, "--State--");

        }
    }
    //protected void binddistrict(int sid)
    //{
    //    DataTable dtdist = objDUT.GetDataTable("select DistID,DistName from district where SID=" + sid + " and Active=1 order by DistName");
    //    if (dtdist.Rows.Count > 0)
    //    {
    //        ddlDsistrict.DataSource = dtdist;
    //        ddlDsistrict.DataTextField = "DistName";
    //        ddlDsistrict.DataValueField = "DistID";
    //        ddlDsistrict.DataBind();
    //        ddlDsistrict.Items.Insert(0, "--District--");
    //    }
    //}
    protected void bindmeberdetails()
    {
        try
        {
            DataTable dtdetails = objDUT.GetDataTable("select Address,sid,ctid,District,mobile,emailID,regno, PINCODE, ocity, cid from member_master where regno=" + Session["MaxReg"].ToString() + " ");
            if (dtdetails.Rows.Count > 0)
            {
                txtaddress.Text = dtdetails.Rows[0]["Address"].ToString();
                ddlstate.SelectedValue = dtdetails.Rows[0]["sid"].ToString();
                //binddistrict(Convert.ToInt32(ddlstate.SelectedValue));
                

                txtemail.Text = dtdetails.Rows[0]["emailid"].ToString();
                txtpincode.Text = dtdetails.Rows[0]["PINCODE"].ToString(); //objDUT.GetScalar("select Pincode from City where Active=1 and CTID=" + ddlcity.SelectedValue + "").ToString();
                txtmobileno.Text = dtdetails.Rows[0]["mobile"].ToString();
                //if (dtdetails.Rows[0]["District"].ToString() == "0")
                //{
                //    ddlDsistrict.SelectedValue = objDUT.GetScalar("select DistID from district where SID=" + ddlstate.SelectedValue + " and Active=1 order by DistName").ToString();

                //    ddlcity.Text = dtdetails.Rows[0]["ocity"].ToString();
                //}
                //else
                //{
                //    ddlDsistrict.SelectedValue = dtdetails.Rows[0]["District"].ToString();

                    ddlcity.Text = dtdetails.Rows[0]["ocity"].ToString();
                //}

            }
        }
        catch(Exception ex)
        {

        }
    }
    protected void bindmeberdetailsS()
    {
        try
        {
            DataTable dtdetails = objDUT.GetDataTable("select Address,sid,ctid,District,mobile,emailID,regno, ocity from member_master where regno=" + Session["MaxReg"].ToString() + " ");
            if (dtdetails.Rows.Count > 0)
            {
                txtaddressS.Text = dtdetails.Rows[0]["Address"].ToString();
                ddlstateS.SelectedValue = dtdetails.Rows[0]["sid"].ToString();
                txtemailS.Text = dtdetails.Rows[0]["emailid"].ToString();
                txtpincodeS.Text = txtpincode.Text;
                ddlcityS.Text = ddlcity.Text;
                txtmobileS.Text = dtdetails.Rows[0]["mobile"].ToString();

                //binddistrictS(Convert.ToInt32(ddlstateS.SelectedValue));
                //if (dtdetails.Rows[0]["District"].ToString() == "0")
                //{
                //    ddlDsistrictS.SelectedValue = objDUT.GetScalar("select DistID from district where SID=" + ddlstateS.SelectedValue + " and Active=1 order by DistName").ToString();

                //}
                //else
                //{
                    //ddlDsistrictS.SelectedValue = dtdetails.Rows[0]["District"].ToString();
                   
                //}

            }
        }
        catch (Exception ex)
        { }
    }
   
    protected void bindcityS(int dist)
    {
        DataTable dtcity = objDUT.GetDataTable("select CTID,CITYNAME,Pincode from City where Active=1 and distID=" + dist + " order by Cityname");
        if (dtcity.Rows.Count > 0)
        {

        }
    }
    protected void btupdate_Click(object sender, EventArgs e)
    {

        DataTable dt = (DataTable)Session["Data"];
        if (dt.Rows.Count>0)
        {
            
        for (int i = 0; i < dt.Rows.Count; i++)
        {

            HiddenField hfcategoryid = (HiddenField)Cart_Rep.Items[i].FindControl("hfcategoryid");
            HiddenField hfproductid = (HiddenField)Cart_Rep.Items[i].FindControl("hfproductid");
            HiddenField hfhandlingcost = (HiddenField)Cart_Rep.Items[i].FindControl("hfhandlingcost");
            HiddenField hfbv = (HiddenField)Cart_Rep.Items[i].FindControl("hfbv");
            TextBox txtqty = Cart_Rep.Items[i].FindControl("txt_Rep_Quantity") as TextBox;
            Image image1 = (Image)Cart_Rep.Items[i].FindControl("image1");
            Label lblcategoryname = (Label)Cart_Rep.Items[i].FindControl("lblcategoryname");
            Label lblmrp = (Label)Cart_Rep.Items[i].FindControl("lblmrp");
            Label lblbv = (Label)Cart_Rep.Items[i].FindControl("lblbv");
            Label lblamount = (Label)Cart_Rep.Items[i].FindControl("lblamount");
            Label lblpname = (Label)Cart_Rep.Items[i].FindControl("lblpname");
            Label lbldp = (Label)Cart_Rep.Items[i].FindControl("lblDP");

                int checkInv = 0;
                if (checkInv == 1)
                {

                    long avaible = getSellerData.getInventory(Convert.ToInt32(ViewState["BRID"].ToString()), Convert.ToInt32(hfproductid.Value), "QuantityInStock");
                    if (avaible < Convert.ToInt64(txtqty.Text))
                    {
                        ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "GenPopUp2();", true);
                        Div12.Visible = true;
                        btupdate.Disabled = true;
                        btnpayment.Enabled = true;
                        txtqty.Focus();
                        txtqty.BackColor = System.Drawing.Color.LightPink;
                        Label4.Text = "Quantity Out Of Stock !!";
                        return;
                    }
                    else
                    {
                        btupdate.Disabled = false;
                        txtqty.BackColor = System.Drawing.Color.White;
                        btnpayment.Enabled = true;
                        Div12.Visible = false;
                    }
                }
            dt.Rows[i]["ImageUrl"] = image1.ImageUrl.ToString();
            dt.Rows[i]["categoryid"] = hfcategoryid.Value;
            dt.Rows[i]["categoryname"] = lblcategoryname.Text;
            dt.Rows[i]["pid"] = hfproductid.Value;
            dt.Rows[i]["productname"] = lblpname.Text;
            dt.Rows[i]["Qty"] = txtqty.Text;
            dt.Rows[i]["MRP"] = lblmrp.Text;
            dt.Rows[i]["DP"] = lbldp.Text;
            dt.Rows[i]["Amount"] = String.Format("{0:f}", Convert.ToDouble(lblmrp.Text) * Convert.ToDouble(txtqty.Text));
            dt.Rows[i]["totalBV"] = String.Format("{0:f}", Convert.ToDouble(hfbv.Value) * Convert.ToDouble(txtqty.Text));
            dt.Rows[i]["BV"] = String.Format("{0:f}", Convert.ToDouble(hfbv.Value));
            dt.Rows[i]["HandlingCost"] = hfhandlingcost.Value;
            dt.Rows[i].BeginEdit();
            dt.Rows[i].AcceptChanges();
        }
        Cart_Rep.DataSource = (DataTable)Session["Data"];
        Cart_Rep.DataBind();
        showtable();
        }
        for (int i = 0; i < dt.Rows.Count; i++)
        {

            HiddenField hfcategoryid = (HiddenField)Cart_Rep.Items[i].FindControl("hfcategoryid");
            HiddenField hfproductid = (HiddenField)Cart_Rep.Items[i].FindControl("hfproductid");
            HiddenField hfhandlingcost = (HiddenField)Cart_Rep.Items[i].FindControl("hfhandlingcost");
            HiddenField hfbv = (HiddenField)Cart_Rep.Items[i].FindControl("hfbv");
            TextBox txtqty = Cart_Rep.Items[i].FindControl("txt_Rep_Quantity") as TextBox;
            Image image1 = (Image)Cart_Rep.Items[i].FindControl("image1");
            Label lblcategoryname = (Label)Cart_Rep.Items[i].FindControl("lblcategoryname");
            Label lblmrp = (Label)Cart_Rep.Items[i].FindControl("lblmrp");
            Label lblbv = (Label)Cart_Rep.Items[i].FindControl("lblbv");
            Label lblamount = (Label)Cart_Rep.Items[i].FindControl("lblamount");
            Label lblpname = (Label)Cart_Rep.Items[i].FindControl("lblpname");
            Label lbldp = (Label)Cart_Rep.Items[i].FindControl("lblDP");
            int checkInv = 0;
            if (checkInv == 1)
            {
                long avaible = getSellerData.getInventory(Convert.ToInt32(ViewState["BRID"].ToString()), Convert.ToInt32(hfproductid.Value), "QuantityInStock");
                if (avaible < Convert.ToInt64(txtqty.Text))
                {
                    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "GenPopUp2();", true);
                    Div12.Visible = true;
                    btupdate.Disabled = true;
                    btnpayment.Enabled = true;
                    txtqty.Focus();
                    txtqty.BackColor = System.Drawing.Color.LightPink;
                    Label4.Text = "Quantity Out Of Stock !!";
                    return;
                }
                else
                {
                    btupdate.Disabled = false;
                    txtqty.BackColor = System.Drawing.Color.White;
                    btnpayment.Enabled = true;
                    Div12.Visible = false;
                }
            }
            dt.Rows[i]["ImageUrl"] = image1.ImageUrl.ToString();
            dt.Rows[i]["categoryid"] = hfcategoryid.Value;
            dt.Rows[i]["categoryname"] = lblcategoryname.Text;
            dt.Rows[i]["pid"] = hfproductid.Value;
            dt.Rows[i]["productname"] = lblpname.Text;
            dt.Rows[i]["Qty"] = txtqty.Text;
            dt.Rows[i]["MRP"] = lblmrp.Text;
            dt.Rows[i]["DP"] = lbldp.Text;
            dt.Rows[i]["Amount"] = String.Format("{0:f}", Convert.ToDouble(lblmrp.Text) * Convert.ToDouble(txtqty.Text));
            dt.Rows[i]["totalBV"] = String.Format("{0:f}", Convert.ToDouble(hfbv.Value) * Convert.ToDouble(txtqty.Text));
            dt.Rows[i]["BV"] = String.Format("{0:f}", Convert.ToDouble(hfbv.Value));
            dt.Rows[i]["HandlingCost"] = hfhandlingcost.Value;
            dt.Rows[i].BeginEdit();
            dt.Rows[i].AcceptChanges();
        }
        Cart_Rep.DataSource = (DataTable)Session["Data"];
        Cart_Rep.DataBind();
        showtable();
    }
    protected void btnviewcart_Click(object sender, EventArgs e)
    {
        viewcart();
    }
    protected void viewcart()
    {
        if (Session["Data"] != null)
        {
            txtlabelshow.Visible = false;
            tablecart.Visible = true;
            if (Convert.ToInt32(ViewState["Comboid"]) == 0)
            {
                bindgridview(Convert.ToInt32(ViewState["categoryid"]), Convert.ToInt32(ViewState["productid"]));
            }
        }
        else
        {
            Label6.Text = "No item in your cart !!";
        }
    }
    protected void btnadd_Click(object sender, EventArgs e)
    {
        if (Convert.ToInt32(txtamount.Text) > 0)
        {
            int checkInv = 0;
            if (checkInv == 1)
            {
                int avaible = getSellerData.getInventory(Convert.ToInt32(ViewState["BRID"].ToString()), Convert.ToInt32(ViewState["productid"].ToString()), "QuantityInStock");
                if (avaible < Convert.ToInt32(txtamount.Text))
                {
                    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "GenPopUp2();", true);
                    Div11.Visible = true;
                    Button1.Enabled = false;
                    txtamount.Focus();
                    txtamount.BackColor = System.Drawing.Color.LightPink;
                    Label6.Text = "Quantity Out Of Stock !!";
                    return;
                }
                else
                {
                    Button1.Enabled = true;
                    Div11.Visible = false;
                    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "showpopcart();", true);
                    //Page.ClientScript.RegisterStartupScript(this.GetType(), "CallMyFunction", "showpopcart()", true);
                }
            }
            else
            {
                Button1.Enabled = true;
                Div11.Visible = false;
                ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "showpopcart();", true);
                //Page.ClientScript.RegisterStartupScript(this.GetType(), "CallMyFunction", "showpopcart()", true);
            }
        }
        else
        {
            Div11.Visible = true;
            Button1.Enabled = false;
            Label6.Text = "Enter Quantity!!";
            txtamount.Focus();
            return;
        }
        bindgridview(Convert.ToInt32(ViewState["categoryid"]), Convert.ToInt32(ViewState["productid"]));
    }

    public void bindgridview(int categoryid, int productid)
    {
        lngRegNo = long.Parse(Session["MaxReg"].ToString());
        if (Session["Data"] == null)
        {
            if (Convert.ToInt32(ViewState["productid"]) == 0)
            {
                Response.Redirect("Sell2.aspx");
            }
            else
            {
                dt = new DataTable();
                Session["i"] = 0;
                dt.Columns.Add("SNo", typeof(int));
                dt.Columns.Add("ImageUrl", typeof(string));
                dt.Columns.Add("categoryid", typeof(int));
                dt.Columns.Add("categoryname", typeof(string));
                dt.Columns.Add("pid", typeof(int));
                dt.Columns.Add("productname", typeof(string));
                dt.Columns.Add("Qty", typeof(int));
                dt.Columns.Add("MRP", typeof(decimal));
                dt.Columns.Add("DP", typeof(decimal));
                dt.Columns.Add("Amount", typeof(decimal));
                dt.Columns.Add("totalBV", typeof(decimal));
                dt.Columns.Add("bv", typeof(decimal));
                dt.Columns.Add("HandlingCost", typeof(decimal));
                Session["Data"] = dt;
            }
        }
        else
        {
            dt = (DataTable)Session["Data"];
            Cart_Rep.DataSource = dt;
            Cart_Rep.DataBind();
            Cart_Rep.Visible = true;
        }
        /////
        if (Convert.ToInt32(ViewState["categoryid"]) != 0 && productid != 0)
        {
            int count = 0;
            if (dt.Rows.Count > 0)
            {
                for (int l = 0; l < dt.Rows.Count; l++)
                {
                    int categoryid1 = Convert.ToInt32(dt.Rows[l]["categoryid"].ToString());
                    int productid1 = Convert.ToInt32(dt.Rows[l]["pid"].ToString());
                    if (Convert.ToInt32(ViewState["categoryid"]) == categoryid1 && productid == productid1)
                    {
                        count = 0;
                        DataTable dt1 = (DataTable)Session["Data"];
                        dt1.Rows[l].Delete();
                        dt1.AcceptChanges();
                        Session["i"] = (int)Session["i"] - 1;
                        Session["data"] = dt1;
                    }
                }
                if (count == 0)
                {//issue is here
                    string Query = "";
                    if (Session["billOn"].ToString() == "2" || Session["billOn"].ToString() == "0")
                        Query = "select pm.pid,pm.pname,pm.bv,pm.handlingcost,Shiptype=0,dp=pm.dp,pm.mrp,pim.imgurl,c.categoryid,categoryname=(select categoryname from category where categoryid=c.categoryid) from category_product c,product_master pm,productimage_master pim where c.categoryid=" + Convert.ToInt32(ViewState["categoryid"]) + " and pm.pid=" + productid + " and c.pid=pm.pid and pm.pid=pim.pid and pim.defaultimg=1 order by pm.pid";
                    else
                        Query = "select pm.pid,pm.pname,pm.bv,pm.handlingcost,Shiptype=0,pm.dp,pm.mrp,pim.imgurl,c.categoryid,categoryname=(select categoryname from category where categoryid=c.categoryid) from category_product c,product_master pm,productimage_master pim where c.categoryid=" + Convert.ToInt32(ViewState["categoryid"]) + " and pm.pid=" + productid + " and c.pid=pm.pid and pm.pid=pim.pid and pim.defaultimg=1 order by pm.pid";
                    DataTable dtsdr = objDUT.GetDataTable(Query);
                    DataRow myrow = dt.NewRow();
                    if (dtsdr.Rows.Count > 0)
                    {
                        Session["i"] = (int)Session["i"] + 1;
                        int j = (int)Session["i"];
                        myrow["SNo"] = j;
                        myrow["ImageUrl"] = dtsdr.Rows[0]["imgurl"].ToString();
                        myrow["categoryid"] = dtsdr.Rows[0]["categoryid"].ToString();
                        myrow["categoryname"] = dtsdr.Rows[0]["categoryname"].ToString();
                        myrow["pid"] = dtsdr.Rows[0]["pid"].ToString();
                        myrow["productname"] = dtsdr.Rows[0]["pname"].ToString();
                        myrow["Qty"] = txtamount.Text;
                        myrow["MRP"] = string.Format("{0:f}", dtsdr.Rows[0]["MRP"]);
                        myrow["DP"] = string.Format("{0:f}", dtsdr.Rows[0]["DP"]);

                        myrow["Amount"] = string.Format("{0:f}", Convert.ToDouble(txtamount.Text) * Convert.ToDouble(dtsdr.Rows[0]["DP"].ToString()));

                        myrow["totalBV"] = string.Format("{0:f}", Convert.ToDouble(txtamount.Text) * Convert.ToDouble(dtsdr.Rows[0]["bv"].ToString()));
                        myrow["bv"] = string.Format("{0:f}", Convert.ToDouble(dtsdr.Rows[0]["bv"].ToString()));
                        if (Convert.ToInt32(dtsdr.Rows[0]["Shiptype"].ToString()) == 0)
                        {
                            myrow["HandlingCost"] = string.Format("{0:f}", dtsdr.Rows[0]["handlingcost"]);
                        }
                        else
                        {
                            myrow["HandlingCost"] = string.Format("{0:f}", Convert.ToInt32(0));
                        }

                        dt.Rows.Add(myrow);
                        dt.AcceptChanges();
                        Session["Data"] = dt;
                    }

                    Cart_Rep.DataSource = dt;
                    Cart_Rep.DataBind();
                }
            }
            else
            {
                string Query = "";
                if (Session["billOn"].ToString() == "2" || Session["billOn"].ToString() == "0")
                    Query = "select pm.pid,pm.pname,pm.bv,pm.handlingcost,Shiptype=0,dp=pm.dp,pm.mrp,pim.imgurl,c.categoryid,categoryname=(select categoryname from category where categoryid=c.categoryid) from category_product c,product_master pm,productimage_master pim where c.categoryid=" + Convert.ToInt32(ViewState["categoryid"]) + " and pm.pid=" + productid + " and c.pid=pm.pid and pm.pid=pim.pid and pim.defaultimg=1 order by pm.pid";
                else
                    Query = "select pm.pid,pm.pname,pm.bv,pm.handlingcost,Shiptype=0,pm.dp,pm.mrp,pim.imgurl,c.categoryid,categoryname=(select categoryname from category where categoryid=c.categoryid) from category_product c,product_master pm,productimage_master pim where c.categoryid=" + Convert.ToInt32(ViewState["categoryid"]) + " and pm.pid=" + productid + " and c.pid=pm.pid and pm.pid=pim.pid and pim.defaultimg=1 order by pm.pid";
                DataTable dtsdr = objDUT.GetDataTable(Query);

                DataRow myrow = dt.NewRow();

                if (dtsdr.Rows.Count > 0)
                {
                    Session["i"] = (int)Session["i"] + 1;
                    int j = (int)Session["i"];
                    myrow["SNo"] = j;
                    myrow["ImageUrl"] = dtsdr.Rows[0]["imgurl"].ToString();
                    myrow["categoryid"] = dtsdr.Rows[0]["categoryid"].ToString();
                    myrow["categoryname"] = dtsdr.Rows[0]["categoryname"].ToString();
                    myrow["pid"] = dtsdr.Rows[0]["pid"].ToString();
                    myrow["productname"] = dtsdr.Rows[0]["pname"].ToString();
                    myrow["Qty"] = txtamount.Text;
                    myrow["MRP"] = string.Format("{0:f}", dtsdr.Rows[0]["MRP"]);
                    myrow["DP"] = string.Format("{0:f}", dtsdr.Rows[0]["DP"]);

                    myrow["Amount"] = string.Format("{0:f}", Convert.ToDouble(txtamount.Text) * Convert.ToDouble(dtsdr.Rows[0]["DP"].ToString()));

                    myrow["totalBV"] = string.Format("{0:f}", Convert.ToDouble(txtamount.Text) * Convert.ToDouble(dtsdr.Rows[0]["bv"].ToString()));
                    myrow["bv"] = string.Format("{0:f}", Convert.ToDouble(dtsdr.Rows[0]["bv"].ToString()));
                    if (Convert.ToInt32(dtsdr.Rows[0]["Shiptype"].ToString()) == 0)
                    {
                        myrow["HandlingCost"] = string.Format("{0:f}", dtsdr.Rows[0]["handlingcost"]);
                    }
                    else
                    {
                        myrow["HandlingCost"] = string.Format("{0:f}", Convert.ToInt32(0));
                    }
                    dt.Rows.Add(myrow);
                    dt.AcceptChanges();
                    Session["Data"] = dt;
                }
                Cart_Rep.DataSource = dt;
                Cart_Rep.DataBind();
            }
        }
        showtable();
    }
    protected void Button1_Click(object sender, EventArgs e)
    {

    }

    protected void txtamount_TextChanged(object sender, EventArgs e)
    {
        if (txtamount.Text == "")
        {
            txtamount.Text = "0";
        }
        txtamount.BackColor = System.Drawing.Color.White;
        if (Convert.ToInt32(txtamount.Text) > 0)
        {
            int avaible = getSellerData.getInventory(Convert.ToInt32(ViewState["BRID"].ToString()), Convert.ToInt32(ViewState["productid"].ToString()), "QuantityInStock");
            //if (avaible < Convert.ToInt32(txtamount.Text))
            //{
            //    Div11.Visible = true;
            //    Button1.Enabled = false;
            //    txtamount.Focus();
            //    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "GenPopUp2();", true);
            //    txtamount.BackColor = System.Drawing.Color.LightPink;
            //    Label6.Text = "Quantity Out Of Stock !!";
            //    return;
            //}
            //else
            //{
                txtamount.BackColor = System.Drawing.Color.White;
                Button1.Enabled = true;
                Div11.Visible = false;
            //}
        }
        else
        {
            Div11.Visible = true;
            Button1.Enabled = false;
            Label6.Text = "Enter Quantity!!";
            txtamount.Focus();
            return;
        }
    }

    protected void txt_Rep_TextChanged(object sender, EventArgs e)
    {
        showtable();
    }

    protected void Cart_Rep_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "del")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            // lblAddtolist.Text = "data has been deleted!!";
            DataTable dt = (DataTable)Session["Data"];
            dt.Rows[i].Delete();
            dt.AcceptChanges();
            Session["i"] = (int)Session["i"] - 1;
            Session["data"] = dt;
            if (dt.Rows.Count > 0)
            {
                Cart_Rep.DataSource = dt;
                Cart_Rep.DataBind();
            }
            else
            {
                Cart_Rep.DataSource = null;
                Cart_Rep.DataBind();
                Session["data"] = null;
            }
        }
        showtable();
    }
    protected DateTime DateFormat1(string str)
    {
        string[] str1;
        str1 = str.Split('/', '-', ',', '.');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }
    protected void Btn_BankPay_Click(object sender, EventArgs e)
    {
        
        string payMode = "", walletType = "-1";

        txtaddressS.Text = txtaddress.Text;
        ddlcityS.Text = ddlcity.Text;
        txtpincodeS.Text = txtpincode.Text;
        txtmobileS.Text = txtmobileno.Text;

        if (txtaddress.Text == "")
        {
            Div1message.Visible = true;
            txtaddressS.Focus();
            lblmessage.Text = "Enter address !!";
            return;
        }
        if (ddlstate.SelectedIndex == 0)
        {
            Div1message.Visible = true;
            ddlcityS.Focus();
            lblmessage.Text = "Select State !!";
            return;
        }
        if (ddlcity.Text == "")
        {
            Div1message.Visible = true;
            ddlcityS.Focus();
            lblmessage.Text = "Enter city !!";
            return;
        }
        if (txtpincode.Text == "")
        {
            Div1message.Visible = true;
            txtpincodeS.Focus();
            lblmessage.Text = "Enter Pin Code !!";
            return;
        }
        if (txtmobileno.Text == "")
        {
            Div1message.Visible = true;
            txtmobileS.Focus();
            lblmessage.Text = "Enter mobile !!";
            return;
        }
        if (rbdradio.SelectedIndex==1 && ddlstockpoint.SelectedIndex==0)
        {
            Div22.Visible = true;
            Label10.Text = "Select Pickup Center";
            return;
        }



        if (DdlPaymode.SelectedValue == "0")
        {
            Div22.Visible = true;
            Label10.Text = "select Payment Mode !!";
            return;
        }


        if (DdlPaymode.SelectedValue == "eWallet")
        {

            payMode = "eWallet"; walletType = "0";

            string balance = String.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"].ToString()), Convert.ToInt32(walletType)));
            if (Convert.ToDecimal(txtamount1.Text) > Convert.ToDecimal(balance))
            {
                Div22.Visible = true;
                Label10.Text = "Insufficient balance in your account !!";
                Label10.Visible = true;
                Btn_BankPay.Enabled = false;
                return;
            }
            else
            {
                if (txtpaymentdate.Text == "")
                {
                    Div22.Visible = true;
                    txtpaymentdate.Focus();
                    Label10.Text = "Enter Payment Date !!";
                    return;
                }
                if (txtremark.Text == "")
                {
                    Div22.Visible = true;
                    txtremark.Focus();
                    Label10.Text = "Enter Remark !!";
                    return;
                }
            }
        }
        else if (DdlPaymode.SelectedValue == "eWallet4")
        {
            if (ddlstockpoint.SelectedIndex > 0)
            {
                Div22.Visible = true;
                Label10.Text = "You cannot pay with Wallet when shipping mode is Pickup Center";
                return;
            }

            payMode = "eWallet"; walletType = "3";
            string balance = String.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"].ToString()), Convert.ToInt32(walletType)));
            
            if (Convert.ToDecimal(txtamount1.Text) > Convert.ToDecimal(balance))
            {
                Div22.Visible = true;
                Label10.Text = "Insufficient balance in your account !!";
                Label10.Visible = true;
                Btn_BankPay.Enabled = false;
                return;
            }
            else
            {
                if (txtpaymentdate.Text == "")
                {
                    Div22.Visible = true;
                    txtpaymentdate.Focus();
                    Label10.Text = "Enter Payment Date !!";
                    return;
                }
                if (txtremark.Text == "")
                {
                    Div22.Visible = true;
                    txtremark.Focus();
                    Label10.Text = "Enter Remark !!";
                    return;
                }
            }
        }
        else if (DdlPaymode.SelectedValue == "Cash")
        {
            payMode = "Cash"; walletType = "-1";
            Div25.Visible = false;
            //if (ddlstockpoint.SelectedIndex == 0)
            //{
            //    Div22.Visible = true;
            //    ddlstockpoint.Focus();
            //    Label10.Text = "Select Pick-up Center !!";
            //    return;
            //}

        }
        else if (DdlPaymode.SelectedValue == "BankTransfer")
        {
            payMode = DdlPaymode.SelectedValue; walletType = "-1";

            if (txtbankdetails.Text == "")
            {
                Div22.Visible = true;
                txtbankdetails.Focus();
                Label10.Text = "Enter Bank Name !!";
                return;
            }
            if (txtpaymentdate.Text == "")
            {
                Div22.Visible = true;
                txtpaymentdate.Focus();
                Label10.Text = "Enter Payment Date !!";
                return;
            }
            if (txtremark.Text == "")
            {
                Div22.Visible = true;
                txtremark.Focus();
                Label10.Text = "Enter Remark !!";
                return;
            }
        }
        else if(DdlPaymode.SelectedValue== "Online") {
            payMode = "Online";
            walletType = "-1";
        }
        int OrderSaveResult = 0;
        int totalquantity1 = 0;
        double totalbv = 0;

        foreach (RepeaterItem item in Cart_Rep.Items)
        {
            Product product = new Product();
            TextBox txt_Rep_Quantity = item.FindControl("txt_Rep_Quantity") as TextBox;
            Label lblbv = item.FindControl("lblbv") as Label;
            Label lblmrp = item.FindControl("lblmrp") as Label;
            Label lblDP = item.FindControl("lblDP") as Label;
            
            Label lblamount = item.FindControl("lblamount") as Label;
            totalquantity1 = totalquantity1 + Convert.ToInt32(txt_Rep_Quantity.Text);
            totalbv = totalbv + Convert.ToDouble(lblbv.Text);
            HiddenField hfcategoryid = item.FindControl("hfcategoryid") as HiddenField;
            HiddenField hfproductid = item.FindControl("hfproductid") as HiddenField;
            HiddenField hfhandlingcost = item.FindControl("hfhandlingcost") as HiddenField;
            if (Convert.ToInt32(txt_Rep_Quantity.Text.Trim()) != 0)
            {
                int checkInv = 0;
                if (checkInv == 1)
                {
                    long avaible = getSellerData.getInventory(Convert.ToInt32(ViewState["BRID"].ToString()), Convert.ToInt32(hfproductid.Value), "QuantityInStock");
                    if (avaible < Convert.ToInt64(txt_Rep_Quantity.Text))
                    {
                        txt_Rep_Quantity.Focus();
                        txt_Rep_Quantity.BackColor = System.Drawing.Color.LightPink;
                        ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "GenPopUp2();", true);
                        lblmessage.Text = "Qty. Out Of Stock !!";
                        return;
                    }
                }
                product.categoryid = Convert.ToInt32(hfcategoryid.Value);
                product.productid = Convert.ToInt32(hfproductid.Value);
                product.Quantity = Convert.ToInt32(txt_Rep_Quantity.Text);
                product.MRP = Convert.ToDouble(lblmrp.Text);
                product.DP = Convert.ToDouble(lblDP.Text);
                product.Amount = Convert.ToDouble(lblamount.Text);
                product.BV = Convert.ToDouble(lblbv.Text);
                product.sc = Convert.ToDouble(lblbv.Text);
                DataRow dr1 = dt1.NewRow();
                dr1["categoryid"] = Convert.ToInt32(hfcategoryid.Value);
                dr1["productid"] = Convert.ToInt32(hfproductid.Value);
                dr1["Quantity"] = Convert.ToInt32(txt_Rep_Quantity.Text);
                dr1["MRP"] = Convert.ToDouble(lblmrp.Text);
                dr1["DP"] = Convert.ToDouble(lblDP.Text);
                dr1["Amount"] = Convert.ToDouble(lblamount.Text);
                dr1["BV"] = Convert.ToDouble(lblbv.Text);
                dr1["sc"] = Convert.ToDouble(hfhandlingcost.Value);
                dt1.Rows.Add(dr1);
                dt1.AcceptChanges();
            }
            //Response.Write(product.MRP);
            productList1.Add(product);
        }
        
        DateTime paydate = DateTime.UtcNow;// DateFormat1(txtpaymentdate.Text);
        ViewState["totalquantity1"] = totalquantity1;
        ViewState["totalbv"] = string.Format("{0:f}", Math.Ceiling(totalbv));
        HttpRequest request = base.Request;
        string ipaddress = request.UserHostAddress;
        decimal shippingamt = Convert.ToDecimal(ViewState["shipping"]);

        
        try
        {
            if (ddlstockpoint.SelectedIndex > 0)
            {
                ViewState["BRID"] = ddlstockpoint.SelectedValue;
            }


            OrderSaveResult = objproductsave.SaveProductInformation(productList1, Convert.ToInt64(Session["MaxReg"].ToString()),  // REG NO
                     Convert.ToDecimal(string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()))), // totalAmount
                     Convert.ToDecimal(string.Format("{0:f}", Convert.ToDouble(ViewState["totalDP"].ToString()))), // totalDP
                     payMode, // payMode
                     txtrefno.Text, // refNo
                     txtbankdetails.Text, // bankName
                     0, // orderStatus
                     0, // paymentStatus
                     ipaddress, // IPAddress
                     Convert.ToDecimal(ViewState["totalbv"]), // totalbv
                     Convert.ToInt32(ViewState["totalquantity1"]), // totalquantity1
                     Convert.ToDecimal(lblshipcharge.Text),// ,
                     Convert.ToInt32(ViewState["BRID"]),  // brid
                     ddlstateS.SelectedItem.Text, // ostate
                     ddlcityS.Text, // ocity
                     txtaddressS.Text, // address
                     txtmobileS.Text, // phone
                     rbdradio.SelectedValue, // BranchName,
                     "", //BranchCode,
                     "", //AccountNo,
                     "", //IFSCCode,
                     "", //BankAddress, 
                     walletType, //cardType, 
                     "", //cardNo,
                     txtremark.Text, //NameonCard, 
                     "", //ValidTo, 
                     "", //cvvNo, 
                     "127.0.0.1",//receiveIP,
                     Convert.ToInt32(0),
                     "",//District
                     txtpincodeS.Text,//ShipPinno
                     txtemailS.Text, paydate,//Shipemail,
                     Convert.ToDecimal(0),
                     Convert.ToDecimal(0),
                     Convert.ToDecimal(lblvatamtrate.Text),
                     Convert.ToDecimal(lblvatamt.Text), 0
                     );
        }
        catch(Exception ex) {
            Response.Write(ex.Message);
        }
        if (OrderSaveResult > 0)
        {
            Div13.Visible = false;
            if (DdlPaymode.SelectedValue != "Online")
            {
                DataTable dt = objDUT.GetDataTable("Select (isnull(title,'')+' '+Fname+' '+ isnull(lname,'')) as name,p.orderno , p.totalbv,  M.MOBILE from member_master M, product_order P where  M.regno=P.regno  and P.mpoid='" + OrderSaveResult + "'");
                string msg = "Dear " + dt.Rows[0]["NAME"].ToString() + ", we recieved your order. your order no: " + dt.Rows[0]["orderno"].ToString() + " and TotalBV:" + string.Format("{0:f}", dt.Rows[0]["totalbv"]) + " Regards";
                string mob = dt.Rows[0]["mobile"].ToString();
               // SMS SMS = new SMS();
                // SMS.SendSMS(mob, msg);
                Btn_BankPay.Enabled = false;
                Session.Remove("Data");
                Div10.Visible = true;
                Response.Redirect("Message.aspx");

             }
            else
            {
                //Btn_BankPay.Enabled = false;
                //Session["Mpoid"] = OrderSaveResult.ToString();
                //Div13.Visible = true;
                //Label7.Text = "You have ordered successfully !!";

                //onlinepayment();
                Session["VMaxReg"] = Session["MaxReg"].ToString();
                Session["totalBalance"] = ViewState["totalBalance"].ToString();
                Session["mpoid"] = objDUT.GetScalar("select max(mpoid) from product_order where regno='"+ Session["MaxReg"].ToString() + "'").ToString();

                //Response.Redirect("../Payment/PayU/Payrequest.aspx?id=P");
                Response.Redirect("../Payment/BillDesk/PayRequest.aspx");


            }
            

        }
        else if (OrderSaveResult == -1)
        {
            Div13.Visible = true;
            Label7.Text = "You can't submit same order try after sometime !!";
        }
        else if (OrderSaveResult == -2)
        {
            Div13.Visible = true;
            Label7.Text = "Sorry, you are not activated member please contact to admin !!";
        }
        else
        {
            Div13.Visible = true;
            Label7.Text = "Please Try Again !!";
        }


    }
    protected void Cart_Rep_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Image image1 = (Image)e.Item.FindControl("image1");
            HiddenField hfpid = (HiddenField)e.Item.FindControl("hfproductid");
            image1.ImageUrl = objDUT.GetScalar("select imgurl from productimage_master where pid=" + hfpid.Value + " and defaultimg=1").ToString();

        }
    }
    protected void btemailverifycation_Click(object sender, EventArgs e)
    {
        if (txtcode.Text == "")
        {
            Div1message.Visible = true;
            lblmessage.Text = "Enter verification code !";
            txtcode.Focus();
            return;
        }
        else
        {
            string query = "select top (1) code from tmpedit_master where  emailid='" + txtverifyemail.Text.Trim() + "' and usestatus=0 and edittype=2 order by id desc";
            string code = Convert.ToString(objDUT.GetScalar(query));
            if (code == txtcode.Text)
            {
                int result = objDUT.ExecuteSql("update tmpedit_master set usestatus=1 where usestatus=0 and edittype=2 and code=" + code + " and   emailid='" + txtverifyemail.Text.Trim() + "'");
                //// Insert Into Member_account as a log Amount (CRDB=debit)---
                SqlParameter[] param = new SqlParameter[3];
                param[0] = new SqlParameter("@refregno", SqlDbType.BigInt);
                param[0].Value = Convert.ToInt64(Session["MaxReg"].ToString());
                param[1] = new SqlParameter("@intResult", SqlDbType.Int);
                param[1].Direction = ParameterDirection.Output;
                param[2] = new SqlParameter("@amount", SqlDbType.Money);
                param[2].Value = Convert.ToDecimal(txtamount1.Text);
                int res = objDUT.ExecuteSqlSP(param, "Insert_MCD");
                Btn_BankPay.Visible = true;
                btemailverifycation.Visible = false;
            }
            else
            {
                Div1message.Visible = true;
                lblmessage.Text = "Invalid Code !";
                txtcode.Focus();
                return;
            }
        }
    }
    protected void tbsent_Click(object sender, EventArgs e)
    {
        if (txtverifyemail.Text == "")
        {
            Div1message.Visible = true;
            lblmessage.Text = "Enter verification Email !";
            txtverifyemail.Focus();
            return;
        }
        else
        {
            String mail = txtverifyemail.Text;
            string expression = @"^[a-z][a-z|0-9|]*([_][a-z|0-9]+)*([.][a-z|" + @"0-9]+([_][a-z|0-9]+)*)?@[a-z][a-z|0-9|]*\.([a-z]" + @"[a-z|0-9]*(\.[a-z][a-z|0-9]*)?)$";

            Match match = Regex.Match(mail, expression, RegexOptions.IgnoreCase);
            if (match.Success)
            { }
            else
            {
                Div1message.Visible = true;
                lblmessage.Text = "Enter valid Email !";
                txtverifyemail.Focus();
                return;
            }

            string editdetail = "usp_verifyCode";
            SqlParameter[] arrParam = new SqlParameter[3];

            arrParam[0] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            arrParam[0].Direction = ParameterDirection.Output;

            arrParam[1] = new SqlParameter("@accHolder", SqlDbType.VarChar, 50);
            arrParam[1].Value = "";

            arrParam[2] = new SqlParameter("@emailid", SqlDbType.VarChar, 100);
            arrParam[2].Value = txtverifyemail.Text.Trim();

            int intResult = objDUT.ExecuteSqlSP(arrParam, editdetail);
            if (intResult == 1)
            {


                divtxtverification.Visible = true;
                Divsentmail.Visible = true;
                lblsentemail.Text = "Please Enter verification code sent to your email !";
                sendEmail();
                divtxtverification.Visible = true;
                // btemailverifycation.Visible = true;
                tbsent.Visible = false;
            }
            else
            {
                Div1message.Visible = true;
                lblmessage.Text = "Error !";
            }

        }

    }
    private void sendEmail()
    {

        string fName;
        try
        {
            fName = (objDUT.GetScalar("select  Loginid from member_master where regno=" + Session["MaxReg"])).ToString();
            string query = "select top (1) code from tmpedit_master where usestatus=0 and edittype=2 and emailid='" + txtverifyemail.Text.Trim() + "'";
            string code = Convert.ToString(objDUT.GetScalar(query));
            ViewState["code"] = code;
            String ToEmail = txtverifyemail.Text;
            String SBody;
            SBody = "<table align='center' border='0' cellpadding='0' font-family: Calibri; cellspacing='5' style='width: 100%; color: black; background-color: #ffffff; border: #484848 solid 1px; color:#000000; font-size: 10pt; text-align:justify;'>";
            SBody += "<tr style='width: 100%; background-color:#fffff;'><td align='left' style=' padding:5px 5px 5px 5px; font-size: small;color: #ffffff;font-weight: bold;' valign='top' colspan='3' >";
            SBody += "<img ID='Image1' width='100px' height='50px' src='http://myThe Healthius Lifesciences.in//img/logo.png'/><hr style=' weight:4px; height:2 px;color:Aliceblue;' />";
            SBody += "</td></tr>";
            SBody += "<tr><td colspan='3' align='Left'><br></td></tr>";
            SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' >Dear " + fName + ",<br><br></td></tr>";
            SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Your verification code is: " + code + ".<br><br>";
            SBody += "</td></tr>";
            SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' ><br>Regards.<br></td></tr>";
            SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' ><br> KJ Life Healthcare Pvt. Ltd. <br><br></td></tr>";
            SBody += "Note: Please do not reply to this email as it is system generated and responses to this mail box are not monitored.<br><br>";
            SBody += "Disclaimer: This message contains confidential or piviledged information. If you are not the addressee, please return the message to its sender and delete it from your inbox/folder.<br><br>";
            SBody += "</td></tr>";
            SBody += "</table>";

            //--------------New Code
            System.Net.Mail.MailMessage Email;
            Email = new System.Net.Mail.MailMessage("noreply@mydivinenoni.in", ToEmail);
            Email.IsBodyHtml = true;
            Email.Subject = "OTP for Payment Verification";
            Email.Priority = System.Net.Mail.MailPriority.High;
            //    System.Net.Mail.MailAddress ad = new MailAddress("devendra@alpssoftech.com");
            //    Email.Bcc.Add(ad);
            Email.Body = SBody;

            System.Net.NetworkCredential webmail = new System.Net.NetworkCredential("noreply@mydivinenoni.in", "no123098");
            System.Net.Mail.SmtpClient ms = new SmtpClient("mail.mydivinenoni.in");
            ms.Credentials = webmail;
            ms.Send(Email);


        }
        catch (Exception ex)
        {
            Response.Write(ex.Message);
        }
    }
    private void showtable()
    {
        double totalamount = 0;
        double handlingcost = 0;
        double totalbv = 0;
        double totaldp = 0;
        ViewState["totalBalance"] = null;
        ViewState["totalBV"] = null;
        ViewState["totalDP"] = null;
        if (Cart_Rep.Items.Count > 0)
        {
            foreach (RepeaterItem item in Cart_Rep.Items)
            {
                if (item.ItemType == ListItemType.Item || item.ItemType == ListItemType.AlternatingItem)
                {
                    HiddenField hfcategoryid = (HiddenField)item.FindControl("hfcategoryid");
                    HiddenField hfproductid = (HiddenField)item.FindControl("hfproductid");
                    HiddenField hfhandlingcost = (HiddenField)item.FindControl("hfhandlingcost");
                    HiddenField hfbv = (HiddenField)item.FindControl("hfbv");
                    Label lblmrp = (Label)item.FindControl("lblmrp");
                    
                    TextBox txtqty = (TextBox)item.FindControl("txt_Rep_Quantity");
                    Label lblamount = (Label)item.FindControl("lblamount");
                    Label lblbv = (Label)item.FindControl("lblbv");
                    Label lbldp = (Label)item.FindControl("lblDP");
                    if (txtqty.Text == "")
                    {
                        txtqty.Text = "0";
                    }

                    int checkInv = 0;
                    if (checkInv == 1)
                    {
                        long avaible = getSellerData.getInventory(Convert.ToInt32(ViewState["BRID"].ToString()), Convert.ToInt32(hfproductid.Value), "QuantityInStock");
                        if (avaible < Convert.ToInt64(txtqty.Text))
                        {
                            ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "GenPopUp2();", true);
                            Div12.Visible = true;
                            btupdate.Disabled = true;
                            btnpayment.Enabled = false;
                            txtqty.Focus();
                            txtqty.BackColor = System.Drawing.Color.LightPink;
                            Label4.Text = "Quantity Out Of Stock !!";
                            return;
                        }
                        else
                        {
                            btupdate.Disabled = false;
                            txtqty.BackColor = System.Drawing.Color.White;
                            btnpayment.Enabled = true;
                            Div12.Visible = false;
                        }
                    }
                    double billcheck = Convert.ToDouble(objDUT.GetScalar("select bill_msg from bill_master where active=1"));
                    double billBV = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(totalbv),0) from product_order where status=1 and regno=" + Session["MaxReg"] + ""));
                    if (billcheck > billBV)
                    {
                        lblamount.Text = string.Format("{0:f}", Convert.ToDouble(lbldp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    }
                    else
                    {
                        lblamount.Text = string.Format("{0:f}", Convert.ToDouble(lbldp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    }
                    double actualbv = Convert.ToDouble(Convert.ToDouble(txtqty.Text) * Convert.ToDouble(hfbv.Value));
                    lblbv.Text = actualbv.ToString();
                    if (totalamount == 0)
                    {
                        totalamount = Convert.ToDouble(lblamount.Text.Trim());
                    }
                    else
                    {
                        totalamount = totalamount + Convert.ToDouble(lblamount.Text.Trim());
                    }
                    if (totalbv == 0)
                    {
                        totalbv = Convert.ToDouble(lblbv.Text);
                    }
                    else
                    {
                        totalbv = totalbv + Convert.ToDouble(lblbv.Text);
                    }
                    if (totaldp == 0)
                    {
                        totaldp = Convert.ToDouble(lbldp.Text) * Convert.ToDouble(txtqty.Text.Trim());
                    }
                    else
                    {
                        totaldp = totaldp + (Convert.ToDouble(lbldp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    }
                    //if (handlingcost == 0)
                    //{
                    //    handlingcost = Convert.ToDouble(hfhandlingcost.Value);
                    //}
                    //else
                    //{
                    handlingcost = Convert.ToDouble(objDUT.GetScalar("Select cost from Shippingcost_master where active=1").ToString());
                    //}
                }
                ViewState["totalBalance"] = (totalamount).ToString();
                ViewState["totalBV"] = (totalbv).ToString();
                ViewState["totalDP"] = (totaldp).ToString();

                lblTotal.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()));
                if (Convert.ToDecimal(lblDisPer.Text) > 0)
                {
                    Double t = 0, dp = 0, di = 0;
                    t = Convert.ToDouble(lblTotal.Text);
                    dp = Convert.ToDouble(lblDisPer.Text);
                    di = ((t * dp) / 100);
                    lblDiscount.Text = string.Format("{0:f}", di);
                }
                else {
                    lblDiscount.Text = string.Format("{0:f}", 0);
                }

                lblsubtotal.Text = string.Format("{0:f}", (Convert.ToDouble(ViewState["totalBalance"].ToString())- Convert.ToDouble(lblDiscount.Text)));

                handlingcost = Convert.ToDouble(objDUT.GetScalar("Select cost from Shippingcost_master where active=1").ToString());

                if (rbdradio.SelectedValue == "0")
                {
                    lblshipcharge.Text = string.Format("{0:f}", Convert.ToDouble(handlingcost));
                }
                else
                {
                    lblshipcharge.Text = "0.00";
                }
                lbl_Grandtotal.Text = string.Format("{0:f}", Convert.ToDouble(lblsubtotal.Text) + Convert.ToDouble(lblshipcharge.Text));
                txtamount1.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()) + Convert.ToDouble(lblshipcharge.Text));
                ViewState["totalBalance"] = Convert.ToDouble(lbl_Grandtotal.Text).ToString();
                ViewState["totalDP"] = Convert.ToDouble(ViewState["totalDP"]).ToString();
                Label5.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBV"].ToString()));
            }
        }
        else
        {
            lblTotal.Text = "0.00";
            lblDiscount.Text = "0.00";
            lblsubtotal.Text = "0.00";
            lbl_Grandtotal.Text = "0.00";
            Label5.Text = "0.00";
            Div11.Visible = true;
            Label6.Text = "Please add atleast one item in your cart !!";
        }
        divbillto.Visible = false;
        divshipto.Visible = false;
        divshipping.Visible = false;

    }
    private void showtable1()
    {
        double totalamount = 0;
        double handlingcost = 0;
        double totalbv = 0;
        double totaldp = 0;
        ViewState["totalBalance"] = null;
        ViewState["totalBV"] = null;
        ViewState["totalDP"] = null;
        if (Cart_Rep.Items.Count > 0)
        {
            foreach (RepeaterItem item in Cart_Rep.Items)
            {
                if (item.ItemType == ListItemType.Item || item.ItemType == ListItemType.AlternatingItem)
                {
                    HiddenField hfcategoryid = (HiddenField)item.FindControl("hfcategoryid");
                    HiddenField hfproductid = (HiddenField)item.FindControl("hfproductid");
                    HiddenField hfhandlingcost = (HiddenField)item.FindControl("hfhandlingcost");
                    HiddenField hfbv = (HiddenField)item.FindControl("hfbv");
                    Label lblmrp = (Label)item.FindControl("lblmrp");
                    TextBox txtqty = (TextBox)item.FindControl("txt_Rep_Quantity");
                    Label lblamount = (Label)item.FindControl("lblamount");
                    Label lblbv = (Label)item.FindControl("lblbv");
                    Label lbldp = (Label)item.FindControl("lblDP");
                    if (txtqty.Text == "")
                    {
                        txtqty.Text = "0";
                    }
                    //long avaible = getSellerData.getInventory(Convert.ToInt32(ViewState["BRID"].ToString()), Convert.ToInt32(hfproductid.Value), "QuantityInStock");
                    //if (avaible < Convert.ToInt64(txtqty.Text))
                    //{
                    //    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "GenPopUp2();", true);
                    //    Div12.Visible = true;
                    //    btupdate.Disabled = true;
                    //    btnpayment.Enabled = false;
                    //    txtqty.Focus();
                    //    txtqty.BackColor = System.Drawing.Color.LightPink;
                    //    Label4.Text = "Quantity Out Of Stock !!";
                    //    return;
                    //}
                    //else
                    //{
                        btupdate.Disabled = false;
                        txtqty.BackColor = System.Drawing.Color.White;
                        btnpayment.Enabled = true;
                        Div12.Visible = false;
                    //}
                    double billcheck = Convert.ToDouble(objDUT.GetScalar("select bill_msg from bill_master where active=1"));
                    double billBV = Convert.ToDouble(objDUT.GetScalar("select isnull(sum(totalbv),0) from product_order where status=1 and regno=" + Session["MaxReg"] + ""));
                    if (billcheck > billBV)
                    {
                        lblamount.Text = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    }
                    else
                    {
                        lblamount.Text = string.Format("{0:f}", Convert.ToDouble(lbldp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    }
                    double actualbv = Convert.ToDouble(Convert.ToDouble(txtqty.Text) * Convert.ToDouble(hfbv.Value));
                    lblbv.Text = actualbv.ToString();
                    if (totalamount == 0)
                    {
                        totalamount = Convert.ToDouble(lblamount.Text.Trim());
                    }
                    else
                    {
                        totalamount = totalamount + Convert.ToDouble(lblamount.Text.Trim());
                    }
                    if (totalbv == 0)
                    {
                        totalbv = Convert.ToDouble(lblbv.Text);
                    }
                    else
                    {
                        totalbv = totalbv + Convert.ToDouble(lblbv.Text);
                    }
                    if (totaldp == 0)
                    {
                        totaldp = Convert.ToDouble(lbldp.Text) * Convert.ToDouble(txtqty.Text.Trim());
                    }
                    else
                    {
                        totaldp = totaldp + (Convert.ToDouble(lbldp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    }

                    handlingcost = Convert.ToDouble(objDUT.GetScalar("Select cost from Shippingcost_master where active=1").ToString());
                    //if (handlingcost == 0)
                    //{
                    //    handlingcost = Convert.ToDouble(hfhandlingcost.Value);
                    //}
                    //else
                    //{
                    //    handlingcost = handlingcost + Convert.ToDouble(hfhandlingcost.Value);
                    //}
                }
                ViewState["totalBalance"] = (totalamount).ToString();
                ViewState["totalBV"] = (totalbv).ToString();
                ViewState["totalDP"] = (totaldp).ToString();

                lblTotal.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()));
                if (Convert.ToDecimal(lblDisPer.Text) > 0)
                {
                    Double t = 0, dp = 0, di = 0;
                    t = Convert.ToDouble(lblTotal.Text);
                    dp = Convert.ToDouble(lblDisPer.Text);
                    di = ((t * dp) / 100);
                    lblDiscount.Text = string.Format("{0:f}", di);
                }
                else
                {
                    lblDiscount.Text = string.Format("{0:f}", 0);
                }

                lblsubtotal.Text = string.Format("{0:f}", (Convert.ToDouble(ViewState["totalBalance"].ToString()) - Convert.ToDouble(lblDiscount.Text)));





                //lblsubtotal.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()));
                if (rbdradio.SelectedValue == "0")
                {
                    lblshipcharge.Text = string.Format("{0:f}", Convert.ToDouble(handlingcost));
                }
                else
                {
                    lblshipcharge.Text = "0.00";
                }
                lbl_Grandtotal.Text = string.Format("{0:f}", Convert.ToDouble(lblsubtotal.Text) + Convert.ToDouble(lblshipcharge.Text));
                txtamount1.Text = string.Format("{0:f}", Convert.ToDouble(lblsubtotal.Text) + Convert.ToDouble(lblshipcharge.Text));
                ViewState["totalBalance"] = Convert.ToDouble(lbl_Grandtotal.Text).ToString();
                ViewState["totalDP"] = Convert.ToDouble(ViewState["totalDP"]).ToString();
                Label5.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBV"].ToString()));
            }
        }
        else
        {
            lblsubtotal.Text = "0.00";
            lbl_Grandtotal.Text = "0.00";
            Label5.Text = "0.00";
            Div11.Visible = true;
            Label6.Text = "Please add atleast one item in your cart !!";
        }
        divbillto.Visible = true;
       // divshipto.Visible = true;
        divshipping.Visible = true;

    }
    protected void checktosameship_CheckedChanged(object sender, EventArgs e)
    {
        if (checktosameship.Checked == true)
        {
            bindmeberdetailsS();
        }
        else
        {
            txtmobileS.Text = "";
            txtpincodeS.Text = "";
            txtaddressS.Text = "";
        }
    }
    protected void DdlPaymode_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (DdlPaymode.SelectedIndex > 0)
        {
            Div25.Visible = true;
            Div26.Visible = true;
           // ddlstockpoint.Enabled = false;
            Btn_BankPay.Enabled = true;
            divRef.Visible = true;
            lblRef.Text = "Referenace No";
            txtrefno.Enabled = true;
            if (DdlPaymode.SelectedValue == "eWallet")
            {
                string balance = String.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"].ToString()),0));
                lblRef.Text = "Balance";
                txtrefno.Text = balance;
                txtrefno.Enabled = false;
                if (Convert.ToDecimal(txtamount1.Text) > Convert.ToDecimal(balance))
                {
                    Div22.Visible = true;
                    Label10.Text = "Insufficient balance in your account !!";
                    Div25.Visible = false;
                    txtbankdetails.Text = "";
                    //txtrefno.Text = "";
                    txtremark.Text = "";
                    Btn_BankPay.Enabled = false;

                    return;
                }
                else
                {
                    txtbankdetails.Text = "";
                    txtbankdetails.Enabled = false;
                    txtrefno.Enabled = false;
                }
            }
            if (DdlPaymode.SelectedValue == "eWallet4")
            {
                //if (ddlstockpoint.SelectedIndex > 0)
                //{
                //    Div22.Visible = true;
                //    Label10.Text = "You cannot pay with Wallet when shipping mode is Pickup Center";
                //    return;
                //}

                //divRef.Visible = false;
                lblRef.Text = "Balance";
                
                string balance = String.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"].ToString()), 3));
                txtrefno.Text = balance;
                Response.Write(balance);
                if (Convert.ToDecimal(txtamount1.Text) > Convert.ToDecimal(balance))
                {
                    Div22.Visible = true;
                    Label10.Text = "Insufficient balance in your account !!";
                    Div25.Visible = false;
                    txtbankdetails.Text = "";
                    txtrefno.Text = "";
                    txtremark.Text = "";
                    Btn_BankPay.Enabled = false;

                    return;
                }
                else
                {
                    txtbankdetails.Text = "";
                    txtbankdetails.Enabled = false;
                    txtrefno.Enabled = false;
                }
            }
            else if (DdlPaymode.SelectedValue == "BankTransfer")
            {
                Div25.Visible = true;
                Div26.Visible = true;
                txtbankdetails.Text = "";
                txtrefno.Text = "";
                txtremark.Text = "";
                ddlstockpoint.Enabled = true;
                txtrefno.Enabled = true;
                txtbankdetails.Enabled = true;


            }

            else if (DdlPaymode.SelectedValue == "Cash")
            {
                divRef.Visible = false;
                Div25.Visible = false;
                Div26.Visible = false;
                txtbankdetails.Text = "";
                txtrefno.Text = "";
                txtremark.Text = "";
                txtpaymentdate.Text = "";
                txtremark.Text = "";

            }
            else if (DdlPaymode.SelectedValue == "Online")
            {
                divRef.Visible = false;
                Div25.Visible = false;
                Div26.Visible = false;
                txtbankdetails.Text = "";
                txtrefno.Text = "";
                txtremark.Text = "";
                txtpaymentdate.Text = "";
                txtremark.Text = "";

            }
            else
            {
                //txtrefno.Enabled = true;
                //txtbankdetails.Enabled = true;
                //s1.Visible = true;
                //Span2.Visible = true;
                divRef.Visible = true;
            }
        }
        else
        {

        }
    }

    protected void ddlstateS_SelectedIndexChanged(object sender, EventArgs e)
    {
        //if (ddlstateS.SelectedIndex > 0)
        //{
        //    binddistrictS(Convert.ToInt32(ddlstateS.SelectedValue));
        //}
    }
    protected void chkcheckbox_CheckedChanged(object sender, EventArgs e)
    {
        if (chkcheckbox.Checked == true)
        {
            txtaddress.Enabled = false;
            txtpincode.Enabled = false;
            txtemail.Enabled = false;
            txtmobileno.Enabled = false;
            ddlstate.Enabled = false;
            //ddlDsistrict.Enabled = false;
            //txtcountry.Enabled = false;
            ddlcity.Enabled = false;
            divshipto.Visible = false;
        }
        else
        {
            txtaddress.Enabled = true;
            txtpincode.Enabled = true;
            txtemail.Enabled = true;
            //ddlDsistrict.Enabled = true;
            txtmobileno.Enabled = true;
            ddlstate.Enabled = true;
            //txtcountry.Enabled = true;
            ddlcity.Enabled = true;
           // divshipto.Visible = true;
        }
    }

    protected void rbdradio_SelectedIndexChanged(object sender, EventArgs e)
    {



        Div21.Visible = false;
       // ddlstockpoint.Enabled = false;
        DdlPaymode.SelectedValue = "0";
        DdlPaymode.Enabled = true;
        Div25.Visible = false;
        Div26.Visible = false;
        divRef.Visible = true;
        ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "MyFun1", "getPendingdispatch();", true);


        if (rbdradio.SelectedValue == "2")
        {
            showtable1();
            DdlPaymode.Items.Add(new ListItem("Over the Counter", "COD"));
            DdlPaymode.SelectedValue = "COD";
            //DdlPaymode.Enabled = false;
            ddlstockpoint.Enabled = true;
            //divRef.Visible = false;
            Div21.Visible = true;
            Div25.Visible = true;
            Div26.Visible = true;
        }
        else
        {
            showtable1();
            DdlPaymode.Items.Remove(new ListItem("Over the Counter", "COD"));
            //ddlstockpoint.SelectedIndex = 0;
            Div25.Visible = true;
            Div26.Visible = true;
            Div21.Visible = false;
            //DdlPaymode.SelectedValue = "COD";
            //DdlPaymode.Enabled = false;
            //txtrefno.Text = "";
            //txtbankdetails.Text = "";
            //txtrefno.Enabled = false;
            //txtbankdetails.Enabled = false;
        }

    }
    protected void onlinepayment()
    {
        try
        {



            key.Value = ConfigurationManager.AppSettings["MERCHANT_KEY"];

            if (!IsPostBack)
            {
                //frmError.Visible = false; // error form
            }
            else
            {
                //frmError.Visible = true;
            }
            if (string.IsNullOrEmpty(Request.Form["hash"]))
            {
                //submit.Visible = true;
            }
            else
            {
                //submit.Visible = false;
            }

        }
        catch (Exception ex)
        {
            Response.Write("<span style='color:red'>" + ex.Message + "</span>");

        }
        try
        {

            string[] hashVarsSeq;
            string hash_string = string.Empty;


            if (string.IsNullOrEmpty(Request.Form["txnid"])) // generating txnid
            {
                Random rnd = new Random();
                string strHash = Generatehash512(rnd.ToString() + DateTime.Now);
                txnid1 = strHash.ToString().Substring(0, 20);

            }
            else
            {
                txnid1 = Request.Form["txnid"];
            }
            if (string.IsNullOrEmpty(Request.Form["hash"])) // generating hash value
            {
                //if (
                //    string.IsNullOrEmpty(ConfigurationManager.AppSettings["MERCHANT_KEY"]) ||
                //    string.IsNullOrEmpty(txnid1) ||
                //    string.IsNullOrEmpty(Request.Form["amount"]) ||
                //    string.IsNullOrEmpty(Request.Form["firstname"]) ||
                //    string.IsNullOrEmpty(Request.Form["email"]) ||
                //    string.IsNullOrEmpty(Request.Form["phone"]) ||
                //    string.IsNullOrEmpty(Request.Form["productinfo"]) ||
                //    string.IsNullOrEmpty(Request.Form["surl"]) ||
                //    string.IsNullOrEmpty(Request.Form["furl"]) 

                //    )
                //{
                //    //error

                //   // frmError.Visible = true;
                //    return;
                //}

                //else
                //{
                DataTable dtmem = objDUT.GetDataTable("select fname,lname,emailid,mobile,address,ocity,cid,ostate,pincode from member_master where regno=" + Session["MaxReg"] + "");
                if (dtmem.Rows.Count > 0)
                {  //frmError.Visible = false;
                    hashVarsSeq = ConfigurationManager.AppSettings["hashSequence"].Split('|'); // spliting hash sequence from config
                    hash_string = "";

                    foreach (string hash_var in hashVarsSeq)
                    {
                        if (hash_var == "key")
                        {
                            hash_string = hash_string + ConfigurationManager.AppSettings["MERCHANT_KEY"];
                            hash_string = hash_string + '|';
                        }
                        else if (hash_var == "txnid")
                        {
                            hash_string = hash_string + txnid1;
                            hash_string = hash_string + '|';
                        }
                        else if (hash_var == "amount")
                        {
                            hash_string = hash_string + Convert.ToDecimal(ViewState["totalBalance"].ToString()).ToString("g29");
                            hash_string = hash_string + '|';
                        }
                        else if (hash_var == "productinfo")
                        {
                            hash_string = hash_string + "Products";
                            hash_string = hash_string + '|';
                        }
                        else if (hash_var == "firstname")
                        {
                            hash_string = hash_string + dtmem.Rows[0]["fname"].ToString();
                            hash_string = hash_string + '|';
                        }
                        else if (hash_var == "email")
                        {
                            hash_string = hash_string + dtmem.Rows[0]["emailid"].ToString();
                            hash_string = hash_string + '|';
                        }
                        else
                        {

                            hash_string = hash_string + (Request.Form[hash_var] != null ? Request.Form[hash_var] : "");// isset if else
                            hash_string = hash_string + '|';
                        }
                    }

                    hash_string += ConfigurationManager.AppSettings["SALT"];// appending SALT

                    hash1 = Generatehash512(hash_string).ToLower();         //generating hash
                    int resultValues = Convert.ToInt32(objDUT.ExecuteSql("insert into paymentdetail_online (paymentuniqueID,ResponseCode,DateCreated,PaymentID,MerchantRefNo,Amount,Mode,BillingName,BillingAddress,BillingCity,BillingState,BillingPostalCode,BillingCountry,BillingPhone,BillingEmail,Description,IsFlagged,TransactionID,PaymentMethod) values('" + txnid1 + "',0,getdate(),0,'" + Session["MaxReg"].ToString() + "','" + Convert.ToDecimal(ViewState["totalBalance"].ToString()) + "','Online','" + dtmem.Rows[0]["fname"].ToString() + "','" + dtmem.Rows[0]["address"].ToString() + "','" + dtmem.Rows[0]["ocity"].ToString() + "','" + dtmem.Rows[0]["ostate"].ToString() + "','" + dtmem.Rows[0]["pincode"].ToString() + "','" + dtmem.Rows[0]["cid"].ToString() + "','" + dtmem.Rows[0]["mobile"].ToString() + "','" + dtmem.Rows[0]["emailid"].ToString() + "','',1,'','Online')").ToString());
                    action1 = ConfigurationManager.AppSettings["PAYU_BASE_URL"] + "/_payment";// setting URL

                    // }


                }

                else if (!string.IsNullOrEmpty(Request.Form["hash"]))
                {
                    hash1 = Request.Form["hash"];
                    action1 = ConfigurationManager.AppSettings["PAYU_BASE_URL"] + "/_payment";

                }



                if (!string.IsNullOrEmpty(hash1))
                {
                    hash.Value = hash1;
                    txnid.Value = txnid1;

                    System.Collections.Hashtable data = new System.Collections.Hashtable(); // adding values in gash table for data post
                    data.Add("hash", hash.Value);
                    data.Add("txnid", txnid.Value);
                    data.Add("key", key.Value);
                    string AmountForm = Convert.ToDecimal(ViewState["totalBalance"].ToString()).ToString("g29");// eliminating trailing zeros
                    //amount.Text = AmountForm;
                    data.Add("amount", AmountForm);
                    data.Add("firstname", dtmem.Rows[0]["fname"].ToString());
                    data.Add("email", dtmem.Rows[0]["emailid"].ToString());
                    data.Add("phone", dtmem.Rows[0]["mobile"].ToString());
                    data.Add("productinfo", "Products");
                    data.Add("surl", "http://202.71.146.149/noni/bom/ResponseHandling.aspx");
                    data.Add("furl", "http://202.71.146.149/noni/BOM/failure.aspx");
                    data.Add("lastname", dtmem.Rows[0]["lname"].ToString());
                    data.Add("curl", "");
                    data.Add("address1", dtmem.Rows[0]["address"].ToString());
                    data.Add("address2", "");
                    data.Add("city", dtmem.Rows[0]["ocity"].ToString());
                    data.Add("state", dtmem.Rows[0]["ostate"].ToString());
                    data.Add("country", objDUT.GetScalar("select countryname from country where cid=" + dtmem.Rows[0]["cid"].ToString() + "").ToString());
                    data.Add("zipcode", dtmem.Rows[0]["pincode"].ToString());
                    data.Add("udf1", "");
                    data.Add("udf2", "");
                    data.Add("udf3", "");
                    data.Add("udf4", "");
                    data.Add("udf5", "");
                    data.Add("pg", "");
                    string strForm = PreparePOSTForm(action1, data);
                    Page.Controls.Add(new LiteralControl(strForm));

                }

                else
                {
                    //no hash

                }
            }

        }

        catch (Exception ex)
        {
            Response.Write("<span style='color:red'>" + ex.Message + "</span>");

        }

    }
    private string PreparePOSTForm(string url, System.Collections.Hashtable data)      // post form
    {
        //Set a name for the form
        string formID = "PostForm";
        //Build the form using the specified data to be posted.
        StringBuilder strForm = new StringBuilder();
        strForm.Append("<form id=\"" + formID + "\" name=\"" +
                       formID + "\" action=\"" + url +
                       "\" method=\"POST\">");

        foreach (System.Collections.DictionaryEntry key in data)
        {

            strForm.Append("<input type=\"hidden\" name=\"" + key.Key +
                           "\" value=\"" + key.Value + "\">");
        }


        strForm.Append("</form>");
        //Build the JavaScript which will do the Posting operation.
        StringBuilder strScript = new StringBuilder();
        strScript.Append("<script language='javascript'>");
        strScript.Append("var v" + formID + " = document." +
                         formID + ";");
        strScript.Append("v" + formID + ".submit();");
        strScript.Append("</script>");
        //Return the form and the script concatenated.
        //(The order is important, Form then JavaScript)
        return strForm.ToString() + strScript.ToString();
    }
    protected void ddlstatett_SelectedIndexChanged(object sender, EventArgs e)
    {
        bindstockpoint();
    }

}