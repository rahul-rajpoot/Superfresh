using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for payoutStatement
/// </summary>

[Serializable()]
public class payoutStatement
{
    public string regNo { get; set; }
    public string Loginid { get; set; }
    public string Name { get; set; }
    public string Address { get; set; }
    public string LandMark { get; set; }
    public string ostate { get; set; }
    public string ocity { get; set; }
    public string district { get; set; }
    public string pinCode { get; set; }
    public string mobile { get; set; }
    public string emailID { get; set; }
    public string PayoutNo { get; set; }
    public string bfLeft { get; set; }
    public string bfRight { get; set; }
    public string currentLeft { get; set; }
    public string currentRight { get; set; }
    public string totalLeft { get; set; }
    public string totalRight { get; set; }
    public string matched { get; set; }
    public string paidPV { get; set; }
    public string flushPV { get; set; }
    public string cfLeft { get; set; }
    public string cfRight { get; set; }
    public string pvIncome { get; set; }
    public string singleIncome { get; set; }
    public string levelIncome { get; set; }
    public string singleDeduction { get; set; }
    public string TDSAmount { get; set; }
    public string TDSRate { get; set; }
    public string HCAmount { get; set; }
    public string HCRate { get; set; }
    public string payid { get; set; }
    public string payFrom { get; set; }
    public string payTo { get; set; }
    public string TotIncome { get; set; }
    public string TotDeduction { get; set; }
    public string NetIncome { get; set; }
    public string ValueInWord { get; set; }
    public string firstorderincome { get; set; }
    public string UplineIncome { get; set; }
    public string Directorbonus { get; set; }
    public string leadreshipincome { get; set; }
    public string travelbonus { get; set; }
    public string yepbonus { get; set; }
    public string carfund { get; set; }
    public string housefund { get; set; }
    public string chairmanGlobalfund { get; set; }
    public string locktds { get; set; }
    public string locktravel { get; set; }
    public string lockhouse { get; set; }
    public string lockcar { get; set; }
    public string lockcgrc { get; set; }
    public string lockyep { get; set; }
    public string totalDirectBinaryIncome { get; set; }
    public string noOfActiveMember { get; set; }
    public string UplineBonusFund { get; set; }
    public string PerformanceBonus { get; set; }
    public string MatrixPoolIncome { get; set; }
    public string totalIncome { get; set; }
    public string totaltdsAmt { get; set; }
    public string bmoincome { get; set; }

}
[Serializable]
public class Rewardlevel
{
    public string rlevel { get; set; }
}
public class RewardReport
{
    public string uname { get; set; }
    public string name { get; set; }
    public string rlevel { get; set; }
    public string left { get; set; }
    public string right { get; set; }
    public string rwdPoint { get; set; }
    public string gift { get; set; }
    public string status { get; set; }
    public string colorclass { get; set; }
    public string payid { get; set; }
}