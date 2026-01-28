using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for BOM
/// </summary>
public class BOM
{
	public BOM()
	{
		//
		// TODO: Add constructor logic here
		//
	}
}
public class Hello
{
    private string _Name = string.Empty;
    public string Name
    {
        get
        {
            return _Name;
        }
        set
        {
            _Name = value;
        }
    }

    private string _Population = string.Empty;
    public string Population
    {
        get
        {
            return _Population;
        }
        set
        {
            _Population = value;
        }
    }
}

[Serializable()]
public class MemberUser
{
    public long Regno { get; set; }
    public string UserName { get; set; }
    public string MemCode { get; set; }
    public string RandomID { get; set; }
    public string LevelID { get; set; }
    public string MemberShip { get; set; }
    public string Password { get; set; }
    public int RoleID { get; set; }
    public string lastLogin { get; set; }
    public bool IsActive { get; set; }
    public bool IsDeleted { get; set; }
    

}