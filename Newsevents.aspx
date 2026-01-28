<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Newsevents.aspx.cs" Inherits="Newsevents" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <marquee direction="left" scrollamount="2" onmouseover="this.stop()" onmouseout="this.start()"
            height="25px">
                  
                   <asp:Label ID="newsevents" runat="server" ForeColor="White"></asp:Label> 
                 
                   
				 </marquee>
    </div>
    </form>
</body>
</html>
