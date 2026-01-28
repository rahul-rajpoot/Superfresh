using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Drawing;
using System.Security;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls.WebParts;
using System.Text.RegularExpressions;
using System.Xml;
using System.Configuration;

public partial class HO_print_print_ReceivingNoteDetails : System.Web.UI.Page
{
    DataUtility objdut = new DataUtility();
    IndianTime IndiaT = new IndianTime();
    int i = 0, iD = 0, stid = 0, noofproduct = 0;
    int noofcheck = 0;
    DataTable dtsdr;
    DataTable dt = new DataTable();
    DataTable dt2 = new DataTable();
    decimal totalvendorcost = 0;
    decimal gtotal = 0;
    decimal adamountp = 0, adamountm = 0;
    decimal amounttax = 0, amountdiscount = 0;
    decimal totalhandling = 0, totaltaxamount = 0, taxrate = 0;
    int vendorid = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Page.Title = ConfigurationManager.AppSettings["TitleBar"].ToString();
        if (Session["ADID"] != null)
        {
            int redeid = Convert.ToInt32(Request.QueryString[0].ToString());
            ViewState["RE_DE_ID"] = redeid;

        }
        else
        {
            Response.Redirect("~/Login.aspx");
        }
        if (!IsPostBack)
        {
            Session.Remove("Data");
            this.ViewState["ps"] = 20;
            this.ViewState["_CurrentPage"] = 1;
            this.ViewState["_asc"] = " ASC";
            this.ViewState["psD"] = 20;
            this.ViewState["_CurrentPageD"] = 1;
            this.ViewState["_ascD"] = " ASC";
            if (ViewState["RE_DE_ID"] != null)
            {
                bindcompanyinfo();
                bindreceivingnote();
                bindwarehouseinfo();
                bindshippinginfo();
                bindreapteater();
                showtable();
            }

        }

    }
    protected void showtable()
    {

        foreach (RepeaterItem ri in StateGrid.Items)
        {

            Label lbltotaovencost = (Label)ri.FindControl("lbltotaovencost");
            totalvendorcost = totalvendorcost + Convert.ToDecimal(lbltotaovencost.Text);

        }
        //lblfootertotal.Text = string.Format("{0:f}", totalvendorcost);
        lblSubT.Text = string.Format("{0:f}", totalvendorcost);
        string query = "select p.*, R.*, T.TaxRate, T.TaxHead from purchase_order p, re_de_note R, Re_de_note_details T where  p.poid=R.poid and R.RE_DE_ID=T.RE_DE_ID and R.re_de_id=" + ViewState["RE_DE_ID"].ToString() + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            lblhandling.Text = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["handlingCharge"].ToString()));
            lblOldHandling.Text = string.Format("{0:f}", Convert.ToDouble(dt.Rows[0]["handlingAmount"].ToString()));
            taxrate = Convert.ToDecimal(dt.Rows[0]["TaxRate"].ToString());
            lblTaxHead.Text = dt.Rows[0]["TaxHead"].ToString() + "(" + String.Format("{0:f}", taxrate) + "%)";


            char ch = Convert.ToChar(dt.Rows[0]["adjusttype"].ToString());
            if (ch == 'P')
            {
                sign.Text = "(+)";
                lbladjust.Text = string.Format("{0:f}", dt.Rows[0]["Adjustamount"]);
            }
            else if (ch == 'M')
            {
                sign.Text = "(-)";
                lbladjust.Text = string.Format("{0:f}", dt.Rows[0]["Adjustamount"]);
            }
            else
            {
                lbladjust.Text = "0.00";
            }
            decimal adjustamount = Convert.ToDecimal(dt.Rows[0]["Adjustamount"]);
            txtremark.Text = dt.Rows[0]["Remark"].ToString();
            txtdiscount.Text = String.Format("{0:f}", Convert.ToDecimal(dt.Rows[0]["Disamount"]));
            decimal percentage = Convert.ToDecimal(txtdiscount.Text);
            decimal discount = (Convert.ToDecimal(lblSubT.Text) * percentage) / 100;
            lblDiscount.Text = string.Format("{0:f}", discount);



            totaltaxamount = (((Convert.ToDecimal(lblSubT.Text) - discount) * taxrate) / 100);
            lblTax.Text = String.Format("{0:f}", totaltaxamount);
            lbltotalnet.Text = (Convert.ToDecimal(lblSubT.Text) + Convert.ToDecimal(lblTax.Text) - Convert.ToDecimal(lblDiscount.Text)).ToString();
            double subtotal = Convert.ToDouble(lblSubT.Text);

            txtTerms.Text = dt.Rows[0]["Terms"].ToString();
            if (ch == 'P')
            {
                gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
                gtotal = (gtotal + adjustamount) - adamountm + adamountp;
                lblGT.Text = String.Format("{0:f}", gtotal);
            }
            else if (ch == 'M')
            {
                gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));
                gtotal = (gtotal - adjustamount) - adamountm + adamountp;
                lblGT.Text = String.Format("{0:f}", gtotal);
            }
            else
            {
                gtotal = (Convert.ToDecimal(lbltotalnet.Text) + Convert.ToDecimal(lblhandling.Text));

                lblGT.Text = String.Format("{0:f}", gtotal);
            }

        }


    }
    private void bindreapteater()
    {
        string query = "";
        int k = Convert.ToInt32(ViewState["RE_DE_ID"]);

        //query = "select u.u_code,p.pcode,po.productname,po.unitprice,po.QTY as reqquantity,rd.qty as dispatch_quantity,po.uid, (rd.unitPrice*rd.QTY) as totalVC from re_de_note_details rd,purchase_order_details po,re_de_note r,product_master p,unit_master u where rd.re_de_id=r.re_de_id and r.poid=po.poid and rd.pid=po.pid and po.pid=p.pid and u.uid=po.uid  and rd.re_de_id=" + ViewState["RE_DE_ID"].ToString() + "";
        query = @"select RED.*,p.pname,c.categoryname,u.u_code, (RED.VendorCost*RED.QTY) as 'totalVC'  
                        from product_master p, category c, category_product cp, Unit_master U, Re_de_note RE, Re_de_note_details RED 
                    where   RE.RE_DE_ID=RED.RE_DE_ID and RED.pid=p.pid and cp.pid=p.pid and  cp.categoryid=c.categoryid  and  RED.uid=u.uid and RE.RE_DE_ID=" + ViewState["RE_DE_ID"].ToString() + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            StateGrid.DataSource = dt;
            StateGrid.DataBind();

        }
    }

    private void bindshippinginfo()
    {
        int vendorid = Convert.ToInt32(objdut.GetScalar("select transferTo from purchase_order po,re_de_note r where po.poid=r.poid and r.re_de_id=" + ViewState["RE_DE_ID"].ToString() + "").ToString());
        if (vendorid > 0)
        {
            string query = "select v.brname,v.mobileNo,v.EmailID,address=v.braddress+','+s.statename+','+c.cityname+','+v.pincode from Branch_master v, state s, city c where v.sid=s.sid and v.distid=c.ctid and v.brid=" + vendorid + "";
            DataTable dt = objdut.GetDataTable(query);
            if (dt.Rows.Count > 0)
            {
                Lblsname.Text = dt.Rows[0]["brname"].ToString();
                Lblscontactno.Text = dt.Rows[0]["mobileNo"].ToString();
                Lblemail.Text = dt.Rows[0]["EmailID"].ToString();
                Lblsaddress.Text = dt.Rows[0]["address"].ToString();
            }
        }
    }

    private void bindwarehouseinfo()
    {
        string query = "select V.vName,V.omobile,fax=case when V.ofax=' ' then 'N/A' else v.ofax end,v.oemail,address=V.oaddress+','+s.statename+','+c.cityname+','+v.opincode  from vendor_master V,state s,city c, purchase_order P, re_de_note r  where V.osid=s.sid and v.octid=c.ctid and P.VID=V.VID and P.poid=R.poid and r.RE_DE_ID=" + ViewState["RE_DE_ID"].ToString() + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            lblwarehousename.Text = dt.Rows[0]["vName"].ToString();
            Lblwcontactno.Text = dt.Rows[0]["omobile"].ToString();
            Lblwfax.Text = dt.Rows[0]["fax"].ToString();
            Lblweamil.Text = dt.Rows[0]["oEmail"].ToString();
            Lblwaddress.Text = dt.Rows[0]["address"].ToString();
        }
    }

    private void bindreceivingnote()
    {
        string query = "select poGeneratedDate, ponumber=case when ponumber is null then 'N/A' else ponumber end,podate=convert(varchar,podate,103) from purchase_order where poid=(select poid from RE_DE_NOTE where re_de_id=" + ViewState["RE_DE_ID"].ToString() + ");select NoteCode, NoteDate from RE_DE_NOTE where RE_DE_ID=" + ViewState["RE_DE_ID"].ToString() + "";
        DataSet ds = objdut.GetDataSet(query);
        if (ds.Tables[0].Rows.Count > 0)
        {
            lblponumber.Text = ds.Tables[0].Rows[0]["ponumber"].ToString();
            lblpodate.Text = ds.Tables[0].Rows[0]["podate"].ToString();
            DateTime dt1 = DateTime.Now;
            lblcurrentdate.Text = string.Format("{0:dd/MM/yyyy}", dt1);
            Label1.Text = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(ds.Tables[0].Rows[0]["pogenerateddate"].ToString()));
        }
        if (ds.Tables[1].Rows.Count > 0)
        {
            lblReceiveNo.Text = ds.Tables[1].Rows[0]["NoteCode"].ToString();
            lblredate.Text = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(ds.Tables[1].Rows[0]["NoteDate"].ToString()));
        }

    }

    private void bindcompanyinfo()
    {
        string query = "select com_name, com_address,com_logo,com_email,com_fax,com_mobile, com_website from company_setting";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            lblcaddress.Text = dt.Rows[0]["com_name"].ToString() + "<br>" + dt.Rows[0]["com_address"].ToString();
            lblcemail.Text = dt.Rows[0]["com_email"].ToString();
            lblcfax.Text = dt.Rows[0]["com_fax"].ToString();
            lblCmobile.Text = "+91 " + dt.Rows[0]["com_mobile"].ToString();
            lblcwebsite.Text = dt.Rows[0]["com_website"].ToString();
            conpanylogo.ImageUrl = dt.Rows[0]["com_logo"].ToString();
        }
    }

    protected string Getno()
    {
        ++i;
        return i.ToString();

    }
    protected void txtsameQty_TextChanged(object sender, EventArgs e)
    {
        TextBox txtQTY = (TextBox)sender;

    }

    protected DateTime dateformat(string str)
    {
        string[] str1;
        str1 = str.Split('-', '/');
        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);
    }



    protected void btncancel1_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("ReceivingNot.aspx");
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {

    }

    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {

        }
        if (e.CommandName == "recalculate")
        {

        }

    }

    protected void StateGrid_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {

        }

    }



}