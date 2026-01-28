<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="GetDistID.aspx.cs" Inherits="GetDistID" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
     
    <script>
        //________________________________________________ Document ready _________________________________


        $(document).ready(function () {
            SearchText();

        });
        //________________________________________________ AutoComplete ready _________________________________



        function SearchText() {
            $(".autosuggest").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteData",
                        data: "{'username':'" + $('#<%=txtSearch.ClientID %>').val() + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }
        //________________________________________________ Button Click [Get  UserID  AutoComplete]  _________________________________

        function GetMember_Details() {
            var errorText = '';
            username = $('#<%=txtSearch.ClientID %>').val();

            if (username == "") {
                errorText = " * Sorry , Enter the username. !!! <br>";
            }
            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> " + errorText);
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                $("#Div_memberDetails").addClass("DisplayNone");
                $("#Div_AccountDetails").addClass("DisplayNone");
                return false;
            }
            else {
                $('#errorDiv').hide();
                GetEvoucherDetails(username);
            }

        }

        //_______________________________________________ Cancel Button _____________________________

        function Cancel() {
            window.location.assign("ADefault.aspx");
        }
    </script>
    <script>
        function doClick(buttonName, e) {
            //the purpose of this function is to allow the enter key to
            //point to the correct button to click.
            var key;

            if (window.event)
                key = window.event.keyCode;     //IE
            else
                key = e.which;     //firefox

            if (key == 13) {
                //Get the button the user wants to have clicked
                var btn = document.getElementById(buttonName);
                if (btn != null) { //If we find the button click it
                    btn.click();
                    event.keyCode = 0
                }
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title=""><asp:Label ID="lblBread1" Text="Profile Manager" runat="server"></asp:Label> </a></li>
              <li><a href="#" title=""><asp:Label ID="lblBread2" Text="Edit Profile" runat="server"></asp:Label></a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2><asp:Label ID="lblPTitle1" Text="Edit Profile" runat="server"></asp:Label></h2>
                        <span><asp:Label ID="lblPTitle2" Text="Enter user id to edit profile" runat="server"></asp:Label></span>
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
        <!-- Top Bar Chart -->

        <!-- Panel Content -->

        <div class="panel-content ng-scope">

            <!-- BEGIN PAGE -->
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <!-- BEGIN PAGE HEADER-->
                <div class="row-fluid" style="display: none;">
                    <div class="span12">

                        <h3 class="page-title">
                            <asp:Label ID="page_title" runat="server" Text="Label"></asp:Label>
                            <small>
                                <asp:Label ID="small_page_title" runat="server" Text="Label"></asp:Label></small>
                        </h3>
                        <ul class="breadcrumb">
                            <li>
                                <a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                            </li>
                            <li><a id="acnker2" runat="server">
                                <asp:Label ID="lbl_menuname1" runat="server" Text=""></asp:Label></a><span class="divider">&nbsp;</span></li>
                            <li><a id="acnker1" runat="server">
                                <asp:Label ID="lbl_menuname" runat="server" Text=""></asp:Label></a><span class="divider-last ">&nbsp;</span></li>
                            <li class="pull-right search-wrap">
                                <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                    <div class="search-input-area">
                                        <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                        <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                    </div>
                                </form>
                            </li>
                        </ul>
                        <!-- END PAGE TITLE & BREADCRUMB-->
                    </div>
                </div>
                <!-- END PAGE HEADER-->

                <!--Enter Evoucher -->
                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4><i class="icon-money"></i>
                                                <asp:Label ID="lbl_boxheader" runat="server" Text="Label"></asp:Label></h4>
                                            <span class="tools">
                                                <a href="javascript:;" class="icon-chevron-up"></a>
                                            </span>
                                        </div>
                                        <div id="errorDiv" runat="server"></div>

                                        <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class="row">
                                                    <div class="control-group">
                                                        <div class="col-sm-2">
                                                            <label class="label-d-height">User Name</label>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <div class="sf_columns">
                                                                <input type="text" id="txtSearch" name="txtSearch" runat="server" class="autosuggest span10  classic-search" autofocus="true" tabindex="1" />
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-3">

                                                            <button class="btn sky-skin btn-9" type="button" id="SchButton" onserverclick="GetDistributorRegNo" runat="server">
                                                                Submit
                                                            </button>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <p align="center" id="progressbar">
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </div>
</asp:Content>