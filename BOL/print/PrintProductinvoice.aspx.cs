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

public partial class Alex_AdminPanel_PrintProductinvoice : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataUtility_Service objDUT_Service = new DataUtility_Service();
    CompanySettings comSettings;
    Utility objUT = new Utility();
    string n1, n2, query, n3, query2;
    DataTable dt;
    int i;
    double totalbv = 0, footersubtotal = 0, totaldiscount = 0, totalPoits = 0, totaloffer=0;
    double totabam = 0;
    NumberToEnglish ne = new NumberToEnglish();
    protected void Page_Load(object sender, EventArgs e)
    {
        comSettings = Session["CompanySettings"] as CompanySettings;
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        if (!Page.IsPostBack)
        {
            if (Session["BFID"] == null)
            {
                Response.Redirect("../Login.aspx");
            }
            CompanyDetails();
            bindgrid();
            bindList();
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
          

            //------------------ 
            if (n2 != "0")
            {
                query = @"
select Cust.SubID,po.paymentdate,po.invdate,po.regno,po.custid,PO.baddress,po.Saddress,po.custid,Smail=po.Semail,Bmail=po.billemail,(po.SName)as Sname,(po.BName)as Bname,Sphone=po.SPhone,Bphone=po.bilPhone,SPincode=po.spincode,Bpincode=po.bpincode,SState=S1.statename,BState=S2.statename,SCity=C1.cityname,BCity=C2.cityname,SDistname=D1.distname,BDistname=D2.distname,
po.totalquantity from  product_order po ,state S1,state S2 ,district D1,district D2 ,city C1 ,city C2,Customer_master Cust 
where po.ssid=S1.sid and po.bsid=S2.sid and po.scityid=C1.ctid and po.bctid=C2.ctid and po.sdistid=D1.distid and po.bdistid=D2.distid and po.custid=Cust.CustID and po.orderno='" + n1 + "'";
               /* query = @"select m.emailid,m.loginid,(m.fname+space(1)+isnull(m.lname,''))as name,m.mobile,m.address,m.pincode,S.statename,c.cityname,d.distname,
                          po.quantity from member_master m left outer join product_order po on m.regno=PO.regno left outer join
                          state s on m.sid=s.sid left outer join district d on m.district=d.distid left outer join city c on m.ctid=c.ctid 
                          where po.orderno='" + n1 + "'";*/
                query2 = @"select bm.brname as name,bm.braddress as address,bm.emailid as email,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,product_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.brid=bm.brid and po.orderno='" + n1 + "'";
            }
            else
            {

                query = @"
select Cust.SubID,po.paymentdate,po.invdate,po.regno,po.custid,PO.baddress,po.Saddress,po.custid,Smail=po.Semail,Bmail=po.billemail,(po.SName)as Sname,(po.BName)as Bname,Sphone=po.SPhone,Bphone=po.bilPhone,SPincode=po.spincode,Bpincode=po.bpincode,SState=S1.statename,BState=S2.statename,SCity=C1.cityname,BCity=C2.cityname,SDistname=D1.distname,BDistname=D2.distname,
po.totalquantity from  product_order po ,state S1,state S2 ,district D1,district D2 ,city C1 ,city C2,Customer_master Cust 
where po.ssid=S1.sid and po.bsid=S2.sid and po.scityid=C1.ctid and po.bctid=C2.ctid and po.sdistid=D1.distid and po.bdistid=D2.distid and po.custid=Cust.CustID and po.orderno='" + n1 + "'";
                query2 = @"select bm.brname as name,bm.pincode,bm.braddress as address,bm.emailid as email,isnull(po.invno,'N/A') as invno,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,product_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.brid=bm.brid and po.orderno='" + n1 + "'";
            }
            dt = objDUT.GetDataTable(query);
            DataTable dt1 = objDUT.GetDataTable(query2);
            DateTime t = Convert.ToDateTime(dt.Rows[0]["paymentdate"].ToString());
            /// PDP Details 
            lblPDPtype.Text = objDUT.GetScalar("select ('PDP '+ +'('+case when Franchisee=0 then 'B' when Franchisee=1 then 'F' else 'Warehouse' end+')') as brName from branch_master where  brid=" + Session["BFID"] + "").ToString();
            lblPDPName.Text = objDUT.GetScalar("select (brname+' ( '+brcode+' ) ') as brName from branch_master where  brid=" + Session["BFID"] + "").ToString();
            string query1 = "select b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId, Address=b.braddress, Address1=c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode from branch_master b,state s,city c ,district d where s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid=" + Session["BFID"].ToString() + "";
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
                //Grahak Power SUBID=1 by using Custid>>SubID(Custumer_master), LoginID >> regno(Product_order (regno))
                lblDistributortype.Text = "Distributor ID";
                lbldisID.Text = objDUT_Service.GetScalar("select loginID from member_master where regno=" + dt.Rows[0]["regno"].ToString() + "").ToString();// dt.Rows[0]["loginID"].ToString();
            }
            else if (SUBID == 2)
            {
                //Minerals For All RETAILS SUBID=2
                lblDistributortype.Text = "Customer Email";
                lbldisID.Text = objDUT.GetScalar("select custemail from customer_master where Custid=" + dt.Rows[0]["CustId"].ToString() + "").ToString();// dt.Rows[0]["loginID"].ToString();
            }
            else
            {
                //Golden Marketing SUBID=3 using Custid>>SubID(Custumer_master), LoginID >> regno(Product_order (regno))
               // lblDistributortype.Text = "Retails ID";
                //lbldisID.Text = objDUT_Service.GetScalar("select loginID from member_master where regno=" + dt.Rows[0]["custid"].ToString() + "").ToString();// dt.Rows[0]["loginID"].ToString();
            }
          //  lbldisID.Text =  dt.Rows[0]["loginID"].ToString();
            lbldistad1.Text = dt.Rows[0]["baddress"].ToString();
            lbldisad2.Text = dt.Rows[0]["BState"].ToString() + ", " + dt.Rows[0]["BCity"].ToString() + "-" + dt.Rows[0]["Bpincode"].ToString();
            lbldisad3.Text = "Mobile: " + dt.Rows[0]["Bphone"].ToString();
            lblemail.Text = "Email: " + dt.Rows[0]["Bmail"].ToString();
            lbldistributornameC.Text = dt.Rows[0]["Sname"].ToString();
            lbldistad1C.Text = dt.Rows[0]["Saddress"].ToString();
            lbldisad2C.Text = dt.Rows[0]["SState"].ToString() + ", " + dt.Rows[0]["SCity"].ToString() + "-" + dt.Rows[0]["Spincode"].ToString();
            lbldisad3C.Text = "Mobile: " + dt.Rows[0]["Sphone"].ToString();
            lblemailC.Text = "Email: " + dt.Rows[0]["smail"].ToString();
            // Order Details
            Label13.Text = string.Format("{0:dd/MM/yyyy}", dt.Rows[0]["invdate"]);
            lblorderno.Text = n1.ToString();
            lblinvoiceno.Text = dt1.Rows[0]["invno"].ToString();
            lblsubpointcaption.Text = objDUT.GetScalar("select s.PointCaption from subscription_master s,Customer_master cm where cm.subid=s.subid and cm.custid=(select custid from product_order where orderno='" + n1 + "')").ToString();


        }

    }

    public void CompanyDetails()
    {

        string address = comSettings.Company_Address;
        lbl_Companyname.Text = comSettings.CompanyName;
        lbl_fax.Text = comSettings.Company_Fax_Number;
        lbl_tin.Text = comSettings.Company_Tin_No;
        lblcompany.Text = comSettings.CompanyName;
        //lbltin.Text = (string)objDUT.GetScalar("Select isnull(Default_value,'')  from Company_Settings where ComID=18");
        //lblcomname.Text = lbl_Companyname.Text;
        //lblphoneNo.Text = lbl_phone.Text;
        //lblfaxno.Text = lbl_fax.Text;
        lbl_comAddress.Text = address;
        int i = address.Length;
       /* int i = address.Length;
        if (i > 40)
        {
            string address1 = address.Substring(0, i / 2);
            string address2 = address.Substring(i / 2, i / 2 - 1);
            lbl_comAddress.Text = address1;
            // lbladdress1.Text = address1;
            lbl_comAddress2.Text = address2;
            // lbladdress2.Text = address2;
        }
        else
        {
            lbl_comAddress.Text = address;
            lbl_comAddress2.Text = "";
        }*/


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
        n1 = Request.QueryString[0].ToString();
        string query = @"select ActualMR=((pod.Dp*100)/(100-pod.discountPer)),offerprice=pod.MRP*pod.quantity, p.pcode,p.pname,Orderqty=POD.quantity,Shipqty=POD.quantity,Piece=case when POD.quantity>1 then 'Pieces' else 'Piece' end,POD.mrp,POD.dp,PO.paymentmode,PO.paymentdate,POD.Points,POD.quantity,(POD.companydiscount)as TotalDiscount,(POD.mrp * POD.quantity)as totalmrp,(POD.dp * POD.quantity)as totaldp,
(POD.Points * POD.quantity) as totalpoits from product_master p left outer join   product_order_details POD on p.pid=POD.productid left outer join product_order PO on PO.MPOID=POD.MPOID where PO.orderno='" + n1 + "'";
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
            //GridView1.EmptyDataText = "No Details For This Invoice";

        }


    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {

    }

    protected void bindList()
    {

    }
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
            totaloffer = totaloffer + Convert.ToDouble(lbloffer.Text);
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
           // h3finaltotal.Value = String.Format("{0:f}", footersubtotal - totaldiscount);
            h3finaltotal.Value = String.Format("{0:f}", footersubtotal );
            lbldiscount.Text = String.Format("{0:f}",totaldiscount);
            lblSubTotal.Text = String.Format("{0:f}", totaloffer);
            lbltaxicludsubtotal.Text = String.Format("{0:f}", footersubtotal );
            //lbltaxincludtotal.Text = String.Format("{0:f}", footersubtotal - totaldiscount);
            lbltaxincludtotal.Text = String.Format("{0:f}", footersubtotal );
            lbltotalPoints.Text =String.Format("{0:f}", totalPoits);
            lbAmtWords.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lbltaxincludtotal.Text).ToString())));

        }
    }
    protected void ii_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("print/print_PrintProductInvoice.aspx?id=" + Request.QueryString[0].ToString());
    }
}
