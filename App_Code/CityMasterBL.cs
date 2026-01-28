using System;
using System.Collections.Generic;
using System.Data;
/// <summary>
/// This is BL for CityMaster.
/// </summary>
public class CityMasterBL
{
	public CityMasterBL()
	{
		//
		// TODO: Add constructor logic here
		//
    }

    #region All public methods.
    /// <summary>
    /// CityMaster BL SaveCity method.
    /// </summary>
    /// <param name="objCityMaster">CityMaster</param>
    /// <returns>int, no of rows affected</returns>
    public int SaveCity(CityMaster objCityMaster)
    {
        // Create CityMasterDL object.
        CityMasterDL objCityDL = new CityMasterDL();
        int intResult = objCityDL.SaveCity(objCityMaster);
        return intResult;
    }
    public DataTable GetAllCity()
    {
        // Create CityMasterDL object.
        CityMasterDL objCityDL = new CityMasterDL();
        DataTable dt = new DataTable();
        dt = objCityDL.GetAllCity();
        return dt;
    }
    public DataTable GetSort()
    {
        // Create CityMasterDL object.
        CityMasterDL objCityDL = new CityMasterDL();
        DataTable dt = new DataTable();
        dt = objCityDL.GetAllCity();
        return dt;
    }
    #endregion
}
