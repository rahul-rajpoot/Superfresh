using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOM_getBoard : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
      
        if (Request.QueryString.Count > 0)
        {
            Session["MaxReg1"] = Request.QueryString[0];
        }
        else
        {
            Session["MaxReg1"] = Session["MaxReg"].ToString();
        }
        Response.Redirect("view_board.aspx");
    }
}