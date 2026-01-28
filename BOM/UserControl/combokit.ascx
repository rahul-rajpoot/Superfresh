<%@ Control Language="C#" AutoEventWireup="true" CodeFile="combokit.ascx.cs" Inherits="UserControls_combokit" %>

<link rel="stylesheet" type="text/css" href="http://cdn.alpssoftech.us/ecom/style/owl.carousel.css"
    media="screen" />
<script>
		    $(document).ready(function() {
		
		      $("#owl-demo").owlCarousel({
		        items : 3,
		        lazyLoad : true,
		        autoPlay : true,
		        navigation : true,
			    navigationText : ["",""],
			    rewindNav : false,
			    scrollPerPage : false,
			    pagination : false,
    			paginationNumbers: false
		      });
		
		    });
</script>
<div id="sliderFrame" runat="server" style="background: #fff;
    height: 550px;
    overflow-y: scroll;
    /* margin-left: 0px; */
    width: 100%;">
    <asp:DataList ID="DataList1" runat="server" Width="100%" Font-Size="10px" CellPadding="5"
        CellSpacing="5" RepeatDirection="Horizontal" RepeatColumns="1" OnItemDataBound="DataList1_ItemDataBound">
        <ItemTemplate>
            <table width="100%" cellpadding="0" cellspacing="0" style="border: 1px solid #7FB3CD;
                font-family: Calibri; color: Gray; background-color: #ffffff;">
                <tr>
                    <td align="center" style="padding: 10px 0 10px 0; text-transform: capitalize;">
                        <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("combo_image") %>' ToolTip='<%# Eval("description")%>'
                            Width="60%" Height="120px" /><br />
                        <asp:Label ID="lbldetails" runat="server" Text='<%# Eval("name")%>' ToolTip='<%# Eval("description")%>'></asp:Label>
                        <asp:HiddenField ID="Hf_coid" runat="server" Value='<%# Eval("coid") %>' />
                    </td>
                </tr>
                <tr>
                    <td height="10px" style="border-bottom: 1px solid gray; border-top: 1px solid gray;
                        background-color: #D9EDF7; color: #3A87AD;">
                        <table width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td width="25%" align="center">
                                    Price &nbsp; :
                                </td>
                                <td width="30%" align="left">
                                    <%= Session["CurrencySymbol"]%><%# Eval("price","{0:f}")%>
                                </td>
                                <td width="20%" align="center">
                                    CRBP &nbsp; :
                                </td>
                                <td width="25%" align="left">
                                    <%# Eval("BBV", "{0:f}")%>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td style="padding: 10px 0 10px 0;">
                        <asp:DataList ID="DataList2" runat="server" Width="100%" Font-Size="10px">
                            <ItemTemplate>
                                <table width="100%" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td width="10%">
                                            &nbsp;<%# Container.ItemIndex+1 %>
                                        </td>
                                        <td width="35%">
                                            <%# Eval("catalogname")%>
                                        </td>
                                        <td align="center" width="5%">
                                            :
                                        </td>
                                        <td width="25%">
                                            <%= Session["CurrencySymbol"]%><%# Eval("BV_Price","{0:f}")%>
                                        </td>
                                        <td width="25%" align="left">
                                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("work") %>'></asp:Label>
                                        </td>
                                    </tr>
                                </table>
                            </ItemTemplate>
                            <AlternatingItemStyle BackColor="#F1F1F1" />
                        </asp:DataList>
                        <div class="span4 invoice-block pull-right" style="margin-right: 97px;
    padding-top: 10px;">
                            <a id="ancbtn" runat="server"><asp:Image ID="img" runat="server" Height="30px" ImageUrl="~/BOM/Images/add-basket.png" /></a></div>
                    </td>
                </tr>
            </table>
        </ItemTemplate>
        <ItemStyle Width="100%" HorizontalAlign="Center" />
    </asp:DataList>
</div>
