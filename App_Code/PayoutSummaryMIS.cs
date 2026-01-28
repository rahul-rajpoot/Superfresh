using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for PayoutSummaryMIS
[Serializable]
public class PayoutSummaryMIS
{
    public string PayoutNo { get; set; }
    public string PayoutFrom { get; set; }
    public string PayoutTo { get; set; }
    public string PayoutDate { get; set; }
    public string TotalKycGrahak { get; set; }
    public string ActiveGrahak { get; set; }

//------------------------------------New Pink
  
    public string NewPink { get; set; }
    public string TotalPink { get; set; }
    public string RetailAmountPink { get; set; }
    public string RetailITVPink { get; set; }

//------------------------------------New Orange
 
    public string NewOrange { get; set; }
    public string TotalOrange { get; set; }
    public string RetailAmountOrange { get; set; }
    public string RetailITVOrange { get; set; }

//------------------------------------New Green

    public string NewGreen { get; set; }
    public string TotalGreen { get; set; }
    public string RetailAmountGreen { get; set; }
    public string RetailITVGreen { get; set; }

//------------------------------------New Blue

    public string NewBlue { get; set; }
    public string TotalBlue { get; set; }
    public string RetailAmountBlue { get; set; }
    public string RetailITVBlue { get; set; }

//-------------------------------------Total Value

    public string Total { get; set; }
    public string TotalITV { get; set; }

//------------------------------------TMI Orange

    public string BFTMIO { get; set; }
    public string ITVTMIO { get; set; }
    public string ITVPTMIO { get; set; }
    public string TotalTMIO { get; set; }
    public string MatchedTMIO { get; set; }
    public string RateTMIO { get; set; }   
    public string WOTrimTMIO { get; set; }
    public string WTrimTMIO { get; set; }
    public string CFTMIO { get; set; }
    public string QualifierTMIO { get; set; }

//------------------------------------TMI Green

    public string BFTMIG { get; set; }
    public string ITVTMIG { get; set; }
    public string ITVPTMIG { get; set; }
    public string TotalTMIG { get; set; }
    public string MatchedTMIG { get; set; }
    public string RateTMIG { get; set; }
    public string WOTrimTMIG { get; set; }
    public string WTrimTMIG { get; set; }
    public string CFTMIG { get; set; }
    public string QualifierTMIG { get; set; }

//------------------------------------TMI Blue

    public string BFTMIB { get; set; }
    public string ITVTMIB { get; set; }
    public string ITVPTMIB { get; set; }
    public string TotalTMIB { get; set; }
    public string MatchedTMIB { get; set; }
    public string RateTMIB { get; set; }
    public string WOTrimTMIB { get; set; }
    public string WTrimTMIB { get; set; }
    public string CFTMIB { get; set; }
    public string QualifierTMIB { get; set; }

//------------------------------------LB

    public string LBmonth { get; set; }
    public string LBBF { get; set; }
    public string LBITV { get; set; }
    public string LBITVP { get; set; }
    public string LBTotal { get; set; }
    public string LBQualifier { get; set; }
    public string LBDistributed { get; set; }
    public string LBCF { get; set; }

    //------------------------------------SPI

    public string SPImonth { get; set; }
    public string SPIBF { get; set; }
    public string SPIITV { get; set; }
    public string SPIITVP { get; set; }
    public string SPITotal { get; set; }
    public string SPIQualifier { get; set; }
    public string SPIDistributed { get; set; }
    public string SPICF { get; set; }

//------------------------------------Reward

    public string RWDmonth { get; set; }
    public string RWDBF { get; set; }
    public string RWDITV { get; set; }
    public string RWDITVP { get; set; }
    public string RWDTotal { get; set; }
    public string RWDQualifier { get; set; }
    public string RWDDistributed { get; set; }
    public string RWDCF { get; set; }

//-----------------------------------Account Summary

    public string AccSummTMI { get; set; }
    public string AccSummRB { get; set; }
    public string AccSummLB { get; set; }
    public string AccSummSPI { get; set; }
    public string AccSummHC { get; set; }
    public string AccSummLRWorth { get; set; }
    public string AccSummTDSRece { get; set; }
    public string AccSummLockTdsAmt { get; set; }

    //-----------------------------------Account Summary Total

    public string CollectedAMT { get; set; }
    public string totalme { get; set; }
    public string CollectedBuffer { get; set; }
    public string DistributionAmt { get; set; }
    public string SavedBuffer { get; set; }
    public string MarginBuffer { get; set; }

    //----------------------------------paid pv, flush pv

    public string paidpvo { get; set; }
    public string paidpvg { get; set; }
    public string paidpvb { get; set; }
    public string flushpvo { get; set; }
    public string flushpvg { get; set; }
    public string flushpvb { get; set; }

    public string activecf { get; set; }
    public string blockcf { get; set; }
    public string unverifiedcf { get; set; }
    public string VirtualLinkedcf { get; set; }
    public string Totalcf { get; set; }
    public string activenew { get; set; }
    public string blocknew { get; set; }
    public string unverifiednew { get; set; }
    public string VirtualLinkednew { get; set; }
    public string Totalnew { get; set; }
    public string activet { get; set; }
    public string blockT { get; set; }
    public string unverifiedT { get; set; }
    public string VirtualLinkedT { get; set; }
    public string TotalT { get; set; }
    public string withstarCf { get; set; }
    public string withOUTstarCf { get; set; }
    public string Totalpromotercf { get; set; }
    public string withstarNew { get; set; }
    public string withOUTstarNew { get; set; }
    public string TotalpromoterNew { get; set; }
    public string withstarT { get; set; }

    public string withOUTstarT { get; set; }
    public string TotalpromoterT { get; set; }

    public string starbywishcf { get; set; }
    public string staroncreditcf { get; set; }
    public string starautocf { get; set; }
    public string Maturestarcf { get; set; }
    public string starbywishnew { get; set; }
    public string staroncreditnew { get; set; }
    public string starautonew { get; set; }
    public string maturedstarnew { get; set; }
    public string starbywishT { get; set; }
    public string staroncreditT { get; set; }
    public string starautoT { get; set; }
    public string maturedstarT { get; set; }

    public string Activemerchantcf { get; set; }
    public string UConfirmCF { get; set; }
    public string blockmercahntcf { get; set; }
    public string totalmerchantcf { get; set; }
    public string Activemerchantnew { get; set; }
    public string UConfirmew { get; set; }
    public string blockmercahntnew { get; set; }
    public string totalmerchantnew { get; set; }
    public string ActivemerchantT { get; set; }
    public string UConfirT { get; set; }
    public string blockmercahntT { get; set; }
    public string totalmerchantT { get; set; }

    public string reactivecf { get; set; }
    public string reactivenew { get; set; }
    public string reactivet { get; set; }

    public string Ideacf { get; set; }
    public string Loyaltycf { get; set; }
    public string Totalbuscf { get; set; }
    public string Cashcf { get; set; }
    public string LRPcf { get; set; }
    public string Monthlycf { get; set; }
    public string Margincf { get; set; }
    public string Companycf { get; set; }

    public string Ideanew { get; set; }
    public string Loyaltynew { get; set; }
    public string Totalbusnew { get; set; }
    public string Cashnew { get; set; }
    public string LRPnew { get; set; }
    public string Monthlynew { get; set; }
    public string Marginnew { get; set; }
    public string Companynew { get; set; }

    public string Ideat { get; set; }
    public string Loyaltyt { get; set; }
    public string Totalt { get; set; }
    public string Casht { get; set; }
    public string LRPt { get; set; }
    public string Monthlyt { get; set; }
    public string Margint { get; set; }
    public string Companyt { get; set; }
    // new varible
    public string fundship { get; set; }
    public string pointship { get; set; }
    public string Achievership { get; set; }
    public string Rateship { get; set; }
    public string Amountship { get; set; }
    public string Savedship { get; set; }
    public string statusship { get; set; }
    // travel fund 
    public string fundTravel { get; set; }
    public string pointTravel { get; set; }
    public string AchieverTravel { get; set; }
    public string RateTravel { get; set; }
    public string AmountTravel { get; set; }
    public string SavedTravel { get; set; }
    public string statusTravel { get; set; }
    // YEP Fund 
    public string fundYEP { get; set; }
    public string pointYEP { get; set; }
    public string AchieverYEP { get; set; }
    public string RateYEP { get; set; }
    public string AmountYEP { get; set; }
    public string SavedYEP { get; set; }
    public string statusYEP { get; set; }
    // Car Fund 
    public string fundCar { get; set; }
    public string pointCar { get; set; }
    public string AchieverCar { get; set; }
    public string RateCar { get; set; }
    public string AmountCar { get; set; }
    public string SavedCar { get; set; }
    public string statusCar { get; set; }

    // House Fund 
    public string fundHouse { get; set; }
    public string pointHouse { get; set; }
    public string AchieverHouse { get; set; }
    public string RateHouse { get; set; }
    public string AmountHouse { get; set; }
    public string SavedHouse { get; set; }
    public string statusHouse { get; set; }
    // CGRC 
    public string fundCGRC { get; set; }
    public string pointCGRC { get; set; }
    public string AchieverCGRC { get; set; }
    public string RateCGRC { get; set; }
    public string AmountCGRC { get; set; }
    public string SavedCGRC { get; set; }
    public string statusCGRC { get; set; }

    // Descation count 
    public string Member { get; set; }
    public string Consultant { get; set; }
    public string Executive { get; set; }
    public string SrExecutive { get; set; }
    public string Manager { get; set; }
    public string AsstDirector { get; set; }
    public string Director { get; set; }
    public string SaphireDirector { get; set; }
    public string RubyDirector { get; set; }
    public string EmeraldDirector { get; set; }
    public string DiamondDirector { get; set; }
    public string CrownDirector { get; set; }
    public string SrCrown { get; set; }
    public string PresidentialCrown { get; set; }

    public string ABV_P { get; set; }
    public string RBV_P { get; set; }
    public string ABV_C { get; set; }
    public string RBV_C { get; set; }
    public string savedactiavtionbuffer_p { get; set; }
    public string savedactiavtionbuffer_C { get; set; }

    public string MonthlyRep_P { get; set; }

    public string activationtotal { get; set; }
    public string repurchasetotal { get; set; }
    public string Savedactivationbuffertotal { get; set; }
    public string Monthlyrep_c { get; set; }
    public string Monthlyrep_total { get; set; }

    public string h_fund { get; set; }
    public string h_funda { get; set; }
    public string h_fundamount { get; set; }
    public string h_fundsaved { get; set; }

    public string c_fund { get; set; }
    public string c_funda { get; set; }
    public string c_fundamount { get; set; }
    public string c_fundsaved { get; set; }


    public string t_fund { get; set; }
    public string t_funda { get; set; }
    public string t_fundamount { get; set; }
    public string t_fundsaved { get; set; }

    public string r_fund { get; set; }
    public string r_funda { get; set; }
    public string r_fundamount { get; set; }
    public string r_fundsaved { get; set; }


    public string WAB_C { get; set; }
    public string WAB_P { get; set; }
    public string WAB_T { get; set; }
    public string ABV_binary { get; set; }
    public string binaryIncome { get; set; }  
}