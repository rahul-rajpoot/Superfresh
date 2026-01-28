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

/// <summary>
/// Summary description for SaveErrorLog
/// </summary>
public class SaveErrorLog
{
    DataUtility objDUT = new DataUtility();
	public SaveErrorLog()
	{
		//
		// TODO: Add constructor logic here
		//
	}
   public void saveError_Log(string esource, string edesc, string strace, string target,string kid, string epin, Decimal regSid, string URL,string pMode)
    {

        //long regno = objUT.GetRegistrationNo(Session["S_sid"].ToString());

        string Insertlog = "Insert into Error_log(ErrorPage,ErrorSource,ErrorDesc,ErrorDate,JoiningMode,Refno,Kid,Spregno,Strace,Eventtarget)" +
                        " values(@ErrorPage,@ErrorSource,@ErrorDesc,@ErrorDate,@JoiningMode,@Refno,@Kid,@Spregno,@Strace,@Starget)";

        SqlParameter[] objLogInsert = new SqlParameter[10];
        objLogInsert[0] = new SqlParameter("@ErrorPage", SqlDbType.VarChar, 100);
        objLogInsert[0].Value = URL;
        objLogInsert[1] = new SqlParameter("@ErrorSource", SqlDbType.VarChar, 200);
        objLogInsert[1].Value = esource;
        objLogInsert[2] = new SqlParameter("@ErrorDesc", SqlDbType.VarChar, 200);
        objLogInsert[2].Value = edesc;
        objLogInsert[3] = new SqlParameter("@ErrorDate", SqlDbType.DateTime);
        objLogInsert[3].Value = DateTime.Now.Date;
        objLogInsert[4] = new SqlParameter("@JoiningMode", SqlDbType.VarChar, 100);
        objLogInsert[4].Value = pMode;
        objLogInsert[5] = new SqlParameter("@Refno", SqlDbType.VarChar, 100);
        objLogInsert[5].Value = epin;
        objLogInsert[6] = new SqlParameter("@Kid", SqlDbType.VarChar, 100);
        objLogInsert[6].Value = Convert.ToInt32(kid);
        objLogInsert[7] = new SqlParameter("@Spregno", SqlDbType.BigInt, 8);
        objLogInsert[7].Value = regSid;
        objLogInsert[8] = new SqlParameter("@Strace", SqlDbType.VarChar, 1500);
        objLogInsert[8].Value = strace;
        objLogInsert[9] = new SqlParameter("@Starget", SqlDbType.VarChar, 200);
        objLogInsert[9].Value = target;

        int intResult = objDUT.ExecuteSql(objLogInsert, Insertlog);
    }
}
