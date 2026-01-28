using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Security.Cryptography;
using System.Text;
using System.IO;
using System.Web.UI.HtmlControls;
using SmartSoft.QueryStringEncryption;
public partial class BOA_RSSSubSectionPage : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    DataTable _datatable;
    protected void Page_Load(object sender, EventArgs e)
    {
        BindCategory();
    }
    private void BindCategory()
    {
        try
        {
            _datatable = objDUT.GetDataTable("Select   Title as 'ChaneelTitle',  Description as 'ChannelDescription',  link as 'ChannelLink', id as 'ChannelID' , ViewLink from Channel");
            RSSRepeater1.DataSource = _datatable;
            RSSRepeater1.DataBind();
            RSSRepeater2.DataSource = _datatable;
            RSSRepeater2.DataBind();
        }
        catch (Exception excep)
        {
        }
        finally
        {
            _datatable.Dispose();
        }
    }
    private string Encrypt(string clearText)
    {
        string EncryptionKey = "MAKV2SPBNI99212";
        byte[] clearBytes = Encoding.Unicode.GetBytes(clearText);
        using (Aes encryptor = Aes.Create())
        {
            Rfc2898DeriveBytes pdb = new Rfc2898DeriveBytes(EncryptionKey, new byte[] { 0x49, 0x76, 0x61, 0x6e, 0x20, 0x4d, 0x65, 0x64, 0x76, 0x65, 0x64, 0x65, 0x76 });
            encryptor.Key = pdb.GetBytes(32);
            encryptor.IV = pdb.GetBytes(16);
            using (MemoryStream ms = new MemoryStream())
            {
                using (CryptoStream cs = new CryptoStream(ms, encryptor.CreateEncryptor(), CryptoStreamMode.Write))
                {
                    cs.Write(clearBytes, 0, clearBytes.Length);
                    cs.Close();
                }
                clearText = Convert.ToBase64String(ms.ToArray());
            }
        }
        return clearText;
    }
    protected void RSSRepeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.AlternatingItem || e.Item.ItemType == ListItemType.Item)
        {
            HtmlAnchor AnchorlinkRss = e.Item.FindControl("rsslink") as HtmlAnchor; 
            HiddenField channelID = e.Item.FindControl("ChannelIDHiddenField1") as HiddenField;
            Label lblrsslink = e.Item.FindControl("lblrsslink") as Label;
           
            AnchorlinkRss.HRef = "../Handler/DynamicRssCreator.ashx?id="+Encryption64.Encrypt(channelID.Value.ToString(), "FIDA");
            lblrsslink.Text = "http://www.STT Venture.alpssoftech.us/Handler/DynamicRssCreator.ashx?id=" + Encryption64.Encrypt(channelID.Value.ToString(), "MAKV2SPBNI99212");
        }
    }
}