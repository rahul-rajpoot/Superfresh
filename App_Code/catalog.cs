using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for catalog
/// </summary>
[Serializable]
public class catalog
{
    public int catalogid { get; set; }
    public string catalogname { get; set; }
    
}

[Serializable]
public class category
{
    public int categoryid { get; set; }
    public string categoryname { get; set; }
    
}
[Serializable]
public class Subcategory
{
    public int subcategoryid { get; set; }
    public string subcategoryname { get; set; }

}