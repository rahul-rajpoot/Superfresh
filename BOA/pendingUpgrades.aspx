<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="pendingUpgrades.aspx.cs" Inherits="BOA_pendingUpgrades" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
        <script>

        var type_value = "Free";
        //________________________________________________Document Ready _________________________________


        jQuery(document).ready(function () {
            GetEVoucher('', '', '', '', '', '', '', '', '1', '');            
        });

        function GetEVoucher(loginid, fname, lname, regdate_from, regdate_to, mobile, emailid, directMember, kid, sloginid) {            
            $.ajax({
                type: "POST",
                url: "getData.asmx/PendingUpgrade",
                data: "{loginid:'" + loginid + "', fname:'" + fname + "', lname : '" + lname + "',regdate_from:'" + regdate_from + "',regdate_to:'" + regdate_to + "',mobile:'" + mobile + "', emailid:'" + emailid + "', directMember : '" + directMember + "',  kid:'" + kid + "',sloginid:'" + sloginid + "',pan:'',bank:''}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {
                    alert(error);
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
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].randomid + '</td>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].name + '</td>';
                row += '<td>' + jsonData[iCount].mobile + '</td>';
                row += '<td>' + jsonData[iCount].emailid + '</td>';
                row += '<td>' + jsonData[iCount].package + '</td>';
                row += '<td>' + jsonData[iCount].NoOfAccount + '</td>';
                row += '<td>' + jsonData[iCount].totalAmount + '/' + jsonData[iCount].fromWallet+'</td>';
                row += '<td class="'+jsonData[iCount].statusClass+'" >' + jsonData[iCount].Status + '</td>';
                row += '<td  class="text-center"><a href="Upgrade.aspx?id=' + jsonData[iCount].regno + '" target="_blank"  ><i class="fa fa-search"></i></a></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
        }
        //_______________________________________________ Username Search on (TextChang) _________________________________________

        function GetMemberWise() {
                if ($("#<%=txtUserName.ClientID%>").val().length >= 0) {

                $('#progressicon_text').html('<img src="../image/progress new.GIF"   />');
                setTimeout(function GetMemberWise() { GetEVoucher($("#<%=txtUserName.ClientID%>").val(), '', '', '', '', '', '', '', '', '') }, 100);
                }
            }
            //_______________________________________________ Name Search on (TextChang) _________________________________________

        function GetName() {
                if ($("#<%=txtname.ClientID%>").val().length >= 0) {
                $('#progressicon_text_Name').html('<img src="../image/progress new.GIF"   />');
                setTimeout(function GetName() { GetEVoucher('', $("#<%=txtname.ClientID%>").val(), '', '', '', '', '', '', '', '') }, 100);
                }
            }
            //_______________________________________________ Sponsor Name Search on (TextChang) _________________________________________

        function Getsname() {
                if ($("#<%=txt_sname.ClientID%>").val().length >= 0) {
                $('#progressicon_text_sname').html('<img src="../image/progress new.GIF"   />');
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
            var calender = '';// $('#form-date-range').text();
            var kid = $('#sel1').val();
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            // setTimeout(function FilterListEvoucher() { GetEVoucher('', '', '', calender, '', '', '', '', '', '') }, 100);
            setTimeout(function GetMemberWise() { GetEVoucher($("#<%=txtUserName.ClientID%>").val(), $("#<%=txtname.ClientID%>").val(), '', calender, '', $("#<%=txtMobile.ClientID%>").val(), $("#<%=txtEmail.ClientID%>").val(), $("#<%=txt_dm.ClientID%>").val(), kid, $("#<%=txt_sname.ClientID%>").val()) }, 100);


            } 

            </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">User Manager</a></li>
                <li><a href="#" title="">Pending Accounts Upgrade List</a></li>
            </ul>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Pending Accounts Upgrade</h2>
                        <span>List of all users</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>

                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>

                           
           <div class="panel-content ng-scope">
             <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4><i class="fa fa-filter"></i> Filter</h4>
                                                <span class="tools">
                                                    <a href="javascript:;" class="icon-chevron-up"></a>
                                                 </span>
                                        </div>
                                        <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class="row">
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                User Name</label>
                                                            <div class="controls input-icon">
                                                                <input type="text" id="txtUserName" autocomplete="false" class="span8" onkeyup="return GetMemberWise();" runat="server" />
                                                                <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                Name</label>
                                                            <div class="controls input-icon">
                                                                <input type="text" id="txtname" class="span8" autocomplete="false" onkeyup="return GetName();" runat="server" />
                                                                <span id="span_id_name" class="input-warning "><i id="progressicon_text_Name"></i></span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row hidden">
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                Sponsor ID</label>
                                                            <div class="controls input-icon">
                                                                <input type="text" id="txt_sname" class="span8" autocomplete="false" onkeyup="return Getsname();" runat="server" />
                                                                <span id="span_id_sname" class="input-warning "><i id="progressicon_text_sname"></i></span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                Direct Member</label>
                                                            <div class="controls input-icon">
                                                                <input type="text" id="txt_dm" class="span8" autocomplete="false" onkeyup="return GetDm();" runat="server" />
                                                                <span id="span_id_dm" class="input-warning "><i id="progressicon_text_dm"></i></span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            <div class="row">
                                                <div class="col-sm-6">
                                                    <div class="control-group">
                                                        <label class="control-label">
                                                            Mobile No</label>
                                                        <div class="controls input-icon">
                                                            <input type="text" id="txtMobile" class="span8" autocomplete="false" onkeyup="return GetMobileWise();" runat="server" />
                                                            <span id="span_id_mobile" class="input-warning "><i id="progressicon_mobile"></i></span>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="control-group">
                                                        <label class="control-label">
                                                            Email ID</label>
                                                        <div class="controls input-icon">
                                                            <input type="text" id="txtEmail" class="span8" onkeyup="return GetEmailWise();" autocomplete="false" runat="server" />
                                                            <span id="span_id_Email" class="input-warning "><i id="progressicon_Email"></i></span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                            <div class="row">
                                <div class="sol-sm-12" align="right">
                                    <div class="control-group">
                                        <div class="controls right">
                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();" class="btn btn-success">
                                                <i class="icon-search"></i>Search Member</button>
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
                                </div>
                            </div>
                    </div>
                </div>
             </div>
                    <!-- END FORM-->
                    <!-- EVOUCHER LIST  -->
               <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                        <div class="inbox-action mainheading">
                            <h4><i class="fa fa-list"></i> Pending Accounts Upgrade List</h4>                            
                        </div>

                            <div class="mesages-lists">
                                 <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                        <div class="table-responsive" id="printT">

                             <table class="table table-striped table-bordered table-advance table-hover" id="example">
                                <thead>

                                    <tr style="background-color: #F0F0F0">
                                       <th>#</th>
                                        <th >
                                            ID
                                        </th>
                                        <th >
                                            Username
                                        </th>
                                        <th >
                                            Name
                                        </th>
                                        <th>
                                            Mobile
                                        </th>
                                        <th>
                                            Email Id
                                        </th>
                                        <th>Package</th>
                                        <th>No of Account</th>
                                        <th>Total Amount/ From Wallet</th>
                                         <th >
                                            Status
                                        </th>
                                        <th >
                                            Action
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                              
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>     </div>
                </div> </div>
                </div>
            </div>     </div>
                </div>
            </div>
                    <!-- END EVOUCHER LIST -->
                    <!-- END PAGE CONTENT-->
            </div>
            <!-- END PAGE CONTAINER-->
    
</asp:Content>


