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
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text;
using ShoppingCart;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using System.Web.Services;
using System.Xml;

public partial class BO_reverseINVOICE : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataUtility_Service objDUT_Service = new DataUtility_Service();
    CompanySettings comSettings;
    Utility objUT = new Utility();
    string n1, n2, query, n3, query2;
    DataTable dt;
    int i;
    double totalbv = 0, footersubtotal = 0, totaldiscount = 0, totalPoits = 0, totaloffer = 0;
    double totalbvR = 0, footersubtotalR = 0, totaldiscountR = 0, totalPoitsR = 0, totalofferR = 0;
    double totabam = 0;
    NumberToEnglish ne = new NumberToEnglish();
    protected void Page_Load(object sender, EventArgs e)
    {
        comSettings = Session["CompanySettings"] as CompanySettings;
        if ( Session["FRID"] != null)
        {

            ViewState["BFID"] = Session["FRID"];
        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {

            if ( Session["FRID"] != null)
            {
                Session.Remove("Data");
                ViewState["BFID"] =  Session["FRID"];
            }
            CompanyDetails();
            bindgrid();

            n1 = Request.QueryString[0].ToString();
            if (Request.QueryString.Count > 1)
            {
                n2 = Request.QueryString[1].ToString();

            }
            else
            {
                n2 = "0";
            }

            //  pintLink.Attributes["href"] = "print/print_PrintProductInvoice.aspx?id=" + n2;
            Label13.Text = DateTime.Now.ToString("dd/MM/yyyy");
            Binddetailsinvoice(n2);
            //------------------ 
            if (Session["data"] != null)
            {
                tabreverse.Visible = true;
            }

        }
        int settinglimits = Convert.ToInt32(objDUT.GetScalar("select isnull(limits,0) from settings where caption='UnderMaintenance'"));
        if (settinglimits > 0)
        {
            DateTime currentTime = DateTime.Now;
            DateTime limitsTime = DateTime.Now;// Convert.ToDateTime("select updateDate from settings where caption='UnderMaintenance'").AddMinutes(settinglimits);

            var resumeMinutes = (limitsTime.Subtract(currentTime).TotalMinutes);
            var resumeTime = DateTime.Now.AddMinutes(resumeMinutes);

            string format = "MM dd HH:mm yyyy";


            if (currentTime > limitsTime)
            {
                int updated = objDUT.ExecuteSql("Update settings set limits=0 where caption='UnderMaintenance'");
                contentPane.Visible = false;
                divundermaintance.Visible = true;
            }


            contentPane.Visible = false;
            divundermaintance.Visible = true;
        }
        int Offlinemode = Convert.ToInt32(objDUT.GetScalar("select  isnull(OfflineMode,0) from Branch_master where BRID=" +  Session["FRID"] + ""));
        if (Offlinemode > 0)
        {

            contentPane.Visible = false;
            divundermaintance.Visible = false;
            lblOffLinemode.Visible = true;
            divundermaintance.Visible = true;
        }

    }
    protected void Binddetailsinvoice(string orderno)
    {
        if (n2 != "0")
        {
            query = @"
select Cust.SubID,po.mpoid,po.discountper,po.orderno,po.paymentdate,po.regno,po.custid,PO.baddress,po.Saddress,po.custid,Smail=po.Semail,Bmail=po.billemail,(po.SName)as Sname,(po.BName)as Bname,Sphone=po.SPhone,Bphone=po.bilPhone,SPincode=po.spincode,Bpincode=po.bpincode,
po.totalquantity from  product_order po ,Customer_master Cust 
where  po.custid=Cust.CustID and po.mpoid='" + n1 + "'";

            query2 = @"select bm.brname as name,bm.braddress as address,bm.emailid as email,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,product_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.brid=bm.brid and po.mpoid='" + n1 + "'";
        }
        else
        {

            query = @"
select Cust.SubID,po.mpoid,po.discountper,po.orderno,po.paymentdate,po.regno,po.custid,PO.baddress,po.Saddress,po.custid,Smail=po.Semail,Bmail=po.billemail,(po.SName)as Sname,(po.BName)as Bname,Sphone=po.SPhone,Bphone=po.bilPhone,SPincode=po.spincode,Bpincode=po.bpincode,
po.totalquantity from  product_order po ,Customer_master Cust 
where  po.custid=Cust.CustID and po.mpoid='" + n1 + "'";
            query2 = @"select bm.brname as name,bm.pincode,bm.braddress as address,bm.emailid as email,po.invdate,isnull(po.invno,'N/A') as invno,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,product_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.brid=bm.brid and po.mpoid='" + n1 + "'";
        }
        dt = objDUT.GetDataTable(query);
        
        DataTable dt1 = objDUT.GetDataTable(query2);
        DateTime t = Convert.ToDateTime(dt.Rows[0]["paymentdate"].ToString());
        /// PDP Details 
        lblPDPtype.Text = objDUT.GetScalar("select ('PDP '+ +'('+case when Franchisee=0 then 'B' when Franchisee=1 then 'F' else 'Warehouse' end+')') as brName from branch_master where  brid=" +  Session["FRID"] + "").ToString();
        lblPDPName.Text = objDUT.GetScalar("select (brname+' ( '+brcode+' ) ') as brName from branch_master where  brid=" +  Session["FRID"] + "").ToString();
        string query1 = "select b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId, Address=b.braddress, Address1=c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode from branch_master b,state s,city c ,district d where s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid=" +  Session["FRID"].ToString() + "";
        DataTable PDPdt = objDUT.GetDataTable(query1);
        if (PDPdt.Rows.Count > 0)
        {
            lblPDPAddress2.Text = "Mobile:" + PDPdt.Rows[0]["MobileNo"].ToString() + ", Email:" + PDPdt.Rows[0]["EmailId"].ToString();
            lblPDPAddress1.Text = PDPdt.Rows[0]["Address"].ToString() + ", " + PDPdt.Rows[0]["Address1"].ToString();
        }
        //Dist. Details
        lbldistributorname.Text = dt.Rows[0]["Bname"].ToString();
        int SUBID = Convert.ToInt32(dt.Rows[0]["SubID"].ToString());
      
        if (SUBID == 1)
        {
            lblDistributortype.Text = "Distributor ID";
            lbldisID.Text = objDUT_Service.GetScalar("select custname from customer_master where custid=" + dt.Rows[0]["regno"].ToString() + "").ToString();
        }
        else if (SUBID == 2)
        {
            lblDistributortype.Text = "Customer Email";
            lbldisID.Text = objDUT.GetScalar("select custemail from customer_master where Custid=" + dt.Rows[0]["CustId"].ToString() + "").ToString();
        }
        else
        {
            
        }
      
        lbldistad1.Text = dt.Rows[0]["baddress"].ToString();
        lbldisad3.Text = "Mobile: " + dt.Rows[0]["Bphone"].ToString();
        lblemail.Text = "Email: " + dt.Rows[0]["Bmail"].ToString();
        lbldistributornameC.Text = dt.Rows[0]["Sname"].ToString();
        lbldistad1C.Text = dt.Rows[0]["Saddress"].ToString();
        lbldisad3C.Text = "Mobile: " + dt.Rows[0]["Sphone"].ToString();
        lblemailC.Text = "Email: " + dt.Rows[0]["smail"].ToString();
        lblorderno.Text = dt.Rows[0]["orderno"].ToString();
        // Order Details
        lblinvoiceno.Text = dt1.Rows[0]["invno"].ToString();
        lblinvoicedate.Text = string.Format("{0:dd/MM/yyyy}", dt1.Rows[0]["invdate"]);
        lblsubpointcaption.Text = objDUT.GetScalar("select s.PointCaption from subscription_master s,Customer_master cm where cm.subid=s.subid and cm.custid=(select custid from product_order where mpoid='" + n1 + "')").ToString();
        ViewState["SubID"] = SUBID.ToString();
        ViewState["CustID"] = dt.Rows[0]["CustId"].ToString();
        ViewState["regNo"] = dt.Rows[0]["regno"].ToString();
        ViewState["membershipRate"] = dt.Rows[0]["discountper"].ToString();
        ViewState["mpoid"] = dt.Rows[0]["mpoid"].ToString();
    }
    public void CompanyDetails()
    {

        string address = comSettings.Company_Address;
        lbl_Companyname.Text = comSettings.CompanyName;
        lbl_fax.Text = comSettings.Company_Fax_Number;
        lbl_tin.Text = comSettings.Company_Tin_No;
        lblcompany.Text = comSettings.CompanyName;
        lbl_comAddress2.Text = address;

    }
    protected void bindgrid()
    {
        n1 = Request.QueryString[0].ToString();
        string query = @"select pod.ProductID,pod.vat as taxamt,PO.mpoid,PO.RMPOID, ActualMR=((pod.Dp*100)/(100-pod.discountPer)),pod.MRP,offerprice=pod.MRP*pod.quantity, p.pcode,p.pname,Orderqty=POD.quantity,Shipqty=POD.quantity,Piece=case when POD.quantity>1 then 'Pieces' else 'Piece' end,POD.mrp,POD.dp,PO.paymentmode,PO.paymentdate,POD.Points,POD.quantity,(POD.discount * POD.quantity)as TotalDiscount,(POD.mrp * POD.quantity)as totalmrp,(POD.dp * POD.quantity)as totaldp,
(POD.Points * POD.quantity) as totalpoits from product_master p left outer join   product_order_details POD on p.pid=POD.productid left outer join product_order PO on PO.MPOID=POD.MPOID where PO.mpoid='" + n1 + "'";
        DataTable table = objDUT.GetDataTable(query);
        if (table.Rows.Count > 0)
        {
            grdINVOICEOLD.DataSource = table;
            grdINVOICEOLD.DataBind();
        }
        else
        {
            table.Dispose();
            grdINVOICEOLD.DataSource = table;
            grdINVOICEOLD.DataBind();
        }
        DataTable dt_Tax = objDUT.GetDataTable("select ptc.class+ ' '+cast(pd.vatrate as varchar)+' %' as taxclass,price=((sum(totalamount))/(1+(pd.vatrate/100))),sum(pd.vat) as vatAmt,sum(totalamount) as netamount from ProductTaxClass ptc,product_master p,product_order_details pd where p.ptcid=ptc.ptcid and pd.ProductID=p.pid and pd.mpoid='" + n1 + "' group by ptc.class,pd.vatrate");
        if (dt_Tax.Rows.Count > 0)
        {
            DataList1.DataSource = dt_Tax;
            DataList1.DataBind();
        }
        else
        {
            DataList1.DataSource = null;
            DataList1.DataBind();
        }
       
    }
    protected void grdINVOICEOLD_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            HiddenField hdPID = (HiddenField)e.Row.FindControl("hdPID");
            HiddenField hdMPOID = (HiddenField)e.Row.FindControl("hdMPOID");
            //HiddenField hdRMPOID = (HiddenField)e.Row.FindControl("hdRMPOID");
            Label lblReturned = (Label)e.Row.FindControl("lblReturned");
            Label lblshipqty = (Label)e.Row.FindControl("lblshipqty");
            Label lblretails = (Label)e.Row.FindControl("lblpoints");
            Label lbltotalpoints = (Label)e.Row.FindControl("lbltotalpoints");
            Label lbldp = (Label)e.Row.FindControl("lbltotaldp");
            Label lblTotalDiscount = (Label)e.Row.FindControl("lblTotalDiscount");
            Label lblsubtotaldp = (Label)e.Row.FindControl("lblsubtotaldp");
            Label lbloffer = (Label)e.Row.FindControl("lblofferprice");
            TextBox txtretrn = (TextBox)e.Row.FindControl("txtretrn");
            ImageButton imageUpdate = (ImageButton)e.Row.FindControl("imageUpdate");
            // Check Ship Quantity && Return Quantity
            int ShipQTy = Convert.ToInt32(lblshipqty.Text);
            totaloffer = totaloffer + Convert.ToDouble(lbloffer.Text);
            footersubtotal = footersubtotal + Convert.ToDouble(lblsubtotaldp.Text);
            totaldiscount = totaldiscount + Convert.ToDouble(lblTotalDiscount.Text);
            totalPoits = totalPoits + Convert.ToDouble(lbltotalpoints.Text);
            lbldiscount.Text = String.Format("{0:f}", totaldiscount);
            lblSubTotal.Text = String.Format("{0:f}", totaloffer);
            lbltaxicludsubtotal.Text = String.Format("{0:f}", footersubtotal);
            //lbltaxincludtotal.Text = String.Format("{0:f}", footersubtotal - totaldiscount);
            lbltaxincludtotal.Text = String.Format("{0:f}", footersubtotal);
            lbltotalPoints.Text = String.Format("{0:f}", totalPoits);
            lbAmtWords.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lbltaxincludtotal.Text).ToString())));
            // Check Already Return this product against its mpoid
            int Rmpoidcount = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_order where RMPOID=" + hdMPOID.Value + " ").ToString());
            if (Rmpoidcount > 0)
            {
                DataTable dtINMultipleReturn = objDUT.GetDataTable("select MPOID from product_order where RMPOID=" + hdMPOID.Value + "");
                if (dtINMultipleReturn.Rows.Count > 0)
                {
                    foreach (DataRow row in dtINMultipleReturn.Rows)
                    {
                        long RMPOID = Convert.ToInt64(objDUT.GetScalar("select MPOID from product_order  where MPOID=" +  row["MPOID"].ToString()+ "").ToString());
                        int RmpoidCountINPOD = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_order_details where mpoid=" + RMPOID + "").ToString());
                        if (RmpoidCountINPOD > 0)
                        {
                            int countPIDinPOD = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_order_details where mpoid=" + RMPOID + " and ProductID=" + hdPID.Value + "").ToString());
                            if (countPIDinPOD > 0)
                            {
                                lblReturned.Text = objDUT.GetScalar("select Quantity from product_order_details where MPOID=" + RMPOID + " and ProductID=" + hdPID.Value + " ").ToString();
                                int returnQTY = Convert.ToInt32(lblReturned.Text);
                                if (ShipQTy == returnQTY)
                                {
                                    txtretrn.Enabled = false;
                                    imageUpdate.Enabled = false;
                                }
                            }
                        }
                    }
                }
            }

        }

    }


    protected void grdINVOICEOLD_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Return")
        {           

            int index = Convert.ToInt32(e.CommandArgument);
            Label lbltaxamt = grdINVOICEOLD.Rows[index].FindControl("lbltaxamt") as Label;
            HiddenField hdpid = grdINVOICEOLD.Rows[index].FindControl("hdPID") as HiddenField;
            HiddenField hddp = grdINVOICEOLD.Rows[index].FindControl("hddp") as HiddenField;
            TextBox txtretrn = grdINVOICEOLD.Rows[index].FindControl("txtretrn") as TextBox;
            Label lblpoints = grdINVOICEOLD.Rows[index].FindControl("lblpoints") as Label;
            Label lblshipqty = grdINVOICEOLD.Rows[index].FindControl("lblshipqty") as Label;
            Label lblofferprice = grdINVOICEOLD.Rows[index].FindControl("lblofferprice") as Label;
            Label lblTotalDiscount = grdINVOICEOLD.Rows[index].FindControl("lblTotalDiscount") as Label;
            ImageButton imageUpdate = grdINVOICEOLD.Rows[index].FindControl("imageUpdate") as ImageButton;
            int revqty = Convert.ToInt32(txtretrn.Text);
            int shippedqty = Convert.ToInt32(lblshipqty.Text);
            if (revqty <= 0)
            {
                lblmsg.Text = "Enter no. of quantity to be return !";
                txtretrn.Focus();
                return;
            }
            if (revqty > shippedqty)
            {
                lblmsg.Text = "Return quantity can't be greater than shipped quantity !";
                txtretrn.Focus();
                return;
            }
            if (revqty!= shippedqty)
            {
                lblmsg.Text = "Please return all quantities!";
                txtretrn.Focus();
                return;
            }
            bindgridview(Convert.ToInt32(hdpid.Value), revqty, Convert.ToDouble(hddp.Value), Convert.ToDouble(lblpoints.Text), Convert.ToDouble(lblofferprice.Text), Convert.ToDouble(lblTotalDiscount.Text), shippedqty, Convert.ToDecimal(lbltaxamt.Text.Trim()));

        }
    }
    public void bindgridview(int pid, int qty, double dp, double points, double offerprice, double TotalDiscount, int sppedqty, decimal taxAMT)
    {
        totalbvR = 0; footersubtotalR = 0; totaldiscountR = 0; totalPoitsR = 0; totalofferR = 0;
        DataTable dt;
        if (Session["Data"] == null)
        {
            dt = new DataTable();
            Session["i"] = 0;
            dt.Columns.Add("SNo", typeof(int));
            dt.Columns.Add("pcode", typeof(string));
            dt.Columns.Add("Pid", typeof(int));
            dt.Columns.Add("Pname", typeof(string));
            dt.Columns.Add("points", typeof(decimal));
            dt.Columns.Add("offerprice", typeof(decimal));
            dt.Columns.Add("Piece", typeof(string));
            dt.Columns.Add("dp", typeof(decimal));
            dt.Columns.Add("qty", typeof(decimal));
            dt.Columns.Add("totalpoints", typeof(decimal));
            dt.Columns.Add("TotalDiscount", typeof(decimal));
            dt.Columns.Add("totaldp", typeof(decimal));
            dt.Columns.Add("sppedqty", typeof(int));
            dt.Columns.Add("taxamt", typeof(decimal));
        }
        else
        {
            dt = (DataTable)Session["Data"];
        }
        DataRow myrow = dt.NewRow();
        int rcount = dt.Rows.Count;
        int flag = 0;
        if (rcount > 0)
        {
            for (int k = 0; k < dt.Rows.Count; k++)
            {
                if (pid.ToString() == dt.Rows[k][2].ToString()) //GridView1.Rows[k].Cells[1].Text.ToString())
                {
                    flag = 1;
                }
            }
            if (flag != 1)
            {
                int q = qty;

                Session["i"] = (int)Session["i"] + 1;
                int j = (int)Session["i"];
                myrow[0] = j;
                myrow[1] = objDUT.GetScalar("select Pcode from product_master where pid=" + pid + "").ToString();
                myrow[2] = pid;
                myrow[3] = objDUT.GetScalar("select pname from product_master where pid=" + pid + "").ToString();
                myrow[4] = points;
                myrow[5] = offerprice;
                if (q > 1)
                    myrow[6] = "Pieces";
                else
                    myrow[6] = "Piece";
                myrow[7] = dp;
                myrow[8] = q;
                myrow[9] = points * q;
                myrow[10] = TotalDiscount / q;
                myrow[11] = dp * q;
                myrow[12] = sppedqty;
                myrow[13] = taxAMT;
                dt.Rows.Add(myrow);
                dt.AcceptChanges();
                Session["Data"] = dt;
                grdNewInvoiceRETURN.DataSource = dt;
                grdNewInvoiceRETURN.DataBind();


            }
            else
            {
                lblmsg.Text = "Product Already exists !!";
                //GridView1.Visible = true;
            }
        }
        else
        {
            int q = qty;

            Session["i"] = (int)Session["i"] + 1;
            int j = (int)Session["i"];
            myrow[0] = j;
            myrow[1] = objDUT.GetScalar("select Pcode from product_master where pid=" + pid + "").ToString();
            myrow[2] = pid;
            myrow[3] = objDUT.GetScalar("select pname from product_master where pid=" + pid + "").ToString();
            myrow[4] = points;
            myrow[5] = offerprice;
            if (q > 1)
                myrow[6] = "Pieces";
            else
                myrow[6] = "Piece";
            myrow[7] = dp;
            myrow[8] = q;
            myrow[9] = points * q;
            myrow[10] = TotalDiscount / q;
            myrow[11] = dp * q;
            myrow[12] = sppedqty;
            myrow[13] = taxAMT;
            dt.Rows.Add(myrow);
            dt.AcceptChanges();
            Session["Data"] = dt;
            grdNewInvoiceRETURN.DataSource = dt;
            grdNewInvoiceRETURN.DataBind();
        }
        if (grdNewInvoiceRETURN.Rows.Count > 0)
        {
            tabreverse.Visible = true;

        }
    }
    protected void btncancel_Click(object sender, ImageClickEventArgs e)
    {

        Session.Remove("Data");
        Response.Redirect("reverseINVOICE.aspx?id=" + Request.QueryString[0].ToString());

    }
    protected void grdNewInvoiceRETURN_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        totalbvR = 0; footersubtotalR = 0; totaldiscountR = 0; totalPoitsR = 0; totalofferR = 0;
        if (e.CommandName == "Delete")
        {
            DataTable dt = (DataTable)Session["Data"];
            string pid = e.CommandArgument.ToString();
            for (int i = 0; i < dt.Rows.Count; i++)
            {


                dt.Rows[i].BeginEdit();
                if (pid == dt.Rows[i]["pid"].ToString())
                {
                    dt.Rows[i].Delete();
                }

                dt.AcceptChanges();

            }

            grdNewInvoiceRETURN.DataSource = Session["Data"];
            grdNewInvoiceRETURN.DataBind();
            if (grdNewInvoiceRETURN.Rows.Count > 0)
            {
                tabreverse.Visible = true;
            }
            else
            {
                Session.Remove("Data");
                tabreverse.Visible = false;

            }
            //Checkoutshowtable();
            //lblAddtolist.Text = "";
        }
    }
    protected void grdNewInvoiceRETURN_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {

    }
    protected void grdNewInvoiceRETURN_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            TextBox txtretrn = (TextBox)e.Row.FindControl("txtretrn");
            Label lblretails = (Label)e.Row.FindControl("lblpoints");
            Label lbltotalpoints = (Label)e.Row.FindControl("lbltotalpoints");
            Label lbldp = (Label)e.Row.FindControl("lbltotaldp");
            Label lblTotalDiscount = (Label)e.Row.FindControl("lblTotalDiscount");
            Label lblsubtotaldp = (Label)e.Row.FindControl("lblsubtotaldp");
            Label lbloffer = (Label)e.Row.FindControl("lblofferprice");
            Label lblpid = (Label)e.Row.FindControl("lblpid");
            totalofferR = totalofferR + Convert.ToDouble(lbloffer.Text);
            footersubtotalR = footersubtotalR + Convert.ToDouble(lblsubtotaldp.Text);
            totaldiscountR = totaldiscountR + Convert.ToDouble(lblTotalDiscount.Text);
            totalPoitsR = totalPoitsR + Convert.ToDouble(lbltotalpoints.Text);

        }
        lbldiscountR.Text = String.Format("{0:f}", totaldiscountR);
        lblSubTotalR.Text = String.Format("{0:f}", totalofferR);
        lbltaxicludsubtotalR.Text = String.Format("{0:f}", footersubtotalR);
        //lbltaxincludtotal.Text = String.Format("{0:f}", footersubtotal - totaldiscount);
        lbltaxincludtotalR.Text = String.Format("{0:f}", footersubtotalR);
        lbltotalPointsR.Text = String.Format("{0:f}", totalPoitsR);
        lbAmtWordsR.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lbltaxincludtotalR.Text).ToString())));
    }
    private bool checkval()
    {
        lblmsg.ForeColor = System.Drawing.Color.Red;
        //int ncount = Convert.ToInt32(objDUT_Service.GetScalar("select count(*) from Member_payout where regno='" + ViewState["regNo"].ToString() + "'"));
        //if (ncount > 0)
        //{
        //    lblmsg.Text = "Upgrade member invoice can't be return !";
        //    return false;
        //}
        //if (txtcomment.Text.Trim()=="")
        //{
        //    lblmsg.Text = "Please enter return note !";
        //    txtcomment.Focus();
        //    return false;
        //}
        foreach (GridViewRow ri in grdNewInvoiceRETURN.Rows)
        {
            HiddenField hdsppedqty = (HiddenField)ri.FindControl("hdsppedqty");
            TextBox txtretrn = (TextBox)ri.FindControl("txtretrn");
            if (txtretrn.Text == "")
            {
                lblmsg.Text = "Enter return quantity !";
                txtretrn.Focus();
                return false;
            }
            else
            {
                if (Convert.ToInt32(txtretrn.Text) <= 0)
                {
                    lblmsg.Text = "Enter return quantity !";
                    txtretrn.Focus();
                    return false;
                }
                if (Convert.ToInt32(txtretrn.Text) > Convert.ToInt32(hdsppedqty.Value))
                {
                    lblmsg.Text = "Return quantity can't be greater than shipped quantity !";
                    txtretrn.Focus();
                    return false;
                }
 
            }
            
        }
        lblmsg.ForeColor = System.Drawing.Color.Green;
        return true;

    }
    protected void ii_Click(object sender, ImageClickEventArgs e)
    {
        if (grdNewInvoiceRETURN.Rows.Count > 0)
        {
            if (Convert.ToInt32(grdNewInvoiceRETURN.Rows.Count) != Convert.ToInt32(grdINVOICEOLD.Rows.Count))
            {
                lblmsg.Text = "Please Return all products";

                return;
            }
            if (!checkval())
                return;
            else
            {
              
                string xmldocument = xmlBuild();
                try
                {
                    if (xmldocument != "")
                    {
                        HttpRequest request = base.Request;
                        productSave objReturnProduct1 = new productSave();
                         DataTable dtdetails = objDUT.GetDataTable("select paymentmode,refno,bankname,Sphone,Saddress,Scity,SState,Mtype,Semail,Sname,currency,bsid,ssid,sdistid,scityid,bdistid,bctid,baddress,bpincode,spincode,bilphone,billemail,bname from product_order where mpoid=" + ViewState["mpoid"].ToString() + " ");
                        if(dtdetails.Rows.Count>0)
                        {
                            int intResult = objReturnProduct1.SaveReturnINVOICERETURN(Convert.ToInt64( Session["FRID"].ToString()), Convert.ToInt64(ViewState["CustID"].ToString()), Convert.ToInt64(ViewState["SubID"].ToString()), Convert.ToInt64(ViewState["regNo"].ToString()), xmldocument, Convert.ToDouble(ViewState["membershipRate"].ToString()), Convert.ToInt64(ViewState["mpoid"].ToString()), dtdetails.Rows[0]["paymentmode"].ToString(), dtdetails.Rows[0]["refno"].ToString(), dtdetails.Rows[0]["bankname"].ToString(), dtdetails.Rows[0]["Sphone"].ToString(), dtdetails.Rows[0]["Saddress"].ToString(), Convert.ToInt32(dtdetails.Rows[0]["Scity"]), Convert.ToInt32(dtdetails.Rows[0]["SState"]), dtdetails.Rows[0]["Mtype"].ToString(), dtdetails.Rows[0]["Semail"].ToString(), dtdetails.Rows[0]["Sname"].ToString(), dtdetails.Rows[0]["currency"].ToString(), Convert.ToInt32(dtdetails.Rows[0]["ssid"]), Convert.ToInt32(dtdetails.Rows[0]["sdistid"]), Convert.ToInt32(dtdetails.Rows[0]["scityid"]), Convert.ToInt32(dtdetails.Rows[0]["bdistid"]), Convert.ToInt32(dtdetails.Rows[0]["bctid"]), dtdetails.Rows[0]["bilphone"].ToString(), dtdetails.Rows[0]["baddress"].ToString(), dtdetails.Rows[0]["billemail"].ToString(), dtdetails.Rows[0]["spincode"].ToString(), dtdetails.Rows[0]["bpincode"].ToString(), dtdetails.Rows[0]["bname"].ToString(), Convert.ToInt32(dtdetails.Rows[0]["bsid"]), (request.UserHostAddress).ToString(), "Offline", Convert.ToInt64(ViewState["mpoid"].ToString()), txtcomment.Text.Trim());
                        if (intResult > 0)
                        {
                             lblmsg.ForeColor = System.Drawing.Color.Green;
                            lblmsg.Text = "Return successfully  !!";
                          //  string orderno = objDUT.GetScalar("select orderno from product_order where mpoid='" + intResult + "'").ToString();

                            Response.Redirect("PrintProductRinvoice.aspx?id=" + intResult + "");
                        }

                        }
                    }
                }
                catch (Exception ex)
                {
                    lblmsg.Text = ex.Message;
                }

            }
        }
    }
    private string xmlBuild()
    {
        string XMLD = "";
        XmlDocument xmldoc = new XmlDocument();
        XmlElement RootNode = xmldoc.CreateElement("Product");
        xmldoc.AppendChild(RootNode);

        foreach (GridViewRow ri in grdNewInvoiceRETURN.Rows)
        {
            HiddenField hdsppedqty = (HiddenField)ri.FindControl("hdsppedqty");
            TextBox txtretrn = (TextBox)ri.FindControl("txtretrn");
            Label lblretails = (Label)ri.FindControl("lblpoints");
            Label lbltotalpoints = (Label)ri.FindControl("lbltotalpoints");
            Label lbldp = (Label)ri.FindControl("lbltotaldp");
            Label lblTotalDiscount = (Label)ri.FindControl("lblTotalDiscount");
            Label lblsubtotaldp = (Label)ri.FindControl("lblsubtotaldp");
            Label lbloffer = (Label)ri.FindControl("lblofferprice");
            Label lblpid = (Label)ri.FindControl("lblpid");
            XmlElement childNode = xmldoc.CreateElement("Product");
          
            childNode.SetAttribute("pID", lblpid.Text.Trim());
            childNode.SetAttribute("qnty", txtretrn.Text.Trim());
          //  childNode.SetAttribute("shippedQty", hdsppedqty.Value);
            RootNode.AppendChild(childNode);
        }


        XMLD = xmldoc.OuterXml;
        return XMLD;
    }
    Double TotalTaxamt = 0;
    protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Label lbltotaltaxamt = (Label)e.Item.FindControl("lbltotaltaxamt");
            TotalTaxamt += Convert.ToDouble(lbltotaltaxamt.Text.Trim());
            Label lbltotalamt = (Label)e.Item.FindControl("lbltotalamt");
            TotalTaxamt += Convert.ToDouble(lbltotalamt.Text.Trim());
        }
        if (e.Item.ItemType == ListItemType.Footer)
        {
            Label lbltotaltaxamt1 = (Label)e.Item.FindControl("lbltotaltaxamt1");
            lbltotaltaxamt1.Text = string.Format("{0:f}", TotalTaxamt);

            Label lbltotalamt1 = (Label)e.Item.FindControl("lbltotalamt1");
            lbltotalamt1.Text = string.Format("{0:f}", TotalTaxamt);
        }
    }
}