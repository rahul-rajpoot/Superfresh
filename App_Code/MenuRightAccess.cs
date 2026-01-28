using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using BusinessObjects.Entity;
using DataObjects.DBAccess;

  public class MenuRightAccess
    {
      DataUtility objDUT = new DataUtility();
        public int SaveRightInformation(string RightXml)
        {
            int returnValue = 0;
            SqlParameter[] RightParam = new SqlParameter[3];
            try
            {
                RightParam[0] = new SqlParameter("@RightXml", RightXml);
                RightParam[1] = new SqlParameter("@QueryType", "SaveModule");
                RightParam[2] = new SqlParameter("@intResult",SqlDbType.Int);
                RightParam[2].Direction = ParameterDirection.Output;

                returnValue = objDUT.ExecuteSqlSP(RightParam, "[uspModulePermission]"); //SqlHelper.ExecuteNonQuery(conn, CommandType.StoredProcedure, "[dbo].[uspModulePermission]", RightParam);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return returnValue;
        }
    }

