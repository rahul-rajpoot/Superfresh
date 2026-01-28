//***************************************************
//  Creator Name    : Devendra Kumar Singh    
//  Creation Date   : 22/11/2011
//  Reason          : To create all BL generic methods.
//  Updated By      :
//  Update Date     : 
//***************************************************


using System;
using System.Data;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;

namespace CommonUtility
{
    /// <summary>
    /// Summary description for CommonUtility
    /// </summary>
    public class CommonUtility
    {
        public CommonUtility()
        {
            //
            // TODO: Add constructor logic here
            //
        }
        public static void showAlertMessage(Page page, string msg)
        {
            ScriptManager.RegisterClientScriptBlock(page, page.GetType(), "Key", "<script language='javascript'>alert('" + msg + "');</script>", false);
        }


    }

}