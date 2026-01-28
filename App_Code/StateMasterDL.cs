//**************************************************************
//  Creator Name    : Dipak Sinha    
//  Creation Date   : 18/10/2007
//  Reason          : To create StateMasterDL methods to call DataUtility methods.
//  Updated By      :
//  Update Date     :
//**************************************************************
using System;
using System.Data;
using System.Collections.Generic;
using System.Data.SqlClient;

/// <summary>
/// This is wrapper for DL.
/// </summary>
public class StateMasterDL
{
    public StateMasterDL()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    #region All public methods.
   /// <summary>
   /// This method is used to save record using parameterized SQL query in State  
   /// table and also check for duplicate record.
   /// Passing StateMaster object as parameter.
   /// </summary>
   /// <param name="objStateMaster">StateMaster</param>
   /// <returns>int, no of rows affected</returns>

    public int SaveState(StateMaster objStateMaster)
    {
        // Create DataUtility object.
        DataUtility objDut = new DataUtility();
        
        //string strSqlSelect = " SELECT COUNT(StateName) FROM State WHERE StateName ='" + objStateMaster.StateName + "'";
        string strSqlSelect = " SELECT COUNT(StateName) FROM State WHERE StateName =@StateName";
        SqlParameter[] arrParam = new SqlParameter[1];
        arrParam[0] = new SqlParameter("@StateName", SqlDbType.VarChar, 250);
        arrParam[0].Value = objStateMaster.StateName;
        if (objDut.IsExist(arrParam,strSqlSelect))
        {
            return 0;
        }
        else
        {
            string strSql = " INSERT INTO State (StateName) VALUES(@StateName)";
            SqlParameter[] objStateParam = new SqlParameter[1];
            objStateParam[0] = new SqlParameter("@StateName", SqlDbType.VarChar,250);
            objStateParam[0].Value = objStateMaster.StateName;
            int intResult = objDut.ExecuteSql(objStateParam,strSql);
            return intResult;
        }
    }
 
   
    
    /// <summary>
    /// This method  returns StateName Collection.
    /// </summary>
    /// <param name="objStateMaster">StateMaster</param>
    /// <returns>Collection</returns>
    public List<StateMaster> GetAllStates(StateMaster objStateMaster)
    {
        List<StateMaster> objStateMasters = new List<StateMaster>();
        // Create DataUtility object.
        DataUtility objDut = new DataUtility();
        // Create DataTable object.
        DataTable dt = new DataTable();
        string strSql = " SELECT SID, StateName FROM State  ORDER BY StateName ";
        dt = objDut.GetDataTable(strSql);

        // Check records.
        if (dt.Rows.Count > 0)
        {
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                objStateMaster = new StateMaster();
                objStateMaster.SID = Convert.ToInt32(dt.Rows[i]["SID"]);
                objStateMaster.StateName = dt.Rows[i]["StateName"].ToString();
                objStateMasters.Add(objStateMaster);
            }
        }
        return objStateMasters;
    }


   

    
    #endregion
}
