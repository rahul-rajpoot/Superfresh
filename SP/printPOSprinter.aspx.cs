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
    //DataUtility_Service objDUT_Service = new DataUtility_Service();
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
       
        if (!Page.IsPostBack)
        {
            if (Session["BFID"] == null)
            {
                Response.Redirect("~/SP/Login.aspx");
            }
            
            CompanyDetails();
            bindgrid();
            bindList();
            lbldatetime.Text = DateTime.UtcNow.AddMinutes(330).ToString();
            n1 = Request.QueryString[0].ToString();
            if (Request.QueryString.Count > 0)
            {
                n2 = Request.QueryString[0].ToString();

            }
            else
            {
                n2 = "0";
            }
           
            //  pintLink.Attributes["href"] = "print/print_PrintProductInvoice.aspx?id=" + n2;

            DataTable dt1 = null;
            //------------------ 
            if (n2 != "0")
            {
                query = @"select po.regno,po.brid,po.orderno,po.invno,po.orderdate,po.invdate,po.regno,po.totaldp,po.totalAmount,po.totalbv,po.paymentmode,po.paymentdate,po.dispatchmode,po.SAddress,po.semail,po.receiptno  from   product_order po where   po.mpoid=" + n2 + "";
               
            }
            dt = objDUT.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                query = @"select DID=m.loginID,name=M.title+M.fName+' '+m.lname from member_master m  where  m.regno =" + dt.Rows[0]["regno"] + "";

                dt1 = objDUT.GetDataTable(query);
                lbldisID.Text = dt1.Rows[0]["DID"].ToString(); 
            
            }
            DateTime t = Convert.ToDateTime(dt.Rows[0]["paymentdate"].ToString());
            /// PDP Details 
          
            string query1 = "select b.TIN, b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId, Address=b.braddress, Address1=c.Cityname +', '+ d.distname+', '+s.statename+'-'+b.pincode from branch_master b,state s,city c ,district d, product_order po where s.sid=b.sid and b.ctid=c.CTID and b.distid=d.distid and b.brid=po.brid and po.mpoid=" + n2 + "";
            DataTable PDPdt = objDUT.GetDataTable(query1);
            if (PDPdt.Rows.Count > 0)
            {
                lblPDPtype.Text = "Distributor Stock Point (DSP)";
                lblPDPName.Text = PDPdt.Rows[0]["brname"].ToString();
                lblVat.Text = PDPdt.Rows[0]["TIN"].ToString();
                lblSalemanId.Text = PDPdt.Rows[0]["brname"].ToString();
                lblPDPAddress2.Text = "Mobile:" + PDPdt.Rows[0]["MobileNo"].ToString() + ", Email:" + PDPdt.Rows[0]["EmailId"].ToString();
                lblPDPAddress1.Text = PDPdt.Rows[0]["Address"].ToString() + ", " + PDPdt.Rows[0]["Address1"].ToString();
            }
            //Dist. Details
           // lbldistributorname.Text = dt.Rows[0]["Bname"].ToString();
            lblmdiscount.Text = "";// string.Format("{0:0}", dt.Rows[0]["discountper"]).ToString() + "%";
            
         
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

        DataTable dtCom = getSellerData.GetCompanyDetails(1);
        if (dtCom.Rows.Count > 0)
        {
            lbl_Companyname.Text = dtCom.Rows[0]["Companyname"].ToString();

            lblcompany.Text = dtCom.Rows[0]["ComAddress"].ToString();
        }
        //lblVat.Text = "29751252694";
       // lblComEmail.Text = "info@mydivinenoni.com";

         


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
        DataTable table = getSellerData.GetOrderdetails(Convert.ToInt64(Request.QueryString[0].ToString()), Convert.ToInt32(Session["BFID"]), 0, "POS");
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

        DataTable dt_Tax = getSellerData.getInvoiceTaxDetails(Convert.ToInt64(Request.QueryString[0].ToString()), "GetTax"); //objDUT.GetDataTable("select ptc.class+ ' '+cast(pd.vatrate as varchar)+' %' as taxclass,price=((sum(totalamount))/(1+(pd.vatrate/100))),sum(pd.vat) as vatAmt,sum(totalamount) as netamount from ProductTaxClass ptc,product_master p,product_order_details pd where p.ptcid=ptc.ptcid and pd.ProductID=p.pid and pd.mpoid='" + n1 + "' group by ptc.class,pd.vatrate");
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
         
    }
}
