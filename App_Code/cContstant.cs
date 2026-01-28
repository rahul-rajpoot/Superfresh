//**************************************************************
//  Creator Name    : Dipak Sinha    
//  Creation Date   : 17/10/2007
//  Reason          : To create Database driven generic methods.
//  Updated By      :
//  Update Date     :
//**************************************************************

using System;
using System.Configuration;


/// <summary>
/// Description for cContstant 
/// </summary>
public class cContstant
{
    public static string vMember = ConfigurationManager.AppSettings["MemberHeading"].ToString();
}
