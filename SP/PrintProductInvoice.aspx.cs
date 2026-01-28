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
using System.Text;
using System.IO;
using System.Text.RegularExpressions;
using System.Globalization;

public partial class SP_PrintProductInvoice : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    int i = 0, j = 0, tqty1 = 0, tqty = 0;
    string n1, n2;
    double totalbv = 0, gwTotal, gdTotal, t1, t2, bvtot, mrptot, dptot, totalsub, discount, mrptotle, dileviry = 0, taxtotle, mrptot1, dptot1, totalsub1, discount1, mrptotle1, dileviry1 = 0, taxtotle1, tax1 = 0;
    double totabam = 0;
    double totalbv1 = 0, gwTotal1, gdTotal1, t11, t21, bvtot1, tax11 = 0;
    double totabam1 = 0;
    double totalofferO = 0;
    double footersubtotalO = 0;
    double totaldiscountO = 0;
    double totalPoitsO = 0;
    int brid = 0;
    double footersubtotal = 0, totaldiscount = 0, totalPoits = 0, totaloffer = 0;
    NumberToEnglish ne = new NumberToEnglish();
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["titleBar"].ToString();
        if (!IsPostBack)
        {
            //try
            //{
                //if (Session["FRID"] == null)
                //{
                //    Response.Redirect("~/Store/Login.aspx");
                //}
                // Response.Redirect("UnderProcess.aspx");
                n1 =  Request.QueryString[0].ToString();
                ViewState["PDPSID"] = objDUT.GetScalar("select b.sid from product_order po,branch_master b where b.brid=(case when po.brid=0 then 2 else po.brid end) and po.mpoid=" + n1 + "").ToString();
                brid = Convert.ToInt16(objDUT.GetScalar("select brid=(case when po.brid=0 then 2 else po.brid end) from product_order po  where   po.mpoid=" + n1 + "").ToString());
                getmeberdetails();
                getbranchaddress(brid);
                getCompanyDetails();
                getupgradedetails(brid);


                if (Request.QueryString.Count > 1)
                {
                    if (Request.QueryString[1].ToString() == "I")
                    {
                        challan.Visible = true;
                        saleionvoice.Visible = false;
                    }
                    else
                    {
                        challan.Visible = false;
                        saleionvoice.Visible = true;
                    }
                }
            //}
            //catch (Exception ex)
            //{
            //    Response.Write(ex.Message);
            //}
        }
    }

    protected string Getno1()
    {
        ++i;
        return i.ToString();
    }
    protected string Getno()
    {
        ++j;
        return j.ToString();
    }
    protected void getmeberdetails()
    {
        string order_no = objDUT.GetScalar("select orderno from product_order where mpoid=" + n1 + "").ToString();
        string details = @"select isnull(po.gstNo,'N/A') as gstNo,  po.orderno, name= case when sname is null then fname+' '+lname else  po.sname  end, 
randomid, emailID = case when semail is null then emailID else semail end,
loginid = loginId + ' / ' + randomID, mm.pincode, Distname, ostate = S.stateName ,ocity = c.cityname,
address =case when saddress is null then address else saddress end,
 mobile =case when sphone is null then mobile  else sphone end
from member_master mm left outer join product_order po on mm.regno = po.regno left outer join state S on po.sState = s.sid left Outer Join City C  on po.scity = c.ctid where orderno='" + order_no + "'  and mm.regno=" + objDUT.GetScalar("select regno from product_order where mpoid=" + n1 + "") + "";
        DataTable dt = objDUT.GetDataTable(details);
        if (dt.Rows.Count > 0)
        {
            lblcustomername.Text = dt.Rows[0]["name"].ToString();
            lblcustomername1.Text = dt.Rows[0]["name"].ToString();
            lbldisID.Text = dt.Rows[0]["loginid"].ToString();
            lbldisID1.Text = dt.Rows[0]["loginid"].ToString();
            lbladdress.Text = dt.Rows[0]["address"].ToString();
            lbladdress1.Text = dt.Rows[0]["address"].ToString() +" "+dt.Rows[0]["ocity"].ToString() + "<br>" + dt.Rows[0]["ostate"].ToString() + "-" + dt.Rows[0]["pincode"].ToString();
            //lbladdress1.Text = dt.Rows[0]["address"].ToString();
            //  lbldist.Text = dt.Rows[0]["Distname"].ToString() + 
            lblsate.Text = dt.Rows[0]["emailID"].ToString(); ;
            lblmobile.Text = dt.Rows[0]["mobile"].ToString();
            lblstate1.Text = dt.Rows[0]["ocity"].ToString() + ", " + dt.Rows[0]["ostate"].ToString() + "-" + dt.Rows[0]["pincode"].ToString(); ;
            lblmobile1.Text = dt.Rows[0]["mobile"].ToString();
            // lbldist1.Text = dt.Rows[0]["Distname"].ToString() + "-" + dt.Rows[0]["pincode"].ToString();
            lblCustGST.Text= dt.Rows[0]["gstNo"].ToString();
        }
    }

    protected void getCompanyDetails()
    {
        DataTable dt = objDUT.GetDataTable("select * from company_Setting");
        if (dt.Rows.Count > 0)
        {

            lbl_Companyname.Text = dt.Rows[0]["com_name"].ToString();
            //lbl_comAddress.Text = dt.Rows[0]["Com_Address"].ToString();
            ////lbl_tin.Text = dt.Rows[0]["ComTIN"].ToString();
            //lblemail.Text = dt.Rows[0]["Com_Email"].ToString();
            //lblphne.Text = dt.Rows[0]["Com_Phone"].ToString();
            lblwebsite.Text ="<strong>Website:</strong> "+ dt.Rows[0]["Com_webSite"].ToString();
            //////______________
            //lbl_Companyname1.Text = dt.Rows[0]["com_name"].ToString();
            //lbl_comAddress1.Text = dt.Rows[0]["Com_Address"].ToString();
            ////lbl_tin1.Text = dt.Rows[0]["ComTIN"].ToString();
            //lblemail1.Text = dt.Rows[0]["Com_Email"].ToString();
            //lblphne1.Text = dt.Rows[0]["Com_Phone"].ToString();
            //lblwebsite1.Text = dt.Rows[0]["Com_webSite"].ToString();
            lblCom.Text = dt.Rows[0]["com_name"].ToString();
            lblRegOffice.Text= dt.Rows[0]["Com_Address"].ToString();
            lblCMobile.Text = dt.Rows[0]["Com_Phone"].ToString();
            lblCGST.Text = dt.Rows[0]["Com_TINNo"].ToString();

            ////______________
            lbl_Companyname1.Text = dt.Rows[0]["com_name"].ToString();
            lbl_comAddress1.Text = dt.Rows[0]["Com_Address"].ToString();
            lbl_tin1.Text = dt.Rows[0]["Com_tinNo"].ToString();
            lblemail1.Text = dt.Rows[0]["Com_email"].ToString();
            lblphne1.Text = dt.Rows[0]["Com_Mobile"].ToString();
            lblwebsite1.Text = dt.Rows[0]["Com_Website"].ToString();


        }
    }
    protected void getbranchaddress(int brid)
    {
        string query1 = "select b.franchisee, FType=case when b.franchisee=0 then 'Branch'  when b.Franchisee=1 then 'Distributor Stock Point (DSP)'  when b.Franchisee=4 then 'Stock Point (SP)'  else 'Mother Super Stockies (MSS/DSS)' end,b.TIN, b.contactPerson,b.brid,b.brcode,b.brname,b.MobileNo,b.EmailId, Address=b.braddress, Address1=b.oCity+', '+s.statename+'-'+b.pincode from branch_master b,state s, product_order po where s.sid=b.sid and b.brid=po.brid and b.brid=" + brid + "";
        DataTable PDPdt = objDUT.GetDataTable(query1);
        if (PDPdt.Rows.Count > 0)
        {
          //  if (Convert.ToInt32(PDPdt.Rows[0]["franchisee"]) == 4)
           // {
                DataTable dtMother = objDUT.GetDataTable("select TIN from Branch_master where brid=(select parentId from branch_master where brid=" + PDPdt.Rows[0]["BRID"].ToString() + ")");
                lblVat.Text = dtMother.Rows[0]["TIN"].ToString();
                lblVat1.Text = dtMother.Rows[0]["TIN"].ToString();
            Label4.Text = "GST No: "+ dtMother.Rows[0]["TIN"].ToString();
            //}
            //else
            //{
            //    lblVat.Text = PDPdt.Rows[0]["TIN"].ToString();
            //    lblVat1.Text = PDPdt.Rows[0]["TIN"].ToString();
            //}

            //lblPDPtype.Text = "Details of Consignee (Shipped to)"; //PDPdt.Rows[0]["FType"].ToString();
            lblPDPName.Text =PDPdt.Rows[0]["brname"].ToString();

            //lblSalemanId.Text = PDPdt.Rows[0]["brname"].ToString();
            lblPDPAddress2.Text = PDPdt.Rows[0]["MobileNo"].ToString(); //+", Email:" + PDPdt.Rows[0]["EmailId"].ToString();
            Label5.Text = PDPdt.Rows[0]["EmailId"].ToString();
            lblPDPAddress1.Text = PDPdt.Rows[0]["Address"].ToString()+" "+ PDPdt.Rows[0]["Address1"].ToString();

            // for sale order

            //lblPDPtype1.Text = PDPdt.Rows[0]["FType"].ToString();
            lblPDPName1.Text = PDPdt.Rows[0]["brname"].ToString();

            //lblSalemanId.Text = PDPdt.Rows[0]["brname"].ToString();
            lblPDPAddress21.Text = "Mobile:" + PDPdt.Rows[0]["MobileNo"].ToString() + ", Email:" + PDPdt.Rows[0]["EmailId"].ToString();
            lblPDPAddress11.Text = PDPdt.Rows[0]["Address"].ToString() +" " + PDPdt.Rows[0]["Address1"].ToString();

            // lbl_Companyname.Text ="Noni's";
            lbl_comAddress.Text = PDPdt.Rows[0]["brname"].ToString() + " " + PDPdt.Rows[0]["Address1"].ToString();
            lbl_tin.Text = PDPdt.Rows[0]["FType"].ToString();
            lblemail.Text = "Email:" + PDPdt.Rows[0]["EmailId"].ToString();
            lblphne.Text = "Mobile:" + PDPdt.Rows[0]["MobileNo"].ToString();
            // lblwebsite.Text = dt.Rows[0]["ComwebSite"].ToString();
            ////______________

            // lbl_Companyname1.Text = "Noni's";
            lbl_comAddress1.Text = PDPdt.Rows[0]["brname"].ToString() + " " + PDPdt.Rows[0]["Address1"].ToString();
            lbl_tin1.Text = PDPdt.Rows[0]["FType"].ToString();
            lblemail1.Text = "Email:" + PDPdt.Rows[0]["EmailId"].ToString();
            lblphne1.Text = "Mobile:" + PDPdt.Rows[0]["MobileNo"].ToString();
            // lblwebsite1.Text = dt.Rows[0]["ComwebSite"].ToString();
            lblphoneno.Text = PDPdt.Rows[0]["MobileNo"].ToString();
            lblphoneno1.Text = PDPdt.Rows[0]["MobileNo"].ToString();
            lblPDPGST.Text= PDPdt.Rows[0]["TIN"].ToString();


            //lbl_Companyname.Text = dt.Rows[0]["com_name"].ToString();
            lbl_comAddress.Text = PDPdt.Rows[0]["Address"].ToString()+"<br/>"+ PDPdt.Rows[0]["Address1"].ToString();
            Label4.Text ="GSTIN: "+ PDPdt.Rows[0]["TIN"].ToString();
            lblemail.Text = "<strong>Email ID:</strong> " + PDPdt.Rows[0]["EmailId"].ToString();
            lblphne.Text = "<strong>Phone: </strong>+91 " + PDPdt.Rows[0]["MobileNo"].ToString();
            //lblwebsite.Text = PDPdt.Rows[0]["TIN"].ToString();

        }

    }

    protected void getupgradedetails(int brid)
    {
        DataTable upgarededetails = getSellerData.GetOrderdetails(Convert.ToInt64(n1), brid, 0, "OrderDetails");
        if (upgarededetails.Rows.Count > 0)
        {
            if (upgarededetails.Rows[0]["invno1"].ToString() == "N/A")
            {
                challan.Visible = false;
                saleionvoice.Visible = true;
            }
            else
            {
                saleionvoice.Visible = false;
                challan.Visible = true;
            }
            lblrefno.Text = upgarededetails.Rows[0]["refno"].ToString();
            lblinvoiceno1.Text = upgarededetails.Rows[0]["invno1"].ToString();
            if (upgarededetails.Rows[0]["invdate"].ToString() != "")
            {
                lblinvoicedate1.Text = string.Format("{0:dd/MM/yyyy}", upgarededetails.Rows[0]["invdate"]);
                lblinvoicedate.Text = string.Format("{0:dd/MM/yyyy}", upgarededetails.Rows[0]["invdate"]);
                lbldispatchdate1.Text = upgarededetails.Rows[0]["invdate"].ToString();
            }
            else
            {
                lblinvoicedate1.Text = "N/A";
                lblinvoicedate.Text = "N/A";
            }

            lblorderno.Text = upgarededetails.Rows[0]["orderno"].ToString();
            lblorderno1.Text = upgarededetails.Rows[0]["orderno"].ToString();
            lblmop.Text = upgarededetails.Rows[0]["ShippingMode"].ToString();
            lblmod1.Text = upgarededetails.Rows[0]["ShippingMode"].ToString();
            lbldeliverymodeI.Text = upgarededetails.Rows[0]["DispatchMode"].ToString();
            lbldeliverymodeO.Text = upgarededetails.Rows[0]["DispatchMode"].ToString();
            lblpaymentmodeO.Text = upgarededetails.Rows[0]["paymentmode"].ToString();
            lblpaymentmodeI.Text = upgarededetails.Rows[0]["paymentmode"].ToString();
            

            if (Convert.ToInt32(upgarededetails.Rows[0]["pordis"].ToString()) > 0)
            {
                DataTable dtdispatch = objDUT.GetDataTable("select dispatcheddate,mode=isnull(dispatchedmode,'N/A'),awb_no,courierName from product_dispatch where mpoid=" + Request.QueryString[0].ToString() + "");
                if (dtdispatch.Rows.Count > 0)
                {
                    if (dtdispatch.Rows[0]["dispatcheddate"].ToString() != "")
                    {
                        lbldispatchdate.Text = string.Format("{0:dd/MM/yyyy}", dtdispatch.Rows[0]["dispatcheddate"]);
                        lbldispatchdate1.Text = string.Format("{0:dd/MM/yyyy}", dtdispatch.Rows[0]["dispatcheddate"]);
                        Label1.Text = dtdispatch.Rows[0]["mode"].ToString();
                        // Label3.Text = dtdispatch.Rows[0]["mode"].ToString();
                    }
                    else
                    {
                        lbldispatchdate.Text = "N/A";
                        lbldispatchdate1.Text = "N/A";
                        Label1.Text = "N/A";// dtdispatch.Rows[0]["mode"].ToString();
                        // Label3.Text = "N/A";// dtdispatch.Rows[0]["mode"].ToString();
                    }
                }
                else
                {
                    lbldispatchdate.Text = "N/A";
                //    lbldispatchdate1.Text = "N/A";
                    Label1.Text = "N/A";// dtdispatch.Rows[0]["mode"].ToString();
                    //Label3.Text = "N/A";// dtdispatch.Rows[0]["mode"].ToString();
                }
            }
            //lblbankname.Text = upgarededetails.Rows[0]["bankname"].ToString();
            //lblref.Text = upgarededetails.Rows[0]["refno"].ToString();
            GridView2.DataSource = upgarededetails;
            GridView2.DataBind();
            GridView1.DataSource = upgarededetails;
            GridView1.DataBind();

            // Binding Tax Section
            DataTable dt_Tax = getSellerData.getInvoiceTaxDetails(Convert.ToInt64(n1), "GetTax");
            if (dt_Tax.Rows.Count > 0)
            {
                if (upgarededetails.Rows[0]["invdate"].ToString() != "")
                {
                    DataList2.Visible = true;
                    DataList2.DataSource = dt_Tax;
                    DataList2.DataBind();
                }
                else
                {
                    DataList2.Visible = false;
                    DataList2.DataSource = null;
                    DataList2.DataBind();
                }

                DataList1.DataSource = dt_Tax;
                DataList1.DataBind();
            }
            else
            {
                DataList1.DataSource = null;
                DataList1.DataBind();
            }
            // End
        }
        else
        {
            saleionvoice.Visible = false;
            challan.Visible = false;
            GridView2.DataSource = null;
            GridView2.DataBind();
            GridView1.DataSource = null;
            GridView1.DataBind();
        }
    }


    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Label lblshipqty = (Label)e.Item.FindControl("lblqty");
            Label lblretails = (Label)e.Item.FindControl("lblretails");
            Label lbltotalpoints = (Label)e.Item.FindControl("Label3");
            Label lbldp = (Label)e.Item.FindControl("lbldp");
            Label lbldiscount = (Label)e.Item.FindControl("lbldiscount");
            Label lblsubtotaldp = (Label)e.Item.FindControl("lblsubtotaldp");
            Label lbloffer = (Label)e.Item.FindControl("lblunit");
            Label lbltax = (Label)e.Item.FindControl("lbltax");
            HiddenField Pid = (HiddenField)e.Item.FindControl("Pid");
            Label lbldis = (Label)e.Item.FindControl("lbldis");
            int iscombo = 0;// Convert.ToInt32(objDUT.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + Pid.Value + ""));
            if (iscombo == 1)
            {
                lbltax.Text = "N/A";
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                DataTable dtCOM = objDUT.GetDataTable(@"select cd.me, Gpoints=0,GMRP=cd.MRP,Gdiscount=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=isnull(cd.dp,cd.MRP),GtaxAmount=cast(isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid," + ViewState["PDPSID"] + ",isnull(cd.dp,cd.mrp)),0) as money)*cd.quantity, GTRP=0,GTAmount=cd.dp*(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid," + ViewState["PDPSID"] + ",isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid=" + Pid.Value + " order by cd.dp desc");
                if (dtCOM.Rows.Count > 0)
                {
                    double taxamt = 0;
                    for (int i = 0; i < dtCOM.Rows.Count; i++)
                    {
                        taxamt = taxamt + Convert.ToDouble(dtCOM.Rows[i]["GtaxAmount"]);
                    }
                    lbltax.Text = taxamt.ToString();
                }
                GridView GridView2 = (GridView)e.Item.FindControl("GridView0");
                if (dtCOM.Rows.Count > 0)
                {
                    //lbldiscount.Text = string.Format("{0:f}", Convert.ToDecimal(lbloffer.Text) - Convert.ToDecimal(lbldp.Text));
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
            discount = Convert.ToDouble(lbldis.Text);

        }
        if (e.Item.ItemType == ListItemType.Footer)
        {
            Label footerlbltotalRP = (Label)e.Item.FindControl("footerlbltotalRP");
            footerlbltotalRP.Text = String.Format("{0:f}", footersubtotal);
            lbldiscount.Text = String.Format("{0:f}", (discount));
            //lblSubTotal.Text = String.Format("{0:f}", totaloffer);
            
            lbltaxincludtotal.Text = String.Format("{0:f}", Math.Round(footersubtotal / .5, 0) * .5); //Roud Up
            lblSubTotal.Text = String.Format("{0:f}", Convert.ToDouble(lbltaxincludtotal.Text));
            lbltaxicludsubtotal.Text = String.Format("{0:f}", Convert.ToDouble(lbltaxincludtotal.Text));
            lbltotalPoints.Text = String.Format("{0:f}", totalPoits);
            lbAmtWords1.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lbltaxincludtotal.Text).ToString())));
            // lblsaveamountCDD.Text = string.Format("{0:f}", Convert.ToDecimal(lblSubTotal.Text) - Convert.ToDecimal(lbltaxincludtotal.Text));
        }

    }

    protected void StateGrid0_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Label lblshipqty = (Label)e.Item.FindControl("lblqty");
            Label lblretails = (Label)e.Item.FindControl("lblretails");
            Label lbltotalpoints = (Label)e.Item.FindControl("Label3");
            Label lbldp = (Label)e.Item.FindControl("lbldp");
            Label lbldiscount = (Label)e.Item.FindControl("lbldiscount");
            Label lblsubtotaldp = (Label)e.Item.FindControl("lblsubtotaldp");
            Label lbloffer = (Label)e.Item.FindControl("lblunit");
            Label lbltax = (Label)e.Item.FindControl("lbltax");
            HiddenField Pid = (HiddenField)e.Item.FindControl("Pid");

            int iscombo = 0;// Convert.ToInt32(objDUT.GetScalar("select isnull(usedascombo,0) from product_master where pid=" + Pid.Value + ""));
            if (iscombo == 1)
            {
                lbltax.Text = "N/A";
                HtmlTableRow trcombo = (HtmlTableRow)e.Item.FindControl("trcombo");
                DataTable dtCOM = objDUT.GetDataTable(@"select cd.me,HsnCode.p Gpoints=0,GMRP=cd.MRP,Gdiscount=(cd.MRP-(isnull(cd.dp,cd.mrp))),OPSP=isnull(cd.dp,cd.MRP),GtaxAmount=isnull(dbo.UDF_getTaxAmountNRate_Combo_Rate(p.pid,0,isnull(cd.dp,cd.mrp)),0), GTRP=0,GTAmount=cd.dp*(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),GTAXRATE=isnull(dbo.UDF_getTaxAmountNRate_Combo(p.pid,0,isnull(cd.dp,cd.mrp)),0),  (p.pname) as Product,quantity=(cd.quantity*" + Convert.ToInt32(lblshipqty.Text) + "),p.pcode,GUnit=case when cd.quantity>1 then 'Pieces' else 'Piece' end from combo_master cm, combo_details cd, product_master p where cd.pid=p.pid and cm.coid=cd.coid and cm.combopid=" + Pid.Value + " order by cd.dp desc");
                GridView GridView2 = (GridView)e.Item.FindControl("GridView0");
                if (dtCOM.Rows.Count > 0)
                {
                    //lbldiscount.Text = string.Format("{0:f}", Convert.ToDecimal(lbloffer.Text) - Convert.ToDecimal(lbldp.Text));
                    GridView2.DataSource = dtCOM;
                    GridView2.DataBind();
                    GridView2.Visible = true;
                    trcombo.Visible = true;
                }
            }
            totalofferO = totalofferO + Convert.ToDouble(lbloffer.Text) * Convert.ToInt32(lblshipqty.Text);
            footersubtotalO = footersubtotalO + Convert.ToDouble(lblsubtotaldp.Text);
            totaldiscountO = totaldiscountO + Convert.ToDouble(lbldiscount.Text);
            totalPoitsO = totalPoitsO + Convert.ToDouble(lbltotalpoints.Text);

        }
        if (e.Item.ItemType == ListItemType.Footer)
        {


            Label footerlbltotalRP = (Label)e.Item.FindControl("footerlbltotalRP");
            footerlbltotalRP.Text = String.Format("{0:f}", footersubtotalO);

            lbldisc.Text = String.Format("{0:f}", (totalofferO - footersubtotalO));
            lbltaxinlmrp.Text = String.Format("{0:f}", totalofferO);
            lblsubtotle.Text = String.Format("{0:f}", footersubtotalO);
            lbltaxtotle.Text = String.Format("{0:f}", Math.Round(footersubtotalO / .5, 0) * .5); //Roud Up
            lbltotalPointso.Text = String.Format("{0:f}", totalPoitsO);
            lblAmtWOrd.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lbltaxincludtotal.Text).ToString())));
            // lblsaveamountCDD.Text = string.Format("{0:f}", Convert.ToDecimal(lblSubTotal.Text) - Convert.ToDecimal(lbltaxincludtotal.Text));
        }

    }

    Double TotalTaxamt = 0.00;
    Double Totalnetamt = 0.00;
    Double sgst = 0.00;
    Double cgst = 0.00;
    protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            Label lbltotaltaxamt = (Label)e.Item.FindControl("lbltotaltaxamt");
            TotalTaxamt += Convert.ToDouble(lbltotaltaxamt.Text.Trim());
            //TotalTaxamt = Convert.ToDouble(lbltotaltaxamt.Text.Trim());

            Label lblnetamt = (Label)e.Item.FindControl("lbltotalamt");
            Totalnetamt += Convert.ToDouble(lblnetamt.Text.Trim());

            Label lblsgst = (Label)e.Item.FindControl("lblsgst");
            sgst += Convert.ToDouble(lblsgst.Text.Trim());


            Label lblcgst = (Label)e.Item.FindControl("lblcgst");
            cgst += Convert.ToDouble(lblcgst.Text.Trim());
        }
        if (e.Item.ItemType == ListItemType.Footer)
        {
            Label lbltotaltaxamt1 = (Label)e.Item.FindControl("lbltotaltaxamt1");
            lbltotaltaxamt1.Text = string.Format("{0:f}", TotalTaxamt);

            Label lblnetamt1 = (Label)e.Item.FindControl("lbltotalamt1");
            lblnetamt1.Text = string.Format("{0:f}", Totalnetamt);


            Label tcgst = (Label)e.Item.FindControl("tcgst");
            tcgst.Text = string.Format("{0:f}", cgst);

            Label tsgst = (Label)e.Item.FindControl("tsgst");
            tsgst.Text = string.Format("{0:f}", sgst);


        }
        lbltaxinlmrp.Text = string.Format("{0:f}", Totalnetamt - TotalTaxamt);
       // lblSubTotal.Text = string.Format("{0:f}", Totalnetamt - TotalTaxamt);
        lbltaxicludsubtotal.Text = string.Format("{0:f}", TotalTaxamt);
       // lblSubTotal.Text = string.Format("{0:f}", TotalTaxamt);
        lblsubtotle.Text = string.Format("{0:f}", TotalTaxamt);
    }

    Double TotalTaxamt2 = 0.00;
    Double Totalnetamt2 = 0.00;
    protected void DataList2_ItemDataBound(object sender, DataListItemEventArgs e)
    {
        //if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        //{
        //    Label lbltotaltaxamt = (Label)e.Item.FindControl("lbltotaltaxamt");
        //    TotalTaxamt2 += Convert.ToDouble(lbltotaltaxamt.Text.Trim());

        //    Label lblnetamt = (Label)e.Item.FindControl("lbltotalamt");
        //    Totalnetamt2 += Convert.ToDouble(lblnetamt.Text.Trim());
        //}
        //if (e.Item.ItemType == ListItemType.Footer)
        //{
        //    Label lbltotaltaxamt1 = (Label)e.Item.FindControl("lbltotaltaxamt1");
        //    lbltotaltaxamt1.Text = string.Format("{0:f}", TotalTaxamt2);

        //    Label lblnetamt1 = (Label)e.Item.FindControl("lbltotalamt1");
        //    lblnetamt1.Text = string.Format("{0:f}", Totalnetamt2);

        //}
        //if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        //{

        //}
        //if (e.Item.ItemType == ListItemType.Footer)
        //{

        //}
    }

    protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            decimal q, x, tax, t, dp;
            Label lblqty1 = (Label)e.Row.FindControl("lbltotBV");
            x = Convert.ToDecimal(lblqty1.Text);
            lblqty1.Text = string.Format("{0:f}", x);
            Label lblqty = (Label)e.Row.FindControl("lblqty");
            tqty = tqty + Convert.ToInt32(lblqty.Text);
            Label lblW = (Label)e.Row.FindControl("lblqty");
            double wTotal = Convert.ToDouble(lblW.Text);
            x = x * Convert.ToDecimal(wTotal);
            gwTotal = gwTotal + wTotal;
            Label lblD = (Label)e.Row.FindControl("lblDepaosit");
            double dTotal = Convert.ToDouble(lblD.Text);
            gdTotal = gdTotal + dTotal;
            Label lbltBV = (Label)e.Row.FindControl("lbltBV");
            bvtot = bvtot + Convert.ToDouble(lbltBV.Text);
            //___________

            Label lblmrp = (Label)e.Row.FindControl("lblmrp");
            mrptot = mrptot + Convert.ToDouble(lblmrp.Text);

            Label lbldp = (Label)e.Row.FindControl("DP");
            dptot = dptot + Convert.ToDouble(lbldp.Text);
            totalsub = totalsub + (Convert.ToDouble(lbldp.Text) * Convert.ToInt32(lblqty.Text));
            mrptotle = mrptotle + (Convert.ToDouble(lblmrp.Text) * Convert.ToInt32(lblqty.Text));
            discount = mrptotle - totalsub;
            taxtotle = totalsub + dileviry;



            Label lbltotBV1 = (Label)e.Row.FindControl("lbltotBV1");


        }
        if (e.Row.RowType == DataControlRowType.Footer)
        {
            Label lblTD = (Label)e.Row.FindControl("lbltotalamount");
            lblTD.Text = String.Format("{0:f}", gdTotal);
            lbAmtWords1.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lblTD.Text.Trim()).ToString())));

            Label lbltotalqty = (Label)e.Row.FindControl("lbltotalqty");
            lbltotalqty.Text = string.Format("{0:0}", tqty);

            Label lblfootertbv = (Label)e.Row.FindControl("lblfootertbv");
            lblfootertbv.Text = string.Format("{0:f}", bvtot);
            Label lblfootermrp = (Label)e.Row.FindControl("lblfootermrp");
            lblfootermrp.Text = string.Format("{0:f}", mrptot);
            Label lblfooterDP = (Label)e.Row.FindControl("lblfooterDP");
            lblfooterDP.Text = string.Format("{0:f}", dptot);
         //   lblSubTotal.Text = string.Format("{0:f}", mrptotle);
            lbldiscount.Text = string.Format("{0:f}", objDUT.GetScalar("select Sum(isnull(Discount,0)*Quantity) from Product_order_details where MPOID=" + n1 + ""));
            lbltaxicludsubtotal.Text = string.Format("{0:f}", mrptotle - Convert.ToDouble(lbldiscount.Text));
         //   lblSubTotal.Text = string.Format("{0:f}", mrptotle - Convert.ToDouble(lbldiscount.Text));


            lbltaxincludtotal.Text = string.Format("{0:f}", Convert.ToDouble(lbldelivery.Text) + Convert.ToDouble(lbltaxicludsubtotal.Text));
        }
        lblsubpointcaption.Text = "BV";
        lbltotalPoints.Text = string.Format("{0:f}", bvtot);
    }
    protected void btinvoice_Click(object sender, EventArgs e)
    {
        challan.Visible = true;
    }
    protected void Label1_Click(object sender, EventArgs e)
    {
        challan.Visible = true;
    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            decimal q, x, tax, t, dp;
            Label lblqty1 = (Label)e.Row.FindControl("lbltotBV");
            x = Convert.ToDecimal(lblqty1.Text);
            lblqty1.Text = string.Format("{0:f}", x);
            Label lblqty = (Label)e.Row.FindControl("lblqty");
            tqty1 = tqty1 + Convert.ToInt32(lblqty.Text);
            Label lblW = (Label)e.Row.FindControl("lblqty");
            double wTotal = Convert.ToDouble(lblW.Text);
            x = x * Convert.ToDecimal(wTotal);
            gwTotal1 = gwTotal1 + wTotal;
            Label lblD = (Label)e.Row.FindControl("lblDepaosit");
            double dTotal = Convert.ToDouble(lblD.Text);
            gdTotal1 = gdTotal1 + dTotal;
            Label lbltbv = (Label)e.Row.FindControl("lbltbv");
            bvtot1 = bvtot1 + Convert.ToDouble(lbltbv.Text);

            Label lblmrp1 = (Label)e.Row.FindControl("lbltotBV");
            mrptot1 = mrptot1 + Convert.ToDouble(lblmrp1.Text);

            Label lbldp11 = (Label)e.Row.FindControl("lbldp11");
            dptot1 = dptot1 + Convert.ToDouble(lbldp11.Text);
            totalsub1 = gdTotal1;
            mrptotle1 = mrptotle1 + (Convert.ToDouble(lblmrp1.Text) * Convert.ToInt32(lblqty.Text));
            discount1 = mrptotle1 - totalsub1;
            taxtotle1 = totalsub1 + dileviry1;


        }
        if (e.Row.RowType == DataControlRowType.Footer)
        {
            Label lblTD = (Label)e.Row.FindControl("lbltotalamount");
            lblTD.Text = String.Format("{0:f}", gdTotal1);
            lblAmtWOrd.Text = ne.changeCurrencyToWords(string.Format("{0:f}", double.Parse((lblTD.Text.Trim()).ToString())));

            Label lbltotalqty = (Label)e.Row.FindControl("lbltotalqty");
            lbltotalqty.Text = string.Format("{0:0}", tqty1);

            Label lblfootertbv = (Label)e.Row.FindControl("lblfootertbv");
            lblfootertbv.Text = string.Format("{0:f}", bvtot1);
            lbltaxinlmrp.Text = string.Format("{0:f}", mrptotle1);
            lbldisc.Text = string.Format("{0:f}", objDUT.GetScalar("select Sum(isnull(Discount,0)*Quantity) from Product_order_details where MPOID=" + n1 + ""));
            lblsubtotle.Text = string.Format("{0:f}", mrptotle1 - Convert.ToDouble(lbldisc.Text));
            lbltaxtotle.Text = string.Format("{0:f}", Convert.ToDouble(Label33.Text) + Convert.ToDouble(lblsubtotle.Text));
        }
        lblsubpointcaptiono.Text = "BV";
        lbltotalPointso.Text = string.Format("{0:f}", bvtot1);
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}