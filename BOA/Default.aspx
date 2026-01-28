<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="BOA_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>

    <script type="text/javascript">
        function Isnumeric(txt) {

            var emailPat = /^(\".*\"|[A-Za-z]\w*)@(\[\d{1,3}(\.\d{1,3}){3}]|[A-Za-z]\w*(\.[A-Za-z]\w*)+)$/

            if (txt.match(emailPat)) {
                return true;
            }
            else {
                return false;
            }
        }
        function validate() {
            if (document.getElementById("<%=txtemail.ClientID %>").value == "") {
                alert("Enter Email Id");
                document.getElementById("<%=txtemail.ClientID %>").focus();
                return false;
            }
            if (!Isnumeric(document.getElementById("<%=txtemail.ClientID %>").value)) {
                alert("Invalid Email Id");
                document.getElementById("<%=txtemail.ClientID %>").focus();
                return false;
            }

            return true;
        }
    </script>
    <script>
        jQuery(document).ready(function () {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetAnnouncement",
                // url: "getData.asmx",
                //Pass the "Count" parameter, via JSON object.
                data: "{annID:''}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        });
        function BuildTable(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '';

                row += '.' + jsonData[iCount].Message + '<br/>';

                table += row;
            }

            $('#repMsg').html(table);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <table class="table visible-phone" style="display: none">
                    <tbody>
                        <tr>
                            <td>
                                <div class="stats-circle turquoise-color">
                                    <i class="icon-group"></i>
                                </div>
                                <p>
                                    <strong>
                                        <asp:Label ID="lblTotal" runat="server" Text="0" /></strong><br>
                                    Total Promoter
                                </p>
                            </td>
                            <td>
                                <div class="stats-circle red-color">
                                    <i class="icon-user"></i>
                                </div>
                                <p>
                                    <strong>
                                        <asp:Label ID="lblToday" runat="server" Text="0" /></strong><br>
                                    Today's Promoter
                                </p>
                            </td>
                            <td>
                                <div class="stats-circle green-color">
                                    <i class="icon-shopping-cart"></i>
                                </div>
                                <p>
                                    <strong>
                                        <asp:Label ID="lblTotalLiveBoardM" runat="server" Text="0"></asp:Label></strong><br>
                                    Active Promoter
                                </p>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="stats-circle gray-color">
                                    <i class="icon-comments-alt"></i>
                                </div>
                                <p>
                                    <strong>
                                        <asp:Label ID="lblTotalMatureBoardM" runat="server" Text="0"></asp:Label></strong><br>
                                    Complete Board
                                </p>
                            </td>
                            <td>
                                <div class="stats-circle purple-color">
                                    <i class="icon-gift"></i>
                                </div>
                                <p>
                                    <strong>
                                        <%= Session["A_CurrencySymbol"]%>
                                        <asp:Label ID="lblTotalAmountM" runat="server" Text="0"></asp:Label>
                                        <%= Session["A_CurrencyCode"]%>
                                    </strong>
                                    <br>
                                    Amount Collected
                                </p>
                            </td>
                            <td>
                                <div class="stats-circle blue-color">
                                    <i class="icon-bar-chart"></i>
                                </div>
                                <p>
                                    <strong>
                                        <%= Session["A_CurrencySymbol"]%>
                                        <asp:Label ID="lblAmountDistributedM" runat="server" Text="0"></asp:Label>
                                        <%= Session["A_CurrencyCode"]%>
                                    </strong>
                                    <br />
                                    Amount Distributed
                                </p>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Hi <span>
                            <asp:Label class="username" ID="userName" runat="server">Devendra</asp:Label></span>, Welcome back</h2>
                        <span>Admin Panel</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->

        <div class="panel-content">
            <div class="row">
                <div class="col-md-6">
                    <div class="mini-stats-sec">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="widget">
                                    <div class="widget-controls"><span class="refresh-content"><i class="fa fa-refresh"></i></span></div>
                                    <!-- Widget Controls -->
                                    <div class="mini-stats ">
                                        <span class="red-skin"><i class="fa fa-area-chart"></i></span>
                                        <p>Active/Total Customer</p>
                                        <h3>
                                            <asp:Label ID="lbltotalActivation" runat="server" Text="0"></asp:Label>/<asp:Label ID="lblTotalMember" runat="server" Text="0"></asp:Label></h3>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="widget">
                                    <div class="widget-controls"><span class="refresh-content"><i class="fa fa-refresh"></i></span></div>
                                    <!-- Widget Controls -->
                                    <div class="mini-stats ">
                                        <span class="sky-skin"><i class="fa fa-user"></i></span>
                                        <p> Active / Today's </p>
                                        <h3>
                                            <asp:Label ID="lbltodayMActive" runat="server" Text="0"></asp:Label>/<asp:Label ID="lblTodayMember" runat="server" Text="0"></asp:Label></h3>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="widget">
                                    <div class="widget-controls"><span class="refresh-content"><i class="fa fa-refresh"></i></span></div>
                                    <!-- Widget Controls -->
                                    <div class="mini-stats ">
                                        <span class="purple-skin"><i class="fa fa-bullhorn"></i></span>
                                        <p>Today's Pending / <br/>Confirmed Order </p>
                                        <h3>
                                            <asp:Label ID="lbltodaysTotalOrder" runat="server" Text="0"></asp:Label>/<asp:Label ID="lbltodaysConfirmOrder" runat="server" Text="0"></asp:Label></h3>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="widget">
                                    <div class="widget-controls"><span class="refresh-content"><i class="fa fa-refresh"></i></span></div>
                                    <!-- Widget Controls -->
                                    <div class="mini-stats ">
                                        <span class="pink-skin"><i class="fa fa-briefcase"></i></span>
                                        <p>Pending / <br/>Total Withdrawal</p>
                                        <h3>
                                            <asp:Label ID="lblstoreorder" runat="server" Text="XXXXX"></asp:Label>
                                            /
                                            <asp:Label ID="lblonlineorder" runat="server" Text="XXXXX"></asp:Label></h3>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- Mini stats Sec -->
                    <div class="widget hidden">
                        <div class="widget-controls"><span class="refresh-content"><i class="fa fa-refresh"></i></span></div>
                        <!-- Widget Controls -->
                        <div class="total-sales-sec">
                            <div class="circle-chart">
                                <div class="cirlce-chart-detail">
                                    <span>TODAY</span>
                                    <h5>
                                        <asp:Label ID="Labelcnfrm2" runat="server" Text="0"></asp:Label>/<asp:Label ID="Labelpndng2" runat="server" Text="0"></asp:Label></h5>
                                </div>
                                <p class="data-attributes">
                                    <span data-peity='{ "fill": ["#faa5ff", "#e8edf2"],   "innerRadius": 56, "radius": 70 }'>
                                        <asp:Label ID="Label7" runat="server" Text="0"></asp:Label>/<asp:Label ID="Label8" runat="server" Text="0"></asp:Label></span>
                                </p>
                            </div>
                            <!-- Circle Chart -->
                            <div class="total-sales-info">
                                <span><h5>Package Wise Joinings </h5></span>
                                <ul>
                                    <li><span>Startup</span>
                                        <h5><asp:Label ID="lbl1" runat="server" Text="0"></asp:Label></h5>
                                    </li>
                                    <li><span>Bronze</span>
                                        <h5>
                                            <asp:Label ID="lbl2" runat="server" Text="0"></asp:Label></h5>
                                    </li>
                                    <li><span>Silver</span>
                                        <h5>
                                            <asp:Label ID="lbl3" runat="server" Text="0"></asp:Label></h5>
                                    </li>
                                    <li><span>Gold</span>
                                        <h5>
                                            <asp:Label ID="lbl4" runat="server" Text="0"></asp:Label></h5>
                                    </li>
                                    <li><span>Platinum</span>
                                        <h5>
                                            <asp:Label ID="lbl5" runat="server" Text="0"></asp:Label></h5>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                      <div class="widget">
                        <div class="widget-controls"><span class="close-content"><i class="fa fa-trash-o"></i></span><span class="refresh-content"><i class="fa fa-refresh"></i></span></div>
                        <!-- Widget Controls -->
                        <div class="our-clients-sec">
                            <div class="widget-title">
                                <h3>Recent Customer</h3>
                            </div>
                            <div>
                                <asp:Label ID="lblmsg" runat="server" ForeColor="RED"></asp:Label>
                            </div>
                            <div id="people-list" class="client-list">
                                <asp:Repeater ID="RepNew" runat="server">
                                    <HeaderTemplate>
                                        <table class="table table-striped table-bordered table-advance table-hover">
                                            <thead>
                                                <tr>
                                                    <th>
                                                        <i class="icon-list"></i>
                                                    </th>
                                                    <th>
                                                        <i class="icon-user"></i> User ID
                                                    </th>
                                                    <th>
                                                        <i class="icon-calendar"></i> D.O.J
                                                    </th>
                                                    <th>
                                                        <i class="icon-rocket"></i> Package
                                                    </th>
                                                    <th>
                                                        <i class="icon-trophy"></i> Status
                                                    </th>                                                   
                                                </tr>
                                            </thead>
                                            <tbody>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <tr>
                                            <td>
                                                <%# Eval("row")%>
                                            </td>
                                            <td>
                                                <a href='<%# Eval("regNo","Profileview.aspx?id={0}") %>'>
                                                    <%# Eval("Loginid") %></a>
                                            </td>
                                            <td>
                                                <%# Eval("RegDate","{0:dd-MM-yyyy}") %>
                                            </td>
                                            <td>
                                                <%# Eval("pack") %>
                                            </td>
                                            
                                            <td>
                                                <asp:Label ID="lblsct" runat="server" Text='<%# Eval("active")%>'></asp:Label>
                                            </td>                                            
                                        </tr>
                                    </ItemTemplate>
                                    <FooterTemplate>
                                        </tbody> </table>
                                    </FooterTemplate>
                                </asp:Repeater>
                            </div>
                            <a href="MemberSearch.aspx" class="readmore">More...</a>
                        </div>
                        <!-- Our Clients Sec -->
                    </div>
                    <!-- Total Sales Made -->
                </div>
                <div class="col-md-6">
                    <div class="widget">
                        <div class="widget-controls"><span class="close-content"><i class="fa fa-trash-o"></i></span><span class="refresh-content"><i class="fa fa-refresh"></i></span></div>
                        <!-- Widget Controls -->
                        <div class="activity-sec">
                            <div class="widget-title">
                                <h3>Business Analysis</h3>
                                <span>Business and Bonus distribution analysis last 10 days</span>
                            </div>
                            <div id="graph-wrapper">
                                <div class="graph-info">
                                    <a href="" class="visitors"><span class="red-skin"></span>Bonus Distibuted</a> 
                                    <a href="" class="returning"><span class="purple-skin"></span>Business</a> </div>
                                <div class="graph-container">
                                    <canvas id="chart"></canvas>
                                </div>
                                <div class="graph-details">
                                   <%-- <ul>
                                        <li><strong>450</strong>
                                            <p>Join Member</p>
                                        </li>
                                        <li><strong>20</strong>
                                            <p>Remove Member</p>
                                        </li>
                                    </ul>--%>
                                </div>
                            </div>
                        </div>
                        <!-- Activity Sec -->
                    </div>
                    <!-- Widget -->
                </div>
            </div>
            <div class="row hidden">
                <div class="col-sm-6">
                  
                    <!-- Widget -->
                </div>
                <div class="col-sm-6">
                    <div class="widget">
                        <div class="widget-controls"><span class="close-content"><i class="fa fa-trash-o"></i></span><span class="refresh-content"><i class="fa fa-refresh"></i></span></div>
                        <!-- Widget Controls -->
                        <div class="our-clients-sec">
                            <div class="widget-title">
                                <h3>Statistics: Today's Joining</h3>
                            </div>
                            <div id="people-list" class="client-list clientlist-list">
                                <div class="row">
                                    <div class="col-sm-12">
                                        <table class="table table-striped table-bordered table-advance table-hover">
                                        <tr>
                                            <th>
                                                Total Registration</th>
                                            <td>
                                                <a href="javascript:;" style="color: blue; font-size: 12px;">
                                                    <asp:Label ID="lblTodayOrderR" runat="server">0</asp:Label></a>
                                            </td>
                                        </tr>
                                        <tr>
                                            <th>
                                                Pending Registration
                                            </th>
                                            <td>
                                                <a href="javascript:;" style="color: blue; font-size: 12px;">
                                                    <asp:Label ID="lblTodaypendingOrderR" runat="server">0</asp:Label></a>
                                            </td>
                                        </tr>
                                        <tr>
                                            <th>
                                                Active Registration</th>
                                            <td>
                                                <a href="javascript:;" style="color: blue; font-size: 12px;">
                                                    <asp:Label ID="lblTodayPurchaseR" runat="server">0</asp:Label></a>
                                            </td>
                                        </tr>
                                            </table>
                                    </div>

                                </div>
                            </div>
                        </div>
                        <!-- Our Clients Sec -->
                    </div>

                    <div class="widget">
                        <div class="widget-controls"><span class="close-content"><i class="fa fa-trash-o"></i></span><span class="refresh-content"><i class="fa fa-refresh"></i></span></div>
                        <!-- Widget Controls -->
                        <div class="our-clients-sec">
                            <div class="widget-title">
                                <h3>Statistics: Withdraw request</h3>
                            </div>
                            <div id="people-list" class="client-list clientlist-list">
                                <div class="row">
                                    <div class="col-sm-12">
                                        <table class="table table-striped table-bordered table-advance table-hover">
                                        <tr>
                                            <th>
                                                Commission Wallet</th>
                                            <td>
                                                <a href="Requestedpayout.aspx" style="color: blue; font-size: 12px;">
                                                    <asp:Label ID="lbltodayOrderA" runat="server">0</asp:Label></a>
                                            </td>
                                        </tr>
                                        <tr>
                                            <th>
                                                Token Wallet
                                            </th>
                                            <td>
                                                <a href="Requestedpayout.aspx" style="color: blue; font-size: 12px;">
                                                    <asp:Label ID="lbltodaysPendingOrderA" runat="server">0</asp:Label></a>
                                            </td>
                                        </tr>
                                        <tr>
                                            <th>
                                                Withdraw List</th>
                                            <td>
                                                <a href="completedPayments.aspx" style="color: blue; font-size: 12px;">
                                                    List
                                                    </a>
                                            </td>
                                        </tr>
                                    </table>
                                            </div>
                                </div>
                            </div>
                        </div>
                        <!-- Our Clients Sec -->
                    </div>
                    <!-- Widget -->
                </div>
            </div>
            <div id="Div1" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                aria-labelledby="myModalLabel2" aria-hidden="true" style="display: none;">
                <div class="modal-dialog modal-sm">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                ×</button>
                            <h4 id="H1">Re-send Verification Code</h4>
                        </div>
                        <div class="modal-body">
                            <div class="form-horizontal">
                                <div id="div4" class="control-group">
                                    <!--Border Color-->
                                    <label class="control-label">
                                        Enter Email&nbsp;&nbsp;:</label>
                                    <div class="controls input-icon" style="padding-top: 6px;">
                                        <asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <center>
                                <asp:Button ID="Button1" class="btn btn-success" runat="server" Text="Re-Send" OnClientClick="return validate()"
                                    OnClick="btn_click" />
                                <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                    id="Button2">
                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                            </center>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row" style="display:none;">
                <div class="col-sm-12">
                    <div class="widget">
                        <div class="widget-controls"><span class="close-content"><i class="fa fa-trash-o"></i></span><span class="refresh-content"><i class="fa fa-refresh"></i></span></div>
                        <!-- Widget Controls -->
                        <div class="our-clients-sec">
                            <div class="widget-title">
                                <h3>News & Events</h3>
                            </div>
                            <div class="widget-body" id="repMsg">
                            </div>
                        </div>
                        <!-- Our Clients Sec -->
                    </div>
                    <!-- Widget -->
                </div>

            </div>
        </div>
        <!-- Panel Content -->
        

        <div class="panel-content">
        </div>
        <script src="../Controler%20JS/SearchJScript.js"></script>
        <script src="../assets/Graph/highchart/highcharts.js" type="text/javascript"></script>
        <script src="../assets/Graph/highchart/exporting.js" type="text/javascript"></script>
        <script type="text/javascript">
            $(document).ready(function () {
                view('');
            });
            var data =
                        {
                            labels: [<%=bindgraphdate("Mayank")%>],
                            datasets: [
                                {
                                    label: "My First dataset",
                                    fillColor: "rgba(255,162,162,0.2)",
                                    strokeColor: "rgba(255,162,162,1)",
                                    pointColor: "rgba(255,162,162,1)",
                                    pointStrokeColor: "#fff",
                                    pointHighlightFill: "#fff",
                                    pointHighlightStroke: "rgba(220,220,220,1)",
                                    data: [<%=bindgraphdate("Value1")%>]
                                },
                                {
                                    label: "My Second dataset",
                                    fillColor: "rgba(173,173,253,0.2)",
                                    strokeColor: "rgba(173,173,253,1)",
                                    pointColor: "rgba(173,173,253,1)",
                                    pointStrokeColor: "#fff",
                                    pointHighlightFill: "#fff",
                                    pointHighlightStroke: "rgba(173,173,253,1)",
                                    data: [<%=bindgraphdate("Value2")%>]
                                }
                            ]
                        };

        </script>
     
        
    </div>
</asp:Content>

