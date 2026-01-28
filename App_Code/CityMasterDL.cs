//**************************************************************
//  Creator Name    : Dipak Sinha    
//  Creation Date   : 17/10/2007
//  Reason          : To create Database driven generic methods.
//  Updated By      :
//  Update Date     :
//**************************************************************
using System;
using System.Data;
using System.Collections.Generic;
using System.Data.SqlClient;


/// <summary>
///  This is wrapper for DL.
/// </summary>
public class CityMasterDL
{
	public CityMasterDL()
	{
		//
		// TODO: Add constructor logic here
		//
	}
    /// <summary>
    /// CityMaster DL SaveCity method.
    /// </summary>
    /// <param name="objCityMaster"></param>
    /// <returns></returns>
    public int SaveCity(CityMaster objCityMaster)
    {
        // Create DataUtility object.
        DataUtility objDut = new DataUtility();
        string strSql = "Insert into City (SID, CityName,Active) values(@StateID, @CityName, @Active)"; // +objCityMaster.State.StateID + ",'" + objCityMaster.CityName + "')";
    
        SqlParameter[] objCityParam = new SqlParameter[3];
        objCityParam[0] = new SqlParameter("@StateID", SqlDbType.BigInt, 8);
        objCityParam[0].Value = objCityMaster.StateMaster.SID;
        objCityParam[1] = new SqlParameter("@CityName", SqlDbType.VarChar, 250);
        objCityParam[1].Value = objCityMaster.CityName;
        objCityParam[2] = new SqlParameter("@Active", SqlDbType.Bit, 1);
        objCityParam[2].Value = 1;
        string strSqlSelect = "Select COUNT(CityName) from City where CityName =@CityName ";
        SqlParameter[] arrParam = new SqlParameter[1];
        arrParam[0] = new SqlParameter("@CityName", SqlDbType.VarChar, 250);
        arrParam[0].Value = objCityMaster.CityName;

        if (objDut.IsExist(arrParam,strSqlSelect))
        {
            return 0;
        }
        else
        {
            int intResult = objDut.ExecuteSql(objCityParam,strSql);
            return intResult;
        }

    }

    public DataTable GetAllCity()
    {
        // Create Datautility object.
        DataUtility objDut = new DataUtility();
        string strSql = "SELECT STATE.SID,STATE.StateName, CITY.CTID, CITY.CityName FROM STATE RIGHT OUTER JOIN CITY ON STATE.SID = CITY.SID WHERE ACTIVE=1 order by CTID desc ";
        DataTable dt = new DataTable();
        dt = objDut.GetDataTable(strSql);
        return dt;
    }

}
