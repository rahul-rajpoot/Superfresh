<%@ Control Language="C#" AutoEventWireup="true" CodeFile="memberDetail.ascx.cs"
    Inherits="UserControls_memberDetail" %>
<%@ Register Src="~/UserControls/JqueryReferences.ascx" TagName="JqueryReferences"
    TagPrefix="uc1" %>
<%--   meta name="viewport" content="width=device-width, initial-scale=1">--%>
<link rel="stylesheet" href="http://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.3.0/css/font-awesome.min.css">
<link rel="stylesheet" href="w3css.css">
<link rel="foundation-icons.css" href="w3css.css">
<link href="MyStyles.css" rel="stylesheet" type="text/css" />
<style>
    .gg
    {
        border-radius: 50%;
        width: 200px;
        height: 200px;
        margin: 5px 5px 5px 5px;
    }
</style>
<table class="table" style="width: 85%;" cellpadding="0" cellspacing="0" 
    bgcolor="#006666">
    <tr>
        <td colspan="3" class="tableHeading" style="color:white;">
            Sales Report&nbsp;
        </td>
    </tr>
    <tr>
        <td align="left" valign="middle">
            &nbsp;</td>
        <td align="left" valign="middle">
            &nbsp;</td>
        <td align="left" valign="middle">
            &nbsp;</td>
    </tr>
    <tr>
        <td align="center" valign="middle">
         
                <img id="Img1" src="~/images/sale3.png" style="width: 50px; height: 50px;" runat="server" /></td>
        <td  align="center" valign="middle">
           
            <img id="Img2" src="~/images/sale4.png" style="width: 50px; height: 50px;" runat="server" /></td>
        <td  align="center" valign="middle">
           
            <img id="Img3" src="~/images/sale2.png" style="width: 50px; height: 50px;" runat="server" /></td>
    </tr>
    <tr>
        <td align="left" valign="middle">
            &nbsp;</td>
        <td align="left" valign="middle">
            &nbsp;</td>
        <td align="left" valign="middle">
            &nbsp;</td>
    </tr>
    <tr>
        <td  align="center" valign="middle" >
            <%--<div class="gg">--%>
              
               <div style="font-size:15px;  font-weight: 600;"> Monthly Sale</div>
            <%--</div>--%>
        </td>
        <td  align="center" valign="middle">
          
           <div style="font-size:15px;  font-weight: 600;"> Weekly Sale</div>
            </td>
        <td  align="center" valign="middle">
          
           <div style="font-size:15px;  font-weight: 600;"> Today's Sale</div>
            </td>
    </tr>
    <tr>
        <td align="left" valign="middle">
            &nbsp;</td>
        <td align="left" valign="middle">
            &nbsp;</td>
        <td align="left" valign="middle">
            &nbsp;</td>
    </tr>
    <tr>
        <td  align="center" valign="middle">
            
               <div style="color:red;"> <asp:Label ID="lblmonthlysale1" style="color:rgba(255, 235, 205, 0.82);" runat="server"></asp:Label></div>
        </td>
        <td  align="center" valign="middle">
           
            <asp:Label ID="lblweeklysale1" style="color:rgba(255, 235, 205, 0.82);" runat="server"></asp:Label>
        </td>
        <td  align="center" valign="middle">
          
            <asp:Label ID="Labeldalysale" style="color:rgba(255, 235, 205, 0.82);" runat="server"></asp:Label>
        </td>
    </tr>
     <tr>
        <td align="left" valign="middle">
            &nbsp;</td>
        <td align="left" valign="middle">
            &nbsp;</td>
        <td align="left" valign="middle">
            &nbsp;</td>
    </tr>
</table>
