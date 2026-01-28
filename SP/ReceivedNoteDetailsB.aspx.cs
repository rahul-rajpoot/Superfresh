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

public partial class HO_ReceivedNoteDetailsB : System.Web.UI.Page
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
        if (Session["BFID"] != null)
        {
            int redeid = Convert.ToInt32(Request.QueryString[0].ToString());
            ViewState["RE_DE_ID"] = redeid;
            //FillGrid(id);
            pintLink.NavigateUrl = "print/print_RecievedNoteDetailsB.aspx?id=" + redeid;
        }
        else
        {
            Response.Redirect("Login.aspx");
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
            }

        }
    }
    private void bindreapteater()
    {
        string query = "";
        int k = Convert.ToInt32(ViewState["RE_DE_ID"]);
        /*if (k > 1)
        {
            query = "select u.u_code,p.pcode,po.productname,po.unitprice,po.QTY as reqquantity,sum(rd.qty) as dispatch_quantity,po.uid  from re_de_note_details rd,purchase_order_details po,re_de_note r,product_master p,unit_master u  where rd.re_de_id=r.re_de_id and r.poid=po.poid and rd.pid=po.pid and po.pid=p.pid and u.uid=po.uid    group by u.u_code,p.pcode,po.productname,po.unitprice,po.QTY,po.uid ";
        }
        else
        {*/
        query = "select u.u_code,p.pcode,po.productname,po.unitprice,po.QTY as reqquantity,rd.qty as dispatch_quantity,rd.TaxRate,TaxAmount=rd.UnitPrice*rd.taxRate/100,TaxHead=rd.TaxHead,totalMRP=rd.QTY*p.dp,po.uid from re_de_note_details rd,purchase_order_details po,re_de_note r,product_master p,unit_master u where rd.re_de_id=r.re_de_id and r.poid=po.poid and rd.pid=po.pid and po.pid=p.pid and u.uid=po.uid  and rd.re_de_id=" + ViewState["RE_DE_ID"].ToString() + "";
        //}
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }
    }

    private void bindshippinginfo()
    {

        string query = "select V.brname,V.mobileno,fax=case when V.fax=' ' then 'N/A' else v.fax end,v.emailid,address=V.braddress+','+s.statename+','+c.cityname+','+v.pincode  from branch_master V,state s,city c, purchase_order P, re_de_note r  where V.sid=s.sid and v.distid=c.ctid and P.transferto=V.brid and P.poid=R.poid and r.RE_DE_ID=" + ViewState["RE_DE_ID"].ToString() + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            Lblsname.Text = dt.Rows[0]["brname"].ToString();
            Lblscontactno.Text = dt.Rows[0]["mobileno"].ToString();
            Lblemail.Text = dt.Rows[0]["emailid"].ToString();
            Lblsaddress.Text = dt.Rows[0]["address"].ToString();
        }

    }
    //private void bindshippinginfo()
    //{

    //    string query = "select V.brname,V.mobileno,fax=case when V.fax=' ' then 'N/A' else v.fax end,v.emailid,address=V.braddress+','+s.statename+','+c.cityname+','+v.pincode  from branch_master V,state s,city c, purchase_order P, re_de_note r  where V.sid=s.sid and v.distid=c.ctid and P.transferto=V.brid and P.poid=R.poid and   v.franchisee=0 and r.RE_DE_ID=" + ViewState["RE_DE_ID"].ToString() + "";
    //    DataTable dt = objdut.GetDataTable(query);
    //    if (dt.Rows.Count > 0)
    //    {
    //        Lblsname.Text = dt.Rows[0]["brname"].ToString();
    //        Lblscontactno.Text = dt.Rows[0]["mobileno"].ToString();
    //        Lblemail.Text = dt.Rows[0]["emailid"].ToString();
    //        Lblsaddress.Text = dt.Rows[0]["address"].ToString();
    //    }

    //}

    private void bindwarehouseinfo()
    {
        string query = @"select B.brname, B.mobileNo,B.LandLineNo,B.ContactPerson,fax=case when B.fax=' ' then 'N/A' else B.fax end,B.emailID,address=B.braddress+','+s.statename+','+c.cityname+','+B.pincode 
 from Branch_master B,state s,city c, re_de_note r, purchase_order P where P.poid=R.poid and P.transferFrom=B.brid and B.sid=s.sid and B.distid=c.ctid and r.RE_DE_ID=" + ViewState["RE_DE_ID"].ToString() + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            lblwarehousename.Text = dt.Rows[0]["brname"].ToString();
            Lblwcontactno.Text = dt.Rows[0]["mobileNo"].ToString();
            Lblwfax.Text = dt.Rows[0]["fax"].ToString();
            Lblweamil.Text = dt.Rows[0]["emailID"].ToString();
            Lblwaddress.Text = dt.Rows[0]["address"].ToString();
        }
    }
//    private void bindwarehouseinfo()
//    {
//    string query = @"select B.brname, B.mobileNo,B.LandLineNo,B.ContactPerson,fax=case when B.fax=' ' then 'N/A' else B.fax end,B.emailID,address=B.braddress+','+s.statename+','+c.cityname+','+B.pincode 
// from Branch_master B,state s,city c, re_de_note r, purchase_order P where P.poid=R.poid and P.transferFrom=B.brid and B.sid=s.sid and B.distid=c.ctid and r.RE_DE_ID=" + ViewState["RE_DE_ID"].ToString() + "";
//        DataTable dt = objdut.GetDataTable(query);
//        if (dt.Rows.Count > 0)
//        {
//            lblwarehousename.Text = dt.Rows[0]["brname"].ToString();
//            Lblwcontactno.Text = dt.Rows[0]["mobileNo"].ToString();
//            Lblwfax.Text = dt.Rows[0]["fax"].ToString();
//            Lblweamil.Text = dt.Rows[0]["emailID"].ToString();
//            Lblwaddress.Text = dt.Rows[0]["address"].ToString();
//        }
//    }

    private void bindreceivingnote()
    {
        string query = @"select ponumber=case when P.ponumber is null then 'N/A' else ponumber end,podate=convert(varchar,P.podate,103), R.NoteCode, R.recievedOn, U.Username from purchase_order P, re_de_note R, tblUser U where P.poid=R.poid and R.genaratedBy=U.userid and R.RE_DE_ID=" + ViewState["RE_DE_ID"].ToString() + "";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            lblponumber.Text = dt.Rows[0]["ponumber"].ToString();
            lblpodate.Text = dt.Rows[0]["podate"].ToString();
            DateTime dt1 = DateTime.Now;
            lblcurrentdate.Text = string.Format("{0:dd/MM/yyyy}", dt1);
            lblRecNote.Text = dt.Rows[0]["NoteCode"].ToString();
            lblRecNoteDate.Text = string.Format("{0:dd/MM/yyyy}", Convert.ToDateTime(dt.Rows[0]["recievedOn"].ToString()));
            lblGeneratedBy.Text = dt.Rows[0]["UserName"].ToString();
        }
    }

    private void bindcompanyinfo()
    {
        string query = "select comname, comaddress,comlogo,comemail, commobile  from company_master";
        DataTable dt = objdut.GetDataTable(query);
        if (dt.Rows.Count > 0)
        {
            lblcaddress.Text = dt.Rows[0]["comname"].ToString() + "<br>" + dt.Rows[0]["comaddress"].ToString();
            lblcemail.Text = dt.Rows[0]["comemail"].ToString();
          //  lblcfax.Text = dt.Rows[0]["comfax"].ToString();
            lblCmobile.Text = "+91 " + dt.Rows[0]["commobile"].ToString();
           // lblcwebsite.Text = dt.Rows[0]["comwebsite"].ToString();
            conpanylogo.ImageUrl = dt.Rows[0]["comlogo"].ToString();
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