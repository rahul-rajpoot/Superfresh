using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI.HtmlControls;
using Shopping;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Net;
using System.IO;
using System.Net.Mail;
using System.Reflection;
using System.Globalization;
using System.Collections.Specialized;


public partial class BOA_AutoShipProductList : System.Web.UI.Page
{
    CurrentBalance objbalance = new CurrentBalance();
    CompanySettings comSettings;
    DataUtility objDUT = new DataUtility();
    productSave objproductsave = new productSave();
    DataTable tempTableDoc = new DataTable();
    List<Product> productList1 = new List<Product>();
    int catalogid;
    int comboid;
    int categoryid;
    long lngRegNo = 0;
    DataTable dt;
    DataTable dt1;
    decimal totalamout = 0;
    string dobdt;
    DateTime Test;
    int ResponseCode = 1; string DateCreated; long PaymentID = 5880;
    string MerchantRefNo = "1200", Mode, BillingName, BillingAddress, BillingCity, BillingState, BillingPostalCode, BillingCountry, BillingPhone, BillingEmail, DeliveryName, DeliveryAddress, DeliveryCity, DeliveryState, DeliveryPostalCode, DeliveryCountry, DeliveryPhone, Description, IsFlagged, TransactionID, PaymentMethod, queryType;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["MaxReg"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        if (!this.IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                if (Request.QueryString["CID"] != null)
                {
                    hf1.Value = "0";
                    comboid = Convert.ToInt32(Request.QueryString[0]);
                    ViewState["Comboid"] = comboid.ToString();
                    Session["Combodata"] = null;
                    ViewState["catalogid"] = 0;
                    bindcombo(comboid);
                }
                else
                {
                    Response.Redirect("Sell2.aspx");
                }
            }
            else
            {
                catalogid = 0;
                ViewState["catalogid"] = catalogid.ToString();
                Response.Redirect("Login.aspx");
            }
            ViewState["name"] = objDUT.GetScalar("select isnull(title,'')+ ' '+ fname +' ' +isnull(lname,'') as name from  member_master where regno=" + Session["MaxReg"] + "").ToString();
            txtlabelshow.Visible = true;
        }
        dt1 = new DataTable();
        dt1.Columns.Add("catalogid", typeof(int));
        dt1.Columns.Add("categoryid", typeof(int));
        dt1.Columns.Add("quantity", typeof(int));
        dt1.Columns.Add("mrp", typeof(Double));
        dt1.Columns.Add("amount", typeof(Double));
        dt1.Columns.Add("bv", typeof(Double));
    }
    protected void bindcombo(int comboid)
    {

        Session["Combodata"] = null;

        DataTable dtCombo = objDUT.GetDataTable("select name,mrp,me,bv,combo_image,description from combo_master where coid='" + comboid + "'");
        if (dtCombo.Rows.Count > 0)
        {
            lblProductname.Text = dtCombo.Rows[0]["name"].ToString();
            bindcategory();
            ddlcategory.SelectedValue = comboid.ToString();
            bindtotalbv();
            showtable();
            bindbv();
            txtamount.Text = String.Format("{0:f}", Convert.ToDouble(dtCombo.Rows[0]["mrp"].ToString()));
            double me = Convert.ToDouble(dtCombo.Rows[0]["me"].ToString());
            Label3.Text = String.Format("{0:f}", Convert.ToDouble(dtCombo.Rows[0]["bv"].ToString()));
            ViewState["ComboBV"] = Convert.ToDouble(dtCombo.Rows[0]["bv"].ToString());
            txtamount.Enabled = false;
            imglogo.ImageUrl = dtCombo.Rows[0]["combo_image"].ToString();
            lblcombodesc.Text = dtCombo.Rows[0]["description"].ToString();
        }
    }
    protected void bindbv()
    {
        String str = "select coid,name,isnull(mrp,0) as price,isnull(BV,0) as BBV,combo_image,description from combo_master where isactive=1 and coid='" + ViewState["Comboid"].ToString() + "'";
        DataTable dt = objDUT.GetDataTable(str);
        if (dt.Rows.Count > 0)
        {
            DataList1.DataSource = dt;
            DataList1.DataBind();
        }
        else
        {
            DataList1.DataSource = null;
            DataList1.DataBind();
        }
    }
    protected void bindtotalbv()
    {
        if (ViewState["Comboid"] != "0")
        {
            DataTable COMBODT = objDUT.GetDataTable("select cd.*,c.catalogname,ct.categoryname from combo_details cd,catalog c,category ct where cd.catalogid=c.catalogid and cd.categoryid=ct.categoryid and cd.coid=" + ViewState["Comboid"] + " order by cd.codid");
            if (COMBODT.Rows.Count > 0)
            {
                for (int i = 0; i < COMBODT.Rows.Count; i++)
                {
                    DataTable dtcat = objDUT.GetDataTable("select mrp=isnull(dinomation,0),qty=isnull(qtyinstock,0),qtyinstock from product_master pm where pm.catalogid=" + COMBODT.Rows[i]["Catalogid"].ToString() + " and pm.categoryid=" + COMBODT.Rows[i]["Categoryid"].ToString() + " and isnull(pm.qtyinstock,0)>0 order by dinomation desc");
                    if (dtcat.Rows.Count > 0)
                    {
                        if (Convert.ToInt32(objDUT.GetScalar("select isnull(vouchertype,0) from catalog where catalogid=" + COMBODT.Rows[i]["Catalogid"].ToString() + "")) == 2)
                        {
                            if (i == 0)
                            {
                                GridView2.DataSource = dtcat;
                                GridView2.DataBind();
                                GridView2.Visible = true;
                                hr1.Visible = true;
                                catalog1.Text = COMBODT.Rows[i]["catalogname"].ToString() + " (" + COMBODT.Rows[i]["categoryname"].ToString() + "): " + Session["CurrencySymbol"] + "" + string.Format("{0:f}", COMBODT.Rows[i]["MRP"]);
                                foreach (GridViewRow dr in GridView2.Rows)
                                {
                                    Label lblamount = (Label)dr.FindControl("lblamount");
                                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                                    txtqty.Enabled = false;
                                    if (Convert.ToDouble(dtcat.Rows[0]["qtyinstock"]) < Convert.ToDouble(COMBODT.Rows[i]["MRP"].ToString()))
                                    {
                                        txtqty.Text = string.Format("{0:0}", Convert.ToDouble(COMBODT.Rows[i]["MRP"].ToString()));
                                        lblamount.Text = "Qty. Out Of Stock !!";
                                        dr.BackColor = System.Drawing.Color.LightPink;
                                        Button1.Enabled = false;
                                        return;
                                    }
                                    else
                                    {
                                        txtqty.Text = string.Format("{0:0}", Convert.ToInt32(COMBODT.Rows[i]["MRP"]));
                                        lblamount.Text = string.Format("{0:0}", Convert.ToInt32(COMBODT.Rows[i]["MRP"]));
                                    }
                                }
                            }
                        }
                        else
                        {
                            if (i == 0)
                            {
                                GridView2.DataSource = dtcat;
                                GridView2.DataBind();
                                GridView2.Visible = true;
                                hr1.Visible = true;
                                catalog1.Text = COMBODT.Rows[i]["catalogname"].ToString() + " (" + COMBODT.Rows[i]["categoryname"].ToString() + "): " + Session["CurrencySymbol"] + "" + string.Format("{0:f}", COMBODT.Rows[i]["MRP"]);

                            }
                        }
                        if (Convert.ToInt32(objDUT.GetScalar("select isnull(vouchertype,0) from catalog where catalogid=" + COMBODT.Rows[i]["Catalogid"].ToString() + "")) == 2)
                        {
                            if (i == 1)
                            {
                                GridView3.DataSource = dtcat;
                                GridView3.DataBind();
                                GridView3.Visible = true;
                                hr2.Visible = true;
                                catalog2.Text = COMBODT.Rows[i]["catalogname"].ToString() + " (" + COMBODT.Rows[i]["categoryname"].ToString() + "): " + Session["CurrencySymbol"] + "" + string.Format("{0:f}", COMBODT.Rows[i]["MRP"]);
                                foreach (GridViewRow dr in GridView3.Rows)
                                {
                                    Label lblamount = (Label)dr.FindControl("lblamount");
                                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                                    txtqty.Enabled = false;
                                    if (Convert.ToDouble(dtcat.Rows[0]["qtyinstock"]) < Convert.ToDouble(COMBODT.Rows[i]["MRP"].ToString()))
                                    {
                                        txtqty.Text = string.Format("{0:0}", Convert.ToDouble(COMBODT.Rows[i]["MRP"].ToString()));
                                        lblamount.Text = "Qty. Out Of Stock !!" + dtcat.Rows[0]["qtyinstock"].ToString();
                                        dr.BackColor = System.Drawing.Color.LightPink;
                                        Button1.Enabled = false;
                                        return;
                                    }
                                    else
                                    {
                                        txtqty.Text = string.Format("{0:0}", Convert.ToInt32(COMBODT.Rows[i]["MRP"]));
                                        lblamount.Text = string.Format("{0:0}", Convert.ToInt32(COMBODT.Rows[i]["MRP"]));
                                    }
                                }
                            }
                        }
                        else
                        {
                            if (i == 1)
                            {
                                GridView3.DataSource = dtcat;
                                GridView3.DataBind();
                                GridView3.Visible = true;
                                hr2.Visible = true;
                                catalog2.Text = COMBODT.Rows[i]["catalogname"].ToString() + " (" + COMBODT.Rows[i]["categoryname"].ToString() + "): " + Session["CurrencySymbol"] + "" + string.Format("{0:f}", COMBODT.Rows[i]["MRP"]);
                            }
                        }
                        if (Convert.ToInt32(objDUT.GetScalar("select isnull(vouchertype,0) from catalog where catalogid=" + COMBODT.Rows[i]["Catalogid"].ToString() + "")) == 2)
                        {
                            if (i == 2)
                            {
                                GridView4.DataSource = dtcat;
                                GridView4.DataBind();
                                GridView4.Visible = true;
                                hr3.Visible = true;
                                catalog3.Text = COMBODT.Rows[i]["catalogname"].ToString() + " (" + COMBODT.Rows[i]["categoryname"].ToString() + "): " + Session["CurrencySymbol"] + "" + string.Format("{0:f}", COMBODT.Rows[i]["MRP"]);
                                foreach (GridViewRow dr in GridView4.Rows)
                                {
                                    Label lblamount = (Label)dr.FindControl("lblamount");
                                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                                    txtqty.Enabled = false;
                                    if (Convert.ToDouble(dtcat.Rows[0]["qtyinstock"]) < Convert.ToDouble(COMBODT.Rows[i]["MRP"].ToString()))
                                    {
                                        txtqty.Text = string.Format("{0:0}", Convert.ToDouble(COMBODT.Rows[i]["MRP"].ToString()));
                                        lblamount.Text = "Qty. Out Of Stock !!";
                                        dr.BackColor = System.Drawing.Color.LightPink;
                                        Button1.Enabled = false;
                                        return;
                                    }
                                    else
                                    {
                                        txtqty.Text = string.Format("{0:0}", Convert.ToInt32(COMBODT.Rows[i]["MRP"]));
                                        lblamount.Text = string.Format("{0:0}", Convert.ToInt32(COMBODT.Rows[i]["MRP"]));
                                    }
                                }
                            }
                        }
                        if (Convert.ToInt32(objDUT.GetScalar("select isnull(vouchertype,0) from catalog where catalogid=" + COMBODT.Rows[i]["Catalogid"].ToString() + "")) == 2)
                        {
                            if (i == 3)
                            {
                                GridView5.DataSource = dtcat;
                                GridView5.DataBind();
                                GridView5.Visible = true;
                                hr4.Visible = true;
                                catalog4.Text = COMBODT.Rows[i]["catalogname"].ToString() + " (" + COMBODT.Rows[i]["categoryname"].ToString() + "): " + Session["CurrencySymbol"] + "" + string.Format("{0:f}", COMBODT.Rows[i]["MRP"]);
                                foreach (GridViewRow dr in GridView5.Rows)
                                {
                                    Label lblamount = (Label)dr.FindControl("lblamount");
                                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                                    txtqty.Enabled = false;
                                    if (Convert.ToDouble(dtcat.Rows[0]["qtyinstock"]) < Convert.ToDouble(COMBODT.Rows[i]["MRP"].ToString()))
                                    {
                                        txtqty.Text = string.Format("{0:0}", Convert.ToDouble(COMBODT.Rows[i]["MRP"].ToString()));
                                        lblamount.Text = "Qty. Out Of Stock !!";
                                        dr.BackColor = System.Drawing.Color.LightPink;
                                        Button1.Enabled = false;
                                        return;
                                    }
                                    else
                                    {
                                        txtqty.Text = string.Format("{0:0}", Convert.ToInt32(COMBODT.Rows[i]["MRP"]));
                                        lblamount.Text = string.Format("{0:0}", Convert.ToInt32(COMBODT.Rows[i]["MRP"]));
                                    }
                                }
                            }
                        }
                        if (Convert.ToInt32(objDUT.GetScalar("select isnull(vouchertype,0) from catalog where catalogid=" + COMBODT.Rows[i]["Catalogid"].ToString() + "")) == 2)
                        {
                            if (i == 4)
                            {
                                GridView6.DataSource = dtcat;
                                GridView6.DataBind();
                                GridView6.Visible = true;
                                hr5.Visible = true;
                                catalog5.Text = COMBODT.Rows[i]["catalogname"].ToString() + " (" + COMBODT.Rows[i]["categoryname"].ToString() + "): " + Session["CurrencySymbol"] + "" + string.Format("{0:f}", COMBODT.Rows[i]["MRP"]);
                                foreach (GridViewRow dr in GridView6.Rows)
                                {
                                    Label lblamount = (Label)dr.FindControl("lblamount");
                                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                                    txtqty.Enabled = false;
                                    if (Convert.ToDouble(dtcat.Rows[0]["qtyinstock"]) < Convert.ToDouble(COMBODT.Rows[i]["MRP"].ToString()))
                                    {
                                        txtqty.Text = string.Format("{0:0}", Convert.ToDouble(COMBODT.Rows[i]["MRP"].ToString()));
                                        lblamount.Text = "Qty. Out Of Stock !!";
                                        dr.BackColor = System.Drawing.Color.LightPink;
                                        Button1.Enabled = false;
                                        return;
                                    }
                                    else
                                    {
                                        txtqty.Text = string.Format("{0:0}", Convert.ToInt32(COMBODT.Rows[i]["MRP"]));
                                        lblamount.Text = string.Format("{0:0}", Convert.ToInt32(COMBODT.Rows[i]["MRP"]));
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    protected void bindcategory()
    {
        dt1 = objDUT.GetDataTable("select * from combo_master where isactive=1");
        ddlcategory.DataSource = dt1;
        ddlcategory.DataTextField = "name";
        ddlcategory.DataValueField = "coid";
        ddlcategory.DataBind();
        ddlcategory.Items.Insert(0, "--Select--");
        lblcaption.Text = "Combo";
    }

    protected void btnpayment_Click(object sender, EventArgs e)
    {
        int joiningstop = Convert.ToInt32(objDUT.GetScalar("select limits from settings where caption='UnderMaintenance'"));
        if (joiningstop > 0)
        {
            Response.Redirect("~/Stopwesite.htm");
        }
        if (Convert.ToDouble(lbl_Grandtotal.Text) > 0)
        {
            tablecart.Visible = true;
            divshipping.Visible = true;
            bindstate();
            bindmeberdetails();
            divbillto.Visible = true;
            divshipping.Visible = true;
            divshipto.Visible = true;
            Div10.Visible = false;
            txtamount1.Text = string.Format("{0:f}", Convert.ToDouble(txtamount.Text));
            txtTotalBV.Text = string.Format("{0:f}", Convert.ToDouble(Label3.Text));
        }
        else
        {
            // Label4.Text = "Please add atleast one item in your cart !!";
            Div10.Visible = true;
            return;
        }
    }
    protected void bindstate()
    {
        DataTable dtstate = objDUT.GetDataTable("select Sid,Statename from state where CID=96 and sActive=1 order by statename");
        if (dtstate.Rows.Count > 0)
        {
            ddlstate.DataSource = dtstate;
            ddlstate.DataTextField = "StateName";
            ddlstate.DataValueField = "SID";
            ddlstate.DataBind();
            ddlstate.Items.Insert(0, "--State--");
            ddlstateS.DataSource = dtstate;
            ddlstateS.DataTextField = "StateName";
            ddlstateS.DataValueField = "SID";
            ddlstateS.DataBind();
            ddlstateS.Items.Insert(0, "--State--");
        }
    }
    protected void bindmeberdetails()
    {
        DataTable dtdetails = objDUT.GetDataTable("select Address,sid,ctid,District,mobile,emailID,regno, PINCODE, ocity from member_master where regno=" + Session["MaxReg"].ToString() + " ");
        if (dtdetails.Rows.Count > 0)
        {
            txtaddress.Text = dtdetails.Rows[0]["Address"].ToString();
            ddlstate.SelectedValue = dtdetails.Rows[0]["sid"].ToString();
            binddistrict(Convert.ToInt32(ddlstate.SelectedValue));
            if (dtdetails.Rows[0]["District"].ToString() == "0")
            {
                ddlDsistrict.SelectedValue = objDUT.GetScalar("select DistID from district where SID=" + ddlstate.SelectedValue + " and Active=1 order by DistName").ToString();

                ddlcity.Text = dtdetails.Rows[0]["ocity"].ToString();
            }
            else
            {
                ddlDsistrict.SelectedValue = dtdetails.Rows[0]["District"].ToString();
                ddlcity.Text = dtdetails.Rows[0]["ocity"].ToString();
            }
            txtemail.Text = dtdetails.Rows[0]["emailid"].ToString();
            txtpincode.Text = dtdetails.Rows[0]["PINCODE"].ToString(); //objDUT.GetScalar("select Pincode from City where Active=1 and CTID=" + ddlcity.SelectedValue + "").ToString();
            txtmobileno.Text = dtdetails.Rows[0]["mobile"].ToString();
        }
    }
    protected void binddistrict(int sid)
    {
        DataTable dtdist = objDUT.GetDataTable("select DistID,DistName from district where SID=" + sid + " and Active=1 order by DistName");
        if (dtdist.Rows.Count > 0)
        {
            ddlDsistrict.DataSource = dtdist;
            ddlDsistrict.DataTextField = "DistName";
            ddlDsistrict.DataValueField = "DistID";
            ddlDsistrict.DataBind();
            ddlDsistrict.Items.Insert(0, "--District--");
        }
    }
    protected void bindcity(int dist)
    {

    }
    protected void bindmeberdetailsS()
    {
        DataTable dtdetails = objDUT.GetDataTable("select Address,sid,ctid,District,mobile,emailID,regno from member_master where regno=" + Session["MaxReg"].ToString() + " ");
        if (dtdetails.Rows.Count > 0)
        {
            txtaddressS.Text = dtdetails.Rows[0]["Address"].ToString();
            ddlstateS.SelectedValue = dtdetails.Rows[0]["sid"].ToString();
            binddistrictS(Convert.ToInt32(ddlstateS.SelectedValue));
            if (dtdetails.Rows[0]["District"].ToString() == "0")
            {
                ddlDsistrictS.SelectedValue = objDUT.GetScalar("select DistID from district where SID=" + ddlstateS.SelectedValue + " and Active=1 order by DistName").ToString();
            }
            else
            {
                ddlDsistrictS.SelectedValue = dtdetails.Rows[0]["District"].ToString();
            }
            txtemailS.Text = dtdetails.Rows[0]["emailid"].ToString();
            txtpincodeS.Text = txtpincode.Text;
            ddlcityS.Text = ddlcity.Text;
            txtmobileS.Text = dtdetails.Rows[0]["mobile"].ToString();
        }
    }
    protected void binddistrictS(int sid)
    {
        DataTable dtdist = objDUT.GetDataTable("select DistID,DistName from district where SID=" + sid + " and Active=1 order by DistName");
        if (dtdist.Rows.Count > 0)
        {
            ddlDsistrictS.DataSource = dtdist;
            ddlDsistrictS.DataTextField = "DistName";
            ddlDsistrictS.DataValueField = "DistID";
            ddlDsistrictS.DataBind();
            ddlDsistrictS.Items.Insert(0, "--District--");
        }
    }
    protected void bindcityS(int dist)
    {
        DataTable dtcity = objDUT.GetDataTable("select CTID,CITYNAME,Pincode from City where Active=1 and distID=" + dist + " order by Cityname");
        if (dtcity.Rows.Count > 0)
        {

        }
    }
    protected void btnviewcart_Click(object sender, EventArgs e)
    {
        txtlabelshow.Visible = false;
        tablecart.Visible = true;
        Combo_rep.Visible = true;
        showtable();
    }
    protected void btnadd_Click(object sender, EventArgs e)
    {
        if (Convert.ToInt32(ViewState["Comboid"]) != 0)
        {
            bindgridview1(Convert.ToInt32(ViewState["Comboid"]));
        }
    }
    public void bindgridview1(int comboid)
    {
        lngRegNo = long.Parse(Session["MaxReg"].ToString());
        if (Session["Combodata"] == null)
        {
            if (comboid == 0)
            {
                Response.Redirect("Sell2.aspx");
            }
            else
            {
                dt = new DataTable();
                Session["i"] = 0;
                dt.Columns.Add("SNo", typeof(int));
                dt.Columns.Add("coid", typeof(int));
                dt.Columns.Add("catalogname", typeof(string));
                dt.Columns.Add("catalogid", typeof(int));
                dt.Columns.Add("categoryname", typeof(string));
                dt.Columns.Add("categoryid", typeof(int));
                dt.Columns.Add("MRP", typeof(decimal));
                dt.Columns.Add("Qty", typeof(int));
                dt.Columns.Add("BV", typeof(decimal));
                dt.Columns.Add("Amount", typeof(decimal));
                Session["Combodata"] = dt;
            }
        }
        else
        {
            dt = (DataTable)Session["Combodata"];
            Combo_rep.DataSource = dt;
            Combo_rep.DataBind();
        }
        /////
        if (Convert.ToInt32(comboid) != 0)
        {
            int count = 0;
            if (dt.Rows.Count > 0)
            {
                for (int l = 0; l < dt.Rows.Count; l++)
                {
                    int coid = Convert.ToInt32(dt.Rows[l]["coid"].ToString());
                    if (comboid == coid)
                    {
                        count = 1;
                    }
                }
            }
            else
            {
                DataTable dtsdr = objDUT.GetDataTable("select cd.*,c.catalogname,c.catalogid,ct.categoryname,ct.categoryid,cm.combo_image,cm.name,ct.me  from combo_details cd,catalog c,category ct,combo_master cm where cd.coid=cm.coid and cd.catalogid=c.catalogid and cd.categoryid=ct.categoryid and cd.coid=" + comboid + "");
                if (dtsdr.Rows.Count > 0)
                {
                    for (int p = 0; p < dtsdr.Rows.Count; p++)
                    {
                        if (p == 0)
                        {
                            if (GridView2.Rows.Count > 0)
                            {
                                foreach (GridViewRow dr in GridView2.Rows)
                                {
                                    Label lblmrp = (Label)dr.FindControl("lblmrp");
                                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                                    Label lblamount = (Label)dr.FindControl("lblamount");
                                    if (txtqty.Text == "")
                                    {
                                        txtqty.Text = "0";
                                    }
                                    if (Convert.ToInt32(txtqty.Text) > 0)
                                    {
                                        double me = Convert.ToDouble(dtsdr.Rows[p]["me"].ToString());
                                        double actualbv = (((Convert.ToDouble(lblamount.Text) * me) / 100) * 100) / 32;
                                        DataRow myrow = dt.NewRow();
                                        Session["i"] = (int)Session["i"] + 1;
                                        int j = (int)Session["i"];
                                        myrow[0] = j;
                                        myrow[1] = comboid.ToString();
                                        myrow[2] = dtsdr.Rows[p]["catalogname"].ToString();
                                        myrow[3] = dtsdr.Rows[p]["catalogid"].ToString();
                                        myrow[4] = dtsdr.Rows[p]["categoryname"].ToString();
                                        myrow[5] = dtsdr.Rows[p]["categoryid"].ToString();
                                        myrow[6] = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text));
                                        myrow[7] = string.Format("{0:0}", Convert.ToDouble(txtqty.Text));
                                        myrow[8] = string.Format("{0:f}", Math.Ceiling(actualbv));
                                        myrow[9] = string.Format("{0:f}", Convert.ToDouble(lblamount.Text));
                                        dt.Rows.Add(myrow);
                                        dt.AcceptChanges();
                                        Session["Combodata"] = dt;
                                    }
                                }
                            }
                        }
                        if (p == 1)
                        {
                            if (GridView3.Rows.Count > 0)
                            {
                                foreach (GridViewRow dr in GridView3.Rows)
                                {
                                    Label lblmrp = (Label)dr.FindControl("lblmrp");
                                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                                    Label lblamount = (Label)dr.FindControl("lblamount");
                                    if (txtqty.Text == "")
                                    {
                                        txtqty.Text = "0";
                                    }
                                    if (Convert.ToInt32(txtqty.Text) > 0)
                                    {
                                        double me = Convert.ToDouble(dtsdr.Rows[p]["me"].ToString());
                                        double actualbv = (((Convert.ToDouble(lblamount.Text) * me) / 100) * 100) / 32;
                                        DataRow myrow = dt.NewRow();
                                        Session["i"] = (int)Session["i"] + 1;
                                        int j = (int)Session["i"];
                                        myrow[0] = j;
                                        myrow[1] = comboid.ToString();
                                        myrow[2] = dtsdr.Rows[p]["catalogname"].ToString();
                                        myrow[3] = dtsdr.Rows[p]["catalogid"].ToString();
                                        myrow[4] = dtsdr.Rows[p]["categoryname"].ToString();
                                        myrow[5] = dtsdr.Rows[p]["categoryid"].ToString();
                                        myrow[6] = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text));
                                        myrow[7] = string.Format("{0:0}", Convert.ToDouble(txtqty.Text));
                                        myrow[8] = string.Format("{0:f}", Math.Ceiling(actualbv));
                                        myrow[9] = string.Format("{0:f}", Convert.ToDouble(lblamount.Text));
                                        dt.Rows.Add(myrow);
                                        dt.AcceptChanges();
                                        Session["Combodata"] = dt;
                                    }
                                }
                            }
                        }
                        if (p == 2)
                        {
                            if (GridView4.Rows.Count > 0)
                            {
                                foreach (GridViewRow dr in GridView4.Rows)
                                {
                                    Label lblmrp = (Label)dr.FindControl("lblmrp");
                                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                                    Label lblamount = (Label)dr.FindControl("lblamount");
                                    if (txtqty.Text == "")
                                    {
                                        txtqty.Text = "0";
                                    }
                                    if (Convert.ToInt32(txtqty.Text) > 0)
                                    {
                                        double me = Convert.ToDouble(dtsdr.Rows[p]["me"].ToString());
                                        double actualbv = (((Convert.ToDouble(lblamount.Text) * me) / 100) * 100) / 32;
                                        DataRow myrow = dt.NewRow();
                                        Session["i"] = (int)Session["i"] + 1;
                                        int j = (int)Session["i"];
                                        myrow[0] = j;
                                        myrow[1] = comboid.ToString();
                                        myrow[2] = dtsdr.Rows[p]["catalogname"].ToString();
                                        myrow[3] = dtsdr.Rows[p]["catalogid"].ToString();
                                        myrow[4] = dtsdr.Rows[p]["categoryname"].ToString();
                                        myrow[5] = dtsdr.Rows[p]["categoryid"].ToString();
                                        myrow[6] = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text));
                                        myrow[7] = string.Format("{0:0}", Convert.ToDouble(txtqty.Text));
                                        myrow[8] = string.Format("{0:f}", Math.Ceiling(actualbv));
                                        myrow[9] = string.Format("{0:f}", Convert.ToDouble(lblamount.Text));
                                        dt.Rows.Add(myrow);
                                        dt.AcceptChanges();
                                        Session["Combodata"] = dt;
                                    }
                                }
                            }
                        }
                        if (p == 3)
                        {
                            if (GridView5.Rows.Count > 0)
                            {
                                foreach (GridViewRow dr in GridView5.Rows)
                                {
                                    Label lblmrp = (Label)dr.FindControl("lblmrp");
                                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                                    Label lblamount = (Label)dr.FindControl("lblamount");
                                    if (txtqty.Text == "")
                                    {
                                        txtqty.Text = "0";
                                    }
                                    if (Convert.ToInt32(txtqty.Text) > 0)
                                    {
                                        double me = Convert.ToDouble(dtsdr.Rows[p]["me"].ToString());
                                        double actualbv = (((Convert.ToDouble(lblamount.Text) * me) / 100) * 100) / 32;
                                        DataRow myrow = dt.NewRow();
                                        Session["i"] = (int)Session["i"] + 1;
                                        int j = (int)Session["i"];
                                        myrow[0] = j;
                                        myrow[1] = comboid.ToString();
                                        myrow[2] = dtsdr.Rows[p]["catalogname"].ToString();
                                        myrow[3] = dtsdr.Rows[p]["catalogid"].ToString();
                                        myrow[4] = dtsdr.Rows[p]["categoryname"].ToString();
                                        myrow[5] = dtsdr.Rows[p]["categoryid"].ToString();
                                        myrow[6] = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text));
                                        myrow[7] = string.Format("{0:0}", Convert.ToDouble(txtqty.Text));
                                        myrow[8] = string.Format("{0:f}", Math.Ceiling(actualbv));
                                        myrow[9] = string.Format("{0:f}", Convert.ToDouble(lblamount.Text));
                                        dt.Rows.Add(myrow);
                                        dt.AcceptChanges();
                                        Session["Combodata"] = dt;
                                    }
                                }
                            }
                        }
                        if (p == 4)
                        {
                            if (GridView6.Rows.Count > 0)
                            {
                                foreach (GridViewRow dr in GridView6.Rows)
                                {
                                    Label lblmrp = (Label)dr.FindControl("lblmrp");
                                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                                    Label lblamount = (Label)dr.FindControl("lblamount");
                                    if (txtqty.Text == "")
                                    {
                                        txtqty.Text = "0";
                                    }
                                    if (Convert.ToInt32(txtqty.Text) > 0)
                                    {
                                        double me = Convert.ToDouble(dtsdr.Rows[p]["me"].ToString());
                                        double actualbv = (((Convert.ToDouble(lblamount.Text) * me) / 100) * 100) / 32;
                                        DataRow myrow = dt.NewRow();
                                        Session["i"] = (int)Session["i"] + 1;
                                        int j = (int)Session["i"];
                                        myrow[0] = j;
                                        myrow[1] = comboid.ToString();
                                        myrow[2] = dtsdr.Rows[p]["catalogname"].ToString();
                                        myrow[3] = dtsdr.Rows[p]["catalogid"].ToString();
                                        myrow[4] = dtsdr.Rows[p]["categoryname"].ToString();
                                        myrow[5] = dtsdr.Rows[p]["categoryid"].ToString();
                                        myrow[6] = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text));
                                        myrow[7] = string.Format("{0:0}", Convert.ToDouble(txtqty.Text));
                                        myrow[8] = string.Format("{0:f}", Math.Ceiling(actualbv));
                                        myrow[9] = string.Format("{0:f}", Convert.ToDouble(lblamount.Text));
                                        dt.Rows.Add(myrow);
                                        dt.AcceptChanges();
                                        Session["Combodata"] = dt;
                                    }
                                }
                            }
                        }
                    }
                    Combo_rep.DataSource = dt;
                    Combo_rep.DataBind();
                }
            }
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {

    }
    protected void ddlcategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        GridView2.DataSource = null;
        GridView2.DataBind();
        GridView2.Visible = false;
        GridView3.DataSource = null;
        GridView3.DataBind();
        GridView3.Visible = false;
        GridView4.DataSource = null;
        GridView4.DataBind();
        GridView4.Visible = false;
        GridView5.DataSource = null;
        GridView5.DataBind();
        GridView5.Visible = false;
        GridView6.DataSource = null;
        GridView6.DataBind();
        GridView6.Visible = false;
        hr2.Visible = false;
        hr1.Visible = false;
        hr3.Visible = false;
        hr4.Visible = false;
        hr5.Visible = false;
        catalog1.Visible = false;
        catalog2.Visible = false;
        catalog3.Visible = false;
        catalog4.Visible = false;
        catalog5.Visible = false;
        ViewState["Comboid"] = ddlcategory.SelectedValue;
        bindcombo(Convert.ToInt32(ViewState["Comboid"].ToString()));
        bindbv();
        if (ViewState["Comboid"].ToString() == "0")
        {

        }
        else
        {
            double me = Convert.ToDouble(objDUT.GetScalar("select me from combo_master where coid=" + ddlcategory.SelectedValue + ""));
            // double actualbv = (((Convert.ToDouble(txtamount.Text.Trim()) * me) / 100) * 100) / 32;
            Label3.Text = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select bv from combo_master where coid=" + ddlcategory.SelectedValue + "")));
        }
    }

    protected void lblmrp_TextChanged(object sender, EventArgs e)
    {
        txtamount.Enabled = false;
        showtable();
    }
    protected void showtable()
    {
        int setcount = 0;
        txtamount.BackColor = System.Drawing.Color.GreenYellow;
        txtamount.ForeColor = System.Drawing.Color.White;
        double comboamount = Convert.ToDouble(objDUT.GetScalar("select isnull(mrp,0) from combo_master where coid=" + ViewState["Comboid"].ToString() + ""));
        double Tamount = 0;
        if (ViewState["Comboid"] == "0")
        {

        }
        else
        {
            if (GridView2.Rows.Count > 0)
            {
                foreach (GridViewRow dr in GridView2.Rows)
                {
                    Label lblmrp = (Label)dr.FindControl("lblmrp");
                    HiddenField stock = (HiddenField)dr.FindControl("hf_stock");
                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                    Label lblamount = (Label)dr.FindControl("lblamount");
                    if (txtqty.Text == "")
                    {
                        txtqty.Text = "0";
                    }
                    if (Convert.ToInt32(stock.Value) < Convert.ToInt32(txtqty.Text))
                    {
                        dr.BackColor = System.Drawing.Color.LightPink;
                        lblamount.Text = "Qty. Out Of Stock !!";
                        Button1.Enabled = false;
                        return;
                    }
                    else
                    {
                        dr.BackColor = System.Drawing.Color.White;
                    }
                    if (Convert.ToInt32(txtqty.Text) > 0)
                    {
                        setcount = setcount + 1;
                    }
                    lblamount.Text = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    Tamount = Tamount + Convert.ToDouble(lblamount.Text.Trim());
                }
                if (Tamount > comboamount)
                {
                    txtamount.Text = string.Format("{0:f}", Tamount);
                    txtamount.BackColor = System.Drawing.Color.DarkGreen;
                    txtamount.ForeColor = System.Drawing.Color.White;
                }
                else
                {
                    txtamount.Text = string.Format("{0:f}", comboamount);
                    txtamount.BackColor = System.Drawing.Color.Green;
                    txtamount.ForeColor = System.Drawing.Color.White;
                }
            }
            if (GridView3.Rows.Count > 0)
            {
                foreach (GridViewRow dr in GridView3.Rows)
                {
                    Label lblmrp = (Label)dr.FindControl("lblmrp");
                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                    Label lblamount = (Label)dr.FindControl("lblamount");
                    HiddenField stock = (HiddenField)dr.FindControl("hf_stock");
                    if (txtqty.Text == "")
                    {
                        txtqty.Text = "0";
                    }
                    if (Convert.ToInt32(stock.Value) < Convert.ToInt32(txtqty.Text))
                    {
                        lblamount.Text = "Qty. Out Of Stock !!";
                        dr.BackColor = System.Drawing.Color.LightPink;
                        Button1.Enabled = false;
                        return;
                    }
                    else
                    {
                        dr.BackColor = System.Drawing.Color.White;
                    }
                    if (Convert.ToInt32(txtqty.Text) > 0)
                    {
                        setcount = setcount + 1;
                    }
                    lblamount.Text = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    Tamount = Tamount + Convert.ToDouble(lblamount.Text.Trim());
                }
                if (Tamount > comboamount)
                {
                    txtamount.Text = string.Format("{0:f}", Tamount);
                    txtamount.BackColor = System.Drawing.Color.DarkGreen;
                    txtamount.ForeColor = System.Drawing.Color.White;
                }
                else
                {
                    txtamount.Text = string.Format("{0:f}", comboamount);
                    txtamount.BackColor = System.Drawing.Color.Green;
                    txtamount.ForeColor = System.Drawing.Color.White;
                }
            }
            if (GridView4.Rows.Count > 0)
            {
                foreach (GridViewRow dr in GridView4.Rows)
                {
                    Label lblmrp = (Label)dr.FindControl("lblmrp");
                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                    Label lblamount = (Label)dr.FindControl("lblamount");
                    HiddenField stock = (HiddenField)dr.FindControl("hf_stock");
                    if (txtqty.Text == "")
                    {
                        txtqty.Text = "0";
                    }
                    if (Convert.ToInt32(stock.Value) < Convert.ToInt32(txtqty.Text))
                    {
                        lblamount.Text = "Qty. Out Of Stock !!";
                        dr.BackColor = System.Drawing.Color.LightPink;
                        Button1.Enabled = false;
                        return;
                    }
                    else
                    {
                        dr.BackColor = System.Drawing.Color.White;
                    }
                    if (Convert.ToInt32(txtqty.Text) > 0)
                    {
                        setcount = setcount + 1;
                    }
                    lblamount.Text = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    Tamount = Tamount + Convert.ToDouble(lblamount.Text.Trim());
                }
                if (Tamount > comboamount)
                {
                    txtamount.Text = string.Format("{0:f}", Tamount);
                    txtamount.BackColor = System.Drawing.Color.DarkGreen;
                    txtamount.ForeColor = System.Drawing.Color.White;
                }
                else
                {
                    txtamount.Text = string.Format("{0:f}", comboamount);
                    txtamount.BackColor = System.Drawing.Color.Green;
                    txtamount.ForeColor = System.Drawing.Color.White;
                }
            }
            if (GridView5.Rows.Count > 0)
            {
                foreach (GridViewRow dr in GridView5.Rows)
                {
                    Label lblmrp = (Label)dr.FindControl("lblmrp");
                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                    Label lblamount = (Label)dr.FindControl("lblamount");
                    HiddenField stock = (HiddenField)dr.FindControl("hf_stock");
                    if (txtqty.Text == "")
                    {
                        txtqty.Text = "0";
                    }
                    if (Convert.ToInt32(stock.Value) < Convert.ToInt32(txtqty.Text))
                    {
                        lblamount.Text = "Qty. Out Of Stock !!";
                        dr.BackColor = System.Drawing.Color.LightPink;
                        Button1.Enabled = false;
                        return;
                    }
                    else
                    {
                        dr.BackColor = System.Drawing.Color.White;
                    }
                    if (Convert.ToInt32(txtqty.Text) > 0)
                    {
                        setcount = setcount + 1;
                    }
                    lblamount.Text = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    Tamount = Tamount + Convert.ToDouble(lblamount.Text.Trim());
                }
                if (Tamount > comboamount)
                {
                    txtamount.Text = string.Format("{0:f}", Tamount);
                    txtamount.BackColor = System.Drawing.Color.DarkGreen;
                    txtamount.ForeColor = System.Drawing.Color.White;
                }
                else
                {
                    txtamount.Text = string.Format("{0:f}", comboamount);
                    txtamount.BackColor = System.Drawing.Color.Green;
                    txtamount.ForeColor = System.Drawing.Color.White;
                }
            }
            if (GridView6.Rows.Count > 0)
            {
                foreach (GridViewRow dr in GridView6.Rows)
                {
                    Label lblmrp = (Label)dr.FindControl("lblmrp");
                    TextBox txtqty = (TextBox)dr.FindControl("txtqty");
                    Label lblamount = (Label)dr.FindControl("lblamount");
                    HiddenField stock = (HiddenField)dr.FindControl("hf_stock");
                    if (txtqty.Text == "")
                    {
                        txtqty.Text = "0";
                    }
                    if (Convert.ToInt32(stock.Value) < Convert.ToInt32(txtqty.Text))
                    {
                        lblamount.Text = "Qty. Out Of Stock !!";
                        dr.BackColor = System.Drawing.Color.LightPink;
                        Button1.Enabled = false;
                        return;
                    }
                    else
                    {
                        dr.BackColor = System.Drawing.Color.White;
                    }
                    if (Convert.ToInt32(txtqty.Text) > 0)
                    {
                        setcount = setcount + 1;
                    }
                    lblamount.Text = string.Format("{0:f}", Convert.ToDouble(lblmrp.Text) * Convert.ToDouble(txtqty.Text.Trim()));
                    Tamount = Tamount + Convert.ToDouble(lblamount.Text.Trim());
                }
                if (Tamount > comboamount)
                {
                    txtamount.Text = string.Format("{0:f}", Tamount);
                    txtamount.BackColor = System.Drawing.Color.DarkGreen;
                    txtamount.ForeColor = System.Drawing.Color.White;
                }
                else
                {
                    txtamount.Text = string.Format("{0:f}", comboamount);
                    txtamount.BackColor = System.Drawing.Color.Green;
                    txtamount.ForeColor = System.Drawing.Color.White;
                }
            }
        }
        if (setcount > 0)
        {
            if (Tamount >= comboamount)
            {
                if (Combo_rep.Items.Count > 0)
                {
                    Button1.Enabled = true;
                    lblsubtotal.Text = string.Format("{0:f}", Tamount);
                    lbl_Grandtotal.Text = string.Format("{0:f}", Tamount);
                    double actualbv = Convert.ToDouble(ViewState["ComboBV"].ToString());
                    Label5.Text = string.Format("{0:f}", actualbv);
                }
                else
                {
                    Button1.Enabled = true;
                }
            }
            else
            {
                if (Combo_rep.Items.Count > 0)
                {
                    lblsubtotal.Text = string.Format("{0:f}", comboamount);
                    lbl_Grandtotal.Text = string.Format("{0:f}", comboamount);
                    double me = Convert.ToDouble(objDUT.GetScalar("select me from combo_master where coid=" + ddlcategory.SelectedValue + ""));
                    double actualbv = Convert.ToDouble((((comboamount * me) / 100) * 100) / 32);
                    Label5.Text = string.Format("{0:f}", actualbv);
                }
                else
                {
                    if (Tamount >= comboamount)
                    {
                        Button1.Enabled = true;
                    }
                    else
                    {
                        Button1.Enabled = false;
                    }
                }
            }
        }
        else
        {
            txtamount.Text = string.Format("{0:f}", Convert.ToDouble(objDUT.GetScalar("select mrp from combo_master where coid=" + ddlcategory.SelectedValue + "")));
            Button1.Enabled = false;
        }
    }
    protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            DataList DataList2 = (DataList)e.Item.FindControl("DataList2");
            HiddenField Hf_coid = (HiddenField)e.Item.FindControl("Hf_coid");
            HtmlAnchor ancbtn = (HtmlAnchor)e.Item.FindControl("ancbtn");
            DataTable dt = objDUT.GetDataTable("select c.catalogname,isnull(cd.mrp,0) as BV_Price,work='Worth' from combo_details cd join catalog c on c.catalogid=cd.catalogid where c.active=1 and cd.isactive=1 and cd.coid='" + Hf_coid.Value + "' order by cd.coid");
            if (dt.Rows.Count > 0)
            {
                DataList2.DataSource = dt;
                DataList2.DataBind();
            }
            else
            {
                DataList2.DataSource = null;
                DataList2.DataBind();
            }
        }
    }
    protected DateTime DateFormat1(string str)
    {
        string[] str1;
        str1 = str.Split('/', '-', ',', '.');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }

    protected void Btn_BankPay_Click(object sender, EventArgs e)
    {
        int OrderSaveResult = 0;
        if (txtaddressS.Text == "")
        {
            Div1message.Visible = true;
            txtaddressS.Focus();
            lblmessage.Text = "Enter address !!";
            return;
        }
        if (ddlstateS.SelectedIndex == 0)
        {
            Div1message.Visible = true;
            ddlstateS.Focus();
            lblmessage.Text = "Select State !!";
            return;
        }
        if (ddlDsistrictS.SelectedIndex == 0)
        {
            Div1message.Visible = true;
            ddlDsistrictS.Focus();
            lblmessage.Text = "Select District !!";
            return;
        }
        if (ddlcityS.Text == "")
        {
            Div1message.Visible = true;
            ddlcityS.Focus();
            lblmessage.Text = "Enter City !!";
            return;
        }
        if (txtpincodeS.Text == "")
        {
            Div1message.Visible = true;
            txtpincodeS.Focus();
            lblmessage.Text = "Enter pin code !!";
            return;
        }
        if (txtmobileS.Text == "")
        {
            Div1message.Visible = true;
            txtmobileS.Focus();
            lblmessage.Text = "Enter mobile !!";
            return;
        }
        if (txtemailS.Text == "")
        {
            Div1message.Visible = true;
            txtemailS.Focus();
            lblmessage.Text = "Enter mobile !!";
            return;
        }
        if (DdlPaymode.SelectedValue == "0")
        {
            return;
        }
        if (DdlPaymode.SelectedValue == "0")
        {
            return;
        }
        if (txtpaymentdate.Text == "")
        {
            return;
        }



        if (txtpaymentdate.Text != "")
        {
            string[] s = txtpaymentdate.Text.Trim().Split('/');
            dobdt = s[1] + "/" + s[0] + "/" + s[2];
            if (!DateTime.TryParse(dobdt, out Test))
            {
                Div1message.Visible = true;
                lblmessage.Text = "Enter valid date !!";
                return;
            }
        }
        if (DdlPaymode.SelectedValue != "eWallet")
        {
            if (DdlPaymode.SelectedValue != "CREDITCARD")
            {
                if (txtrefno.Text == "")
                {
                    return;
                }
                if (txtbankdetails.Text == "")
                {
                    return;
                }
            }
        }
        if (txtremark.Text == "")
        {
            return;
        }
        if (Convert.ToInt32(hf1.Value) == 0)
        {
            hf1.Value = "1";

            int totalquantity1 = 0;
            double totalbv = 0;
            foreach (RepeaterItem item in Combo_rep.Items)
            {
                Product product = new Product();
                Label txtqty = item.FindControl("txtqty") as Label;
                Label lblbv = item.FindControl("lblbv") as Label;
                Label txtmrp = item.FindControl("txtmrp") as Label;
                Label lblamount = item.FindControl("lblamount") as Label;
                totalquantity1 = totalquantity1 + Convert.ToInt32(txtqty.Text);
                totalbv = totalbv + Convert.ToDouble(lblbv.Text);
                HiddenField hf_company = item.FindControl("hf_company") as HiddenField;
                HiddenField hf_category = item.FindControl("hf_category") as HiddenField;
                if (Convert.ToInt32(txtqty.Text.Trim()) != 0)
                {
                    product.catelogid = Convert.ToInt32(hf_company.Value);
                    product.categoryid = Convert.ToInt32(hf_category.Value);
                    product.Quantity = Convert.ToInt32(txtqty.Text);
                    product.MRP = Convert.ToDouble(txtmrp.Text);
                    product.Amount = Convert.ToDouble(lblamount.Text);
                    product.BV = Convert.ToDouble(lblbv.Text);
                    DataRow dr1 = dt1.NewRow();
                    dr1[0] = Convert.ToInt32(hf_company.Value);
                    dr1[1] = Convert.ToInt32(hf_category.Value);
                    dr1[2] = Convert.ToInt32(txtqty.Text);
                    dr1[3] = Convert.ToDouble(lblbv.Text);
                    dr1[3] = Convert.ToDouble(txtmrp.Text);
                    dr1[4] = Convert.ToDouble(lblamount.Text);
                    dt1.Rows.Add(dr1);
                    dt1.AcceptChanges();
                }
                productList1.Add(product);
            }
            DateTime paydate = DateFormat1(txtpaymentdate.Text);
            ViewState["totalBalance"] = txtamount.Text;
            OrderSaveResult = objproductsave.SaveProductInformation(productList1, Convert.ToInt64(Session["MaxReg"].ToString()),  // REG NO
                         Convert.ToDecimal(txtamount.Text), // totalAmount
                         Convert.ToDecimal(0), // totalDP
                         DdlPaymode.SelectedValue, // payMode
                         txtrefno.Text, // refNo
                         txtbankdetails.Text, // bankName
                         0, // orderStatus
                         1, // paymentStatus
                         "127.0.0.1", // IPAddress
                         Convert.ToDecimal(Label5.Text), // totalbv
                         Convert.ToInt32(1), // totalquantity1
                         0,  // shipAmount
                         0,  // brid
                        ddlstateS.SelectedItem.ToString(), // ostate
                         ddlcityS.Text, // ocity
                         txtaddressS.Text, // address
                         txtmobileS.Text, // phone
                         "", // BranchName,
                         "", //BranchCode,
                         "", //AccountNo,
                         "", //IFSCCode,
                         "", //BankAddress, 
                         "", //cardType, 
                         "", //cardNo,
                         "", //NameonCard, 
                         "", //ValidTo, 
                         "", //cvvNo, 
                         "127.0.0.1", //receiveIP,
                         Convert.ToInt32(ViewState["Comboid"].ToString()),
                        ddlDsistrictS.SelectedItem.ToString(),//District
                         txtpincodeS.Text,//ShipPinno
                         txtemailS.Text,//Shipemail
                         paydate
                         );
            if (OrderSaveResult > 0)
            {
                Div13.Visible = false;
                if (DdlPaymode.SelectedValue != "CREDITCARD")
                {
                    Btn_BankPay.Enabled = false;
                    Response.Redirect("Message.aspx?id=" + OrderSaveResult);
                }
                else
                {
                    productManagement lallan = new productManagement();
                    Mode = "LIVE";
                    string mpoid = objDUT.GetScalar("select max(mpoid) from product_order").ToString();
                    MerchantRefNo = Convert.ToInt32(objDUT.GetScalar(" select  isnull(limits,48957)+1 from  settings  where  caption='OnlinePaymentRefno'")).ToString();
                    int result = lallan.SavePaymentInformation(Convert.ToInt32(mpoid), ResponseCode, DateCreated, PaymentID, MerchantRefNo, Convert.ToDecimal(string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString()))), Mode, ViewState["name"].ToString(), txtaddress.Text.ToString(), ddlcity.Text.ToString(), ddlstate.SelectedItem.Text.ToString(), txtpincode.Text.ToString(), "91", txtmobileno.Text.ToString(), txtemail.Text.ToString(), ViewState["name"].ToString(), txtaddressS.Text.ToString(), ddlcityS.Text.ToString(), ddlstateS.SelectedItem.Text.ToString(), txtpincodeS.Text.ToString(), "91", txtmobileS.Text.ToString(), "Live Payment", IsFlagged, TransactionID, PaymentMethod, queryType);
                    if (result == 1)
                    {
                        pay(MerchantRefNo);
                    }
                }
                Btn_BankPay.Enabled = false;
            }
            else
            {
                Div13.Visible = true;
                Label7.Text = "Please Try Again After Some Time !!";
            }
        }
    }
    protected void pay(string reference_no)
    {
        string Url = "ebs_pay.aspx";
        string Method = "post";
        string FormName = "form1";

        NameValueCollection FormFields = new NameValueCollection();
        //FormFields.Add("account_id", "16782");
        // FormFields.Add("reference_no", reference_no);
        FormFields.Add("account_id", "16782");
        FormFields.Add("reference_no", reference_no);
        FormFields.Add("amount", string.Format("{0:f}", Convert.ToDouble(ViewState["totalBalance"].ToString())));
        FormFields.Add("description", "LIVE");
        FormFields.Add("name", ViewState["name"].ToString());
        FormFields.Add("address", txtaddress.Text);
        FormFields.Add("city", ddlcity.Text);
        FormFields.Add("state", ddlstate.SelectedItem.Text);
        FormFields.Add("postal_code", txtpincode.Text);
        FormFields.Add("country", "91");
        FormFields.Add("email", txtemail.Text);
        FormFields.Add("phone", txtmobileno.Text);
        FormFields.Add("ship_name", ViewState["name"].ToString());
        FormFields.Add("ship_address", txtaddressS.Text);
        FormFields.Add("ship_city", ddlcityS.Text);
        FormFields.Add("ship_state", ddlstateS.SelectedItem.Text);
        FormFields.Add("ship_postal_code", txtpincodeS.Text);
        FormFields.Add("ship_country", "91");
        FormFields.Add("ship_phone", txtmobileS.Text);
        FormFields.Add("return_url", "http://idearewardscard.com/BOM/response.aspx?DR={DR}");
        FormFields.Add("mode", "LIVE");

        Response.Clear();
        Response.Write("<html><head>");
        Response.Write(string.Format("</head><body onload=\"document.{0}.submit()\">", FormName));
        Response.Write(string.Format("<form name=\"{0}\" method=\"{1}\" action=\"{2}\" >", FormName, Method, Url));
        for (int i = 0; i < FormFields.Keys.Count; i++)
        {
            Response.Write(string.Format("<input name=\"{0}\" type=\"hidden\" value=\"{1}\">", FormFields.Keys[i], FormFields[FormFields.Keys[i]]));
        }
        Response.Write("</form>");
        Response.Write("</body></html>");
        Response.End();


    }
    protected void checktosameship_CheckedChanged(object sender, EventArgs e)
    {
        if (checktosameship.Checked == true)
        {
            bindmeberdetailsS();
        }
        else
        {
            ddlDsistrictS.Items.Clear();
            txtmobileS.Text = "";
            txtpincodeS.Text = "";
            txtaddressS.Text = "";
        }
    }
    protected void ddlDsistrictS_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlDsistrictS.SelectedIndex > 0)
        {
            bindcityS(Convert.ToInt32(ddlDsistrictS.SelectedValue));
        }
    }
    protected void ddlstateS_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlstateS.SelectedIndex > 0)
        {
            binddistrictS(Convert.ToInt32(ddlstateS.SelectedValue));
        }
    }

    protected void DdlPaymode_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (DdlPaymode.SelectedIndex > 0)
        {
            if (DdlPaymode.SelectedValue == "eWallet")
            {
                string balance = String.Format("{0:f}", CurrentBalance.getBalance(Convert.ToInt64(Session["MaxReg"].ToString())));
                if (Convert.ToDecimal(txtamount1.Text) > Convert.ToDecimal(balance))
                {
                    Div1message.Visible = true;
                    lblmessage.Text = "Insufficient balance in your account !!";
                    Btn_BankPay.Enabled = false;
                    return;
                }
                else
                {
                    divbank.Visible = false;
                    divRef.Visible = false;
                    divEnterEmail.Visible = true;
                    divtxtverification.Visible = false;
                    btemailverifycation.Visible = false;
                    tbsent.Visible = true;
                    Btn_BankPay.Visible = false;
                }
            }
            else
            {
                Btn_BankPay.Enabled = true;
                divtxtverification.Visible = false;
                tbsent.Visible = false;
                divbank.Visible = true;
                divRef.Visible = true;
                divEnterEmail.Visible = false;
                divtxtverification.Visible = false;
                btemailverifycation.Visible = false;
                Btn_BankPay.Visible = true;
            }
        }
        if (DdlPaymode.SelectedValue == "CREDITCARD")
        {
            txtrefno.Enabled = false;
            txtbankdetails.Enabled = false;
            s1.Visible = false;
            Span2.Visible = false;
        }
        else
        {
            txtrefno.Enabled = true;
            txtbankdetails.Enabled = true;
            s1.Visible = true;
            Span2.Visible = true;
        }
    }
    protected void btemailverifycation_Click(object sender, EventArgs e)
    {
        if (txtcode.Text == "")
        {
            Div1message.Visible = true;
            lblmessage.Text = "Enter verification code !";
            txtcode.Focus();
            return;
        }
        else
        {
            string query = "select top (1) code from tmpedit_master where  regno='" + Session["MaxReg"] + "' and usestatus=0 and edittype=0 order by id desc";
            string code = Convert.ToString(objDUT.GetScalar(query));
            if (code == txtcode.Text)
            {
                int result = objDUT.ExecuteSql("update tmpedit_master set usestatus=1 where usestatus=0 and edittype=0 and code=" + code + " and  regno=" + Session["MaxReg"]);
                //// Insert Into Member_account as a log Amount (CRDB=debit)---
                SqlParameter[] param = new SqlParameter[3];
                param[0] = new SqlParameter("@refregno", SqlDbType.BigInt);
                param[0].Value = Convert.ToInt64(Session["MaxReg"].ToString());
                param[1] = new SqlParameter("@intResult", SqlDbType.Int);
                param[1].Direction = ParameterDirection.Output;
                param[2] = new SqlParameter("@amount", SqlDbType.Money);
                param[2].Value = Convert.ToDecimal(txtamount1.Text);
                int res = objDUT.ExecuteSqlSP(param, "Insert_MCD");
                Btn_BankPay.Visible = true;
                btemailverifycation.Visible = false;
            }
            else
            {
                Div1message.Visible = true;
                lblmessage.Text = "Invalid Code !";
                txtcode.Focus();
                return;
            }
        }
    }
    protected void tbsent_Click(object sender, EventArgs e)
    {
        if (txtverifyemail.Text == "")
        {
            Div1message.Visible = true;
            lblmessage.Text = "Enter verification Email !";
            txtverifyemail.Focus();
            return;
        }
        else
        {
            String mail = txtverifyemail.Text;
            string expression = @"^[a-z][a-z|0-9|]*([_][a-z|0-9]+)*([.][a-z|" + @"0-9]+([_][a-z|0-9]+)*)?@[a-z][a-z|0-9|]*\.([a-z]" + @"[a-z|0-9]*(\.[a-z][a-z|0-9]*)?)$";
            Match match = Regex.Match(mail, expression, RegexOptions.IgnoreCase);
            if (match.Success)
            { }
            else
            {
                Div1message.Visible = true;
                lblmessage.Text = "Enter valid Email !";
                txtverifyemail.Focus();
                return;
            }

            string editdetail = "usp_editbANKDETAIL";
            SqlParameter[] arrParam = new SqlParameter[10];

            arrParam[0] = new SqlParameter("@refregno", SqlDbType.Int);
            arrParam[0].Value = Convert.ToInt16(Session["MaxReg"]);

            arrParam[1] = new SqlParameter("@bankname", SqlDbType.VarChar, 20);
            arrParam[1].Value = "";

            arrParam[2] = new SqlParameter("@acno", SqlDbType.VarChar, 30);
            arrParam[2].Value = "";

            arrParam[3] = new SqlParameter("@ifsccode", SqlDbType.VarChar, 20);
            arrParam[3].Value = "";

            arrParam[4] = new SqlParameter("@branchcode", SqlDbType.VarChar, 20);
            arrParam[4].Value = "";

            arrParam[5] = new SqlParameter("@panno", SqlDbType.VarChar, 20);
            arrParam[5].Value = "";

            arrParam[6] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            arrParam[6].Direction = ParameterDirection.Output;

            arrParam[7] = new SqlParameter("@accHolder", SqlDbType.VarChar, 50);
            arrParam[7].Value = "";

            arrParam[8] = new SqlParameter("@emailid", SqlDbType.VarChar, 50);
            arrParam[8].Value = txtverifyemail.Text;
            arrParam[9] = new SqlParameter("@amount", SqlDbType.Money);
            arrParam[9].Value = Convert.ToDecimal(txtamount1.Text);

            int intResult = objDUT.ExecuteSqlSP(arrParam, editdetail);
            if (intResult == 1)
            {
                Divsentmail.Visible = true;
                lblsentemail.Text = "Please Enter verification code sent to your email !";
                sendEmail();
                divtxtverification.Visible = true;
                btemailverifycation.Visible = true;
                tbsent.Visible = false;
            }
            else
            {
                Div1message.Visible = true;
                lblmessage.Text = "Error !";
            }
        }
    }
    private void sendEmail()
    {
        string fName;
        try
        {
            fName = (objDUT.GetScalar("select  Loginid from member_master where regno=" + Session["MaxReg"])).ToString();
            string query = "select top (1) code from tmpedit_master where usestatus=0 and edittype=0 and regno=" + Session["MaxReg"];
            string code = Convert.ToString(objDUT.GetScalar(query));
            ViewState["code"] = code;
            String ToEmail = txtverifyemail.Text;
            String SBody;
            SBody = "<table align='center' border='0' cellpadding='0' font-family: Calibri; cellspacing='5' style='width: 100%; color: black; background-color: #ffffff; border: #484848 solid 1px; color:#000000; font-size: 10pt; text-align:justify;'>";
            SBody += "<tr style='width: 100%; background-color:#fffff;'><td align='left' style=' padding:5px 5px 5px 5px; font-size: small;color: #ffffff;font-weight: bold;' valign='top' colspan='3' >";
            SBody += "<img ID='Image1' width='100px' height='50px' src='http://idearewardscard.com/img/print_logo.png'/><hr style=' weight:4px; height:2 px;color:Aliceblue;' />";
            SBody += "</td></tr>";
            SBody += "<tr><td colspan='3' align='Left'><br></td></tr>";
            SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' >Dear " + fName + ",<br><br></td></tr>";
            SBody += "<tr><td colspan='3' align='left' style='padding-Left:15px;' >Your verification code is: " + code + ".<br><br>";
            SBody += "</td></tr>";
            SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' ><br>Regards.<br></td></tr>";
            SBody += "<tr><td colspan='3' align='Left' style='padding-Left:15px;' ><br>IdeaRewardsCard<br><br></td></tr>";
            SBody += "Note: Please do not reply to this email as it is system generated and responses to this mail box are not monitored.<br><br>";
            SBody += "Disclaimer: This message contains confidential or piviledged information. If you are not the addressee, please return the message to its sender and delete it from your inbox/folder.<br><br>";
            SBody += "</td></tr>";
            SBody += "</table>";

            //--------------New Code
            System.Net.Mail.MailMessage Email;
            Email = new System.Net.Mail.MailMessage("noreply@idearrewardscard.com", ToEmail);
            Email.IsBodyHtml = true;
            Email.Subject = "Verification Code from IdeaRewardsCard";
            Email.Priority = System.Net.Mail.MailPriority.High;
            //    System.Net.Mail.MailAddress ad = new MailAddress("devendra@alpssoftech.com");
            //    Email.Bcc.Add(ad);
            Email.Body = SBody;

            System.Net.NetworkCredential webmail = new System.Net.NetworkCredential("noreply@idearrewardscard.com", "!dea987%");
            System.Net.Mail.SmtpClient ms = new SmtpClient("mail.alpssoftech.us");
            ms.Credentials = webmail;
            ms.Send(Email);
        }
        catch (Exception ex)
        {
            Response.Write(ex.Message);
        }
    }
}

