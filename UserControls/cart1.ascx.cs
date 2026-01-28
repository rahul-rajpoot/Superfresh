using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class UserControls_cart : System.Web.UI.UserControl
{
    Double TotalAmount;
    int pid;
    DataUtility objDUT = new DataUtility();
    DataTable dtsdr;
    DataTable dt;
    Double discountamt = 0;
    decimal total = 0, totship = 0, gtotat=0;

    protected void Page_Load(object sender, EventArgs e)
    {
        bindgridview(0);
        if (Session["CartTotal"] != null)
        {
            try
            {
                //lblIT.Text = String.Format("{0:f}", Convert.ToDecimal(Session["CartTotal"].ToString()));
            }
            catch
            {
                //lblIT.Text = String.Format("{0:f}", 0.00);
            }
        }        
    }

    public void bindgridview(int pidd)
    {

        if (Session["Data"] != null)
        {
            DataTable dt = (DataTable)Session["Data"];
            if (dt.Rows.Count > 0)
            {
               // lblItemCount.Text = dt.Rows.Count.ToString();
            }
        }
        if (Session["Data"] == null)
        {

            dt = new DataTable();
            Session["i"] = 0;
            dt.Columns.Add("pid", typeof(int));
            dt.Columns.Add("pcode", typeof(string));
            dt.Columns.Add("pname", typeof(string));
            dt.Columns.Add("MRP", typeof(decimal));
            dt.Columns.Add("DP", typeof(Double));
            dt.Columns.Add("Qty", typeof(decimal));
            dt.Columns.Add("TotalPrice", typeof(decimal));
            dt.Columns.Add("sRate", typeof(decimal));
            dt.Columns.Add("sCharge", typeof(decimal));  
           
            Session["Data"] = dt;

        }
        else
        {
            dt = (DataTable)Session["Data"];
            repCart.DataSource = dt;
            repCart.DataBind();
            Session["cartItem"] = dt.Rows.Count.ToString();

        }

        DataRow myrow = dt.NewRow();
        int rcount = dt.Rows.Count;
        int flag = 0;
        if (rcount > 0)
        {
            for (int k = 0; k < dt.Rows.Count; k++)
            {

                if (pidd.ToString() == dt.Rows[k]["pid"].ToString())
                {
                    flag = 1;
                }

            }

            if (flag != 1)
            {
                int q = int.Parse(Session["qty"].ToString());
                DataTable dtsdr = objDUT.GetDataTable("Select * from product_master where pid=" + pidd + "");


                if (dtsdr.Rows.Count > 0)
                {
                    double mrp = Convert.ToDouble(dtsdr.Rows[0]["mrp"].ToString());
                    double dicount = Convert.ToDouble(dtsdr.Rows[0]["DP"].ToString()); //txtdiscount
                    double DP = mrp - ((mrp * dicount) / 100);
                    double ta = q * dicount * CurrentBalance.ConvertCurrency(Session["currency"].ToString());


                   
                    myrow[0] = pidd;
                    myrow[1] = dtsdr.Rows[0]["pCode"].ToString();
                    myrow[2] = dtsdr.Rows[0]["pName"].ToString();
                    myrow[3] = Convert.ToDecimal(mrp.ToString()) .ToString();
                    myrow[4] = DP*CurrentBalance.ConvertCurrency(Session["currency"].ToString());
                    myrow[5] = Convert.ToDecimal(Session["qty"]);
                    myrow[6] = ta.ToString();
                    myrow[7] = Convert.ToDecimal(dtsdr.Rows[0]["ShippingCharge"].ToString()) .ToString();
                    myrow[8] = (Convert.ToDecimal(dtsdr.Rows[0]["ShippingCharge"].ToString()) * Convert.ToDecimal(Session["qty"])) .ToString();
                    //myrow[10] = Convert.ToInt32(dtsdr.Rows[0]["bv"].ToString());
                    
                    dt.Rows.Add(myrow);
                    dt.AcceptChanges();
                    Session["Data"] = dt;

                    repCart.DataSource = dt;
                    repCart.DataBind();
                }
            }
            else
            {
                repCart.DataSource = dt;
                repCart.DataBind();
            }
        }
        else
        {

            int q = 1;
            dtsdr = objDUT.GetDataTable("Select * from product_master where pid=" + pidd + "");

            if (dtsdr.Rows.Count > 0)
            {
                double mrp = Convert.ToDouble(dtsdr.Rows[0]["mrp"].ToString());
                double dicount = Convert.ToDouble(dtsdr.Rows[0]["DP"].ToString()); //txtdiscount
                double DP = mrp - ((mrp * dicount) / 100);
                double ta = q * dicount ;


                myrow[0] = pidd;
                myrow[1] = dtsdr.Rows[0]["pCode"].ToString();
                myrow[2] = dtsdr.Rows[0]["pName"].ToString();
                myrow[3] = mrp .ToString();
                myrow[4] = DP ;
                myrow[5] = Convert.ToDecimal(Session["qty"]);
                myrow[6] = ta.ToString();
                myrow[7] = Convert.ToDecimal(dtsdr.Rows[0]["ShippingCharge"].ToString()) .ToString();
                myrow[8] = Convert.ToDecimal(dtsdr.Rows[0]["ShippingCharge"].ToString()) * Convert.ToDecimal(Session["qty"]);


                
                dt.Rows.Add(myrow);
                dt.AcceptChanges();
                Session["Data"] = dt;
                repCart.DataSource = dt;
                repCart.DataBind();

            }
        }
    }

    protected void btnputorder_Click(object sender, EventArgs e)
    {
        if (Session["MaxReg"] != null)
        {
            Response.Redirect("cart.aspx");
        }
        else
        {
            Response.Redirect("Default.aspx");
        }
    }

    protected void repCart_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        Label lblcurrencyamount = e.Item.FindControl("lblcurrencyamt") as Label;
        Label lblamt = e.Item.FindControl("LBLAMOUNT") as Label;
        HiddenField hdfship = e.Item.FindControl("HiddenField1") as HiddenField;
        HiddenField hdftotal = e.Item.FindControl("HiddenField2") as HiddenField;



        Label lblcurrencyamts = e.Item.FindControl("lblcurrencyamts") as Label;
        Label lblgrandtotal = e.Item.FindControl("lblIT") as Label;
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            
        {

            if (Session["currency"] != null)
            {
                lblamt.Text = ((Convert.ToDecimal(lblamt.Text)) * (Convert.ToDecimal(CurrentBalance.ConvertCurrency(Session["currency"].ToString())))).ToString();

                lblcurrencyamount.Text = Session["currency"].ToString();
                hdfship.Value = Convert.ToString(0);
                //calculate(Convert.ToDecimal(hdfship.Value), Convert.ToDecimal( hdftotal.Value));
                total = total + Convert.ToDecimal(hdftotal.Value);
                totship += Convert.ToDecimal(hdfship.Value);
            }
        }
        if (e.Item.ItemType == ListItemType.Footer)
        { 
         gtotat = totship + total;

         if (Session["currency"] != null)
         {
             lblcurrencyamts.Text = Session["currency"].ToString();
             if (Session["CartTotal"] != null)
             {
                 lblgrandtotal.Text = string.Format("{0:f}", Convert.ToDouble(Session["CartTotal"].ToString()));
             }
             else
             {
                 lblgrandtotal.Text = string.Format("{0:f}", gtotat * Convert.ToDecimal(CurrentBalance.ConvertCurrency(Session["currency"].ToString())));
             }
           
         }
        }
    }

    protected void calculate(decimal ship, decimal str)
    {
        totship += ship;
        total = total + str;
        gtotat = totship + total;
        //lblIT.Text =string.Format("{0:f}", gtotat*Convert.ToDecimal(CurrentBalance.ConvertCurrency(Session["currency"].ToString())));
    }
}