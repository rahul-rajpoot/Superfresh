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


public partial class BO_printPOSprinter : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataUtility_Service objDUT_Service = new DataUtility_Service();
    CompanySettings comSettings;
    Utility objUT = new Utility();
    string n1, n2, query, n3, query2;
    DataTable dt;
    int i;
    double totalbv = 0, footersubtotal = 0, totaldiscount = 0, totalPoits = 0, totaloffer = 0;
    double totabam = 0;
    NumberToEnglish ne = new NumberToEnglish();
    protected void Page_Load(object sender, EventArgs e)
    {
        comSettings = Session["CompanySettings"] as CompanySettings;
        
        if (!Page.IsPostBack)
        {
            if (Session["FRID"] == null)
            {
                Response.Redirect("../Login.aspx");
            }
            if (Session["username"] != null)
            {
                lblSalemanId.Text = Session["username"].ToString();
            }
            else
            {
                Response.Redirect("../Login.aspx");
            }
            CompanyDetails();
            bindgrid();
            bindList();
            lbldatetime.Text = DateTime.UtcNow.AddMinutes(330).ToString();
            n1 = Request.QueryString[0].ToString();
            if (Request.QueryString.Count > 1)
            {
                n2 = Request.QueryString[0].ToString();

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

select po.invno,po.ReceiptNo,po.discountper,Cust.SubID,po.paymentdate,po.invdate,po.orderno,po.regno,po.custid,PO.baddress,po.Saddress,po.custid,Smail=po.Semail,Bmail=po.billemail,(po.SName)as Sname,(po.BName)as Bname,Sphone=po.SPhone,Bphone=po.bilPhone,SPincode=po.spincode,Bpincode=po.bpincode,SState=S1.statename,BState=S2.statename,SCity=C1.cityname,BCity=C2.cityname,
po.totalquantity from  product_order po ,state S1,state S2 ,city C1 ,city C2,Customer_master Cust 
where po.ssid=S1.sid and po.bsid=S2.sid and po.scityid=C1.ctid and po.bctid=C2.ctid and po.custid=Cust.CustID and po.mpoid=" + n1 + "";
                /* query = @"select m.emailid,m.loginid,(m.fname+space(1)+isnull(m.lname,''))as name,m.mobile,m.address,m.pincode,S.statename,c.cityname,d.distname,
                           po.quantity from member_master m left outer join product_order po on m.regno=PO.regno left outer join
                           state s on m.sid=s.sid left outer join district d on m.district=d.distid left outer join city c on m.ctid=c.ctid 
                           where po.orderno='" + n1 + "'";*/
                query2 = @"select bm.brname as name,bm.braddress as address,bm.emailid as email,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,product_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.brid=bm.brid and po.mpoid=" + n1 + "";
            }
            else
            {

                query = @"
select po.invno,po.ReceiptNo,po.discountper,Cust.SubID,po.paymentdate,po.invdate,po.orderno,po.regno,po.custid,PO.baddress,po.Saddress,po.custid,Smail=po.Semail,Bmail=po.billemail,(po.SName)as Sname,(po.BName)as Bname,Sphone=po.SPhone,Bphone=po.bilPhone,SPincode=po.spincode,Bpincode=po.bpincode,SState=S1.statename,BState=S2.statename,SCity=C1.cityname,BCity=C2.cityname,SDistname=D1.distname,BDistname=D2.distname,
po.totalquantity from  product_order po ,state S1,state S2 ,district D1,district D2 ,city C1 ,city C2,Customer_master Cust 
where po.ssid=S1.sid and po.bsid=S2.sid and po.scityid=C1.ctid and po.bctid=C2.ctid and po.sdistid=D1.distid and po.bdistid=D2.distid and po.custid=Cust.CustID and po.orderno='" + n1 + "'";
                query2 = @"select bm.brname as name,bm.pincode,bm.braddress as address,bm.emailid as email,isnull(po.invno,'N/A') as invno,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,product_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.brid=bm.brid and po.mpoid=" + n1 + "";
            }
            dt = objDUT.GetDataTable(query);
            DataTable dt1 = objDUT.GetDataTable(query2);
            DateTime t = Convert.ToDateTime(dt.Rows[0]["paymentdate"].ToString());
            /// PDP Details 
            //int check = Convert.ToInt32( Session["BFID"].ToString());
           // lblPDPtype.Text = objDUT.GetScalar("select ('PDP '+ +'('+case when Franchisee=0 then 'B' when Franchisee=1 then 'F' else 'Warehouse' end+')') as brName from branch_master where  brid=" + Session["FRID"] + "").ToString();
            
            lblPDPName.Text = objDUT.GetScalar("select (brname+' ( '+brcode+' ) ') as brName from branch_master where  brid=" + Session["FRID"] + "").ToString();
            string query1 = "select b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId, Address=b.braddress, Address1=c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode from branch_master b,state s,city c ,district d where s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid=" + Session["FRID"].ToString() + "";
            DataTable PDPdt = objDUT.GetDataTable(query1);
            if (PDPdt.Rows.Count > 0)
            {
                lblPDPAddress2.Text = "Mobile:" + PDPdt.Rows[0]["MobileNo"].ToString() + ", Email:" + PDPdt.Rows[0]["EmailId"].ToString();
                lblPDPAddress1.Text = PDPdt.Rows[0]["Address"].ToString() + ", " + PDPdt.Rows[0]["Address1"].ToString();
            }
            //Dist. Details
           // lbldistributorname.Text = dt.Rows[0]["Bname"].ToString();
            lblmdiscount.Text =string.Format("{0:0}", dt.Rows[0]["discountper"]).ToString()+"%";
            int SUBID = Convert.ToInt32(dt.Rows[0]["SubID"].ToString());
            if (SUBID == 1)
            {
                //Grahak Power SUBID=1 by using Custid>>SubID(Custumer_master), LoginID >> regno(Product_order (regno))
                //incase of MFA
                lblDistributortype.Text = "Email";
                lbldisID.Text = objDUT.GetScalar("select custemail from customer_master where Custid=" + dt.Rows[0]["CustId"].ToString() + "").ToString();// dt.Rows[0]["loginID"].ToString();
           
              
             }
            else if (SUBID == 2)
            {
                //MFA Retails SUBID=2
                //incase of grahak
                lblDistributortype.Text = "DID";
                lbldisID.Text = objDUT_Service.GetScalar("select loginID from member_master where regno=" + dt.Rows[0]["regno"].ToString() + "").ToString();// dt.Rows[0]["loginID"].ToString();
     
                }
            else
            {
                //Golden Marketing SUBID=3 using Custid>>SubID(Custumer_master), LoginID >> regno(Product_order (regno))
                // lblDistributortype.Text = "MFA ID";
                //lbldisID.Text = objDUT_Service.GetScalar("select loginID from member_master where regno=" + dt.Rows[0]["custid"].ToString() + "").ToString();// dt.Rows[0]["loginID"].ToString();
            }
            //  lbldisID.Text =  dt.Rows[0]["loginID"].ToString();
         
            // Order Details
           // Label13.Text = string.Format("{0:dd/MM/yyyy}", dt.Rows[0]["invdate"]);
            lblorderno.Text = dt.Rows[0]["orderno"].ToString(); 
            lblinvoiceno.Text = dt.Rows[0]["invno"].ToString();
            lblreceivedno.Text ="#"+dt.Rows[0]["ReceiptNo"].ToString();
           
            //lblsubpointcaption.Text = objDUT.GetScalar("select s.PointCaption from subscription_master s,Customer_master cm where cm.subid=s.subid and cm.custid=(select custid from product_order where orderno='" + n1 + "')").ToString();
            lblbalance.Text = lbltaxincludtotal.Text;
            //lblcash.Text = string.Format("{0:f}",Convert.ToDouble(Session["cashAmount"].ToString()));
            //lblchangedue.Text = string.Format("{0:f}",(Convert.ToDouble(lbltaxincludtotal.Text) - Convert.ToDouble(Session["cashAmount"].ToString())));

        }

    }

    public void CompanyDetails()
    {

        string address = comSettings.Company_Address;
        imglogo.ImageUrl = comSettings.Company_Logo;

        lblcompany.Text = comSettings.CompanyName;
        lblVat.Text = objDUT.GetScalar("select default_value from company_settings where caption='Company Tin No'").ToString();
        lblComEmail.Text = "info@mineralsforall.com";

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
        n1 = Request.QueryString[0].ToString();
        string query = @"select pod.productID, pod.dp,offerprice=pod.OP*pod.quantity, p.pcode,p.pname,Orderqty=POD.quantity,Shipqty=POD.quantity,Piece=case when POD.quantity>1 then 'Pieces' else 'Piece' end,POD.mrp,POD.dp,PO.paymentmode,PO.paymentdate,POD.Points,POD.quantity,(POD.companydiscount)as TotalDiscount,(POD.mrp * POD.quantity)as totalmrp,(POD.dp * POD.quantity)as totaldp,
(POD.Points * POD.quantity) as totalpoits, (po.discount+po.companydiscount) as savedamount from product_master p left outer join   product_order_details POD on p.pid=POD.productid left outer join product_order PO on PO.MPOID=POD.MPOID where PO.mpoid=" + n1 + "";
        DataTable table = objDUT.GetDataTable(query);
        if (table.Rows.Count > 0)
        {
            GridView1.DataSource = table;
            GridView1.DataBind();
            lblnoofitems.Text = table.Rows.Count.ToString();
            lblsavedAmt.Text = string.Format("{0:f}", table.Rows[0]["savedamount"]).ToString();


        }
        else
        {
            table.Dispose();
            GridView1.DataSource = table;
            GridView1.DataBind();
        }
        //GridView1.EmptyDataText = "No Details For This Invoice";

        DataTable dt_Tax = CurrentInventory.getInvoiceTaxDetails(Convert.ToInt64(n1), "GetTax"); //objDUT.GetDataTable("select ptc.class+ ' '+cast(pd.vatrate as varchar)+' %' as taxclass,price=((sum(totalamount))/(1+(pd.vatrate/100))),sum(pd.vat) as vatAmt,sum(totalamount) as netamount from ProductTaxClass ptc,product_master p,product_order_details pd where p.ptcid=ptc.ptcid and pd.ProductID=p.pid and pd.mpoid='" + n1 + "' group by ptc.class,pd.vatrate");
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

    Double TotalTaxamt = 0;
    Double Totalamt = 0;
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
            Label lbltotalpointsG = (Label)e.Item.FindControl("lbltotalpoints");
            Label lblMRP = (Label)e.Item.FindControl("lblMRP");
            Label lbldiscount = (Label)e.Item.FindControl("lbldiscount");
            Label lblsubtotaldp = (Label)e.Item.FindControl("lblsubtotaldp");
            Label lbloffer = (Label)e.Item.FindControl("lbloffer");
            Label lblpid = (Label)e.Item.FindControl("lblpid");

            HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
            int iscombo = Convert.ToInt32(objDUT.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + lblpid.Text + ""));
            if (iscombo == 1)
            {
                lbldiscount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblMRP.Text) * Convert.ToDecimal(lblshipqty.Text)) - Convert.ToDecimal(lblsubtotaldp.Text));
                DataTable dt = objDUT.GetDataTable(@"select Gpoints=0,GMRP=cd.MRP,Gdiscount=0,OPSP=0,GtaxAmount=0, GTRP=0,GTAmount=(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + ")*cd.dp,(p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid=" + lblpid.Text + "");
                GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                GridView2.DataSource = dt;
                GridView2.DataBind();
                GridView2.Visible = true;
                trcombo.Visible = true;
            }

            totaloffer = totaloffer + (Convert.ToDouble(lblMRP.Text) * Convert.ToDouble(lblshipqty.Text));
            footersubtotal = footersubtotal + Convert.ToDouble(lblsubtotaldp.Text);
            totaldiscount = totaldiscount + Convert.ToDouble(totaloffer - footersubtotal);
            totalPoits = totalPoits + Convert.ToDouble(lbltotalpointsG.Text);
            lblSubTotal.Text = String.Format("{0:f}", totaloffer);
            lbltaxicludsubtotal.Text = String.Format("{0:f}", footersubtotal);
            lbldiscountResult.Text = String.Format("{0:f}", (Convert.ToDouble(lblSubTotal.Text) - Convert.ToDouble(lbltaxicludsubtotal.Text)));
            lbltaxincludtotal.Text = String.Format("{0:f}", Math.Round(footersubtotal / .5, 0) * .5);
            lbltotalpoints.Text = String.Format("{0:f}", totalPoits);
            //lblnoofitems.Text = GridView1.Items.Count.ToString();
        }
       
    }
    protected void ii_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("print/print_PrintProductInvoice.aspx?id=" + Request.QueryString[0].ToString());
    }
}
