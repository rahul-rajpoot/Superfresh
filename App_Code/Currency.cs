using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Web.SessionState;

/// <summary>
/// Summary description for Currency
/// </summary>
/// 
namespace Currency
{
    public static class CurrencySettings
    {
        static double _dDefaultCurrencyRate = 1.0;
       static DataUtility objDUT = new DataUtility();
        #region  /*   **** Get System Currency Setting  *****  */


        /// <summary>
        /// 
        /// </summary>
       /// <param name="CurrencyId">String  , Currency Symbol </param>
        /// <returns></returns>
        public static string GetSymbol(string CurrencyId)
        {

            string _sCurrencyID = CurrencyId;
            string _SCurrencySymbol = (string)objDUT.GetScalar("Select CurrencySymbol from  Currency_Master  where CMID ='" + _sCurrencyID + "'");
        return _SCurrencySymbol;
        }
        public static string GetCurrencyCode(string CurrencyId)
        {

            string _sCurrencyID = CurrencyId;
            string _SCurrencySymbol = (string)objDUT.GetScalar("Select CurrencyCode from  Currency_Master  where CMID ='" + _sCurrencyID + "'");
            return _SCurrencySymbol;
        } 
        /// <summary>
        /// This funcation Use for getting Currency Symbol
        /// </summary>
        /// <param name="dropdownlist">DropDownList</param>
        /// <returns>String , Currency Symbol</returns>
        public static string _SelectedCurrencySymbol(this DropDownList dropdownlist)
        {

            string _sCurrencyID = dropdownlist.SelectedValue;
            string _SCurrencySymbol = (string)objDUT.GetScalar("Select CurrencySymbol from  Currency_Master  where CMID ='" + _sCurrencyID + "'");
            return _SCurrencySymbol;
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="CurrencyId">String  , Currency Rate </param>
        /// <returns></returns>
        public static string GetRate(string CurrencyId)
        {

            string _sCurrencyID = CurrencyId;
            double _DCurrencyRate = Convert.ToDouble(objDUT.GetScalar("Select isnull(CurrencyRate,'1') as 'CurrencyRate' from  Currency_Master  where CID ='96'"));
            string _SCurrencyRate = string.Format("{0:f}",_DCurrencyRate);
            return _SCurrencyRate;
        }
        /// <summary>
        /// This funcation Use for getting Currency Rate
        /// </summary>
        /// <param name="dropdownlist">DropDownList</param>
        /// <returns>String , Currency Symbol</returns>
        public static string _SelectedCurrencyRate(this DropDownList dropdownlist)
        {

            string _sCurrencyID = dropdownlist.SelectedValue;
            double _DCurrencyRate = Convert.ToDouble(objDUT.GetScalar("Select isnull(CurrencyRate,'1') as 'CurrencyRate'  from  Currency_Master  where CID ='96'"));
            string _SCurrencyRate = string.Format("{0:f}", _DCurrencyRate);
            return _SCurrencyRate;
        }



        #endregion


        
#region  /*   **** Currency Rate *****  */         

        /// <summary>
        /// 
        /// </summary>
        /// <param name="textbox">Textbox</param>
        /// <returns>String</returns>
        public static string _CurrencyRate(this TextBox textbox)
        {
            double _dCurrency_rate = 2.29;
            string _sCurrency_rate = string.Format("{0:f}", Convert.ToDouble(textbox.Text) * _dCurrency_rate);
            return _sCurrency_rate;
        }
       
        /// <summary>
        ///  /// Get Value included Currency Rate
        /// </summary>
        /// <param name="_value">double</param>
        /// <returns>string</returns>
        public static string _ConvertCurrency(double _value)
        {
           
            double _dCurrency_rate = _value;
            string _sCurrency_rate = string.Format("{0:f}", _dCurrency_rate * Convert.ToDouble((string)HttpContext.Current.Session["CurrencyRate_Context"]));
            return _sCurrency_rate;
        }
      
        /// <summary>
        ///  /// Get Value included Currency Rate
        /// </summary>
        /// <param name="_value">int</param>
        /// <returns>string</returns>
        public static string _ConvertCurrency(int _value)
        {
            double _dCurrency_rate = Convert.ToDouble(_value);
            string _sCurrency_rate = string.Format("{0:f}", _dCurrency_rate * Convert.ToDouble((string)HttpContext.Current.Session["CurrencyRate_Context"]));
            return _sCurrency_rate;
        }
        /// <summary>
        ///  /// Get Value included Currency Rate
        /// </summary>
        /// <param name="_value">long</param>
        /// <returns>string</returns>
        public static string _ConvertCurrency(long _value)
        {
            double _dCurrency_rate = Convert.ToDouble(_value);
            string _sCurrency_rate = string.Format("{0:f}", _dCurrency_rate * Convert.ToDouble((string)HttpContext.Current.Session["CurrencyRate_Context"]));
            return _sCurrency_rate;
        }
        /// <summary>
        ///  /// Get Value included Currency Rate
        /// </summary>
        /// <param name="_value">string</param>
        /// <returns>double</returns>
        public static double _ConvertCurrency(string _value)
        {
            double _dCurrency_rate;
            bool result = double.TryParse(_value, out _dCurrency_rate);
            double _sCurrency_rate = result == true ? _dCurrency_rate * Convert.ToDouble((string)HttpContext.Current.Session["CurrencyRate_Context"]) : 0.0;
            return _sCurrency_rate;
        }

       

        public static string _ConvertCurrency(this Label label)
        {
            double _Dlabeltext = Convert.ToDouble(label.Text);
            string _sCurrency_rate = string.Format("{0:f}" , (_Dlabeltext * Convert.ToDouble((string)HttpContext.Current.Session["CurrencyRate_Context"])));
            return _sCurrency_rate;
        }
        public static string _ConvertCurrency(this HtmlInputText htmlinputtext)
        {
            double _Dlabeltext = Convert.ToDouble(htmlinputtext.Value);
            string _sCurrency_rate = string.Format("{0:f}", (_Dlabeltext * Convert.ToDouble((string)HttpContext.Current.Session["CurrencyRate_Context"])));
            return _sCurrency_rate;
        }
      

#endregion

#region  /*   **** Currency Symbole *****  */
            //public static string _CurrencySymbol(TextBox textbox)
            //{
            //    string _sCurrency_Symbol = (string)HttpContext.Current.Session["CurrencySymbol"];
            //    return _sCurrency_Symbol;
            //}
        public static string _CurrencySymbol()
        {
            string _sCurrency_Symbol = (string)HttpContext.Current.Session["CurrencySymbol_Context"];
            return _sCurrency_Symbol;
        }
      
#endregion
    }
}

namespace AdminCurrency
{
    public static class AdminCurrencySettings
    {
        static double _dDefaultCurrencyRate = 1.0;
        static DataUtility objDUT = new DataUtility();
        #region  /*   **** Get System Currency Setting  *****  */


        /// <summary>
        /// 
        /// </summary>
        /// <param name="CurrencyId">String  , Currency Symbol </param>
        /// <returns></returns>
        public static string GetSymbol(string CurrencyId)
        {
            string _sCurrencyID = CurrencyId;
            string _SCurrencySymbol = (string)objDUT.GetScalar("Select CurrencySymbol from  Currency_Master  where CMID ='" + _sCurrencyID + "'");
            return _SCurrencySymbol;
        }
        public static string GetCurrencyCode(string CurrencyId)
        {

            string _sCurrencyID = CurrencyId;
            string _SCurrencySymbol = (string)objDUT.GetScalar("Select CurrencyCode from  Currency_Master  where CMID ='" + _sCurrencyID + "'");
            return _SCurrencySymbol;
        }
        /// <summary>
        /// This funcation Use for getting Currency Symbol
        /// </summary>
        /// <param name="dropdownlist">DropDownList</param>
        /// <returns>String , Currency Symbol</returns>
        public static string _SelectedCurrencySymbol(this DropDownList dropdownlist)
        {

            string _sCurrencyID = dropdownlist.SelectedValue;
            string _SCurrencySymbol = (string)objDUT.GetScalar("Select CurrencySymbol from  Currency_Master  where CMID ='" + _sCurrencyID + "'");
            return _SCurrencySymbol;
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="CurrencyId">String  , Currency Rate </param>
        /// <returns></returns>
        public static string GetRate(string CurrencyId)
        {

            string _sCurrencyID = CurrencyId;
            double _DCurrencyRate = Convert.ToDouble(objDUT.GetScalar("Select isnull(CurrencyRate,'1') as 'CurrencyRate' from  Currency_Master  where CID ='" + _sCurrencyID + "'"));
            string _SCurrencyRate = string.Format("{0:f}", _DCurrencyRate);
            return _SCurrencyRate;
        }
        /// <summary>
        /// This funcation Use for getting Currency Rate
        /// </summary>
        /// <param name="dropdownlist">DropDownList</param>
        /// <returns>String , Currency Symbol</returns>
        public static string _SelectedCurrencyRate(this DropDownList dropdownlist)
        {

            string _sCurrencyID = dropdownlist.SelectedValue;
            double _DCurrencyRate = Convert.ToDouble(objDUT.GetScalar("Select isnull(CurrencyRate,'1') as 'CurrencyRate'  from  Currency_Master  where CID ='" + _sCurrencyID + "'"));
            string _SCurrencyRate = string.Format("{0:f}", _DCurrencyRate);
            return _SCurrencyRate;
        }

        #endregion



        #region  /*   **** Currency Rate *****  */

        /// <summary>
        /// 
        /// </summary>
        /// <param name="textbox">Textbox</param>
        /// <returns>String</returns>
        public static string _CurrencyRate(this TextBox textbox)
        {
            double _dCurrency_rate = 2.29;
            string _sCurrency_rate = string.Format("{0:f}", Convert.ToDouble(textbox.Text) * _dCurrency_rate);
            return _sCurrency_rate;
        }

        /// <summary>
        ///  /// Get Value included Currency Rate
        /// </summary>
        /// <param name="_value">double</param>
        /// <returns>string</returns>
        public static string _ConvertCurrency(double _value)
        {

            double _dCurrency_rate = _value;
            string _sCurrency_rate = string.Format("{0:f}", _dCurrency_rate * Convert.ToDouble((string)HttpContext.Current.Session["A_CurrencyRate_Context"]));
            return _sCurrency_rate;
        }

        /// <summary>
        ///  /// Get Value included Currency Rate
        /// </summary>
        /// <param name="_value">int</param>
        /// <returns>string</returns>
        public static string _ConvertCurrency(int _value)
        {
            double _dCurrency_rate = Convert.ToDouble(_value);
            string _sCurrency_rate = string.Format("{0:f}", _dCurrency_rate * Convert.ToDouble((string)HttpContext.Current.Session["A_CurrencyRate_Context"]));
            return _sCurrency_rate;
        }
        /// <summary>
        ///  /// Get Value included Currency Rate
        /// </summary>
        /// <param name="_value">long</param>
        /// <returns>string</returns>
        public static string _ConvertCurrency(long _value)
        {
            double _dCurrency_rate = Convert.ToDouble(_value);
            string _sCurrency_rate = string.Format("{0:f}", _dCurrency_rate * Convert.ToDouble((string)HttpContext.Current.Session["A_CurrencyRate_Context"]));
            return _sCurrency_rate;
        }
        /// <summary>
        ///  /// Get Value included Currency Rate
        /// </summary>
        /// <param name="_value">string</param>
        /// <returns>double</returns>
        public static double _ConvertCurrency(string _value)
        {
            double _dCurrency_rate;
            bool result = double.TryParse(_value, out _dCurrency_rate);
            double _sCurrency_rate = result == true ? _dCurrency_rate * Convert.ToDouble((string)HttpContext.Current.Session["A_CurrencyRate_Context"]) : 0.0;
            return _sCurrency_rate;
        }



        public static string _ConvertCurrency(this Label label)
        {
            double _Dlabeltext = Convert.ToDouble(label.Text);
            string _sCurrency_rate = string.Format("{0:f}", (_Dlabeltext * Convert.ToDouble((string)HttpContext.Current.Session["A_CurrencyRate_Context"])));
            return _sCurrency_rate;
        }
        public static string _ConvertCurrency(this HtmlInputText htmlinputtext)
        {
            double _Dlabeltext = Convert.ToDouble(htmlinputtext.Value);
            string _sCurrency_rate = string.Format("{0:f}", (_Dlabeltext * Convert.ToDouble((string)HttpContext.Current.Session["A_CurrencyRate_Context"])));
            return _sCurrency_rate;
        }


        #endregion

        #region  /*   **** Currency Symbole *****  */
        //public static string _CurrencySymbol(TextBox textbox)
        //{
        //    string _sCurrency_Symbol = (string)HttpContext.Current.Session["CurrencySymbol"];
        //    return _sCurrency_Symbol;
        //}
        public static string _CurrencySymbol()
        {
            string _sCurrency_Symbol = (string)HttpContext.Current.Session["A_CurrencySymbol_Context"];
            return _sCurrency_Symbol;
        }

        #endregion
    }
}