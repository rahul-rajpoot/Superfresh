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

public partial class HO_PrintWHInvoiceQ : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataUtility_Service objDUT_Service = new DataUtility_Service();
    CompanySettings comSettings;
    Utility objUT = new Utility();    
    DataTable Formchk = new DataTable();
    string n1, n2, query, n3, query2, query3;
    DataTable dt;
    int i;
    Int64 poid;
    decimal totalbv = 0, footersubtotal = 0, totaldiscount = 0, totalPoits = 0, totaloffer = 0;
    decimal Taxrate = 0, totalMRP = 0;
    decimal ComboTax = 0, ComboFPSum = 0, ComboTotalFPSum = 0, ComboTotalMargin = 0;
    NumberToEnglish ne = new NumberToEnglish();
    protected void Page_Load(object sender, EventArgs e)
    {
        comSettings = Session["CompanySettings"] as CompanySettings;
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        if (!Page.IsPostBack)
        {
            if (Session["LOGID"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            CompanyDetails();
            

            n1 = Request.QueryString[0].ToString();
            //------------------ 
            if (n1 != "0")
            {
                //query = @"select p.pcode,p.Pname,MRP=red.MRP,p.ptcid, p.commodity_id,Piece=case when red.QTY>1 then 'Pieces' else 'Piece' end,p.Dmargin,DP=RED.PurPrice,RED.QTY ,FP=red.VendorCost*red.QTY,TaxRate=Red.taxrate,red.taxHead from product_master p, re_de_note_details red where red.pid=p.pid and red.re_de_id=" + n1 + "";
                //query2 = @"select bm.brcode,re.invoiceno,re.noteCode, Address1=c.Cityname +', '+s.statename+'-'+bm.pincode,re.recievedON,Bm.mobileNo,bm.contactPerson,TONAME=bm.brname+'('+bm.brcode+')',BRTIN=isnull(bm.Tin,'N/A'),bm.braddress as FMaddress,bm.emailid as email,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,Re_de_note RE ,purchase_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.transferTO=bm.brid and po.poid=Re.poid and re.Note_type='TSN' and re.re_de_ID=" + n1 + "";
                //query3 = @"select BM.FAX,TrackingNo=isnull(re.TrackingNo,'N/A'),DispatchMode=isnull(re.DispatchMode,'N/A'),CourierName=isnull(re.CourierName,'N/A'), bm.brcode,re.invoiceno,re.noteCode, Address1=c.Cityname +', '+s.statename+'-'+bm.pincode,re.recievedON,Bm.mobileNo,bm.contactPerson,FROMNAME=bm.brname+'('+bm.brcode+')',BRTIN=isnull(bm.Tin,'N/A'),bm.braddress as FMaddress,bm.emailid as email,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,Re_de_note RE ,purchase_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.transferFRom=bm.brid and po.poid=Re.poid and re.Note_type='TSN' and re.re_de_ID=" + n1 + "";
                query = @"select p.pcode,p.Pname,MRP=red.MRP,p.ptcid, p.comodity_id,Piece=case when red.QTY>1 then 'Pieces' else 'Piece' end,p.Dmargin,DP=RED.PurPrice,RED.QTY ,FP=red.VendorCost*red.QTY,TaxRate=Red.taxrate,red.taxHead from product_master p, re_de_note_details red where red.pid=p.pid and red.re_de_id=" + n1 + "";
                query2 = @"select  Franchisee=case when bm.Franchisee=0 then 'Branch' when bm.Franchisee=1 then 'Franchisee' when bm.Franchisee=3 then 'C & F' when bm.Franchisee=4 then 'Stock Point' else  'Warehouse' end,  bm.brcode,re.invoiceno,re.noteCode,s.sid, Address1=c.Cityname +', '+s.statename+'-'+bm.pincode,re.recievedON,Bm.mobileNo,bm.contactPerson,TONAME=bm.brname+'('+bm.brcode+')',BRTIN=isnull(bm.Tin,'N/A'),bm.braddress as FMaddress,bm.emailid as email,c.cityname as cityName,s.stateName from branch_master bm,city c,STATE s,Re_de_note RE ,purchase_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.transferTO=bm.brid and po.poid=Re.poid and re.Note_type in ('TIN') and re.re_de_ID=" + n1 + "";
                query3 = @"select Franchisee=case when bm.Franchisee=0 then 'Branch' when bm.Franchisee=1 then 'Franchisee' when bm.Franchisee=3 then 'C & F'  when bm.Franchisee=4 then 'Stock Point' else  'Warehouse'  end, BM.sid,BM.FAX,TrackingNo=isnull(re.TrackingNo,'N/A'),DispatchMode=isnull(re.DispatchMode,'N/A'),CourierName=isnull(re.CourierName,'N/A'), bm.brcode,re.invoiceno,re.noteCode, Address1= s.statename+'-'+bm.pincode,re.recievedON,Bm.mobileNo,bm.contactPerson,FROMNAME=bm.brname+'('+bm.brcode+')',BRTIN=isnull(bm.Tin,'N/A'),bm.braddress as FMaddress,bm.emailid as email,c.cityname as cityName,s.stateName, po.ponumber from branch_master bm,city c,STATE s,Re_de_note RE ,purchase_order PO where bm.distid=c.ctid and bm.sid=s.SID and PO.transferFRom=bm.brid and po.poid=Re.poid and re.Note_type in ('TIN','TSN') and re.re_de_ID=" + n1 + "";
            }

            DataTable dtInvoiceDT = objDUT.GetDataTable(query);
            DataTable dtTODetails = objDUT.GetDataTable(query2);
            DataTable dtFROMDetails = objDUT.GetDataTable(query3);

            /// Ware House Details 
            lblPDPtype.Text = dtFROMDetails.Rows[0]["Franchisee"].ToString();
            lblPDPName.Text = dtFROMDetails.Rows[0]["FROMNAME"].ToString();
            labelfooterPhone.Text = dtFROMDetails.Rows[0]["mobileNo"].ToString();
            labelfooterFax.Text = dtFROMDetails.Rows[0]["FAX"].ToString();
            ViewState["PDPSID"] = dtFROMDetails.Rows[0]["sid"].ToString();
            //lblVat.Text = ViewState["PDPSID"].ToString();

            lblVat.Text = "GSTIN:";
            lblCST.Text = dtFROMDetails.Rows[0]["BRTIN"].ToString();
            lblPDPAddress2.Text = "Mobile:" + dtFROMDetails.Rows[0]["MobileNo"].ToString() + ", Email:" + dtFROMDetails.Rows[0]["email"].ToString();
            lblPDPAddress1.Text = dtFROMDetails.Rows[0]["FMaddress"].ToString() + ", " + dtFROMDetails.Rows[0]["Address1"].ToString();

            //Dist. Details
            lbldistributorname.Text = dtTODetails.Rows[0]["brcode"].ToString();
            lblDistributortype.Text = "C&F";
            lbldisID.Text = dtTODetails.Rows[0]["brcode"].ToString();
            lbldistad1.Text = dtTODetails.Rows[0]["FMaddress"].ToString();

            lbldisad3.Text = "Mobile: " + dtTODetails.Rows[0]["MobileNo"].ToString();
            lblemail.Text = "Email: " + dtTODetails.Rows[0]["email"].ToString();
            lblGSTIN.Text="GSTIN:"+ dtTODetails.Rows[0]["BRTIN"].ToString();

            lbldistributornameC.Text = dtTODetails.Rows[0]["TONAME"].ToString();
            lbldistad1C.Text = dtTODetails.Rows[0]["FMaddress"].ToString();

            lbldisad3C.Text = "Mobile: " + dtTODetails.Rows[0]["MobileNo"].ToString();
            lblemailC.Text = "Email: " + dtTODetails.Rows[0]["email"].ToString();
            // Order Details
            Label13.Text = string.Format("{0:dd/MM/yyyy}", dtTODetails.Rows[0]["recievedON"]);
            lblorderno.Text = dtFROMDetails.Rows[0]["ponumber"].ToString();
            lblinvoiceno.Text = dtFROMDetails.Rows[0]["invoiceno"].ToString();
            // Shipping Details
            lblcourierName.Text = dtFROMDetails.Rows[0]["CourierName"].ToString();
            lblshippingmethod.Text = dtFROMDetails.Rows[0]["DispatchMode"].ToString();
            lbltrackingNo.Text = dtFROMDetails.Rows[0]["TrackingNo"].ToString();

            poid=Convert.ToInt64(objDUT.GetScalar("select poid from re_de_note where re_de_id='"+n1+"'"));                        
            Formchk = objDUT.GetDataTable("select po.cform,po.fform from purchase_order po,re_de_note red where po.poid=red.poid and po.poid='" + poid + "'");

            bindgrid();

        }

    }

    public void CompanyDetails()
    {
        string address = comSettings.Company_Address;
        lbl_Companyname.Text = comSettings.CompanyName;
        lbl_fax.Text = comSettings.Company_Fax_Number;
        lbl_tin.Text = comSettings.Company_Tin_No;
        lblcompany.Text = comSettings.CompanyName;
        lbl_comAddress2.Text = "Mobile No.+91 9650083838"; 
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
        n1 = Request.QueryString[0].ToString();
        string queryd = @"select p.pcode,p.pid,p.Pname,MRPT=red.MRP*red.qty,RE.HandlingCharge,MRP=red.MRP,p.ptcid, p.comodity_id,Piece=case when red.QTY>1 then 'Pieces' else 'Piece' end,Dmargin=((red.MRP-(red.MRP*p.directDiscount/100))-((red.MRP-(red.MRP*p.directDiscount/100))*(p.CompanyDiscount/100)))-RED.VendorCost,CNFPRICE=red.PurPrice-p.dmargin, DP=((red.MRP-(red.MRP*p.directDiscount/100))-((red.MRP-(red.MRP*p.directDiscount/100))*(p.CompanyDiscount/100))),RED.QTY,TEWP=RED.UnitPrice,FP=red.VendorCost,FPT=(red.unitprice+red.UnitPrice*red.TaxRate/100)*red.qty,TaxAmount=(Red.TaxAmount),TaxRate=Red.taxrate,red.taxHead from product_master p, re_de_note_details red, re_De_note re where re.re_De_ID=red.re_De_ID and red.pid=p.pid and red.re_de_id=" + n1 + "";
        DataTable table = objDUT.GetDataTable(queryd);
        if (table.Rows.Count > 0)
        {
            lblShipCharge.Text = string.Format("{0:f}", table.Rows[0]["HandlingCharge"]);
            GridView1.DataSource = table;
            GridView1.DataBind();
        }
        else
        {
            table.Dispose();
            GridView1.DataSource = table;
            GridView1.DataBind();
        }

        DataTable dt_Tax = objDUT.GetDataTable("select red.TaxHead+ ' '+cast(red.TaxRate as varchar)+' %' as taxclass,price=((sum(red.qty*red.vendorcost)/((1)+(red.taxrate/100)))),vatAmt=((sum(red.qty*red.vendorcost)/((1)+(red.taxrate/100)))*(red.taxrate/100))  ,sum(red.qty*red.vendorCost) as netamount from re_de_note_details red where red.re_DE_ID=" + n1 + " group by red.TaxHead,red.TaxRate");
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

    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Label lblqty = (Label)e.Item.FindControl("lblqty");
            Label lblMRP = (Label)e.Item.FindControl("lblTEWP");
            Label lblDP = (Label)e.Item.FindControl("lblDP");
            Label lblDmargin = (Label)e.Item.FindControl("lblDmargin");
            Label lbltax = (Label)e.Item.FindControl("lbltax");
            Label lbltaxAmount = (Label)e.Item.FindControl("lbltaxAmount");
            Label lblcnfamount = (Label)e.Item.FindControl("lblcnfamount");
            Label lblsubtotalFp = (Label)e.Item.FindControl("lblsubtotalFp");
            Label lbltotalmrp = (Label)e.Item.FindControl("lbltotalmrp");
            Label lblTEWP = (Label)e.Item.FindControl("lblTEWP");
            HiddenField Pid = (HiddenField)e.Item.FindControl("Pid");
            int iscombo = Convert.ToInt32(objDUT.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + Pid.Value + ""));
            if (iscombo == 1)
            {
                lbltax.Text = "N/A";
                string uu = "";
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                if (Formchk.Rows.Count > 0)
                {
                    if(Convert.ToBoolean(Formchk.Rows[0]["cform"].ToString())==true)
                    {
                        uu = "select GMRP=cd.MRP,DP=isnull(cd.dp,cd.MRP),CMargin=case when cd.Dp=0 then 0 else Cd.DA end,CNFPrice=case when cd.Dp=0 then 0 else cd.Dp-cd.DA end,TEWP=case when cd.DP=0 then 0 else (cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",cd.dp),0)))*100/(102) end,TaxAmount=case when cd.DP=0 then 0 else ((cd.Dp-p.Dmargin)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",cd.dp),0)))*100/(102))*2/100 end, GTRP=0,GTAXRATE=2,Taxhead='CST',(p.pname) as Product,Cd.quantity,p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",cd.dp),0)) from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid='" + Pid.Value + "' order by cd.dp desc";
                    }
                    else
                    {
                        uu = "select GMRP=cd.MRP,DP=isnull(cd.dp,cd.MRP),CMargin=case when cd.Dp=0 then 0 else Cd.DA end,CNFPrice=case when cd.Dp=0 then 0 else cd.Dp-cd.DA end,TEWP=case when cd.Dp=0 then 0 else((cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",cd.dp),0))))end,TaxAmount=case when cd.DP=0 then 0 else(cd.Dp-CD.DA)*100/(100+Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",cd.dp),0)))*(Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",cd.dp),0))/100)end, GTRP=0,GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,Cd.quantity,p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end,TaxRate=Convert(money,isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"].ToString() + ",cd.dp),0)) from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid='" + Pid.Value + "' order by cd.dp desc";
                    }
                }
                GridView GridView2 = (GridView)e.Item.FindControl("GridView2");
                DataTable dtcombo= objDUT.GetDataTable(uu);
                ComboTax = 0;
                ComboFPSum = 0;
                ComboTotalFPSum = 0;
                ComboTotalMargin = 0;
                if (dtcombo.Rows.Count > 0)
                {
                    GridView2.DataSource = dtcombo;
                    GridView2.DataBind();
                    GridView2.Visible = true;
                    trcombo.Visible = true;
                }

                lblTEWP.Text = string.Format("{0:f}", ComboFPSum);
                lblDmargin.Text = string.Format("{0:f}", ComboTotalMargin);
                lbltaxAmount.Text = string.Format("{0:f}", ComboTax);
                lblsubtotalFp.Text = string.Format("{0:f}", ComboTotalFPSum * Convert.ToDecimal(lblqty.Text));


               
            }
            totalMRP = totalMRP + (Convert.ToDecimal(lblTEWP.Text) * Convert.ToDecimal(lblqty.Text));
            Taxrate = Taxrate + (Convert.ToDecimal(lbltaxAmount.Text) * Convert.ToDecimal(lblqty.Text));
            lblSubTotal.Text = string.Format("{0:f}", totalMRP);
            lblTax.Text = string.Format("{0:f}", Taxrate);
            lblnetAmount.Text = string.Format("{0:f}", totalMRP + Taxrate);
            lblGTotal.Text = lblnetAmount.Text = string.Format("{0:f}", totalMRP + Taxrate + Convert.ToDecimal(lblShipCharge.Text));
            NumberToEnglish eee = new NumberToEnglish();
            lbAmtWords.Text = eee.changeCurrencyToWords(Convert.ToDouble(lblGTotal.Text));
        }
         
    }
    protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblQTY = (Label)e.Row.FindControl("lblQTY");
            Label lblMRP = (Label)e.Row.FindControl("lblMRP");
            Label lbltaxrate = (Label)e.Row.FindControl("lbltaxrate");
            Label lbltotalAmount = (Label)e.Row.FindControl("lbltotalAmount");
            Label lblTaxAmount = (Label)e.Row.FindControl("lblTaxAmount");
            Label lblFP = (Label)e.Row.FindControl("lblFP");
            Label lbldp = (Label)e.Row.FindControl("lbldp");
            Label lblmargin = (Label)e.Row.FindControl("lblmargin");
            Label lblcnfprice = (Label)e.Row.FindControl("lblcnfprice");

            ComboTax = ComboTax +( Convert.ToDecimal(lblTaxAmount.Text) * Convert.ToDecimal(lblQTY.Text));
            ComboFPSum = ComboFPSum + (Convert.ToDecimal(lblFP.Text) * Convert.ToDecimal(lblQTY.Text));

            ComboTotalMargin = ComboTotalMargin + (Convert.ToDecimal(lblmargin.Text) * Convert.ToDecimal(lblQTY.Text));

            lbltotalAmount.Text = string.Format("{0:f}", (Convert.ToDecimal(lblFP.Text) + Convert.ToDecimal(lblTaxAmount.Text)) * Convert.ToDecimal(lblQTY.Text));
            ComboTotalFPSum = ComboTotalFPSum + (Convert.ToDecimal(lbltotalAmount.Text));
        }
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
