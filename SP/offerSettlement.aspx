<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true" CodeFile="offerSettlement.aspx.cs" Inherits="SP_offerSettlement" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <script src="js/table2excel.js"></script>
    <style type="text/css">
        .completionList
        {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px;
            height: 120px;
            overflow: auto;
            font-size: 10px;
            background-color: #FFFFFF;
            font-family: Calibri;
            z-index: 1050;
        }
        
        .listItem
        {
            color: #191919;
        }
        
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
        .ajax__calendar .ajax__calendar_container
        {
            z-index: 1100;
        }
    </style>
    <script type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                alert("Please Enter Only Numeric Value:");
                return false;
            }

            return true;

        }
        function Exportexcel() {
            var temtablem = $('#tblDataTables').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
                filename: "MyInventoryReport.xls"
            });
        }
    </script>
    <script type="text/javascript">
        function getPendingdispatch(BRID1, BARCODE1, SKUNO1, PNAME1, SubRATE1, BRIDSTATEID1, ComsubId1) {

            jQuery.ajax({
                type: "POST",
                url: "getdataBO.asmx/GetPDetailsReqOrder",

                data: "{brID:'" + BRID1 + "', pName:'" + PNAME1 + "', brcoDE:'" + BARCODE1 + "', SKUno:'" + SKUNO1 + "', MSUBRATE:'" + SubRATE1 + "', brIDStateID:'" + BRIDSTATEID1 + "', ComSUBID:'" + ComsubId1 + "'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Pdetails,
                error: function (xhr, status, error) {

                }
            });
        }
        function Pdetails(msg) {

            var jsonData = msg.d;


           
        }
    </script>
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
						{ "sType": 'string-case', "aTargets": [6] }
					],
                "aoColumns": [

                                { "bSortable": false },
                                { "bSortable": false },
                                 { "bSortable": false },
                                 { "bSortable": false },
                                { "bSortable": false },
                                 { "bSortable": false },
                                { "bSortable": false },
                //                                 { "bSortable": false },
                //                            { "bSortable": false },
                                ]
            });
        });

    </script>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                   Offer Settlement - March</div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr>
                    <td align="center">
                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="images/progress new.gif" alt="progress" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                        <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                            <tr>
                                <td align="right" style="padding-right: 30px;">
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate>
                                            <table id="FIELDSET1" runat="server" class="infoTable" style="width: 70%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                border-radius: 10px;">
                                                <tr>
                                                    <td colspan="1" style="border-bottom: #389Bc5 1px solid; width: 1000px;" class="tableHeading">
                                                        &nbsp; &nbsp; Filter Criteria :
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>

                                                        <table width="100%">
                                                            <tr>
                                                                <td align="right" width="20%">
                                                                    Username :
                                                                </td>
                                                                <td align="left" width="30%">
                                                                <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>                                                               
                                                                </td>
                                                                <td align="left" width="10%">
                                                                    &nbsp;
                                                                </td>
                                                                <td align="left" width="40%">
                                                                   <asp:Button ID="btFetch" OnClick="btFetch_Click" runat="server" Text="Get Details" CssClass="bt_Green" />
                                                                </td>
                                                            </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                <tr>
                                                    <td>
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                                </table>
                                                        <table id="Table1" runat="server" class="infoTable" style="width: 70%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                border-radius: 10px;">
                                                <tr>
                                                    <td colspan="1" style="border-bottom: #389Bc5 1px solid; width: 1000px;" class="tableHeading">
                                                        &nbsp; &nbsp; Details
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <table width="100%">
                                                            
                                                            <tr  style="height: 20px">
                                                                <td>
                                                                    <strong>Name :</strong>
                                                                </td>
                                                                <td align="left">
                                                                    <asp:Label ID="lblName" runat="server"></asp:Label>
                                                                </td>
                                                                <td>
                                                                    <strong>Mobile No.:</strong>
                                                                </td>
                                                                <td align="left">
                                                                    <asp:Label ID="lblMobile" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr  style="height: 20px">
                                                                <td>
                                                                    <strong>Offer:</strong>
                                                                </td>
                                                                <td>

                                                                </td>
                                                                <td>

                                                                </td>
                                                                <td>

                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align:center">
                                                                    <asp:Button ID="btSet" runat="server" Text="Make Settlement" CssClass="bt_Red" /> 
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                
                                                <tr>
                                                    <td align="center" colspan="1">
                                                        &nbsp;<asp:Label ID="lblMsg" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                            <table style="height: 20px">
                                            </table>
                                        </ContentTemplate>
                                        
                                    </asp:UpdatePanel>
                                    <%-- <table id="tblStateGrid" runat="server" width="100%">--%>
                                    <br />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </div>

</asp:Content>

