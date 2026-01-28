using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Data.Sql;
using System.Data;
/// <summary>
/// Summary description for Notification
/// </summary>
public class Notification
{
    
	public Notification()
	{
		//
		// TODO: Add constructor logic here
		//
	}
    public static  void GetNotificationDetails(string type, int nid )
    {
        DataUtility objDUT = new DataUtility();
        SqlParameter[] param2 = new SqlParameter[3];
        param2[0] = new SqlParameter("@Querytype", SqlDbType.VarChar, 10);
        param2[0].Value = type;
        param2[1] = new SqlParameter("@nid", SqlDbType.Int);
        param2[1].Value = nid;
        param2[2] = new SqlParameter("@intResult", SqlDbType.Int);
        param2[2].Direction = ParameterDirection.Output;
        int res2 = objDUT.ExecuteSqlSP(param2, "Sp_Notification");

    }
    public static void GetNotificationDetails(string type, int nid, long regno)
    {
        //  DataUtility objDUT = new DataUtility();
        //SqlParameter[] param3 = new SqlParameter[4];
        //param3[0] = new SqlParameter("@Querytype", SqlDbType.VarChar, 10);
        //param3[0].Value = type;
        //param3[1] = new SqlParameter("@nid", SqlDbType.Int);
        //param3[1].Value = nid;
        //param3[2] = new SqlParameter("@intResult", SqlDbType.Int);
        //param3[2].Direction = ParameterDirection.Output;
        //param3[3] = new SqlParameter("@regno", SqlDbType.BigInt);
        //param3[3].Value = regno;
        //int res2 = objDUT.ExecuteSqlSP(param3, "Sp_MemberNotification");

    }
}