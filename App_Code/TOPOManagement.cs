using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;


/// <summary>
/// Summary description for TOPOManagement
/// </summary>
public class TOPOManagement
{
    DataUtility objut = new DataUtility();
    public TOPOManagement()
    {
        //
        // TODO: Add constructor logic here
        // Management on Logistics movement 
        //
    }
    public int GetSID(Int64 ID, string IDType)
    {
        // Return SID for the given ID according to IDtype
        int SID = 0;
        if (IDType == "BRANCH")
        {
            SID = Convert.ToInt32(objut.GetScalar("select SID from BRANCH_MASTER where BRID=" + ID + ""));
        }
        if (IDType == "VENDOR")
        {
            SID = Convert.ToInt32(objut.GetScalar("select oSID from VENDOR_MASTER where VID=" + ID + ""));
        }

        return SID;
    }
    public int GetBRIDFranchisee(Int64 ID, string IDType)
    {
        // Return SID for the given ID according to IDtype
        int FRANCHISEE = 0;
        if (IDType == "BRANCH")
        {
            FRANCHISEE = Convert.ToInt32(objut.GetScalar("select FRanchisee from BRANCH_MASTER where BRID=" + ID + ""));
        }


        return FRANCHISEE;
    }
    public decimal GetTaxRate(Int64 PID, int SID, decimal Amount, string returnType)
    {
        // Return Taxrate, TaxAmount
        decimal taxrate = 0;
        int RCount = 0;
        if (returnType == "CGST")
        {
            taxrate = Convert.ToDecimal(objut.GetScalar("select Taxrate from Product_master where Pid=" + PID + "")); 
        }
        else
        {
            string TaxamountNrate = objut.GetScalar("select dbo.UDF_getTaxAmountNRate(" + PID + "," + 1 + "," + Amount + ")").ToString();
            if (TaxamountNrate != "0.00,0.00")
            {
                string[] strrate = TaxamountNrate.Split(',');
                if (returnType == "TaxRate")
                {
                    taxrate = Convert.ToDecimal(strrate[1].ToString());
                }
                 if (returnType == "TaxAmount")
                {
                    taxrate = Convert.ToDecimal(strrate[0].ToString());
                }
              
            }
            else
            {
                taxrate = 0;
            }
        }
        return taxrate;
    }
    public List<BillingDetails> GetBillDetails(Int64 FromID, Int64 ToID, int CForm, int FForm, string BillType, Int64 PID, decimal TEVprice, int QTY)
    {
        List<BillingDetails> BillDT = new List<BillingDetails>();

        BillingDetails BillingObj = new BillingDetails();
        string TaxHead = "", ShowTax = "";
        string CGST = "CGST";
        string SGST = "SGST";
        string IGST = "IGST";
        decimal CGSTRate = 0;
        decimal SGSTRate = 0;
        decimal IGSTRate = 0;
        int FromSID = 0, ToSID = 0, ToFranchisee = 0;
        decimal TaxRate = 0, TaxAmount = 0, TEWP = 0, NetAmount = 0;
        ToSID = GetSID(ToID, "BRANCH");
        ToFranchisee = GetBRIDFranchisee(ToID, "BRANCH");
        // Product Details 
        DataTable check = new DataTable();
        check = objut.GetDataTable("Select UsedasCombo=isnull(UsedasCombo,0) from product_master where PID=" + PID + "");
        DataTable DtPdetails = new DataTable();
        if (check.Rows.Count > 0)
        {
            int value = Convert.ToInt32(check.Rows[0]["UsedasCombo"]);
            if (value == 0)
            {

                DtPdetails = objut.GetDataTable("Select handlingcost=isnull(pm.handlingcost,0), pm.Pname, pm.Pcode,pm.Pdesc, pm.Barcode, pm.MRP, pm.DP, Dmargin=isnull([dbo].[UDF_getMargin](pm.pid," + ToID + ",'MARGIN'),0),UsedasCombo=isnull(pm.UsedasCombo,0),pm.expenseRate,pm.BV, pm.DCommission,pm.PTCID,pm.Comodity_ID, pm.PID from Product_Master pm where pm.PID=" + PID + "");
            }
            else
            {
                //DataTable DtPdetails = new DataTable();
                DtPdetails = objut.GetDataTable("Select handlingcost=isnull(pm.handlingcost,0),vpm.uid,pm.Pname, pm.Pcode,pm.Pdesc, pm.Barcode, pm.MRP, pm.DP, Dmargin=isnull([dbo].[UDF_getMargin](pm.pid," + ToID + ",'MARGIN'),0),UsedasCombo=isnull(pm.UsedasCombo,0),pm.expenseRate,pm.BV, pm.DCommission,pm.PTCID,pm.Comodity_ID, pm.PID from Product_Master pm,vendor_product_master vpm where vpm.pid=pm.pid and pm.PID=" + PID + "");
            }
        }


        if (DtPdetails.Rows.Count > 0)
        {
            // Add Basic Details
            BillingObj.PName = DtPdetails.Rows[0]["Pname"].ToString();
            BillingObj.SKUNo = DtPdetails.Rows[0]["Pcode"].ToString();
            BillingObj.Barcode = DtPdetails.Rows[0]["BARCODE"].ToString();
            BillingObj.Pdesc = DtPdetails.Rows[0]["Pdesc"].ToString();
            BillingObj.DP = Convert.ToDecimal(DtPdetails.Rows[0]["DP"]);
            BillingObj.MRP = Convert.ToDecimal(DtPdetails.Rows[0]["MRP"]);
            BillingObj.ME = Convert.ToDecimal(DtPdetails.Rows[0]["expenseRate"]);
            BillingObj.BV = Convert.ToDecimal(DtPdetails.Rows[0]["expenseRate"]);
            //BillingObj.BV = Convert.ToDecimal(DtPdetails.Rows[0]["BV"]); 
            BillingObj.UsedasCombo = Convert.ToInt32(DtPdetails.Rows[0]["UsedasCombo"]);
            BillingObj.DeliveryCom = Convert.ToDecimal(DtPdetails.Rows[0]["DCommission"]);
            BillingObj.Comodity_ID = Convert.ToInt32(DtPdetails.Rows[0]["Comodity_ID"]);
            BillingObj.PTCID = Convert.ToInt32(DtPdetails.Rows[0]["PTCID"]);
            BillingObj.PID = Convert.ToInt64(DtPdetails.Rows[0]["PID"]);
            BillingObj.UID = 1;// Convert.ToInt32(DtPdetails.Rows[0]["uid"]);
            BillingObj.DeliveryCharge = Convert.ToDecimal(DtPdetails.Rows[0]["handlingcost"]);
            // End Basic Details 

            // Add Logistic values

            if (BillType == "PO")
            {
                FromSID = GetSID(FromID, "VENDOR");
                if (FromSID == ToSID)
                {

                    TaxRate = GetTaxRate(PID, FromSID, TEVprice, "CGST");

                    TEWP = (TEVprice * 100) /(100 + TaxRate);
                    TaxAmount = TEVprice - TEWP;
                    NetAmount = (TEWP + TaxAmount) * QTY;
                    TaxHead = "SGST";
                    CGSTRate = TaxRate / 2;
                    SGSTRate = TaxRate / 2;
                    ShowTax = SGST + ' ' + string.Format("{0:f}", SGSTRate) + " | " + CGST + ' ' + string.Format("{0:f}", CGSTRate) + " | " + IGST + ' ' + string.Format("{0:f}", IGSTRate);

                }
                else
                {
                    // CST RATE of the billing State
                    TaxRate = GetTaxRate(PID, FromSID, TEVprice, "CGST");
                    TEWP = (TEVprice * 100) / (100 + TaxRate);
                    TaxAmount = TEVprice - TEWP;
                    TEWP = TEVprice - TaxAmount;
                    NetAmount = (TEWP + TaxAmount) * QTY;
                    TaxHead = "CGST";
                    IGSTRate = TaxRate;
                    ShowTax = SGST + ' ' + string.Format("{0:f}", SGSTRate) + " | " + CGST + ' ' + string.Format("{0:f}", CGSTRate) + " | " + IGST + ' ' + string.Format("{0:f}", IGSTRate);

                }
            }
            if (BillType == "TO")
            {
                FromSID = GetSID(FromID, "BRANCH");
                if (FromSID == ToSID)
                {

                    TaxRate = GetTaxRate(PID, FromSID, TEVprice, "CGST"); 
                    TaxAmount = TEVprice * TaxRate / 100;
                    TEWP = TEVprice;
                    //TEWP = (TEVprice * 100) / (100 + TaxRate);
                    //TaxAmount = TEVprice - TEWP;

                    NetAmount = (TEWP + TaxAmount) * QTY; 
                   // ShowTax = TaxHead + ' ' + string.Format("{0:f}", TaxRate);
                    CGSTRate = TaxRate / 2;
                    SGSTRate = TaxRate / 2;
                    ShowTax = SGST + ' ' + string.Format("{0:f}", SGSTRate) + " | " + CGST + ' ' + string.Format("{0:f}", CGSTRate) + " | " + IGST + ' ' + string.Format("{0:f}", IGSTRate);

                }
                else
                {

                    TaxRate = GetTaxRate(PID, FromSID, TEVprice, "CGST");
                    // TEWP = (TEVprice * 100) / (100 + TaxRate);
                    //TaxAmount = TEVprice - TEWP;

                    TaxAmount = TEVprice * TaxRate / 100;
                    TEWP = TEVprice;

                    NetAmount = (TEWP + TaxAmount) * QTY;
                    TaxHead = "N/A";
                  //  ShowTax = TaxHead + ' ' + string.Format("{0:f}", TaxRate);
                    IGSTRate = TaxRate;
                    ShowTax = SGST + ' ' + string.Format("{0:f}", SGSTRate) + " | " + CGST + ' ' + string.Format("{0:f}", CGSTRate) + " | " + IGST + ' ' + string.Format("{0:f}", IGSTRate);
                }
            }
            BillingObj.BasicPrice = TEVprice;
            BillingObj.TEWP = TEWP;
            BillingObj.TaxRate = TaxRate;
            BillingObj.TaxAmount = TaxAmount;
            BillingObj.TaxHead = TaxHead;
            BillingObj.ShowTax = ShowTax;
            BillingObj.Qty = QTY;
            BillingObj.Dmargin = Convert.ToDecimal(DtPdetails.Rows[0]["Dmargin"]);
            BillingObj.TotalBV = QTY * BillingObj.BV;
            BillingObj.TotalDP = QTY * BillingObj.DP;
            BillingObj.TotalMRP = QTY * BillingObj.MRP;
            BillingObj.TotalTEWP = QTY * BillingObj.TEWP;
            BillingObj.TotalNetAmount = NetAmount;
            BillingObj.IGST = IGST;
            BillingObj.SGST = SGST;
            BillingObj.CGST = CGST;
            BillingObj.IGSTRate = IGSTRate;
            BillingObj.SGSTRate = SGSTRate;
            BillingObj.CGSTRate = CGSTRate;
            BillDT.Add(BillingObj);
        }
        return BillDT;
    }

    public List<BillingDetails> GetPnameDetails(string Pname,string SKUNO,string BARCODE,int BRID,string InvoiceType)
    {
        List<BillingDetails> Getpname = new List<BillingDetails>();
        BillingDetails GetProduct = new BillingDetails();
        string strp = "";

        DataTable DtPDetail = new DataTable();
        if(Pname!="" && SKUNO=="" && BARCODE=="")
        {
            string spPname;

            int a = Pname.IndexOf('|');
            if (a > -1)
            {
                spPname = Pname.Substring(2, a - 2);
                Pname = spPname;
            }
            strp = "Select Pname, Pcode,Pdesc, Barcode, MRP, DP,UsedasCombo=isnull(UsedasCombo,0),BV,PTCID,Comodity_ID, PID from product_master where Pname='" + Pname + "'";
        }

        if(Pname=="" && SKUNO!="" && BARCODE=="")
        {
            string spSKUNO;

            int a = SKUNO.IndexOf('|');
            if (a > -1)
            {
                spSKUNO = SKUNO.Substring(2, a - 2);
                SKUNO = spSKUNO;
            }
            strp = "Select  pid,Dmargin,MRP,pcode,pname,barcode,UsedasCombo=isnull(UsedasCombo,0)  from product_master where pcode='" + SKUNO + "'";
        }

        if(Pname=="" && SKUNO=="" && BARCODE!="")
        {
            string BARCODESub;

            int a = BARCODE.IndexOf('|');
            if (a > -1)
            {
                BARCODESub = BARCODE.Substring(2, a - 2);
                BARCODE = BARCODESub;
            }
            strp = "Select Pname, Pcode,Pdesc, Barcode, MRP, DP,UsedasCombo=isnull(UsedasCombo,0),BV,PTCID,Comodity_ID, PID from product_master where Barcode='" + BARCODE + "'";
        }

        DtPDetail = objut.GetDataTable(strp);
        if (DtPDetail.Rows.Count > 0)
        {
            if(InvoiceType=="TO")
            {
                GetProduct.Qty = CurrentInventory.getInventory(BRID, Convert.ToInt32(DtPDetail.Rows[0]["PID"]), "QuantityInStock");
            }
            else
            {
                GetProduct.Qty = 0;
            }

            GetProduct.PName = DtPDetail.Rows[0]["Pname"].ToString();
            GetProduct.SKUNo=DtPDetail.Rows[0]["pcode"].ToString();
            GetProduct.Barcode=DtPDetail.Rows[0]["Barcode"].ToString();
            GetProduct.MRP=Convert.ToDecimal(DtPDetail.Rows[0]["MRP"].ToString());
            GetProduct.UsedasCombo =Convert.ToInt16(DtPDetail.Rows[0]["UsedasCombo"].ToString());
            GetProduct.PID = Convert.ToInt32(DtPDetail.Rows[0]["PID"].ToString());

            if(GetProduct.UsedasCombo==0)
            {
                //if (InvoiceType == "TO")
                //{
                //    GetProduct.DP = Convert.ToDecimal(objut.GetScalar("select top 1 DP from Product_master where pid=" + DtPDetail.Rows[0]["PID"] + " "));
                //}
                //else
                GetProduct.DP = Convert.ToDecimal(objut.GetScalar("select top 1  vendorcost from vendor_Product_master where pid=" + DtPDetail.Rows[0]["PID"] + " order by vpmid desc "));
            }
            else
            {
                GetProduct.DP = Convert.ToDecimal(objut.GetScalar("select top 1  vendorcost from vendor_Product_master where pid=" + DtPDetail.Rows[0]["PID"] + " order by vpmid desc "));
                //GetProduct.DP = Convert.ToDecimal(DtPDetail.Rows[0]["DP"]);
            }

            Getpname.Add(GetProduct);
        }
        return Getpname;
    }


    public List<BillingDetails> GetProductDetails(string pname, string pcode, string barcode, int brid, string InvoiceType)
    {
        List<BillingDetails> BillDT1 = new List<BillingDetails>();

        BillingDetails BillingObj = new BillingDetails();
        string strp = "";
        decimal VendorCost = 0;
        int PID = 0;
        DataTable DtPdetails = new DataTable();
        if (pname != "" && pcode == "" && barcode == "")
        {
            string spPname;

            int a = pname.IndexOf('|');
            if (a > -1)
            {
                spPname = pname.Substring(2, a - 2);
                pname = spPname;
                strp = "Select Pdesc, Pname, Pcode, Barcode, MRP, DP,UsedasCombo=isnull(UsedasCombo,0),BV=isnull(BV,0),PTCID,Comodity_ID, PID from product_master where replace(Pname,'''','')='" + pname.Replace("'", "") + "'";


            }

        }
        if (pcode != "" && pname == "" && barcode == "")
        {
            string spSKUNO;

            int a = pcode.IndexOf('|');
            if (a > -1)
            {
                spSKUNO = pcode.Substring(2, a - 2);
                pcode = spSKUNO;
            }
            strp = "Select Pdesc, Pname, Pcode, Barcode, MRP, DP,UsedasCombo=isnull(UsedasCombo,0),BV,PTCID,Comodity_ID, PID  from product_master where pcode='" + pcode + "'";
        }

        if (barcode != "" && pname == "" && pcode == "")
        {
            string BARCODESub;
            int a = barcode.IndexOf('|');
            if (a > -1)
            {
                BARCODESub = barcode.Substring(2, a - 2);
                barcode = BARCODESub;
            }
            strp = "Select Pdesc=Shortdesc, Pname, Pcode, Barcode, MRP, DP,UsedasCombo=isnull(UsedasCombo,0),BV,PTCID,Comodity_ID, PID from product_master where Barcode='" + barcode + "'";
        }

        DtPdetails = objut.GetDataTable(strp);
        if (DtPdetails.Rows.Count > 0)
        {
            if (InvoiceType == "TO")
            {

                //BillingObj.Qty=getSellerData.getInventory(brid,Convert.ToInt32(DtPdetails.Rows[0]["PID"]), "QuantityInStock");//Receiving from other side//
                BillingObj.Qty = CurrentInventory.getInventory(brid, Convert.ToInt32(DtPdetails.Rows[0]["PID"]), "QuantityInStock");//Receiving from other side//
            }
            else
            {
                BillingObj.Qty = 0;//Receiving From Vendor Side//
            }
            // Add Basic Details
            BillingObj.PName = DtPdetails.Rows[0]["Pname"].ToString();
            BillingObj.SKUNo = DtPdetails.Rows[0]["Pcode"].ToString();
            BillingObj.Barcode = DtPdetails.Rows[0]["BARCODE"].ToString();
      
            BillingObj.Pdesc = DtPdetails.Rows[0]["Pdesc"].ToString();

            BillingObj.MRP = Convert.ToDecimal(DtPdetails.Rows[0]["MRP"]);
            BillingObj.BV = Convert.ToDecimal(DtPdetails.Rows[0]["BV"]);
            BillingObj.UsedasCombo = Convert.ToInt32(DtPdetails.Rows[0]["UsedasCombo"]);
            BillingObj.Comodity_ID = Convert.ToInt32(DtPdetails.Rows[0]["Comodity_ID"]);
            BillingObj.PTCID = Convert.ToInt32(DtPdetails.Rows[0]["PTCID"]);
            BillingObj.PID = Convert.ToInt64(DtPdetails.Rows[0]["PID"]);
            // End Basic Details 

            // Add Logistic values
            if (BillingObj.UsedasCombo == 0)
            {
                if (InvoiceType == "TO")
                {
                    //BillingObj.DP = Convert.ToDecimal(objut.GetScalar("select top 1 vendorcost from vendor_Product_master where pid=" + DtPdetails.Rows[0]["PID"] + " "));
                    BillingObj.DP = Convert.ToDecimal(DtPdetails.Rows[0]["DP"]);
                }
                else
                    BillingObj.DP = Convert.ToDecimal(objut.GetScalar("select vendorcost from vendor_Product_master where pid=" + DtPdetails.Rows[0]["PID"] + " and vid=" + brid + ""));
            }
            else
            {
                BillingObj.DP = Convert.ToDecimal(DtPdetails.Rows[0]["DP"]);
            }

            BillDT1.Add(BillingObj);
        }
        return BillDT1;
    }

    protected int SendTOmsg(Int64 Re_de_id)
    {
        int result = 0;
        return result;
    }
}
public class BillingDetails
{
    public Int64 PID { get; set; }
    public string PName { get; set; }
    public string SKUNo { get; set; }
    public string Barcode { get; set; }
    public string Pdesc { get; set; }
    public string ShowTax { get; set; }

    public int UsedasCombo { get; set; }
    public string TaxHead { get; set; }
    public decimal TaxRate { get; set; }
    public decimal TaxAmount { get; set; }
    public int Comodity_ID { get; set; }
    public int PTCID { get; set; }

    public decimal BasicPrice { get; set; }
    public decimal MRP { get; set; }
    public decimal Dmargin { get; set; }
    public decimal DP { get; set; }
    public decimal vendorCost { get; set; }
    public decimal TEWP { get; set; }
    public decimal BV { get; set; }
    public decimal ME { get; set; }
    public int Qty { get; set; }
	public int UID { get; set; }

    public int TotalQty { get; set; }
    public decimal DeliveryCom { get; set; }
    public decimal DeliveryCharge { get; set; }
    public decimal TotalMRP { get; set; }
    public decimal TotalDP { get; set; }
    public decimal TotalBV { get; set; }
    public decimal TotalTEWP { get; set; }
    public decimal TotalTaxAmount { get; set; }
    public decimal TotalNetAmount { get; set; }
    public string CGST { get; set; }
    public string SGST { get; set; }
    public string IGST { get; set; }
    public decimal CGSTRate { get; set; }
    public decimal SGSTRate { get; set; }
    public decimal IGSTRate { get; set; }
    public string Commodity_ID { get; set; }
}