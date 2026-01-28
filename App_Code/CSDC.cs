using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for CSDC
/// </summary>
public class CSDC
{
	public CSDC()
	{
		//
		// TODO: Add constructor logic here
		//
	}


    
}

public class ManageCity
{
    public int CID { get; set; }
    public int SID { get; set; }
    public int distID { get; set; }
    public int CTID { get; set; }
    public string DistName { get; set; }
    public string countryname { get; set; }
    public string Statename { get; set; }
    public string cityName { get; set; }
    public string Active { get; set; }
    public string Activeclass { get; set; }
    public string statusIcon { get; set; }
    public string statusText { get; set; }
    public string pincode { get; set; }
}


public class Managecountry
{
    public int cid { get; set; }
    public string Countryname { get; set; }
}

public class Questions
{
    public int qid { get; set; }
    public string question { get; set; }
}
public class statelist
{
    public int cid { get; set; }
    public int sid { get; set; }
    public string Countryname { set; get; }
    public string Statename { get; set; }
}

public class districlist
{
    public int cid { get; set; }
    public int sid { get; set; }
    public int distID { get; set; }
    public string Countryname { set; get; }
    public string Statename { get; set; }
    public string DistName { get; set; }
}

public class ManageState
{
    public int CID { get; set; }
    public int SID { get; set; }
    public string countryname { get; set; }
    public string Statename { get; set; }
    public string Active { get; set; }
    public string Activeclass { get; set; }
    public string statusIcon { get; set; }
    public string statusText { get; set; }
}

public class ManageDistrict
{
    public int CID { get; set; }
    public int SID { get; set; }
    public int distID { get; set; }
    public string DistName { get; set; }
    public string countryname { get; set; }
    public string Statename { get; set; }
    public string Active { get; set; }
    public string Activeclass { get; set; }
    public string statusIcon { get; set; }
    public string statusText { get; set; }
}
