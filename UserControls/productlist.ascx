<%@ Control Language="C#" AutoEventWireup="true" CodeFile="productlist.ascx.cs" Inherits="UserControls_productlist" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
 <div id="search">
                <asp:ImageButton ID="main_search_button" class="button-search_stic" runat="server"
                    ImageUrl="~/images/search-ico.jpg" Width="33px" Height="30px" OnClick="main_search_button_Click" />
                <div id="search_div">
                    <%--<div class="button-search_stic" id="main_search_button">
                    </div>--%>
                    <div class="dropdown">
                      
                    
                        <div class="searchcategories gradient"  id="searchcategories" style="border-left: 1px solid #bf0e01;
                            border-right: 1px solid #bf0e01; height:18px;">
                            <input type="hidden" name="route" id="route" value="product/search">
                            <input type="hidden" name="filter_category_id" id="filter_category_id" value="">
                            <input type="hidden" name="filter_sub_category" id="filter_sub_category" value="true">
                            <asp:DropDownList ID="ddlcategory" runat="server" class="searchcategorieslist" Width="120px">
                            </asp:DropDownList>
                        </div>
                        <div id="search">
                        <asp:TextBox ID="txtSearch" runat="server" placeholder="Search"></asp:TextBox>
                        <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtSearch"  
                    MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="1" CompletionInterval="1000" ServiceMethod="getproductlist">
                        </cc1:AutoCompleteExtender>
                       
                       </div>
                    </div>
                </div>
            </div>
