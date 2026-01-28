using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for MemberAccount
/// </summary>

[Serializable]
public class AccountDetails
{
    public AccountDetails()
	{
		//
		// TODO: Add constructor logic here
		//
	}

    public string status { get; set; }
    public string Regno { get; set; }
    public string CurrentBalance { get; set; }
    public string after_payamt {get; set;}
    public string befor_payamt {get; set;}
    public string transfer_amt { get; set; }
}


[Serializable]
public class TransactionHistory
{
 
    public string PayoutNo { get; set; }
    public string Date { get; set; }
    public string Particulars { get; set; }
    public string Debit { get; set; }
    public string Credit { get; set; }
    public string regno { get; set; }
    public string Amount { get; set; }
    public string Short_remark { get; set; }
    public string Remark { get; set; }


}