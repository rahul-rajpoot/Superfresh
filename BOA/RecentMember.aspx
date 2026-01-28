<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="RecentMember.aspx.cs" Inherits="BOA_recentMember" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <%--    <script src="../Controler%20JS/list_voucher.aspx.js" type="text/javascript"></script>--%>
    <script>

        var type_value = "Free";
        //________________________________________________Document Ready _________________________________


        jQuery(document).ready(function () {
            getParams();
           // getKit('0');

        });
 

        //_______________________________________________Kit Bind _________________________________________

        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetKit",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'-1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="" >--Select Kit--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                if (jsonData[iCount].kitType == '0' && JoinCtr == '0') {
                    JoinCtr = JoinCtr + 1;
                    table += '<optgroup label="----Joining Kit----" />'
                }
                if (jsonData[iCount].kitType == '1' && RechargeCtr == '0') {
                    RechargeCtr = RechargeCtr + 1;
                    table += '<optgroup label="----Recharge Kit----" />'
                }
                else {
                }
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
            }
            $('#sel1').html(table);



        }

        //_______________________________________________Get All E- Voucher List _________________________________________


        function GetEVoucher(loginid, fname, lname, regdate_from, regdate_to, mobile, emailid, directMember, kid, sloginid) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/RecentJoinedMember",
                data: "{loginid:'" + loginid + "', fname:'" + fname + "', lname : '" + lname + "',regdate_from:'" + regdate_from + "',regdate_to:'" + regdate_to + "',mobile:'" + mobile + "', emailid:'" + emailid + "', directMember : '" + directMember + "',  kid:'" + kid + "',sloginid:'" + sloginid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {

                }

            });
        }
        function SearchTextFuncation(txtsearch) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/RootMembersearch",
                data: "{textSearch:'" + txtsearch + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListVoucher(msg) {

            var table = '';
            var jsonData = msg.d;
   
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
                row += '<td>' + jsonData[iCount].name + '</td>';
                row += '<td>' + jsonData[iCount].regdate + '</td>';
                row += '<td>' + jsonData[iCount].mobile + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].sloginid + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].sname + '</td>';
//                row += '<td class="hidden-phone">' + jsonData[iCount].address + '</td>';
                row += '<td><a href="ProfileView.aspx?id=' + jsonData[iCount].regno + '" target="_blank"  >View </a></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
            $('#progressicon_text_Name').html("");
            $('#progressicon_text_sname').html("");
            $('#progressicon_text_dm').html("");
            $('#progressicon_mobile').html("");
            $('#progressicon_Email').html("");


        }
       
        //_______________________________________________ Username Search on (TextChang) _________________________________________

        function GetMemberWise() {
            if ($("#<%=txtUserName.ClientID%>").val().length >= 0) {

                $('#progressicon_text').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetMemberWise() { GetEVoucher($("#<%=txtUserName.ClientID%>").val(), '', '', '', '', '', '', '', '', '') }, 100);
            }
        }
        //_______________________________________________ Name Search on (TextChang) _________________________________________

        function GetName() {
            if ($("#<%=txtname.ClientID%>").val().length >= 0) {
                $('#progressicon_text_Name').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetName() { GetEVoucher('', $("#<%=txtname.ClientID%>").val(), '', '', '', '', '', '', '', '') }, 100);
            }
        }
        //_______________________________________________ Sponsor Name Search on (TextChang) _________________________________________

        function Getsname() {
            if ($("#<%=txt_sname.ClientID%>").val().length >= 0) {
                $('#progressicon_text_sname').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function Getsname() { GetEVoucher('', '', '', '', '', '', '', '', '', $("#<%=txt_sname.ClientID%>").val()) }, 100);
            }
        }
        //_______________________________________________ Direct Member Name Search on (TextChang) _________________________________________

        function GetDm() {
            if ($("#<%=txt_dm.ClientID%>").val().length >= 0) {
                $('#progressicon_text_dm').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetDm() { GetEVoucher('', '', '', '', '', '', '', $("#<%=txt_dm.ClientID%>").val(), '', '') }, 100);

            }
        }
        //_______________________________________________ Mobile Name Search on (TextChang) _________________________________________

        function GetMobileWise() {
            if ($("#<%=txtMobile.ClientID%>").val().length >= 0) {
                $('#progressicon_mobile').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetMobileWise() { GetEVoucher('', '', '', '', '', $("#<%=txtMobile.ClientID%>").val(), '', '', '', '') }, 100);

            }
        }
        //_______________________________________________ Email Name Search on (TextChang) _________________________________________

        function GetEmailWise() {
            if ($("#<%=txtEmail.ClientID%>").val().length >= 0) {
                $('#progressicon_Email').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetEmailWise() { GetEVoucher('', '', '', '', '', '', $("#<%=txtEmail.ClientID%>").val(), '', '', '') }, 100);

            }
        }

        //_______________________________________________ Kit Code Search on (Kit Item Change) _________________________________________

        function GetListEVoucher_ByKitID() {
            var kid = $('#sel1').val();
            if (kid <= 0) {
                GetEVoucher('', '', '', '', '', '', '', '', '', '');

            }
            else {
                GetEVoucher('', '', '', '', '', '', '', '', kid, '');
            }
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {
            var username = $('#<%=txtUserName.ClientID%>').val();
            var calender = $('#form-date-range').text();
            var kid = $('#sel1').val();
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
           // setTimeout(function FilterListEvoucher() { GetEVoucher('', '', '', calender, '', '', '', '', '', '') }, 100);
            setTimeout(function GetMemberWise() { GetEVoucher($("#<%=txtUserName.ClientID%>").val(), $("#<%=txtname.ClientID%>").val(), '', calender, '', $("#<%=txtMobile.ClientID%>").val(), $("#<%=txtEmail.ClientID%>").val(), $("#<%=txt_dm.ClientID%>").val(), kid, $("#<%=txt_sname.ClientID%>").val()) }, 100);
            

       } 


        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        //________________________________________________Query String  _________________________________

        function getParams() {
            var idx = document.URL.indexOf('?');
            var params = new Array();
            if (idx != -1) {
                var pairs = document.URL.substring(idx + 1, document.URL.length).split('&');
                for (var i = 0; i < pairs.length; i++) {
                    nameVal = pairs[i].split('=');
                    params[nameVal[0]] = nameVal[1];
                    SearchTextFuncation(nameVal[1]);
                }
            }
            else {
                GetEVoucher('', '', '', '', '', '', '', '', '', '');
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
                    <!-- BEGIN THEME CUSTOMIZER
                   <div id="theme-change" class="hidden-phone">
                       <i class="icon-cogs"></i>
                        <span class="settings">
                            <span class="text">Theme:</span>
                            <span class="colors">
                                <span class="color-default" data-style="default"></span>
                                <span class="color-gray" data-style="gray"></span>
                                <span class="color-purple" data-style="purple"></span>
                                <span class="color-navy-blue" data-style="navy-blue"></span>
                            </span>
                        </span>
                   </div>-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                     Recent Member <small>View recent joined member</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="list_voucher.aspx">Recent Member</a><span class="divider-last">&nbsp;</span></li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-search"></i>Search Member</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                           Type</label>
                                        <div class="controls">
                                         <select data-placeholder="-- Select --" class="span8" onchange="GetListEVoucher_ByKitID(this.value);"
                                                runat="server" tabindex="-1" id="sel1">
                                                <option value="0">Select</option>
                                                <option value="1">Promoter</option>
                                                <option value="2">Customer</option>
                                                
                                            </select>
                                          
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select Registration Date
                                        </label>
                                        <div class="controls">
                                            <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            User Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtUserName" class="span8" onkeyup="return GetMemberWise();" runat="server" />
                                            <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtname" class="span8" onkeyup="return GetName();" runat="server" />
                                            <span id="span_id_name" class="input-warning "><i id="progressicon_text_Name"></i></span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Sponsor ID</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txt_sname" class="span8" onkeyup="return Getsname();" runat="server" />
                                            <span id="span_id_sname" class="input-warning "><i id="progressicon_text_sname"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Email ID</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtEmail" class="span8" onkeyup="return GetEmailWise();" runat="server" />
                                            <span id="span_id_Email" class="input-warning "><i id="progressicon_Email"></i></span>
                                        </div>
                                    </div>
                                </div>
                                
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Mobile No</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtMobile" class="span8" onkeyup="return GetMobileWise();" runat="server" />
                                            <span id="span_id_mobile" class="input-warning "><i id="progressicon_mobile"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Direct Member</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txt_dm" class="span8" onkeyup="return GetDm();" runat="server" />
                                            <span id="span_id_dm" class="input-warning "><i id="progressicon_text_dm"></i></span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6" align="right">
                                    <div class="control-group">
                                        <div class="controls right">
                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();" class="btn btn-inverse">
                                                <i class="icon-search"></i> Search</button>
                                        </div>
                                    </div>
                                </div>
                                <div id="progressdiv" class="span6">
                                </div>
                            </div>
                            <br clear="all">
                        </div>
                    </div>
                </div>
                <!-- END EVOUCHER DETAILS -->
            </div>
            <!-- END FORM-->
            <!-- EVOUCHER LIST  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Recent Member List
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="widget-body" id="printT">
                            <table class="table table-striped table-hover table-bordered" id="example">
                                <thead>
                                    <tr>
                                        <th>
                                       Username
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Registration Date
                                        </th>
                                        <th>
                                             Mobile
                                        </th>
                                        <th class="hidden-phone">
                                       SponsorID
                                        </th>
                                        <th class="hidden-phone">
                                         Sponsor Name
                                        </th>
                                       <%-- <th class="hidden-phone">
                                         Address
                                        </th>--%>
                                        <th>
                                          Details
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
            <!-- END EVOUCHER LIST -->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
    </div>
    <!-- END PAGE -->
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
