using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Settings
/// </summary>
public class Settings
{
    DataUtility obj = new DataUtility();
	public Settings()
	{
		//
		// TODO: Add constructor logic here
		//
	}

    public  int CheckUnderMaintanance()
    {
        int Values=0;
         Values=Convert.ToInt32(obj.GetScalar("select limits from settings where caption='UnderMaintenance' and sid=5"));
         return Values;
    }
   
}