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

public partial class BO_print_print_PrintProductInvoice : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataUtility_Service objDUT_Service = new DataUtility_Service();
    CompanySettings comSettings;
    Utility objUT = new Utility();
    string query, n3, query2;
    DataTable dt;
    int i;
    double totalbv = 0, footersubtotal = 0, totaldiscount = 0, totalPoits = 0, totaloffer = 0;
    double totabam = 0;
    NumberToEnglish ne = new NumberToEnglish();
    protected void Page_Load(object sender, EventArgs e)
    {
        comSettings = Session["CompanySettings"] as CompanySettings;
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        if (!Page.IsPostBack)
        {
            if (Session["FRID"] == null)
            {
                Response.Redirect("../Login.aspx");
            }

            CompanyDetails();
            hf_sid.Value = objDUT.GetScalar("select sid from branch_master where brid='" + Session["FRID"].ToString() + "'").ToString();

            BindsInvoice();
            bindgrid();

        }
    }


    protected void BindsInvoice()
    {
        if (Request.QueryString.Count > 1)
        {
            query = @"select po.comment, Cust.SubID, po.paymentdate, po.orderno, po.invdate, po.regno, po.custid, PO.baddress, po.Saddress, po.custid, Smail=po.Semail, Bmail=po.billemail, (po.SName) as Sname, (po.BName) as Bname, Sphone=po.SPhone, Bphone=po.bilPhone, SPincode=po.spincode, Bpincode=po.bpincode, po.totalquantity from  product_order po, Customer_master Cust where po.custid=Cust.CustID  and po.mpoid=" + Request.QueryString[1].ToString() + "";
            query2 = @"select bm.brname as name,bm.brcode,bm.braddress as address,bm.emailid as email,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,product_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.brid=bm.brid and po.orderno='" + Request.QueryString[1].ToString() + "'";
        }
        else
        {
            query = @"
select DispatchMode= case when isnull(po.cashmeno,0)=0 then po.dispatchmode else 'By hand' end, TrackingNo=isnull(po.trackingno,'N/A'), CourierName=isnull(po.nameofservice,'N/A'), po.brid, Cust.SubID, po.orderno, po.invdate, po.paymentdate, po.regno, po.custid, PO.baddress, po.Saddress, po.custid, Smail=po.Semail, Bmail=po.billemail, (po.SName) as Sname, (po.BName) as Bname, Sphone=po.SPhone, Bphone=po.bilPhone, SPincode=po.spincode, Bpincode=po.bpincode, po.totalquantity from  product_order po ,Customer_master Cust 
where po.Semail=Cust.custemail and po.mpoid=" + Request.QueryString[0].ToString() + "";
            query2 = @"select bm.brname as name,bm.brcode, bm.pincode, bm.braddress as address, bm.emailid as email,isnull(po.invno,'N/A') as invno, c.cityname as cityName, s.stateName from branch_master bm, city c, STATE s, product_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.brid=bm.brid and po.mpoid=" + Request.QueryString[0].ToString() + "";
        }
        dt = objDUT.GetDataTable(query);
        DataTable dt1 = objDUT.GetDataTable(query2);
        DateTime t = Convert.ToDateTime(dt.Rows[0]["paymentdate"].ToString());
        /// PDP Details 
        string query1;
        string _VATNO = Convert.ToString(objDUT.GetScalar("select TIN from branch_master where brid='" + Session["FRID"].ToString() + "'"));
        if (_VATNO.Trim() == "")
        {
            int _ParentID = Convert.ToInt32(objDUT.GetScalar("select parentid from branch_master where BrId=(select parentid from branch_master where brid='" + Session["FRID"].ToString() + "')"));

            query1 = "select case when isnull(b.FAX,'')='' then 'N/A' else b.FAX end as FAX, b.contactPerson, b.sid, b.brid, TIN=isnull(b.TIN,'N/A'), b.brcode, (b.brname+' ('+b.brcode+' )') as brName, case when b.Franchisee=3 then 'Bill By C&F : '+b.brname+' ('+b.brcode+' )' else 'N/A' end as brNameTy, b.MobileNo, case when isnull(b.EmailId,'')='' then 'N/A' else b.EmailId end as EmailId, Address=b.braddress, Address1=c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode from branch_master b,state s,city c ,district d where s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid=" + _ParentID + "";
        }
        else
        {
            query1 = "select case when isnull(b.FAX,'')='' then 'N/A' else b.FAX end as FAX, b.contactPerson, b.sid, b.brid, TIN=isnull(b.TIN,'N/A'), b.brcode, (b.brname+' ('+b.brcode+' )') as brName, 'Bill By Store Point : ' +case when b.Franchisee=4 then b.brname+' ('+b.brcode+' )' when b.Franchisee=1 then b.brname+' ('+b.brcode+' )' else 'N/A' end as brNameTy, b.MobileNo, case when isnull(b.EmailId,'')='' then 'N/A' else b.EmailId end as EmailId, Address=b.braddress, Address1=c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode from branch_master b,state s,city c ,district d where s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid=" + Session["FRID"].ToString() + "";
        }
        DataTable PDPdt = objDUT.GetDataTable(query1);
        if (PDPdt.Rows.Count > 0)
        {
            lblPDPtype.Text = PDPdt.Rows[0]["brNameTy"].ToString();
            lblPDPAddress1.Text = PDPdt.Rows[0]["Address"].ToString() + ", " + PDPdt.Rows[0]["Address1"].ToString();
            lblPDPAddress2.Text = "Mobile : " + PDPdt.Rows[0]["MobileNo"].ToString() + ", Email : " + PDPdt.Rows[0]["EmailId"].ToString();
            if (PDPdt.Rows[0]["TIN"].ToString().Trim() != "")
            {
                lblCST.Text = "TIN/GRN : " + PDPdt.Rows[0]["TIN"].ToString();
            }
            labelfooterPhone.Text = PDPdt.Rows[0]["mobileNo"].ToString();
            labelfooterFax.Text = PDPdt.Rows[0]["FAX"].ToString();
        }


        //Dist. Details
        lbldistributorname.Text = dt.Rows[0]["Bname"].ToString();
        int SUBID = Convert.ToInt32(dt.Rows[0]["SubID"].ToString());
        if (SUBID == 2)
        {
            lblcustomerid.Text = "Distributor ID : " + objDUT_Service.GetScalar("select loginID from member_master where regno=" + dt.Rows[0]["regno"].ToString() + "").ToString();
        }
        else if (SUBID == 1)
        {
            //MFA Retails SUBID=2
            lblcustomerid.Text = "Customer Email : " + objDUT.GetScalar("select custemail from customer_master where Custid=" + dt.Rows[0]["CustId"].ToString() + "").ToString();
        }
        lbldistad1.Text = dt.Rows[0]["baddress"].ToString();
        lbldisad3.Text = "Mobile: " + dt.Rows[0]["Bphone"].ToString();
        lblemail.Text = "Email: " + dt.Rows[0]["Bmail"].ToString();
        lbldistributornameC.Text = dt.Rows[0]["Sname"].ToString();
        lbldistad1C.Text = dt.Rows[0]["Saddress"].ToString();
        lbldisad3C.Text = "Mobile: " + dt.Rows[0]["Sphone"].ToString();
        lblemailC.Text = "Email: " + dt.Rows[0]["smail"].ToString();
        // Order Details
        Label13.Text = string.Format("{0:dd/MM/yyyy}", dt.Rows[0]["invdate"]);

        lblstockpointname.Text = "Bill Used By : " + dt1.Rows[0]["name"].ToString() + "(" + dt1.Rows[0]["brcode"].ToString() + ")";
        lblorder_no.Text = "Order No. : " + dt.Rows[0]["orderno"].ToString();
        lblinvoice_no.Text = "Invoice No. : " + dt1.Rows[0]["invno"].ToString();
        lblshippingmethod.Text = "Shipping Method : " + dt.Rows[0]["DispatchMode"].ToString();
        if (dt.Rows[0]["CourierName"].ToString().Trim() != "N/A")
        {
            lblcourierName.Text = "Courier Name : " + dt.Rows[0]["CourierName"].ToString();
        }
        if (dt.Rows[0]["TrackingNo"].ToString().Trim() != "N/A")
        {
            lbltrackingNo.Text = "Tracking No. : " + dt.Rows[0]["TrackingNo"].ToString();
        }

        lblsubpointcaption.Text = objDUT.GetScalar("select s.PointCaption from subscription_master s,Customer_master cm where cm.subid=s.subid and cm.custid=(select custid from product_order where mpoid=" + Request.QueryString[0].ToString() + ")").ToString();
        // Saved Amount
    }
    public void CompanyDetails()
    {
        string address = comSettings.Company_Address;
        lbl_Companyname.Text = comSettings.CompanyName;
        lbl_fax.Text = "http://mineralsforall.in";
        lbl_tin.Text = "info@mineralsforall.com";
        lbl_comAddress.Text = address;
        int i = address.Length;
    }
    protected string Getno()
    {
        ++i;
        return i.ToString();
    }
    protected string FillSerialNumber()
    {
        i = i + 1;
        return i.ToString();
    }
    protected void bindgrid()
    {

        string query = @"select POD.ProductID,offerprice=pod.MRP, p.pcode,p.pname,Orderqty=POD.quantity,Shipqty=POD.quantity,Piece=case when POD.quantity>1 then 'Pieces' else 'Piece' end,POD.mrp,POD.dp,PO.paymentmode,PO.paymentdate,POD.Points,POD.quantity,(POD.discount) as TotalDiscount,(POD.mrp * POD.quantity)as totalmrp,(POD.dp * POD.quantity)as totaldp, (POD.Points * POD.quantity) as totalpoits,taxAmount=isnull(pod.vat,'0.00'),taxrate=isnull(pod.vatrate,'0') from product_master p left outer join   product_order_details POD on p.pid=POD.productid left outer join product_order PO on PO.MPOID=POD.MPOID where PO.MPOID=" + Request.QueryString[0].ToString() + "";
        DataTable table = objDUT.GetDataTable(query);
        if (table.Rows.Count > 0)
        {
            GridView1.DataSource = table;
            GridView1.DataBind();
        }
        else
        {
            table.Dispose();
            GridView1.DataSource = table;
            GridView1.DataBind();
        }
        DataTable dt_Tax = CurrentInventory.getInvoiceTaxDetails(Convert.ToInt64(Request.QueryString[0].ToString()), "GetTax"); //objDUT.GetDataTable("select ptc.class+ ' '+cast(pd.vatrate as varchar)+' %' as taxclass,price=((sum(totalamount))/(1+(pd.vatrate/100))),sum(pd.vat) as vatAmt,sum(totalamount) as netamount from ProductTaxClass ptc,product_master p,product_order_details pd where p.ptcid=ptc.ptcid and pd.ProductID=p.pid and pd.mpoid='" + n1 + "' group by ptc.class,pd.vatrate");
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
    Double Totalamt = 0;
    Double TotalTaxamt = 0;
    protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Label lbltotaltaxamt = (Label)e.Item.FindControl("lbltotaltaxamt");
            TotalTaxamt += Convert.ToDouble(lbltotaltaxamt.Text.Trim());
            Label lbltotalamt = (Label)e.Item.FindControl("lbltotalamt");
            Totalamt += Convert.ToDouble(lbltotalamt.Text.Trim());
        }
        if (e.Item.ItemType == ListItemType.Footer)
        {
            Label lbltotaltaxamt1 = (Label)e.Item.FindControl("lbltotaltaxamt1");
            lbltotaltaxamt1.Text = string.Format("{0:f}", TotalTaxamt);
            Label lbltotalamt1 = (Label)e.Item.FindControl("lbltotalamt1");
            lbltotalamt1.Text = string.Format("{0:f}", Totalamt);
        }
    }
    int totalBillItems = 0, totalbillQTY = 0;
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Label lblshipqty = (Label)e.Item.FindControl("lblshipqty");
            Label lblretails = (Label)e.Item.FindControl("lblretails");
            Label lbltotalpoints = (Label)e.Item.FindControl("lbltotalpoints");
            Label lbldp = (Label)e.Item.FindControl("lbldp");
            Label lbldiscount = (Label)e.Item.FindControl("lbldiscount");
            Label lblsubtotaldp = (Label)e.Item.FindControl("lblsubtotaldp");
            Label lbloffer = (Label)e.Item.FindControl("lbloffer");
            Label lbltax = (Label)e.Item.FindControl("lbltax");
            HiddenField Pid = (HiddenField)e.Item.FindControl("Pid");

            int iscombo = Convert.ToInt32(objDUT.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + Pid.Value + ""));
            if (iscombo == 1)
            {
                lbltax.Text = "N/A";
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                DataTable dtCOM = objDUT.GetDataTable(@"select Gpoints=0,GMRP=cd.MRP,Gdiscount=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=isnull(cd.dp,cd.MRP),GtaxAmount=isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + hf_sid.Value + ",isnull(cd.dp,cd.mrp)),0), GTRP=0,GTAmount=cd.dp*(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + hf_sid.Value + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid=" + Pid.Value + " order by cd.dp desc");
                GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                if (dtCOM.Rows.Count > 0)
                {
                    lbldiscount.Text = string.Format("{0:f}", Convert.ToDecimal(lbloffer.Text) - Convert.ToDecimal(lbldp.Text));
                    GridView2.DataSource = dtCOM;
                    GridView2.DataBind();
                    GridView2.Visible = true;
                    trcombo.Visible = true;
                }
            }
            totaloffer = totaloffer + Convert.ToDouble(lbloffer.Text) * Convert.ToInt32(lblshipqty.Text);
            footersubtotal = footersubtotal + Convert.ToDouble(lblsubtotaldp.Text);
            totaldiscount = totaldiscount + Convert.ToDouble(lbldiscount.Text);
            totalPoits = totalPoits + Convert.ToDouble(lbltotalpoints.Text);

        }
        if (e.Item.ItemType == ListItemType.Footer)
        {

            h1discount.Value = totaldiscount.ToString();
            h2totalfoot.Value = footersubtotal.ToString();
            Label footerlbltotalRP = (Label)e.Item.FindControl("footerlbltotalRP");
            footerlbltotalRP.Text = String.Format("{0:f}", footersubtotal);
            h3finaltotal.Value = String.Format("{0:f}", footersubtotal);
            lbldiscount.Text = String.Format("{0:f}", totaldiscount);
            lblSubTotal.Text = String.Format("{0:f}", totaloffer);
            lbltaxicludsubtotal.Text = String.Format("{0:f}", footersubtotal);
            lbltaxincludtotal.Text = String.Format("{0:f}", Math.Round(footersubtotal / .5, 0) * .5); //Roud Up
            lbltotalPoints.Text = String.Format("{0:f}", totalPoits);
            lbAmtWords.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lbltaxincludtotal.Text).ToString())));
            lblsaveamountCDD.Text = string.Format("{0:f}", Convert.ToDecimal(lblSubTotal.Text) - Convert.ToDecimal(lbltaxicludsubtotal.Text));
        }

    }


}
