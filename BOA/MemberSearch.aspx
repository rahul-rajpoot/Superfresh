<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="MemberSearch.aspx.cs" Inherits="Memeber_List" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/2.2.4/jquery.min.js"></script>
    <script src="js/table2excel.js"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <%--    <script src="../Controler%20JS/list_voucher.aspx.js" type="text/javascript"></script>--%>

    <script>

        function Exportexcel() {
            var temtablem = $('#example').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
            filename: "MemberList.xls"
        });
     }


        var type_value = "Free";
        //________________________________________________Document Ready _________________________________


        jQuery(document).ready(function () {
 
            GetEVoucher('', '', '', '', '', '', '', '', '', '');
            getParams();
            //$('#example').DataTable({
            //    "lengthMenu": [[10, 25, 50, -1], [10, 25, 50, "All"]]
            //});
            //getKit('0');
            
        });
 

        //_______________________________________________Get All E- Voucher List _________________________________________

        //loginid, fname, lname, regdate_from, regdate_to, mobile, emailid, directMember, kid, sloginid, pan, bank)

        function GetEVoucher(loginid, fname, lname, regdate_from, regdate_to, mobile, emailid, directMember, kid, sloginid) {
            debugger;
            $.ajax({
                type: "POST",
                url: "getData.asmx/Membersearch",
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
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                   row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><a href="LoginAuto.aspx?id=' + jsonData[iCount].regno + '" target="_blank"  >' + jsonData[iCount].randomid + '</a></td>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].name + '</td>';
                row += '<td>' + jsonData[iCount].mobile + '</td>';
                row += '<td>' + jsonData[iCount].emailid + '</td>';
                row += '<td>' + jsonData[iCount].kid + '</td>';
                row += '<td ><span class="' + jsonData[iCount].statusClass + '"> ' + jsonData[iCount].Status + '</span></td>';
                row += '<td >' + jsonData[iCount].Password + '/' + jsonData[iCount].trPassword + '</td>';
                row += '<td  class="text-center"><a href="ProfileView.aspx?id=' + jsonData[iCount].regno + '" target="_blank"  ><i class="fa fa-search"></i></a>&nbsp&nbsp<a href="ProfileEdit.aspx?id=' + jsonData[iCount].regno + '" target="_blank"  ><i class="fa fa-edit"></i></a>&nbsp;&nbsp;<a href="Genealogy.aspx?id=' + jsonData[iCount].regno + '" target="_blank" ><i class="fa fa-tree"></i></a></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable({ "lengthMenu": [[10, 25, 50, -1], [10, 25, 50, "All"]]   }).val(table);
            $('#progressdiv').html("");
        }
       
        //_______________________________________________ Username Search on (TextChang) _________________________________________

        function GetMemberWise() {
            if ($("#<%=txtUN.ClientID%>").val().length >= 0) {

               // $('#progressicon_text').html('<img src="../image/progress new.GIF"   />');
                setTimeout(function GetMemberWise() { GetEVoucher($("#<%=txtUN.ClientID%>").val(), '', '', '', '', '', '', '', '', '') }, 100);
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
            var username = $('#<%=txtUN.ClientID%>').val();
            var calender = '';// $('#form-date-range').text();
            var kid = $('#sel1').val();
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
           // setTimeout(function FilterListEvoucher() { GetEVoucher('', '', '', calender, '', '', '', '', '', '') }, 100);
            setTimeout(function GetMemberWise() { GetEVoucher($("#<%=txtUN.ClientID%>").val(), $("#<%=txtname.ClientID%>").val(), '', calender, '', $("#<%=txtMobile.ClientID%>").val(), $("#<%=txtEmail.ClientID%>").val(), $("#<%=txt_dm.ClientID%>").val(), kid, $("#<%=txt_sname.ClientID%>").val()) }, 100);
            

       } 


        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Member List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
             //   GetEVoucher('', '', '', '', '', '', '', '', '', '');
            }
    
        }
 
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <input type="hidden" autocomplete="false" />
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">User Manager</a></li>
                <li><a href="#" title="">Users List</a></li>
            </ul>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Users List</h2>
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
                                            <h4><i class="icon-money"></i>Filter</h4>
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
                                                                <input type="text" id="txtUN" class="span8" onkeyup="return GetMemberWise();" runat="server" />
                                                                <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-6">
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
                                                <div class="row hidden">
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                Sponsor ID</label>
                                                            <div class="controls input-icon">
                                                                <input type="text" id="txt_sname" class="span8" onkeyup="return Getsname();" runat="server" />
                                                                <span id="span_id_sname" class="input-warning "><i id="progressicon_text_sname"></i></span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-6">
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
                                            <div class="row">
                                                <div class="col-sm-6">
                                                    <div class="control-group">
                                                        <label class="control-label">
                                                            Mobile No</label>
                                                        <div class="controls input-icon">
                                                            <input type="text" id="txtMobile" class="span8" onkeyup="return GetMobileWise();" runat="server" />
                                                            <span id="span_id_mobile" class="input-warning "><i id="progressicon_mobile"></i></span>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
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
               <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title" style="margin-left:20px;">
                            <div class="row">
                                <div class="col-md-6"><h4><i class="icon-list-ol"></i>Member List</h4>    </div>
                                <div class="col-md-6" align="right" style="padding: 10px 60px 0px 0px;" >  <button id="btCreate21" type="button" value="Create" class="btn btn-sm btn-warning" onclick="Exportexcel();"><i class="fa fa-export"></i> Export to Excel</button></div>                                                   
                            </div>
                           
                        </div>
                        <div class="widget-body" id="printT">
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
                                        <th>
                                            Package
                                        </th>
                                         <th >
                                            Status
                                        </th>
                                        <th >
                                            Password / Security Pin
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
            </div>
                    <!-- END EVOUCHER LIST -->
                    <!-- END PAGE CONTENT-->
            </div>
            <!-- END PAGE CONTAINER-->
    </div>
    
</asp:Content>
