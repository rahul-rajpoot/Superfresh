//**************************************************************
//  Creator Name    : Dipak Sinha    
//  Creation Date   : 18/10/2007
//  Reason          : To create StateMasterBL methods to call StateMasterDL methods.
//  Updated By      :
//  Update Date     :
//**************************************************************
using System;
using System.Collections.Generic;

/// <summary>
/// This is BL for StateMaster
/// </summary>
public class StateMasterBL
{
	public StateMasterBL()
	{
		//
		// TODO: Add constructor logic here
		//
    }
    #region All public methods
    /// <summary>
    /// Use this mehod when want to insert record using parameterized query.
    /// Passing StateMaster object as parameter.
    /// </summary>
    /// <param name="objStateMaster">StateMaster</param>
    /// <returns>int, no of records.</returns>
    public int SaveState(StateMaster objStateMaster)
    {
        // Create StateMasterDL object.
        StateMasterDL objStateMasterDL = new StateMasterDL();
        int intResult = objStateMasterDL.SaveState(objStateMaster);
        return intResult;
    }
  
    /// <summary>
    /// This method  returns StateName Collection.
    /// </summary>
    /// <param name="objStateMaster">StateMaster</param>
    /// <returns>Collection</returns>
    public List<StateMaster> GetAllStates(StateMaster objStateMaster)
    {

        List<StateMaster> objStateMasters = new List<StateMaster>();
        // Create StateMaster DL object.
        StateMasterDL objStateMasterDL = new StateMasterDL();
        objStateMasters = objStateMasterDL.GetAllStates(objStateMaster);
        return objStateMasters;

    }

   

   
    #endregion
}
