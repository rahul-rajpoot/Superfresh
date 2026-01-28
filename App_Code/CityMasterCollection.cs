using System;
using System.Data;
using System.Collections.Generic;
/// <summary>
/// This class work as a Collection.
/// </summary>
public class CityMasterCollection
{
	public CityMasterCollection()
	{
		//
		// TODO: Add constructor logic here
		//
    }
    #region All public methods
    public List<CityMaster> GetAllCity( string strSql)
    {
        List<CityMaster> objCityMasters = new List<CityMaster>();
        // Create DataUtility object.
        DataUtility objDut = new DataUtility();
        // Create DataTable object.
        DataTable dt = new DataTable();
        // Execute a method.
        dt = objDut.GetDataTable(strSql);
        // Check records.
        if (dt.Rows.Count > 0)
        {
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                CityMaster objCityMaster = new CityMaster();
                objCityMaster.CityID = Convert.ToInt32(dt.Rows[i]["CTID"]);
                objCityMaster.CityName = dt.Rows[i]["CityName"].ToString();
                objCityMasters.Add(objCityMaster);
            }
        }
        return objCityMasters;
    }
    #endregion
}
