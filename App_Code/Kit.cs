using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Kit
/// </summary>
[Serializable()]
public class Kit
{
    public int kID { get; set; }
    public int kitType { get; set; }
    public string kitCode { get; set; }
    public string kitDesc { get; set; }
    public decimal kitPrice { get; set; }
    public decimal kitPV { get; set; }
    public decimal boardBV { get; set; }
    public decimal kitbv { get; set; }
    public decimal directIncome { get; set; }
    public string kitproduct { get; set; }
    public decimal discount { get; set; }

}
[Serializable()]
public class dispatchmode
{
    public int did { get; set; }
    public string dmode { get; set; }
    public string dActive { get; set; }


}