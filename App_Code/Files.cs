using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Files
/// </summary>

[Serializable]
public class Files
{
    
    
    public string name { get; set; }
 
    public string title { get; set; }   
    public string date { get; set; }
    public int id { get; set; }
    public string url { get; set; }
    public string extURL { get; set; }
}