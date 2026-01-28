using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;

/// <summary>
/// Summary description for CancelOrder
/// </summary>
public class CancelOrder
{
    SMS sms = new SMS();
    DataUtility objDUT = new DataUtility();
    public CancelOrder()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public int ReverseorderNo(string OrderNo)
    {
        int Result = 0;

        SqlParameter[] ProductParam = new SqlParameter[2];
        try
        {
            ProductParam[0] = new SqlParameter("@orderno", OrderNo);
            ProductParam[1] = new SqlParameter("@intResult", SqlDbType.Int);
            ProductParam[1].Direction = ParameterDirection.Output;
            Result = objDUT.ExecuteSqlSP(ProductParam, "[sp_RollBackproduct_Invoice]");
        }
        catch (Exception ex)
        {
            throw ex;
        }
        return Result;
    }
    public int CancelOrderNo(string status, string orderno, string remark)
    {
        int returnValue = 0;
        try
        {
            SqlParameter[] p = new SqlParameter[3];
            p[0] = new SqlParameter("@Mpoid", SqlDbType.BigInt);
            p[0].Value = Convert.ToInt64(orderno);
            p[1] = new SqlParameter("@status", SqlDbType.Int, 4);
            p[1].Value = Convert.ToInt32(status);
            p[2] = new SqlParameter("@intResult", SqlDbType.Int, 4);
            p[2].Direction = ParameterDirection.Output;
            returnValue = Convert.ToInt32(objDUT.ExecuteSqlSP(p, "sp_changeOrderstatus").ToString());
            if (returnValue == 1)
            {
                int re = objDUT.ExecuteSql("update product_order set appcomment='" + remark + "' where mpoid='" + orderno + "' ");



                DataTable dt = objDUT.GetDataTable("Select (isnull(title,'')+' '+Fname+' '+ isnull(lname,'')) as name,p.orderno , p.firstorder,  M.MOBILE from member_master M, product_order P where  M.regno=P.regno  and P.mpoid='" + orderno + "'");

                string mob = dt.Rows[0]["mobile"].ToString();

                string msg = "Dear " + dt.Rows[0]["NAME"].ToString() + ", Your order no " + dt.Rows[0]["orderno"].ToString() + " is confirmed, Regards, KJLifeTeam";

                sms.SendSMS(mob, msg);

                int checkactive = Convert.ToInt32(dt.Rows[0]["firstorder"].ToString());
                if (checkactive == 1)
                {
                    string msg1 = "Dear " + dt.Rows[0]["NAME"].ToString() + ", Thanks for becoming an active member, Regards, KJLife Team";
                    string mob1 = dt.Rows[0]["mobile"].ToString();
                    sms.SendSMS(mob1, msg1);
                }


            }
        }
        catch (Exception ex)
        {
            LogException.WriteToLog(ex);
        }
        finally
        {

        }
        return returnValue;
    }
}