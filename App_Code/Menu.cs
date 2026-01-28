using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Menu
/// </summary>
public class Menu
{
	public Menu()
	{
		//
		// TODO: Add constructor logic here
		//
	}
}

/*Menu Class*/
[Serializable()]
public class MenuParant
{
    private int _id;
    public int Id {
        get
        {
            return _id;
        }
        set
        {
            _id = value;
        }
    }
    private string _title = string.Empty;
    public string MenuName {
        get
        {
            return _title;
        }
        set
        {
            _title = value;
        }
    }
    private string _Url = string.Empty;
    public string Url
    {
        get
        {
            return _Url;
        }
        set
        {
            _Url = value;
        }
    }
    private string _Icon = string.Empty;
    public string Icon
    {
        get
        {
            return _Icon;
        }
        set
        {
            _Icon = value;
        }
    }
}
[Serializable()]
public class MenuChild
{
    private int _id;
    public int id
    {
        get
        {
            return _id;
        }
        set
        {
            _id = value;
        }
    }
    private int _PairantId;
    public int PairantId
    {
        get
        {
            return _PairantId;
        }
        set
        {
            _PairantId = value;
        }
    }
    private string _ChildName = string.Empty ;
    public string ChildName
    {
        get
        {
            return _ChildName;
        }
        set
        {
            _ChildName = value;
        }
    }
    private string _ChildUrl = string.Empty ;
    public string ChildUrl
    {
        get
        {
            return _ChildUrl;
        }
        set
        {
            _ChildUrl = value;
        }
    }
}