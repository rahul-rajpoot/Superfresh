using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Diagnostics;

public partial class HO_editgeneraldetails : System.Web.UI.Page
{

    DataUtility objdut = new DataUtility();
    protected void Page_Load(object sender, EventArgs e)
    {


        if (!IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                int i = Convert.ToInt32(Request.QueryString[0]);
                fillbrand();
                HiddenField1.Value = i.ToString();
                bindcategory();
                // bindsubcategory();
                bindvalues(i);

            }
        }

    }

    protected void fillbrand()
    {
        string query = "select * from brand_master where active=1";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            ddlbrand.DataTextField = "brandname";
            ddlbrand.DataValueField = "brandid";
            ddlbrand.DataSource = dt;
            ddlbrand.DataBind();
            ListItem li = new ListItem("-Select Brand-", "0");
            ddlbrand.Items.Insert(0, li);
        }
        else
        {
            ListItem li = new ListItem("-Select Brand-", "0");
            ddlbrand.Items.Insert(0, li);
        }
    }
    protected void bindsubcategory(int cid)
    {
        string str = "select scatname,scid from subcategory where cid = " + cid + " and active <>0";
        DataTable dtt = objdut.GetDataTable(str);
        ddlsubcategory.Items.Clear();
        if (dtt.Rows.Count > 0)
        {
            ddlsubcategory.DataSource = dtt;
            ddlsubcategory.DataValueField = "scid";
            ddlsubcategory.DataTextField = "scatname";
            ddlsubcategory.DataBind();
            ddlsubcategory.Items.Insert(0, new ListItem("--Select--", "0"));
        }

        else
        {
            ddlsubcategory.Items.Insert(0, new ListItem("--Select--", "0"));
        }

    }
    protected void bindvalues(int pid)
    {

        string str = "select barcode1=isnull(barcode,'N/A'),  BarcodeImageURL=isnull(BarcodeImageURL,'N/A'),  UsedforCombo=isnull(UsedforCombo,0),pcat,pcode,subcat,pname,total_quantity,brandid,isnull(dp,0)as sellingprice,isnull(mrp,0) as mrp,isnull(BV,0) as BV,isnull(directdiscount,0) as discount, isnull(netprofit,0) as profit,isnull(actualcost,0) as purchaseprice,isnull(expenserate,0) as frieght,isnull(pdesc,'') as pdesc,isnull(shortdesc,0) as shortdesc,isnull(new_product,0) as new_product,isnull(featured,0) as featured,* from product_master where pid = " + pid + "";
        DataTable dtt = objdut.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            ddlcategory.SelectedValue = dtt.Rows[0]["pcat"].ToString();
            bindsubcategory(Convert.ToInt32(ddlcategory.SelectedValue));
            ddlsubcategory.SelectedValue = dtt.Rows[0]["subcat"].ToString();
            ddlbrand.SelectedValue = dtt.Rows[0]["brandid"].ToString();
            txtproductcode.Text = dtt.Rows[0]["pcode"].ToString();
            txtproductname.Text = dtt.Rows[0]["pname"].ToString();
            txtPDPCommission.Text = string.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["Dmargin"]));

            txtmax_qty.Text = dtt.Rows[0]["max_qty"].ToString();
            txtmin_qty.Text = dtt.Rows[0]["min_qty"].ToString();
            txtavr_qty.Text = dtt.Rows[0]["avr_qty"].ToString();
            txtreo_qty.Text = dtt.Rows[0]["reorder_qty"].ToString();

            txtpdpmaxqty.Text = dtt.Rows[0]["pdp_max_qty"].ToString();
            txtpdpminqty.Text = dtt.Rows[0]["pdp_min_qty"].ToString();
            txtpdpavgqty.Text = dtt.Rows[0]["pdp_avr_qty"].ToString();
            txtpdpreordrqty.Text = dtt.Rows[0]["pdp_reorder_qty"].ToString();

            //ddlbrand.SelectedValue = dtt.Rows[0]["brandid"].ToString();
            txtofferprice.Text = String.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["discount"].ToString()));
            int discount = Convert.ToInt32(dtt.Rows[0]["discount"]);
            // txtdiscount.Text = discount.ToString();
            //  txtsellingprice.Text = string.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["sellingprice"])).ToString();
            //  lblprofit.Text = string.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["profit"])).ToString();
            txtmrp.Text = string.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["mrp"])).ToString();
            //int fright = Convert.ToInt32(dtt.Rows[0]["frieght"]);
            //txtfreight.Text = fright.ToString();
            //txtpurchaseprice.Text = string.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["purchaseprice"])).ToString();
            txtdescription.Text = dtt.Rows[0]["shortdesc"].ToString();
            //   elm1.Text = dtt.Rows[0]["pdesc"].ToString();

            txtcompdiscount.Text = string.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["companydiscount"])).ToString();
            txtBV.Text = string.Format("{0:f}", Convert.ToDouble(dtt.Rows[0]["frieght"])).ToString();
            if (dtt.Rows[0]["new_product"].ToString() == "0")
            {
                chknewprod.Checked = false;
            }
            else
            {
                chknewprod.Checked = true;
            }

            if (Convert.ToBoolean(dtt.Rows[0]["pactive"].ToString()) == false)
            {
                rbtdeactive.Checked = true;

            }
            else
            {
                rbtactive.Checked = true;

            }
            if (dtt.Rows[0]["ExpiryBased"].ToString() == "0")
            {
                CheckExpirybase.Checked = false;
            }
            else
            {
                CheckExpirybase.Checked = true;
            }
            if (dtt.Rows[0]["featured"].ToString() == "0")
            {
                chkfeatured.Checked = false;
            }
            else
            {
                chkfeatured.Checked = true;
            }
            if (dtt.Rows[0]["UsedforCombo"].ToString() == "0")
            {
                Chkcombo.Checked = false;
            }
            else
            {
                Chkcombo.Checked = true;
            }

            if (dtt.Rows[0]["barcode1"].ToString() == "N/A")
            {
                lblbarcode.Text = CurrentInventory.getBARCODE(1).ToString();
                //Button2.Visible = true;
            }
            else
            {
                Image1.ImageUrl = dtt.Rows[0]["BarcodeImageURL"].ToString();
                ViewState["BarcodeImagePath"] = dtt.Rows[0]["BarcodeImageURL"].ToString();
                lblbarcode.Text = dtt.Rows[0]["barcode1"].ToString();
                hperlkprintbarcode.Visible = true;
                hperlkprintbarcode.NavigateUrl = "printBARCODE.aspx?id=" + pid;
                radioBARCODEtype.Visible = false;
            }

        }

    }

    //protected void txtsellingprice_SelectedIndexChanged(object sender, EventArgs e)
    //{

    //    double sellingprice = Convert.ToDouble(txtsellingprice.Text);
    //    double purchaseprice = Convert.ToDouble(txtpurchaseprice.Text);
    //    lblprofit.Text = (sellingprice - purchaseprice).ToString();
    //}

    protected void bindcategory()
    {
        string str = "select * from category where active <>0";
        DataTable dtt = objdut.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            ddlcategory.DataSource = dtt;
            ddlcategory.DataValueField = "categoryid";
            ddlcategory.DataTextField = "categoryname";
            ddlcategory.DataBind();
            ddlcategory.Items.Insert(0, new ListItem("--Select--", "0"));

        }
    }


    protected void bindsubcategory()
    {
        string str = "select * from subcategory where active <>0";
        DataTable dtt = objdut.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            ddlsubcategory.DataSource = dtt;
            ddlsubcategory.DataValueField = "scid";
            ddlsubcategory.DataTextField = "scatname";
            ddlsubcategory.DataBind();
            ddlsubcategory.Items.Insert(0, new ListItem("--Select--", "0"));
        }
    }



    protected bool IsNumeric(string sText)
    {
        string ValidChars = "0123456789";
        bool IsNumber = true;
        string Char = "";


        for (int i = 0; i < sText.Length && IsNumber == true; i++)
        {
            Char = sText.Substring(i, 1);
            if (ValidChars.IndexOf(Char) == -1)
            {
                IsNumber = false;
            }
        }

        return IsNumber;

    }

    protected void btnpdate_Click(object sender, ImageClickEventArgs e)
    {
        if (ddlcategory.SelectedIndex == 0)
        {
            lblmsg.Text = "Select the category";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;

        }

        if (txtproductcode.Text == "")
        {
            lblmsg.Text = "Enter the productcode";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (txtPDPCommission.Text == "")
        {
            lblmsg.Text = "Enter the PDP Commission !";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        else
        {
            double dpdcm = Convert.ToDouble(txtPDPCommission.Text);
            if (dpdcm > 100)
            {
                lblmsg.Text = "PDP Commission less than or equal to 100 %";
                lblmsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

        }
        if (txtcompdiscount.Text != "")
        {
            if (Convert.ToDecimal(txtcompdiscount.Text) > 10)
            {
                lblmsg.Text = "Company Discount should not be greater than 10% ";
                lblmsg.ForeColor = System.Drawing.Color.Red;
                lblmsg.Focus();
                txtcompdiscount.Text = "10";
                txtcompdiscount.Focus();
                return;
            }
        }

        if (ViewState["BarcodeImagePath"] == null)
        {
            lblmessage.Text = "Generate BARCODE!";
            lblmsg.Text = "Generate BARCODE!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            lblmsg.Focus();
            return;
        }

        //if (txtpurchaseprice.Text == "")
        //{
        //    lblmsg.Text = "Enter purchase price";
        //    lblmsg.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}


        //if (txtfreight.Text == "")
        //{
        //    lblmsg.Text = "Enter freight";
        //    lblmsg.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}


        if (txtmrp.Text == "")
        {
            lblmsg.Text = "Enter MRP";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (Convert.ToDecimal(txtofferprice.Text) >= 100)
        {
            lblmsg.Text = "Offer Discount should not be greater & equal than 100% ";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            lblmsg.Focus();
            txtofferprice.Focus();
            return;
        }

        if (txtmax_qty.Text == "")
        {
            lblmsg.Text = "Please Enter Warehouse Max Quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (txtmin_qty.Text == "")
        {
            lblmsg.Text = "Please Enter Warehouse Min Quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (txtavr_qty.Text == "")
        {
            lblmsg.Text = "Please Enter Warehouse Avg Quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (txtreo_qty.Text == "")
        {
            lblmsg.Text = "Please Enter Warehouse Reorder Quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (Convert.ToDecimal(txtmax_qty.Text.Trim()) <= Convert.ToDecimal(txtmin_qty.Text.Trim()))
        {
            lblmsg.Text = "Minimum quantity should be less then maximum quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (Convert.ToDecimal(txtmax_qty.Text.Trim()) <= Convert.ToDecimal(txtavr_qty.Text.Trim()))
        {
            lblmsg.Text = "Average quantity should be less then maximum quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (Convert.ToDecimal(txtmax_qty.Text.Trim()) <= Convert.ToDecimal(txtreo_qty.Text.Trim()))
        {
            lblmsg.Text = "Re-Order quantity should be less then maximum quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }


        // For PDP

        if (txtpdpmaxqty.Text == "")
        {
            lblmsg.Text = "Please Enter PDP Max Quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (txtpdpminqty.Text == "")
        {
            lblmsg.Text = "Please Enter PDP Min Quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }


        if (txtpdpavgqty.Text == "")
        {
            lblmsg.Text = "Please Enter PDP Avg Quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (txtpdpreordrqty.Text == "")
        {
            lblmsg.Text = "Please Enter PDP Reorder Quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (Convert.ToDecimal(txtpdpmaxqty.Text.Trim()) <= Convert.ToDecimal(txtpdpminqty.Text.Trim()))
        {
            lblmsg.Text = "Minimum quantity should be less then maximum quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (Convert.ToDecimal(txtpdpmaxqty.Text.Trim()) <= Convert.ToDecimal(txtpdpavgqty.Text.Trim()))
        {
            lblmsg.Text = "Average quantity should be less then maximum quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (Convert.ToDecimal(txtpdpmaxqty.Text.Trim()) <= Convert.ToDecimal(txtpdpreordrqty.Text.Trim()))
        {
            lblmsg.Text = "Re-Order quantity should be less then maximum quantity !!";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }



        //if (txtdiscount.Text == "")
        //{
        //    lblmsg.Text = "Enter Discount";
        //    lblmsg.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}


        //if (txtsellingprice.Text == "")
        //{
        //    lblmsg.Text = "Enter Selling price";
        //    lblmsg.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}

        SqlParameter[] arrParam = new SqlParameter[36];
        arrParam[0] = new SqlParameter("@catid", SqlDbType.Int);
        arrParam[0].Value = Convert.ToInt32(ddlcategory.SelectedValue);
        arrParam[1] = new SqlParameter("@subcatid", SqlDbType.Int);
        arrParam[1].Value = Convert.ToInt32(ddlsubcategory.SelectedValue);
        arrParam[2] = new SqlParameter("@productcode", SqlDbType.VarChar, 200);
        arrParam[2].Value = txtproductcode.Text.ToUpper().Trim().ToString();
        arrParam[3] = new SqlParameter("@productname", SqlDbType.VarChar, 200);
        arrParam[3].Value = txtproductname.Text.ToString();
        arrParam[4] = new SqlParameter("@purchaseprice", SqlDbType.Money);
        arrParam[4].Value = 0;
        arrParam[5] = new SqlParameter("@frieght", SqlDbType.Decimal);
        arrParam[5].Value = 0;

        arrParam[6] = new SqlParameter("@mrp", SqlDbType.Money);
        arrParam[6].Value = Convert.ToDouble(txtmrp.Text);

        arrParam[7] = new SqlParameter("@discount", SqlDbType.Decimal);
        arrParam[7].Value = Convert.ToDecimal(txtofferprice.Text.Trim());

        arrParam[8] = new SqlParameter("@sellingprice", SqlDbType.Money);
        arrParam[8].Value = 0;

        arrParam[9] = new SqlParameter("@profit", SqlDbType.Money);
        arrParam[9].Value = 0;

        arrParam[10] = new SqlParameter("@querytype", SqlDbType.VarChar);
        arrParam[10].Value = "update";

        arrParam[11] = new SqlParameter("@quantity", SqlDbType.BigInt);
        arrParam[11].Value = 0;

        arrParam[12] = new SqlParameter("@brandid", SqlDbType.Int);
        arrParam[12].Value = Convert.ToInt32(ddlbrand.SelectedValue);

        arrParam[13] = new SqlParameter("@pid", SqlDbType.Int);
        arrParam[13].Value = Convert.ToInt32(HiddenField1.Value);

        arrParam[14] = new SqlParameter("@shortdes", SqlDbType.VarChar, 150);
        arrParam[14].Value = txtdescription.Text;

        arrParam[15] = new SqlParameter("@detaildes", SqlDbType.VarChar, 1000);
        arrParam[15].Value = "";

        arrParam[16] = new SqlParameter("@newprod", SqlDbType.VarChar, 20);
        if (chknewprod.Checked)
        {
            arrParam[16].Value = 1;
        }
        else
        {
            arrParam[16].Value = 0;
        }

        arrParam[17] = new SqlParameter("@featured", SqlDbType.VarChar, 150);
        if (chkfeatured.Checked)
        {
            arrParam[17].Value = 1;
        }
        else
        {
            arrParam[17].Value = 0;
        }

        arrParam[18] = new SqlParameter("@slid", SqlDbType.BigInt);
        arrParam[18].Value = 0;

        arrParam[19] = new SqlParameter("@companydiscount", SqlDbType.Money);
        arrParam[19].Value = Convert.ToDouble(txtcompdiscount.Text);

        arrParam[20] = new SqlParameter("@intresult", SqlDbType.Int);
        arrParam[20].Direction = ParameterDirection.Output;


        arrParam[21] = new SqlParameter("@min_qty", SqlDbType.Int);
        arrParam[21].Value = Convert.ToInt32(txtmin_qty.Text.Trim());
        arrParam[22] = new SqlParameter("@avr_qty", SqlDbType.Int);
        arrParam[22].Value = Convert.ToInt32(txtavr_qty.Text.Trim());
        arrParam[23] = new SqlParameter("@reorder_qty", SqlDbType.Int);
        arrParam[23].Value = Convert.ToInt32(txtreo_qty.Text.Trim());
        arrParam[24] = new SqlParameter("@max_qty", SqlDbType.Int);
        arrParam[24].Value = Convert.ToInt32(txtmax_qty.Text.Trim());
        arrParam[25] = new SqlParameter("@BV", SqlDbType.Money);
        arrParam[25].Value = Convert.ToDouble(txtBV.Text);
        arrParam[26] = new SqlParameter("@ascombo", SqlDbType.SmallInt);
        if (Chkcombo.Checked == true)
        {
            arrParam[26].Value = 1;
        }
        else
        {
            arrParam[26].Value = 0;
        }
        arrParam[27] = new SqlParameter("@PDPCommission", SqlDbType.Money);
        arrParam[27].Value = Convert.ToDouble(txtPDPCommission.Text);
        arrParam[28] = new SqlParameter("@activestatus", SqlDbType.SmallInt);
        if (rbtactive.Checked)
        {
            arrParam[28].Value = 1;
        }
        if (rbtdeactive.Checked)
        {
            arrParam[28].Value = 0;
        }
        arrParam[29] = new SqlParameter("@PDP_min_qty", SqlDbType.Int);
        arrParam[29].Value = Convert.ToInt32(txtpdpminqty.Text.Trim());
        arrParam[30] = new SqlParameter("@PDP_avr_qty", SqlDbType.Int);
        arrParam[30].Value = Convert.ToInt32(txtpdpavgqty.Text.Trim());
        arrParam[31] = new SqlParameter("@PDP_reorder_qty", SqlDbType.Int);
        arrParam[31].Value = Convert.ToInt32(txtpdpreordrqty.Text.Trim());
        arrParam[32] = new SqlParameter("@PDP_max_qty", SqlDbType.Int);
        arrParam[32].Value = Convert.ToInt32(txtpdpmaxqty.Text.Trim());
        arrParam[33] = new SqlParameter("@BARCODE", SqlDbType.VarChar, 20);
        arrParam[33].Value = txtbarcode.Text.Trim();
        arrParam[34] = new SqlParameter("@BarcodeImageURL", SqlDbType.VarChar, 100);
        arrParam[34].Value = ViewState["BarcodeImagePath"].ToString();
        arrParam[35] = new SqlParameter("@Expirybased", SqlDbType.Int);
        if (CheckExpirybase.Checked == true)
        {
            arrParam[35].Value = 1;
        }
        else
        {
            arrParam[35].Value = 1;
        }
        int result = objdut.ExecuteSqlSP(arrParam, "addgeneraldetails");

        if (result == 1)
        {
            lblmsg.Text = "Record Sucessfully Updated";
            lblmsg.ForeColor = System.Drawing.Color.Green;
            hperlkprintbarcode.Visible = true;
            hperlkprintbarcode.NavigateUrl = "printBARCODE.aspx?id=" + HiddenField1.Value;
        }

        else
        {
            lblmsg.Text = "There is some problem try after some time";
            lblmsg.ForeColor = System.Drawing.Color.Red;
            return;
        }
    }
    protected void txtcompdiscount_TextChanged(object sender, EventArgs e)
    {
        if (txtcompdiscount.Text != "")
        {
            if (Convert.ToDecimal(txtcompdiscount.Text) > 10)
            {
                lblmsg.Text = "Company Discount should not be greater than 10% ";
                lblmsg.ForeColor = System.Drawing.Color.Red;
                lblmsg.Focus();
                txtcompdiscount.Text = "10";
                txtcompdiscount.Focus();
                return;
            }
        }
    }

    protected void txtpurchaseprice_TextChanged(object sender, EventArgs e)
    {
        //double sellingprice = Convert.ToDouble(txtsellingprice.Text);
        //double purchaseprice = Convert.ToDouble(txtpurchaseprice.Text);
        //lblprofit.Text = (sellingprice - purchaseprice).ToString();
    }
    protected void txtmrp_TextChanged(object sender, EventArgs e)
    {
        //if (txtcompdiscount.Text == "")
        //{
        //    lblmsg.Text = "Please Enter Company Discount.";
        //    lblmsg.Focus();
        //    lblmsg.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}
        //if (Convert.ToDecimal(txtcompdiscount.Text) > Convert.ToDecimal(txtdiscount.Text))
        //{
        //    lblmsg.Text = "Company Discount should not be greater than Seller discount.";
        //    lblmsg.ForeColor = System.Drawing.Color.Red;
        //    lblmsg.Focus();
        //    return;
        //}
        //if (txtmrp.Text == "")
        //{
        //    lblmsg.Text = "Please Enter mrp.";
        //    lblmsg.Focus();
        //    return;
        //}
        //double mrp = Convert.ToDouble(txtmrp.Text);
        //double discout = Convert.ToDouble(txtcompdiscount.Text);

        //double totalmrp = (mrp * discout) / 100;
        //double totalsellingprice = mrp - totalmrp;
        //txtsellingprice.Text = string.Format("{0:f}", totalsellingprice).ToString();
        //lblprofit.Text = string.Format("{0:f}", Convert.ToDouble(Convert.ToDouble(txtsellingprice.Text) - Convert.ToDouble(txtpurchaseprice.Text)));
    }
    protected void txtdiscount_TextChanged(object sender, EventArgs e)
    {
        //    if (txtcompdiscount.Text == "")
        //    {
        //        lblmsg.Text = "Please Enter Company Discount.";
        //        lblmsg.Focus();
        //        lblmsg.ForeColor = System.Drawing.Color.Red;
        //        return;
        //    }
        //    if (Convert.ToDecimal(txtcompdiscount.Text) > Convert.ToDecimal(txtdiscount.Text))
        //    {
        //        lblmsg.Text = "Company Discount should not be greater than Seller discount.";
        //        lblmsg.ForeColor = System.Drawing.Color.Red;
        //        lblmsg.Focus();
        //        return;
        //    }
        //    if (txtmrp.Text == "")
        //    {
        //        lblmsg.Text = "Please Enter mrp.";
        //        lblmsg.Focus();
        //        return;
        //    }
        //    double mrp = Convert.ToDouble(txtmrp.Text);
        //    double discout = Convert.ToDouble(txtcompdiscount.Text);

        //    double totalmrp = (mrp * discout) / 100;
        //    double totalsellingprice = mrp - totalmrp;
        //    txtsellingprice.Text = string.Format("{0:f}", totalsellingprice).ToString();
        //    lblprofit.Text = string.Format("{0:f}", Convert.ToDouble(Convert.ToDouble(txtsellingprice.Text) - Convert.ToDouble(txtpurchaseprice.Text)));
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        if (radioBARCODEtype.SelectedValue == "0")
        {
            int countalready = Convert.ToInt32(objdut.GetScalar("select Count(*) from product_master where BARCODE='" + txtbarcode.Text.Trim() + "'").ToString());
            if (countalready > 0)
            {
                lblmessage.Text = "BARCODE is already exits!";
                txtbarcode.Focus();
                return;
            }
            if (File.Exists(Server.MapPath("Barcode.txt")))
            {
                File.Delete(Server.MapPath("BarCode.txt"));
            }
            //File.Create(Server.MapPath("BarCode.txt"));
            File.WriteAllText(Server.MapPath("BarCode.txt"), txtbarcode.Text.ToUpper().Trim());

            Process.Start(Server.MapPath("BarCodeGenerate.exe"));

            Image1.ImageUrl = "images/" + txtbarcode.Text.ToUpper().Trim() + ".png";
            ViewState["BarcodeImagePath"] = Image1.ImageUrl.ToString();
            txtbarcode.Visible = false;
           
        }
        else
        {
            if (File.Exists(Server.MapPath("Barcode.txt")))
            {
                File.Delete(Server.MapPath("BarCode.txt"));
            }
            //File.Create(Server.MapPath("BarCode.txt"));
            File.WriteAllText(Server.MapPath("BarCode.txt"), txtbarcode.Text.ToUpper().Trim());

            Process.Start(Server.MapPath("BarCodeGenerate.exe"));

            Image1.ImageUrl = "images/" + txtbarcode.Text.ToUpper().Trim() + ".png";
            ViewState["BarcodeImagePath"] = Image1.ImageUrl.ToString();
            lblbarcode.Visible = false;
            Button2.Visible = false;
        }
        Button2.Visible = false;
    }


    protected void radioBARCODEtype_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (radioBARCODEtype.SelectedValue == "0")
        {
            txtbarcode.Text = "";
            txtbarcode.Visible = true;
            txtbarcode.Enabled = true;
        }
        else
        {
            txtbarcode.Visible = true;
            txtbarcode.Text = lblbarcode.Text;
            txtbarcode.Enabled = false;
            lblbarcode.Visible = false;
        }
       // Button2.Visible = true; 
        //radioBARCODEtype.Visible = false;
    }
}