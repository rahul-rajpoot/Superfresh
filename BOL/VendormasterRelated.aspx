<%@ Page Language="C#" AutoEventWireup="true" CodeFile="VendormasterRelated.aspx.cs" Inherits="HO_VendormasterRelated" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <script type="text/javascript" charset="utf-8">
         jQuery.fn.dataTableExt.oSort['string-case-asc'] = function (x, y) {
             return ((x < y) ? -1 : ((x > y) ? 1 : 0));
         };

         jQuery.fn.dataTableExt.oSort['string-case-desc'] = function (x, y) {
             return ((x < y) ? 1 : ((x > y) ? -1 : 0));
         };

         $(document).ready(function () {
             hscroll = "useMinHeight";
             $('#tblDataTables').dataTable({
                 "bJQueryUI": true,
                 "bProcessing": true,
                 "sPaginationType": "full_numbers",
                 "aaSorting": [[0, 'asc']],
                 "aoColumnDefs": [
						{ "sType": 'string-case', "aTargets": [21] }
					],
                 "aoColumns": [
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },



                                ]
             });
         });

    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div style="padding-top: 20px">
     
        <table id="table2" runat="server" width="100%">
        
            <tr>
                <td align="center" colspan="6">
                    <asp:Label ID="lblmsg" runat="server" EnableViewState="false"></asp:Label>
                </td>
            </tr>
            <tr>
                <td width="100%">

                <table id="productC" runat="server" class="infoTable" style="width: 95%;
                                border: 1px solid #0099CC; box-shadow: inset 0px 0px 8px #90B6D8; border-radius: 10px;"
                                align="center">
                                <tr>
                                    <td style="border-bottom: #389Bc5 1px solid;" class="tableHeading" colspan="6">
                                        &nbsp; &nbsp; Vendor Details :
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="6">
                                        <asp:Label ID="lblStatus" runat="server" ViewStateMode="Disabled" CssClass="lblStatus"
                                            Visible="false" Font-Size="12pt" ForeColor="Red"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="6">
                                        <table style="width: 100%">
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    Vendor Name
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 10%; padding-top: 5px" align="left">
                                                    <asp:Label ID="txtvendorname" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Contact Person
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 10%;" align="left">
                                                    <asp:Label ID="txtcperson" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    Office Address
                                                </td>
                                                <td style="height: 25px;">
                                                    <span style="font-size: 9pt">:</span>
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    <asp:Label ID="txtoffaddress" runat="server" ValidationGroup="g1">
                                                    </asp:Label>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Website
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 10%;" align="left">
                                                    <asp:Label ID="txtwebsite" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    E-Mail Id
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:Label ID="txtemail" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    Country
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    &nbsp;:
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    <asp:Label ID="ddlcountry" runat="server"   >
                                                    </asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="color: #000000; height: 25px;">
                                                    State
                                                </td>
                                                <td style="height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="height: 25px;">
                                                    <asp:Label ID="ddlstate" runat="server" AutoPostBack="True"
                                                        Width="166px">
                                                    </asp:Label>
                                                </td>
                                                <td align="right" style="color: #000000; height: 25px;">
                                                    District</td>
                                                <td align="left" style="height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="height: 25px;">
                                                    <asp:Label ID="ddlcountry0" runat="server"   >
                                                    </asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="color: #000000; height: 25px;">
                                                    City
                                                </td>
                                                <td style="height: 25px;">
                                                    &nbsp;</td>
                                                <td align="left" style="height: 25px;">
                                                    <asp:Label ID="ddlcity" runat="server" >
                                                    </asp:Label>
                                                </td>
                                                <td align="right" style="color: #000000; height: 25px;">
                                                    Pin Code
                                                </td>
                                                <td align="left" style="height: 25px;">
                                                    :</td>
                                                <td align="left" style="height: 25px;">
                                                    <asp:Label ID="txtpincode" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    Mobile
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:Label ID="txtmobile" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Phone No.
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 25%;" align="left">
                                                    <asp:Label ID="txtphoneno" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    Fax No.
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:Label ID="txtfaxno" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    &nbsp;</td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    &nbsp;</td>
                                                <td style="width: 30%; height: 25%;" align="left">
                                                    &nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td colspan="6">
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="border-bottom: #0099CC 1px solid; padding-bottom: 7px;" colspan="6">
                                                    <hr style="border-top: #0099CC 1 px solid;" />
                                                    &nbsp;<span style="padding-left: 10px;"> Company Details : </span>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="6">
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    Address
                                                </td>
                                                <td style="height: 25px;">
                                                    <span style="font-size: 9pt">:</span>
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    <asp:Label ID="txtCAddress" runat="server"   ValidationGroup="g1">
                                                    </asp:Label>
                                                </td>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    Country
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    &nbsp;:
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    <asp:Label ID="ddlCCountry" runat="server">
                                                    </asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    State
                                                </td>
                                                <td style="height: 25px;">
                                                    :
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    <asp:Label ID="ddlCState" runat="server" >
                                                    </asp:Label>
                                                </td>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    District</td>
                                                <td style="height: 25px;" align="left">
                                                    :
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    <asp:Label ID="ddlCState0" runat="server" >
                                                    </asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    City
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:Label ID="ddlCCity" runat="server" >
                                                    </asp:Label>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Pin Code
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 25%;" align="left">
                                                    <asp:Label ID="txtCpincode" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    Mobile
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:Label ID="txtCmobile" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Phone No.
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 25%;" align="left">
                                                    <%--<asp:RadioButtonList ID="rdblist" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="1" Selected="True">Active</asp:ListItem>
                                                        <asp:ListItem Value="0">Deactive</asp:ListItem>
                                                    </asp:RadioButtonList>--%>
                                                    <asp:Label ID="txtCPhone" runat="server" ValidationGroup="g1" ></asp:Label>
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="height: 24px">
                                                    Status
                                                </td>
                                                <td style="height: 24px">
                                                    :</td>
                                                <td align="left" style="height: 24px">
                                                    <asp:Label ID="rdblist" runat="server"></asp:Label>
                                                </td>
                                                <td align="right" style="height: 24px">
                                                </td>
                                                <td align="left" style="height: 24px">
                                                </td>
                                                <td align="left" style="height: 24px">
                                                </td>
                                            </tr>
                                           
                                        </table>
                                    </td>
                                </tr>
                                <tr style="color: #000000">
                                    <td align="right">
                                        &nbsp;
                                    </td>
                                    <td>
                                        &nbsp;
                                    </td>
                                    <td align="left">
                                        &nbsp;
                                    </td>
                                    <td align="right">
                                        &nbsp;
                                    </td>
                                    <td align="left">
                                        &nbsp;
                                    </td>
                                    <td align="left">
                                        &nbsp;
                                    </td>
                                </tr>
                                <tr style="color: #000000; display: none;">
                                    <td align="right" colspan="6">
                                        <hr style="border-top: 1px solid #0099CC;" />
                                        &nbsp;
                                    </td>
                                </tr>   
                                
                            </table>
   
                </td>
            </tr>
        </table>
    </div>
    </form>
</body>
</html>
