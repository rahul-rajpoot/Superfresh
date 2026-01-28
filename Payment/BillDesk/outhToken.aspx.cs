using System;
using System.Security.Cryptography;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IdentityModel.Tokens.Jwt;
using Jose;

public partial class Payment_BillDesk_outhToken : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        using(var cryptoProvider=new RNGCryptoServiceProvider())
        {
            var APPID=Guid.NewGuid();
            byte[] secretKeyByteArray= new byte[32];
            cryptoProvider.GetBytes(secretKeyByteArray);
            var APIKey= Convert.ToBase64String(secretKeyByteArray);

        }

        JwtHeader h = new JwtHeader();
        h.Add("alg", "HS256");
        h.Add("clientid", "uatshipgv2");

        JwtPayload p= new JwtPayload();
        p.Add("orderid", "111");
        p.Add("amount", "231.00");
        p.Add("orderid", "111");
        p.Add("order_date", DateTime.UtcNow.AddHours(+05.30));
        p.Add("currency", "356");
        p.Add("ru", "https://demo.shisu.co.in/Payment/BillDesk/PayRequest.aspx");
        p.Add("currency", "356");
        p.Add("itemcode", "DIRECT");

        JwtSettings ss = new JwtSettings();
        ss.

        JwtSecurityToken s = new JwtSecurityToken();
        s.

    }
}