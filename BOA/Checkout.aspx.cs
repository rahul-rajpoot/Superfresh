using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI.HtmlControls;
using System.Text.RegularExpressions;
using System.Net;
using Shopping;
using ShoppingCart;
using System.Text;
using System.Net.Mail;
public partial class BOM_AutoShipCheckout : System.Web.UI.Page
{
    productSave objproductsave = new productSave();
    DataUtility objDUT = new DataUtility();
    long regno = 0;
    string All_product_ID = string.Empty;
    double total_balance  = 0.0 ;
    
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            CardDiv.Visible = false;
            BankDiv.Visible = false;
            if (Session["MaxReg1"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (!IsPostBack)
            {
                regno = Convert.ToInt64(Session["MaxReg1"].ToString());
                BindPaymentmode();
            }
            if (!Page.IsPostBack)
            {
                ShippingAddressDetails();
                if (!string.IsNullOrEmpty(Request.Form["name"]) && !string.IsNullOrEmpty(Request.Form["technology"]))
                {
                    List<Product> productList = new List<Product>();
                    string attachments = Request.Form["technology"].ToString();
                    // string attachments = @": Product,1,1 : Product,3,1 : Product,6,1 : Product,5,1 : Product,4,1";
                    string[] splitProduct = attachments.Split(':');
                    for (int i = 1; i < splitProduct.Length; i++)
                    {
                        Product productItem = new Product();
                        string[] splitItem = splitProduct[i].Split(',');
                        string ProductID = splitItem[1];
                        string ProductQuantity = splitItem[2];
                        productItem.ProductID = Convert.ToInt32(ProductID);
                        productItem.Quantity = Convert.ToInt32(ProductQuantity);
                        productList.Add(productItem);
                        All_product_ID += i == 1 ? ProductID : "," + ProductID;
                        //if (i = 1)
                        //{
                        //    All_product_ID += ProductID;
                        //}
                        //else
                        //{
                        //    All_product_ID += "," + ProductID;
                        //}
                    }
                    Session["Admin_ProductList"] = productList;
                    BindCart(All_product_ID);
                }
                else
                {
                    Response.Redirect("Default.aspx");
                }


            }
        }
        catch (Exception Ecep)
        {
            Response.Write("<h1>"+Ecep.Message+"</h1>");
        }
        
    }



    protected void Cancelpayment_Click(object sender, EventArgs e)
    {
        Session.Remove("Admin_ProductList");
        Response.Redirect("Default.aspx");
    }
    protected void PaymentButtonOnServer_Click(object sender, EventArgs e)
    {
        decimal CurrencyRate = Convert.ToDecimal(Session["A_CurrencyRate"]);
        Btn_BankPay.Disabled = true;
        Btn_CardPay.Disabled = true;
        int OrderSaveResult = 0;
        if (ValidateText() == true)
        {
            CreateProductListofRepeater();
            List<Product> productList_Session = (List<Product>)Session["Admin_ProductList"];
            OrderSaveResult = objproductsave.SaveProductInformation(productList_Session,
                 Convert.ToInt64(Session["MaxReg1"].ToString()),  // REG NO
                 Convert.ToDecimal(ViewState["totalBalance"]) / CurrencyRate, // totalAmount
                 Convert.ToDecimal(ViewState["totalDp"]) / CurrencyRate , // totalDP
                 DdlPaymode.SelectedValue.ToString(), // payMode
                 txtrefno.Text, // refNo
                 txtbankname.Text, // bankName
                 0, // orderStatus
                 0, // paymentStatus
                 "127.0.0.1", // IPAddress
                 Convert.ToDecimal(ViewState["totalbv"]) / CurrencyRate , // totalbv
                 Convert.ToInt32(ViewState["totalQuantity"]), // totalquantity1
                 0, // shipAmount
                 0, // brid
                 txt_state.Text.Trim(), // ostate
                 txt_city.Text.Trim(), // ocity
                 txt_address.Value.Trim(), // address
                 txt_mobile.Text.Trim(),  // phone
                 "",// BranchName,
                 txtbranchcode.Text.Trim(),//BranchCode,
                 txtaccountno.Text.Trim(),//AccountNo,
                 txtifsccode.Text.Trim(),//IFSCCode,
                 txtbankaddress.Text.Trim(),//BankAddress, 
                 DdlCardType.Text.Trim(),//cardType, 
                 txt_CardNo.Text.Trim(),//cardNo,
                 txtCardonname.Text.Trim(),//NameonCard, 
                 txtcardValidTo.Text.Trim(),//ValidTo, 
                 txtcvvno.Text.Trim(),//cvvNo, 
                 "127.0.0.1" //receiveIP
                 );
            if (OrderSaveResult > 0)
            {
                Btn_BankPay.Disabled = true;
                Btn_CardPay.Disabled = true;
                ErrorDiv.Visible = false;
                SuccessDiv.Visible = true;
                lblSuccess.Text = "Your Order send successfully.";
                sendEmail();
            }
            else
            {
                Btn_BankPay.Disabled = false;
                Btn_CardPay.Disabled = false;
                ErrorDiv.Visible = true;
                SuccessDiv.Visible = false;
                lblError.Text = "Your Order not completed successfully. Plese try again.";
            }

        }
        else
        {
            Btn_BankPay.Disabled = false;
            Btn_CardPay.Disabled = false;
        }
    }

    private void CreateProductListofRepeater()
    {
        int totalQuantity = 0 ;
        List<Product> productList = new List<Product>();
        foreach (RepeaterItem item in Cart_Rep.Items)
        {
            Product productitem = new Product();
            HiddenField hdf_pid = item.FindControl("hdf_pid") as HiddenField;
            Label lbl_Rep_totalUnit = item.FindControl("lbl_Rep_totalUnit") as Label;
            Label lbl_Rep_mrp = item.FindControl("lbl_Rep_mrp") as Label;
            TextBox txt_Rep_Quantity = item.FindControl("txt_Rep_Quantity") as TextBox;
            productitem.ProductID = Convert.ToInt32(hdf_pid.Value);
            productitem.Quantity =  Convert.ToInt32(txt_Rep_Quantity.Text);
            totalQuantity = totalQuantity + Convert.ToInt32(txt_Rep_Quantity.Text);
            productList.Add(productitem);
        }
        ViewState["totalQuantity"] = totalQuantity;
        Session["Admin_ProductList"] = productList;
    }
    protected void RadioButton1_CheckedChanged(object sender, EventArgs e)
    {
        CardDiv.Visible = true;
        BankDiv.Visible = false;
        if (RadioButton1.Checked == true)
        {
            string Query = string.Empty;
            try
            {
                Query = "select CardNo,CardName,CardValidTo,CvvNo from member_master where regno='" + Session["MaxReg1"] + "'".ToString();
                DataTable dtt = objDUT.GetDataTable(Query);
                if (dtt.Rows.Count > 0)
                {

                    txt_CardNo.Text = dtt.Rows[0]["CardNo"].ToString();
                    txtCardonname.Text = dtt.Rows[0]["CardName"].ToString();
                    txtcvvno.Text = dtt.Rows[0]["CvvNo"].ToString();
                    txtcardValidTo.Text = dtt.Rows[0]["CardValidTo"].ToString();

                }
            }

            catch (Exception ex)
            {

            }
        }
    


    }
    protected void RadioButton2_CheckedChanged(object sender, EventArgs e)
    {
        CardDiv.Visible = false;
        BankDiv.Visible = true;
        if (RadioButton2.Checked == true)
        {
            string qury = string.Empty;
            try
            {
                qury = "select coreBank, branchCode,BankAddress,IFSCCode,accountNo from member_master where regno='" + Session["MaxReg1"] + "'".ToString();
                 DataTable dtt = objDUT.GetDataTable(qury);
                if (dtt.Rows.Count > 0)
                {

                    txtbankname.Text = dtt.Rows[0]["coreBank"].ToString();
                    txtifsccode.Text = dtt.Rows[0]["IFSCCode"].ToString();
                    txtbankaddress.Text = dtt.Rows[0]["BankAddress"].ToString();
                    txtbranchcode.Text = dtt.Rows[0]["branchCode"].ToString();
                    txtaccountno.Text = dtt.Rows[0]["accountNo"].ToString();


                }
              }
 
        
          
            catch(Exception ex)
            {

            }
         
        }



    }
    private void BindPaymentmode()
    {
        DdlPaymode.DataTextField = "PaymentMode";
        DdlPaymode.DataValueField = "PaymentMode";
        DdlPaymode.DataSource = objDUT.GetDataReader("Select Payid , PaymentMode from  Payment_mode where Active='1'");
        DdlPaymode.DataBind();
        ListItem li = new ListItem("--Select Payment Mode --", "0");
        DdlPaymode.Items.Insert(0, li);
        DdlPaymode.SelectedValue = "0";
    }

    private bool ValidateText()
    {
        bool ret_res = false;
        if(RadioButton1.Checked == true)
        {
            if (txt_CardNo.Text.Trim().Length <= 0 || string.IsNullOrEmpty(txt_CardNo.Text.Trim()))
            {
                ret_res = false;
            }
            else if (txtCardonname.Text.Trim().Length <= 0 || string.IsNullOrEmpty(txtCardonname.Text.Trim()))
            {
                ret_res = false;
            }
            else if (txtcvvno.Text.Trim().Length <= 0 || string.IsNullOrEmpty(txtcvvno.Text.Trim()))
            {
                ret_res = false;
            }
            else if (txtcardValidTo.Text.Trim().Length <= 0 || string.IsNullOrEmpty(txtcardValidTo.Text.Trim()))
            {
                ret_res =  false;
            }

            ret_res = true;
        }
        if (RadioButton2.Checked == true)
        {
            if (DdlPaymode.SelectedValue == "Cash" || DdlPaymode.SelectedValue == "Ewallet")
            {
                ret_res = true;
            }
            else
            {
                if (txtbankname.Text.Trim().Length <= 0 || string.IsNullOrEmpty(txtbankname.Text.Trim()))
                {
                    ret_res = false;
                }
                else if (txtbranchcode.Text.Trim().Length <= 0 || string.IsNullOrEmpty(txtbranchcode.Text.Trim()))
                {
                    ret_res = false;
                }
                else if (txtaccountno.Text.Trim().Length <= 0 || string.IsNullOrEmpty(txtaccountno.Text.Trim()))
                {
                    ret_res = false;
                }
                else if (txtifsccode.Text.Trim().Length <= 0 || string.IsNullOrEmpty(txtifsccode.Text.Trim()))
                {
                    ret_res = false;
                }
                else if (txtbankaddress.Text.Trim().Length <= 0 || string.IsNullOrEmpty(txtbankaddress.Text.Trim()))
                {
                    ret_res = false;
                }
                else if (txtrefno.Text.Trim().Length <= 0 || string.IsNullOrEmpty(txtrefno.Text.Trim()))
                {
                    ret_res = false;
                }
            }
        }
      return ret_res;
    }
    private void  ShippingAddressDetails()
    {
    
        DataTable shp_dt = objDUT.GetDataTable(@"  Select isnull(mm.profileImage,'profile-pic.jpg') as 'profileImage' , mm.fat_husname ,Convert(varchar ,CONVERT(date, mm.regdate, 113),113) as 'RegistrationDate' , Convert(varchar ,CONVERT(date, mm.dob, 113),113) as 'birthday'  ,        mm.loginid , Isnull(title,'')+' '+isnull(fname,'')+' '+isnull(lname,'') as 'Name' , mm.dob , Case mm.Gender when 1 then 'Male' when 0 then 'Female' end   as 'Gender',      mm.mobile ,  mm.emailID , cc.CountryName,mm.CountryID,mm.sid,mm.oState ,mm.Ctid ,mm.oCity ,mm.pincode ,mm.address, mm.District,        case  isnull(mm.LandMark,'Empty') when 'Empty' then '' else  'Near by '+landmark end as 'landmark' ,mm.firstS_Qid,mm.firstS_ANS ,mm.coreBank,   mm.branchCode,mm.IFSCCode,mm.accountNo from Member_Master mm  join Country cc    on  mm.countryid=cc.cid  where regno='"+Session["MaxReg1"].ToString()+"'");
        if(shp_dt.Rows.Count > 0 )
        {
            txt_oState.Text =  shp_dt.Rows[0]["oState"].ToString();
            txt_ocity.Text =  shp_dt.Rows[0]["oCity"].ToString();
            txt_omobile.Text =  shp_dt.Rows[0]["mobile"].ToString();
            txt_oaddress.InnerText = shp_dt.Rows[0]["address"].ToString() + "," + shp_dt.Rows[0]["landmark"].ToString() + ",  Pin Code" + shp_dt.Rows[0]["Pincode"].ToString() + " , Country " + shp_dt.Rows[0]["CountryName"].ToString();
        }



    }


    private void BindCart(string all_productid)
    {
        double totalbalance = 0;
        double totaldp = 0;
        double totalbv = 0;
        string Query = "Select Pdesc , pid,Pcode, Pname, Pdesc , dp * " + Session["A_CurrencyRate"] + " as 'dp', bv, mrp * " + Session["A_CurrencyRate"] + " as 'mrp' , netprofit *  " + Session["A_CurrencyRate"] + " as 'netprofit',imgpath , totalquantity * " + Session["A_CurrencyRate"] + " as 'totalquantity'     from Product_master where pid in (" + all_productid + ")";
        DataTable Cart_Dt = objDUT.GetDataTable(Query);
        if (Cart_Dt.Rows.Count > 0)
        {
            Cart_Rep.DataSource = Cart_Dt;
            Cart_Rep.DataBind();
        }
        else
        {
            Response.Redirect("Default.aspx");
        }
        for (int i = 0; i < Cart_Dt.Rows.Count; i++)
        {
            totalbalance = totalbalance + Convert.ToDouble(Cart_Dt.Rows[i]["mrp"]);
            totaldp = totaldp + Convert.ToDouble(Cart_Dt.Rows[i]["dp"]);
            totalbv = totalbv + Convert.ToDouble(Cart_Dt.Rows[i]["bv"]);
        }
       // ViewState["totalBalance"] = totalbalance;
        ViewState["totalDp"] = totaldp;
        ViewState["totalbv"] = totalbv;
        lbl_SubTotal.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()));
        lbl_Grandtotal.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()));
        Cart_Dt.Dispose();
    }
    
    protected void Quantity_textChange(object sender, EventArgs e)
    {
        double totalBalance = 0;
        double totaldp = 0;
        double totalbv = 0;
        int totalquantity = 0;
        foreach (RepeaterItem item in Cart_Rep.Items)
        {
            HiddenField hdf_pid = item.FindControl("hdf_pid") as HiddenField;
            HiddenField hdfdp = item.FindControl("hdfdp") as HiddenField;
            HiddenField hdfbv = item.FindControl("hdfbv") as HiddenField;
            
            Label lbl_Rep_totalUnit = item.FindControl("lbl_Rep_totalUnit") as Label;
            Label lbl_Rep_mrp = item.FindControl("lbl_Rep_mrp") as Label;
            TextBox txt_Rep_Quantity = item.FindControl("txt_Rep_Quantity") as TextBox;
            lbl_Rep_totalUnit.Text =  string.Format("{0:f}", (Convert.ToDouble(lbl_Rep_mrp.Text) * Convert.ToDouble(txt_Rep_Quantity.Text)));
            totalBalance = totalBalance + Convert.ToDouble(lbl_Rep_totalUnit.Text);
            totaldp = totaldp + Convert.ToDouble(hdfdp.Value);
            totalbv = totalbv + Convert.ToDouble(hdfbv.Value);
            totalquantity = totalquantity + Convert.ToInt32(txt_Rep_Quantity.Text);
        }
        ViewState["totalBalance"] = totalBalance;
        ViewState["totalDp"] = totaldp;
        ViewState["totalbv"] = totalbv;
        ViewState["totalQuantity"] = totalquantity;
        lbl_SubTotal.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()));
        lbl_Grandtotal.Text = string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()));
    }





#region /* Sende Email */
    private void sendEmail()
    {
        string email; 
        try
        {
            int Orderid = Convert.ToInt32(objDUT.GetScalar("Select max(mpoid)  from Product_order where  regno='" + Session["MaxReg1"] + "'"));
            ViewState["mpoid"] = Orderid.ToString();
            DataTable dtt1 = objDUT.GetDataTable("select (Fname+' '+ isnull(lname,'')) as name, mm.emailID, cast(po.totalamount as decimal(10,2)) as totalamt, po.orderno,po.orderdate, cast(po.totaldp + po.discount as decimal(10,2)) as totaldp, cast(po.discount as decimal (10,2))as discount,cast(po.shipcharge as decimal(10,2)) as shipcharge  from product_order po , member_master mm where mm.regno = po.regno and po.mpoid=" + ViewState["mpoid"] + "");

            email = dtt1.Rows[0]["emailID"].ToString();
            DataTable companydetails = objDUT.GetDataTable("select comLogo,comSenderEmail,comsenderEmailPass,comEmailHost,comPhone from company_master");
            StringBuilder sb = new StringBuilder();
            string Enloginid = email;

            sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; font-size:0.7em;' width='100%'>");

            sb.Append("<tr>");
            sb.Append("<td colspan='5'>");
            sb.Append(" <img src="+companydetails.Rows[0][0]+ " alt='Logo STT Venture Ltd. ' /></td>");
            sb.Append("</tr>");

            sb.Append("<tr style = 'background-color:#016887;height:25px; width:90%'");
            sb.Append("<td style = 'color:white; width: 30%; padding-left :15px;'> Dear " + dtt1.Rows[0]["name"] + ",");
            sb.Append("</td>");

            sb.Append("<td style = 'color:white; width: 20%; border :none;' align = 'Right'>Order Number &nbsp;");
            sb.Append("</td>");


            sb.Append("<td style = 'color:white; width: 8%; border :none;' align = 'left'>" + dtt1.Rows[0]["orderno"] + "");
            sb.Append("</td>");


            sb.Append("<td colspan = '2' style = 'color:white; width: 42%; border :none;' align = 'Right'>Placed on " + dtt1.Rows[0]["orderdate"] + "");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'padding-left : 15px; color : #016887; background-color : #F0EDED;'>You have done all the hard work!! Now sit back and relax. We will send you an Email and SMS the moment your order items are dispatched to your address.");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; background-color : #F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:25px; padding-left : 15px; color : #016887; background-color:#F0EDED'><b>Order Details</b>");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; width :80%' background-color:white' " + ConvertDataTableToHTMLString("2", true, "2") + "    ");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:20px; background-color:#F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");


            sb.Append("<tr>");
            sb.Append("<td colspan = '3' align = 'Left' style = 'height:20px; padding-left : 15px; color : #016887; background-color:#F0EDED'> <B> Shipping Details </B>");
            sb.Append("</td>");

            sb.Append("<td colspan = '2' align = 'Right' style = 'height:20px; padding-right : 65px; color : #016887; background-color:#F0EDED'><B> Payment Summary </B>");
            sb.Append("</td>");
            sb.Append("</tr>");




            sb.Append("<tr>");
            sb.Append("<td colspan = '3' align = 'Left' style = 'height:20px; padding-left : 15px; color : #016887; background-color:#F0EDED'>");
            sb.Append("</td>");

            sb.Append("<td colspan = '2' align = 'Right' style = 'height:20px; padding-right : 35px; color : #016887; background-color:#F0EDED'>");
            sb.Append("</td>");
            sb.Append("</tr>");




            DataTable dtaddress = objDUT.GetDataTable("select saddress,scity,sstate,sphone from product_order where mpoid = " + ViewState["mpoid"] + "");

            sb.Append("<tr>");
            sb.Append("<td colspan = '2' style = 'height:20px; background-color:#F0EDED; color:#016887;'>");
            sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; color:#016887; font-size:0.7em;'>");
            sb.Append("<tr>");
            sb.Append("<td style = 'padding-left : 15px'>" + dtt1.Rows[0]["name"] + "  ");
            sb.Append("</td> </tr>");
            sb.Append("<tr>");
            sb.Append("<td style = 'padding-left : 15px'>  " + dtaddress.Rows[0]["saddress"] + "   ");
            sb.Append("</td> </tr>");
            sb.Append("<tr>");
            sb.Append("<td style = 'padding-left : 15px'>  " + dtaddress.Rows[0]["scity"] + "   ");
            sb.Append("</td> </tr>");
            sb.Append("<tr>");
            sb.Append("<td style = 'padding-left : 15px'>  " + dtaddress.Rows[0]["sstate"] + "   ");
            sb.Append("</td> </tr>");
            sb.Append("<tr>");
            sb.Append("<td style = 'padding-left : 15px'>  " + dtaddress.Rows[0]["sphone"] + "   ");
            sb.Append("</td> </tr>");
            sb.Append("</table>");
            sb.Append("</td>");


            sb.Append("<td colspan = '3' style = 'height:20px; background-color:#F0EDED; color:#016887;'>");
            sb.Append("<table cellspacing='0' cellpadding='0' border = '0' style='font-family:Verdana; color: #016887; font-size:0.7em; width:100%'>");
            sb.Append("<tr>");
            sb.Append("<td style = 'width:50%' align = 'Right'>Total Amount");
            sb.Append("</td>");
            sb.Append("<td style = 'width:5%' align = 'Center'>:");
            sb.Append("</td>");
            sb.Append("<td align = 'Right' style = 'padding-right:15px; width:45%;'> " + dtt1.Rows[0]["totalamt"] + "  ");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td style = 'width:50%' align = 'Right'>Shipping Charge");
            sb.Append("</td>");
            sb.Append("<td style = 'width:5%' align = 'Center'>:");
            sb.Append("</td>");
            sb.Append("<td align = 'Right' style = 'padding-right:15px; width:45%;'> " + dtt1.Rows[0]["shipcharge"] + " ");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td style = 'width:50%' align = 'Right'>Vat Charges");
            sb.Append("</td>");
            sb.Append("<td style = 'width:5%' align = 'Center'>:");
            sb.Append("</td>");
            sb.Append("<td align = 'Right' style = 'padding-right:15px; width:45%;'> " + dtt1.Rows[0]["discount"] + "  ");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr>");
            sb.Append("<td style = 'width:50%' align = 'Right'>Net Payable Amount");
            sb.Append("</td>");
            sb.Append("<td style = 'width:5%' align = 'Center'>:");
            sb.Append("</td>");
            sb.Append("<td align = 'Right' style = 'padding-right:15px; width:45%;'> " + dtt1.Rows[0]["totalamt"] + " ");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("</table>");
            sb.Append("</td>");
            sb.Append("</tr>");



            sb.Append("<tr style = 'background-color:#F0EDED;height:30px; height : 30px; width:90%'");
            sb.Append("<td colspan = '5'>");
            sb.Append("</td>");



            sb.Append("<tr>");
            sb.Append("<td colspan = '5' style = 'height:10px; color : #016887; padding-left:15px; background-color : #F0EDED'>");
            sb.Append("In case you have question or need further assitance, call us on " + companydetails.Rows[0]["comPhone"] + ". We would be glad to help you");
            sb.Append("</td>");
            sb.Append("</tr>");

            sb.Append("<tr style = 'background-color:#F0EDED;height:30px; height : 30px; width:90%'");
            sb.Append("<td colspan = '5'>");
            sb.Append("</td>");



            sb.Append("<tr style = 'background-color:#F0EDED ;height:30px; width:90%'");
            sb.Append("<td colspan = '5' style = 'color: #016887; width: 30%; padding-left :15px;'>Note: Post shipment, the delivery of your item(s) will take anywhere between 4 to 7 days depending on the location being served. ");
            sb.Append("</td>");

            sb.Append("<tr style = 'background-color:#F0EDED ;height:30px; width:90%'");
            sb.Append("<td colspan = '5' style = 'color: #016887; width: 30%; padding-left :15px;'>");
            sb.Append("</td>");



            sb.Append("<tr style = 'background-color:#016887;height:30px; width:90%'");
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>Sincerly");
            sb.Append("</td>");
            sb.Append("<tr style = 'background-color:#016887;height:30px;width:90%'");
            sb.Append("<td colspan = '5' style = 'color:white; width: 30%; padding-left :15px;'>The Team STT Venture");
            sb.Append("</td>");

            sb.Append("</table>");
            if (email != string.Empty)
            {

                string comSenderEmail = companydetails.Rows[0][1].ToString();
                string comsenderEmailPass = companydetails.Rows[0][2].ToString();
                string comEmailHost = companydetails.Rows[0][3].ToString();
                MailMessage Email = new MailMessage(comSenderEmail, email);
                Email.IsBodyHtml = true;
                Email.Subject = "Product Order";
                Email.Body = sb.ToString();
                System.Net.NetworkCredential mailAuthentication = new System.Net.NetworkCredential(comSenderEmail, comsenderEmailPass);
                System.Net.Mail.SmtpClient mailClient = new System.Net.Mail.SmtpClient(comEmailHost);
                mailClient.UseDefaultCredentials = false;
                mailClient.Credentials = mailAuthentication;
                mailClient.Send(Email);
                //comSenderEmail,comsenderEmailPass,comEmailHost

            }
            else
            {

            }
           // ResponseHelper.Redirect("CheckStatus.aspx?orderno=" + Orderid + "&regno=" + Session["MaxReg1"] + "", "_blank", "menubar=0,width=600,height=500");
            
        }
        catch (Exception ex)
        {
            
        }


    }

    public string ConvertDataTableToHTMLString(string fontsize, bool headers, string border)
    {
        DataTable dt = objDUT.GetDataTable("Select pm.pname as 'ProductName' , pm.pcode as 'ProductCode' , cast(pm.dp as decimal(10,2)) as ProductPrice,   pod.Quantity from product_order_details pod inner join  Product_Master pm on pod.Productid = pm.pid  where pod.mpoid = " + ViewState["mpoid"] + "");
        StringBuilder sb = new StringBuilder();
        sb.Append("<table align = 'center' width = '100%' border='" + border + "'b>");
        if (headers)
        {
            foreach (System.Data.DataColumn dc in dt.Columns)
            {

                string column = "";

                if (dc.ColumnName == "ProductName")
                {
                    column = "Product Name";
                    sb.Append("<td><b><font face=Arial size=2>" + column + "</font></b></td>");

                }

                if (dc.ColumnName == "ProductCode")
                {
                    column = "ProductCode";
                    sb.Append("<td><b><font face=Arial size=2>" + column + "</font></b></td>");

                }

                if (dc.ColumnName == "ProductPrice")
                {
                    column = "Product Price";
                    sb.Append("<td><b><font face=Arial size=2>" +  column + "</font></b></td>");

                }

                if (dc.ColumnName == "Quantity")
                {
                    column = "Quantity";
                    sb.Append("<td><b><font face=Arial size=2>" + column + "</font></b></td>");

                }


            }
            sb.Append("</tr>");
        }

        //write table data
        foreach (System.Data.DataRow dr in dt.Rows) //foreach (System.Data.DataRow dr in dt.Select(filter, sort))
        {
            sb.Append("<tr>");
            foreach (System.Data.DataColumn dc in dt.Columns)
            {
                if (dc.ColumnName == "ProductName")
                {
                    dc.ColumnName = "Product Name";
                    sb.Append("<td style='width:120px; background-color : white'><font face=Arial size=" + fontsize + ">" + dr[dc].ToString() + "</font></td>");
                }
                else
                {
                    sb.Append("<td style='width:70px; background-color : white'><font face=Arial size=" + fontsize + ">" + dr[dc].ToString() + "</font></td>");
                }

            }
            sb.Append("</tr>");
        }
        sb.Append("</table>");

        return sb.ToString();
    }
#endregion 

    int i = 0;
    double totalbalanceofrepCount = 0;
    protected void Cart_Rep_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        List<Product> productlist = (List<Product>)Session["Admin_ProductList"];
        
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Product product = productlist[i];
            i = i + 1;
            TextBox txtQty = e.Item.FindControl("txt_Rep_Quantity") as TextBox;
            txtQty.Text = product.Quantity.ToString();
            Label totalamt = e.Item.FindControl("lbl_Rep_totalUnit") as Label;
            totalamt.Text = string.Format("{0:f}", Convert.ToDouble(totalamt.Text) * Convert.ToInt32(txtQty.Text));
            totalbalanceofrepCount = totalbalanceofrepCount + Convert.ToDouble(totalamt.Text);
            ViewState["totalBalance"] = totalbalanceofrepCount;
        }
         
        

    }
    protected void Cart_Rep_ItemCreated(object sender, RepeaterItemEventArgs e)
    {

    }
}
 
 