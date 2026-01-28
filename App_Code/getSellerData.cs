using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Web;
using System.Web.Services;
using System.Web.SessionState;

/// <summary>
/// Summary description for getSellerData
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line.
[System.Web.Script.Services.ScriptService]
public class getSellerData : System.Web.Services.WebService
{
    private DataUtility objDUT = new DataUtility();
    private Utility objUT = new Utility();
    private SqlDataReader sdr;
    private SqlDataReader sdr1;
    private int Result;
    private string result;
    private string validation = "";
    private string sendmails = "";
    private string sendingmailid, sendingmailpass, sendinghost;
    private string message, Results;

    public getSellerData()
    {
        //Uncomment the following line if using designed components
        //InitializeComponent();
    }

    [WebMethod]
    public List<string> GetAutoCommodityData(string username)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select top 10 cast(gstid as varchar)+' - '+cast(HSNcode as varchar)+' - '+Commodityname+' - '+ cast(isnull(GstRate,0) as varchar)+'%' as value from GSTCommodity_master where status=1 and (Commodityname LIKE '%" + username + "%' OR hsncode LIKE '%" + username + "%' OR GstRate LIKE'%" + username + "%'  OR HSNcodeno LIKE'%" + username + "%')");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["value"].ToString());
            }
        }
        else
        {
            result.Add("No record found.!");
        }
        sdr.Close();
        sdr.Dispose();
        return result;
    }

    [WebMethod]
    public List<featre_master> GetBrandList(int categoryId)
    {
        sdr = null;
        string Query = null;
        List<featre_master> categorylist = new List<featre_master>();
        if (categoryId <= 0)
        {
            Query = @"select top 10 *, (case when active=1 then 'Deactivate' else 'Activate' End )as Status,(case when active=1 then 'Active' else 'Not Active' End )as catstatus from Brand_master order by brandid";
        }
        else
        {
            Query = @"select top 10 *, (case when active=1 then 'Deactivate' else 'Activate' End )as Status,(case when active=1 then 'Active' else 'Not Active' End )as catstatus from Brand_master where brandid=" + categoryId + " order by brandid desc";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            featre_master categoryItem = new featre_master();
            categoryItem.brandid = Convert.ToInt32(sdr["brandid"].ToString());
            categoryItem.brandname = sdr["brandname"].ToString();
            categoryItem.description = sdr["description"].ToString();

            categoryItem.active = sdr["catstatus"].ToString();
            categoryItem.images = sdr["images"].ToString();
            categoryItem.changestatus = sdr["Status"].ToString();

            if (categoryItem.changestatus == "Deactivate")
            {
                categoryItem.Icon = "icon-remove";
                categoryItem.changestatus = "De-Activate";
                categoryItem.Activeclass = "success";
            }
            else
            {
                categoryItem.Icon = "icon-ok";
                categoryItem.changestatus = "Activate";
                categoryItem.Activeclass = "warning";
            }
            categorylist.Add(categoryItem);
        }
        return categorylist;
    }

    [WebMethod]
    public List<Manage_commoditylist> gstcommodityList(int CID)
    {
        string query = "select GSTID,	HSNcodeno,	HSNCode	,Commodityname, gstrate = case when gstrate = 'NIL' then 0  when GstRate = '--' then 0 when gstrate ='---' then 0 else gstrate end,	status from GSTCommodity_master ";
        if (CID > 0)
        {
            query = query + " Where GSTID='"+ CID +"'";
        }
        query = query + " order by gstid desc";

        List<Manage_commoditylist> stateList = new List<Manage_commoditylist>();

        try
        {
            sdr = objDUT.GetDataReader(query);

            while (sdr.Read())
            {
                Manage_commoditylist commodity = new Manage_commoditylist();
                commodity.comdesc= sdr["HSNcodeno"].ToString();
                commodity.comid = sdr["GSTID"].ToString();
                commodity.comname = sdr["HSNCode"].ToString();
                commodity.slabrate = sdr["Commodityname"].ToString();
                commodity.CGST = sdr["GstRate"].ToString();
                commodity.SGST = sdr["status"].ToString();

                int status = Convert.ToInt32(sdr["status"].ToString());
                commodity.comactive = status == 1 ? "Active" : "Deactive";
                commodity.Activeclass = status == 1 ? "success" : "warning";
                commodity.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                commodity.statusText = status == 1 ? "Deactivate" : "Activate";

                stateList.Add(commodity);
            }
        }
        catch (Exception ex)
        {
        }
        return stateList;
    }

    [WebMethod]
    public List<Product_Master> GetSaveProdCategoryList(int categoryId, int SLID)
    {
        sdr = null;
        string Query = null;
        List<Product_Master> categorylist = new List<Product_Master>();
        if (categoryId <= 0)
        {
            Query = @"select pm.Usedascombo, pm.showOnHome, pm.new_product, pm.DCommission,HSNno=(select top 1 cast(gstid as varchar)+' - '+cast(HSNcode as varchar)+' - '+Commodityname+' - '+ cast(isnull(GstRate,0) as varchar)+'%' as value from GSTCommodity_master where hsncode=pm.hsncode),pm.Dmargin,pm.HandlingCOst,pm.productURL,pm.ptcid,pm.Comodity_ID,pm.pActive,categoryid=isnull(pm.categoryid,0), pm.pname,pm.pid,pm.Offeredstat_date,pm.offeredend_date, pm.trackinventory,pm.seller_price,pm.offered_price,pm.company_price, pm.shortdesc,pm.MRP,pm.DP,pm.BV,pm.ExpenseRate,pm.Pcode,pm.BArcode,pm.brandID, pm.DirectDiscount,pm.CompanyDiscount,pm.Slid from product_master pm where pm.pActive in (1,0) order by pm.pid ";
        }
        else
        {
            // Query = "select pm.slid,pm.mrp as mrp,sim.categoryid,sim.producturl as urlkeyword,isnull(sim.description,'') as description,sim.isactive,sim.Quantity,sim.Approved,  isnull(pm.barcode,'') as barcode,pm.trackinventory,pm.outstockPurchase,sim.seller_price,sim.offer_price,sim.company_price,isnull(pm.Offeredstat_date,'01/01/1900') as Offeredstat_date,isnull(pm.offeredend_date,'01/01/1900') as offeredend_date,pm.brandid,isnull(pm.shortdesc,'') as shortdesc, pm.pid,pm.pName,pm.directdiscount,pm.companydiscount,pm.pActive,pm.pcode,pm.max_quantity,pm.min_quantity,pm.reorder_Quantity,pm.avg_Quantity,pm.productURL from Product_master pm  inner join sellerinventory_master sim  on pm.pid=sim.pid where sim.slid='" + SLID + "' AND SIM.PID='" + categoryId + "' ORDER BY  SIM.PID";
            Query = @"select pm.Usedascombo, pm.showOnHome, pm.new_product, pm.DCommission,HSNno=(select top 1 cast(gstid as varchar)+' - '+cast(HSNcode as varchar)+' - '+Commodityname+' - '+ cast(isnull(GstRate,0) as varchar)+'%' as value from GSTCommodity_master where hsncode=pm.hsncode),pm.Dmargin,pm.HandlingCOst,pm.productURL,pm.ptcid,pm.Comodity_ID, pm.pActive,categoryid=isnull(pm.categoryid,0),pm.pname,pm.pid,pm.Offeredstat_date,pm.offeredend_date, pm.trackinventory,pm.seller_price,pm.offered_price,pm.company_price, pm.shortdesc,pm.MRP,pm.DP,pm.BV,pm.ExpenseRate,pm.Pcode,pm.BArcode,pm.brandID, pm.DirectDiscount,pm.CompanyDiscount,pm.Slid from product_master pm where pm.pActive in (1,0) and pm.pid=" + categoryId + " order by pm.pid ";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        { //total_Quantity
            Product_Master ProductItem = new Product_Master();
            ProductItem.productType = sdr["Usedascombo"].ToString();
            ProductItem.productURL = sdr["productURL"].ToString();
            ProductItem.min_qty = sdr["showOnHome"].ToString();
            // ProductItem.max_qty = sdr["Quantity"].ToString();
            // ProductItem.reorder_qty = sdr["reorder_Quantity"].ToString();
            ProductItem.pid = sdr["pid"].ToString();
            ProductItem.pName = sdr["pname"].ToString();
            ProductItem.pShoDesc = sdr["shortdesc"].ToString();
            ProductItem.pCode = sdr["pcode"].ToString();
            ProductItem.brandid = Convert.ToInt32(sdr["brandid"].ToString());
            ProductItem.PTCID = Convert.ToInt32(sdr["ptcid"].ToString());
            ProductItem.Comodity_ID = Convert.ToInt32(sdr["Comodity_ID"].ToString());
            ProductItem.CourierCharge = Convert.ToDouble(sdr["HandlingCOst"].ToString());
            ProductItem.categoryid = Convert.ToInt32(sdr["categoryid"].ToString());
            ProductItem.pShoDesc = sdr["shortdesc"].ToString();
            ProductItem.HSnNo = sdr["hsnno"].ToString();
            ProductItem.mrp = Convert.ToDouble(string.Format("{0:f}", sdr["mrp"]));
            ProductItem.companydiscount = Convert.ToDouble(sdr["companydiscount"].ToString());
            ProductItem.directdiscount = Convert.ToDouble(sdr["directdiscount"].ToString());

            ProductItem.seller_price = Convert.ToDouble(string.Format("{0:f}", sdr["seller_price"]));
            ProductItem.offered_price = Convert.ToDouble(string.Format("{0:f}", sdr["offered_price"]));

            ProductItem.bv = Convert.ToDouble(string.Format("{0:f}", sdr["BV"]));
            ProductItem.dp = Convert.ToDouble(string.Format("{0:f}", sdr["DP"]));

            ProductItem.cart_margin = Convert.ToDouble(string.Format("{0:f}", sdr["Dmargin"]));
            ProductItem.DCommission = Convert.ToDouble(string.Format("{0:f}", sdr["DCommission"]));

            ProductItem.company_price = Convert.ToDouble(sdr["company_price"]);

            ProductItem.Offeredstat_date = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(sdr["Offeredstat_date"].ToString()));
            ProductItem.offeredend_date = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(sdr["offeredend_date"].ToString()));

            //  ProductItem.PprodOutofstock = sdr["isactive"].ToString();
            ProductItem.Trackinventory = sdr["trackinventory"].ToString();
            ProductItem.Bar_code = sdr["barcode"].ToString();
            int status = Convert.ToInt32(Convert.ToBoolean(sdr["pActive"].ToString()));
            ProductItem.pActive = status == 1 ? "Acitve" : "Inactive";
            ProductItem.activeclass = status == 1 ? "success" : "warning";
            ProductItem.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
            ProductItem.statusText = status == 1 ? "Inactivate" : "Activate";
            //******************Approve or not*******************************//
            ProductItem.Approved = sdr["pActive"].ToString();
            if (ProductItem.Approved == "0")
            {
                ProductItem.Approved = "Not Approve";
                ProductItem.Activeclass = "warning";
            }
            if (ProductItem.Approved == "1")
            {
                ProductItem.Approved = "Approve";
                ProductItem.Activeclass = "success";
            }
            if (ProductItem.Approved == "2")
            {
                ProductItem.Approved = "Reject";
                ProductItem.Activeclass = "important";
            }
            //****************************************************************//
            ProductItem.slid = Convert.ToInt32(sdr["slid"]);
            //---------------------

            categorylist.Add(ProductItem);
        }
        return categorylist;
    }

    [WebMethod]
    public DataTable GetROList1(Int64 FromID, Int64 RequestID, string Type, int ROStatus, DateTime FromDate, DateTime ToDate)
    {
        DataTable DTROLIST = new DataTable();
        DataUtility objUt = new DataUtility();
        string q = "select RO.EntryDate,RO.RequireDate,FROMName=BRF.BRNAME+' ('+BRF.BRCODE+')',TOName=BRT.BRNAME+' ('+BRT.BRCODE+')', RO.Remark,RO.PONumber,RO.ROID,RONumber=RO.ROnumber,RequestID=RO.RequestID,FromID=RO.FromID,ToID=RO.ToID,TotalItems=(Select Count(*) from RequestOrder_Details pod where pod.ROID=RO.ROID ),TotalQty=(Select Sum(QTY) from RequestOrder_Details pod where pod.roid=RO.ROID ),RO.TotalDP,Status=case when RO.Status=0 then 'Pending' when RO.Status=29 then 'TO Generated' else o.sstatus end from Requestorder RO left outer join   orderstatus_master o on o.id=ro.Status, Branch_master BRT, BRanch_master BRF  where BRF.BRID=RO.FromID and RO.ToID=BRT.BRID ";
        if (FromID > 0)
        {
            if (FromID == 1)
            {
                q = q + " and RO.FromID in (1,(select BRID from Branch_master where franchisee=2))";
            }
            else
            {
                q = q + " and RO.FromID=" + FromID + "";
            }
        }
        //if (RequestID > 0)
        //{
        //    q = q + " and RO.Transferto=" + RequestID + "";
        //}
        if (FromDate.ToString() != "01-01-1900" && ToDate.ToString() != "01-01-1900")
        {
            q = q + " and RO.EntryDate>='" + FromDate.ToString() + "' and RO.EntryDate<='" + ToDate.ToString() + "'";
        }
        //if (ROStatus > -1)
        //{
        //    q = q + " and RO.POStatus=" + ROStatus + "";
        //}
        if (Type == "DSPROLIST")
        {
            q = q + " and RO.ToID in (select BRID FRom Branch_master where Franchisee=1 and BRactive=1)";
        }
        if (Type == "MSSROLIST")
        {
            q = q + " and RO.ToID in (select BRID FRom Branch_master where Franchisee=3 and BRactive=1)";
        }
        if (Type == "MSPROLIST")
        {
            q = q + " and RO.ToID in (select BRID FRom Branch_master where Franchisee=4 and BRactive=1)";
        }
        q = q + "order by RO.EntryDate desc";
        DTROLIST = objUt.GetDataTable(q);
        return DTROLIST;
    }

    [WebMethod]
    public List<Product_Master> GetSearchProductList(int SLID, int pid, string pricefrom, string priceto, string sku)
    {
        List<Product_Master> categorylist = new List<Product_Master>();
        try
        {
            sdr = null;
            string Query = null;

            //if (categoryId <= 0)
            //{
            //    Query = @"select   sim.isactive,sim.Quantity,isnull(pm.barcode,'') as barcode,pm.trackinventory,pm.outstockPurchase,pm.seller_price,pm.offered_price,pm.company_price,isnull(pm.Offeredstat_date,'01/01/1900') as Offeredstat_date,isnull(pm.offeredend_date,'01/01/1900') as offeredend_date,pm.brandid,pm.shortdesc, pm.pid,pm.pName,pm.mrp,pm.directdiscount,pm.companydiscount,pm.pActive,pm.pcode,pm.max_quantity,pm.min_quantity,pm.reorder_Quantity,pm.avg_Quantity,pm.productURL from Product_master pm  inner join sellerinventory_master sim  on pm.pid=sim.pid where pactive=1 and  sim.slid='" + SLID + "' ORDER BY SIM.PID";
            //}
            //else
            //{
            //    Query = "select sim.isactive,sim.Quantity,  isnull(pm.barcode,'') as barcode,pm.trackinventory,pm.outstockPurchase,pm.seller_price,pm.offered_price,pm.company_price,isnull(pm.Offeredstat_date,'01/01/1900') as Offeredstat_date,isnull(pm.offeredend_date,'01/01/1900') as offeredend_date,pm.brandid,pm.shortdesc, pm.pid,pm.pName,pm.mrp,pm.directdiscount,pm.companydiscount,pm.pActive,pm.pcode,pm.max_quantity,pm.min_quantity,pm.reorder_Quantity,pm.avg_Quantity,pm.productURL from Product_master pm  inner join sellerinventory_master sim  on pm.pid=sim.pid where pactive=1 and sim.slid='" + SLID + "' AND SIM.PID='" + categoryId + "' ORDER BY  SIM.PID";
            //}
            Query = @"select   sim.price as mrp,sim.isactive,sim.Quantity,isnull(pm.barcode,'') as barcode,pm.trackinventory,pm.outstockPurchase,pm.seller_price,pm.offered_price,pm.company_price,isnull(pm.Offeredstat_date,'01/01/1900') as Offeredstat_date,isnull(pm.offeredend_date,'01/01/1900') as offeredend_date,pm.brandid,pm.shortdesc, pm.pid,pm.pName,pm.directdiscount,pm.companydiscount,pm.pActive,pm.pcode,pm.max_quantity,pm.min_quantity,pm.reorder_Quantity,pm.avg_Quantity,pm.productURL from Product_master pm  inner join sellerinventory_master sim  on pm.pid=sim.pid where pactive=1 and  sim.slid='" + SLID + "'";
            if (pid != 0)
            {
                Query += " and sim.pid='" + pid + "'";
            }
            if (pricefrom != "")
            {
                Query += " and sim.price>='" + pricefrom + "'";
            }
            if (priceto != "")
            {
                Query += " and sim.price<='" + priceto + "'";
            }
            if (sku != "")
            {
                Query += " and pm.pcode='" + sku + "'";
            }
            Query += " ORDER BY SIM.PID";
            sdr = objDUT.GetDataReader(Query);

            while (sdr.Read())
            { //total_Quantity
                Product_Master ProductItem = new Product_Master();
                ProductItem.avg_quantity = sdr["avg_Quantity"].ToString();
                ProductItem.productURL = sdr["productURL"].ToString();
                ProductItem.min_qty = sdr["Quantity"].ToString();
                ProductItem.max_qty = sdr["Quantity"].ToString();
                ProductItem.reorder_qty = sdr["reorder_Quantity"].ToString();
                ProductItem.pid = sdr["pid"].ToString();
                ProductItem.pName = sdr["pname"].ToString();
                ProductItem.pShoDesc = sdr["shortdesc"].ToString();
                ProductItem.pCode = sdr["pcode"].ToString();
                ProductItem.brandid = Convert.ToInt32(sdr["brandid"].ToString());

                ProductItem.mrp = Convert.ToDouble(sdr["mrp"].ToString());
                ProductItem.companydiscount = Convert.ToDouble(sdr["companydiscount"].ToString());
                ProductItem.directdiscount = Convert.ToDouble(sdr["directdiscount"].ToString());

                ProductItem.seller_price = Convert.ToDouble(string.Format("{0:f}", sdr["seller_price"]));
                ProductItem.offered_price = Convert.ToDouble(string.Format("{0:f}", sdr["offered_price"]));

                ProductItem.company_price = Convert.ToDouble(sdr["company_price"]);
                ProductItem.Offeredstat_date = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(sdr["Offeredstat_date"].ToString()));
                ProductItem.offeredend_date = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(sdr["offeredend_date"].ToString()));

                ProductItem.PprodOutofstock = sdr["isactive"].ToString();
                ProductItem.Trackinventory = sdr["trackinventory"].ToString();
                ProductItem.Bar_code = sdr["barcode"].ToString();
                int status = Convert.ToInt32(Convert.ToBoolean(sdr["pActive"].ToString()));
                ProductItem.pActive = status == 1 ? "Acitve" : "Deactive";
                ProductItem.activeclass = status == 1 ? "success" : "warning";
                ProductItem.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                ProductItem.statusText = status == 1 ? "Deactivate" : "Activate";

                //---------------------

                categorylist.Add(ProductItem);
            }
        }
        catch (Exception ex)
        {
            string st = ex.Message;
        }
        return categorylist;
    }

    [WebMethod]
    public List<Product_Master> productlist(Category_param category)
    {
        sdr = null;
        string Query = null;
        List<Product_Master> categorylist = new List<Product_Master>();
        if (category.categoryid <= 0)
        {
            Query = "select pm.pid,pm.pname from Product_master pm inner join Category_product pc on pm.pid=pc.pid  where ( pm.slid=" + category.slid + " Or pm.slid=0 ) order by pm.pname ";
        }
        else
        {
            Query = "select pm.pid,pm.pname from Product_master pm inner join Category_product pc on pm.pid=pc.pid where  pc.categoryid =" + category.categoryid + " and ( pm.slid=" + category.slid + " Or pm.slid=0 )  order by pm.pname";//
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Product_Master categoryitem = new Product_Master();
            categoryitem.pid = sdr["pid"].ToString();
            categoryitem.pName = sdr["pname"].ToString();
            categorylist.Add(categoryitem);
        }
        return categorylist;
    }

    [WebMethod]
    public int SaveManageCatgory_Seller(Product_Master proParam)
    {
        SqlParameter[] arrParam = new SqlParameter[12];
        arrParam[0] = new SqlParameter("@Qty", SqlDbType.VarChar);
        arrParam[0].Value = proParam.max_qty;
        arrParam[1] = new SqlParameter("@isactive", SqlDbType.VarChar);
        arrParam[1].Value = proParam.PprodOutofstock;

        arrParam[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 200);
        arrParam[2].Value = proParam.Querytype;

        arrParam[3] = new SqlParameter("@pid", SqlDbType.Int);
        arrParam[3].Value = proParam.pid;

        arrParam[4] = new SqlParameter("@slid", SqlDbType.Int);
        arrParam[4].Value = proParam.slid;

        arrParam[5] = new SqlParameter("@categoryid", SqlDbType.BigInt);
        arrParam[5].Value = proParam.categoryid;

        arrParam[6] = new SqlParameter("@Description", SqlDbType.NVarChar);
        arrParam[6].Value = proParam.pShoDesc;

        arrParam[7] = new SqlParameter("@intResult", SqlDbType.Int);
        arrParam[7].Direction = ParameterDirection.Output;

        arrParam[8] = new SqlParameter("@price", SqlDbType.Money);
        arrParam[8].Value = Convert.ToDouble(proParam.price);

        arrParam[9] = new SqlParameter("@ProductURl", SqlDbType.VarChar, 200);
        arrParam[9].Value = proParam.productURL;

        //arrParam[10] = new SqlParameter("@margin", SqlDbType.Money);
        //arrParam[10].Value = "1";

        //arrParam[11] = new SqlParameter("@hcharge", SqlDbType.Money);
        //arrParam[11].Value = "1";

        //arrParam[12] = new SqlParameter("@shipcharge", SqlDbType.Money);
        //arrParam[12].Value = "1";

        //arrParam[13] = new SqlParameter("@me", SqlDbType.Money);
        //arrParam[13].Value = "1";

        //arrParam[14] = new SqlParameter("@subdiscount", SqlDbType.Money);
        //arrParam[14].Value ="1";

        arrParam[10] = new SqlParameter("@seller", SqlDbType.Money);
        arrParam[10].Value = proParam.seller_price;

        arrParam[11] = new SqlParameter("@offreprice", SqlDbType.Money);
        arrParam[11].Value = proParam.offered_price;

        int res = objDUT.ExecuteSqlSP(arrParam, "sp_sellerSaveProduct");
        return res;
    }

    [WebMethod]
    public int SaveManageCatgory(Product_Master proParam)
    {
        int res = 10;

        //try
        //{
        string[] values = { };
        //if (proParam.Querytype != "updatePrice")
        //{
        //    string s = proParam.HSnNo;
        //    values = s.Split('-');
        //    if (!objDUT.IsExist("select count(*) from GSTCommodity_master where gstid=" + Convert.ToInt32(values[0].Trim()) + " and GstRate='" + values[3].Trim().TrimEnd('%') + "' and status=1"))
        //    {
        //        res = 0;
        //        return res;

        //    }
        //}
        SqlParameter[] arrParam = new SqlParameter[37];
        arrParam[0] = new SqlParameter("@max_Quantity", SqlDbType.VarChar);
        arrParam[0].Value = "0";// proParam.max_qty;
        arrParam[1] = new SqlParameter("@reOrder_Quantity", SqlDbType.VarChar);
        arrParam[1].Value = "0";// proParam.reorder_qty;
                                // categoryid scid pCode pName totalquantity Querytype actualcost expenseRate mrp dp netprofit pShoDesc pDesc newproduct featured brandid slid companydiscount
        arrParam[2] = new SqlParameter("@productcode", SqlDbType.VarChar, 200);
        arrParam[2].Value = proParam.pCode;
        arrParam[3] = new SqlParameter("@productname", SqlDbType.VarChar, 500);
        arrParam[3].Value = proParam.pName;
        arrParam[4] = new SqlParameter("@min_Quantity", SqlDbType.VarChar, 20);
        arrParam[4].Value = proParam.min_qty;
        arrParam[5] = new SqlParameter("@querytype", SqlDbType.VarChar, 200);
        arrParam[5].Value = proParam.Querytype;
        arrParam[6] = new SqlParameter("@avg_Quantity", SqlDbType.VarChar, 20);
        arrParam[6].Value = "0";// proParam.avg_quantity;
        arrParam[7] = new SqlParameter("@oferedDisc", SqlDbType.Money);
        arrParam[7].Value = 0;// Convert.ToDecimal(proParam.directdiscount);
        arrParam[8] = new SqlParameter("@price", SqlDbType.Money);
        arrParam[8].Value = Convert.ToDouble(proParam.mrp);
        arrParam[9] = new SqlParameter("@shortdes", SqlDbType.VarChar, 8000);
        arrParam[9].Value = proParam.pShoDesc;
        arrParam[10] = new SqlParameter("@brandid", SqlDbType.Int);
        arrParam[10].Value = proParam.brandid;
        arrParam[11] = new SqlParameter("@companydiscount", SqlDbType.Money);
        arrParam[11].Value = 0;// proParam.companydiscount;
        arrParam[12] = new SqlParameter("@intresult", SqlDbType.Int);
        arrParam[12].Direction = ParameterDirection.Output;
        arrParam[13] = new SqlParameter("@pid", SqlDbType.Int);
        arrParam[13].Value = proParam.pid;
        arrParam[14] = new SqlParameter("@producturl", SqlDbType.VarChar, 250);
        arrParam[14].Value = proParam.productURL;
        arrParam[15] = new SqlParameter("@seller_price", SqlDbType.Money);
        arrParam[15].Value = Convert.ToDouble(proParam.mrp);
        arrParam[16] = new SqlParameter("@offered_price", SqlDbType.Money);
        arrParam[16].Value = Convert.ToDouble(proParam.mrp);
        arrParam[17] = new SqlParameter("@company_price", SqlDbType.Money);
        arrParam[17].Value = Convert.ToDouble(proParam.mrp);
        arrParam[18] = new SqlParameter("@Offeredstat_date", SqlDbType.VarChar, 20);
        arrParam[18].Value = "01-01-1900";
        arrParam[19] = new SqlParameter("@offeredend_date", SqlDbType.VarChar, 20);
        arrParam[19].Value = "01-01-1900";// proParam.offeredend_date;
        arrParam[20] = new SqlParameter("@trackinventory", SqlDbType.VarChar, 20);
        arrParam[20].Value = "1";// proParam.Trackinventory;
        arrParam[21] = new SqlParameter("@outstockPurchase", SqlDbType.VarChar, 20);
        arrParam[21].Value = "1";// proParam.PprodOutofstock;
        arrParam[22] = new SqlParameter("@barcode", SqlDbType.VarChar, 500);
        arrParam[22].Value = "";// proParam.Bar_code;
        arrParam[23] = new SqlParameter("@slid", SqlDbType.Int);
        arrParam[23].Value = proParam.slid;
        arrParam[24] = new SqlParameter("@categoryid", SqlDbType.BigInt);
        arrParam[24].Value = proParam.categoryid;
        arrParam[25] = new SqlParameter("@Approved", SqlDbType.Int);
        arrParam[25].Value = proParam.changestatus;
        arrParam[26] = new SqlParameter("@PTCID", SqlDbType.Int);
        arrParam[26].Value = proParam.PTCID;
        arrParam[27] = new SqlParameter("@Comodity_ID", SqlDbType.Int);
        try
        {
            arrParam[27].Value = Convert.ToInt32(values[0].Trim());
        }
        catch
        {
            arrParam[27].Value = 0;
        }
        arrParam[28] = new SqlParameter("@CourierCharge", SqlDbType.Money);
        arrParam[28].Value = 0;//proParam.CourierCharge;
        arrParam[29] = new SqlParameter("@DCommission", SqlDbType.Money);
        arrParam[29].Value = proParam.DCommission;

        arrParam[30] = new SqlParameter("@Dmargin", SqlDbType.Money);
        arrParam[30].Value = 0;// proParam.cart_margin;

        arrParam[31] = new SqlParameter("@bv", SqlDbType.Money);
        arrParam[31].Value = proParam.bv;

        arrParam[32] = new SqlParameter("@dp", SqlDbType.Money);
        arrParam[32].Value = proParam.dp;
        arrParam[33] = new SqlParameter("@Taxrate", SqlDbType.Money);
        try
        {
            arrParam[33].Value = Convert.ToDecimal(values[3].TrimEnd('%'));
        }
        catch
        {
            arrParam[33].Value = 0;
        }

        arrParam[34] = new SqlParameter("@new_product", SqlDbType.VarChar,10);
        arrParam[34].Value = proParam.productType;

        string[] HSnNo;
        HSnNo = proParam.HSnNo.Split('-');
        arrParam[35] = new SqlParameter("@HSNCODE", SqlDbType.VarChar, 50);
        if (proParam.Querytype != "updatePrice")
        {
            arrParam[35].Value = HSnNo[1].Trim();
        }
        else {
            arrParam[35].Value = "0";
        }
        arrParam[36] = new SqlParameter("@asCombo", SqlDbType.VarChar, 50);
        arrParam[36].Value = proParam.asCombo;

        //arrParam[33].Value = Convert.ToDecimal(values[3].TrimEnd('%'));

        res = objDUT.ExecuteSqlSP(arrParam, "addgeneraldetails_seller");
        //}
        //catch
        //{
        //    res = 0;
        //}

        return res;
    }

    [WebMethod]
    public List<DispatchReport> GetOrderlist(string slid, string Orderno, string paymentmode, string payamt, string fromdate, string todate)
    {
        List<DispatchReport> MemberSearchlist = new List<DispatchReport>();
        try
        {
            string[] fromdates, todates;
            if (paymentmode == "Select Payment Mode")
            {
                paymentmode = "";
            }

            string datefrom = "", dateto = "";
            if (fromdate != "" && todate != "")
            {
                fromdates = fromdate.Split('/');
                todates = todate.Split('/');
                datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
                dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            }
            sdr = null;
            SqlParameter[] param = new SqlParameter[6];
            param[0] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
            param[0].Value = slid;
            param[1] = new SqlParameter("@orderno", SqlDbType.VarChar, 100);
            param[1].Value = Orderno;
            param[2] = new SqlParameter("@paymentmode", SqlDbType.VarChar, 100);
            param[2].Value = paymentmode;
            param[3] = new SqlParameter("@fromdate", SqlDbType.VarChar, 100);
            param[3].Value = fromdate;
            param[4] = new SqlParameter("@todate", SqlDbType.VarChar, 100);
            param[4].Value = todate;
            param[5] = new SqlParameter("@paymentamount", SqlDbType.VarChar, 100);
            param[5].Value = payamt;

            sdr = objDUT.GetDataReaderSP(param, "SP_SellerOrderList");
            while (sdr.Read())
            {
                //custname,custEmail,custMobile,Custpassword,custaddress,custstate,custlandmark ,custdate
                DispatchReport membersearch = new DispatchReport();
                membersearch.Loginid = sdr["custEmail"].ToString();
                membersearch.Fname = sdr["custName"].ToString();

                membersearch.PaymentMode = sdr["paymentmode"].ToString();
                membersearch.invoice = sdr["invoiceNO"].ToString();
                membersearch.Orderno = sdr["orderno"].ToString();
                membersearch.DispatchMode = sdr["productdispatch"].ToString();
                membersearch.orderstatus = sdr["Status"].ToString();
                membersearch.updatestatus = sdr["productdispatch"].ToString();
                membersearch.orderdate = string.Format("{0:dd/MM/yyyy}", sdr["orderDate"]);
                membersearch.paymentstatus = sdr["paymentStatus"].ToString();
                membersearch.orderstatusNumeric = sdr["orderstatus"].ToString();
                membersearch.amount = string.Format("{0:f}", sdr["totalamount"]);
                membersearch.mpoid = sdr["mpoid"].ToString();
                membersearch.mpsoid = sdr["mpsoid"].ToString();
                MemberSearchlist.Add(membersearch);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }

    [WebMethod]
    public List<DispatchReport> GetOrder(string slid, string Orderno, string paymentmode, string payamt, string fromdate, string todate)
    {
        List<DispatchReport> MemberSearchlist = new List<DispatchReport>();
        try
        {
            string[] fromdates, todates;
            if (paymentmode == "Select Payment Mode")
            {
                paymentmode = "";
            }

            string datefrom = "", dateto = "";
            if (fromdate != "" && todate != "")
            {
                fromdates = fromdate.Split('/');
                todates = todate.Split('/');
                datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
                dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            }
            sdr = null;
            SqlParameter[] param = new SqlParameter[6];
            param[0] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
            param[0].Value = slid;
            param[1] = new SqlParameter("@orderno", SqlDbType.VarChar, 100);
            param[1].Value = Orderno;
            param[2] = new SqlParameter("@paymentmode", SqlDbType.VarChar, 100);
            param[2].Value = paymentmode;
            param[3] = new SqlParameter("@fromdate", SqlDbType.VarChar, 100);
            param[3].Value = fromdate;
            param[4] = new SqlParameter("@todate", SqlDbType.VarChar, 100);
            param[4].Value = todate;
            param[5] = new SqlParameter("@paymentamount", SqlDbType.VarChar, 100);
            param[5].Value = payamt;

            sdr = objDUT.GetDataReaderSP(param, "SP_SellerOrder");
            while (sdr.Read())
            {
                //custname,custEmail,custMobile,Custpassword,custaddress,custstate,custlandmark ,custdate
                DispatchReport membersearch = new DispatchReport();
                membersearch.Loginid = sdr["custEmail"].ToString();
                membersearch.Fname = sdr["custName"].ToString();

                membersearch.PaymentMode = sdr["paymentmode"].ToString();
                membersearch.invoice = sdr["invoiceNO"].ToString();
                membersearch.Orderno = sdr["orderno"].ToString();
                membersearch.DispatchMode = sdr["productdispatch"].ToString();
                membersearch.orderstatus = sdr["Status"].ToString();
                membersearch.updatestatus = sdr["productdispatch"].ToString();
                membersearch.orderdate = string.Format("{0:dd/MM/yyyy}", sdr["orderDate"]);
                membersearch.paymentstatus = sdr["paymentStatus"].ToString();
                membersearch.orderstatusNumeric = sdr["orderstatus"].ToString();
                membersearch.amount = string.Format("{0:f}", sdr["totalamount"]);
                membersearch.mpoid = sdr["mpoid"].ToString();
                membersearch.mpsoid = sdr["mpsoid"].ToString();
                MemberSearchlist.Add(membersearch);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }

    [WebMethod]
    public List<DispatchReport> GetDispatchlist(string slid, string Orderno, string paymentmode, string payamt, string fromdate, string todate)
    {
        List<DispatchReport> MemberSearchlist = new List<DispatchReport>();
        try
        {
            string[] fromdates, todates;
            if (paymentmode == "Select Payment Mode")
            {
                paymentmode = "";
            }

            string datefrom = "", dateto = "";
            if (fromdate != "" && todate != "")
            {
                fromdates = fromdate.Split('/');
                todates = todate.Split('/');
                datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
                dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            }
            sdr = null;
            SqlParameter[] param = new SqlParameter[6];
            param[0] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
            param[0].Value = slid;
            param[1] = new SqlParameter("@orderno", SqlDbType.VarChar, 100);
            param[1].Value = Orderno;
            param[2] = new SqlParameter("@paymentmode", SqlDbType.VarChar, 100);
            param[2].Value = paymentmode;
            param[3] = new SqlParameter("@fromdate", SqlDbType.VarChar, 100);
            param[3].Value = fromdate;
            param[4] = new SqlParameter("@todate", SqlDbType.VarChar, 100);
            param[4].Value = todate;
            param[5] = new SqlParameter("@paymentamount", SqlDbType.VarChar, 100);
            param[5].Value = payamt;

            sdr = objDUT.GetDataReaderSP(param, "SP_SellerdispatchList");
            while (sdr.Read())
            {
                //custname,custEmail,custMobile,Custpassword,custaddress,custstate,custlandmark ,custdate
                DispatchReport membersearch = new DispatchReport();
                membersearch.Loginid = sdr["custEmail"].ToString();
                membersearch.Fname = sdr["custName"].ToString();

                membersearch.PaymentMode = sdr["paymentmode"].ToString();
                membersearch.invoice = sdr["invoiceNO"].ToString();
                membersearch.Orderno = sdr["orderno"].ToString();
                membersearch.DispatchMode = sdr["productdispatch"].ToString();
                membersearch.orderstatus = sdr["Status"].ToString();
                membersearch.updatestatus = sdr["productdispatch"].ToString();
                membersearch.orderdate = string.Format("{0:dd/MM/yyyy}", sdr["orderDate"]);
                membersearch.paymentstatus = sdr["paymentStatus"].ToString();
                membersearch.orderstatusNumeric = sdr["dispatchstatus"].ToString();
                membersearch.amount = string.Format("{0:f}", sdr["totalamount"]);
                membersearch.mpoid = sdr["mpoid"].ToString();
                membersearch.mpsoid = sdr["mpsoid"].ToString();
                MemberSearchlist.Add(membersearch);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }

    [WebMethod]
    public List<OrderDetail> Getvalue(string mpsoid, string slid, string Querytype)
    {
        List<OrderDetail> Orderlist = new List<OrderDetail>();
        if (Querytype == "GetOrderDetail")
        {
            try
            {
                sdr = null;
                SqlParameter[] param = new SqlParameter[3];
                param[0] = new SqlParameter("@mpsoid", SqlDbType.VarChar, 100);
                param[0].Value = mpsoid;
                param[1] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
                param[1].Value = slid;
                param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
                param[2].Value = Querytype;
                // DataTable dt = objDUT.GetDataTableSP(param, "sp_getOrderDetails");
                sdr = objDUT.GetDataReaderSP(param, "sp_getOrderDetails");
                while (sdr.Read())
                {
                    OrderDetail Odetail = new OrderDetail();
                    Odetail.OrderNo = sdr["orderno"].ToString();
                    Odetail.OrderDate = string.Format("{0:d}", Convert.ToDateTime(sdr["orderdate"].ToString()));

                    Odetail.scustname = sdr["custname"].ToString();
                    Odetail.sname = sdr["sname"].ToString();
                    Odetail.saddress = sdr["saddress"].ToString();
                    Odetail.scity = sdr["scity"].ToString();
                    Odetail.sState = sdr["sstate"].ToString();
                    Odetail.spincode = sdr["spincode"].ToString();
                    Odetail.sMobile = sdr["sphone"].ToString();
                    Odetail.sEmail = sdr["semail"].ToString();

                    Odetail.bcustname = sdr["custname"].ToString();
                    Odetail.bname = sdr["bname"].ToString();
                    Odetail.baddress = sdr["baddress"].ToString();
                    Odetail.bcity = sdr["bcity"].ToString();
                    Odetail.bState = sdr["bstate"].ToString();
                    Odetail.bpincode = sdr["bpincode"].ToString();
                    Odetail.bMobile = sdr["bilphone"].ToString();
                    Odetail.bEmail = sdr["billemail"].ToString();

                    Odetail.TotalAmount = sdr["totalamount"].ToString();
                    Odetail.Shipping = sdr["shipcharge"].ToString();
                    Odetail.CoupanDiscount = sdr["discount"].ToString();
                    Odetail.GTotal = sdr["GrandTotal"].ToString();

                    Odetail.ModeOfPayment = sdr["paymentmode"].ToString();
                    Odetail.Refrence = sdr["refno"].ToString();
                    Odetail.BankName = sdr["bankname"].ToString();
                    Odetail.PaymentDate = string.Format("{0:d}", Convert.ToDateTime(sdr["paymentdate"].ToString()));
                    Odetail.PaymentStatus = sdr["paystatus"].ToString();
                    if (Odetail.PaymentStatus == "Confirmed")
                    {
                        Odetail.PaymentStatusClass = "green";
                    }
                    else
                    {
                        Odetail.PaymentStatusClass = "red";
                    }

                    Odetail.OrderStatus = sdr["status"].ToString();
                    Odetail.OStatus = sdr["orderstatus"].ToString();
                    int orderstatus = Convert.ToInt32(sdr["orderstatus"].ToString());
                    if (orderstatus == 0)   //Order not confirmed
                    {
                        Odetail.OrderStatusClass = "red";
                    }
                    else if (orderstatus == 1)  //Order confirmed, but not dispatched
                    {
                        Odetail.OrderStatusClass = "Blue";
                    }
                    else if (orderstatus == 2)  //Rejected
                    {
                        Odetail.OrderStatusClass = "gray";
                    }
                    else             //Order confirmed and dispatched
                    {
                        Odetail.OrderStatusClass = "green";
                    }
                    Orderlist.Add(Odetail);
                }
                sdr.Dispose();
            }
            catch (Exception exce)
            {
            }
        }
        if (Querytype == "GetAmountForTable")
        {
            try
            {
                SqlParameter[] param = new SqlParameter[3];
                param[0] = new SqlParameter("@mpsoid", SqlDbType.VarChar, 100);
                param[0].Value = mpsoid;
                param[1] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
                param[1].Value = slid;
                param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
                param[2].Value = Querytype;
                sdr = objDUT.GetDataReaderSP(param, "sp_getOrderDetails");
                while (sdr.Read())
                {
                    OrderDetail Odetail = new OrderDetail();
                    Odetail.pname = sdr["pname"].ToString();
                    Odetail.mrp = sdr["mrp"].ToString();
                    Odetail.DP = sdr["dp"].ToString();
                    Odetail.Quantity = sdr["quantity"].ToString();
                    Odetail.size = sdr["size"].ToString();
                    Odetail.TotalRepamount = string.Format("{0:f}", Convert.ToDouble(sdr["totalamount"].ToString()));
                    Orderlist.Add(Odetail);
                }
                sdr.Dispose();
            }
            catch (Exception exce)
            {
            }
        }

        return Orderlist;
    }

    [WebMethod]
    public List<Sellerprofile> ViewProfile_Seller(string slid)
    {
        List<Sellerprofile> sprofilelist = new List<Sellerprofile>();

        string str = "select * from seller_master where slid=" + slid + "";
        sdr = objDUT.GetDataReader(str);
        while (sdr.Read())
        {
            Sellerprofile sprofile = new Sellerprofile();
            sprofile.slid = sdr["slid"].ToString();
            sprofile.compName = sdr["sCompanyName"].ToString();
            sprofile.BusCountry = sdr["sCID"].ToString();
            sprofile.State = sdr["sSID"].ToString();
            sprofile.city = sdr["sCity"].ToString();
            sprofile.ZipCode = sdr["sZip"].ToString();
            sprofile.RegCert = sdr["sComCertificate"].ToString();
            sprofile.RegCertNo = sdr["sComCertificateNo"].ToString();
            //  sprofile.Category = sdr["scategory"].ToString();
            sprofile.trade = sdr["sTrade"].ToString();
            sprofile.taxno = sdr["sTax"].ToString();
            sprofile.contactperson = sdr["sContactPerson"].ToString();
            sprofile.contactMobile = sdr["sphone"].ToString();
            sprofile.IdentDocument = sdr["sIdentityDoc"].ToString();
            sprofile.IdentDocNo = sdr["sIdentityDocNo"].ToString();
            sprofile.Address = sdr["saddress"].ToString();
            sprofile.Email = sdr["sEmail"].ToString();

            sprofilelist.Add(sprofile);
        }
        return sprofilelist;
    }

    /// <summary>
    /// Purpose : Check Old Password Valid or Not
    /// page : ProfileEditView.aspx.aspx
    /// </summary>
    [WebMethod]
    public string UpdatePasswordSeller(string slid, string oldpassword, string newpassword)
    {
        string status = "false";
        try
        {
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
            param[0].Value = slid;
            param[1] = new SqlParameter("@Newpassword", SqlDbType.VarChar, 100);
            param[1].Value = newpassword;
            param[2] = new SqlParameter("@oldpassword", SqlDbType.VarChar, 100);
            param[2].Value = oldpassword;
            param[3] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            param[3].Direction = ParameterDirection.Output;

            int result = objDUT.ExecuteSqlSP(param, "sp_updatepassword_seller");

            if (result > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    /// <summary>
    /// Purpose : Check Old Password Valid or Not
    /// page : ProfileEditView.aspx.aspx
    /// </summary>
    [WebMethod]
    public string CheckOldPassword(string slid, string oldpassword)
    {
        string status = "false";
        try
        {
            string query = "Select sPassword from seller_master  where slid='" + slid + "' and  sPassword='" + oldpassword + "'";
            string oldpass = Convert.ToString(objDUT.GetScalar(query));
            if (oldpass.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    [WebMethod]
    public string UpdateProfile_Seller(string slid, string mobile_no, string email_id, string Statename, string stateid, string Cityname, string Cityid, string pincode, string address, string Countryname, string Countryid)
    {
        string status = "false";
        string str = "update seller_master set sphone='" + mobile_no + "',scid='" + Countryid + "',scountry='" + Countryname + "',ssid='" + stateid + "',sstate='" + Statename + "',sctid='" + Cityid + "',scity='" + Cityname + "',saddress='" + address + "',szip='" + pincode + "' where slid=" + slid + "";
        int t = objDUT.ExecuteSql(str);
        if (t > 0)
        {
            status = "1";
        }
        else
        {
            status = "0";
        }
        return status;
    }

    [WebMethod]
    public List<DispatchReport> ReceivedOrderDetail(string slid, string Orderno, string paymentmode, string payamt, string fromdate, string todate)
    {
        List<DispatchReport> MemberSearchlist = new List<DispatchReport>();
        try
        {
            string[] fromdates, todates;
            if (paymentmode == "0")
            {
                paymentmode = "";
            }

            string datefrom = "", dateto = "";
            if (fromdate != "" && todate != "")
            {
                fromdates = fromdate.Split('/');
                todates = todate.Split('/');
                datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
                dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            }
            sdr = null;
            SqlParameter[] param = new SqlParameter[6];
            param[0] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
            param[0].Value = slid;
            param[1] = new SqlParameter("@orderno", SqlDbType.VarChar, 100);
            param[1].Value = Orderno;
            param[2] = new SqlParameter("@paymentmode", SqlDbType.VarChar, 100);
            param[2].Value = paymentmode;
            param[3] = new SqlParameter("@fromdate", SqlDbType.VarChar, 100);
            param[3].Value = fromdate;
            param[4] = new SqlParameter("@todate", SqlDbType.VarChar, 100);
            param[4].Value = todate;
            param[5] = new SqlParameter("@paymentamount", SqlDbType.VarChar, 100);
            param[5].Value = payamt;

            sdr = objDUT.GetDataReaderSP(param, "SP_SellerOrderList_seller");
            while (sdr.Read())
            {
                //custname,custEmail,custMobile,Custpassword,custaddress,custstate,custlandmark ,custdate
                DispatchReport membersearch = new DispatchReport();
                membersearch.Loginid = sdr["custEmail"].ToString();

                membersearch.Dispatchdate = string.Format("{0:dd/MM/yyyy}", sdr["dispatchdate"]);
                membersearch.PaymentMode = sdr["paymentmode"].ToString();
                membersearch.nameOfService = sdr["nameofservice"].ToString();
                membersearch.TrakingNo = sdr["trackingno"].ToString();
                membersearch.invoice = sdr["invno"].ToString();
                membersearch.Orderno = sdr["orderno"].ToString();
                membersearch.DispatchMode = sdr["dispatchmode"].ToString();
                membersearch.invoice = sdr["invno"].ToString();
                membersearch.updatestatus = sdr["productdispatch"].ToString();
                membersearch.address = sdr["saddress"].ToString();
                membersearch.oState = sdr["sstate"].ToString();
                membersearch.oCity = sdr["scity"].ToString();
                //  membersearch.amount = string.Format("{0:f}", sdr["totalamount"]);
                membersearch.mpoid = sdr["mpoid"].ToString();
                membersearch.smobileNo = sdr["sphone"].ToString();
                membersearch.receivedby = sdr["receivedby"].ToString();
                membersearch.receiveddate = string.Format("{0:dd/MM/yyyy}", sdr["receiveddate"]);
                MemberSearchlist.Add(membersearch);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }

    // Purpose: Set Confirm Order Status
    //page:orderdetail.aspx
    [WebMethod]
    public string SetConfirmOrder(string mpsoid, string slid, string orderstatus, string comment)
    {
        string status = string.Empty;
        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@MPSOID", SqlDbType.VarChar, 100);
        param[0].Value = mpsoid;
        param[1] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
        param[1].Value = slid;
        param[2] = new SqlParameter("@status", SqlDbType.VarChar, 100);
        param[2].Value = orderstatus;
        param[3] = new SqlParameter("@ADID", SqlDbType.VarChar, 100);
        param[3].Value = 0;
        param[4] = new SqlParameter("@IPAdd", SqlDbType.VarChar, 100);
        param[4].Value = "";
        param[5] = new SqlParameter("@appComment", SqlDbType.VarChar, 100);
        param[5].Value = comment;
        param[6] = new SqlParameter("@intResult", SqlDbType.Int);
        param[6].Direction = ParameterDirection.Output;

        string res = objDUT.ExecuteSqlSP(param, "sp_UpdateOrder_Seller").ToString();
        if (res == "1")
        {
            status = "1";
        }
        else
        {
            status = "0";
        }
        return status;
    }

    // Purpose: Set Confirm Dispatch Status
    //page:orderdetail.aspx
    [WebMethod]
    public string SetDispatchOrder(string mpsoid, string slid, string modeOfDispatch, string trackingno, string Couriername)
    {
        string status = string.Empty;
        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
        param[0].Value = slid;
        param[1] = new SqlParameter("@MPSOID", SqlDbType.VarChar, 100);
        param[1].Value = mpsoid;
        param[2] = new SqlParameter("@status", SqlDbType.Int);
        param[2].Value = 3;
        param[3] = new SqlParameter("@dispatchmode", SqlDbType.VarChar, 50);
        param[3].Value = modeOfDispatch;
        param[4] = new SqlParameter("@nameofservice", SqlDbType.VarChar, 50);
        param[4].Value = Couriername;
        param[5] = new SqlParameter("@trackingno", SqlDbType.VarChar, 100);
        param[5].Value = trackingno;
        param[6] = new SqlParameter("@intResult", SqlDbType.Int);
        param[6].Direction = ParameterDirection.Output;

        string res = objDUT.ExecuteSqlSP(param, "sp_dispatch_Product_seller").ToString();
        if (res == "1")
        {
            DataTable dtt = objDUT.GetDataTable("Select m.custname as name,m.custMobile, P.OrderNo from customer_master M, Product_Order P WITH(NOLOCK) where  M.custid=P.custid and P.mpoid=" + mpsoid + "");
            HttpWebRequest myReqqr = (HttpWebRequest)WebRequest.Create("http://sms.todayscart.com/api/sendmsg.php?user=bluepayventures&pass=bluepay@123&sender=TDCART&phone=" + dtt.Rows[0]["custMobile"].ToString() + "&text= Your order for order No. " + dtt.Rows[0]["OrderNo"].ToString() + " has been Dispatched. Thank you!.&priority=ndnd&stype=normal");
            WebResponse MyResponse = myReqqr.GetResponse();
            status = "1";
        }
        else
        {
            status = "0";
        }
        return status;
    }

    /// <summary>
    /// Purpose : Get Courier Name
    /// page : DispatchForm.aspx
    /// </summary>
    [WebMethod]
    public List<Dispatch> GetCourierName()
    {
        List<Dispatch> dlist = new List<Dispatch>();
        try
        {
            string str = "select id,name from courier_master where active=1";
            sdr = objDUT.GetDataReader(str);
            while (sdr.Read())
            {
                Dispatch dis = new Dispatch();
                dis.courieid = sdr["id"].ToString();
                dis.courieName = sdr["name"].ToString();
                dlist.Add(dis);
            }
        }
        catch (Exception ex)
        { }
        return dlist;
    }

    /// <summary>
    /// Purpose : Get Category ID and Name
    /// page : saveproduct.aspx
    /// </summary>
    [WebMethod]
    public List<Product_Master> getCategory(string slid)
    {
        List<Product_Master> Clist = new List<Product_Master>();
        try
        {
            string str = "select c.categoryid,c.categoryname from category c  where  c.active <>0  ";//
            sdr = objDUT.GetDataReader(str);
            while (sdr.Read())
            {
                Product_Master category = new Product_Master();
                category.categoryid = Convert.ToInt32(sdr["categoryid"].ToString());
                category.CategoryName = sdr["categoryname"].ToString();
                Clist.Add(category);
            }
        }
        catch (Exception ex)
        { }
        return Clist;
    }

    [WebMethod(EnableSession = true)]
    public int uploadimage(image_master proParam)
    {
        string imgname, imgurl;

        HttpSessionState Session = HttpContext.Current.Session;
        SqlParameter[] param = new SqlParameter[21];
        param[0] = new SqlParameter("@imgid", SqlDbType.VarChar, 100);
        param[0].Value = proParam.imgid;
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;

        param[3] = new SqlParameter("@imgname", SqlDbType.VarChar, 100);
        if (Session["filename1"] != null)
        {
            param[3].Value = Session["filename1"].ToString();
            Session.Remove("filename1");
        }
        else
        {
            param[3].Value = "";
        }

        param[4] = new SqlParameter("@isactive", SqlDbType.Bit);
        param[4].Value = 1;
        param[5] = new SqlParameter("@images", SqlDbType.VarChar, 100);
        if (Session["imgurl1"] != null)
        {
            param[5].Value = Session["imgurl1"].ToString();
            Session.Remove("imgurl1");
        }
        else
        {
            param[5].Value = "";
        }
        param[6] = new SqlParameter("@isdeleted", SqlDbType.VarChar, 100);
        param[6].Value = 0;
        param[7] = new SqlParameter("@pid", SqlDbType.VarChar);
        if (Session["pcode1"] != null)
        {
            param[7].Value = Session["pcode1"].ToString();
            Session.Remove("pcode1");
        }
        else
        {
            param[7].Value = "";
        }
        //img2

        param[8] = new SqlParameter("@imgname2", SqlDbType.VarChar, 100);
        if (Session["filename2"] != null)
        {
            param[8].Value = Session["filename2"].ToString();
            Session.Remove("filename2");
        }
        else
        {
            param[8].Value = "";
        }

        param[9] = new SqlParameter("@images2", SqlDbType.VarChar, 100);
        if (Session["imgurl2"] != null)
        {
            param[9].Value = Session["imgurl2"].ToString();
            Session.Remove("imgurl2");
        }
        else
        {
            param[9].Value = "";
        }

        //img3
        param[10] = new SqlParameter("@imgname3", SqlDbType.VarChar, 100);
        if (Session["filename3"] != null)
        {
            param[10].Value = Session["filename3"].ToString();
            Session.Remove("filename3");
        }
        else
        {
            param[10].Value = "";
        }

        param[11] = new SqlParameter("@images3", SqlDbType.VarChar, 100);
        if (Session["imgurl3"] != null)
        {
            param[11].Value = Session["imgurl3"].ToString();
            Session.Remove("imgurl3");
        }
        else
        {
            param[11].Value = "";
        }

        //img4
        param[12] = new SqlParameter("@imgname4", SqlDbType.VarChar, 100);
        if (Session["filename4"] != null)
        {
            param[12].Value = Session["filename4"].ToString();
            Session.Remove("filename4");
        }
        else
        {
            param[12].Value = "";
        }

        param[13] = new SqlParameter("@images4", SqlDbType.VarChar, 100);
        if (Session["imgurl4"] != null)
        {
            param[13].Value = Session["imgurl4"].ToString();
            Session.Remove("imgurl4");
        }
        else
        {
            param[13].Value = "";
        }
        //img5
        param[14] = new SqlParameter("@imgname5", SqlDbType.VarChar, 100);
        if (Session["filename5"] != null)
        {
            param[14].Value = Session["filename5"].ToString();
            Session.Remove("filename5");
        }
        else
        {
            param[14].Value = "";
        }
        param[15] = new SqlParameter("@images5", SqlDbType.VarChar, 100);
        if (Session["imgurl5"] != null)
        {
            param[15].Value = Session["imgurl5"].ToString();
            Session.Remove("imgurl5");
        }
        else
        {
            param[15].Value = "";
        }

        param[16] = new SqlParameter("@imgidsA", SqlDbType.VarChar, 100);
        param[16].Value = proParam.imgidsA;
        param[17] = new SqlParameter("@imgidsB", SqlDbType.VarChar, 100);
        param[17].Value = proParam.imgidsB;
        param[18] = new SqlParameter("@imgidsC", SqlDbType.VarChar, 100);
        param[18].Value = proParam.imgidsC;
        param[19] = new SqlParameter("@imgidsD", SqlDbType.VarChar, 100);
        param[19].Value = proParam.imgidsD;
        param[20] = new SqlParameter("@imgidsE", SqlDbType.VarChar, 100);
        param[20].Value = proParam.imgidsE;

        int res = objDUT.ExecuteSqlSP(param, "sp_ManageProductImage");
        return res;
    }

    [WebMethod]
    public List<Product_Master> GetProductimageList(int categoryId)
    {
        sdr = null;
        string Query = null;
        List<Product_Master> categorylist = new List<Product_Master>();
        if (categoryId <= 0)
        {
            Query = @"select  imgid,pid,imgname,imgurl from  Productimage_master order by imgid ";
        }
        else
        {
            Query = "select  imgid,pid,imgname,imgurl from  Productimage_master  where pid=" + categoryId + "order by imgid ";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        { //total_Quantity
            Product_Master ProductItem = new Product_Master();
            ProductItem.categoryid = Convert.ToInt32(sdr["imgid"]);
            ProductItem.pid = sdr["pid"].ToString();
            string[] imgname = sdr["imgname"].ToString().Split('.');

            ProductItem.PSName = imgname[0];
            ProductItem.pName = sdr["imgurl"].ToString();
            //---------------------

            categorylist.Add(ProductItem);
        }
        return categorylist;
    }

    [WebMethod]
    public List<Product_Master> getmaxpidforUpload(Category_param category)
    {
        sdr = null;
        string Query = null;
        List<Product_Master> categorylist = new List<Product_Master>();
        if (category.categoryid <= 0)
        {
            Query = "select max(pid) as pid from product_master ";
        }
        else
        {
            Query = "select max(pid) as pid from product_master ";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Product_Master categoryitem = new Product_Master();

            categoryitem.pid = sdr["pid"].ToString();
            categorylist.Add(categoryitem);
        }
        return categorylist;
    }

    [WebMethod]
    public int CheckCategoryCode(Category_param category)
    {
        int res = 1;
        try
        {
            res = Convert.ToInt32(objDUT.GetScalar("Select count(sCatCode) from subCategory where sCatCode='" + category.cid + "'  "));
        }
        catch (Exception excep)
        {
            res = 1;
        }
        return res;
    }

    [WebMethod]
    public List<Category> BrandGetCategory(Category_param category)
    {
        sdr = null;
        string Query = null;
        List<Category> categorylist = new List<Category>();
        if (category.categoryid <= 0)
        {
            Query = "select brandid,brandname from brand_master where active=1 order by brandname";
        }
        else
        {
            Query = "select  scid,scatname from Subcategory where active=1 and cid=" + category.categoryid + "  order by scatname";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Category categoryitem = new Category();
            categoryitem.brandid = Int32.Parse(sdr["brandid"].ToString());
            categoryitem.brandname = sdr["brandname"].ToString();
            categorylist.Add(categoryitem);
        }
        return categorylist;
    }

    [WebMethod]
    public List<Product_Master> subGetfeatureCategorylista(Category_param category)
    {
        sdr = null;
        string Query = null;
        List<Product_Master> categorylist = new List<Product_Master>();
        if (category.fcatid <= 0)
        {
            Query = @"select distinct fm.featurename,fm.fid from feature_master fm,product_features pf where fm.fid = pf.fid and fm.fcatid = " + category.fcatid + " and fm.fid not in (select fid from product_features where fcatid = " + category.fcatid + " and pid = " + category.savepid + ")";
        }
        else
        {
            Query = @"select distinct fm.featurename,fm.fid from feature_master fm,product_features pf where fm.fid = pf.fid and fm.fcatid = " + category.fcatid + " and fm.fid not in (select fid from product_features where fcatid = " + category.fcatid + " and pid = " + category.pid + ")";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Product_Master categoryitem = new Product_Master();
            categoryitem.fcatname = sdr["featurename"].ToString();
            categoryitem.fid = Convert.ToInt32(sdr["fid"].ToString());
            categoryitem.fcatid = Convert.ToInt32(sdr["fcatid"].ToString());
            categorylist.Add(categoryitem);
        }
        return categorylist;
    }

    [WebMethod]
    public List<Product_Master> subGetfeatureCategory(Category_param category)
    {
        sdr = null;
        string Query = null;
        List<Product_Master> categorylist = new List<Product_Master>();
        Category_param csavepids = new Category_param();
        csavepids.savepid = category.pid;
        if (category.categoryid <= 0)
        {
            Query = "select fcatname,fcatid from feature_category_master where categoryid = " + category.categoryid + " and isactive <>0";
        }
        else
        {
            Query = "select fcatname,fcatid from feature_category_master where categoryid = " + category.categoryid + " and isactive <>0";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Product_Master categoryitem = new Product_Master();
            categoryitem.fcatid = Int32.Parse(sdr["fcatid"].ToString());
            categoryitem.fcatname = sdr["fcatname"].ToString();
            categorylist.Add(categoryitem);
        }
        return categorylist;
    }

    [WebMethod]
    public List<Product_Master> subGetfeatureCategorylist(Category_param category)
    {
        sdr = null;
        string Query = null;
        List<Product_Master> categorylist = new List<Product_Master>();
        if (category.pid <= 0)
        {
            Query = @"select pf.id, pf.value,fm.featurename from product_features pf left outer join feature_master fm on pf.fid = fm.fid where pf.pid =  " + category.pid + "";
        }
        else
        {
            Query = @"select pf.id, pf.value,fm.featurename from product_features pf left outer join feature_master fm on pf.fid = fm.fid where pf.pid =  " + category.pid + "";
        }
        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            Product_Master categoryitem = new Product_Master();
            categoryitem.fcatname = sdr["featurename"].ToString();
            categoryitem.featuredvalue = sdr["value"].ToString();
            categorylist.Add(categoryitem);
        }
        return categorylist;
    }

    [WebMethod]
    public int ManageCatgory(Catalog_param proParam)
    {
        SqlParameter[] param = new SqlParameter[5];
        param[0] = new SqlParameter("@catlogid", SqlDbType.Int);
        param[0].Value = proParam.catalogid;
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;

        param[3] = new SqlParameter("@catlogname", SqlDbType.VarChar, 100);
        param[3].Value = proParam.catalogname;

        param[4] = new SqlParameter("@catlogstatus", SqlDbType.Bit);
        param[4].Value = proParam.catalogstatus;
        int res = objDUT.ExecuteSqlSP(param, "sp_ManageCatalog");
        return res;
    }

    [WebMethod]
    public int SaveManageFeatureCatgory(Product_Master proParam)
    {
        int res = -1;
        int ress;
        string[] str1, str2;
        str1 = proParam.featuredvalue.Split(',');
        str2 = proParam.stringfid.Split(',');

        for (int i = 0; i < str2.Length - 1; i++)
        {
            SqlParameter[] arrParam = new SqlParameter[6];
            arrParam[0] = new SqlParameter("@fcatid", SqlDbType.Int);
            arrParam[0].Value = Convert.ToInt32(proParam.fcatid);
            arrParam[1] = new SqlParameter("@value", SqlDbType.VarChar, 1000);
            arrParam[1].Value = str1[i];

            arrParam[2] = new SqlParameter("@fid", SqlDbType.Int, 4);
            arrParam[2].Value = str2[i];
            arrParam[3] = new SqlParameter("@pid", SqlDbType.Int, 4);
            arrParam[3].Value = proParam.pid;

            arrParam[4] = new SqlParameter("@querytype", SqlDbType.VarChar, 200);
            arrParam[4].Value = "insert";

            arrParam[5] = new SqlParameter("@intresult", SqlDbType.Int);
            arrParam[5].Direction = ParameterDirection.Output;

            ress = objDUT.ExecuteSqlSP(arrParam, "Sp_addProductfeature");

            res = ress;
        }
        return res;
    }

    [WebMethod]
    public List<DispatchReport> DispatchRep(string slid, string Orderno, string paymentmode, string payamt, string fromdate, string todate)
    {
        List<DispatchReport> MemberSearchlist = new List<DispatchReport>();
        try
        {
            string[] fromdates, todates;
            if (paymentmode == "Select Payment Mode")
            {
                paymentmode = "";
            }

            string datefrom = "", dateto = "";
            if (fromdate != "" && todate != "")
            {
                fromdates = fromdate.Split('/');
                todates = todate.Split('/');
                datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
                dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            }
            sdr = null;
            SqlParameter[] param = new SqlParameter[6];
            param[0] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
            param[0].Value = slid;
            param[1] = new SqlParameter("@orderno", SqlDbType.VarChar, 100);
            param[1].Value = Orderno;
            param[2] = new SqlParameter("@paymentmode", SqlDbType.VarChar, 100);
            param[2].Value = paymentmode;
            param[3] = new SqlParameter("@fromdate", SqlDbType.VarChar, 100);
            param[3].Value = fromdate;
            param[4] = new SqlParameter("@todate", SqlDbType.VarChar, 100);
            param[4].Value = todate;
            param[5] = new SqlParameter("@paymentamount", SqlDbType.VarChar, 100);
            param[5].Value = payamt;

            sdr = objDUT.GetDataReaderSP(param, "SP_DispatchedList");
            while (sdr.Read())
            {
                //custname,custEmail,custMobile,Custpassword,custaddress,custstate,custlandmark ,custdate
                DispatchReport membersearch = new DispatchReport();
                membersearch.Loginid = sdr["loginid"].ToString();
                membersearch.Fname = sdr["name"].ToString();
                membersearch.Dispatchdate = string.Format("{0:dd/MM/yyyy}", sdr["dispatchdate"]);
                membersearch.PaymentMode = sdr["paymentmode"].ToString();
                membersearch.nameOfService = sdr["nameofservice"].ToString();
                membersearch.TrakingNo = sdr["trackingno"].ToString();
                membersearch.invoice = sdr["invno"].ToString();
                membersearch.Orderno = sdr["orderno"].ToString();
                membersearch.DispatchMode = sdr["dispatchmode"].ToString();
                membersearch.invoice = sdr["invno"].ToString();
                membersearch.updatestatus = sdr["productdispatch"].ToString();
                membersearch.address = sdr["saddress"].ToString();
                membersearch.oState = sdr["sstate"].ToString();
                membersearch.oCity = sdr["scity"].ToString();
                membersearch.amount = string.Format("{0:f}", sdr["totalamount"]);
                membersearch.mpoid = sdr["mpoid"].ToString();
                membersearch.pstatus = Convert.ToInt32(sdr["status"]);
                MemberSearchlist.Add(membersearch);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }

    [WebMethod]
    public List<Product_Master> getFeatureList(string catid)
    {
        string str;
        List<Product_Master> Clist = new List<Product_Master>();
        try
        {
            str = "select fcatname,fcatid from feature_category_master where categoryid =" + catid + " ";

            sdr = objDUT.GetDataReader(str);
            while (sdr.Read())
            {
                Product_Master category = new Product_Master();
                category.categoryid = Convert.ToInt32(sdr["fcatid"].ToString());
                category.CategoryName = sdr["fcatname"].ToString();
                Clist.Add(category);
            }
        }
        catch (Exception ex)
        { }
        return Clist;
    }

    [WebMethod]
    public List<Product_Master> GetProdFeatureList(string catid, string pid)
    {
        string str;
        string procedure = "sp_getFeature";
        List<Product_Master> Clist = new List<Product_Master>();
        try
        {
            //  str = "select featurename,fid from feature_master where isactive <> 0 and fcatid=" + catid + " ";
            SqlParameter[] arrParam = new SqlParameter[2];

            arrParam[0] = new SqlParameter("@pid", SqlDbType.Int);
            arrParam[0].Value = pid;

            arrParam[1] = new SqlParameter("@fcatids", SqlDbType.Int);
            arrParam[1].Value = catid;

            sdr = objDUT.GetDataReaderSP(arrParam, procedure);
            while (sdr.Read())
            {
                Product_Master category = new Product_Master();
                category.categoryid = Convert.ToInt32(sdr["fid"].ToString());
                category.CategoryName = sdr["featurename"].ToString();
                category.featuredvalue = sdr["value"].ToString();
                Clist.Add(category);
            }
        }
        catch (Exception ex)
        { }
        return Clist;
    }

    [WebMethod]
    public int SaveProduct_feature(Product_Master proParam)
    {
        SqlParameter[] arrParam = new SqlParameter[6];

        arrParam[0] = new SqlParameter("@querytype", SqlDbType.VarChar, 200);
        arrParam[0].Value = proParam.Querytype;

        arrParam[1] = new SqlParameter("@pid", SqlDbType.Int);
        arrParam[1].Value = proParam.pid;

        arrParam[2] = new SqlParameter("@catid", SqlDbType.Int);
        arrParam[2].Value = proParam.categoryid;

        arrParam[3] = new SqlParameter("@intresult", SqlDbType.Int);
        arrParam[3].Direction = ParameterDirection.Output;

        arrParam[4] = new SqlParameter("@fcatid", SqlDbType.Int);
        arrParam[4].Value = Convert.ToDouble(proParam.fcatid);

        arrParam[5] = new SqlParameter("@FeatureXML", SqlDbType.VarChar, 8000);
        arrParam[5].Value = proParam.xmlValue;

        int res = objDUT.ExecuteSqlSP(arrParam, "sp_AddFeatureVALUE");
        return res;
    }

    [WebMethod]
    public List<DispatchReport> getReceivedOrderDetail(string mpoids, string slid)
    {
        List<DispatchReport> MemberSearchlist = new List<DispatchReport>();
        try
        {
            sdr = null;
            SqlParameter[] param = new SqlParameter[2];
            param[0] = new SqlParameter("@mpoid", SqlDbType.VarChar, 100);
            param[0].Value = mpoids;
            param[1] = new SqlParameter("@slid", SqlDbType.VarChar, 100);
            param[1].Value = slid;

            sdr = objDUT.GetDataReaderSP(param, "SP_GETupdateInformation_seller");
            while (sdr.Read())
            {
                //custname,custEmail,custMobile,Custpassword,custaddress,custstate,custlandmark ,custdate
                DispatchReport membersearch = new DispatchReport();
                membersearch.Loginid = sdr["loginid"].ToString();
                membersearch.fullName = sdr["sname"].ToString();
                membersearch.Dispatchdate = string.Format("{0:dd/MM/yyyy}", sdr["dispatchdate"]);
                membersearch.PaymentMode = sdr["paymentmode"].ToString();
                membersearch.nameOfService = sdr["nameofservice"].ToString();
                membersearch.TrakingNo = sdr["trackingno"].ToString();
                membersearch.invoice = sdr["invno"].ToString();
                membersearch.Orderno = sdr["orderno"].ToString();
                membersearch.DispatchMode = sdr["dispatchmode"].ToString();
                membersearch.invoice = sdr["invno"].ToString();
                membersearch.updatestatus = sdr["productdispatch"].ToString();
                membersearch.address = sdr["saddress"].ToString();
                membersearch.oState = sdr["sstate"].ToString();
                membersearch.oCity = sdr["scity"].ToString();
                membersearch.amount = sdr["productdispatch"].ToString();

                membersearch.mpoid = sdr["mpoid"].ToString();
                membersearch.smobileNo = sdr["sphone"].ToString();
                membersearch.receivedby = sdr["receivedby"].ToString();
                membersearch.receiveddate = string.Format("{0:dd/MM/yyyy}", sdr["receiveddate"]);
                MemberSearchlist.Add(membersearch);
            }
            sdr.Dispose();
        }
        catch (Exception exce)
        {
        }
        return MemberSearchlist;
    }

    [WebMethod]
    public string SetvaluetoReceivedBY(string receivedby, string receiveddate, string id, string slid)
    {
        List<DispatchReport> MemberSearchlist = new List<DispatchReport>();

        SqlParameter[] sqlp = new SqlParameter[5];

        sqlp[0] = new SqlParameter("@mpoid", SqlDbType.BigInt, 8);
        sqlp[0].Value = Convert.ToInt64(id);

        sqlp[1] = new SqlParameter("@receivedby", SqlDbType.VarChar, 100);
        sqlp[1].Value = receivedby;
        sqlp[2] = new SqlParameter("@receiveddate", SqlDbType.DateTime);
        sqlp[2].Value = DateTime.UtcNow.AddHours(5.30);

        sqlp[3] = new SqlParameter("@intResult", SqlDbType.Int);
        sqlp[3].Direction = ParameterDirection.Output;

        sqlp[4] = new SqlParameter("@slid", SqlDbType.Int);
        sqlp[4].Value = slid;
        int res = objDUT.ExecuteSqlSP(sqlp, "SP_updateReceivedby_seller");
        return res.ToString();
    }

    [WebMethod]
    public List<Product_Master> Get_price(string pid)
    {
        string str;
        List<Product_Master> Clist = new List<Product_Master>();
        try
        {
            str = "select pm.mrp,bm.brandname from product_master pm left outer join brand_master bm on pm.brandid=bm.brandid where pm.pid =" + pid + " ";

            sdr = objDUT.GetDataReader(str);
            while (sdr.Read())
            {
                Product_Master category = new Product_Master();
                category.mrp = Convert.ToDouble(sdr["mrp"].ToString());
                category.barcode = sdr["brandname"].ToString();
                Clist.Add(category);
            }
        }
        catch (Exception ex)
        { }
        return Clist;
    }

    [WebMethod]
    public List<Product_Master> Get_offer_price(string catid, string mrp)
    {
        string str;
        List<Product_Master> Clist = new List<Product_Master>();
        try
        {
            str = "select * from category where categoryid='" + catid + "' ";

            sdr = objDUT.GetDataReader(str);
            while (sdr.Read())
            {
                Product_Master category = new Product_Master();
                category.cart_margin = Convert.ToDouble(sdr["cart_margin"].ToString());
                category.handling = Convert.ToDouble(sdr["hcharge"].ToString());
                category.shipping = Convert.ToDouble(sdr["shipcharge"].ToString());
                category.me = Convert.ToDouble(sdr["me"].ToString());
                category.subscription = Convert.ToDouble(sdr["SubDiscount"].ToString());
                category.Discount = Convert.ToDouble(sdr["Discount"].ToString());
                double total = Convert.ToDouble(category.cart_margin) + Convert.ToDouble(category.handling) + Convert.ToDouble(category.shipping) + Convert.ToDouble(category.me) + Convert.ToDouble(category.subscription);
                double percent = (Convert.ToDouble(mrp) * total) / 100;
                category.totalAmount = Convert.ToDouble(mrp) + percent;
                Clist.Add(category);
            }
        }
        catch (Exception ex)
        { }
        return Clist;
    }

    [WebMethod]
    public CountEpin InventoryProduct(int BRID)
    {
        CountEpin coutepin = new CountEpin();
        coutepin.Free = Convert.ToString(objDUT.GetScalar("select isnull(sum(debit),0) from Store_inventory_master where TransStatus=0 and TransType='Bill-B2C' and BRID=" + BRID + ""));
        coutepin.Sold = Convert.ToString(objDUT.GetScalar("Select isnull(sum(debit),0) from Store_inventory_master where TransStatus=1 and TransType='Bill-B2C' and BRID=" + BRID + ""));
        coutepin.TotalGenerated = Convert.ToString(objDUT.GetScalar("Select isnull(sum(credit),0) from Store_inventory_master where TransStatus=1 and TransType='TO-Rec' and BRID=" + BRID + ""));
        return coutepin;
    }

    [WebMethod]
    public List<Kit> GetStorePoint(string BRID)
    {
        string query = string.Empty;
        List<Kit> kitList = new List<Kit>();
        try
        {
            query = "Select BRID, BrName=BrName+' ('+BrCode+')'  from Branch_master where BrActive=1  ";
            if (BRID != "0")
            {
                query += " and BRID='" + BRID + "'  ";
            }

            query += " order by brname";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Kit kit = new Kit();
                kit.kID = Convert.ToInt32(sdr["BRID"]);
                kit.kitCode = sdr["BrName"].ToString();

                kitList.Add(kit);
            }
        }
        catch (Exception ex)
        {
        }
        return kitList;
    }

    [WebMethod]
    public List<ListVoucher> ListPname(string Pname)
    {
        List<ListVoucher> EvoucherList = new List<ListVoucher>();
        //try
        //{
        string query = "Select pid,Pname from product_master where Pactive=1  ";
        if (Pname != "")
        {
            query += " and Pname like '%" + Pname + "%' or Pcode like '%" + Pname + "%' ";
        }

        query += " order by Pname asc";
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            ListVoucher listv = new ListVoucher();
            listv.epinNumber = sdr["Pname"].ToString();

            listv.kitCode = sdr["pid"].ToString();

            EvoucherList.Add(listv);
        }
        sdr.Dispose();
        //}
        //catch (Exception exce)
        //{
        //}
        return EvoucherList;
    }

    [WebMethod]
    public List<string> GetAutoCompleteData(string Pname)
    {
        sdr = null;
        List<string> result = new List<string>();
        sdr = objDUT.GetDataReader("select DISTINCT top 5 Pname from Product_master where Pname LIKE '%" + Pname + "%' or Pcode LIKE '%" + Pname + "%' or Barcode LIKE '%" + Pname + "%') and Pactive=1");
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                result.Add(sdr["Pname"].ToString());
            }
        }
        else
        {
            result.Add("Invalid Name");
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }

    [WebMethod(EnableSession = true)]
    public List<InventoryParametor> GetInventory(string Pname, string DateFrom, string DateTO, string StoreID)
    {
        int pid = 0;
        string[] fromdates, todates;
        if (StoreID == "")
        {
            StoreID = "0";
        }

        if (Pname != "")
        {
            pid = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_master where replace(Pname,'''','')='" + Pname.Replace("'", "") + "' and Pactive=1").ToString());
            if (pid > 0)
            {
                pid = Convert.ToInt32(objDUT.GetScalar("select pid from product_master where replace(Pname,'''','')='" + Pname.Replace("'", "") + "' and Pactive=1").ToString());
            }
        }

        string datefrom = "", dateto = "";
        if (DateFrom != "" && DateTO != "")
        {
            Session["TodateIvn"] = DateTO.ToString();
            Session["FromdateIvn"] = DateFrom.ToString();
            fromdates = DateFrom.Split('/');
            todates = DateTO.Split('/');
            datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
            dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
        }
        sdr = null;
        List<InventoryParametor> Clist = new List<InventoryParametor>();
        try
        {
            SqlParameter[] arrParam = new SqlParameter[6];

            arrParam[0] = new SqlParameter("@BRID", SqlDbType.Int);
            arrParam[0].Value = StoreID;
            arrParam[1] = new SqlParameter("@pid", SqlDbType.Int);
            arrParam[1].Value = pid;

            arrParam[2] = new SqlParameter("@categoryid", SqlDbType.Int);
            arrParam[2].Value = 0;

            arrParam[3] = new SqlParameter("@Fromdate", SqlDbType.DateTime);
            arrParam[3].Value = datefrom;

            arrParam[4] = new SqlParameter("@todate", SqlDbType.DateTime);
            arrParam[4].Value = dateto;

            arrParam[5] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
            arrParam[5].Direction = ParameterDirection.Output;

            sdr = objDUT.GetDataReaderSP(arrParam, "Getinventoryfunctiondatebeetween");
            while (sdr.Read())
            {
                InventoryParametor OBJINVEN = new InventoryParametor();
                OBJINVEN.Pname = sdr["pname"].ToString();
                OBJINVEN.SKUNO = sdr["pcode"].ToString();
                // OBJINVEN.StoreName = sdr["fid"].ToString();
                OBJINVEN.pid = Convert.ToInt32(sdr["pid"].ToString());
                OBJINVEN.OUTQTY = Convert.ToInt32(sdr["out"].ToString());
                OBJINVEN.OpenQTY = Convert.ToInt32(sdr["Open"].ToString());
                OBJINVEN.StockQTY = Convert.ToInt32(sdr["Stock"].ToString());
                OBJINVEN.InQTY = Convert.ToInt32(sdr["In"].ToString());
                OBJINVEN.OnOrder = Convert.ToInt32(sdr["onOrder"].ToString());
                Clist.Add(OBJINVEN);
            }
        }
        catch
        { }

        return Clist;
    }

    [WebMethod(EnableSession = true)]
    public List<InventoryParametor> GetInventoryStatement(string Pname, string PID, string DateFrom, string DateTO, string StoreID)
    {
        int pidINT = 0;
        string[] fromdates, todates;
        if (StoreID == "")
        {
            StoreID = "0";
        }

        if (Pname != "" && PID == "")
        {
            pidINT = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_master where replace(Pname,'''','')='" + Pname.Replace("'", "") + "' and Pactive=1").ToString());
            if (pidINT > 0)
            {
                pidINT = Convert.ToInt32(objDUT.GetScalar("select pid from product_master where replace(Pname,'''','')='" + Pname.Replace("'", "") + "' and Pactive=1").ToString());
            }
        }
        else
        {
            pidINT = Convert.ToInt32(PID);
        }

        string datefrom = "", dateto = "";
        if (DateFrom != "" && DateTO != "")
        {
            fromdates = DateFrom.Split('/');
            todates = DateTO.Split('/');
            datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
            dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
        }
        sdr = null;
        List<InventoryParametor> Clist = new List<InventoryParametor>();
        try
        {
            SqlParameter[] arrParam = new SqlParameter[6];

            arrParam[0] = new SqlParameter("@BRID", SqlDbType.Int);
            arrParam[0].Value = StoreID;
            arrParam[1] = new SqlParameter("@pid", SqlDbType.Int);
            arrParam[1].Value = pidINT;

            arrParam[2] = new SqlParameter("@categoryid", SqlDbType.Int);
            arrParam[2].Value = 0;

            arrParam[3] = new SqlParameter("@Fromdate", SqlDbType.DateTime);
            arrParam[3].Value = datefrom;

            arrParam[4] = new SqlParameter("@todate", SqlDbType.DateTime);
            arrParam[4].Value = dateto;

            arrParam[5] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
            arrParam[5].Direction = ParameterDirection.Output;

            sdr = objDUT.GetDataReaderSP(arrParam, "GetinventoryStatement");
            while (sdr.Read())
            {
                InventoryParametor OBJINVEN = new InventoryParametor();
                OBJINVEN.Pname = sdr["pname"].ToString();
                OBJINVEN.SKUNO = sdr["pcode"].ToString();
                OBJINVEN.StoreName = sdr["BRName"].ToString();
                OBJINVEN.CAddress = sdr["FromAddress"].ToString();
                OBJINVEN.pid = Convert.ToInt32(sdr["pid"].ToString());
                OBJINVEN.OUTQTY = Convert.ToInt32(sdr["out"].ToString());
                OBJINVEN.remark = sdr["TransRemarks"].ToString();
                OBJINVEN.FromDate = string.Format("{0:dd/MM/yyyy}", sdr["Transdate"]);
                OBJINVEN.InQTY = Convert.ToInt32(sdr["In"].ToString());

                Clist.Add(OBJINVEN);
            }
        }
        catch
        { }

        return Clist;
    }

    [WebMethod]
    public string CheckSKUNO(string SKUNO)
    {
        string status = "false";
        try
        {
            string query = "Select  pcode from product_master where pcode='" + SKUNO + "' ";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    [WebMethod]
    public string CheckBRCODE(string BRCODE)
    {
        string status = "false";
        try
        {
            string query = "Select  BRCODE from Branch_master where BRCODE='" + BRCODE + "' ";
            string loginid = Convert.ToString(objDUT.GetScalar(query));
            if (loginid.Length > 0)
            {
                status = "true";
            }
            else
            {
                status = "false";
            }
        }
        catch (Exception excep)
        {
            status = "false";
        }

        return status;
    }

    //-------------------------
    //Save branch information
    [WebMethod]
    public int Savestorepointinformation(InventoryParametor storepointparam)
    {
        string query = null;

        string strsql = "Usp_Branchmaster";
        SqlParameter[] createbranch = new SqlParameter[25];

        createbranch[0] = new SqlParameter("@BrCode", SqlDbType.VarChar, 50);
        createbranch[0].Value = storepointparam.storepointcode;
        createbranch[1] = new SqlParameter("@BrName", SqlDbType.VarChar, 100);
        createbranch[1].Value = storepointparam.Name;
        createbranch[2] = new SqlParameter("@Contactperson", SqlDbType.VarChar, 100);
        createbranch[2].Value = storepointparam.ConctactP;
        createbranch[3] = new SqlParameter("@address", SqlDbType.VarChar, 500);
        createbranch[3].Value = storepointparam.CAddress;
        createbranch[4] = new SqlParameter("@countryid", SqlDbType.Int);
        createbranch[4].Value = Convert.ToInt32(storepointparam.CID);
        createbranch[5] = new SqlParameter("@stateid", SqlDbType.Int);
        createbranch[5].Value = Convert.ToInt32(storepointparam.SID);

        createbranch[6] = new SqlParameter("@cityid", SqlDbType.Int);
        createbranch[6].Value = Convert.ToInt32(storepointparam.CTID);

        createbranch[7] = new SqlParameter("@pincode", SqlDbType.VarChar, 50);
        createbranch[7].Value = storepointparam.pincode;

        createbranch[8] = new SqlParameter("@mobile", SqlDbType.VarChar, 50);
        createbranch[8].Value = storepointparam.mobile;

        createbranch[9] = new SqlParameter("@phone", SqlDbType.VarChar, 50);
        createbranch[9].Value = storepointparam.ophone;

        createbranch[10] = new SqlParameter("@fax", SqlDbType.VarChar, 50);
        createbranch[10].Value = storepointparam.faxno;

        createbranch[11] = new SqlParameter("@emailid", SqlDbType.VarChar, 50);
        createbranch[11].Value = storepointparam.emailid;

        createbranch[12] = new SqlParameter("@Franchisee", SqlDbType.Int);
        createbranch[12].Value = storepointparam.franchiseetype;

        createbranch[13] = new SqlParameter("@isActive", SqlDbType.Int);
        createbranch[13].Value = Convert.ToInt32(storepointparam.Active);

        createbranch[14] = new SqlParameter("@isdeleted", SqlDbType.Bit);
        createbranch[14].Value = 0;
        createbranch[15] = new SqlParameter("@reportname", SqlDbType.VarChar, 20);
        createbranch[15].Value = storepointparam.Querytype;

        createbranch[16] = new SqlParameter("@intResult", SqlDbType.Int);
        createbranch[16].Direction = ParameterDirection.Output;

        createbranch[17] = new SqlParameter("@brid", SqlDbType.Int);
        createbranch[17].Value = storepointparam.storeid;

        createbranch[18] = new SqlParameter("@distid", SqlDbType.Int);
        createbranch[18].Value = storepointparam.DISTID;

        createbranch[19] = new SqlParameter("@TIN", SqlDbType.VarChar, 50);
        createbranch[19].Value = storepointparam.TIN;

        createbranch[20] = new SqlParameter("@CreditValue", SqlDbType.Money);
        createbranch[20].Value = storepointparam.Credential;

        createbranch[21] = new SqlParameter("@Password", SqlDbType.VarChar, 100);
        createbranch[21].Value = storepointparam.Password;

        createbranch[22] = new SqlParameter("@ParentID", SqlDbType.Int);
        createbranch[22].Value = storepointparam.ParentID;

        createbranch[23] = new SqlParameter("@commission", SqlDbType.Money);
        createbranch[23].Value = storepointparam.commission;

        createbranch[24] = new SqlParameter("@BillingValues", SqlDbType.Money);
        createbranch[24].Value = storepointparam.BillingValues;

        int intResult = objDUT.ExecuteSqlSP(createbranch, strsql);
        return intResult;
    }

    //get store detail
    [WebMethod]
    public List<Storepoint> StoreDetail(Storepoint_param storeparam)
    {
        string query = null;
        List<Storepoint> storelist = new List<Storepoint>();
        if (storeparam.storeid <= 0)
        {
            query = @" select brm.BillingValues, secondParentid=isnull((select sp.parentid from branch_master sp where sp.BRID=brm.parentid),0), parentName=(case when brm.parentid=0 then 'By Company' else (select Brname from branch_master where brid= brm.parentid  )end), brm.commission, brm.ParentID,brm.Password, brm.TIN, brm.CreditValue, case when brm.bractive=0 then 0 else 1 end as bractive,franchisee,brcode,Franchiseee=case when brm.Franchisee=0 then 'NSP' when brm.Franchisee=1 then 'DSP'
                        when brm.Franchisee=2 then 'WareHouse' when brm.Franchisee=4 then 'MSP' else 'MSS' end,case   when brActive=1 then 'Active' else 'Deactive'  end as status,ct.CTID,s.sid,c.cid,dis.distid,c.countryname,s.statename,ct.cityname,dis.distname,brid, BrName ,emailid ,fax,brm.pincode ,BrAddress ,contactperson,LandLineNo,MobileNo,
                        c.cid ,s.SID ,brm.distid ,createdon,isDeleted from Branch_master  brm
                        left outer join  COUNTRY c on c.cid=brm.cid
                        left outer join  state s on s.SID=brm.SID
                        left outer join  district dis on dis.distid=brm.distid
                        left outer join  city ct on ct.CTID=brm.ctid  where brm.franchisee=4 and brm.onlinestore=0 order by brid";
        }
        else
        {
            query = @" select  brm.BillingValues, secondParentid=isnull((select sp.parentid from branch_master sp where sp.BRID=brm.parentid),0), parentName=(case when brm.parentid=0 then 'By Company' else (select Brname from branch_master where brid= brm.parentid  )end), brm.commission, brm.ParentID,brm.Password,  brm.TIN, brm.CreditValue, case when brm.bractive=0 then 0 else 1 end as bractive,franchisee,brcode, Franchiseee=case when brm.Franchisee=0 then 'NSP' when brm.Franchisee=1 then 'DSP'
                        when brm.Franchisee=2 then 'WareHouse' when brm.Franchisee=4 then 'MSP' else 'MSS' end,case   when brActive=1 then 'Active' else 'Deactive'  end as status,ct.CTID,s.sid,c.cid,dis.distid,c.countryname,s.statename,ct.cityname,dis.distname,brid, BrName ,emailid ,fax,brm.pincode ,BrAddress ,contactperson,LandLineNo,MobileNo,
                        c.cid ,s.SID ,brm.distid ,createdon,isDeleted from Branch_master  brm
                        left outer join  COUNTRY c on c.cid=brm.cid
                        left outer join  state s on s.SID=brm.SID
                        left outer join  district dis on dis.distid=brm.distid
                        left outer join  city ct on ct.CTID=brm.ctid  where brm.brid='" + storeparam.storeid + "' and  brm.franchisee=4 order by brid desc ";
        }
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            Storepoint storeinfo = new Storepoint();
            storeinfo.storeid = Int32.Parse(sdr["brid"].ToString());
            storeinfo.storepointcode = sdr["brcode"].ToString();
            storeinfo.ConctactP = sdr["Contactperson"].ToString();
            storeinfo.Name = sdr["BrName"].ToString();
            storeinfo.oaddress = sdr["BrAddress"].ToString();
            storeinfo.countryname = sdr["countryname"].ToString();
            storeinfo.statename = sdr["statename"].ToString();
            storeinfo.distname = sdr["distname"].ToString();
            storeinfo.cityname = sdr["cityname"].ToString();
            storeinfo.pincode = sdr["pincode"].ToString();
            storeinfo.mobile = sdr["MobileNo"].ToString();
            storeinfo.Password = sdr["Password"].ToString();
            storeinfo.emailid = sdr["Emailid"].ToString();
            storeinfo.status = sdr["status"].ToString();
            storeinfo.ophone = sdr["LandLineNo"].ToString();
            storeinfo.faxno = sdr["fax"].ToString();
            storeinfo.CID = Int32.Parse(sdr["CID"].ToString());
            storeinfo.SID = Int32.Parse(sdr["SID"].ToString());
            storeinfo.DISTID = Int32.Parse(sdr["distid"].ToString());
            storeinfo.CTID = Int32.Parse(sdr["ctid"].ToString());
            storeinfo.franchiseetypee = sdr["Franchiseee"].ToString();
            storeinfo.franchiseetype = Convert.ToInt32(sdr["franchisee"].ToString());
            storeinfo.bractive = int.Parse(sdr["bractive"].ToString());
            storeinfo.TIN = sdr["TIN"].ToString();
            storeinfo.Credential = Convert.ToDouble(sdr["CreditValue"]);
            storeinfo.commission = sdr["commission"].ToString();
            storeinfo.ParentID = Int32.Parse(sdr["ParentID"].ToString());
            storeinfo.SecondParentID = Int32.Parse(sdr["secondParentid"].ToString());
            storeinfo.unitname = sdr["parentName"].ToString();
            storeinfo.handlingcharge = string.Format("{0:f}", sdr["BillingValues"]);
            storelist.Add(storeinfo);
        }
        return storelist;
    }

    //get store detail
    [WebMethod]
    public List<Storepoint> StoreDetailCOM(Storepoint_param storeparam)
    {
        string query = null;
        List<Storepoint> storelist = new List<Storepoint>();
        if (storeparam.storeid <= 0)
        {
            query = @" select secondParentid=isnull((select sp.parentid from branch_master sp where sp.BRID=brm.parentid),0), parentName=(select Brname from branch_master where brid=brm.parentid), brm.commission, brm.ParentID,brm.Password, brm.TIN, brm.CreditValue, case when brm.bractive=0 then 0 else 1 end as bractive,franchisee,brcode,Franchiseee=case when brm.Franchisee=0 then 'NSP' when brm.Franchisee=1 then 'DSP'
                        when brm.Franchisee=2 then 'WareHouse' when brm.Franchisee=4 then 'MSP' else 'MSS' end,case   when brActive=1 then 'Active' else 'Deactive'  end as status,ct.CTID,s.sid,c.cid,dis.distid,c.countryname,statename=case when brm.OnlineStore=2 then '' else s.statename end ,ct.cityname,dis.distname,brid, BrName ,emailid ,fax,brm.pincode ,BrAddress ,contactperson,LandLineNo,MobileNo,
                        c.cid ,s.SID ,brm.distid ,createdon,isDeleted from Branch_master  brm
                        left outer join  COUNTRY c on c.cid=brm.cid
                        left outer join  state s on s.SID=brm.SID
                        left outer join  district dis on dis.distid=brm.distid
                        left outer join  city ct on ct.CTID=brm.ctid  where brm.franchisee=4  order by brid";
        }
        else
        {
            query = @" select secondParentid=isnull((select sp.parentid from branch_master sp where sp.BRID=brm.parentid),0), parentName=(select Brname from branch_master where brid=brm.parentid), brm.commission, brm.ParentID,brm.Password,  brm.TIN, brm.CreditValue, case when brm.bractive=0 then 0 else 1 end as bractive,franchisee,brcode, Franchiseee=case when brm.Franchisee=0 then 'NSP' when brm.Franchisee=1 then 'DSP'
                        when brm.Franchisee=2 then 'WareHouse'  when brm.Franchisee=4 then 'MSP' else 'MSS' end,case   when brActive=1 then 'Active' else 'Deactive'  end as status,ct.CTID,s.sid,c.cid,dis.distid,c.countryname,statename=case when brm.OnlineStore=2 then '' else s.statename end ,ct.cityname,dis.distname,brid, BrName ,emailid ,fax,brm.pincode ,BrAddress ,contactperson,LandLineNo,MobileNo,
                        c.cid ,s.SID ,brm.distid ,createdon,isDeleted from Branch_master  brm
                        left outer join  COUNTRY c on c.cid=brm.cid
                        left outer join  state s on s.SID=brm.SID
                        left outer join  district dis on dis.distid=brm.distid
                        left outer join  city ct on ct.CTID=brm.ctid  where brm.brid='" + storeparam.storeid + "'   and brm.franchisee=4 order by brid desc ";
        }
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            Storepoint storeinfo = new Storepoint();
            storeinfo.storeid = Int32.Parse(sdr["brid"].ToString());
            storeinfo.storepointcode = sdr["brcode"].ToString();
            storeinfo.ConctactP = sdr["Contactperson"].ToString();
            storeinfo.Name = sdr["BrName"].ToString();
            storeinfo.oaddress = sdr["BrAddress"].ToString();
            storeinfo.countryname = sdr["countryname"].ToString();
            storeinfo.statename = sdr["statename"].ToString();
            storeinfo.distname = sdr["distname"].ToString();
            storeinfo.cityname = sdr["cityname"].ToString();
            storeinfo.pincode = sdr["pincode"].ToString();
            storeinfo.mobile = sdr["MobileNo"].ToString();
            storeinfo.Password = sdr["Password"].ToString();
            storeinfo.emailid = sdr["Emailid"].ToString();
            storeinfo.status = sdr["status"].ToString();
            storeinfo.ophone = sdr["LandLineNo"].ToString();
            storeinfo.faxno = sdr["fax"].ToString();
            storeinfo.CID = Int32.Parse(sdr["CID"].ToString());
            storeinfo.SID = Int32.Parse(sdr["SID"].ToString());
            storeinfo.DISTID = Int32.Parse(sdr["distid"].ToString());
            storeinfo.CTID = Int32.Parse(sdr["ctid"].ToString());
            storeinfo.franchiseetypee = sdr["Franchiseee"].ToString();
            storeinfo.franchiseetype = Convert.ToInt32(sdr["franchisee"].ToString());
            storeinfo.bractive = int.Parse(sdr["bractive"].ToString());
            storeinfo.TIN = sdr["TIN"].ToString();
            storeinfo.Credential = Convert.ToDouble(sdr["CreditValue"]);
            storeinfo.commission = sdr["commission"].ToString();
            storeinfo.ParentID = Int32.Parse(sdr["ParentID"].ToString());
            storeinfo.unitname = sdr["parentName"].ToString();
            storeinfo.SecondParentID = Int32.Parse(sdr["secondParentid"].ToString());
            storelist.Add(storeinfo);
        }
        return storelist;
    }

    // Get DSP List according to MSS
    [WebMethod]
    public List<Storepoint> StoreDSP(int ParentID, int DSPID, int Franchisee)
    {
        string query = null;
        List<Storepoint> storelist = new List<Storepoint>();
        if (ParentID > 0)
        {
            query = @" select parentName=(select Brname from branch_master where brid=brm.parentid), brm.commission, brm.ParentID,brm.Password, brm.TIN, brm.CreditValue, case when brm.bractive=0 then 0 else 1 end as bractive,franchisee,brcode,Franchiseee=case when brm.Franchisee=0 then 'NSP' when brm.Franchisee=1 then 'DSP'
                        when brm.Franchisee=2 then 'WareHouse' else 'MSS' end,case   when brActive=1 then 'Active' else 'Deactive'  end as status,ct.CTID,s.sid,c.cid,dis.distid,c.countryname,statename=case when brm.OnlineStore=2 then '' else s.statename end ,ct.cityname,dis.distname,brid, BrName ,emailid ,fax,brm.pincode ,BrAddress ,contactperson,LandLineNo,MobileNo,
                        c.cid ,s.SID ,brm.distid ,createdon,isDeleted from Branch_master  brm
                        left outer join  COUNTRY c on c.cid=brm.cid
                        left outer join  state s on s.SID=brm.SID
                        left outer join  district dis on dis.distid=brm.distid
                        left outer join  city ct on ct.CTID=brm.ctid  where brm.ParentID='" + ParentID + "' and brm.Franchisee=" + Franchisee + "  order by brid";
        }
        else
        {
            query = @" select parentName=(select Brname from branch_master where brid=brm.parentid), brm.commission, brm.ParentID,brm.Password,  brm.TIN, brm.CreditValue, case when brm.bractive=0 then 0 else 1 end as bractive,franchisee,brcode, Franchiseee=case when brm.Franchisee=0 then 'NSP' when brm.Franchisee=1 then 'DSP'
                        when brm.Franchisee=2 then 'WareHouse' else 'MSS' end,case   when brActive=1 then 'Active' else 'Deactive'  end as status,ct.CTID,s.sid,c.cid,dis.distid,c.countryname,statename=case when brm.OnlineStore=2 then '' else s.statename end ,ct.cityname,dis.distname,brid, BrName ,emailid ,fax,brm.pincode ,BrAddress ,contactperson,LandLineNo,MobileNo,
                        c.cid ,s.SID ,brm.distid ,createdon,isDeleted from Branch_master  brm
                        left outer join  COUNTRY c on c.cid=brm.cid
                        left outer join  state s on s.SID=brm.SID
                        left outer join  district dis on dis.distid=brm.distid
                        left outer join  city ct on ct.CTID=brm.ctid  where brm.brid='" + DSPID + "'   and brm.ParentID='" + ParentID + "'  and brm.Franchisee=" + Franchisee + " order by brid desc ";
        }
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            Storepoint storeinfo = new Storepoint();
            storeinfo.storeid = Int32.Parse(sdr["brid"].ToString());
            storeinfo.storepointcode = sdr["brcode"].ToString();
            storeinfo.ConctactP = sdr["Contactperson"].ToString();
            storeinfo.Name = sdr["BrName"].ToString();
            storeinfo.oaddress = sdr["BrAddress"].ToString();
            storeinfo.countryname = sdr["countryname"].ToString();
            storeinfo.statename = sdr["statename"].ToString();
            storeinfo.distname = sdr["distname"].ToString();
            storeinfo.cityname = sdr["cityname"].ToString();
            storeinfo.pincode = sdr["pincode"].ToString();
            storeinfo.mobile = sdr["MobileNo"].ToString();
            storeinfo.Password = sdr["Password"].ToString();
            storeinfo.emailid = sdr["Emailid"].ToString();
            storeinfo.status = sdr["status"].ToString();
            storeinfo.ophone = sdr["LandLineNo"].ToString();
            storeinfo.faxno = sdr["fax"].ToString();
            storeinfo.CID = Int32.Parse(sdr["CID"].ToString());
            storeinfo.SID = Int32.Parse(sdr["SID"].ToString());
            storeinfo.DISTID = Int32.Parse(sdr["distid"].ToString());
            storeinfo.CTID = Int32.Parse(sdr["ctid"].ToString());
            storeinfo.franchiseetypee = sdr["Franchiseee"].ToString();
            storeinfo.franchiseetype = Convert.ToInt32(sdr["franchisee"].ToString());
            storeinfo.bractive = int.Parse(sdr["bractive"].ToString());
            storeinfo.TIN = sdr["TIN"].ToString();
            storeinfo.Credential = Convert.ToDouble(sdr["CreditValue"]);
            storeinfo.commission = sdr["commission"].ToString();
            storeinfo.ParentID = Int32.Parse(sdr["ParentID"].ToString());
            storeinfo.unitname = sdr["parentName"].ToString();
            storelist.Add(storeinfo);
        }
        return storelist;
    }

    [WebMethod]
    public List<country> getcountry(country_Param countryy)
    {
        sdr = null;
        string query = null;

        List<country> countrylis = new List<country>();
        if (countryy.countryid <= 0)
        {
            query = "select cid,countryname from country order by  countryname asc";
            //query = "select sid,statename from state order by  statename asc";
        }
        else
        {
            //query = "select sid,statename from state where cid='" + countryy.countryid + "' order by  statename asc";
            query = "select cid,countryname from country where cid='" + countryy.countryid + "' order by  countryname asc";
        }
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            country countryitem = new country();
            countryitem.countryid = Int32.Parse(sdr["cid"].ToString());
            countryitem.countryname = sdr["countryname"].ToString();
            countrylis.Add(countryitem);
        }
        return countrylis;
    }

    //get state
    [WebMethod]
    public List<state> getstate(state_param statee)
    {
        sdr = null;
        string query = null;

        List<state> countrylis = new List<state>();
        if (statee.cidd <= 0)
        {
            //query = "select cid,countryname from country order by  countryname asc";
            query = "select sid,statename from state order by  statename asc";
        }
        else
        {
            query = "select sid,statename from state where cid='" + statee.cidd + "' order by  statename asc";
            //query = "select cid,countryname from country where cid>='" + countryy.countryid + "' order by  countryname asc";
        }
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            state countryitem = new state();
            countryitem.stateid = Int32.Parse(sdr["sid"].ToString());
            countryitem.statename = sdr["statename"].ToString();
            countrylis.Add(countryitem);
        }
        return countrylis;
    }

    //.................................................
    [WebMethod]
    public List<district> getDistrict(district_param districtobj)
    {
        sdr = null;
        string query = null;
        List<district> distlist = new List<district>();
        if (districtobj.stateid <= 0)
        {
            query = "select  distid,distname from DISTRICT where sid=7 order by distname";
        }
        else
        {
            query = "select  distid,distname from DISTRICT  where sid='" + districtobj.stateid + "' order by distname";
        }
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            district distlobject = new district();
            distlobject.districtid = Int32.Parse(sdr["distid"].ToString());
            distlobject.distname = sdr["distname"].ToString();
            distlist.Add(distlobject);
        }
        return distlist;
    }

    //................................
    // get city
    [WebMethod]
    public List<city> getcity(city_param cityobj)
    {
        sdr = null;
        string query = null;
        List<city> citylist = new List<city>();
        if (cityobj.districtid <= 0)
        {
            query = "select top 50 ctid,cityname from city order by cityname";
        }
        else
        {
            query = "select top 50 ctid,cityname from city where distid='" + cityobj.districtid + "' order by cityname";
        }
        sdr = objDUT.GetDataReader(query);
        while (sdr.Read())
        {
            city cityobject = new city();
            cityobject.cityid = Int32.Parse(sdr["ctid"].ToString());
            cityobject.cityname = sdr["cityname"].ToString();
            citylist.Add(cityobject);
        }
        return citylist;
    }

    #region Tax Manage

    [WebMethod]
    public List<Product_Master> getTaxHead(string ComoID)
    {
        List<Product_Master> Clist = new List<Product_Master>();
        try
        {
            string str = "select Ptc.ptcid,Ptc.Class from Commodity_taxHead c , ProducttaxClass ptc where c.ComoID=" + ComoID + " and c.IsActive=1 and c.PtCId=ptc.ptcid order by Ptc.Class ";//
            sdr = objDUT.GetDataReader(str);
            while (sdr.Read())
            {
                Product_Master category = new Product_Master();
                category.categoryid = Convert.ToInt32(sdr["ptcid"].ToString());
                category.CategoryName = sdr["Class"].ToString();
                Clist.Add(category);
            }
        }
        catch (Exception ex)
        { }
        return Clist;
    }

    [WebMethod]
    public List<POTOOrderDetails> getTaxHeadPO(string ComoID, string SID)
    {
        List<POTOOrderDetails> Clist = new List<POTOOrderDetails>();
        try
        {
            string str = "";
            if (ComoID != "0")
            {
                str = "select  t.Rate, P.PTCID,class=p.class+'-'+ cast(t.rate as varchar)+' %' from taxrate t, ProductTaxClass p where t.PTCID=p.PTCID and t.Isactive=1 and t.stateID=" + SID + " and t.PTCID=" + ComoID + " group by t.rate, p.class,p.ptcid ";//
            }
            else
            {
                str = "select  t.Rate, P.PTCID,class=p.class+'-'+ cast(t.rate as varchar)+' %' from taxrate t, ProductTaxClass p where t.PTCID=p.PTCID and t.Isactive=1 and t.stateID=" + SID + "  group by t.rate, p.class,p.ptcid ";//
            }

            sdr = objDUT.GetDataReader(str);
            while (sdr.Read())
            {
                POTOOrderDetails category = new POTOOrderDetails();
                if (ComoID != "0")
                {
                    category.TaxRate = Convert.ToDouble(sdr["Rate"].ToString());
                    category.TaxHead = sdr["class"].ToString();
                }
                else
                {
                    category.TaxRate = Convert.ToDouble(sdr["PTCID"].ToString());
                    category.TaxHead = sdr["class"].ToString();
                }
                Clist.Add(category);
            }
        }
        catch (Exception ex)
        { }
        return Clist;
    }

    [WebMethod]
    public List<Manage_commoditylist> GetcommodityList1(int CID)
    {
        List<Manage_commoditylist> stateList = new List<Manage_commoditylist>();
        try
        {
            if (CID <= 0)
            {
                sdr = objDUT.GetDataReader(@"select status=case when Isactive=1 then 'Active' else 'Deactive' end , ccgst=cgst, ssgst=SGST, * from Commodity_master order by comoid ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select * from Commodity_master  where IsActive=1 and Comoid='" + CID + "' order by comoid");
            }

            while (sdr.Read())
            {
                Manage_commoditylist commodity = new Manage_commoditylist();

                commodity.comid = sdr["CoMoid"].ToString();
                commodity.comname = sdr["Commodityname"].ToString();
                commodity.slabrate = sdr["slabrate"].ToString();
                commodity.CGST = sdr["CGST"].ToString();
                commodity.SGST = sdr["SGST"].ToString();
                commodity.description = sdr["CDescription"].ToString();
                int status = Convert.ToInt32(sdr["IsActive"].ToString());
                commodity.comactive = status == 1 ? "Active" : "Deactive";
                commodity.Activeclass = status == 1 ? "success" : "warning";
                commodity.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                commodity.statusText = status == 1 ? "Deactivate" : "Activate";

                stateList.Add(commodity);
            }
        }
        catch (Exception ex)
        {
        }
        return stateList;
    }

    [WebMethod]
    public List<Manage_commoditylist> GetcommodityList(int CID)
    {
        List<Manage_commoditylist> stateList = new List<Manage_commoditylist>();
        try
        {
            if (CID <= 0)
            {
                sdr = objDUT.GetDataReader(@"select CASE WHEN Len(CDescription) > 100 THEN LEFT(CDescription, 50) + N'…' ELSE CDescription END AS CDescription ,* from Commodity_master order by CommodityName ");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select CASE WHEN Len(CDescription) > 100 THEN LEFT(CDescription, 50) + N'…' ELSE CDescription END AS CDescription ,* from Commodity_master where Comoid=" + CID + " order by CommodityName");
            }

            while (sdr.Read())
            {
                Manage_commoditylist commodity = new Manage_commoditylist();

                commodity.comid = sdr["CoMoid"].ToString();
                commodity.comname = sdr["Commodityname"].ToString();
                commodity.comdesc = sdr["CDescription"].ToString();

                int status = Convert.ToInt32(sdr["IsActive"].ToString());
                commodity.comactive = status == 1 ? "Active" : "Deactive";
                commodity.Activeclass = status == 1 ? "success" : "warning";
                commodity.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                commodity.statusText = status == 1 ? "Deactivate" : "Activate";

                stateList.Add(commodity);
            }
        }
        catch (Exception ex)
        {
        }
        return stateList;
    }

    [WebMethod]
    public int Insert_commodity(commodity_Param proParam)
    {
        SqlParameter[] param = new SqlParameter[6];
        param[0] = new SqlParameter("@Comid", SqlDbType.VarChar, 4);
        param[0].Value = proParam.comid;

        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;
        param[3] = new SqlParameter("@ComName", SqlDbType.VarChar, 250);
        param[3].Value = proParam.comname;
        param[4] = new SqlParameter("@Comdesc", SqlDbType.VarChar, 1000);
        param[4].Value = proParam.comdesc;
        if (proParam.Querytype == "ChangeStatus")
        {
            param[5] = new SqlParameter("@Active", SqlDbType.VarChar, 4);
        }
        else
        {
            param[5] = new SqlParameter("@Active", SqlDbType.Bit);
        }
        param[5].Value = proParam.Active;

        int res = objDUT.ExecuteSqlSP(param, "sp_ManageCommodity");
        return res;
    }

    [WebMethod]
    public List<texforbill> Gettextforbill(int CID)
    {
        List<texforbill> stateList = new List<texforbill>();
        try
        {
            if (CID <= 0)
            {
                sdr = objDUT.GetDataReader(@"select taxTypeName=case when pc.TaxType=2 then 'Indirect'  when pc.TaxType=1 then 'Direct' else 'Others Taxes' end,  pc.ptcid,pc.class,pc.Description,case when len(pc.Description)>20 then left(pc.Description,20)+'..' else pc.Description end as shDesc,isactive from ProductTaxClass pc");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select taxTypeName=case when pc.TaxType=2 then 'Indirect'  when pc.TaxType=1 then 'Direct' else 'Others Taxes' end,  pc.ptcid,pc.class,pc.Description,case when len(pc.Description)>20 then left(pc.Description,20)+'..' else pc.Description end as shDesc,isactive from ProductTaxClass pc where ptcid=" + CID + "");
            }

            while (sdr.Read())
            {
                texforbill commodity = new texforbill();

                commodity.ptcid = sdr["PTCID"].ToString();
                commodity.taxname = sdr["class"].ToString();
                commodity.taxtype = sdr["taxtypename"].ToString();
                commodity.texdesc = sdr["description"].ToString();

                int status = Convert.ToInt32(sdr["IsActive"].ToString());
                commodity.comactive = status == 1 ? "Active" : "Deactive";
                commodity.Activeclass = status == 1 ? "success" : "warning";
                commodity.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                commodity.statusText = status == 1 ? "Deactivate" : "Activate";

                stateList.Add(commodity);
            }
        }
        catch (Exception ex)
        {
        }
        return stateList;
    }

    //---------------------------------------------------------------------------//
    [WebMethod]
    public int Insert_taxforbill(taxforbill_Param proParam)
    {
        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@ptcid", SqlDbType.VarChar, 4);
        param[0].Value = proParam.ptcid;
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;
        param[3] = new SqlParameter("@taxname", SqlDbType.VarChar, 250);
        param[3].Value = proParam.taxname;
        param[4] = new SqlParameter("@taxdesc", SqlDbType.VarChar, 1000);
        param[4].Value = proParam.taxdesc;

        if (proParam.Querytype == "ChangeStatus")
        {
            param[5] = new SqlParameter("@taxtype", SqlDbType.VarChar, 4);
            param[6] = new SqlParameter("@Active", SqlDbType.VarChar, 4);
        }
        else
        {
            param[5] = new SqlParameter("@taxtype", SqlDbType.Int, 4);
            param[6] = new SqlParameter("@Active", SqlDbType.Bit);
        }
        param[5].Value = proParam.taxtype;
        param[6].Value = proParam.Active;

        int res = objDUT.ExecuteSqlSP(param, "sp_ManageTaxforbill");
        return res;
    }

    //**************************tax Commodity Relation******************************************//
    [WebMethod]
    public List<texforbill> Getcommoditytaxrelation(int CID)
    {
        List<texforbill> stateList = new List<texforbill>();
        try
        {
            if (CID <= 0)
            {
                sdr = objDUT.GetDataReader(@"select cm.CTHiD,c.commodityname,c.cdescription,pt.class,cm.IsActive from Commodity_TaxHead cm,commodity_master c,producttaxclass pt where cm.CoMoID=c.CoMoId and  cm.ptcid=pt.ptcid order by c.commodityname");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select cm.CTHiD,c.commodityname,c.cdescription,pt.class,cm.IsActive from Commodity_TaxHead cm,commodity_master c,producttaxclass pt where cm.CoMoID=c.CoMoId and  cm.ptcid=pt.ptcid order by c.commodityname");
            }

            while (sdr.Read())
            {
                texforbill commodity = new texforbill();

                commodity.ptcid = sdr["cthid"].ToString();
                commodity.texdesc = sdr["commodityname"].ToString();
                // commodity.texdesc = sdr["cdescription"].ToString();
                commodity.taxname = sdr["class"].ToString();

                int status = Convert.ToInt32(sdr["IsActive"].ToString());
                commodity.comactive = status == 1 ? "Active" : "Deactive";
                commodity.Activeclass = status == 1 ? "success" : "warning";
                commodity.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                commodity.statusText = status == 1 ? "Deactivate" : "Activate";

                stateList.Add(commodity);
            }
        }
        catch (Exception ex)
        {
        }
        return stateList;
    }

    [WebMethod]
    public int Insert_Getcommoditytaxrelation(taxforbill_Param proParam)
    {
        SqlParameter[] param = new SqlParameter[4];
        param[0] = new SqlParameter("@ptcid", SqlDbType.VarChar, 4);
        param[0].Value = proParam.ptcid;
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;

        if (proParam.Querytype == "ChangeStatus")
        {
            param[3] = new SqlParameter("@Active", SqlDbType.VarChar, 4);
        }
        else
        {
            param[3] = new SqlParameter("@Active", SqlDbType.Bit);
        }

        param[3].Value = proParam.Active;

        int res = objDUT.ExecuteSqlSP(param, "sp_managecommoditytaxrelation");
        return res;
    }

    //**************************tax Rate******************************************//
    [WebMethod]
    public List<Denomination> Get_statelist(string kid, string kitType)
    {
        string query = string.Empty;
        List<Denomination> kitList = new List<Denomination>();
        try
        {
            query = "select * from state order by statename ";

            sdr = objDUT.GetDataReader(query);

            while (sdr.Read())
            {
                Denomination deno = new Denomination();
                deno.kID = Convert.ToInt32(sdr["SID"]);
                deno.kitDesc = sdr["statename"].ToString();
                kitList.Add(deno);
            }
        }
        catch (Exception ex)
        {
        }
        return kitList;
    }

    [WebMethod]
    public List<Denomination> Get_commodity_list(string kid, string kitType)
    {
        string query = string.Empty;
        List<Denomination> kitList = new List<Denomination>();
        try
        {
            query = "select * from Commodity_master order by commodityname ";

            sdr = objDUT.GetDataReader(query);

            while (sdr.Read())
            {
                Denomination deno = new Denomination();
                deno.kID = Convert.ToInt32(sdr["comoid"]);
                deno.kitDesc = sdr["commodityname"].ToString();
                kitList.Add(deno);
            }
        }
        catch (Exception ex)
        {
        }
        return kitList;
    }

    [WebMethod]
    public List<texforbill> Get_TaxRate(int CID)
    {
        List<texforbill> stateList = new List<texforbill>();
        try
        {
            if (CID <= 0)
            {
                sdr = objDUT.GetDataReader(@"select t.ptcid, t.trid,c.Comoid,c.Commodityname,c.CDescription,th.class,s.SID,s.statename,cast(t.rate as varchar) as rate, t.isactive from taxrate t,commodity_master c,producttaxclass th,state s where t.comoid=c.CoMoId and t.PTCID=th.PTCID and s.sid=t.stateid");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select t.ptcid, t.trid,c.Comoid,c.Commodityname,c.CDescription,th.class,s.SID,s.statename,cast(t.rate as varchar) as rate, t.isactive from taxrate t,commodity_master c,producttaxclass th,state s where t.comoid=c.CoMoId and t.PTCID=th.PTCID and s.sid=t.stateid and t.trid=" + CID + "");
            }

            while (sdr.Read())
            {
                texforbill commodity = new texforbill();
                commodity.trid = sdr["trid"].ToString();
                commodity.ptcid = sdr["ptcid"].ToString();
                commodity.taxtype = sdr["commodityname"].ToString();
                commodity.comid = sdr["Comoid"].ToString();
                commodity.texdesc = sdr["statename"].ToString();
                commodity.sid = sdr["SID"].ToString();
                commodity.taxname = sdr["class"].ToString();
                commodity.rate = sdr["rate"].ToString();

                int status = Convert.ToInt32(sdr["IsActive"].ToString());
                commodity.comactive = status == 1 ? "Acitve" : "Deactive";
                commodity.Activeclass = status == 1 ? "success" : "warning";
                commodity.statusIcon = status == 1 ? "icon-remove" : "icon-ok";
                commodity.statusText = status == 1 ? "Deactivate" : "Activate";

                stateList.Add(commodity);
            }
        }
        catch (Exception ex)
        {
        }
        return stateList;
    }

    [WebMethod]
    public List<texforbill> Get_taxforbind(int comid, int stateid)
    {
        List<texforbill> TaxList = new List<texforbill>();
        try
        {
            if (comid <= 0)
            {
                sdr = objDUT.GetDataReader(@"select h.ptcid,h.class,rate=(case isnull((select cast(rate as varchar) from taxrate where stateid='" + stateid + "' and ptcid=h.ptcid and comoid='" + comid + "'),'') when '' then '0.00' else (select cast(rate as varchar) from taxrate where stateid='" + stateid + "' and ptcid=h.ptcid and comoid='" + comid + "') end) from producttaxclass h,Commodity_TaxHead ct where h.ptcid=ct.ptcid and ct.isactive=1 and ct.comoid='" + comid + "' group by h.ptcid,h.class order by h.class");
            }
            else
            {
                sdr = objDUT.GetDataReader(@"select h.ptcid,h.class,rate=(case isnull((select cast(rate as varchar) from taxrate where stateid='" + stateid + "' and ptcid=h.ptcid and comoid='" + comid + "'),'') when '' then '0.00' else (select cast(rate as varchar) from taxrate where stateid='" + stateid + "' and ptcid=h.ptcid and comoid='" + comid + "') end) from producttaxclass h,Commodity_TaxHead ct where h.ptcid=ct.ptcid and ct.isactive=1 and ct.comoid='" + comid + "' group by h.ptcid,h.class order by h.class");
            }

            while (sdr.Read())
            {
                texforbill commodity = new texforbill();

                commodity.ptcid = sdr["ptcid"].ToString();

                commodity.taxname = sdr["class"].ToString();

                commodity.rate = sdr["rate"].ToString();

                TaxList.Add(commodity);
            }
        }
        catch (Exception ex)
        {
        }
        return TaxList;
    }

    [WebMethod]
    public int Insert_Taxrate(taxforbill_Param proParam)
    {
        SqlParameter[] param = new SqlParameter[7];

        param[0] = new SqlParameter("@stateid", SqlDbType.VarChar, 4);
        param[0].Value = proParam.stateid;
        param[1] = new SqlParameter("@PTCID", SqlDbType.VarChar, 4);
        param[1].Value = proParam.ptcid;
        param[2] = new SqlParameter("@Rate", SqlDbType.VarChar, 4);
        param[2].Value = proParam.rate;
        param[3] = new SqlParameter("@comoid", SqlDbType.VarChar, 4);
        param[3].Value = proParam.comid;
        param[4] = new SqlParameter("@intresult", SqlDbType.Int);
        param[4].Direction = ParameterDirection.Output;
        param[5] = new SqlParameter("@query", SqlDbType.VarChar, 100);
        param[5].Value = proParam.Querytype;
        param[6] = new SqlParameter("@trid", SqlDbType.VarChar, 4);
        param[6].Value = proParam.trid;
        int res = objDUT.ExecuteSqlSP(param, "sp_taxrateManage");
        return res;
    }

    [WebMethod]
    public List<Denomination> Get_taxhead_details(string comid)
    {
        string query = string.Empty;
        List<Denomination> kitList = new List<Denomination>();
        try
        {
            query = "select h.ptcid,h.class from producttaxclass h,Commodity_TaxHead ct where h.ptcid=ct.ptcid and ct.isactive=1 and ct.comoid='" + comid + "' group by h.ptcid,h.class order by h.class";

            sdr = objDUT.GetDataReader(query);

            while (sdr.Read())
            {
                Denomination deno = new Denomination();
                deno.kID = Convert.ToInt32(sdr["ptcid"]);
                deno.kitDesc = sdr["class"].ToString();
                kitList.Add(deno);
            }
        }
        catch (Exception ex)
        {
        }
        return kitList;
    }

    #endregion Tax Manage

    public static int getInventory(int Brid, int Pid, String QueryType)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
        DataUtility objDUT = new DataUtility();
        //------------- Get account balance
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = "Sp_GetInventory";
        cmd.Connection = con;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Brid", Brid);
        cmd.Parameters.AddWithValue("@Pid", Pid);
        cmd.Parameters.AddWithValue("@QueryType", QueryType);
        SqlParameter strP = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        strP.Direction = ParameterDirection.Output;
        cmd.Parameters.Add(strP);
        con.Open();
        SqlDataReader sdr = cmd.ExecuteReader();
        int Inventory = Convert.ToInt32(strP.Value.ToString());
        con.Close();
        return Inventory;
    }

    public static DataTable getInventory_datatalbe(int Brid, int Pid, string QueryType)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[4];
        param[0] = new SqlParameter("@Brid", SqlDbType.Int);
        param[0].Value = Brid;
        param[1] = new SqlParameter("@Pid", SqlDbType.Int);
        param[1].Value = Pid;
        param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[2].Value = QueryType;
        param[3] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[3].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "Sp_GetInventory_dt");
        return dt;
    }

    // Get Vendor List
    [WebMethod]
    public List<Storepoint> GetVendor(int VID)
    {
        string query = "";
        List<Storepoint> VendorDetails = new List<Storepoint>();
        try
        {
            if (VID == 0)
            {
                query = @"select V.VID, C.CID, S.SID, isnull(V.oCTID,0) as CTID, v.vName, v.Contactperson, V.OAddress, V.OPinCode, V.Omobile, V.Oemail, StateName=S.Statename, 
                        CountryName=C.CountryName, CityName=V.vCity, 
                        ActiveStatus=case when v.IsActive=1 then 'Active' else 'Deactive' end, V.IsActive 
                        from Vendor_master V , Country C, State S where isnull(V.oCID,96)=C.CID and V.oSid=S.Sid and V.IsActive=1 order by v.Vname";
            }
            else
            {
                query = "select V.VID, C.CID,S.SID,CN.CTID, v.vName,v.Contactperson,V.OAddress,V.OPinCode,V.Omobile,V.Oemail,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActiveStatus=case when v.IsActive=1 then 'Active' else 'Deactive' end, V.IsActive from Vendor_master V , City CN, Country C, State S where V.oCID=C.CID and V.oSid=S.Sid and V.oCTID=CN.CTID and v.Vid=" + VID + "";
            }
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Storepoint Vdetails = new Storepoint();
                Vdetails.Active = Convert.ToInt32(sdr["IsActive"]);
                Vdetails.Name = sdr["Vname"].ToString();
                Vdetails.oaddress = sdr["OAddress"].ToString();
                Vdetails.Cmobile = sdr["Omobile"].ToString();
                Vdetails.ConctactP = sdr["Contactperson"].ToString();
                Vdetails.countryname = sdr["CountryName"].ToString();
                Vdetails.CID = Convert.ToInt32(sdr["CID"]);
                Vdetails.statename = sdr["StateName"].ToString();
                Vdetails.SID = Convert.ToInt32(sdr["SID"]);
                Vdetails.cityname = sdr["CityName"].ToString();
                Vdetails.CTID = Convert.ToInt32(sdr["CTID"]);
                Vdetails.pincode = sdr["OPincode"].ToString();
                Vdetails.emailid = sdr["Oemail"].ToString();
                Vdetails.storeid = Convert.ToInt32(sdr["VID"]);
                VendorDetails.Add(Vdetails);
            }
        }
        catch
        {
        }
        return VendorDetails;
    }

    [WebMethod]
    public List<Storepoint> GetStoreList(int BRID, int Franchisee)
    {
        string query = "";
        List<Storepoint> StoreDetails = new List<Storepoint>();
        try
        {
            if (BRID == 0)
            {
                query = "select b.BRID,C.CID,S.SID,CN.CTID, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and  b.Franchisee=" + Franchisee + " order by b.brname";
            }
            else
            {
                query = "select b.BRID,C.CID,S.SID,CN.CTID, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and b.brid=" + BRID + " and  b.Franchisee=" + Franchisee + " ";
            }
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Storepoint Vdetails = new Storepoint();
                Vdetails.Active = Convert.ToInt32(sdr["BRActiVe"]);
                Vdetails.Name = sdr["BrName"].ToString();
                Vdetails.oaddress = sdr["BRAddress"].ToString();
                Vdetails.Cmobile = sdr["mobileNo"].ToString();
                Vdetails.ConctactP = sdr["Contactperson"].ToString();
                Vdetails.countryname = sdr["CountryName"].ToString();
                Vdetails.CID = Convert.ToInt32(sdr["CID"]);
                Vdetails.statename = sdr["StateName"].ToString();
                Vdetails.SID = Convert.ToInt32(sdr["SID"]);
                Vdetails.cityname = sdr["CityName"].ToString();
                Vdetails.CTID = Convert.ToInt32(sdr["CTID"]);
                Vdetails.pincode = sdr["Pincode"].ToString();
                Vdetails.emailid = sdr["emailID"].ToString();
                Vdetails.storeid = Convert.ToInt32(sdr["BRID"]);
                StoreDetails.Add(Vdetails);
            }
        }
        catch
        {
        }
        return StoreDetails;
    }

    [WebMethod]
    public List<Storepoint> GetStoreListP(int BRID, int Franchisee, int pid)
    {
        string query = "";
        List<Storepoint> StoreDetails = new List<Storepoint>();
        try
        {
            if (BRID == 0 && pid == 0)
            {
                if (Franchisee == 1)
                {
                    query = "select b.BRID,C.CID,S.SID,CN.CTID,b.brcode, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and   b.Franchisee=" + Franchisee + "  order by b.brname";
                }
                else
                {
                    query = "select b.BRID,C.CID,S.SID,b.oCity as 'CityName',b.brcode, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName, ActibeStatus=case when b.BrActive=1 then 'Active' else 'Deactive' end,  b.BRActiVe from Branch_master b , Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.BrActive=1 and  (b.Franchisee=" + Franchisee + ")  order by b.brname";
                }
            }
            else if (BRID == 0)
            {
                if (Franchisee == 1)
                {
                    query = "select b.BRID,C.CID,S.SID,CN.CTID, b.brcode,b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and  b.Franchisee=" + Franchisee + " and b.parentID=" + pid + " order by b.brname";
                }
                else
                {
                    query = "select b.BRID,C.CID,S.SID,CN.CTID,b.brcode, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and  b.Franchisee=" + Franchisee + " and b.parentID=" + pid + " order by b.brname";
                }
            }
            else
            {
                query = "select b.BRID,C.CID,S.SID,CN.CTID, b.Brcode,b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and b.brid=" + BRID + " and  and b.parentID=" + pid + " and b.Franchisee=" + Franchisee + " ";
            }
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Storepoint Vdetails = new Storepoint();
                Vdetails.Active = Convert.ToInt32(sdr["BRActiVe"]);
                Vdetails.Name = sdr["BrName"].ToString();
                Vdetails.scatname = sdr["BRCODE"].ToString();
                Vdetails.oaddress = sdr["BRAddress"].ToString();
                Vdetails.Cmobile = sdr["mobileNo"].ToString();
                Vdetails.ConctactP = sdr["Contactperson"].ToString();
                Vdetails.countryname = sdr["CountryName"].ToString();
                Vdetails.CID = Convert.ToInt32(sdr["CID"]);
                Vdetails.statename = sdr["StateName"].ToString();
                Vdetails.SID = Convert.ToInt32(sdr["SID"]);
                Vdetails.cityname = sdr["CityName"].ToString();
                //Vdetails.CTID = Convert.ToInt32(sdr["CTID"]);
                Vdetails.pincode = sdr["Pincode"].ToString();
                Vdetails.emailid = sdr["emailID"].ToString();
                Vdetails.storeid = Convert.ToInt32(sdr["BRID"]);
                StoreDetails.Add(Vdetails);
            }
        }
        catch
        {
        }
        return StoreDetails;
    }

    [WebMethod]
    public List<Storepoint> GetStoreListPStateWise(int BRID, int Franchisee, int pid, int SID)
    {
        string query = "";
        List<Storepoint> StoreDetails = new List<Storepoint>();
        try
        {
            if (BRID == 0 && pid == 0)
            {
                if (Franchisee == 1)
                {
                    query = "select b.BRID,C.CID,S.SID,CN.CTID,b.brcode, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and   b.Franchisee=" + Franchisee + "   ";
                }
                else
                {
                    query = "select b.BRID,C.CID,S.SID,CN.CTID,b.brcode, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and  b.Franchisee=" + Franchisee + "   ";
                }
            }
            else if (BRID == 0)
            {
                if (Franchisee == 1)
                {
                    query = "select b.BRID,C.CID,S.SID,CN.CTID, b.brcode,b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and  b.Franchisee=" + Franchisee + " and b.parentID=" + pid + "  ";
                }
                else
                {
                    query = "select b.BRID,C.CID,S.SID,CN.CTID,b.brcode, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and  b.Franchisee=" + Franchisee + " and b.parentID=" + pid + "  ";
                }
            }
            else
            {
                query = "select b.BRID,C.CID,S.SID,CN.CTID, b.Brcode,b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=CN.CityName, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , City CN, Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.CTID=CN.CTID and b.BrActive=1 and b.brid=" + BRID + " and  and b.parentID=" + pid + " and b.Franchisee=" + Franchisee + " ";
            }
            if (SID > 0)
            {
                query = query + " and S.SID=" + SID + "";
            }
            query = query + " order by b.BrName";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Storepoint Vdetails = new Storepoint();
                Vdetails.Active = Convert.ToInt32(sdr["BRActiVe"]);
                Vdetails.Name = sdr["BrName"].ToString();
                Vdetails.scatname = sdr["BRCODE"].ToString();
                Vdetails.oaddress = sdr["BRAddress"].ToString();
                Vdetails.Cmobile = sdr["mobileNo"].ToString();
                Vdetails.ConctactP = sdr["Contactperson"].ToString();
                Vdetails.countryname = sdr["CountryName"].ToString();
                Vdetails.CID = Convert.ToInt32(sdr["CID"]);
                Vdetails.statename = sdr["StateName"].ToString();
                Vdetails.SID = Convert.ToInt32(sdr["SID"]);
                Vdetails.cityname = sdr["CityName"].ToString();
                Vdetails.CTID = Convert.ToInt32(sdr["CTID"]);
                Vdetails.pincode = sdr["Pincode"].ToString();
                Vdetails.emailid = sdr["emailID"].ToString();
                Vdetails.storeid = Convert.ToInt32(sdr["BRID"]);
                StoreDetails.Add(Vdetails);
            }
        }
        catch
        {
        }
        return StoreDetails;
    }

    [WebMethod]
    public List<POTOOrderDetails> GetAutoCompletePdataData(string Pname, Int64 PID, int BRID, string Type)
    {
        sdr = null;
        List<POTOOrderDetails> result = new List<POTOOrderDetails>();
        if (Type == "Vendor")
        {
            if (PID > 0)
            {
                sdr = objDUT.GetDataReader("select DISTINCT top 5 p.pid,p.Pname,MRP=vpm.vendorCost from Product_Master p, vendor_product_master vpm where vpm.pid=p.pid and vpm.vid=" + BRID + " and p.pid=" + PID + " and p.PActive=1 order by p.pname");
            }
            else
            {
                sdr = objDUT.GetDataReader("select DISTINCT top 5 p.pid,p.Pname,MRP=vpm.vendorCost from Product_Master p, vendor_product_master vpm where vpm.pid=p.pid and vpm.vid=" + BRID + " and  p.Pname='" + Pname + "' and p.PActive=1 order by p.pname");
            }
        }
        else if (Type == "BRANCH")
        {
            if (PID > 0)
            {
                sdr = objDUT.GetDataReader("select DISTINCT top 5 p.pid, p.Pname,p.MRP from Product_Master p where (p.Pname LIKE '%" + Pname + "%' or p.Pcode LIKE '%" + Pname + "%') and p.PActive=1 order by p.pname");
            }
            else
            {
                sdr = objDUT.GetDataReader("select DISTINCT top 5 p.pid, p.Pname,p.MRP from Product_Master p where and  p.Pname='" + Pname + "' and p.PActive=1 order by p.pname");
            }
        }
        else
        {
            if (PID > 0)
            {
                sdr = objDUT.GetDataReader("select DISTINCT top 5 p.pid, p.Pname,p.MRP from Product_Master p where (p.Pname LIKE '%" + Pname + "%' or p.Pcode LIKE '%" + Pname + "%') and p.PActive=1 order by p.pname");
            }
            else
            {
                sdr = objDUT.GetDataReader("select DISTINCT top 5 p.pid, p.Pname,p.MRp from Product_Master p where and  p.Pname='" + Pname + "' and p.PActive=1 order by p.pname");
            }
        }
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                POTOOrderDetails Addresult = new POTOOrderDetails();
                Addresult.VendorPrice = Convert.ToDouble(sdr["MRP"]);
                Addresult.pName = sdr["Pname"].ToString();
                Addresult.PID = Convert.ToInt64(sdr["PID"]);
                result.Add(Addresult);
            }
        }
        else
        {
            POTOOrderDetails Addresult = new POTOOrderDetails();
            Addresult.pName = "Invalid Product";
            result.Add(Addresult);
        }
        sdr.Close();
        sdr.Dispose();

        return result;
    }

    // Insert into TempVendorProduct

    [WebMethod]
    public int tempProductInsert(int VID, int WHID, int PID, double VendorCost, int QTY, string Querytype)
    {
        string sp = "InsertIntotempVendorProduct";
        int result = 0;
        if (result == 0)
        {
            SqlParameter[] Newtemp = new SqlParameter[7];
            Newtemp[0] = new SqlParameter("@VID", SqlDbType.Int);
            Newtemp[0].Value = Convert.ToInt32(VID);
            Newtemp[1] = new SqlParameter("@PID", SqlDbType.Int);
            Newtemp[1].Value = Convert.ToInt32(PID);
            Newtemp[2] = new SqlParameter("@VendorCost", SqlDbType.Money);
            Newtemp[2].Value = Convert.ToDouble(VendorCost);
            Newtemp[3] = new SqlParameter("@QTY", SqlDbType.Int);
            Newtemp[3].Value = Convert.ToInt32(QTY);
            Newtemp[4] = new SqlParameter("@intResult", SqlDbType.Int);
            Newtemp[4].Direction = ParameterDirection.Output;
            Newtemp[5] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
            Newtemp[5].Value = Querytype;
            Newtemp[6] = new SqlParameter("@WHID", SqlDbType.Int);
            Newtemp[6].Value = Convert.ToInt32(WHID);
            result = objDUT.ExecuteSqlSP(Newtemp, sp);
            if (result > 0)
            {
                result = 1;
            }
            else
            {
                result = -1;
            }
        }
        return result;
    }

    //  Get Temp Vendor Product List

    [WebMethod]
    public List<POTOOrderDetails> gettempProductInsert(int VID, int WHID, double VendorCost, int QTY, string Querytype)
    {
        List<POTOOrderDetails> result = new List<POTOOrderDetails>();

        string Query = "";
        if (Querytype == "GettempPOList")
        {
            Query = "select U.U_Code, p.pname,p.MRP,p.DP,p.BV,FromName=V.Vname,ToName=b.Brname, t.Pid,t.VendorCost,t.QTY,t.TotalVCost,t.HandlingCharge,t.TotalHC,t.Commission,t.TotalCom from TempPOinsert t, vendor_master V,branch_master b, Unit_master U, product_master p where  t.pid=p.pid and t.vid=v.vid and t.WHID=b.BRID and t.VID=" + VID + " and t.WHID=" + WHID + " and t.IsActive=1 and t.Flag=1 order by t.EntryDate";
            sdr = objDUT.GetDataReader(Query);
            if (sdr.HasRows)
            {
                while (sdr.Read())
                {
                    POTOOrderDetails objPlist = new POTOOrderDetails();
                    objPlist.PID = Convert.ToInt64(sdr["Pid"].ToString());
                    objPlist.pName = sdr["pname"].ToString();
                    objPlist.VendorPrice = Convert.ToDouble(sdr["VendorCost"].ToString());
                    objPlist.QTY = Convert.ToInt32(sdr["QTY"].ToString());
                    objPlist.UnitName = sdr["U_Code"].ToString();
                    objPlist.TotalVendorPrice = Convert.ToDouble(sdr["TotalVCost"].ToString());
                    objPlist.HandlingCost = Convert.ToDouble(sdr["HandlingCharge"].ToString());
                    objPlist.TotalHandlingCost = Convert.ToDouble(sdr["TotalHC"].ToString());
                    objPlist.DCommission = Convert.ToDouble(sdr["Commission"].ToString());
                    objPlist.TotalDCommission = Convert.ToDouble(sdr["TotalCom"].ToString());
                    result.Add(objPlist);
                }
            }
        }

        return result;
    }

    // data: "{VID:" + globalvid + ", WHID:" + globalWHID + ",'" + FinalTaxHead + "' TotalVendorCost:" + FinalTotalAmount + ",SetDiscount:'" + setdiscount + "',ShippingOnPO:" + FinalShippingCharge + ",FinalTotalPOAmount:'" + FianlTotalPOPrice + "', Querytype:'GenerateNewPO',cForm:" + cForm + ", POdate:" + dat + " }",
    [WebMethod]
    public int temptonewPO(int VID, int WHID, string RemarksS, string TermsS, double TaxAmount, string TaxHead, double TotalVendorCost, double SetDiscount, double ShippingOnPO, double FinalTotalPOAmount, string Querytype, int cForm, string POdate, int POID, int POStatus)
    {
        int result = 0;
        SqlParameter[] Param = new SqlParameter[18];
        Param[0] = new SqlParameter("@VID", SqlDbType.Int);
        Param[0].Value = VID;
        Param[1] = new SqlParameter("@WHID", SqlDbType.Int);
        Param[1].Value = WHID;
        Param[2] = new SqlParameter("@Remark", SqlDbType.VarChar, 1000);
        Param[2].Value = RemarksS;
        Param[3] = new SqlParameter("@TERMS", SqlDbType.VarChar, 1000);
        Param[3].Value = TermsS;
        Param[4] = new SqlParameter("@TaxAmount", SqlDbType.Money);
        Param[4].Value = TaxAmount;
        Param[5] = new SqlParameter("@TaxHead", SqlDbType.VarChar, 100);
        Param[5].Value = TaxHead;
        Param[15] = new SqlParameter("@TaxRate", SqlDbType.Money);
        Param[15].Value = 0;
        //string[] TaxSplit = TaxHead.Split('-');
        //if (TaxSplit.Length > 0)
        //{
        //    Param[5].Value = TaxSplit[0];
        //    string[] TaxRateSplit = TaxSplit[1].Split('%');
        //    Param[15].Value = TaxRateSplit[0];
        //}
        //else
        //{
        //    Param[5].Value = "VAT";

        //    Param[15].Value = 5;
        //}
        Param[6] = new SqlParameter("@POAmount", SqlDbType.Money);
        Param[6].Value = TotalVendorCost;
        Param[7] = new SqlParameter("@DisAmount", SqlDbType.Money);
        Param[7].Value = SetDiscount;
        Param[8] = new SqlParameter("@HandlingAmount", SqlDbType.Money);
        Param[8].Value = ShippingOnPO;
        Param[9] = new SqlParameter("@TotalNet", SqlDbType.Money);
        Param[9].Value = FinalTotalPOAmount;
        Param[10] = new SqlParameter("@GrantAmount", SqlDbType.Money);
        Param[10].Value = FinalTotalPOAmount;
        Param[11] = new SqlParameter("@CForm", SqlDbType.Int);
        Param[11].Value = cForm;
        Param[12] = new SqlParameter("@PODate", SqlDbType.DateTime);

        Param[12].Value = POdate;
        Param[13] = new SqlParameter("@QueryType", SqlDbType.VarChar, 100);
        Param[13].Value = Querytype;
        Param[14] = new SqlParameter("@intResult", SqlDbType.Int);
        Param[14].Direction = ParameterDirection.Output;
        Param[16] = new SqlParameter("@POID", SqlDbType.Int);
        Param[16].Value = POID;
        Param[17] = new SqlParameter("@POStatus", SqlDbType.Int);
        Param[17].Value = POStatus;
        result = objDUT.ExecuteSqlSP(Param, "GenerateNewPO");
        return result;
    }

    protected DateTime DateFormat1(string str)
    {
        string[] str1;
        str1 = str.Split('/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

    #region

    // PO Lsit
    [WebMethod]
    public List<POTOOrderDetails> GetPOList(int VID, int WHID, int OrderStatus, string Querytype, string fromdate, string todate, int POID)
    {
        List<POTOOrderDetails> POLIST = new List<POTOOrderDetails>();
        try
        {
            string[] fromdates, todates;

            string datefrom = "", dateto = "";
            if (fromdate != "" && todate != "")
            {
                fromdates = fromdate.Split('/');
                todates = todate.Split('/');
                datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
                dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            }
            sdr = null;
            string Query = "";
            if (Querytype == "GetPOList")
            {
                if (POID > 0)
                {
                    Query = "select  po.TaxID,po.Remark,po.Terms,cForm=case when po.cForm ='true' then 1 else 0 end, FroMSID=s.SID, po.QTY,po.poid,po.vid,po.transferTO,FromName=V.Vname,Toname=b.Brname,OrderNo=po.PONumber,RequiredDate=PO.PODate,GeneratedDate=po.poGeneratedDate,noOfItem=po.QTY,StatusName=case when po.POStatus=0 then 'New Order' else OS.sstatus end,TaxName=pt.Class,po.DisAmount,po.poAmount,po.TotalNet,po.HandlingAmount from Purchase_Order po left outer join orderstatus_master OS on po.postatus=OS.id,vendor_master v,ProductTaxClass pt,branch_master b , state S where s.SID=v.oSID and po.vid=v.vid and po.transferTO=b.brid and pt.PTCID=po.taxID and po.poid=" + POID + " order by po.poGeneratedDate";
                }
                else
                {
                    Query = "select po.TaxID,po.Remark,po.Terms,cForm=case when po.cForm = 'true' then 1 else 0 end,FroMSID=s.SID, po.QTY,po.poid,po.vid,po.transferTO,FromName=V.Vname,Toname=b.Brname,OrderNo=po.PONumber,RequiredDate=PO.PODate,GeneratedDate=po.poGeneratedDate,noOfItem=po.QTY,StatusName=case when po.POStatus=0 then 'New Order' else OS.sstatus end,TaxName=pt.Class,po.DisAmount,po.poAmount,po.TotalNet,po.HandlingAmount from Purchase_Order po left outer join orderstatus_master OS on po.postatus=OS.id,vendor_master v,ProductTaxClass pt,branch_master b , state S where s.SID=v.oSID and po.vid=v.vid and po.transferTO=b.brid and pt.PTCID=po.taxID   order by po.poGeneratedDate";
                }
                sdr = objDUT.GetDataReader(Query);
                if (sdr.HasRows)
                {
                    while (sdr.Read())
                    {
                        POTOOrderDetails objPlist = new POTOOrderDetails();
                        objPlist.POID = Convert.ToInt64(sdr["poid"].ToString());
                        objPlist.FromName = sdr["FromName"].ToString();
                        objPlist.FromSID = Convert.ToInt32(sdr["FroMSID"].ToString());
                        objPlist.TOName = sdr["Toname"].ToString();
                        objPlist.TotalVendorPrice = Convert.ToDouble(sdr["TotalNet"].ToString());
                        objPlist.TotalHandlingCost = Convert.ToDouble(sdr["HandlingAmount"].ToString());
                        objPlist.QTY = Convert.ToInt32(sdr["QTY"].ToString());
                        objPlist.OrderStatusName = sdr["StatusName"].ToString();
                        objPlist.POTOorderNo = sdr["OrderNo"].ToString();

                        objPlist.Remark = sdr["Remark"].ToString();
                        objPlist.Terms = sdr["Terms"].ToString();
                        objPlist.Orderdate = Convert.ToDateTime(Convert.ToDateTime(sdr["GeneratedDate"]).ToString("dd/MM/yyyy"));
                        objPlist.RequireDate = Convert.ToDateTime(sdr["RequiredDate"]);
                        objPlist.FromID = Convert.ToInt32(sdr["vid"].ToString());
                        objPlist.ToID = Convert.ToInt32(sdr["transferTO"].ToString());
                        objPlist.cForm = Convert.ToInt32(sdr["cForm"].ToString());
                        objPlist.PTCID = Convert.ToInt32(sdr["TaxID"].ToString());
                        POLIST.Add(objPlist);
                    }
                }
            }
        }
        catch (Exception exce)
        {
        }
        return POLIST;
    }

    [WebMethod]
    public List<POTOOrderDetails> GetPOListWithProduct(int VID, int WHID, int OrderStatus, string Querytype, string fromdate, string todate, int POID)
    {
        List<POTOOrderDetails> POLIST = new List<POTOOrderDetails>();
        try
        {
            string[] fromdates, todates;

            string datefrom = "", dateto = "";
            if (fromdate != "" && todate != "")
            {
                fromdates = fromdate.Split('/');
                todates = todate.Split('/');
                datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];
                dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            }
            sdr = null;
            string Query = "";
            if (Querytype == "GetPOList")
            {
                if (POID > 0)
                {
                    Query = "select u.u_code,u.UID, pod.PID,pod.QTY,MRP=pod.MRP,Dp=pod.UnitPrice,TotalDp=pod.UnitPrice*pod.QTY,p.pname,p.pcode,p.barcode, po.poid,po.vid,po.transferTO,FromName=V.Vname,Toname=b.Brname,OrderNo=po.PONumber,RequiredDate=PO.PODate,GeneratedDate=po.poGeneratedDate,noOfItem=po.QTY,StatusName=case when po.POStatus=0 then 'New Order' else OS.sstatus end,TaxName=pt.Class,po.DisAmount,po.poAmount,po.TotalNet,po.HandlingAmount from Purchase_Order po left outer join orderstatus_master OS on po.postatus=OS.id,vendor_master v,ProductTaxClass pt,branch_master b, product_master p, purchase_order_details pod, Unit_master u where pod.uid=u.uid and po.poid=pod.poid and pod.pid=p.pid and  po.vid=v.vid and po.transferTO=b.brid and pt.PTCID=po.taxID and po.poid=" + POID + " order by p.pname";
                }
                else
                {
                    Query = "select u.u_code,u.UID, pod.PID,pod.QTY,MRP=pod.MRP,Dp=pod.UnitPrice,TotalDp=pod.UnitPrice*pod.QTY,p.pname,p.pcode,p.barcode, po.poid,po.vid,po.transferTO,FromName=V.Vname,Toname=b.Brname,OrderNo=po.PONumber,RequiredDate=PO.PODate,GeneratedDate=po.poGeneratedDate,noOfItem=po.QTY,StatusName=case when po.POStatus=0 then 'New Order' else OS.sstatus end,TaxName=pt.Class,po.DisAmount,po.poAmount,po.TotalNet,po.HandlingAmount from Purchase_Order po left outer join orderstatus_master OS on po.postatus=OS.id,vendor_master v,ProductTaxClass pt,branch_master b, product_master p, purchase_order_details pod, Unit_master u where pod.uid=u.uid and po.poid=pod.poid and pod.pid=p.pid and  po.vid=v.vid and po.transferTO=b.brid and pt.PTCID=po.taxID order by p.pname";
                }
                sdr = objDUT.GetDataReader(Query);
                if (sdr.HasRows)
                {
                    while (sdr.Read())
                    {
                        POTOOrderDetails objPlist = new POTOOrderDetails();
                        objPlist.POID = Convert.ToInt64(sdr["poid"].ToString());
                        objPlist.PID = Convert.ToInt64(sdr["pid"].ToString());
                        objPlist.pName = sdr["pname"].ToString();
                        objPlist.Pcode = sdr["pcode"].ToString();
                        objPlist.pBarcode = sdr["barcode"].ToString();
                        objPlist.QTY = Convert.ToInt32(sdr["QTY"].ToString());
                        objPlist.MRP = Convert.ToDouble(sdr["MRP"].ToString());
                        objPlist.DP = Convert.ToDouble(sdr["Dp"].ToString());
                        objPlist.HandlingCost = Convert.ToDouble(sdr["Dp"].ToString());
                        objPlist.UnitName = sdr["u_code"].ToString();
                        objPlist.TotalDP = Convert.ToDouble(sdr["TotalDp"].ToString());

                        objPlist.OrderStatusName = sdr["StatusName"].ToString();
                        objPlist.POTOorderNo = sdr["OrderNo"].ToString();
                        objPlist.Orderdate = Convert.ToDateTime(sdr["GeneratedDate"]);
                        objPlist.RequireDate = Convert.ToDateTime(sdr["RequiredDate"]);
                        objPlist.FromID = Convert.ToInt32(sdr["vid"].ToString());
                        objPlist.ToID = Convert.ToInt32(sdr["transferTO"].ToString());

                        POLIST.Add(objPlist);
                    }
                }
            }
        }
        catch (Exception exce)
        {
        }
        return POLIST;
    }

    # endregion

    // BIND DropDownList With Abstract Class
    [WebMethod]
    public List<POTOOrderDetails> GetDropDownList(int ID, string DropdownName)
    {
        List<POTOOrderDetails> ObjectList = new List<POTOOrderDetails>();
        string query = "";
        if (DropdownName == "OrderStatus")
        {
            if (ID > 0)
            {
                int countOS = Convert.ToInt32(objDUT.GetScalar("select count(*) from Order_Status_history where poid=" + ID + "").ToString());
                if (countOS > 0)
                {
                    query = "select Id,SsTatus from orderstatus_master where isActive=1 and id not in (select statusID from Order_Status_history where poid=" + ID + " ) order by Id ";
                }
                else
                {
                    query = "select Id,SsTatus from orderstatus_master where isActive=1  order by Id ";
                }
            }
        }

        sdr = objDUT.GetDataReader(query);
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                POTOOrderDetails OrderList = new POTOOrderDetails();
                OrderList.OrderStatusName = sdr["Sstatus"].ToString();
                OrderList.OstatusID = Convert.ToInt32(sdr["Id"].ToString());
                ObjectList.Add(OrderList);
            }
        }
        return ObjectList;
    }

    public static DataTable getInvoiceTaxDetails(Int64 Mpoid, string QueryType)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[3];
        param[0] = new SqlParameter("@Mpoid", SqlDbType.BigInt);
        param[0].Value = Mpoid;
        param[1] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[1].Value = QueryType;
        param[2] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[2].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "Sp_getInvoiceTaxDetails");
        return dt;
    }

    public static DataTable getfranchisee_Invoice(Int64 Mpoid, string QueryType)
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param = new SqlParameter[3];
        param[0] = new SqlParameter("@Mpoid", SqlDbType.BigInt);
        param[0].Value = Mpoid;
        param[1] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[1].Value = QueryType;
        param[2] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[2].Direction = ParameterDirection.Output;
        DataTable dt = objDUT.GetDataTableSP(param, "sp_franchisee_taxamt");
        return dt;
    }

    public static DataTable GetCompanyDetails(int COID)
    {
        DataUtility objDUT = new DataUtility();

        DataTable table = new DataTable();
        table.Columns.Add("CompanyName", typeof(string));
        table.Columns.Add("ComAddress", typeof(string));
        table.Columns.Add("ComTIN", typeof(string));
        table.Columns.Add("ComEmail", typeof(string));
        table.Columns.Add("PhoneNomber", typeof(string));
        table.Columns.Add("ComwebSite", typeof(string));
        DataRow myrow = table.NewRow();
        myrow["CompanyName"] = "SHISU HEALTH & LUXURY PRIVATE LIMITED";
        myrow["ComAddress"] = @"Villa 17, Signature Villas, Gandipet, Hyderabad, TeIangana-500075";
        myrow["ComTIN"] = "GST: 36ABCCS8233M1ZX";
        myrow["PhoneNomber"] = "</br>Ph: +91 9248064666";
        myrow["ComEmail"] = "e-mail : customersupport@shisu.co.in";
        myrow["ComwebSite"] = "https://shisu.in/";
        table.Rows.Add(myrow);
        table.AcceptChanges();
        return table;
    }

    public static DataTable GetOrderdetails(Int64 Mpoid, int brid, int status, string DetailsType)
    {
        string query = "";
        DataUtility objDUT = new DataUtility();
        if (DetailsType == "POS")
        {
            query = @"select pod.productID, pod.dp,offerprice=pod.DP*pod.quantity, p.pcode,p.pname,P.HSNCODE,Orderqty=POD.quantity,Shipqty=POD.quantity,Piece=case when POD.quantity>1 then 'Pieces' else 'Piece' end,POD.mrp,POD.dp,PO.paymentmode,PO.paymentdate,Points=POD.BV,POD.quantity,(POD.companydiscount)as TotalDiscount,(POD.mrp * POD.quantity)as totalmrp,(POD.dp * POD.quantity)as totaldp,
            (POD.BV * POD.quantity) as totalpoits, (po.discount+po.companydiscount) as savedamount from product_master p left outer join   product_order_details POD on p.pid=POD.productid left outer join product_order PO on PO.MPOID=POD.MPOID where po.mpoid>0 ";
        }
        if (DetailsType == "OrderDetails")
        {
            //            query = @"select po.status,gs.HSNcodeno,invoice=case when po.paymentstatus=1 and po.status=1 and po.productdispatch=0 then 'Proforma Invoice' when po.productdispatch=1 then 'Invoice' end,pm.pid,discount=pod.discount,ShippingMode=isnull(po.DispatchMode,'N/A'),DispatchMode=case when po.DeliveryModeByUser=0 then 'By Company' when po.DeliveryModeByUser=1 then 'Any Stockist' when po.DeliveryModeByUser=2 then 'Selected Stockist' else 'N/A' end,pod.dp,pm.Pcode,taxrate=isnull(pod.vat,0), pm.pname,pordis=isnull(po.productdispatch,0),po.totalamount,regno,po.orderno,po.orderdate,refno=isnull(po.refno,'N/A'),invno1=isnull(po.invno,'N/A'),invdate,ta=pod.totalamount,mrp=pod.mrp,po.paymentmode,
            //po.paymentdate,bankname,totalbv,totalquantity,pod.bv,tbv=pod.quantity*pod.bv,pod.quantity from product_master pm,product_order po,product_order_details pod,GSTCommodity_master gs  where po.mpoid=pod.mpoid and gs.GSTID=2925
            //and pod.productID=pm.pid";
            query = @"select po.sHipCharge,  po.status,pm.HSNcode as 'HSNcodeNo',invoice=case when po.paymentstatus=1 and po.status=1 and po.productdispatch=0 then 'Proforma Invoice' when po.productdispatch=1 then 'Invoice' end,pm.pid,discount=isnull(pod.discount,0),ShippingMode=isnull(po.DispatchMode,'N/A'),DispatchMode=case when po.DeliveryModeByUser=0 then 'By Company' when po.DeliveryModeByUser=1 then 'Any Stockist' when po.DeliveryModeByUser=2 then 'Selected Stockist' else 'N/A' end,pod.dp,pm.Pcode,taxrate=isnull(pod.vat,0), pm.pname,pordis=isnull(po.productdispatch,0),po.totalamount,regno,po.orderno,po.orderdate,refno=isnull(po.refno,'N/A'),invno1=isnull(po.invno,'N/A'),invdate,ta=pod.totalamount,mrp=pod.mrp,po.paymentmode,
                    po.paymentdate,bankname, totalbv, totalquantity,pod.bv,tbv=pod.quantity*pod.bv,pod.quantity,taxableamnt=(pod.dp-pod.vat)*(pod.quantity), (pod.Quantity*pod.cgst) as cgst, (pod.Quantity*pod.sgst) as sgst, (pod.Quantity*pod.igst) as igst, netamount=(pod.dp * pod.quantity), 
                    Taxrateamountr=Case when pod.IGST=0 then cast((pm.TaxRate)/2 as varchar)+'%' else '00.0 %' end,TaxrateamountrIGST=Case when pod.IGST>0 then cast(pm.TaxRate as varchar)+'%' else '0.0 %' end,
                    TaxAmt=(isnull(pod.vat,0)*pod.Quantity)
                    from product_order po left outer join product_order_details pod on po.mpoid=pod.mpoid left outer join product_master pm on pod.productID=pm.pid
                    where po.mpoid>0 ";
        }

        if (Mpoid > 0)
        {
            query = query + " and PO.mpoid=" + Mpoid + "";
        }
        if (brid > 0)
        {
            query = query + " and (case when po.brid=0 then 2 else po.brid end )=" + brid + "";
        }
        DataTable table = objDUT.GetDataTable(query);

        return table;
    }

    public static DataTable GetInventoryDT(string Pname, string DateFrom, string DateTO, string StoreID)
    {
        DataUtility objDUT = new DataUtility();
        DataTable dt = new DataTable();
        int pid = 0;
        string[] fromdates, todates;
        if (StoreID == "")
        {
            StoreID = "0";
        }

        if (Pname != "")
        {
            pid = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_master where Pname='" + Pname + "' and Pactive=1").ToString());
            if (pid > 0)
            {
                pid = Convert.ToInt32(objDUT.GetScalar("select pid from product_master where Pname='" + Pname + "' and Pactive=1").ToString());
            }
        }

        string datefrom = "", dateto = "";
        if (DateFrom != "" && DateTO != "")
        {
            fromdates = DateFrom.Split('/', '-');
            todates = DateTO.Split('/', '-');
            datefrom = fromdates[2] + "/" + fromdates[1] + "/" + fromdates[0];
            dateto = todates[2] + "/" + todates[1] + "/" + todates[0];
        }
        try
        {
            SqlParameter[] arrParam = new SqlParameter[6];

            arrParam[0] = new SqlParameter("@BRID", SqlDbType.BigInt);
            arrParam[0].Value = Convert.ToInt64(StoreID);
            arrParam[1] = new SqlParameter("@pid", SqlDbType.BigInt);
            arrParam[1].Value = pid;

            arrParam[2] = new SqlParameter("@categoryid", SqlDbType.Int);
            arrParam[2].Value = 0;

            arrParam[3] = new SqlParameter("@Fromdate", SqlDbType.DateTime);
            arrParam[3].Value = datefrom;

            arrParam[4] = new SqlParameter("@todate", SqlDbType.DateTime);
            arrParam[4].Value = dateto;

            arrParam[5] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
            arrParam[5].Direction = ParameterDirection.Output;

            dt = objDUT.GetDataTableSP(arrParam, "Getinventoryfunctiondatebeetween");
        }
        catch
        { }

        return dt;
    }

    [WebMethod]
    public List<Kit> GetStorePointType(string BRID, string Type)
    {
        string query = string.Empty;
        List<Kit> kitList = new List<Kit>();
        try
        {
            if (Type != "All")
            {
                query = "Select BRID, BrName=BrName+' ('+BrCode+')'  from Branch_master where BrActive=1 and Franchisee='" + Type + "' order by BrName ";
            }
            else
            {
            }
            if (BRID != "0")
            {
                query += " and BRID='" + BRID + "'  ";
            }

            query += " order by brname";
            sdr = objDUT.GetDataReader(query);
            while (sdr.Read())
            {
                Kit kit = new Kit();
                kit.kID = Convert.ToInt32(sdr["BRID"]);
                kit.kitCode = sdr["BrName"].ToString();

                kitList.Add(kit);
            }
        }
        catch (Exception ex)
        {
        }
        return kitList;
    }

    public static DataTable GetCategory(int catID)
    {
        DataUtility objDUT = new DataUtility();
        DataTable dt = new DataTable();

        try
        {
            if (catID == 0)
            {
                dt = objDUT.GetDataTable("select CategoryID,categoryname from category where Active=1 order by  categoryname ");
            }
            else
            {
                dt = objDUT.GetDataTable("select CategoryID,categoryname from category where Active=1 and CategoryID=" + catID + "  order by  categoryname ");
            }
        }
        catch
        { }
        return dt;
    }

    public static DataTable GetStoreData(int BRID, int Franchisee, int ParentID)
    {
        string query = "";
        DataUtility objDUT = new DataUtility();
        DataTable dt = new DataTable();
        try
        {
            if (BRID == 0 && ParentID == 0 && Franchisee == 0)
            {
                query = "select  b.TIN, b.BRID,C.CID,S.SID, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=B.oCity, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.BrActive=1 and  b.Franchisee=" + Franchisee + " order by b.brname";
            }
            else
            {
                if (BRID == 0)
                {
                    // Franchisee == 10>> Franchisee and Branch List
                    if (ParentID > 0)
                    {
                        if (Franchisee == 10)
                        {
                            query = "select  b.TIN, b.BRID,C.CID,S.SID, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=B.oCity, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.BrActive=1 and   b.Franchisee in (1,0) and b.ParentID=" + ParentID + " ";
                        }
                        else
                        {
                            query = "select  b.TIN, b.BRID,C.CID,S.SID, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=B.oCity, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.BrActive=1 and  b.Franchisee=" + Franchisee + " and b.ParentID=" + ParentID + " ";
                        }
                    }
                    else
                    {
                        if (Franchisee == 10)
                        {
                            query = "select  b.TIN, b.BRID,C.CID,S.SID, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=B.oCity, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.BrActive=1  and  b.Franchisee in (1,0)  ";
                        }
                        else
                        {
                            query = "select  b.TIN, b.BRID,C.CID,S.SID, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=B.oCity, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.BrActive=1 and  b.Franchisee=" + Franchisee + " ";
                        }
                    }
                }
                else
                {
                    query = "select b.TIN,b.BRID,C.CID,S.SID, b.BrName,b.ContactPerson,b.BRAddress,b.PinCode,b.MobileNo,b.emailID,StateName=S.Statename,CountryName=C.CountryName,CityName=B.oCity, ActibeStatus=case when b.BrActive=1 then 'Actibe' else 'Deactibe' end,  b.BRActiVe from Branch_master b , Country C, State S where b.CID=C.CID and b.Sid=S.Sid and b.BrActive=1 and  b.Brid=" + BRID + " ";
                }
            }
            dt = objDUT.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
            }
        }
        catch
        {
        }
        return dt;
    }

    [WebMethod]
    public List<POTOOrderDetails> GetPOTODetails(int WHID, int MSS, int BRID, int Status, string DateFrom, string DateTO, string Querytype, int VID, string vInvoiceNo, string vInvoiceDate)
    {
        List<POTOOrderDetails> result = new List<POTOOrderDetails>();

        string[] fromdates, todates;

        string datefrom = "", dateto = "", vDate="";
        if (DateFrom != "" && DateTO != "")
        {
            //fromdates = DateFrom.Split('/');
            //todates = DateTO.Split('/');
            datefrom = Convert.ToDateTime(DateFrom).ToString("MM-dd-yyyy");// fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];

            //dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            //DateTime dttodate = Convert.ToDateTime(dateto).AddDays(1);
            dateto = Convert.ToDateTime(DateTO).ToString("MM-dd-yyyy");// dttodate.ToString();
        }
        
        if (vInvoiceDate != "" && vInvoiceDate != "undefined")
        {
            vDate = Convert.ToDateTime(vInvoiceDate).ToString("MM-dd-yyyy");
        }

        if (vInvoiceNo == "undefined")
        {
            vInvoiceNo = "";
        }
        string Query = "";
        if (Querytype == "GettempPOList")
        {
            Query = "select distinct po.VendorIVN, po.VendorIVNDate, po.PONumber, po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus, v.Vname as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',(select sum(red.qty) from purchase_order_details red where red.poid=po.poid) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b, vendor_master v, purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and v.VID=po.vid  AND po.VID>0 and po.transferto in (select brid from branch_master where franchisee in (2))";
            if (DateFrom != "" && DateTO != "")
            {
                Query = Query + " " + " and po.poGenerateddate between '" + datefrom + "' and  '" + dateto + "'";
            }
            if (WHID != 0)
            {
                Query = Query + " " + " and po.transferto = '" + WHID + "'";
            }
            if (VID != 0)
            {
                Query = Query + " " + " and v.vid = '" + VID + "'";
            }
            if (vDate != "")
            {
                Query = Query + " " + " and po.VendorIVNDate = '" + vDate + "'";
            }
            if (vInvoiceNo != "")
            {
                Query = Query + " " + " and po.VendorIVN = '" + vInvoiceNo + "'";
            }
        }
        if (Querytype == "GettempMSSPOList")
        {
            Query = "select distinct po.VendorIVN, po.VendorIVNDate, po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',isnull((select sum(red.qty) from purchase_order_details red where red.poid=po.poid),0) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid and b1.VID=po.vid  AND po.VID=0 and po.transferto in (select brid from branch_master where franchisee=3)";
            if (DateFrom != "" && DateTO != "")
            {
                Query = Query + " " + " and po.poGenerateddate between '" + datefrom + "' and  '" + dateto + "'";
            }
            if (WHID != 0)
            {
                Query = Query + " " + " and b1.brid = '" + WHID + "'";
            }
            if (MSS != 0)
            {
                Query = Query + " " + " and b.brid = '" + MSS + "'";
            }
        }
        if (Querytype == "GettempMSPPOList")
        {
            Query = "select distinct po.VendorIVN, po.VendorIVNDate, po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',isnull((select sum(red.qty) from purchase_order_details red where red.poid=po.poid),0) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND b1.VID=po.vid  AND po.VID=0 and po.transferto in (select brid from branch_master where franchisee=4)";
            if (DateFrom != "" && DateTO != "")
            {
                Query = Query + " " + " and po.poGenerateddate between '" + datefrom + "' and  '" + dateto + "'";
            }
            if (WHID != 0)
            {
                Query = Query + " " + " and b1.brid = '" + MSS + "'";
            }
            if (MSS != 0)
            {
                Query = Query + " " + " and b.brid = '" + BRID + "'";
            }
        }
        if (Querytype == "GettempDSPPOList")
        {
            Query = "select distinct po.VendorIVN, po.VendorIVNDate, po.PONumber ,po.poGenerateddate,po.poid,b.brname+'('+b.brcode+')' as 'BranchName',po.postatus,b1.brname+'('+b1.brcode+')' as 'warehousename',podate=Convert(varchar,po.podate,103),(select count(*) from purchase_order_details red where red.poid=po.poid)AS 'ItemQty',isnull((select sum(red.qty) from purchase_order_details red where red.poid=po.poid),0) as Qty,status=case when po.postatus=0 then 'New order' else o.sstatus end  from branch_master b,branch_master b1,   purchase_order po left outer join   orderstatus_master o on o.id=po.POstatus where po.transferto=b.brid and po.vid=0 and  po.transferfrom=b1.brid  AND b1.VID=po.vid  AND po.VID=0 and po.transferto in (select brid from branch_master where franchisee=1)";
            if (DateFrom != "" && DateTO != "")
            {
                Query = Query + " " + " and po.poGenerateddate between '" + datefrom + "' and  '" + dateto + "'";
            }
            if (WHID != 0)
            {
                Query = Query + " " + " and b1.brid = '" + WHID + "'";
            }
            if (MSS != 0)
            {
                Query = Query + " " + " and b.brid = '" + BRID + "'";
            }
        }
        Query = Query + " " + " order by po.poGenerateddate desc";
        sdr = objDUT.GetDataReader(Query);
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                POTOOrderDetails objPlist = new POTOOrderDetails();

                objPlist.Pcode = sdr["PONumber"].ToString();
                objPlist.Orderdate = Convert.ToDateTime(sdr["poGenerateddate"]);
                objPlist.CommodityName = sdr["warehousename"].ToString();
                objPlist.UnitName = sdr["branchname"].ToString();

                objPlist.QTY = Convert.ToInt32(sdr["Qty"].ToString());
                objPlist.Remark = sdr["ItemQty"].ToString();
                objPlist.FromName = sdr["Status"].ToString();
                objPlist.POID = Convert.ToInt64(sdr["poid"]);
                objPlist.TOName = sdr["poid"].ToString();
                objPlist.PID = Convert.ToInt64(sdr["poid"].ToString());
                objPlist.OstatusID = Convert.ToInt32(sdr["postatus"].ToString());
                objPlist.VendorIVN = sdr["VendorIVN"].ToString();
                string d = sdr["VendorIVNDate"].ToString();
                if (d!=null)
                    objPlist.VendorIVNDate = Convert.ToDateTime(d);
                else
                    objPlist.VendorIVNDate = Convert.ToDateTime("01-01-1900");

                result.Add(objPlist);
            }
        }

        return result;
    }

    // Store Account statement

    [WebMethod]
    public List<POTOOrderDetails> GetstatementDetails(int WHID, int MSS, int BRID, int Status, string DateFrom, string DateTO, string Querytype)
    {
        List<POTOOrderDetails> result = new List<POTOOrderDetails>();

        string[] fromdates, todates;

        string datefrom = "", dateto = "";
        if (DateFrom != "" && DateTO != "")
        {
            fromdates = DateFrom.Split('/');
            todates = DateTO.Split('/');
            datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];

            dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            DateTime dttodate = Convert.ToDateTime(dateto).AddDays(1);
            dateto = dttodate.ToString();
        }
        string Query = "";
        //if (Querytype == "GettempMSPPOList")
        // {
        Query = "select * from StoreAccountStatement where brid>0";
        //if (DateFrom != "" && DateTO != "")
        //{
        //    Query = Query + " " + " and po.poGenerateddate between '" + datefrom + "' and  '" + dateto + "'";
        //}
        if (WHID == 0 && MSS == 0 && BRID != 0)
        {
            Query = Query + "  and brid = '" + BRID + "'";
        }
        if (WHID != 0 && MSS == 0 && BRID == 0)
        {
            Query = Query + "and brid = '" + WHID + "'";
        }
        if (WHID == 0 && MSS != 0 && BRID == 0)
        {
            Query = Query + "and brid = '" + MSS + "'";
        }

        Query = Query + " order by brname desc";
        sdr = objDUT.GetDataReader(Query);
        if (sdr.HasRows)
        {
            while (sdr.Read())
            {
                POTOOrderDetails objPlist = new POTOOrderDetails();
                //  CreditValueMaster,BillingValuesMaster,CreditValueCurrent,BillingValuesCurrent
                // ,WorthValue,parentName,Franchiseee,BrName,contactperson,MobileNo,statename,cityname,TIN
                objPlist.Pcode = sdr["Franchiseee"].ToString();
                objPlist.pName = sdr["BrName"].ToString();
                objPlist.CommodityName = sdr["parentName"].ToString();
                objPlist.UnitName = sdr["contactperson"].ToString();

                objPlist.TOName = sdr["statename"].ToString();
                objPlist.Remark = sdr["cityname"].ToString();
                objPlist.FromName = sdr["MobileNo"].ToString();
                objPlist.pActive = Convert.ToInt32(sdr["BillingStatus"]);
                objPlist.TotalSP = Convert.ToDouble(sdr["CreditValueMaster"]);
                objPlist.TotalDCommission = Convert.ToDouble(sdr["BillingValuesMaster"]);
                objPlist.TotalDP = Convert.ToDouble(sdr["CreditValueCurrent"].ToString());
                objPlist.TotalME = Convert.ToDouble(sdr["BillingValuesCurrent"].ToString());
                objPlist.TotalMRP = Convert.ToDouble(sdr["WorthValue"].ToString());

                result.Add(objPlist);
            }
        }

        return result;
    }

    [WebMethod]
    public List<POTOOrderDetails> GetRetailSummary(string DateFrom, string DateTO, int MSSID, int DSPID, int MSPID, int NSPID, string Querytype, int SID)
    {
        List<POTOOrderDetails> result = new List<POTOOrderDetails>();

        string[] fromdates, todates;

        string datefrom = "", dateto = "";
        if (DateFrom != "" && DateTO != "")
        {
            fromdates = DateFrom.Split('/');
            todates = DateTO.Split('/');
            datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];

            dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            DateTime dttodate = Convert.ToDateTime(dateto).AddDays(1);
            dateto = dttodate.ToString();
        }
        SqlParameter[] arrParam = new SqlParameter[9];

        arrParam[0] = new SqlParameter("@MSSID", SqlDbType.BigInt);
        arrParam[0].Value = Convert.ToInt64(MSSID);
        arrParam[1] = new SqlParameter("@DSPID", SqlDbType.BigInt);
        arrParam[1].Value = Convert.ToInt64(DSPID);
        arrParam[2] = new SqlParameter("@MSPID", SqlDbType.BigInt);
        arrParam[2].Value = Convert.ToInt64(MSPID);
        arrParam[3] = new SqlParameter("@NSPID", SqlDbType.BigInt);
        arrParam[3].Value = Convert.ToInt64(NSPID);

        arrParam[4] = new SqlParameter("@FromDate", SqlDbType.DateTime);
        arrParam[4].Value = datefrom;

        arrParam[5] = new SqlParameter("@ToDate", SqlDbType.DateTime);
        arrParam[5].Value = dateto;

        arrParam[6] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        arrParam[6].Value = Querytype;

        arrParam[7] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        arrParam[7].Direction = ParameterDirection.Output;
        arrParam[8] = new SqlParameter("@SID", SqlDbType.Int);
        arrParam[8].Value = Convert.ToInt32(SID);

        DataTable dt = objDUT.GetDataTableSP(arrParam, "SP_RetailSummary");
        for (int i = 0; i < dt.Rows.Count; i++)
        {
            POTOOrderDetails objPlist = new POTOOrderDetails();
            objPlist.FromID = Convert.ToInt32(dt.Rows[i]["BRID"]);
            objPlist.pBarcode = dt.Rows[i]["StoreType"].ToString();
            objPlist.pName = dt.Rows[i]["StoreName"].ToString();
            objPlist.CommodityName = dt.Rows[i]["UnderName"].ToString();
            objPlist.UnitName = dt.Rows[i]["Statename"].ToString();
            objPlist.TOName = dt.Rows[i]["CityName"].ToString();
            objPlist.TotalDmargin = Convert.ToDouble(dt.Rows[i]["TotalDPBF"]);
            objPlist.TotalDCommission = Convert.ToDouble(dt.Rows[i]["TotalPurchase"]);
            objPlist.TotalMRP = Convert.ToDouble(dt.Rows[i]["TotalRetail"]);
            objPlist.TotalME = Convert.ToDouble(dt.Rows[i]["TotalRetailBV"]);
            objPlist.TotalDP = Convert.ToDouble(dt.Rows[i]["Balance"]);
            objPlist.TotalBV = Convert.ToDouble(dt.Rows[i]["CurrentBV"]);

            result.Add(objPlist);
        }
        return result;
    }

    [WebMethod]
    public List<statelist> getStateList(int CountryId)
    {
        sdr = null;
        string Query = null;
        List<statelist> sList = new List<statelist>();
        try
        {
            if (CountryId <= 0)
            {
                Query = @"select Sid,Statename,cid from State where  sActive=1 order by statename";
            }
            else
            {
                Query = @"select Sid,Statename,cid from State where cid='" + CountryId + "' and sActive=1 order by statename";
            }

            sdr = objDUT.GetDataReader(Query);
            while (sdr.Read())
            {
                statelist stItem = new statelist();
                stItem.cid = Convert.ToInt32(sdr["cid"].ToString());
                stItem.sid = Convert.ToInt32(sdr["sid"].ToString());
                stItem.Statename = sdr["Statename"].ToString();
                sList.Add(stItem);
            }
        }
        catch (Exception ex)
        {
        }

        return sList;
    }

    [WebMethod]
    public List<POTOOrderDetails> GetLedgerSummary(string DateFrom, string DateTO, int MSSID, int DSPID, int MSPID, int NSPID, string Querytype, int SID, Decimal CheckValue)
    {
        List<POTOOrderDetails> result = new List<POTOOrderDetails>();

        string[] fromdates, todates;

        string datefrom = "", dateto = "";
        if (DateFrom != "" && DateTO != "")
        {
            fromdates = DateFrom.Split('/');
            todates = DateTO.Split('/');
            datefrom = fromdates[1] + "/" + fromdates[0] + "/" + fromdates[2];

            dateto = todates[1] + "/" + todates[0] + "/" + todates[2];
            DateTime dttodate = Convert.ToDateTime(dateto).AddDays(1);
            dateto = dttodate.ToString();
        }
        SqlParameter[] arrParam = new SqlParameter[10];

        arrParam[0] = new SqlParameter("@MSSID", SqlDbType.BigInt);
        arrParam[0].Value = Convert.ToInt64(MSSID);
        arrParam[1] = new SqlParameter("@DSPID", SqlDbType.BigInt);
        arrParam[1].Value = Convert.ToInt64(DSPID);
        arrParam[2] = new SqlParameter("@MSPID", SqlDbType.BigInt);
        arrParam[2].Value = Convert.ToInt64(MSPID);
        arrParam[3] = new SqlParameter("@NSPID", SqlDbType.BigInt);
        arrParam[3].Value = Convert.ToInt64(NSPID);

        arrParam[4] = new SqlParameter("@FromDate", SqlDbType.DateTime);
        arrParam[4].Value = datefrom;

        arrParam[5] = new SqlParameter("@ToDate", SqlDbType.DateTime);
        arrParam[5].Value = dateto;

        arrParam[6] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        arrParam[6].Value = Querytype;

        arrParam[7] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        arrParam[7].Direction = ParameterDirection.Output;
        arrParam[8] = new SqlParameter("@SID", SqlDbType.Int);
        arrParam[8].Value = Convert.ToInt32(SID);

        arrParam[9] = new SqlParameter("@CheckValue", SqlDbType.Money);
        arrParam[9].Value = CheckValue;

        DataTable dt = objDUT.GetDataTableSP(arrParam, "SP_LedgerSummary");
        for (int i = 0; i < dt.Rows.Count; i++)
        {
            POTOOrderDetails objPlist = new POTOOrderDetails();
            objPlist.FromID = Convert.ToInt32(dt.Rows[i]["BRID"]);
            objPlist.pBarcode = dt.Rows[i]["StoreType"].ToString();
            objPlist.pName = dt.Rows[i]["StoreName"].ToString();
            objPlist.CommodityName = dt.Rows[i]["UnderName"].ToString();
            objPlist.UnitName = dt.Rows[i]["Statename"].ToString();
            objPlist.TOName = dt.Rows[i]["CityName"].ToString();
            objPlist.TotalDmargin = Convert.ToDouble(dt.Rows[i]["LedgerBF"]);
            objPlist.TotalDCommission = Convert.ToDouble(dt.Rows[i]["TotalReceived"]);
            objPlist.TotalMRP = Convert.ToDouble(dt.Rows[i]["TotalPurchased"]);
            objPlist.TotalME = Convert.ToDouble(dt.Rows[i]["TotalAvailableTotalLedgerBalance"]);
            objPlist.TotalDP = Convert.ToDouble(dt.Rows[i]["TotalLedgerBalance"]);
            objPlist.TotalBV = Convert.ToDouble(dt.Rows[i]["CurrentBV"]);

            result.Add(objPlist);
        }
        return result;
    }

    [WebMethod]
    public List<POTOOrderDetails> GetPDetailsReqOrder(string brID, string pName, string brcoDE, string SKUno, string MSUBRATE, string brIDStateID, string ComSUBID)
    {
        List<POTOOrderDetails> PList = new List<POTOOrderDetails>();
        try
        {
            int pid2 = 0;

            if (brcoDE != "")
            {
                string BARCODESub;

                int a = brcoDE.IndexOf('|');
                if (a > -1)
                {
                    BARCODESub = brcoDE.Substring(0, a - 0);
                    brcoDE = BARCODESub;
                }

                int countPname = Convert.ToInt32(objDUT.GetScalar("select count(*) from Store_Inventory_Master where BARCODE='" + brcoDE.Trim() + "'").ToString());
                if (countPname > 0)
                {
                    pid2 = Convert.ToInt32(objDUT.GetScalar("select top 1 pid from Store_Inventory_Master where BARCODE='" + brcoDE.Trim() + "'").ToString());
                }
            }
            else if (SKUno != "")
            {
                //string[] spSKUNO = SKUno.Split('|');
                string spSKUNO;

                int a = SKUno.IndexOf('|');
                if (a > -1)
                {
                    spSKUNO = SKUno.Substring(0, a - 0);
                    SKUno = spSKUNO;
                }
                int countPname = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_master where Pcode='" + SKUno.Trim() + "' and pActive=1").ToString());
                if (countPname > 0)
                {
                    pid2 = Convert.ToInt32(objDUT.GetScalar("select top 1 pid from product_master where Pcode='" + SKUno.Trim() + "' and pActive=1").ToString());
                }
            }
            else if (pName != "")
            {
                //string[] pName1 = pName.Split('|');
                //pName = pName1[0].Trim().ToString();

                string spPname;

                int a = pName.IndexOf('|');
                if (a > -1)
                {
                    spPname = pName.Substring(0, a - 0);
                    pName = spPname;
                }

                int countPname = Convert.ToInt32(objDUT.GetScalar("select count(*) from product_master where replace(pname,'''','@')='" + pName.Trim().Replace("'", "'") + "' and pActive=1").ToString());
                if (countPname > 0)
                {
                    pid2 = Convert.ToInt32(objDUT.GetScalar("select top 1 pid from product_master where replace(pname,'''','@')='" + pName.Trim().Replace("'", "'") + "' and pActive=1").ToString());
                }
            }
            DataUtility objDUT2 = new DataUtility();
            SqlParameter[] param = new SqlParameter[4];
            param[0] = new SqlParameter("@Brid", SqlDbType.Int);
            param[0].Value = brID;
            param[1] = new SqlParameter("@Pid", SqlDbType.Int);
            param[1].Value = pid2;
            param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
            param[2].Value = "";
            param[3] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
            param[3].Direction = ParameterDirection.Output;
            DataTable pdt2 = objDUT2.GetDataTableSP(param, "Sp_GetRequestDetails");

            if (pdt2.Rows.Count > 0)
            {
                POTOOrderDetails Pdata1 = new POTOOrderDetails();
                Pdata1.pName = pdt2.Rows[0]["pname"].ToString();
                Pdata1.Pcode = pdt2.Rows[0]["pcode"].ToString();
                Pdata1.pBarcode = pdt2.Rows[0]["barcode"].ToString();

                PList.Add(Pdata1);
                // Session["Pdata1"] = pdt2;
            }
        }
        catch (Exception ex)
        {
        }
        return PList;
    }

    public static DataTable GetDataPDetailsReqOrder(Int64 BRID, string QueryType, int PID, string ROID)
    {
        DataTable pdt2 = new DataTable();

        DataUtility objDUT2 = new DataUtility();
        SqlParameter[] param = new SqlParameter[5];
        param[0] = new SqlParameter("@Brid", SqlDbType.Int);
        param[0].Value = BRID;
        param[1] = new SqlParameter("@Pid", SqlDbType.Int);
        param[1].Value = PID;
        param[2] = new SqlParameter("@QueryType", SqlDbType.VarChar, 50);
        param[2].Value = QueryType;
        param[3] = new SqlParameter("@ROID", SqlDbType.VarChar, 50);
        param[3].Value = ROID;
        param[4] = new SqlParameter("@ResultQuantity", SqlDbType.Int);
        param[4].Direction = ParameterDirection.Output;
        pdt2 = objDUT2.GetDataTableSP(param, "Sp_GetRequestDetails");

        if (pdt2.Rows.Count > 0)
        {
        }
        return pdt2;
    }

    public static int Payment_Transaction(string Account, string TransType, Int64 PartyID, Decimal Amount, DateTime transDate, string PaymentMode, string BankName, string Refno, DateTime Refdate, string Descriptions, string TransBy, string TransIP, string transStatus, string Head, Int64 ATID, Int64 payBYID)
    {
        int Result = 0;
        try
        {
            DataUtility objData = new DataUtility();
            string spName = "Sp_Account_Transaction";
            SqlParameter[] parram = new SqlParameter[20];

            parram[0] = new SqlParameter("@Account", SqlDbType.VarChar, 50);
            parram[0].Value = Account;

            parram[1] = new SqlParameter("@TransType", SqlDbType.VarChar, 50);
            parram[1].Value = TransType;

            parram[2] = new SqlParameter("@PartyID", SqlDbType.BigInt);
            parram[2].Value = PartyID;

            parram[3] = new SqlParameter("@Amount", SqlDbType.Money);
            parram[3].Value = Amount;

            parram[4] = new SqlParameter("@transDate", SqlDbType.DateTime);
            parram[4].Value = transDate;

            parram[5] = new SqlParameter("@PaymentMode", SqlDbType.VarChar, 50);
            parram[5].Value = PaymentMode;

            parram[6] = new SqlParameter("@BankName", SqlDbType.VarChar, 100);
            parram[6].Value = BankName;

            parram[7] = new SqlParameter("@Refno", SqlDbType.VarChar, 50);
            parram[7].Value = Refno;

            parram[8] = new SqlParameter("@Refdate", SqlDbType.DateTime);
            parram[8].Value = Refdate;

            parram[9] = new SqlParameter("@CardType", SqlDbType.VarChar, 50);
            parram[9].Value = "";

            parram[10] = new SqlParameter("@CardNo", SqlDbType.VarChar, 50);
            parram[10].Value = "";

            parram[11] = new SqlParameter("@CvvNo", SqlDbType.VarChar, 50);
            parram[11].Value = "";

            parram[12] = new SqlParameter("@Descriptions", SqlDbType.VarChar, 500);
            parram[12].Value = Descriptions;

            parram[13] = new SqlParameter("@TransBy", SqlDbType.VarChar, 100);
            parram[13].Value = TransBy;

            parram[14] = new SqlParameter("@TransIP", SqlDbType.VarChar, 50);
            parram[14].Value = TransIP;

            parram[15] = new SqlParameter("@transStatus", SqlDbType.VarChar, 50);
            parram[15].Value = transStatus;

            parram[16] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            parram[16].Direction = ParameterDirection.Output;

            parram[17] = new SqlParameter("@Head", SqlDbType.VarChar, 50);
            parram[17].Value = Head;
            parram[18] = new SqlParameter("@ATID", SqlDbType.BigInt);
            parram[18].Value = ATID;

            parram[19] = new SqlParameter("@payBYID", SqlDbType.BigInt);
            parram[19].Value = payBYID;

            Result = objData.ExecuteSqlSP(parram, spName);
            if (Result > 0)
            {
                return Result;
            }
            if (Result == -2)
            {
                return Result;
            }
        }
        catch { }
        return Result;
    }

    //int ResultOut = ObjSeller.SaveRequestRO("INSERT", Convert.ToInt64(Session["BRID"]), ParentID, Convert.ToInt64(Session["BRID"]), 0, 0, dateformat(datetimeof), Convert.ToDecimal(ViewState["PayAmount"]), IPaddress.UserHostAddress, "Request Order From DSP Side", 0);
    public int SaveRequestRO(string type, string xmldocument, Int64 BRID, Int64 FromID, Int64 RequestFromID, Int64 POID, int RoStatus, DateTime RequireDate, decimal PayAount, string IPAddress, string Remark, Int64 ROID)
    {
        DataUtility Objud = new DataUtility();
        string spName = "Sp_RequestOrder";
        SqlParameter[] parram = new SqlParameter[12];

        parram[0] = new SqlParameter("@ProductXML", SqlDbType.VarChar, 8000);
        parram[0].Value = xmldocument;

        parram[1] = new SqlParameter("@type", SqlDbType.VarChar, 50);
        parram[1].Value = type;

        parram[2] = new SqlParameter("@BRID", SqlDbType.BigInt);
        parram[2].Value = BRID;

        parram[3] = new SqlParameter("@FromID", SqlDbType.BigInt);
        parram[3].Value = FromID;

        parram[4] = new SqlParameter("@RequestID", SqlDbType.BigInt);
        parram[4].Value = RequestFromID;

        parram[5] = new SqlParameter("@POID", SqlDbType.BigInt);
        parram[5].Value = POID;

        parram[6] = new SqlParameter("@ROStatus", SqlDbType.Int);
        parram[6].Value = RoStatus;

        parram[7] = new SqlParameter("@RequireDate", SqlDbType.DateTime);
        parram[7].Value = RequireDate;

        parram[8] = new SqlParameter("@PayAmount", SqlDbType.Money);
        parram[8].Value = PayAount;

        parram[9] = new SqlParameter("@IPAddress", SqlDbType.VarChar, 100);
        parram[9].Value = IPAddress;

        parram[10] = new SqlParameter("@ROID", SqlDbType.VarChar, 500);
        parram[10].Value = Remark;

        parram[10] = new SqlParameter("@ROID", SqlDbType.BigInt);
        parram[10].Value = ROID;

        parram[11] = new SqlParameter("@intResult", SqlDbType.Int, 4);
        parram[11].Direction = ParameterDirection.Output;

        int Result = Objud.ExecuteSqlSP(parram, spName);
        return Result;
    }

    public DataTable GetROList(Int64 FromID, Int64 RequestID, string Type, int ROStatus, DateTime FromDate, DateTime ToDate)
    {
        DataTable DTROLIST = new DataTable();
        DataUtility objUt = new DataUtility();
        string q = "select FROMName=BRF.BRNAME+' ('+BRF.BRCODE+')',TOName=BRT.BRNAME+' ('+BRT.BRCODE+')', RO.ROID, RO.EntryDate,RO.RequireDate,RO.Remark,RO.PONumber,RO.POID,RO.RONumber,RO.RequestID,RO.FromID,RO.ToID,RO.TotalItems,RO.TotalQty,RO.TotalDP,RO.TotalMRP,RO.TotalBV,RO.PayAmount,StatusText=case when RO.Status=0 then 'Pending' when RO.Status=2 then 'Rejected' else 'Approved' end from RequestOrder RO, Branch_master BRT, BRanch_master BRF  where BRF.BRID=RO.FromID and RO.ToID=BRT.BRID ";
        if (FromID > 0)
        {
            q = q + " and RO.FromID=" + FromID + "";
        }
        if (RequestID > 0)
        {
            q = q + " and RO.RequestID=" + RequestID + "";
        }
        if (FromDate.ToString() != "01-01-1900" && ToDate.ToString() != "01-01-1900")
        {
            q = q + " and RO.FromID=" + FromID + "";
        }
        //if (ROStatus>-1)
        //{
        //    q = q + " and RO.Status=" + ROStatus + "";
        //}
        if (Type == "DSPROLIST")
        {
            q = q + " and RO.RequestID in (select BRID FRom Branch_master where Franchisee=1 and BRactive=1)";
        }
        if (Type == "MSSROLIST")
        {
            q = q + " and RO.RequestID in (select BRID FRom Branch_master where Franchisee=3 and BRactive=1)";
        }
        if (Type == "MSPROLIST")
        {
            q = q + " and RO.RequestID in (select BRID FRom Branch_master where Franchisee=4 and BRactive=1)";
        }
        q = q + "order by RO.EntryDate desc";
        DTROLIST = objUt.GetDataTable(q);
        return DTROLIST;
    }

    [WebMethod]
    public List<catProduct_Master> bindproduct(string sepinid)
    {
        sdr = null;
        string Query = null;
        List<catProduct_Master> categorylist1 = new List<catProduct_Master>();

        Query = @"select pm.PName,c.categoryname, cp.isactive from product_master pm  join category c on pm.categoryid=c.categoryid  join category_product cp on pm.pid=cp.pid";

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        { //total_Quantity
            catProduct_Master ProductItem = new catProduct_Master();

            ProductItem.pName = sdr["pname"].ToString();

            ProductItem.pShoDesc = sdr["categoryname"].ToString();

            ProductItem.pCode = sdr["Isactive"].ToString();

            categorylist1.Add(ProductItem);
        }
        return categorylist1;
    }

    [WebMethod]
    public List<featre_master> BranchSalesReport(string fromdate, string todate)
    {
        sdr = null;
        string Query = null;
        List<featre_master> categorylist = new List<featre_master>();

        if (fromdate != "")
        {
            string[] a1 = fromdate.Split('/');

            fromdate = a1[1] + "/" + a1[0] + "/" + a1[2];
        }
        if (todate != "")
        {
            string[] a2 = todate.Split('/');

            todate = a2[1] + "/" + a2[0] + "/" + a2[2];
        }
        if(fromdate!="" && todate != "")
        {
            Query = @"select brcode,brname,totalamount=(select isnull(sum(totalamount),0) from product_order where brid=branch_master.brid and convert(date,orderdate,103) >='" + fromdate + "' and convert(date,orderdate,103) <='" + todate + "' and status=1) from branch_master where franchisee in(0,4)";
        }
        else
        {
            Query = @"select brcode,brname,totalamount=(select isnull(sum(totalamount),0) from product_order where brid=branch_master.brid and status=1) from branch_master where franchisee in(0,4)";
        }

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            featre_master categoryItem = new featre_master();
            categoryItem.categoryname = sdr["brname"].ToString();
            categoryItem.brandname = sdr["totalamount"].ToString();
            categorylist.Add(categoryItem);
        }
        return categorylist;
    }

    [WebMethod]
    public List<featre_master> ProductSalesReport(string fromdate, string todate)
    {
        sdr = null;
        string Query = null;
        List<featre_master> categorylist = new List<featre_master>();

        if (fromdate != "")
        {
            string[] a1 = fromdate.Split('/');

            fromdate = a1[1] + "/" + a1[0] + "/" + a1[2];
        }
        if (todate != "")
        {
            string[] a2 = todate.Split('/');

            todate = a2[1] + "/" + a2[0] + "/" + a2[2];
        }
        Query = @"Select Pm.pname,sum(POD.quantity) as soldqty,sum(pod.totalamount) as soldamnt from Product_master PM,product_order_details POD group by PM.pname,pm.pid,pod.productid having PM.pid=POD.productid order by sum(POD.quantity) desc";

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            featre_master categoryItem = new featre_master();
            categoryItem.categoryname = sdr["Pname"].ToString();
            categoryItem.brandname = sdr["soldamnt"].ToString();
            categoryItem.brandid = Convert.ToInt32(sdr["soldqty"]);
            categorylist.Add(categoryItem);
        }
        return categorylist;
    }
    [WebMethod]
    public List<featre_master> kitSalesReport(string fromdate, string todate)
    {
        sdr = null;
        string Query = null;
        List<featre_master> categorylist = new List<featre_master>();

        if (fromdate != "")
        {
            string[] a1 = fromdate.Split('/');

            fromdate = a1[1] + "/" + a1[0] + "/" + a1[2];
        }
        if (todate != "")
        {
            string[] a2 = todate.Split('/');

            todate = a2[1] + "/" + a2[0] + "/" + a2[2];
        }
        if(fromdate==""&& todate == "")
        {
            Query = @"select kitcode,kitprice,
                    purchaseqty=(select count(*) from epin_master where kid=kit_master.kid),
                    usedqty=(select count(*) from epin_master where kid=kit_master.kid and regno>0)
                    from kit_master where kitactive=1";
        }
        else
        {
            Query = @"select kitcode,kitprice,
                    purchaseqty=(select count(*) from epin_master where kid=kit_master.kid and convert(date,gdate,103) >='" + fromdate + @"' and convert(date,gdate,103) <='" + todate + @"'),
                    usedqty =(select count(*) from epin_master where kid=kit_master.kid and regno>0 and convert(date,gdate,103) >='" + fromdate + "' and convert(date,gdate,103) <='" + todate + @"')
                    from kit_master where kitactive=1";
        }
       

        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            featre_master categoryItem = new featre_master();
            categoryItem.categoryname = sdr["kitcode"].ToString();
            categoryItem.brandname = sdr["kitprice"].ToString();
            categoryItem.brandid = Convert.ToInt32(sdr["purchaseqty"]);
            categoryItem.categoryid = Convert.ToInt32(sdr["usedqty"]);
            categorylist.Add(categoryItem);
        }
        return categorylist;
    }


    [WebMethod]
    public List<featre_master> RankingReport(string fromdate, string todate, string type)
    {
        sdr = null;
        string Query = null;
        List<featre_master> categorylist = new List<featre_master>();

        if (fromdate != "")
        {
            string[] a1 = fromdate.Split('/');

            fromdate = a1[1] + "/" + a1[0] + "/" + a1[2];
        }
        if (todate != "")
        {
            string[] a2 = todate.Split('/');

            todate = a2[1] + "/" + a2[0] + "/" + a2[2];
        }
        if (type == "Earner")
        {
            if (fromdate == "" || todate == "")
                Query = @"select loginid,name,isnull(sum(total),0) as value from TopEarner where regno>1 group by loginid,name  order by sum(total) desc";
            else
                Query = @"select loginid,name,value=(select isnull(sum(T.total),0) from TopEarner T where T.regno>1 and T.loginid=topearner.loginid and convert(date,T.paydate,103) >='" + fromdate+"' and convert(date,T.paydate,103) <='"+todate+"') from TopEarner group by loginid,name order by value desc";  
        }
        else if (type == "Seller")
        {
            if (fromdate == "" || todate == "")
                Query = @"select loginid,name,isnull(sum(total),0) as value from TopSeller where regno>1 group by loginid,name  order by sum(total) desc";
            else
                Query = @"select loginid,name,value=(select isnull(sum(T.total),0) from TopSeller T where T.regno>1 and T.loginid=TopSeller.loginid and convert(date,T.sedate,103) >='" + fromdate + "' and convert(date,T.sedate,103) <='" + todate + "') from TopSeller group by loginid, name order by value desc";
        }
        else
        {
            if (fromdate == "" || todate == "")
                Query = @"select MM.regno,mm.loginid,mm.fname+' '+mm.lname as name,value=(select count(*) from member_master where introregno=MM.regno) from member_master MM where (select count(*) from member_master where introregno=MM.regno)>0 and mm.regno>1 order by value desc ";
            else
                Query = @"select MM.regno,mm.loginid,mm.fname+' '+mm.lname as name,value=(select count(*) from member_master where introregno=MM.regno and convert(date,mm.doc,103) >='" + fromdate + "' and convert(date,mm.doc,103) <='" + todate + "') from member_master MM where (select count(*) from member_master where introregno=MM.regno and convert(date,MM.DOC,103) >='" + fromdate + "' and convert(date,MM.DOC,103) <='" + todate + "')>0 and mm.regno>1 order by value desc ";
        }


        sdr = objDUT.GetDataReader(Query);
        while (sdr.Read())
        {
            featre_master categoryItem = new featre_master();
            categoryItem.categoryname = sdr["loginid"].ToString();
            categoryItem.brandname = sdr["name"].ToString();
            categoryItem.fcatname = sdr["value"].ToString();
            categorylist.Add(categoryItem);
        }
        return categorylist;
    }

    [WebMethod]
    public int ManageGST(vendordetails proParam)
    {

        SqlParameter[] param = new SqlParameter[7];
        param[0] = new SqlParameter("@gstid", SqlDbType.Int);
        param[0].Value = proParam.vid;
        param[1] = new SqlParameter("@intResult", SqlDbType.Int);
        param[1].Direction = ParameterDirection.Output;
        param[2] = new SqlParameter("@Querytype", SqlDbType.VarChar, 100);
        param[2].Value = proParam.Querytype;
        param[3] = new SqlParameter("@vname", SqlDbType.VarChar, 8000);
        param[3].Value = proParam.vname;
        param[4] = new SqlParameter("@status", SqlDbType.Int);
        param[4].Value = proParam.status;
        param[5] = new SqlParameter("@HSNCode", SqlDbType.VarChar, 100);
        param[5].Value = proParam.vCode;
        param[6] = new SqlParameter("@GSTRate", SqlDbType.VarChar, 100);
        param[6].Value = proParam.gst;

        int res = objDUT.ExecuteSqlSP(param, "sp_ManageGST");
        return res;
    }
}