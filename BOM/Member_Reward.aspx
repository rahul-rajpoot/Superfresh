<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true"
    CodeFile="Member_Reward.aspx.cs" Inherits="BOM_Member_Reward" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css" />
    <%-- <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.4.2/jquery.min.js"></script>  --%>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script>
        $(function () {
            $("#ctl00_ContentPlaceHolder1_txtdate").datepicker();
        });
    </script>
    <script>
        var CurrencyCode = '<%= Session["CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
        //________________________________________________ Document ready _________________________________

        $(document).ready(function () {
            GetOReward();
        });

        //_______________________________________________Get Orange grahak Reward List _________________________________________
        function GetOReward() {
            var username = '<%=  Session["Mloginid"] %>';

            $("#<%=txtto.ClientID%>").val(username);
            $.ajax({
                type: "POST",
                url: "../BOA/getdata.asmx/RewardForOgrahak",
                data: "{loginid:'" + username + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindORewarda,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });
        }

        function BindORewarda(ResultDataO) {
            var table = '';
            var jsonData = ResultDataO.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td class="hidden-phone">' + jsonData[iCount].rlevelO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].rank + '</td>';


                if (iCount > 0) {
                    row += '<td class="hidden-phone">+' + jsonData[iCount].targetpointO + '</td>';

                }
                else {
                    row += '<td class="hidden-phone">' + jsonData[iCount].targetpointO + '</td>';
                }
                row += '<td class="hidden-phone">' + jsonData[iCount].totaltargetpointO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].RPleftO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].RPrightO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].RpachivedO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].RpRemainingO + '</td>';
                // row += '<td class="hidden-phone">' + jsonData[iCount].RPtotalO + '</td>';
                //row += '<td class="hidden-phone">' + jsonData[iCount].RPdRemaininigO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].RPgiftO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].remark + '</td>';
                row += '<td><span class="label label-' + jsonData[iCount].colorclass + '">' + jsonData[iCount].RPstatusO + '</span></td>';
                row += '<td><a href="Javascript:;" data-toggle="modal"   style="text-decoration:none;" class="label label-null"> ' + jsonData[iCount].delevered + '</a></span></td>';
                //                row += '<td>' + (jsonData[iCount].TdsDeducted * '<%= Session["CurrencyRate"] %>').toFixed(2) + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
        }

        function ChangeStatus(rlevel) {

            level = rlevel;
        }
        //_______________________________________________ Cancel Button _____________________________

        function Cancel() {
            window.location.assign("Default.aspx");
        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Reward List ", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function callPrint1() {
            w = window.open("printwelcome1.htm?name=Reward List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function callPrint2() {
            w = window.open("printwelcome2.htm?name=Reward List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }


        function update() {

            var loginid = '<%=  Session["Mloginid"] %>';

            var deliverdate = $("#<%=txtdate.ClientID%>").val();

            var comment = $("#<%=txtcomment.ClientID%>").val();

            $.ajax({
                type: "POST",
                url: "getdata.asmx/updaterecordM",
                data: "{loginid:'" + loginid + "',deliverdate:'" + deliverdate + "',comment:'" + comment + "',level:'" + level + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: updatedata,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });


        }

        function updatedata(resuld) {

            var result = resuld.d;
            if (result == 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Record Update Successfully.");
                $('#example').dataTable().fnDestroy();
                GetOReward();

            }
            else {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Record Not Updated Successfully.");
            }

        }


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                     
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span> </li>
                        <li><a href="javascript:;">Financial Report</a><span class="divider">&nbsp;</span></li>
                        <li><a href="member_reward.aspx">Reward and Award</a><span class="divider-last">&nbsp;</span></li>
                        
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <div id="errorDiv">
            </div>
            <!-- Member Details Status CONTENT -->
            <UserControl:Distributor ID="Distributroid1" runat="server" />
            <!-- END Member Details Status CONTENT -->
            <!-- Sponosor LIST  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Member Reward
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="span12  " align="left">
                            legends: <span style="color: Red">A-Achieved,Y-Yes,N-No, </span>
                        </div>
                        <div class="widget-body" id="printT">
                            <table class="table table-bordered table-hover" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th rowspan="2" valign="middle" style="padding-left: 5px; width: 56px !important">
                                            #
                                        </th>
                                        <th align="center" rowspan="2" style="text-align: center; padding-left: 25px;">
                                            Rank
                                        </th>
                                        <th align="center" colspan="6" style="text-align: center; padding-left: 25px;">
                                            Reward Point
                                        </th>
                                        <%-- <th align="center" valign="top" colspan="2" style="border-left: 1px solid white;
                                            text-align: center; width: 18%;">
                                            Duration(Days)
                                        </th>--%>
                                        <th align="center" rowspan="2" valign="middle">
                                            Gift
                                        </th>
                                         <th align="center" rowspan="2" valign="middle">
                                            Remark
                                        </th>
                                        <th align="center" rowspan="2" valign="middle">
                                            Status
                                        </th>
                                        <th align="center" rowspan="2" valign="middle" style="width: 13%;">
                                            Pay Status
                                        </th>
                                    </tr>
                                    <tr style="background-color: #F0F0F0">
                                        <th align="right" style="padding-right: 2px;">
                                            Target RP
                                        </th>
                                        <th align="right" style="padding-right: 2px;">
                                            Target Total RP
                                        </th>
                                        <th align="right" style="padding-right: 2px;">
                                            LEFT
                                        </th>
                                        <th align="right" style="padding-right: 2px;">
                                            RIGHT
                                        </th>
                                        <th align="right" style="padding-right: 2px;">
                                            Achieved
                                        </th>
                                        <th align="right" style="padding-right: 2px;">
                                            Remaining
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <div id="DisableDiv">
            </div>
            <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                        ×</button>
                    <h4 id="H4">
                        Delivery Details</h4>
                </div>
                <div class="modal-body">
                    <div id="Div10">
                    </div>
                    <div class="form-horizontal">
                        <div id="div40" class="control-group">
                            <!--Border Color-->
                            <label class="control-label">
                                Deliver To</label>
                            <div class="controls input-icon">
                                <asp:TextBox ID="txtto" runat="server" Enabled="false"></asp:TextBox>
                            </div>
                        </div>
                        <div id="div23" class="control-group">
                            <!--Border Color-->
                            <label class="control-label">
                                Delivery Date
                            </label>
                            <div class="controls input-icon">
                                <!--Icon put within Textbox-->
                                <asp:TextBox ID="txtdate" CssClass="span6 tooltips" runat="server" data-placement="right" data-original-title="Enterdelivery Date !!"></asp:TextBox>
                                <!--Tooltip-->
                                <i id="i4"></i>
                                <!--Icon-->
                                </span>
                            </div>
                        </div>
                        <div id="div11" class="control-group">
                            <!--Border Color-->
                            <label class="control-label">
                                Comment
                            </label>
                            <div class="controls input-icon">
                                <!--Icon put within Textbox-->
                                <asp:TextBox ID="txtcomment" TextMode="MultiLine" CssClass="span6 tooltips" runat="server" data-placement="right" data-original-title="Enter Comment !!"></asp:TextBox>
                                <span id="span7" data-original-title="please write a valid Previous Password">
                                    <!--Tooltip-->
                                    <i id="i7"></i>
                                    <!--Icon-->
                                </span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <%-- <asp:Button ID="Button9" class="btn btn-success" runat="server" Text="Update" OnClick="btnaccountdetails_Click" />--%>
                    <button data-dismiss="modal" class="btn btn-primary" onclick="return update()">
                        Submit</button>
                    <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button" id="Button10">
                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                </div>
            </div>
        </div>
    </div>
    <!-- END PAGE -->
    <!-- END FOOTER -->
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <!-- END JAVASCRIPTS -->
</asp:Content>
