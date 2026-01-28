using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Files
/// </summary>

[Serializable]
public class RequestedPayout
{
    public string Requestedid { get; set; }
    public string Requesteddate { get; set; }   
    public string username { get; set; }
    public string Mobileno { get; set; }
    public string Amount { get; set; }
    public string Status { get; set; }
    public string StatusCode { get; set; }
    public string Encrypacid { get; set; }
    public string appDate { get; set; }
    public string Remarks { get; set; }
    public string netAmount { get; set; }
    public string tdsRate { get; set; }
    public string tdsAmount { get; set; }
    public string handlingrate { get; set; }
    public string handlingcharge { get; set; }

    public string WalletType { get; set; }

}
