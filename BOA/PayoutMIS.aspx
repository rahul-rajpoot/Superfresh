<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="PayoutMis.aspx.cs" Inherits="BOA_PaysoutMis" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script language="javascript" type="text/javascript">
        //_____________________________________Print__________________

        function PrintPanel() {
            var panel = document.getElementById("<%=pnlContents.ClientID %>");
            var printWindow = window.open('', '', 'height=400,width=800');
            printWindow.document.write('<html><head><title>MIS Summary</title>');
            printWindow.document.write('</head><body >');
            printWindow.document.write(panel.innerHTML);
            printWindow.document.write('</body></html>');
            printWindow.document.close();
            setTimeout(function () {
                printWindow.print();
            }, 500);
            return false;
        }
    </script>

    <script type="text/javascript">

        jQuery(document).ready(function () {
            GetPayout();
            var id = $("#<%=ddlpayout.ClientID%>").val();
            $('#txtgrid').hide();
            // showDate();

        });
        var payoutno = '0';
        function showDate() {

            var dt = new Date();
            var dd = dt.getDate();
            var mm = dt.getMonth() + 1;
            var yyyy = dt.getFullYear();
            var dated = dd + "/" + mm + "/" + yyyy
            document.getElementById("lbldate").innerHTML = dated;

        }
        //_______________________Bind Payout Dropdown____________________
        function GetPayout() {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetPayout",
                data: "",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">-- Select Payout ---</option>';
            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=ddlpayout.ClientID%>").html(table);

        }
        // apply filter
        function FilterListEvoucher() {
            payoutno = $("#<%=ddlpayout.ClientID%>").val();
            if (payoutno == "0") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#Div1').html("Please select Payout No.!!");
                $('#Div1').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                $('#Div1').show();
                $('#txtgrid').hide();
                return false;

            }
            else {
                $('#Div1').hide();
                //  $('#filter').hide();
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
                setTimeout(function FilterListEvoucher() { getPayoutSummaryMIS($("#<%=ddlpayout.ClientID%>").val()) }, 100);
                $('#txtgrid').show();
                document.getElementById("lblpayno").innerHTML = $("#<%=ddlpayout.ClientID%>").val();
                document.getElementById("lblpayoutno").innerHTML = $("#<%=ddlpayout.ClientID%>").val();
                document.getElementById("lblpay").innerHTML = $("#<%=ddlpayout.ClientID%>").val();
                document.getElementById("lblbuspay").innerHTML = $("#<%=ddlpayout.ClientID%>").val();
                document.getElementById("lblpaytotal").innerHTML = $("#<%=ddlpayout.ClientID%>").val();
                document.getElementById("lbltransactionpay").innerHTML = $("#<%=ddlpayout.ClientID%>").val();
                document.getElementById("lbltotalpayoutno.").innerHTML = $("#<%=ddlpayout.ClientID%>").val();
                document.getElementById("lbltranspayout").innerHTML = $("#<%=ddlpayout.ClientID%>").val() - 1;
                document.getElementById("lbllastpayout").innerHTML = parseInt($("#<%=ddlpayout.ClientID%>").val()) - 1;
                document.getElementById("lblPayoutdate").innerHTML = $("#<%=ddlpayout.ClientID%> :selected").text();
                showDate();
            }
        }

        //_________________________Bind Grid_________________________
        function getPayoutSummaryMIS(payoutno) {

            $.ajax({
                type: "POST",
                url: "../BOA/Payoutreport.asmx/getPayoutSummaryMIS12",
                data: "{payoutno:'" + payoutno + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListPayoutSummaryMIS,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindListPayoutSummaryMIS(msg) {
            var table = '';
            var jsonData = msg.d;
            if (jsonData.length > 0) {
                var a = jsonData[0].PayoutNo;
                //-- kyc member

                document.getElementById("lblbeforkyc").innerHTML = parseInt(jsonData[0].activecf);
                document.getElementById("lblpayoutkyc").innerHTML = parseInt(jsonData[0].blockcf);
                document.getElementById("lbltotalkyc").innerHTML = parseInt(jsonData[0].unverifiedcf);

                document.getElementById("lblbefordist").innerHTML = parseInt(jsonData[0].VirtualLinkedcf);
                document.getElementById("lblpayoutdist").innerHTML = parseInt(jsonData[0].Totalcf);
                //document.getElementById("lbltoaldist").innerHTML = parseInt(jsonData[0].activenew);
                document.getElementById("lbltoaldist").innerHTML = parseInt(jsonData[0].VirtualLinkedcf) + parseInt(jsonData[0].Totalcf);

                document.getElementById("lblbeforblock").innerHTML = parseInt(jsonData[0].blocknew);
                document.getElementById("lblpayoutblock").innerHTML = parseInt(jsonData[0].unverifiednew);
                document.getElementById("lbltatalblock").innerHTML = parseInt(jsonData[0].VirtualLinkednew);
                //Total
                document.getElementById("lblbefortotal").innerHTML = parseInt(jsonData[0].activecf) + parseInt(jsonData[0].VirtualLinkedcf) + parseInt(jsonData[0].blocknew);
                document.getElementById("lblpayourtotal").innerHTML = parseInt(jsonData[0].blockcf) + parseInt(jsonData[0].Totalcf) + parseInt(jsonData[0].unverifiednew);
                //document.getElementById("lblalltotal").innerHTML = parseInt(jsonData[0].unverifiedcf) + parseInt(jsonData[0].activenew) + parseInt(jsonData[0].VirtualLinkednew);
                //Business
                document.getElementById("lbllastpayamount").innerHTML = jsonData[0].Totalnew;
                document.getElementById("lblpayoutnoamount").innerHTML = jsonData[0].activet;
                document.getElementById("lbltatalamount").innerHTML = jsonData[0].blockT;

                document.getElementById("lbllastpayBV").innerHTML = jsonData[0].unverifiedT;
                document.getElementById("lblpayoutnoBV").innerHTML = jsonData[0].VirtualLinkedT;
                document.getElementById("lbltatalBV").innerHTML = jsonData[0].TotalT;

                document.getElementById("lblDistributionlastpayout").innerHTML = jsonData[0].withstarCf;
                document.getElementById("lblDistributionpayoutno").innerHTML = jsonData[0].withOUTstarCf;
                document.getElementById("lblDistributiontotal").innerHTML = jsonData[0].Totalpromotercf;

                document.getElementById("lblDistributedlastpayout").innerHTML = jsonData[0].withstarNew;
                document.getElementById("lblDistributedpayoutno").innerHTML = jsonData[0].withOUTstarNew;
                document.getElementById("lblDistributedtotal").innerHTML = jsonData[0].TotalpromoterNew;

                document.getElementById("lblSavedlastpayout").innerHTML = jsonData[0].withstarT;
                document.getElementById("lblSavedpayoutno").innerHTML = jsonData[0].withOUTstarT;
                document.getElementById("lblSavedtotal").innerHTML = jsonData[0].TotalpromoterT;
                // income club
                document.getElementById("lblFOBfund").innerHTML = jsonData[0].starbywishcf;
                //document.getElementById("lblFOBpoint").innerHTML = jsonData[0].staroncreditcf;
                document.getElementById("lblFOBachiver").innerHTML = parseInt(jsonData[0].starautocf);
                document.getElementById("lblFOBrate").innerHTML = jsonData[0].Maturestarcf;
                document.getElementById("lblFOBamount").innerHTML = jsonData[0].starbywishnew;
                document.getElementById("lblFOBsaved").innerHTML = parseFloat(jsonData[0].staroncreditnew).toFixed(2);
                //document.getElementById("lblFOBstatus").innerHTML = jsonData[0].starautonew;
                document.getElementById("lblFOBstatus").innerHTML = 'Unlock';

                document.getElementById("lblAPBfund").innerHTML = jsonData[0].maturedstarnew;
                document.getElementById("lbl_qualifiedbv").innerHTML = parseInt(jsonData[0].staroncreditT);
                document.getElementById("lblAPBachiever").innerHTML = parseInt(jsonData[0].staroncreditT);

                document.getElementById("lblAPBrate").innerHTML = jsonData[0].starautoT;
                document.getElementById("lblAPBamount").innerHTML = jsonData[0].binaryIncome;
                document.getElementById("lblAPBsaved").innerHTML = jsonData[0].Activemerchantcf;
                //document.getElementById("lblAPBstatus").innerHTML = jsonData[0].UConfirmCF;
                document.getElementById("lblAPBstatus").innerHTML = 'Unlock';

                document.getElementById("lblDABfund").innerHTML = jsonData[0].blockmercahntcf;
                // document.getElementById("lblDABpoint").innerHTML = jsonData[0].totalmerchantcf;
                document.getElementById("lblDABachiever").innerHTML = parseInt(jsonData[0].Activemerchantnew);
                document.getElementById("lblDABrate").innerHTML = jsonData[0].UConfirmew;
                document.getElementById("lblDABamount").innerHTML = jsonData[0].blockmercahntnew;
                document.getElementById("lblDABsaved").innerHTML = jsonData[0].totalmerchantnew;
                //document.getElementById("lblDABstatus").innerHTML = jsonData[0].ActivemerchantT;
                document.getElementById("lblDABstatus").innerHTML = 'Unlock';

                document.getElementById("lblDBfund").innerHTML = jsonData[0].UConfirT;
                //document.getElementById("lblDBpoint").innerHTML = jsonData[0].blockmercahntT;
                document.getElementById("lblDBachiever").innerHTML = parseInt(jsonData[0].totalmerchantT);
                document.getElementById("lblDBrate").innerHTML = jsonData[0].reactivecf;
                document.getElementById("lblDBamount").innerHTML = jsonData[0].reactivenew;
                document.getElementById("lblDBsaved").innerHTML = jsonData[0].reactivet;
                //document.getElementById("lblDBstatus").innerHTML = jsonData[0].Ideacf;
                document.getElementById("lblDBstatus").innerHTML = 'Unlock';
                //-Transaction Details.
                document.getElementById("lblTDSlastpayout").innerHTML = jsonData[0].Loyaltycf;
                document.getElementById("lblTDSpayoutno").innerHTML = jsonData[0].Totalbuscf;
                document.getElementById("lblTDStotal").innerHTML = jsonData[0].Cashcf;

                document.getElementById("lblTDS20lastpayout").innerHTML = jsonData[0].LRPcf;
                document.getElementById("lblTDS20payoutno").innerHTML = jsonData[0].Monthlycf;
                document.getElementById("lblTDS20total").innerHTML = jsonData[0].Margincf;

                document.getElementById("lblHandlinglastpayout").innerHTML = jsonData[0].Companycf;
                document.getElementById("lblHandlingpayoutno").innerHTML = jsonData[0].Ideanew;
                document.getElementById("lblHandlingtotal").innerHTML = jsonData[0].Loyaltynew;

                document.getElementById("lblHandling100lastpayout").innerHTML = jsonData[0].Totalbusnew;
                document.getElementById("lblHandling100payoutno").innerHTML = jsonData[0].Cashnew;
                document.getElementById("lblHandling100total").innerHTML = jsonData[0].LRPnew;

                document.getElementById("lblALAlastpayout").innerHTML = jsonData[0].Monthlynew;
                document.getElementById("lblALApayoutno").innerHTML = jsonData[0].Marginnew;
                document.getElementById("lblALAtotal").innerHTML = jsonData[0].Companynew;

                document.getElementById("lblLockedlastpayout").innerHTML = jsonData[0].Ideat;
                document.getElementById("lblLockedpayoutno").innerHTML = jsonData[0].Loyaltyt;
                document.getElementById("lblLockedtotal").innerHTML = jsonData[0].Totalt;

                document.getElementById("lblUnLockedlastpayout").innerHTML = jsonData[0].Casht;
                document.getElementById("lblUnLockedpayoutno").innerHTML = jsonData[0].LRPt;
                document.getElementById("lblUnLockedtotal").innerHTML = jsonData[0].Monthlyt;
                // leaader ship

                document.getElementById("Label1").innerHTML = jsonData[0].fundship;
                document.getElementById("Label3").innerHTML = parseInt(jsonData[0].Achievership);
                document.getElementById("Label4").innerHTML = jsonData[0].Rateship;
                document.getElementById("Label5").innerHTML = jsonData[0].Amountship;
                document.getElementById("Label6").innerHTML = jsonData[0].Savedship;
                document.getElementById("Label7").innerHTML = 'Unlock';

                document.getElementById("Label1rew").innerHTML = jsonData[0].fundTravel;
                document.getElementById("Label3rew").innerHTML = parseInt(jsonData[0].AchieverTravel);
                document.getElementById("Label4rew").innerHTML = jsonData[0].RateTravel;
                document.getElementById("Label5rew").innerHTML = jsonData[0].AmountTravel;
                document.getElementById("Label6rew").innerHTML = jsonData[0].SavedTravel;
                document.getElementById("Label7rew").innerHTML = 'Unlock';
                //travel fund
                document.getElementById("Label8").innerHTML = jsonData[0].fundTravel;
                document.getElementById("Label10").innerHTML = parseInt(jsonData[0].AchieverTravel);
                document.getElementById("Label11").innerHTML = jsonData[0].RateTravel;
                document.getElementById("Label12").innerHTML = jsonData[0].AmountTravel;
                document.getElementById("Label13").innerHTML = jsonData[0].SavedTravel;
                document.getElementById("Label14").innerHTML = 'Unlock';
                // yep
                document.getElementById("Label15").innerHTML = jsonData[0].fundYEP;
                // document.getElementById("Label16").innerHTML = jsonData[0].pointYEP;
                document.getElementById("Label17").innerHTML = parseInt(jsonData[0].AchieverYEP);
                document.getElementById("Label18").innerHTML = jsonData[0].RateYEP;
                document.getElementById("Label19").innerHTML = jsonData[0].AmountYEP;
                document.getElementById("Label20").innerHTML = jsonData[0].SavedYEP;
                //document.getElementById("Label21").innerHTML = jsonData[0].statusYEP;
                document.getElementById("Label21").innerHTML = 'Unlock';
                // car fund
                document.getElementById("Label22").innerHTML = jsonData[0].fundCar;
                //  document.getElementById("Label23").innerHTML = jsonData[0].pointCar;
                document.getElementById("Label24").innerHTML = parseInt(jsonData[0].AchieverCar);
                document.getElementById("Label25").innerHTML = jsonData[0].RateCar;
                document.getElementById("Label26").innerHTML = jsonData[0].AmountCar;
                document.getElementById("Label27").innerHTML = jsonData[0].SavedCar;
                //document.getElementById("Label28").innerHTML = jsonData[0].statusCar;
                document.getElementById("Label28").innerHTML = 'Unlock';
                // House fund
                document.getElementById("Label29").innerHTML = jsonData[0].fundHouse;
                // document.getElementById("Label30").innerHTML = jsonData[0].pointHouse;
                document.getElementById("Label31").innerHTML = parseInt(jsonData[0].AchieverHouse);
                document.getElementById("Label32").innerHTML = jsonData[0].RateHouse;
                document.getElementById("Label33").innerHTML = jsonData[0].AmountHouse;
                document.getElementById("Label34").innerHTML = jsonData[0].SavedHouse;
                //document.getElementById("Label35").innerHTML = jsonData[0].statusHouse;
                document.getElementById("Label35").innerHTML = 'Unlock';
                // CGRC fund
                document.getElementById("Label36").innerHTML = jsonData[0].fundCGRC;
                // document.getElementById("Label37").innerHTML = jsonData[0].pointCGRC;
                document.getElementById("Label38").innerHTML = parseInt(jsonData[0].AchieverCGRC);
                document.getElementById("Label39").innerHTML = jsonData[0].RateCGRC;
                document.getElementById("Label40").innerHTML = jsonData[0].AmountCGRC;

                document.getElementById("Label36h").innerHTML = jsonData[0].h_fund;
                // document.getElementById("Label37").innerHTML = jsonData[0].pointCGRC;
                document.getElementById("Label38h").innerHTML = parseInt(jsonData[0].h_funda);
                document.getElementById("Label39h").innerHTML = "0.00";
                document.getElementById("Label40h").innerHTML = jsonData[0].h_fundamount;
                document.getElementById("Label41h").innerHTML = jsonData[0].h_fundsaved;
                document.getElementById("Label42h").innerHTML = 'Unlock';

                document.getElementById("Label36c").innerHTML = jsonData[0].c_fund;
                // document.getElementById("Label37").innerHTML = jsonData[0].pointCGRC;
                document.getElementById("Label38c").innerHTML = parseInt(jsonData[0].c_funda);
                document.getElementById("Label39c").innerHTML = "0.00";
                document.getElementById("Label40c").innerHTML = jsonData[0].c_fundamount;
                document.getElementById("Label41c").innerHTML = jsonData[0].c_fundsaved;
                document.getElementById("Label42c").innerHTML = 'Unlock';

                document.getElementById("Label36t").innerHTML = jsonData[0].t_fund;
                // document.getElementById("Label37").innerHTML = jsonData[0].pointCGRC;
                document.getElementById("Label38t").innerHTML = parseInt(jsonData[0].t_funda);
                document.getElementById("Label39t").innerHTML = "0.00";
                document.getElementById("Label40t").innerHTML = jsonData[0].t_fundamount;
                document.getElementById("Label41t").innerHTML = jsonData[0].t_fundsaved;
                document.getElementById("Label42t").innerHTML = 'Unlock';
                document.getElementById("Label36r").innerHTML = jsonData[0].r_fund;
                // document.getElementById("Label37").innerHTML = jsonData[0].pointCGRC;
                document.getElementById("Label38r").innerHTML = parseInt(jsonData[0].r_funda);
                document.getElementById("Label39r").innerHTML = "0.00";
                document.getElementById("Label40r").innerHTML = jsonData[0].r_fundamount;
                document.getElementById("Label41r").innerHTML = jsonData[0].r_fundsaved;
                document.getElementById("Label42r").innerHTML = 'Unlock';

                document.getElementById("Label41").innerHTML = jsonData[0].SavedCGRC;
                //document.getElementById("Label42").innerHTML = jsonData[0].statusCGRC;
                document.getElementById("Label42").innerHTML = 'Unlock';
                //ABV/RBV
                document.getElementById("lblabv").innerHTML = jsonData[0].ABV_P + ' / ' + jsonData[0].RBV_P;
                document.getElementById("lblrbv").innerHTML = jsonData[0].ABV_C + ' / ' + jsonData[0].RBV_C;
                document.getElementById("lblabv_total").innerHTML = jsonData[0].activationtotal + '/' + jsonData[0].repurchasetotal;
                // Designation count
                //
                document.getElementById("slblwap").innerHTML = jsonData[0].savedactiavtionbuffer_p;
                document.getElementById("slblwac").innerHTML = jsonData[0].savedactiavtionbuffer_C;
                //lblsab_total
                document.getElementById("lblsab_total").innerHTML = jsonData[0].Savedactivationbuffertotal;
                //--------------mrbp
                document.getElementById("mrbp").innerHTML = jsonData[0].MonthlyRep_P;
                document.getElementById("mrbc").innerHTML = jsonData[0].Monthlyrep_c;
                //
                document.getElementById("lblwap").innerHTML = jsonData[0].WAB_P;
                document.getElementById("lblwac").innerHTML = jsonData[0].WAB_C;
                document.getElementById("lblwat").innerHTML = jsonData[0].WAB_T;
                //lblwap
                document.getElementById("mrbp_total").innerHTML = jsonData[0].Monthlyrep_total;
                document.getElementById("accmember").href = "ranklist.aspx?id=1&payid=" + parseInt(payoutno) + "";
                document.getElementById("lblmember").innerHTML = jsonData[0].Member;
                document.getElementById("ancconsultant").href = "ranklist.aspx?id=2&payid=" + parseInt(payoutno) + "";
                document.getElementById("lblConsultant").innerHTML = jsonData[0].Consultant;
                document.getElementById("alblExecutive").href = "ranklist.aspx?id=3&payid=" + parseInt(payoutno) + "";
                document.getElementById("lblExecutive").innerHTML = jsonData[0].Executive;
                document.getElementById("ancAsstDirector").href = "ranklist.aspx?id=6&payid=" + parseInt(payoutno) + "";
                document.getElementById("lblAsstDirector").innerHTML = jsonData[0].AsstDirector;
                document.getElementById("aDirector").href = "ranklist.aspx?id=7&payid=" + parseInt(payoutno) + "";
                document.getElementById("lblDirector").innerHTML = jsonData[0].Director;
                document.getElementById("aSaphireDirector").href = "ranklist.aspx?id=8&payid=" + parseInt(payoutno) + "";
                document.getElementById("lblSaphireDirector").innerHTML = jsonData[0].SaphireDirector;
                document.getElementById("ancDiamondDirector").href = "ranklist.aspx?id=11&payid=" + parseInt(payoutno) + "";
                document.getElementById("lblDiamondDirector").innerHTML = jsonData[0].DiamondDirector;
                document.getElementById("aCrownDirector").href = "ranklist.aspx?id=12&payid=" + parseInt(payoutno) + "";
                document.getElementById("lblCrownDirector").innerHTML = jsonData[0].CrownDirector;
                document.getElementById("aSrCrown").href = "ranklist.aspx?id=13&payid=" + parseInt(payoutno) + "";
                document.getElementById("lblSrCrown").innerHTML = jsonData[0].SrCrown;
                //  document.getElementById("aPresidentialCrown").href = "ranklist.aspx?id=14&payid=" + parseInt(payoutno) + "";
                // document.getElementById("lblPresidentialCrown").innerHTML = jsonData[0].PresidentialCrown;

                document.getElementById("b_abv").innerHTML = parseFloat(jsonData[0].Totalnew).toFixed(2);
                document.getElementById("b_rbv").innerHTML = parseFloat(jsonData[0].unverifiedT).toFixed(2);
                document.getElementById("b_apv").innerHTML = parseFloat(jsonData[0].ABV_binary).toFixed(2);
                document.getElementById("b_rpv").innerHTML = jsonData[0].withOUTstarT;
                document.getElementById("b_rpv1").innerHTML = jsonData[0].maturedstarT;
                document.getElementById("lbl_totalpv").innerHTML = parseFloat(jsonData[0].binaryIncome).toFixed(2);
                //
                document.getElementById("bf_buffer").innerHTML = parseFloat(jsonData[0].maturedstarnew).toFixed(2);
                document.getElementById("lbl_savedbv").innerHTML = parseFloat(jsonData[0].Activemerchantcf).toFixed(2);
                //starbywishnew
            }
            $('#progressdiv').html('');
            $('#txtgrid').show();
            $('#Div1').hide();

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- Top Bar -->


    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>MIS Report</h2>
                        <span>Payout MIS</span>
                    </div>
                </div>
                <div class="col-md-8 column" style="display:none;">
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
            <div id="main-content">
                <div class="rowa">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div id="filter" class="row">
                                            <div class="inbox-action mainheading">
                                                <h4>
                                                    <i class="fa fa-edit"></i>Payout MIS REPORT</h4>
                                            </div>
                                            <div id="forge-errorDiv">
                                            </div>
                                            <div id="Div1" style="display: none" class="alert alert-error">
                                                <button data-dismiss="alert" class="close">
                                                    ×</button>
                                                <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
                                            </div>

                                            <div class="mesages-lists">
                                                <div id="searchDir" class="stepsForm sf-theme-red">
                                                    <div class=" ng-pristine ng-valid">


                                                        <div class="row" id="ManageProductBox">
                                                            <div class="col-sm-2">
                                                                <label class="control-label">
                                                                    Payout No.</label>
                                                            </div>
                                                            <div class="col-sm-4">
                                                                <div class="sf_columns">
                                                                    <select data-placeholder="-- Select Company --" class="" runat="server" id="ddlpayout"
                                                                        tabindex="1">
                                                                    </select>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-2">
                                                                <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                                    class="btn btn-9  sky-skin  sml-btn ">
                                                                    Apply Filter</button>
                                                            </div>
                                                        </div>



                                                    </div>
                                                </div>
                                            </div>

                                        </div>
                                        <!-- END Enter Evoucher -->
                                        <br clear="all">
                                        <div id="error_Div2" runat="server">
                                        </div>
                                        <div id="error_bal">
                                        </div>
                                        <div id="progressdiv" align="center">
                                        </div>
                                    </div>
                                </div>
                            </div>

                        </div>














                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <!-- END PAGE HEADER-->
                                    <!--Enter Evoucher -->
                                    <div class="inbox-lists" id="txtgrid">

                                        <div class="inbox-action mainheading">
                                            <h4><i class="fa fa-book"></i> MIS REPORT</h4>
                                        </div>
                                        <div id="errorDiv">
                                        </div>
                                        <div id="errorT" runat="server">
                                        </div>

                                        <div class="mesages-lists">

                                            <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                                <div class="rowa">
                                                    <div class="col-sm-12">
                                                        <div class="table-d">
                                                            <%--<div id="Div2" class="form-horizontal">--%>
                                                            <div id="printT" class="form-horizontal">
                                                                <asp:Panel ID="pnlContents" runat="server">
                                                                    <div class="control-group">
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="">
                                                                            <tr>
                                                                                <td width="34%">
                                                                                    <b><strong>Payout No: &nbsp;<label id="lblpayno" style="display: inline; font-weight: bold;">
                                                                                    </label>
                                                                                    </strong></b>
                                                                                </td>
                                                                                <td width="33%" align="Center" style="padding-right: 15px;">
                                                                                    <b><strong>Payout Date:&nbsp;<label id="lblPayoutdate" style="display: inline; font-weight: bold;">
                                                                                    </label>
                                                                                    </strong></b>
                                                                                </td>

                                                                                <td width="33%" align="right" height="33px" style="font-weight: bold; padding-right: 6px;">
                                                                                    <b>Dated:&nbsp;<label id="lbldate" style="display: inline; font-weight: bold;">
                                                                                    </label>
                                                                                    </b>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </div>
                                                                    <div class="control-group">
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="background-color: #F8F6F6; font-weight: bold; border: 1px solid #D9D8D8;">
                                                                            <tr>
                                                                                <td align="center" width="25%" style="padding-left: 10px;">Member
                                                                                </td>
                                                                                <td width="25%" align="center" style="border-left: 1px solid #D9D8D8;">Before
                                                                                </td>
                                                                                <td width="25%" align="center" style="border-left: 1px solid #D9D8D8;">Payout No. (<label id="lblpay"></label>)
                                                                                </td>
                                                                                <td width="25%" align="center" style="border-left: 1px solid #D9D8D8;">Total (1-<label id="lblpaytotal"></label>)
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="border-bottom: 1px solid #D9D8D8; border-left: 1px solid #D9D8D8; border-right: 1px solid #D9D8D8;">
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">KYC Free
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="lblbeforkyc">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblpayoutkyc">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lbltotalkyc">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Distributor
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="lblbefordist">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblpayoutdist">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lbltoaldist">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Block
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="lblbeforblock">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblpayoutblock">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lbltatalblock">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Total
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; font-weight: bold; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="lblbefortotal" style="font-weight: bold;">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; font-weight: bold; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblpayourtotal" style="font-weight: bold;">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; font-weight: bold; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblalltotal" style="font-weight: bold;">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </div>
                                                                    <%--<div class="control-group">
                                        <table width="100%" cellpadding="0" cellspacing="0">
                                            <tr>
                                                <td colspan="2" align="center" height="35px" style="font-weight: bold;">
                                                    Business&nbsp; Details
                                                </td>
                                            </tr>
                                        </table>
                                    </div>--%>
                                                                    <div class="control-group">
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="background-color: #F8F6F6; font-weight: bold; border: 1px solid #D9D8D8;">
                                                                            <tr>
                                                                                <td align="center" width="25%" style="padding-left: 10px;">Business
                                                                                </td>
                                                                                <td width="25%" align="center" style="border-left: 1px solid #D9D8D8;">Last Payout (<label id="lbllastpayout"></label>)
                                                                                </td>
                                                                                <td width="25%" align="center" style="border-left: 1px solid #D9D8D8;">Payout No. (<label id="lblpayoutno"></label>)
                                                                                </td>
                                                                                <td width="25%" align="center" style="border-left: 1px solid #D9D8D8;">Total (1-<label id="lblbuspay"></label>)
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="border-bottom: 1px solid #D9D8D8; border-left: 1px solid #D9D8D8; border-right: 1px solid #D9D8D8;">
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Activation Sales (On MRP) Rs.
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lbllastpayamount">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblpayoutnoamount">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lbltatalamount">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Repurchase Sale (On DP) Rs.
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lbllastpayBV">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblpayoutnoBV">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lbltatalBV">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">ABV / RBV
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblabv">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblrbv">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblabv_total">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Distribution Buffer
                                                    (100% of ABV) [X]
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblDistributionlastpayout">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDistributionpayoutno">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDistributiontotal">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Distribution Buffer (MRP-DP) [Y]
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblDistributedlastpayout">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDistributedpayoutno">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDistributedtotal">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Repurchase Binary Buffer (30% of RBV)[Z]
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblSavedlastpayout">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblSavedpayoutno">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblSavedtotal">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Weekly Activation Buffer [X+Y+Z]
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblwap">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblwac">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblwat">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Saved Weekly Activation Buffer
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="slblwap">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="slblwac">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblsab_total">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Monthly Repurchase Buffer (100-30=70% of RBV)
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="mrbp">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="mrbc">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="mrbp_total">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </div>

                                                                    <div class="control-group">
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="background-color: #F8F6F6; font-weight: bold; border: 1px solid #D9D8D8;">
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8;">Sr. No.
                                                                                </td>
                                                                                <td align="center" width="10%" style="padding-left: 10px;">B/F Buffer
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">ABV
                                                                                </td>

                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">RBV
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">ABV(60%)
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">RBV(30%)
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">Total buffer (TB)
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">Matched BV
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">PV Rate
                                                                                </td>

                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">Saved
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">Qualifier
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="border-bottom: 1px solid #D9D8D8; border-left: 1px solid #D9D8D8; border-right: 1px solid #D9D8D8;">

                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">1.
                                                                                </td>
                                                                                <td width="10%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">
                                                                                    <label id="bf_buffer">0.00</label>
                                                                                </td>
                                                                                <td width="10%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="center">
                                                                                    <label id="b_abv">
                                                                                        0.00
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="b_rbv">
                                                                                        0.00
                                                                                    </label>
                                                                                </td>

                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="b_apv">
                                                                                        0.00
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="b_rpv">
                                                                                        0.00
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="b_rpv1">
                                                                                        0.00
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lbl_totalpv">
                                                                                        0.00
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="b_paidpv">
                                                                                        1.00
                                                                                    </label>
                                                                                </td>

                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lbl_savedbv">
                                                                                        0.00
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lbl_qualifiedbv">
                                                                                        0.00
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </div>
                                                                    <div class="control-group">
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="background-color: #F8F6F6; font-weight: bold; border: 1px solid #D9D8D8;">
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8;">Sr. No.
                                                                                </td>
                                                                                <td align="center" width="20%" style="padding-left: 10px;">Income Club
                                                                                </td>
                                                                                <td width="13%" align="center" style="border-left: 1px solid #D9D8D8;">Fund (F)
                                                                                </td>
                                                                                <%--  <td width="12%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                    Point (P)
                                                </td>--%>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">Achiever
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">Rate (F/P)
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">Amount
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">Saved
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">Status
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="border-bottom: 1px solid #D9D8D8; border-left: 1px solid #D9D8D8; border-right: 1px solid #D9D8D8;">
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">1.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Level Income
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="lblFOBfund">
                                                                                    </label>
                                                                                </td>
                                                                                <%-- <td width="12%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblFOBpoint">
                                                    </label>
                                                </td>--%>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblFOBachiver">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblFOBrate">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblFOBamount">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblFOBsaved">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblFOBstatus">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">2.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">VMI (60% of ABV + 30 % of RBV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="lblAPBfund">
                                                                                    </label>
                                                                                </td>
                                                                                <%-- <td width="12%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblAPBpoint">
                                                    </label>
                                                </td>--%>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblAPBachiever">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblAPBrate">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblAPBamount">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblAPBsaved">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblAPBstatus">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">3.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Achievement Bonus (20 % of ABV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="lblDABfund">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDABachiever">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDABrate">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDABamount">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDABsaved">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDABstatus">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">4.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Upline Income (4% of ABV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="lblDBfund">
                                                                                    </label>
                                                                                </td>

                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDBachiever">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDBrate">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDBamount">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDBsaved">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblDBstatus">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">5.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Direct Sponsoring Income (6% of ABV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label1">
                                                                                    </label>
                                                                                </td>

                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label3">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label4">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label5">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label6">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label7">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">6.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Rewards (10% of ABV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label1rew">
                                                                                    </label>
                                                                                </td>

                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label3rew">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label4rew">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label5rew">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label6rew">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label7rew">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr style="display: none">
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">7.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Retail Profit
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label8">
                                                                                    </label>
                                                                                </td>
                                                                                <%-- <td width="12%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="Label9">
                                                    </label>
                                                </td>--%>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label10">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label11">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label12">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label13">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label14">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">7.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Performance Bonus(35% of RBV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label15">
                                                                                    </label>
                                                                                </td>
                                                                                <%--<td width="12%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="Label16">
                                                    </label>
                                                </td>--%>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label17">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label18">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label19">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label20">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label21">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">8.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Check Match Bonus(5% of RBV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label22">
                                                                                    </label>
                                                                                </td>

                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label24">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label25">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label26">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label27">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label28">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">9.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Leadership Bonus (5% of RBV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label29">
                                                                                    </label>
                                                                                </td>
                                                                                <%-- <td width="12%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="Label30">
                                                    </label>
                                                </td>--%>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label31">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label32">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label33">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label34">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label35">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">10.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">BMO (2% of RBV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label36">
                                                                                    </label>
                                                                                </td>

                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label38">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label39">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label40">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label41">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label42">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">11.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">House Fund (3% of RBV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label36h">
                                                                                    </label>
                                                                                </td>
                                                                                <%-- <td width="12%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="Label37">
                                                    </label>
                                                </td>--%>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label38h">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label39h">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label40h">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label41h">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label42h">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">12.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Car Fund(3% of RBV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label36c">
                                                                                    </label>
                                                                                </td>
                                                                                <%--  <td width="12%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="Label37">
                                                    </label>
                                                </td>--%>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label38c">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label39c">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label40c">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label41c">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label42c">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">13.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Tour & Travel Fund(2% of RBV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label36t">
                                                                                    </label>
                                                                                </td>
                                                                                <%-- <td width="12%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="Label37">
                                                    </label>
                                                </td>--%>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label38t">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label39t">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label40t">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label41t">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label42t">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" width="5%" style="padding-left: 10px; border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">14.
                                                                                </td>
                                                                                <td width="20%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Royalty(3% of RBV)
                                                                                </td>
                                                                                <td width="13%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <label id="Label36r">
                                                                                    </label>
                                                                                </td>
                                                                                <%-- <td width="12%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="Label37">
                                                    </label>
                                                </td>--%>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label38r">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label39r">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label40r">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label41r">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="Label42r">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </div>

                                                                    <div class="control-group">
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="background-color: #F8F6F6; font-weight: bold; border: 1px solid #D9D8D8;">
                                                                            <tr>
                                                                                <td align="center" width="25%" style="padding-left: 10px;">Transaction
                                                                                </td>
                                                                                <td width="25%" align="center" style="border-left: 1px solid #D9D8D8;">Last Payout (<label id="lbltranspayout">
                                                                                </label>
                                                                                    )
                                                                                </td>
                                                                                <td width="25%" align="center" style="border-left: 1px solid #D9D8D8;">Payout No. (<label id="lbltransactionpay">
                                                                                </label>
                                                                                    )
                                                                                </td>
                                                                                <td width="25%" align="center" style="border-left: 1px solid #D9D8D8;">Total (1-<label id="lbltotalpayoutno.">
                                                                                </label>
                                                                                    )
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="border-bottom: 1px solid #D9D8D8; border-left: 1px solid #D9D8D8; border-right: 1px solid #D9D8D8;">
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">TDS @5%
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblTDSlastpayout">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblTDSpayoutno">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblTDStotal">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">TDS @20%
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblTDS20lastpayout">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblTDS20payoutno">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblTDS20total">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Handling Charge @5%.
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblHandlinglastpayout">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblHandlingpayoutno">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblHandlingtotal">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr style="display: none">
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Handling Charge @100 Rs.
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblHandling100lastpayout">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblHandling100payoutno">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblHandling100total">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Adjustable Lock Account
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblALAlastpayout">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblALApayoutno">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblALAtotal">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Locked Amount
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblLockedlastpayout">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblLockedpayoutno">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblLockedtotal">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="25%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Unlocked Amount
                                                                                </td>
                                                                                <td width="25%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 60px;"
                                                                                    align="right">
                                                                                    <label id="lblUnLockedlastpayout">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblUnLockedpayoutno">
                                                                                    </label>
                                                                                </td>
                                                                                <td width="25%" style="padding: 0 60px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <label id="lblUnLockedtotal">
                                                                                    </label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </div>
                                                                    <div class="control-group">
                                                                        <%--<table width="100%" cellpadding="0" cellspacing="0" style="background-color: #F8F6F6;
                                            font-weight: bold;">--%>
                                                                        <table width="100%" cellpadding="0" cellspacing="0" style="border-left: 1px solid #D9D8D8; border-right: 1px solid #D9D8D8;">
                                                                            <tr>
                                                                                <td align="center" width="19%" style="padding-left: 10px; border-bottom: 1px solid #D9D8D8; border-top: 1px solid #D9D8D8; background-color: #F8F6F6; font-weight: bold;">Designation
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; border-top: 1px solid #D9D8D8; background-color: #F8F6F6; font-weight: bold;">Achiever
                                                                                </td>
                                                                                <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">&nbsp
                                                                                </td>
                                                                                <td width="19%" align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; border-top: 1px solid #D9D8D8; background-color: #F8F6F6; font-weight: bold;">Designation
                                                                                </td>
                                                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; border-top: 1px solid #D9D8D8; background-color: #F8F6F6; font-weight: bold;">Achiever
                                                                                </td>
                                                                                <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">&nbsp
                                                                                </td>
                                                                                <td width="19%" align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; border-top: 1px solid #D9D8D8; background-color: #F8F6F6; font-weight: bold;">Designation
                                                                                </td>
                                                                                <td width="11%" align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; border-top: 1px solid #D9D8D8; background-color: #F8F6F6; font-weight: bold;">Achiever
                                                                                </td>
                                                                            </tr>

                                                                            <%-- <table width="100%" cellpadding="0" cellspacing="0" style="border-left: 1px solid #D9D8D8; border-right: 1px solid #D9D8D8;">--%>
                                                                            <tr>
                                                                                <td width="19%" height="10px" style="padding-left: 10px; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Member
                                                            <label id="lblmemberslab">
                                                            </label>
                                                                                </td>
                                                                                <td width="10%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <a id="accmember" target="_blank" style="cursor: pointer;">
                                                                                        <label id="lblmember">
                                                                                        </label>
                                                                                    </a>
                                                                                </td>
                                                                                <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">&nbsp
                                                                                </td>
                                                                                <td width="19%" style="padding-left: 10px; border-left: 1px solid #D9D8D8; font-weight: bold; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="left">Consultant
                                                            <label id="lblAsstDirectorslab">
                                                            </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <a id="ancAsstDirector" target="_blank" style="cursor: pointer;">
                                                                                        <label id="lblAsstDirector">
                                                                                        </label>
                                                                                    </a>
                                                                                </td>
                                                                                <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">&nbsp
                                                                                </td>
                                                                                <td width="19%" height="10px" style="padding-left: 10px; font-weight: bold; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">Sr. Consultant<label id="lblDiamondDirectorslab">
                                                                                </label>
                                                                                </td>
                                                                                <td width="11%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <a id="ancDiamondDirector" target="_blank" style="cursor: pointer;">
                                                                                        <label id="lblDiamondDirector">
                                                                                        </label>
                                                                                    </a>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="19%" style="padding-left: 10px; border-left: 1px solid #D9D8D8; font-weight: bold; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="left">Associate Supervisor
                                                            <label id="lblconsultantslab"></label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <a id="ancconsultant" target="_blank" style="cursor: pointer;">
                                                                                        <label id="lblConsultant">
                                                                                        </label>
                                                                                    </a>
                                                                                </td>
                                                                                <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">&nbsp
                                                                                </td>
                                                                                <td width="19%" height="10px" style="padding-left: 10px; border-left: 1px solid #D9D8D8; font-weight: bold; border-bottom: 1px solid #D9D8D8;">Deputy Supervisor
                                                            <label id="lblDirectorslab">
                                                            </label>
                                                                                </td>
                                                                                <td width="10%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <a id="aDirector" target="_blank" style="cursor: pointer;">
                                                                                        <label id="lblDirector">
                                                                                        </label>
                                                                                    </a>
                                                                                </td>
                                                                                <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">&nbsp
                                                                                </td>
                                                                                <td width="19%" style="padding-left: 10px; border-left: 1px solid #D9D8D8; font-weight: bold; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="left">Supervisor
                                                            <label id="lblCrownDirectorslab">
                                                            </label>
                                                                                </td>
                                                                                <td width="11%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <a id="aCrownDirector" target="_blank" style="cursor: pointer;">
                                                                                        <label id="lblCrownDirector">
                                                                                        </label>
                                                                                    </a>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="19%" height="10px" style="padding-left: 10px; font-weight: bold; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">Director
                                                            <label id="lblExecutiveslab">
                                                            </label>
                                                                                </td>
                                                                                <td width="10%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <a id="alblExecutive" target="_blank" style="cursor: pointer;">
                                                                                        <label id="lblExecutive">
                                                                                        </label>
                                                                                    </a>
                                                                                </td>
                                                                                <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">&nbsp
                                                                                </td>
                                                                                <td width="19%" style="padding-left: 10px; border-left: 1px solid #D9D8D8; font-weight: bold; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="left">Sr. Director
                                                            <label id="lblSaphireDirectorslab">
                                                            </label>
                                                                                </td>
                                                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                                                    align="right">
                                                                                    <a id="aSaphireDirector" target="_blank" style="cursor: pointer;">
                                                                                        <label id="lblSaphireDirector">
                                                                                        </label>
                                                                                    </a>
                                                                                </td>
                                                                                <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">&nbsp
                                                                                </td>
                                                                                <td width="19%" height="10px" style="padding-left: 10px; font-weight: bold; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">BMO<label id="lblSrCrownslab">
                                                                                </label>
                                                                                </td>
                                                                                <td width="11%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8; padding-right: 15px;"
                                                                                    align="right">
                                                                                    <a id="aSrCrown" target="_blank" style="cursor: pointer;">
                                                                                        <label id="lblSrCrown">
                                                                                        </label>
                                                                                    </a>
                                                                                </td>
                                                                            </tr>
                                                                            <%--<tr>
											<td width="19%" style="padding-left: 10px; border-left: 1px solid #D9D8D8;  font-weight:bold; border-bottom: 1px solid #D9D8D8;"
                                                    align="left">
                                                   Sr. Executive <label id="lblSrExecutiveslab">
                                                    </label>
                                                </td>
                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8;border-right: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <a id="aSrExecutive"  target="_blank" style="cursor:pointer;"  > <label id="lblSrExecutive">
                                                    </label></a>
                                                </td>
                                                <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                  &nbsp
                                                </td>
												 <td width="19%" height="10px" style="padding-left: 10px;  font-weight:bold;border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;">
                                                   Ruby Director (RD) <label id="lblRubyDirectorslab">
                                                    </label>
                                                </td>
                                                <td width="10%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding-right: 15px;" align="right">
                                                    <a id="aRubyDirector" target="_blank" style="cursor:pointer;"   ><label id="lblRubyDirector">
                                                    </label></a>
                                                </td>
                                                 <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                  &nbsp
                                                </td>
												<td width="19%" style="padding-left: 10px; border-left: 1px solid #D9D8D8; font-weight:bold; border-bottom: 1px solid #D9D8D8;"
                                                    align="left">
                                                    Presidential Crown Director (PCD) <label id="lblPresidentialCrownslab">
                                                    </label>
                                                </td>
                                                <td width="11%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                 <a id="aPresidentialCrown" target="_blank" style="cursor:pointer;"   >    <label id="lblPresidentialCrown">
                                                    </label></a>
                                                </td>
											</tr>--%>
                                                                            <%--<tr>
											  <td width="19%" height="10px" style="padding-left: 10px;  font-weight:bold; border-bottom: 1px solid #D9D8D8;">
                                                   Manager <label id="lblManagerslab">
                                                    </label>                                              </td>
                                                <td width="10%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding-right: 15px;" align="right">
                                                    <a id="aManager" target="_blank" style="cursor:pointer;" >   <label id="lblManager">
                                                    </label></a>
                                                </td>
                                                <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                  &nbsp
                                                </td>
												<td width="19%" style="padding-left: 10px; border-left: 1px solid #D9D8D8; font-weight:bold; border-bottom: 1px solid #D9D8D8;"
                                                    align="left">
                                                    Emerald Director (ED) <label id="lblEmeraldDirectorslab">
                                                    </label>
                                                </td>
                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                  <a id="aEmeraldDirector"  target="_blank" style="cursor:pointer;" >   <label id="lblEmeraldDirector">
                                                    </label></a>
                                                </td>
                                                 <td width="1%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                  &nbsp
                                                </td>
												 <td width="19%" style="padding-left: 10px; border-left: 1px solid #D9D8D8; font-weight:bold; border-bottom: 1px solid #D9D8D8;"
                                                    align="left">
                                                    <label id="Label43">
                                                    </label>
                                                </td>
                                                <td width="11%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="Label44">
                                                    </label>
                                                </td>
											</tr>--%>
                                                                        </table>
                                                                    </div>
                                                                    <%--extra--%>
                                                                </asp:Panel>
                                                                <div class="control-group">
                                                                    <div class="col-sm-12 text-center textbuttondiv">
                                        <asp:Button ID="btnPrint" runat="server" CssClass="btn btn-warning" Text="Print"
                                            OnClientClick="return PrintPanel();" />
                                        <%-- <input id="p" type="button" class="btn btn-inverse" value="Print" onclick="return callPrint()"  />--%>
                                    </div>
                                                                </div>
                                                                <div class="control-group">
                                                                </div>
                                                            </div>
                                                            <p align="center" id="progressbar">
                                                            </p>
                                                            <p align="center">
                                                            </p>
                                                        </div>

                                                    </div>
                                                    <!-- END Enter Evoucher -->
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
        </div>
    </div>
</asp:Content>
