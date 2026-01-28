//***************************************************
//  Creator Name    : Dipak Sinha    
//  Creation Date   : 16/10/2007
//  Reason          : To Create Properties of State Table Fields.
//  Updated By      :
//  Update Date     :
//***************************************************

using System;


/// <summary>
/// Description for StateMaster.
/// </summary>
public class StateMaster
{
    #region All Constructors.
    /// <summary>
    /// Default or no argument constructor.
    /// </summary>
    public StateMaster()
	{
		//
		// TODO: Add constructor logic here
		//
    }
    /// <summary>
    /// Parameterized constructor.
    /// </summary>
    /// <param name="intStateID">int</param>
    /// <param name="strStateName">string</param>
    public StateMaster(int intStateID, string strStateName)
    {
    }
    #endregion
    #region All Properties
    private int _StateID;

    public int SID
    {
        get { return _StateID; }
        set { _StateID = value; }
    }
    private string _StateName;

    public string StateName
    {
        get { return _StateName; }
        set { _StateName = value; }
    }
	
    #endregion
}
