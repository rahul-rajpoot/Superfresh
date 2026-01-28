//***************************************************
//  Creator Name    : Dipak Sinha    
//  Creation Date   : 16/10/2007
//  Reason          : To Create Properties of City Table Fields.
//  Updated By      :
//  Update Date     :
//***************************************************

using System;

/// <summary>
/// Description CityMaster Class.
/// </summary>
public class CityMaster
{

    #region All Constructors

    /// <summary>
    /// Default or no argument constructors.
    /// </summary>
    public CityMaster()
	{
		//
		// TODO: Add constructor logic here
		//
    }
    /// <summary>
    /// Parameterized Contructor.
    /// </summary>
    /// <param name="intCityID">int</param>
    /// <param name="intStateID">int</param>
    /// <param name="strCityName">string</param>
    public CityMaster(int intCityID, int intStateID, string strCityName)
    {
        this._CityID = intCityID;
        this._CityName = strCityName;
        this._StateMaster.SID = intStateID;
        
    }
    #endregion

    #region All Properties

    private int _CityID;
    public int CityID
    {
        get { return _CityID; }
        set { _CityID = value; }
    }

    private string _CityName;

    public string CityName
    {
        get { return _CityName; }
        set { _CityName = value; }
    }

    private StateMaster _StateMaster;

    public StateMaster StateMaster
    {
        get
        {
            if (_StateMaster == null)
            {
                _StateMaster = new StateMaster();
            }
            return _StateMaster; 
        }
        set { _StateMaster = value; }
    }
	
	
    #endregion
}
