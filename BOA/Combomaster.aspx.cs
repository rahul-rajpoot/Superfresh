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
using System.IO;
using System.Xml;
using System.Configuration;

public partial class HO_Combotest : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    DataTable dt;
    DataTable dt1;
    double mrp = 0, me = 0, points = 0, discount = 0, offerprice = 0, subscriptionrs = 0, totaldiscountrs = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ImageButton5.Visible = false;
            FillGrid();
            Session["data"] = null;
            Session["i"] = null;
            autoblank();
        }
    }
    protected void Button3_Click(object sender, ImageClickEventArgs e)
    {
        productC.Visible = true;
        Button3.Visible = false;
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        if (txtskuno.Text.Trim() == "")
        {
            lblStatus.Text = "Please Enter SKU Code !!";
            Label1.Text = "Please Enter SKU Code !!";
            Label1.ForeColor = System.Drawing.Color.Red;
            lblStatus.ForeColor = System.Drawing.Color.Red;
            txtskuno.Focus();
            return;
        }
        //if (txtMRP.Text.Trim() == "" || txtMRP.Text.Trim() == "0.00")
        //{
        //    lblStatus.Text = "Please Enter MRP !!";
        //    Label1.Text = "Please Enter MRP !!";
        //    Label1.ForeColor = System.Drawing.Color.Red;
        //    lblStatus.ForeColor = System.Drawing.Color.Red;
        //    txtMRP.Focus();
        //    return;
        //}
        if (txtqty.Text.Trim() == "" || Convert.ToInt32(txtqty.Text) <= 0 || txtqty.Text.Trim() == "0")
        {
            lblStatus.Text = "Please enter quantity !!";
            Label1.Text = "Please enter quantity !!";
            Label1.ForeColor = System.Drawing.Color.Red;
            lblStatus.ForeColor = System.Drawing.Color.Red;
            txtqty.Focus();
            return;
        }

        if (chekfree.Checked != true)
        {
            if (txtofferprice.Text != "")
            {
                if (Convert.ToDecimal(txtofferprice.Text) <= 0)
                {
                    lblStatus.Text = "Please offer price !!";
                    Label1.Text = "Please offer price !!";
                    Label1.ForeColor = System.Drawing.Color.Red;
                    lblStatus.ForeColor = System.Drawing.Color.Red;
                    txtofferprice.Focus();
                    return;
                }
            }
            else
            {
                lblStatus.Text = "Please offer price !!";
                Label1.Text = "Please offer price !!";
                Label1.ForeColor = System.Drawing.Color.Red;
                lblStatus.ForeColor = System.Drawing.Color.Red;
                txtofferprice.Focus();
                return;
            }
            if (txttotalsubscriptionprice.Text != "")
            {
                if (Convert.ToDecimal(txttotalsubscriptionprice.Text) <= 0)
                {
                    lblStatus.Text = "Please subcription price !!";
                    Label1.Text = "Please subcription price !!";
                    Label1.ForeColor = System.Drawing.Color.Red;
                    lblStatus.ForeColor = System.Drawing.Color.Red;
                    txttotalsubscriptionprice.Focus();
                    return;
                }
            }
            else
            {
                lblStatus.Text = "Please subcription price !!";
                Label1.Text = "Please subcription price !!";
                Label1.ForeColor = System.Drawing.Color.Red;
                lblStatus.ForeColor = System.Drawing.Color.Red;
                txttotalsubscriptionprice.Focus();
                return;
            }
        }
        bindgridview(Convert.ToInt32(ViewState["pid"]));
        Showdetails();
        autoblank();
    }
    protected void autoblank()
    {
        chekfree.Checked = false;
        txtme.Text = "0.00";
        txtskuno.Text = "";
        txtpname.Text = "";
        txtbarcode.Text = "";
        txtMRP.Text = "0.00";
        txtMRPM.Text = "0.00";
        txtofferpriceM.Text = "0.00";
        txtofferprice.Text = "0.00";
        txtqty.Text = "0";
        txttotalsubscriptionprice.Text = "0.00";
        txttotalsubscriptionpriceM.Text = "0";
        txtme.Text = "0";
        txtmeM.Text = "0";
        txtpdpcommissionM.Text = "0";
        txtpdpcommissionMM.Text = "0";
    }
    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        autoblank();
    }
    private string xmlBuild()
    {
        string XMLD = "";
        XmlDocument xmldoc = new XmlDocument();
        XmlElement RootNode = xmldoc.CreateElement("Product");
        xmldoc.AppendChild(RootNode);

        foreach (RepeaterItem ri in Cart_Rep.Items)
        {
            HiddenField pid = ri.FindControl("HiddenField1") as HiddenField;
            Label lblmrp = ri.FindControl("lblmrp") as Label;
            Label lblme = ri.FindControl("lblme") as Label;
            Label lblbv = ri.FindControl("lblbv") as Label;
            Label lblqty = ri.FindControl("lblqty") as Label;
            Label lbldiscountrs = ri.FindControl("lbldiscountrs") as Label;
            XmlElement childNode = xmldoc.CreateElement("ProductDetails");
            childNode.SetAttribute("pid", pid.Value);
            childNode.SetAttribute("mrp", lblmrp.Text);
            childNode.SetAttribute("me", lblme.Text);
            childNode.SetAttribute("points", "0");
            childNode.SetAttribute("qty", lblqty.Text);
            childNode.SetAttribute("CDPorSP", lbldiscountrs.Text);
            RootNode.AppendChild(childNode);
        }
        XMLD = xmldoc.OuterXml;
        return XMLD;
    }
    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {
        if (txtcomboname.Text.Trim() == "")
        {
            lblStatus.Text = "Please enter combo name !!";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            Label1.Text = "Please enter combo name !!";
            Label1.ForeColor = System.Drawing.Color.Red;
            txtcomboname.Focus();
            return;
        }
        else
        {
            int b = Convert.ToInt32(objDUT.GetScalar("select count(*) from combo_master where name='" + txtcomboname.Text.Trim() + "'"));
            if (b > 0)
            {
                lblStatus.Text = "Combo name already exist !!";
                lblStatus.ForeColor = System.Drawing.Color.Red;
                Label1.Text = "Combo name already exist !!";
                Label1.ForeColor = System.Drawing.Color.Red;
                txtcomboname.Focus();
                return;
            }
        }
        if (txtdescription.Text.Trim() == "")
        {
            lblStatus.Text = "Please Enter Description !!";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            txtdescription.Focus();
            return;
        }
        if (txtcombomrp.Text.Trim() != "")
        {
            if (Convert.ToDecimal(txtcombomrp.Text.Trim()) <= 0)
            {
                lblStatus.Text = "Please Enter Valid Combo MRP !!";
                lblStatus.ForeColor = System.Drawing.Color.Red;
                Label1.Text = "Please Enter Valid Combo MRP !!";
                Label1.ForeColor = System.Drawing.Color.Red;
                txtcombomrp.Focus();
                return;
            }
        }
        else
        {
            lblStatus.Text = "Please Enter Combo MRP !!";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            Label1.Text = "Please Enter Combo MRP !!";
            Label1.ForeColor = System.Drawing.Color.Red;
            txtcombomrp.Focus();
            return;
        }
        if (txtcombome.Text.Trim() != "")
        {
            if (Convert.ToDecimal(txtcombome.Text.Trim()) <= 0)
            {
                lblStatus.Text = "Please Enter Valid Combo ME !!";
                lblStatus.ForeColor = System.Drawing.Color.Red;
                Label1.Text = "Please Enter Valid Combo ME  !!";
                Label1.ForeColor = System.Drawing.Color.Red;
                txtcombome.Focus();
                return;
            }
        }
        else
        {
            lblStatus.Text = "Please Enter Combo ME !!";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            Label1.Text = "Please Enter Combo ME  !!";
            Label1.ForeColor = System.Drawing.Color.Red;
            txtcombome.Focus();
            return;
        }
        if (txtcombosubscription.Text.Trim() != "")
        {
            if (Convert.ToDecimal(txtcombosubscription.Text.Trim()) <= 0)
            {
                lblStatus.Text = "Please Enter Valid Subsciption Price !!";
                lblStatus.ForeColor = System.Drawing.Color.Red;
                Label1.Text = "Please Enter Valid Subsciption Price !!";
                Label1.ForeColor = System.Drawing.Color.Red;
                txtcombosubscription.Focus();
                return;
            }
        }
        else
        {
            lblStatus.Text = "Please Enter Subsciption Price !!";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            Label1.Text = "Please Enter Subsciption Price !!";
            Label1.ForeColor = System.Drawing.Color.Red;
            txtcombosubscription.Focus();
            return;
 
        }

        if (txtpdpcommisionC.Text.Trim() != "0.00")
        {
            if (Convert.ToDecimal(txtpdpcommisionC.Text.Trim()) <= 0)
            {
                lblStatus.Text = "Please Enter Valid PDP Commission Price !!";
                lblStatus.ForeColor = System.Drawing.Color.Red;
                Label1.Text = "Please Enter Valid PDP Commission Price !!";
                Label1.ForeColor = System.Drawing.Color.Red;
                txtpdpcommisionC.Focus();
                return;
            }
        }
        else
        {
            lblStatus.Text = "Please Enter PDP Commission Price !!";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            Label1.Text = "Please  Enter PDP Commission Price !!";
            Label1.ForeColor = System.Drawing.Color.Red;
            txtpdpcommisionC.Focus();
            return;

        }
        string xmldocument = xmlBuild();
        try
        {
            if (xmldocument != "")
            {
                string spName = "uspcreatecombo";
                SqlParameter[] parram = new SqlParameter[12];
                parram[0] = new SqlParameter("@totalAmount", SqlDbType.Money);
                parram[0].Value = Convert.ToDouble(txtcombomrp.Text.Trim());
                parram[1] = new SqlParameter("@totalbv", SqlDbType.Money);
                parram[1].Value = Convert.ToDouble(0);
                parram[2] = new SqlParameter("@totalme", SqlDbType.Money);
                parram[2].Value = Convert.ToDouble(txtcombome.Text.Trim());
                parram[3] = new SqlParameter("@totalofferdiscount", SqlDbType.Money);
                parram[3].Value = Convert.ToDouble(txtcomboofferprice.Text.Trim());
                parram[4] = new SqlParameter("@comboname", SqlDbType.VarChar, 100);
                parram[4].Value = txtcomboname.Text.Trim();
                parram[5] = new SqlParameter("@combocode", SqlDbType.VarChar, 100);
                parram[5].Value = "";
                parram[6] = new SqlParameter("@isactive", SqlDbType.Int);
                parram[6].Value = rbdstatus.SelectedValue;
                parram[7] = new SqlParameter("@description", SqlDbType.NVarChar, 10000);
                parram[7].Value = txtdescription.Text;
                parram[8] = new SqlParameter("@ProductXML", SqlDbType.NVarChar, 80000);
                parram[8].Value = xmldocument;
                parram[9] = new SqlParameter("@totalSubprice", SqlDbType.Money);
                parram[9].Value = Convert.ToDouble(txtcombosubscription.Text.Trim());
                parram[10] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                parram[10].Direction = ParameterDirection.Output;
                parram[11] = new SqlParameter("@DmarginAmount", SqlDbType.Money);
                parram[11].Value = Convert.ToDouble(txtpdpcommisionC.Text.Trim());
                int Result = objDUT.ExecuteSqlSP(parram, spName);
                if (Result > 0)
                {
                    int maxcomboid = Convert.ToInt32(objDUT.GetScalar("select max(coid) from combo_master"));
                    if (fuimage.HasFile)
                    {
                        uploadimage1(Convert.ToInt32(maxcomboid));
                    }
                    lblStatus.Text = "Combo created Successfully !!";
                    Label1.Text = "Combo created Successfully !! ";
                    lblStatus.ForeColor = System.Drawing.Color.Green;
                    Label1.ForeColor = System.Drawing.Color.Green;
                    Session["Data"] = null;
                    ImageButton3.Enabled = false;
                    return;
                }
            }
        }
        catch (Exception ex)
        {

        }
    }
    protected void FillGrid()
    {
        string qyery = "select SNo=0, Pactive=case when cm.isActive=1 then 'Active' else 'Deactive' end,p.pid,p.pcode,p.pname,p.pcode,p.mrp,expenserate=(p.expenserate),point=0,cm.code,cm.ME,cm.coid, cm.name,discount='0',cm.no_of_product,cm.mrp,cm.description  from combo_master cm,product_master p where cm.comboPid=p.pid order by p.pname ";
        DataTable dt = objDUT.GetDataTable(qyery);
        if (dt.Rows.Count > 0)
        {
            StateGrid.DataSource = dt;
            StateGrid.DataBind();
        }
        else
        {
            //lblMsg.Text = "Record is not available !!";
            //lblMsg.ForeColor = System.Drawing.Color.Red;
        }

    }
    protected void uploadimage1(long pid)
    {
        string filename = pid + "_" + ".jpg";
        string s = Server.MapPath("~");
        string folderPath = s + "\\" + "comboimage";
        folderPath = folderPath + "\\" + pid.ToString();
        if (!Directory.Exists(folderPath))
        {
            Directory.CreateDirectory(folderPath);
        }
        string file = folderPath + "\\" + filename;
        string imgurl = "~" + "//" + "comboimage" + "//" + pid + "//" + filename;
        fuimage.PostedFile.SaveAs(file);
        string str = "update combo_master  set combo_image='" + imgurl + "' where coid=" + pid + "";
        int result = Convert.ToInt32(objDUT.ExecuteSql(str));
    }
    protected void ImageButton4_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("combomaster.aspx");
    }
    protected void Cart_Rep_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "del")
        {
            int i = int.Parse(e.CommandArgument.ToString());
            DataTable dt = (DataTable)Session["Data"];
            dt.Rows[i].Delete();
            dt.AcceptChanges();
            Session["i"] = (int)Session["i"] - 1;
            Session["data"] = dt;
            if (dt.Rows.Count > 0)
            {
                Cart_Rep.DataSource = dt;
                Cart_Rep.DataBind();
                Cart_Rep.Visible = true;
            }
            else
            {
                Cart_Rep.DataSource = null;
                Cart_Rep.DataBind();
                Session["data"] = null;
            }
            Showdetails();
        }
    }
    protected void Showdetails()
    {
        mrp = 0;
        me = 0;
        discount = 0;
        offerprice = 0;
        subscriptionrs = 0;
        totaldiscountrs = 0;
        decimal mrpCOM = 0;
        decimal meCOM = 0;
        decimal discountCOM = 0;
        decimal offerpriceCOM = 0;
        decimal subscriptionrsCOM = 0;
        decimal totaldiscountrsCOM = 0;
        decimal totalPDPcom = 0;
        int totalitem = 0, totalpiece = 0;
        foreach (RepeaterItem rep in Cart_Rep.Items)
        {
            Label lblmrp = rep.FindControl("lblmrp") as Label;
            Label lblme = rep.FindControl("lblme") as Label;
            Label lblofferprice = rep.FindControl("lblofferprice") as Label;
            Label lblsubscription = rep.FindControl("lbldiscount") as Label;
            Label lbldiscountrs =rep.FindControl("lbldiscountrs") as Label;
            Label lblqty = rep.FindControl("lblqty") as Label;
            Label lblamount = rep.FindControl("lblamount") as Label;
            HiddenField HiddenField1 = rep.FindControl("HiddenField1") as HiddenField;
            DataTable dtrep = objDUT.GetDataTable("select expenserate,mrp,Dmargin,offerprice=(mrp-(mrp*directdiscount/100)), sp=((mrp-(mrp*directdiscount/100))-((mrp-(mrp*directdiscount/100))*companydiscount/100)),directdiscount,companydiscount from product_master where pid=" + HiddenField1.Value + "");
            if (dtrep.Rows.Count > 0)
            {
                mrp = mrp + Convert.ToDouble(dtrep.Rows[0]["mrp"]) * Convert.ToInt32(lblqty.Text);
                me = me + Convert.ToDouble(dtrep.Rows[0]["expenserate"]) * Convert.ToInt32(lblqty.Text);
                //discount = discount + Convert.ToDouble(lbldiscount.Text) * Convert.ToInt32(lblqty.Text);
                offerprice = offerprice + Convert.ToDouble(dtrep.Rows[0]["offerprice"]) * Convert.ToInt32(lblqty.Text);
                subscriptionrs = subscriptionrs + ((Convert.ToDouble(dtrep.Rows[0]["sp"]) * Convert.ToInt32(lblqty.Text)));
                totalitem = totalitem + 1;
                totalPDPcom = totalPDPcom + (((Convert.ToDecimal(dtrep.Rows[0]["sp"]) * Convert.ToDecimal(dtrep.Rows[0]["dmargin"].ToString())) / 100)* Convert.ToInt32(lblqty.Text));
            }
            mrpCOM = mrpCOM + Convert.ToDecimal(lblmrp.Text) * Convert.ToInt32(lblqty.Text);
            offerpriceCOM = offerpriceCOM + Convert.ToDecimal(lblofferprice.Text) * Convert.ToInt32(lblqty.Text);
            meCOM = meCOM + Convert.ToDecimal(lblme.Text) * Convert.ToInt32(lblqty.Text);
            subscriptionrsCOM = subscriptionrsCOM + Convert.ToDecimal(lbldiscountrs.Text) * Convert.ToInt32(lblqty.Text);
            txtpdpcommisionMC.Text = String.Format("{0:f}", totalPDPcom);
            txtpdpcommisionC.Text = String.Format("{0:f}", totalPDPcom);
               

            totaldiscountrsCOM = totaldiscountrsCOM + Convert.ToDecimal(lblamount.Text) ;
            totalpiece = totalpiece + Convert.ToInt32(lblqty.Text);
        }
        //Combo SUM
        txtcombomrp.Text = string.Format("{0:f}", mrpCOM);
        txtcombome.Text = string.Format("{0:f}", meCOM);
        txtcomboofferprice.Text = string.Format("{0:f}", offerpriceCOM);
        txtcombosubscription.Text = string.Format("{0:f}", totaldiscountrsCOM);
      //  txttotalofferprice.Text = string.Format("{0:f}", mrpCOM);
        //
        txttotalMRP.Text = string.Format("{0:f}", mrp);
        txttotalme.Text = string.Format("{0:f}", me);
        txttotaldiscount.Text = string.Format("{0:f}", subscriptionrs);
        txttotalofferprice.Text = string.Format("{0:f}", offerprice);
        txttotalsubscriptionprice.Text = string.Format("{0:f}", offerprice - subscriptionrs);
        lblpiece.Text = string.Format("{0:0}", totalpiece);
        lblitem.Text = string.Format("{0:0}", totalitem);
    }
    protected void txtskucode_TextChanged(object sender, EventArgs e)
    {
        if (txtpname.Text.Trim() != "")
        {
            //___________________
            string SKUNOa;
            string[] pname = txtpname.Text.Split('(');

            string strp = "Select pid,pcode,pname,barcode from product_master where pname='" + pname[0].ToString() + "'";
            DataTable dtpdetails = objDUT.GetDataTable(strp);
            if (dtpdetails.Rows.Count > 0)
            {
                txtskuno.Text = dtpdetails.Rows[0]["pcode"].ToString();
                txtpname.Text = dtpdetails.Rows[0]["pname"].ToString();
                txtbarcode.Text = dtpdetails.Rows[0]["barcode"].ToString();
            }
            else
            {
                lblStatus.Text = "Enter valid Product Name !!";
                txtpname.Focus();
                Label1.Text = "Enter valid Product Name !!";
                txtpname.Focus();
                return;
            }
            int pid = Convert.ToInt32(objDUT.GetScalar("select pid from product_master where pcode='" + txtskuno.Text.Trim() + "'").ToString());
            ViewState["pid"] = pid;
            DataTable dtproduct = objDUT.GetDataTable("select expenserate,mrp,dmargin,directdiscount,companydiscount from product_master where pcode='" + txtskuno.Text.Trim() + "'");
            if (dtproduct.Rows.Count > 0)
            {
                txtmeM.Text = String.Format("{0:f}", dtproduct.Rows[0]["expenserate"]);
                txtme.Text = String.Format("{0:f}", dtproduct.Rows[0]["expenserate"]);
                txtMRPM.Text = String.Format("{0:f}", dtproduct.Rows[0]["mrp"]);
                txtMRP.Text = String.Format("{0:f}", dtproduct.Rows[0]["mrp"]);
                txtofferpriceM.Text = String.Format("{0:f}", Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) - ((Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) * Convert.ToDouble(dtproduct.Rows[0]["directdiscount"].ToString())) / 100));
                //txtofferprice.Text = String.Format("{0:f}", Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) - ((Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) * Convert.ToDouble(dtproduct.Rows[0]["directdiscount"].ToString())) / 100));
                txttotalsubscriptionpriceM.Text = String.Format("{0:f}", Convert.ToDouble(txtofferpriceM.Text) - ((Convert.ToDouble(txtofferpriceM.Text) * Convert.ToDouble(dtproduct.Rows[0]["companydiscount"].ToString())) / 100));
               // txttotalsubscriptionprice.Text = String.Format("{0:f}", Convert.ToDouble(txtofferprice.Text) - ((Convert.ToDouble(txtofferprice.Text) * Convert.ToDouble(dtproduct.Rows[0]["companydiscount"].ToString())) / 100));
                txtpdpcommissionM.Text = String.Format("{0:f}",  (Convert.ToDouble(txttotalsubscriptionpriceM.Text) * Convert.ToDouble(dtproduct.Rows[0]["dmargin"].ToString())) / 100);
                txtpdpcommissionMM.Text = String.Format("{0:f}", (Convert.ToDouble(txttotalsubscriptionpriceM.Text) * Convert.ToDouble(dtproduct.Rows[0]["dmargin"].ToString())) / 100);
                txtqty.Text = "1";
            }
            else
            {
                lblStatus.Text = "Enter valid SKU No. !!";
                txtskuno.Focus();
                Label1.Text = "Enter valid SKU No. !!";
                txtskuno.Focus();
                return;
            }
        }
    }
    //___________________product List__________________________
    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    //public static List<string> getproductList(string prefixText, int count, string contextKey,string catid,string subcatid)
    public static List<string> getproductList(string prefixText, int count, string contextKey)
    {

        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {

                string cmdText = "select pm.pid,pm.pcode,(pm.Pname+' (MRP: '+cast(pm.Mrp as varchar)+'/-)') as 'pnamemrp',pm.pname from product_master pm where pm.pActive=1 and usedascombo=0 and pm.pname like @SearchText + '%'";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                //if (contextKey != "0" || contextKey != null)
                //{
                //    cmdText += " and sm.brid=@brid";
                //    cmd.Parameters.AddWithValue("@brid", contextKey);
                //}
               //cmdText += " group by pm.pid,pm.pname,pm.pcode,pm.mrp order by pm.pname";
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> productnames = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        //productnames.Add(sdr["pcode"].ToString());
                        productnames.Add(AjaxControlToolkit.AutoCompleteExtender.CreateAutoCompleteItem(sdr["pnamemrp"].ToString(), sdr["pid"].ToString()));
                    }
                }
                conn.Close();
                return productnames;
            }
        }

    }
    //_________________webmethod_____________________

    [System.Web.Script.Services.ScriptMethod()]
    [System.Web.Services.WebMethod]
    public static List<string> GetSKUNOList(string prefixText, int count, string contextKey)
    {
        using (SqlConnection conn = new SqlConnection())
        {
            conn.ConnectionString = ConfigurationManager.AppSettings["ConnectionString"].ToString();
            using (SqlCommand cmd = new SqlCommand())
            {
                string cmdText = "select (p.pcode+' (MRP: '+cast(p.Mrp as varchar)+'/-)') as 'pcode',p.pname from product_master p where p.pcode like @SearchText + '%' and isnull(usedascombo,0)<>1";
                cmd.Parameters.AddWithValue("@SearchText", prefixText);
                if (contextKey != "0")
                {

                }
                cmd.CommandText = cmdText;
                cmd.Connection = conn;
                conn.Open();
                List<string> customers = new List<string>();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        customers.Add(sdr["pcode"].ToString());
                    }
                }
                conn.Close();
                return customers;
            }
        }
    }

    //_______________________________________________
    public void bindgridview(int pid)
    {
        if (Session["Data"] == null)
        {
            if (pid == 0)
            {
                Response.Redirect("Combomaster.aspx");
            }
            else
            {
                dt = new DataTable();
                Session["i"] = 0;
                dt.Columns.Add("SNo", typeof(int));
                dt.Columns.Add("pid", typeof(int));
                dt.Columns.Add("pcode", typeof(string));
                dt.Columns.Add("pname", typeof(string));
                dt.Columns.Add("MRP", typeof(decimal));
                dt.Columns.Add("expenserate", typeof(decimal));
                dt.Columns.Add("offerprice", typeof(decimal));
                dt.Columns.Add("subscriptiondiscount", typeof(decimal));
                dt.Columns.Add("subscriptiondiscountrs", typeof(decimal));
                dt.Columns.Add("QTY", typeof(int));
                dt.Columns.Add("Amount", typeof(decimal));
                Session["Data"] = dt;
            }
        }
        else
        {
            dt = (DataTable)Session["Data"];
            Cart_Rep.DataSource = dt;
            Cart_Rep.DataBind();
            Cart_Rep.Visible = true;
            trcart.Visible = true;
            trcart1.Visible = true;
        }
        /////
        if (pid != 0)
        {
            int count = 0;
            if (dt.Rows.Count > 0)
            {
                for (int l = 0; l < dt.Rows.Count; l++)
                {
                    int pid1 = Convert.ToInt32(dt.Rows[l]["pid"].ToString());
                    if (pid == pid1)
                    {
                        count = 1;
                    }
                }
                if (count == 0)
                {
                    DataTable dtsdr = objDUT.GetDataTable("Select pid,expenserate,mrp,pcode,pname,directdiscount,companydiscount from product_master where pid=" + pid + "");
                    DataRow myrow = dt.NewRow();
                    Session["i"] = (int)Session["i"] + 1;
                    int j = (int)Session["i"];
                    myrow[0] = j;
                    myrow[1] = dtsdr.Rows[0]["pid"].ToString();
                    myrow[2] = dtsdr.Rows[0]["pcode"].ToString();
                    myrow[3] = dtsdr.Rows[0]["pname"].ToString();
                    myrow[4] = string.Format("{0:f}", txtMRP.Text);
                    myrow[5] = string.Format("{0:f}", txtme.Text);
                    myrow[6] = string.Format("{0:0}", txtofferprice.Text);
                    myrow[7] = string.Format("{0:f}", 0);
                    myrow[8] = string.Format("{0:f}", txttotalsubscriptionprice.Text);
                    myrow[9] = Convert.ToInt32(txtqty.Text);
                    myrow[10] = string.Format("{0:f}", Convert.ToInt32(txtqty.Text)*Convert.ToDecimal(txttotalsubscriptionprice.Text));
                               
                   
                    dt.Rows.Add(myrow);
                    dt.AcceptChanges();
                    Session["Data"] = dt;
                }
                Cart_Rep.DataSource = dt;
                Cart_Rep.DataBind();
                Cart_Rep.Visible = true;
                trcart.Visible = true;
                trcart1.Visible = true;
            }
            else
            {
                DataTable dtsdr = objDUT.GetDataTable("Select pid,expenserate,mrp,pcode,pname,directdiscount,companydiscount from product_master where pid=" + pid + "");
                DataRow myrow = dt.NewRow();
                if (Cart_Rep.Items.Count > 0)
                {
                    foreach (RepeaterItem dr in Cart_Rep.Items)
                    {
                        Label lblmrp = (Label)dr.FindControl("lblmrp");
                        if (lblmrp.Text != "0")
                        {
                            if (dtsdr.Rows.Count > 0)
                            {
                                Session["i"] = (int)Session["i"] + 1;
                                int j = (int)Session["i"];
                                myrow[0] = j;
                                myrow[1] = dtsdr.Rows[0]["pid"].ToString();
                                myrow[2] = dtsdr.Rows[0]["pcode"].ToString();
                                myrow[3] = dtsdr.Rows[0]["pname"].ToString();

                                myrow[4] = string.Format("{0:f}", txtMRP.Text);
                                myrow[5] = string.Format("{0:f}", txtme.Text);
                                myrow[6] = string.Format("{0:0}", txtofferprice.Text);
                                myrow[7] = string.Format("{0:f}", 0);
                                myrow[8] = string.Format("{0:f}", txttotalsubscriptionprice.Text);
                                myrow[9] = Convert.ToInt32(txtqty.Text);
                                myrow[10] = string.Format("{0:f}", Convert.ToInt32(txtqty.Text) * Convert.ToDecimal(txttotalsubscriptionprice.Text));

                                dt.Rows.Add(myrow);
                                dt.AcceptChanges();
                                Session["Data"] = dt;
                            }
                        }
                    }
                }
                else
                {
                    Session["i"] = (int)Session["i"] + 1;
                    int j = (int)Session["i"];
                    myrow[0] = j;
                    myrow[1] = dtsdr.Rows[0]["pid"].ToString();
                    myrow[2] = dtsdr.Rows[0]["pcode"].ToString();
                    myrow[3] = dtsdr.Rows[0]["pname"].ToString();
                    myrow[4] = string.Format("{0:f}", txtMRP.Text);
                    myrow[5] = string.Format("{0:f}", txtme.Text);
                    myrow[6] = string.Format("{0:0}", txtofferprice.Text);
                    myrow[7] = string.Format("{0:f}", 0);
                    myrow[8] = string.Format("{0:f}", txttotalsubscriptionprice.Text);
                    myrow[9] = Convert.ToInt32(txtqty.Text);
                    myrow[10] = string.Format("{0:f}", Convert.ToInt32(txtqty.Text) * Convert.ToDecimal(txttotalsubscriptionprice.Text));
                               
                    dt.Rows.Add(myrow);
                    dt.AcceptChanges();
                    Session["Data"] = dt;
                }
                Cart_Rep.DataSource = dt;
                Cart_Rep.DataBind();
                Cart_Rep.Visible = true;
                trcart.Visible = true;
                trcart1.Visible = true;
            }
        }
    }
    protected void StateGrid_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Edit")
        {
            Button3.Visible = false;
            ImageButton3.Visible = false;
            ImageButton5.Visible = true;
            productC.Visible = true;
            ViewState["Coid"] = e.CommandArgument.ToString();
            bindgrid(Convert.ToInt32(e.CommandArgument.ToString()));
            string details = "Select * from combo_master where Coid=" + e.CommandArgument.ToString() + " ";
            ////  string details = "select cm.coid,cm.code,cm.name,cm.mid,cm.mrp,cm.DA,cm.Description,cm.IsActive,Pactive=case when cm.IsActive=1 then 'Active' else 'Deactive' end,CopmName=cs.name,cs.CSID,Membname=ms.name from combo_master cm  inner join  membership_details ms on ms.Mid=cm.MID inner join Company_Subscription cs on cs.CSID=ms.CSID where cm.Coid=" + e.CommandArgument.ToString() + "";
            DataTable dt1 = objDUT.GetDataTable(details);
            if (dt1.Rows.Count > 0)
            {
                //txtcombocode1.Text = dt1.Rows[0]["code"].ToString();
                txtcomboname.Text = dt1.Rows[0]["name"].ToString();
                txttotalme.Text = String.Format("{0:f}", dt1.Rows[0]["ME"]);
                txttotalMRP.Text = String.Format("{0:f}", dt1.Rows[0]["mrp"]);
                txtdescription.Text = dt1.Rows[0]["Description"].ToString();
                if (Convert.ToInt32(dt1.Rows[0]["IsActive"]) == 1)
                {
                    rbdstatus.SelectedValue = "1";
                }
                else
                {
                    rbdstatus.SelectedValue = "0";
                }
            }
        }
        if (e.CommandName == "Deactivate")
        {
            int i = objDUT.ExecuteSql("update combo_master set isactive=0 where coid=" + e.CommandArgument.ToString() + "");
            if (i == 1)
                FillGrid();
            Utility.ViewAlertMessage(this.Master.Page, "COMBO Deactivated Successfully");
        }
        if (e.CommandName == "Activate")
        {
            int i = objDUT.ExecuteSql("update combo_master set isactive=1 where coid=" + e.CommandArgument.ToString() + "");
            if (i == 1)

                FillGrid();
            Utility.ViewAlertMessage(this.Master.Page, "COMBO  Activated Successfully");
        }
    }
    protected void bindgrid(int coid)
    {
        trcart.Visible = true;
        Cart_Rep.Visible = true;
        DataTable dtcart = objDUT.GetDataTable("select SNo=0,c.pid,pcode=(select pcode from product_master where pid=c.pid),c.mrp,expenserate=(c.me),point=0,qty=c.quantity,Discount=0 from combo_details c where c.coid=" + coid + " and c.isactive=1 and isdeleted=0");
        if (dtcart.Rows.Count > 0)
        {
            Cart_Rep.DataSource = dtcart;
            Session["data"] = dtcart;
            Session["i"] = dtcart.Rows.Count - 1;
            Cart_Rep.DataBind();
        }
    }
    protected void ImageButton5_Click(object sender, ImageClickEventArgs e)
    {
        if (txtcomboname.Text.Trim() == "")
        {
            lblStatus.Text = "Please enter combo name !!";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            Label1.Text = "Please enter combo name !!";
            Label1.ForeColor = System.Drawing.Color.Red;
            txtcomboname.Focus();
            return;
        }
        if (txtdescription.Text.Trim() == "")
        {
            lblStatus.Text = "Please Enter Description !!";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            txtdescription.Focus();
            return;
        }
        if (txtcombomrp.Text.Trim() == "0.00" || txtcombomrp.Text.Trim() == "")
        {
            lblStatus.Text = "Please Enter Combo MRP !!";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            Label1.Text = "Please Enter Combo MRP !!";
            Label1.ForeColor = System.Drawing.Color.Red;
            txtcombomrp.Focus();
            return;
        }
        if (txtcombome.Text.Trim() == "0.00" || txtcombome.Text.Trim() == "")
        {
            lblStatus.Text = "Please Enter Combo ME !!";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            Label1.Text = "Please Enter Combo ME  !!";
            Label1.ForeColor = System.Drawing.Color.Red;
            txtcombome.Focus();
            return;
        }
        string xmldocument = xmlBuild();
        try
        {
            if (xmldocument != "")
            {
                string spName = "uspupdatecombo";
                SqlParameter[] parram = new SqlParameter[11];
                parram[0] = new SqlParameter("@totalAmount", SqlDbType.Money);
                parram[0].Value = Convert.ToDouble(txtcombomrp.Text);
                parram[1] = new SqlParameter("@totalbv", SqlDbType.Money);
                parram[1].Value = Convert.ToDouble(0);
                parram[2] = new SqlParameter("@totalme", SqlDbType.Money);
                parram[2].Value = Convert.ToDouble(txtcombome.Text);
                parram[3] = new SqlParameter("@totaldiscount", SqlDbType.Money);
                parram[3].Value = 0;
                parram[4] = new SqlParameter("@comboname", SqlDbType.VarChar, 100);
                parram[4].Value = txtcomboname.Text.Trim();
                parram[5] = new SqlParameter("@combocode", SqlDbType.VarChar, 100);
                parram[5].Value = "";
                parram[6] = new SqlParameter("@isactive", SqlDbType.Int);
                parram[6].Value = rbdstatus.SelectedValue;
                parram[7] = new SqlParameter("@description", SqlDbType.NVarChar, 10000);
                parram[7].Value = txtdescription.Text;
                parram[8] = new SqlParameter("@ProductXML", SqlDbType.NVarChar, 80000);
                parram[8].Value = xmldocument;
                parram[9] = new SqlParameter("@comboid", SqlDbType.Int, 4);
                parram[9].Value = Convert.ToInt32(ViewState["Coid"].ToString());
                parram[10] = new SqlParameter("@intResult", SqlDbType.Int, 4);
                parram[10].Direction = ParameterDirection.Output;
                int Result = objDUT.ExecuteSqlSP(parram, spName);
                if (Result > 0)
                {
                    int maxcomboid = Convert.ToInt32(ViewState["Coid"].ToString());
                    if (fuimage.HasFile)
                    {
                        uploadimage1(Convert.ToInt32(maxcomboid));
                    }
                    lblStatus.Text = "Combo Update Successfully !!";
                    Label1.Text = "Combo Update Successfully !! ";
                    lblStatus.ForeColor = System.Drawing.Color.Green;
                    Label1.ForeColor = System.Drawing.Color.Green;
                    Session["Data"] = null;
                    Session["i"] = null;
                    ImageButton3.Enabled = false;
                    return;
                }
            }
        }
        catch (Exception ex)
        {

        }
    }
   /* protected void txtcomboofferdiscount_TextChanged(object sender, EventArgs e)
    {
        if (txtcomboofferdiscount.Text != "")
        {
            txtcomboofferprice.Text = string.Format("{0:f}", Convert.ToDouble(txtcombomrp.Text) - (Convert.ToDouble(txtcombomrp.Text) * Convert.ToDouble(txtcomboofferdiscount.Text)) / 100);
            txtcombosubscription.Text = string.Format("{0:f}", (Convert.ToDouble(txtcombomrp.Text) - (Convert.ToDouble(txtcombomrp.Text) * Convert.ToDouble(txtcomboofferdiscount.Text)) / 100) );
            txtcombosubscription.Text=string.Format("{0:f}",(Convert.ToDouble(txtcombosubscription.Text)-(Convert.ToDouble(txtcombosubscription.Text)*Convert.ToDouble(txtcombodiscount.Text)/100)));
        }
    }
    protected void txtcombomrp_TextChanged(object sender, EventArgs e)
    {
        if (txtcombomrp.Text != "")
        {
            txtcomboofferprice.Text = string.Format("{0:f}", Convert.ToDouble(txtcombomrp.Text) - (Convert.ToDouble(txtcombomrp.Text) * Convert.ToDouble(txtcomboofferdiscount.Text)) / 100);
            txtcombosubscription.Text = string.Format("{0:f}", Convert.ToDouble(txtcombomrp.Text) - (Convert.ToDouble(txtcombomrp.Text) * Convert.ToDouble(txtcombodiscount.Text)) / 100);
        }
    }
    protected void txtcombodiscount_TextChanged(object sender, EventArgs e)
    {
        if (txtcombodiscount.Text != "")
        {
            txtcombosubscription.Text = string.Format("{0:f}", Convert.ToDouble(txtcombosubscription.Text) - (Convert.ToDouble(txtcombosubscription.Text) * Convert.ToDouble(txtcombodiscount.Text)) / 100);
        }
    }
    */
    protected void txtbarcode_TextChanged(object sender, EventArgs e)
    {
        if (txtbarcode.Text.Trim() != "")
        {
            //___________________


            string strp = "Select pid,pcode,pname,barcode from product_master where barcode='" + txtbarcode.Text.Trim() + "'";
            DataTable dtpdetails = objDUT.GetDataTable(strp);
            if (dtpdetails.Rows.Count > 0)
            {
                txtskuno.Text = dtpdetails.Rows[0]["pcode"].ToString();
                txtpname.Text = dtpdetails.Rows[0]["pname"].ToString();
                txtbarcode.Text = dtpdetails.Rows[0]["barcode"].ToString();
            }
            else
            {
                lblStatus.Text = "Enter valid Product Name !!";
                txtpname.Focus();
                Label1.Text = "Enter valid Product Name !!";
                txtpname.Focus();
                return;
            }
            int pid = Convert.ToInt32(objDUT.GetScalar("select pid from product_master where pcode='" + txtskuno.Text.Trim() + "'").ToString());
            ViewState["pid"] = pid;
            DataTable dtproduct = objDUT.GetDataTable("select expenserate,mrp,dmargin,directdiscount,companydiscount from product_master where pcode='" + txtskuno.Text.Trim() + "'");
            if (dtproduct.Rows.Count > 0)
            {
                txtme.Text = String.Format("{0:f}", dtproduct.Rows[0]["expenserate"]);
                txtmeM.Text = String.Format("{0:f}", dtproduct.Rows[0]["expenserate"]);
                txtMRPM.Text = String.Format("{0:f}", dtproduct.Rows[0]["mrp"]);
                txtMRP.Text = String.Format("{0:f}", dtproduct.Rows[0]["mrp"]);
                txtofferpriceM.Text = String.Format("{0:f}", Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) - ((Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) * Convert.ToDouble(dtproduct.Rows[0]["directdiscount"].ToString())) / 100));
                //txtofferprice.Text = String.Format("{0:f}", Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) - ((Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) * Convert.ToDouble(dtproduct.Rows[0]["directdiscount"].ToString())) / 100));
                txttotalsubscriptionpriceM.Text = String.Format("{0:f}", Convert.ToDouble(txtofferpriceM.Text) - ((Convert.ToDouble(txtofferpriceM.Text) * Convert.ToDouble(dtproduct.Rows[0]["companydiscount"].ToString())) / 100));
                // txttotalsubscriptionprice.Text = String.Format("{0:f}", Convert.ToDouble(txtofferprice.Text) - ((Convert.ToDouble(txtofferprice.Text) * Convert.ToDouble(dtproduct.Rows[0]["companydiscount"].ToString())) / 100));
                txtpdpcommissionM.Text = String.Format("{0:f}", Convert.ToDouble(txttotalsubscriptionpriceM.Text) - ((Convert.ToDouble(txttotalsubscriptionpriceM.Text) * Convert.ToDouble(dtproduct.Rows[0]["dmargin"].ToString())) / 100));
                txtpdpcommissionMM.Text = String.Format("{0:f}", Convert.ToDouble(txttotalsubscriptionpriceM.Text) - ((Convert.ToDouble(txttotalsubscriptionpriceM.Text) * Convert.ToDouble(dtproduct.Rows[0]["dmargin"].ToString())) / 100));
                txtqty.Text = "1";
            }
            else
            {
                lblStatus.Text = "Enter valid SKU No. !!";
                txtskuno.Focus();
                Label1.Text = "Enter valid SKU No. !!";
                txtskuno.Focus();
                return;
            }
        }
    }
    protected void txtskuno_TextChanged(object sender, EventArgs e)
    {
        if (txtpname.Text.Trim() != "")
        {
            //___________________
            string SKUNOa;
            string[] pname = txtpname.Text.Split('(');

            string strp = "Select pid,pcode,pname,barcode from product_master where pcode='" + pname[0].ToString() + "'";
            DataTable dtpdetails = objDUT.GetDataTable(strp);
            if (dtpdetails.Rows.Count > 0)
            {
                txtskuno.Text = dtpdetails.Rows[0]["pcode"].ToString();
                txtpname.Text = dtpdetails.Rows[0]["pname"].ToString();
                txtbarcode.Text = dtpdetails.Rows[0]["barcode"].ToString();
            }
            else
            {
                lblStatus.Text = "Enter valid Product Name !!";
                txtpname.Focus();
                Label1.Text = "Enter valid Product Name !!";
                txtpname.Focus();
                return;
            }
            int pid = Convert.ToInt32(objDUT.GetScalar("select pid from product_master where pcode='" + txtskuno.Text.Trim() + "'").ToString());
            ViewState["pid"] = pid;
            DataTable dtproduct = objDUT.GetDataTable("select expenserate,mrp,dmargin,directdiscount,companydiscount from product_master where pcode='" + txtskuno.Text.Trim() + "'");
            if (dtproduct.Rows.Count > 0)
            {
                txtmeM.Text = String.Format("{0:f}", dtproduct.Rows[0]["expenserate"]);
                txtme.Text = String.Format("{0:f}", dtproduct.Rows[0]["expenserate"]);
                txtMRPM.Text = String.Format("{0:f}", dtproduct.Rows[0]["mrp"]);
                txtMRP.Text = String.Format("{0:f}", dtproduct.Rows[0]["mrp"]);
                txtofferpriceM.Text = String.Format("{0:f}", Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) - ((Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) * Convert.ToDouble(dtproduct.Rows[0]["directdiscount"].ToString())) / 100));
                //txtofferprice.Text = String.Format("{0:f}", Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) - ((Convert.ToDouble(dtproduct.Rows[0]["mrp"].ToString()) * Convert.ToDouble(dtproduct.Rows[0]["directdiscount"].ToString())) / 100));
                txttotalsubscriptionpriceM.Text = String.Format("{0:f}", Convert.ToDouble(txtofferpriceM.Text) - ((Convert.ToDouble(txtofferpriceM.Text) * Convert.ToDouble(dtproduct.Rows[0]["companydiscount"].ToString())) / 100));
                // txttotalsubscriptionprice.Text = String.Format("{0:f}", Convert.ToDouble(txtofferprice.Text) - ((Convert.ToDouble(txtofferprice.Text) * Convert.ToDouble(dtproduct.Rows[0]["companydiscount"].ToString())) / 100));
                txtpdpcommissionM.Text = String.Format("{0:f}", Convert.ToDouble(txttotalsubscriptionpriceM.Text) - ((Convert.ToDouble(txttotalsubscriptionpriceM.Text) * Convert.ToDouble(dtproduct.Rows[0]["dmargin"].ToString())) / 100));
                txtpdpcommissionMM.Text = String.Format("{0:f}", Convert.ToDouble(txttotalsubscriptionpriceM.Text) - ((Convert.ToDouble(txttotalsubscriptionpriceM.Text) * Convert.ToDouble(dtproduct.Rows[0]["dmargin"].ToString())) / 100));
               
                txtqty.Text = "1";
            }
            else
            {
                lblStatus.Text = "Enter valid SKU No. !!";
                txtskuno.Focus();
                Label1.Text = "Enter valid SKU No. !!";
                txtskuno.Focus();
                return;
            }
        }
    }
    protected void txtcomboofferprice_TextChanged(object sender, EventArgs e)
    {
        if (txtcomboofferprice.Text != "")
        {
            txtcombosubscription.Text = txtcomboofferprice.Text;
        }
    }
}