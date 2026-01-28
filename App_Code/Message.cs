//**************************************************************
//  Creator Name    : Fida Husain   
//  Creation Date   : 27/09/2014
//  Reason          : for Getiing Message
//  Updated By      :
//  Update Date     : 27/09/2014
//**************************************************************

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Configuration;

/// <summary>
/// Summary description for Message
/// </summary>
public class MSG
{
	public MSG()
	{
		//
		// TODO: Add constructor logic here
		//
	}
 /// <summary>
 /// This Method used for getting message 
 ///  Passing key from  Message/Web.Config file
 /// </summary>
 /// <param name="key">String</param>
 /// <returns>String</returns>
    public static string Show(string key)
    {
        /*
         * Path Change according to you  message config file
         *  OpenWebConfiguration("~")
         */
		  string msg_value = "" ;
		 try
		 {
        Configuration msgConfigraution = System.Web.Configuration.WebConfigurationManager.OpenWebConfiguration("~/Message/");
         msg_value = msgConfigraution.AppSettings.Settings[key].Value;
       //string msg_value = "";
	   }
	   catch
	   {
	   }
        return msg_value;
		
		
    }
    /// <summary>
    /// This Method used for getting message 
    ///  Passing msType Enum
    /// </summary>
    /// <param name="msg_type">Enum</param>
    /// <returns>Strindg text</returns>
    public static string Show(MsgType msg_type)
    {
        /*
         * Path Change according to you  message config file
         *  OpenWebConfiguration("~")
         */
        Configuration msgConfigraution = System.Web.Configuration.WebConfigurationManager.OpenWebConfiguration("~/Message/");
        string enum_msg_value = msgConfigraution.AppSettings.Settings[msg_type.ToString()].Value;
        //string enum_msg_value = "";
        return enum_msg_value;
    }
}