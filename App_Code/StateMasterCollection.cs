using System;
using System.Data;
using System.Collections.Generic;

/// <summary>
/// Collectin class of StateMasterCollection.
/// </summary>
public class StateMasterCollection
{
	public StateMasterCollection()
	{
		//
		// TODO: Add constructor logic here
		//
    }
    #region All public methods
    public List<StateMaster> GetAllStates(string strSql)
    {
        // Create the object of StateMaster collection.
        List<StateMaster> objStateMasters = new List<StateMaster>();
      
        DataTable dt = new DataTable();
        // Create the object of DataUtility.
        DataUtility objDut = new DataUtility();
        dt = objDut.GetDataTable(strSql);

        // Check the records.
        if (dt.Rows.Count > 0)
        {
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                // Create the object of StateMaster.
                StateMaster objStateMaster = new StateMaster();
                objStateMaster.SID = Convert.ToInt32(dt.Rows[i]["SID"]);
                objStateMaster.StateName = dt.Rows[i]["StateName"].ToString();
                objStateMasters.Add(objStateMaster);
            }
        }
        return objStateMasters;
    }
    #endregion
}
