using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class HO_VendormasterRelated : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    int i;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString.Count > 0)
            {
                int vid = Convert.ToInt32(Request.QueryString[0]);
                FillGrid(vid);
            }
        }
    }
    protected string Getno()
    {
        i = i + 1;
        return i.ToString();
    }

    protected void FillGrid(int vid)
    {
        string editdetails = @"select vm.vid, vm.vName,vm.contactperson,odist=d.distname,cdist=d1.distname, vm.oAddress,vm.opincode,vm.omobile,vm.ophone,vm.ofax,vm.oemail,vm.website,vm.caddress,vm.cpincode,vm.cmobile,vm.cphone,VActive=case when vm.isActive=1 then 'Active' else 'Deactive' end ,ocountryname=c.countryname,ostatename=s.statename,ocityname=ci.cityname,ccountryname=c1.countryname,cstatename=s1.statename,ccityname=ci1.cityname from 
           vendor_master vm ,state s, city ci,country c,state s1, city ci1,country c1 ,district d,district d1 where vm.ocid=c.cid and vm.osid=s.sid and vm.octid=ci.ctid and vm.ocid=c1.cid and vm.csid=s1.sid and vm.cctid=ci1.ctid and vm.distid=d.distid and vm.cdistid=d1.distid and VID=" + vid + "";
        DataTable dtdetaisl = objDUT.GetDataTable(editdetails);
        if (dtdetaisl.Rows.Count > 0)
        {
           // txtvendorname.Text ="vName";
            txtvendorname.Text = dtdetaisl.Rows[0]["vName"].ToString();
            txtwebsite.Text = dtdetaisl.Rows[0]["website"].ToString();
            txtpincode.Text = dtdetaisl.Rows[0]["Opincode"].ToString();
            txtphoneno.Text = dtdetaisl.Rows[0]["ophone"].ToString();
            txtemail.Text = dtdetaisl.Rows[0]["oemail"].ToString();
            txtmobile.Text = dtdetaisl.Rows[0]["omobile"].ToString();
            txtfaxno.Text = dtdetaisl.Rows[0]["ofax"].ToString();
            txtoffaddress.Text = dtdetaisl.Rows[0]["oaddress"].ToString();
            ddlcountry.Text = dtdetaisl.Rows[0]["ocountryname"].ToString();
            ddlcountry0.Text = dtdetaisl.Rows[0]["odist"].ToString();
            ddlCState0.Text = dtdetaisl.Rows[0]["cdist"].ToString();
            // bindState(Convert.ToInt32(dtdetaisl.Rows[0]["ocountryname"]));
            ddlstate.Text = dtdetaisl.Rows[0]["ostatename"].ToString();
            //  bindCity(Convert.ToInt32(dtdetaisl.Rows[0]["ostatename"].ToString()));
            ddlcity.Text = dtdetaisl.Rows[0]["ocityname"].ToString();

            txtcperson.Text = dtdetaisl.Rows[0]["contactPerson"].ToString();
            txtCmobile.Text = dtdetaisl.Rows[0]["Cmobile"].ToString();
            txtCPhone.Text = dtdetaisl.Rows[0]["cphone"].ToString();
            txtCAddress.Text = dtdetaisl.Rows[0]["Caddress"].ToString();
            txtCpincode.Text = dtdetaisl.Rows[0]["cpincode"].ToString();
            ddlCCountry.Text = dtdetaisl.Rows[0]["ccountryname"].ToString();
            // bindState1(Convert.ToInt32(dtdetaisl.Rows[0]["ccountryname"]));
            ddlCState.Text = dtdetaisl.Rows[0]["cstatename"].ToString();
            // bindCity1(Convert.ToInt32(dtdetaisl.Rows[0]["cstatename"].ToString()));
            ddlCCity.Text = dtdetaisl.Rows[0]["ccityname"].ToString();
            //if (Convert.ToInt32(dtdetaisl.Rows[0]["isActive"]) == 1)
            //{
            //    rdblist.SelectedValue = "1";
            //}
            //else
            //    rdblist.SelectedValue = "0";
            rdblist.Text = dtdetaisl.Rows[0]["VActive"].ToString();
        }
    }

    protected void btnaddmore_Click(object sender, EventArgs e)
    {

    }
}