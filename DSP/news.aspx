<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true" CodeFile="news.aspx.cs" Inherits="BO_news" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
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
						{ "sType": 'string-case', "aTargets": [1] }
					],
            "aoColumns": [
                               
                               
                                
                                { "bSortable": false }
                                ]
        });
    });

    </script>
    <div>
    <asp:Repeater ID="GridCity" runat="server">
                                    <HeaderTemplate>
                                        <table id="tblDataTables" cellpadding="0" cellspacing="0" style="width: 100%;" class="display format">
                                            <thead>
                                                <tr>
                                                    <th align="left" style="width: 5%;">
                                                        S.No.
                                                    </th>
                                                    <th align="left">
                                                        News
                                                    </th>
                                                   
                                                  
                                                </tr>
                                            </thead>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <tr class="odd">
                                            <td align="left">
                                                <%# Container.ItemIndex + 1 %>
                                            </td>
                                            <td align="left">
                                                <%# Eval("News") %>
                                            </td>
                                         
                                          
                                        </tr>
                                    </ItemTemplate>                                    
                                    
                                </asp:Repeater>
                                </div>
</asp:Content>

