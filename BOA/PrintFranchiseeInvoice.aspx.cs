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

public partial class Logistics_PrintFranchiseeInvoice : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    
    CompanySettings comSettings;
    Utility objUT = new Utility();
    string n1, n2, query, n3, query2, query3;
    DataTable dt;
    int i;

    double totabam = 0, TotalHC = 0, taxrate = 0;
    NumberToEnglish ne = new NumberToEnglish();
    protected void Page_Load(object sender, EventArgs e)
    {
        comSettings = Session["CompanySettings"] as CompanySettings;
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        if (!Page.IsPostBack)
        {
            if (Session["ADID"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            CompanyDetails();
          
           
            n1 = Request.QueryString[0].ToString();
           

            //  pintLink.Attributes["href"] = "print/print_PrintProductInvoice.aspx?id=" + n2;
            // Label13.Text = DateTime.Now.ToString("dd/MM/yyyy");

            //------------------ 
            if (n1 != "0")
            {
                query = @"select p.pcode,p.Pname,MRP=red.MRP,p.ptcid, p.comodity_id,Piece=case when red.QTY>1 then 'Pieces' else 'Piece' end,p.Dmargin,DP=RED.PurPrice,RED.QTY ,FP=red.VendorCost*red.QTY,TaxRate=Red.taxrate,red.taxHead from product_master p, re_de_note_details red where red.pid=p.pid and red.re_de_id=" + n1 + "";
                query2 = @"select bm.brcode,re.invoiceno,re.noteCode, Address1=c.Cityname +', '+s.statename+'-'+bm.pincode,re.recievedON,Bm.mobileNo,bm.contactPerson,TONAME=bm.brname+'('+bm.brcode+')',BRTIN=isnull(bm.Tin,'N/A'),bm.braddress as FMaddress,bm.emailid as email,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,Re_de_note RE ,purchase_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.transferTO=bm.brid and po.poid=Re.poid and re.Note_type='TIN' and re.re_de_ID=" + n1 + "";
                query3 = @"select franchiseeType=case when bm.franchisee=1 then 'DSP' when bm.franchisee=2 then 'WH' when bm.franchisee=3 then 'MSS' else 'NSP' end,  BM.sid,BM.FAX,TrackingNo=isnull(re.TrackingNo,'N/A'),DispatchMode=isnull(re.DispatchMode,'N/A'),CourierName=isnull(re.CourierName,'N/A'), bm.brcode,re.invoiceno,re.noteCode, Address1=c.Cityname +', '+s.statename+'-'+bm.pincode,re.recievedON,Bm.mobileNo,bm.contactPerson,FROMNAME=bm.brcode,BRTIN=isnull(bm.Tin,'N/A'),bm.braddress as FMaddress,bm.emailid as email,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,Re_de_note RE ,purchase_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.transferFRom=bm.brid and po.poid=Re.poid and re.Note_type='TIN' and re.re_de_ID=" + n1 + "";
            }


            DataTable dtInvoiceDT = objDUT.GetDataTable(query);
            DataTable dtTODetails = objDUT.GetDataTable(query2);
            DataTable dtFROMDetails = objDUT.GetDataTable(query3);

            if (dtFROMDetails.Rows.Count > 0)
            {


                /// Ware House Details 
                lblPDPtype.Text = "Bill By: " + dtFROMDetails.Rows[0]["franchiseeType"].ToString();
                lblPDPName.Text =""+ dtFROMDetails.Rows[0]["FROMNAME"].ToString();
                labelfooterPhone.Text = dtFROMDetails.Rows[0]["mobileNo"].ToString();
                labelfooterFax.Text = dtFROMDetails.Rows[0]["FAX"].ToString();
                ViewState["PDPSID"] = dtFROMDetails.Rows[0]["sid"].ToString();


                lblVat.Text = "TIN/GRN:";
                lblCST.Text = dtFROMDetails.Rows[0]["BRTIN"].ToString();
                lblPDPAddress2.Text = "Mobile:" + dtFROMDetails.Rows[0]["MobileNo"].ToString() + ", Email:" + dtFROMDetails.Rows[0]["email"].ToString();
                lblPDPAddress1.Text = dtFROMDetails.Rows[0]["FMaddress"].ToString() + ", " + dtFROMDetails.Rows[0]["Address1"].ToString();

                //Dist. Details
                lbldistributorname.Text = dtTODetails.Rows[0]["TONAME"].ToString();
                lblDistributortype.Text = "Dispatched by";
                //lbldisID.Text = dtTODetails.Rows[0]["brcode"].ToString();

                //  lbldisID.Text =  dt.Rows[0]["loginID"].ToString();
                lbldistad1.Text = dtTODetails.Rows[0]["Address1"].ToString();

                lbldisad3.Text = "Mobile: " + dtTODetails.Rows[0]["MobileNo"].ToString();
                lblemail.Text = "Email: " + dtTODetails.Rows[0]["email"].ToString();
                lbldistributornameC.Text = dtTODetails.Rows[0]["TONAME"].ToString();
                lbldistad1C.Text = dtTODetails.Rows[0]["Address1"].ToString();
                //lbldisad2C.Text = dt.Rows[0]["SState"].ToString() + ", " + dt.Rows[0]["SCity"].ToString() + "-" + dt.Rows[0]["Spincode"].ToString();
                lbldisad3C.Text = "Mobile: " + dtTODetails.Rows[0]["MobileNo"].ToString();
                lblemailC.Text = "Email: " + dtTODetails.Rows[0]["email"].ToString();
                // Order Details
                Label13.Text = string.Format("{0:dd/MM/yyyy}", dtTODetails.Rows[0]["recievedON"]);
                lblorderno.Text = dtFROMDetails.Rows[0]["noteCode"].ToString();
                lblinvoiceno.Text = dtFROMDetails.Rows[0]["invoiceno"].ToString();
                // Shipping Details
                lblcourierName.Text = dtFROMDetails.Rows[0]["CourierName"].ToString();
                lblshippingmethod.Text = dtFROMDetails.Rows[0]["DispatchMode"].ToString();
                lbltrackingNo.Text = dtFROMDetails.Rows[0]["TrackingNo"].ToString();
                bindgrid();
            }
            //else
            //{
            //    head12.Visible = false;
            //    LBLMSG.Visible = true;
            //    LBLMSG.Text = "No Record Found For Selected Parameter";
            //    LBLMSG.ForeColor = System.Drawing.Color.Red;
            //}

        }

    }

    public void CompanyDetails()
    {
        DataTable dtCom = new DataTable();
        dtCom = getSellerData.GetCompanyDetails(0);
            if(dtCom.Rows.Count>0)
            {

                lbl_Companyname.Text = dtCom.Rows[0]["CompanyName"].ToString();
                lbl_fax.Text = dtCom.Rows[0]["PhoneNomber"].ToString();
                lbl_tin.Text = dtCom.Rows[0]["ComTIN"].ToString();
                lblcompany.Text = dtCom.Rows[0]["CompanyName"].ToString();

                lbl_comAddress.Text = dtCom.Rows[0]["ComAddress"].ToString();
        
       
            }
        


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
       // string queryd = @"select p.pid,p.pcode,p.Pname,MRPT=red.MRP*red.qty,handlingcharge=re.handlingcharge,HdCharge=red.ExpCost,red.Batchno,MRP=red.MRP,p.ptcid,Piece=case when red.QTY>1 then 'Pieces' else 'Piece' end,Dmargin=RED.PurPrice-RED.VendorCost,DP=RED.VendorCost,RED.QTY ,FP= red.Unitprice-(red.UnitPrice*red.taxrate/100) ,FPT=(red.Unitprice-(red.UnitPrice*red.taxrate/100))*red.QTY,TaxRate=Red.taxrate,red.taxHead from product_master p,re_de_note re, re_de_note_details red where re.re_De_id=red.re_de_id and red.pid=p.pid and red.re_de_id=" + n1 + "";
        string queryd = @"select p.pid,p.pcode,p.Pname,MRPT=red.MRP*red.qty,handlingcharge=re.handlingcharge,HdCharge=red.ExpCost,red.Batchno,MRP=red.MRP,p.ptcid,Piece=case when red.QTY>1 then 'Pieces' else 'Piece' end,Dmargin=RED.PurPrice-RED.VendorCost,DP=RED.VendorCost,RED.QTY ,FP=(red.VendorCost*100)/(100+red.taxrate) ,FPT=(red.VendorCost)*red.QTY,TaxRate=Red.taxrate,red.taxHead from product_master p,re_de_note re, re_de_note_details red where re.re_De_id=red.re_de_id and red.pid=p.pid and red.re_de_id=" + n1 + "";
       
        DataTable table = objDUT.GetDataTable(queryd);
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

        DataTable dt_Tax = getSellerData.getfranchisee_Invoice(Convert.ToInt64(n1), "GetTax"); //objDUT.GetDataTable("select red.TaxHead+ ' '+cast(red.TaxRate as varchar)+' %' as taxclass,price=((sum(red.qty*red.vendorcost)/((1)+(red.taxrate/100)))),vatAmt=((sum(red.qty*red.vendorcost)/((1)+(red.taxrate/100)))*(red.taxrate/100))  ,sum(red.qty*red.vendorCost) as netamount from re_de_note_details red where red.re_DE_ID=" + n1 + " group by red.TaxHead,red.TaxRate");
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
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {

    }

    decimal taxAmounrshow = 0;
    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    { 
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {     
            Label lblshipqty = (Label)e.Item.FindControl("lblqty");
           // Label lblhdcharge = (Label)e.Item.FindControl("lblhdcharge");
            Label lbltax = (Label)e.Item.FindControl("lbltax");
            Label lblFP = (Label)e.Item.FindControl("lblFP");
            Label lblsubtotalFp = (Label)e.Item.FindControl("lblsubtotalFp");
            Label lblhandlingcharge = (Label)e.Item.FindControl("lblhandlingcharge");
          
            taxrate=Convert.ToDouble(lbltax.Text);
            taxAmounrshow = taxAmounrshow + ((Convert.ToDecimal(lblFP.Text) * Convert.ToDecimal(taxrate) / 100) * Convert.ToDecimal(lblshipqty.Text));
            totabam = totabam + (Convert.ToDouble(lblFP.Text)*Convert.ToDouble(lblshipqty.Text));
           //TotalHC = TotalHC + (Convert.ToDouble(lblhdcharge.Text));        
           HiddenField Pid = (HiddenField)e.Item.FindControl("Pid");        
           int iscombo = Convert.ToInt32(objDUT.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + Pid.Value + ""));
           if (iscombo == 1)
           {
               lbltax.Text = "N/A";
               HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
               string uu = "select Gpoints=0,GMRP=cd.MRP,Gdiscount=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=isnull(cd.dp,cd.MRP),GtaxAmount=isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + ViewState["PDPSID"].ToString() + ",isnull(cd.dp,cd.mrp)),0), GTRP=0,GTAmount=cd.dp*(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid=" + Pid.Value + " order by cd.dp desc";
               DataTable dtCOM = objDUT.GetDataTable(@"select Gpoints=cd.DA,GMRP=cd.quantity*cd.MRP,Gdiscount=(cd.quantity*cd.dp)-cd.DA,Gdiscount1=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=cd.quantity*cd.dp,GtaxAmount=isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + ViewState["PDPSID"].ToString() + ",isnull(cd.dp,cd.mrp)),0), GTRP=0,GTAmount=((cd.quantity*cd.dp)-cd.DA)*" + Convert.ToInt32(lblshipqty.Text) + ",GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid=" + Pid.Value + " order by cd.dp desc");
               GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
               if (dtCOM.Rows.Count > 0)
               {
                   GridView2.DataSource = dtCOM;
                   GridView2.DataBind();
                   GridView2.Visible = true;
                   trcombo.Visible = true;
               }

               
           }
           TotalHC=(Convert.ToDouble(lblhandlingcharge.Text));
           lbldelivery.Text = string.Format("{0:f}", TotalHC);
        }
        if (e.Item.ItemType == ListItemType.Footer)
        {    
        }

        lblSubTotal.Text = string.Format("{0:f}", totabam);
        lblsubtax.Text = string.Format("{0:f}", taxAmounrshow);
       
        lbltaxincludtotal.Text = string.Format("{0:f}", Convert.ToDouble(lblsubtax.Text) + totabam);
        lblgrandtotal.Text = string.Format("{0:f}", (Convert.ToDouble(lbltaxincludtotal.Text)+ TotalHC));
        lbAmtWords.Text = ne.changeCurrencyToWords(string.Format("{0:f}", lblgrandtotal.Text));
    }
    protected void ii_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("print/print_PrintFranchiseeInvoice.aspx?id=" + Request.QueryString[0].ToString());
    }
    Double TotalTaxamt = 0.00;
    Double Totalnetamt = 0.00;
    protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Label lbltotaltaxamt = (Label)e.Item.FindControl("lbltotaltaxamt");
            TotalTaxamt += Convert.ToDouble(lbltotaltaxamt.Text.Trim());

            Label lblnetamt = (Label)e.Item.FindControl("lblnetamt");
            Totalnetamt += Convert.ToDouble(lblnetamt.Text.Trim());
        }
        if (e.Item.ItemType == ListItemType.Footer)
        {
            Label lbltotaltaxamt1 = (Label)e.Item.FindControl("lbltotaltaxamt1");
            lbltotaltaxamt1.Text = string.Format("{0:f}", TotalTaxamt);

            Label lblnetamt1 = (Label)e.Item.FindControl("lblnetamt1");
            lblnetamt1.Text = string.Format("{0:f}", Totalnetamt);

        }
       
    }
}
