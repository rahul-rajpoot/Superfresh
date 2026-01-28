<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="BOM_nEWDefault" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" href="css/css.css"/> 
            <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <style>
        .statusprogress {
            color: #fff;
        }

        .hppop_bg {
            position: fixed;
            width: 100%;
            height: 100%;
            top: 0px;
            left: 0px;
            z-index: 9999999999;
            background: #000;
            opacity: 0.5;
        }

        .hppop {
            position: fixed;
            width: 100%;
            height: 100%;
            top: 0px;
            left: 0px;
            z-index: 9999999999;
        }

        .hppop_pic {
            position: absolute;
            top: 90px;
            left: 38%;
            width: 700px;
            height: 496px;
            margin: 0px 0px 0px -225px;
            z-index: 9999999999;
        }

            .hppop_pic img {
                width: 100%;
            }

        .hppop_close {
            position: absolute;
            top: 80px;
            left: 70%;
            z-index: 9999999999;
        }
    </style>
    <style>
        .opacity {
            opacity: 0.3;
            position: absolute;
        }
    </style>
    <style type="text/css">
        .ui-autocomplete {
            z-index: 2000;
        }

        .photos > div {
            background-color: rgba(128, 128, 128, 0.5);
            border: 1px solid #444;
            float: left;
            height: auto;
            margin: 5px;
            overflow: hidden;
            position: relative;
            width: 100px;
            z-index: 1;
            -webkit-transform: scale(1.0);
            -moz-transform: scale(1.0);
            -ms-transform: scale(1.0);
            -o-transform: scale(1.0);
            transform: scale(1.0);
            -webkit-transition-duration: 0.5s;
            -moz-transition-duration: 0.5s;
            -ms-transition-duration: 0.5s;
            -o-transition-duration: 0.5s;
            transition-duration: 0.5s;
        }

            .photos > div img {
                width: 100%;
            }

            .photos > div:hover {
                z-index: 10;
                -webkit-transform: scale(5.0);
                -moz-transform: scale(5.0);
                -ms-transform: scale(5.0);
                -o-transform: scale(5.0);
                transform: scale(5.0);
            }

            .photos > div div {
                background: url(Images_1/hover.gif) repeat scroll 0 0 transparent;
                cursor: pointer;
                height: 100%;
                left: 0;
                opacity: 0.5;
                position: absolute;
                top: 0;
                width: 100%;
                z-index: 15;
                -webkit-transition-duration: 0.5s;
                -moz-transition-duration: 0.5s;
                -ms-transition-duration: 0.5s;
                -o-transition-duration: 0.5s;
                transition-duration: 0.5s;
            }

            .photos > div:nth-child(1):hover div {
                height: 0%;
            }

            .photos > div:nth-child(2):hover div {
                height: 0%;
                margin-top: 100px;
            }

            .photos > div:nth-child(3):hover div {
                width: 0%;
            }

            .photos > div:nth-child(4):hover div {
                margin-left: 300px;
                width: 0%;
            }

            .photos > div:nth-child(5):hover div {
                height: 0%;
                margin-left: 150px;
                margin-top: 50px;
                width: 0%;
            }

            .photos > div:nth-child(6):hover div {
                margin-left: 150px;
                width: 0%;
            }

            .photos > div:nth-child(7):hover div {
                height: 0%;
                margin-left: 150px;
                margin-top: 50px;
                width: 0%;
                -webkit-transform: rotateX(360deg);
                -moz-transform: rotate(360deg);
                -ms-transform: rotate(360deg);
                -o-transform: rotate(-360deg);
                transform: rotate(-360deg);
            }

            .photos > div:nth-child(8):hover div {
                height: 0%;
                margin-left: 150px;
                margin-top: 50px;
                width: 0%;
                -webkit-transform: rotateZ(600deg);
                -moz-transform: rotateZ(600deg);
                -ms-transform: rotateZ(600deg);
                -o-transform: rotateZ(600deg);
                transform: rotateZ(600deg);
            }

            .photos > div.pair div {
                width: 50%;
            }

                .photos > div.pair div:nth-child(odd) {
                    margin-left: 150px;
                }

            .photos > div.pair:hover div {
                width: 0%;
            }

                .photos > div.pair:hover div:nth-child(odd) {
                    margin-left: 300px;
                }

        a[bubbletooltip1]:before {
            /* content: "";
            position: absolute;
            border-top: 12px solid #000000;
            border-left: 12px solid transparent;
            border-right: 12px solid transparent;
            visibility: hidden;
            top: -13px;-ms-filter: "progid:DXImageTransform.Microsoft.Alpha(Opacity=50)";
            filter: alpha(opacity=70);
            -moz-opacity: 0.7;
            -khtml-opacity: 0.7; 
            opacity: 0.7;*/ /*left: -12px;*/
        }

        a[bubbletooltip1]:after {
            position: absolute;
            content: attr(bubbletooltip1);
            color: #FFF;
            text-align: left; /*top: -35px;
             
            left: -26px;*/
            white-space: pre;
            background: #202020;
            padding: 5px 10px;
            -moz-border-radius: 6px;
            -webkit-border-radius: 6px;
            -khtml-border-radius: 6px;
            border-radius: 6px;
            visibility: hidden;
            max-width: 500px; /* -ms-filter: "progid:DXImageTransform.Microsoft.Alpha(Opacity=50)";  IE 8
            filter: alpha(opacity=70); 
            -moz-opacity: 0.7; 
            -khtml-opacity: 0.7; 
            opacity: 0.7; */
        }

        a[bubbletooltip1]:hover:before, a[bubbletooltip1]:hover:after {
            visibility: visible;
            -moz-transition: visibility 100s linear .3s;
        }

        .rbWidth label {
            margin-right: 40px;
        }
    </style>
    <script type="text/javascript">
        $(function () {
            var moveLeft = -200;
            var moveDown = -250;

            $('a#trigger').hover(function (e) {
                $('div#pop-up').show();

            }, function () {
                $('div#pop-up').hide();
            });

            $('a#trigger').mousemove(function (e) {
                $("div#pop-up").css('top', e.pageY + moveDown).css('left', e.pageX + moveLeft);
            });

        });
    </script>

    <style type="text/css">
        div#pop-up {
            display: none;
            position: absolute;
            width: 280px;
            padding: 10px;
            background: white;
            color: #000000;
            border: 1px solid #1a1a1a;
            font-size: 90%;
            z-index: 1050;
            border-radius: 8px;
        }
    </style>


    <style>

      #thumbs2 {
          height: 161px;
          display: inline-block;
          *display: inline; /* hack for old IE6-7 */
          background-color: #fff;
          /*box-shadow: 0px 1px 11px rgba(0,0,0,0.2);*/
          padding: 16px;
          position: relative;min-width: 580px; background:#ff6a00;
          -webkit-user-select: none;
          user-select: none;
      }

      #thumbs2 div.inner {
              width: auto;
              padding: 2px;
              /*the followings should not be changed */
              height: 100%;
              box-sizing: border-box;
              position: relative;
              overflow: hidden;
              margin: 0 auto;
          }
      #thumbs2 div.inner ul {
                  /*the followings should not be changed */
                  position: relative;
                  left: 0;
                  top: 0;
                  list-style: none;
                  font-size: 0;
                  padding: 0; color:#fff;
                  margin: 0;
                  float: left !important;
                  width: auto !important;
                  height: auto !important;
              }

      #thumbs2 .inner ul li {
              display: block;
              border: 4px solid transparent;
              outline: 1px solid transparent;
              margin: 0;
              margin-bottom: 3px; /* Spacing between thumbs*/
              box-sizing: content-box;
              text-align: center;
              padding: 0; color:#fff;
              position: relative;
              list-style: none;
              backface-visibility: hidden;
          }

      #thumbs2 ul li.active {
                  /*box-shadow:0 0 4px #999;*/
                  outline-color: black;
              }

      #thumbs2 li:hover {
              border-color: rgba(255,255,255,0.5);
          }

          
      #thumbs2 div.inner {
            position: absolute;
            width: 100%;
            height: 110px;
            min-width: 530px;
            top: 0px;
            padding: 10px;
            right: -295px;
            line-height: 30px;
            text-align: center;
            margin: 0;
            left: 0px;
            z-index: 5;
            color: #fff;
            cursor: pointer;
            transition: opacity 0.6s;
   
            background-color: #ccc;
            backface-visibility: hidden;
            color: black;
          }  
      #thumbs2 .thumg img {
              width:100px;
              height: 100px;
              background-size: contain;
              background-repeat: no-repeat;
              background-position: center center;
              display: block; border-radius:50%;
              position: absolute;
              font-size: 0;
          }

      /* --------- navigation controls ------- */
      /* The nav id should be: slider id + ("-prev", "-next", and "-pause-play") */

      #thumbs2-pause-play {
          display: none;
      }
      /*.pause*/

      #thumbs2-prev, #thumbs2-next {
          position: absolute;
          width: 100%;
          height: 30px;
          line-height: 30px;
          text-align: center;
          margin: 0;
          z-index: 10;
          cursor: pointer;
          transition: opacity 0.6s;
          *background-color: #ccc; /*IE7 hack*/
          backface-visibility: hidden;
      }

      #thumbs2-prev {
          top: 140px;
      }

      #thumbs2-next {
          bottom: 39px;
          left:29px;
      }

      #thumbs2-next.disabled, #thumbs2-prev.disabled {
              opacity: 0.1;
              cursor: default;
          }


          /* arrows */
      #thumbs2-prev::before, #thumbs2-next::before {
              position: absolute;
              content: "";
              display: inline-block;
              width: 10px;
              height: 10px;
              margin-left: -20px;
              border-left: 4px solid black;
              border-top: 4px solid black;
          }

      #thumbs2-prev::before {
          top: 12px;
          -ms-transform: rotate(-45deg); /*IE9*/
          -webkit-transform: rotate(45deg);
          transform: rotate(45deg);
      }

      #thumbs2-next::before {
          bottom: -43px;
          -ms-transform: rotate(135deg); /*IE9*/
          -webkit-transform: rotate(-135deg);
          transform: rotate(-135deg);
      }

    </style>
    <script type="text/javascript">

        var username = '<%= Session["Mloginid"] %>';
        jQuery(document).ready(function () {
            GetSponsorList(username);
        });
        function GetSponsorList(username) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetSponsorList",
                data: "{loginid:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindSponsorList,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function BindSponsorList(ResultData) {
            var table = '';
            var jsonData = ResultData.d;
            $('#example').dataTable().fnDestroy();
            
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td class="hidden-xs" >' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td class="hidden-xs" >' + jsonData[iCount].fullName + '</td>';
                row += '<td class="hidden-xs" >' + jsonData[iCount].regDate + '</td>';
                //row += '<td class="hidden-xs" >' + jsonData[iCount].Mobile + '</td>';// Date of Activation
                row += '<td class="hidden-xs" >' + jsonData[iCount].mobileNo + '</td>';
         //       row += '<td class="hidden-xs" >' + jsonData[iCount].BoardName + '</td>';
           //     row += '<td class="hidden-xs" >' + jsonData[iCount].kitcode + '</td>';
                row += '<td>' + jsonData[iCount].SponsorCount + '</td>';
                row += '<td><span class="badge ' + jsonData[iCount].colorclass + '">' + jsonData[iCount].statusconf + '</span></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            // $('#progressicon_text').html("");

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="app-content content">
                <div class="content-wrapper">
                    <div class="content-header row"></div>
                    <div class="content-body">
                        <!-- eCommerce statistic -->
                        <div class="row">
                            
                            <!-- Start row 1-->
                            <!-- Total Direct-->
                            <div class="col-xl-3 col-lg-6 col-12">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="info">
                                                        <asp:Label ID="lblTodayMemberR" runat="server" Text="0"></asp:Label>/<asp:Label ID="lblTotalMember" runat="server" Text="0"  title="Introducer"></asp:Label>
                                                        
                                                    </h3>
                                                    <h6>Active Introducer/Total Introducer</h6>
                                                </div>
                                                <div><i class="la la-user info font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- PBV-->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color13">
                                                       Current <asp:Label ID="lblCPBV" runat="server" Text="0.00"></asp:Label>
                                                        /Total <asp:Label ID="lblTPBV" runat="server"></asp:Label>
                                                    </h3>
                                                    <h6>Self PV</h6>
                                                </div>
                                                <div><i class="la la-money color13 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color13">
                                                       Current <asp:Label ID="lblCGBV" runat="server" Text="0.00"></asp:Label>
                                                        /Total <asp:Label ID="lblTGBV" runat="server"></asp:Label>
                                                    </h3>
                                                    <h6>Team PV</h6>
                                                </div>
                                                <div><i class="la la-money color13 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color13">
                                                       Current <asp:Label ID="lblCPoint" runat="server" Text="0.00"></asp:Label>
                                                        /Total <asp:Label ID="lblTPoint" runat="server"></asp:Label>
                                                    </h3>
                                                    <h6>Point</h6>
                                                </div>
                                                <div><i class="la la-money color13 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Total Order-->
                            <div class="col-xl-3 col-lg-6 col-12">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="success">     <asp:Label ID="lbltotalOrderC" runat="server">XXXX</asp:Label> / <asp:Label ID="lbltotalOrder" runat="server">XXXX</asp:Label></h3>
                                                    <h6>Processed Order/Total Order</h6>
                                                </div>
                                                <div><i class="la la-shopping-cart success font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Epin-->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color19"><i class="#"></i>
                                                        <asp:Label ID="lblavailcard" ToolTip="Avilable Epin" runat="server">0</asp:Label>
                                                        /<asp:Label ID="lbllnkcard" ToolTip="Used Epin" runat="server">0</asp:Label>
                                                        /<asp:Label ID="lblallotcard" ToolTip="Total Epin" runat="server">0</asp:Label>
                                                    </h3>
                                                    <h6>E-Pin</h6>
                                                </div>
                                                <div><i class="la la-lock color19 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Rank  -->
                            <div class="col-xl-3 col-lg-6 col-12">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color18" id="ac" runat="server">
													 <asp:Label ID="lblActive" runat="server" Text="0" title="Activated"></asp:Label>                                                        
													</h3>
                                                    <h6>Current Rank</h6>
                                                </div>
                                                <div><i class=" color18 font-large-2 la la-trophy float-right"></i></div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Support -->
                            <div class="col-xl-3 col-lg-6 col-12">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color18"><asp:HyperLink ID="HySupport" Text="0" runat="server" NavigateUrl="SubmitTicket.aspx"></asp:HyperLink></h3>
                                                    <h6>Support Center</h6>
                                                </div>
                                                <div><i class="la la-support color18 font-large-2 float-right"></i></div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- End row 1-->
                            <!-- Level Income-->
                            <div class="col-xl-3 col-lg-6 col-12">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color11"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblLevelIncome" Text="0.00" runat="server" NavigateUrl="Statement.aspx?id=0&w=LevelIncome"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Level Income</h6>
                                                </div>
                                                <div><i class="la la-money color11 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!--Self Purchase Income-->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color17"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblSelfIncome" CssClass="color21" Text="0.00" runat="server"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Self Purchase Income</h6>
                                                </div>
                                                <div><i class="la la-money color17 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Direct Income-->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                    <div class="card pull-up">
                                        <div class="card-content">
                                            <div class="card-body">
                                                <div class="media d-flex">
                                                    <div class="media-body text-left">
                                                        <h3 class="color11"><%=Session["CurrencySymbol"].ToString() %>
                                                            <asp:HyperLink ID="lblDirectIncome" CssClass="color11" Text="0.00" runat="server" NavigateUrl="Statement.aspx?id=0&w=directincome"></asp:HyperLink>
                                                        </h3>
                                                        <h6>Sponsor Income</h6>
                                                    </div>
                                                    <div><i class="la la-money color11 font-large-2 float-right"></i></div>
                                                </div>

                                            </div>
                                        </div>
                                    </div>
                                </div>

							<!-- Royalty 1 Club Income-->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color12">
                                                        <asp:HyperLink ID="lblRoyalty1Club" Text="0.00" runat="server"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Royalty 1 Club Income</h6>
                                                </div>
                                                <div><i class="la la-money color12 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
							
                            <!-- Distributor Club 1-->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color20"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblDistClub1Income" CssClass="color20" Text="0.00" runat="server"  NavigateUrl="Statement.aspx?id=0&w=indirectincome"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Distributo Club 1 Income</h6>
                                                </div>
                                                <div><i class="la la-money color20 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>


                            <!-- Royalty Club 2-->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color11"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblRoyaltyClub2Income" Text="0.00" runat="server" NavigateUrl="Statement.aspx?id=0&w=logisticIncome"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Royalty Club 2 Income</h6>
                                                </div>
                                                <div><i class="la la-money color11 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Distributor Club 2-->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color11"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblDistClub2Income" Text="0.00" runat="server" NavigateUrl="Statement.aspx?id=0&w=parenterIncome"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Distributor Club 2 Income</h6>
                                                </div>
                                                <div><i class="la la-money color11 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Royalty Club 3 -->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color11"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblRoyaltyClub3" Text="0.00" runat="server" NavigateUrl="Statement.aspx?id=0&w=RetirementIncome"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Royalty Club 3 Income</h6>
                                                </div>
                                                <div><i class="la la-money color11 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!--Distributor Club 3-->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color11"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblDistClub3Income" Text="0.00" runat="server" NavigateUrl="Statement.aspx?id=0&w=SalesBonus"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Distributor Club 3 Income</h6>
                                                </div>
                                                <div><i class="la la-money color11 font-large-2 float-right"></i></div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                                                        
                            <!-- Royalty Club 4 -->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color13">
                                                        <asp:Label ID="lblLeftSalesPV" runat="server" Text="0.00"></asp:Label>                                                       
                                                    </h3>
                                                    <h6>Royalty Club 4 Income</h6>
                                                </div>
                                                <div><i class="la la-money color13 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

							<!-- Distributor Club 4 -->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color11"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblMerit" Text="0.00" runat="server"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Distributot Club 4 Income</h6>
                                                </div>
                                                <div><i class="la la-money color11 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Royalty Club 5 -->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color13">
                                                        <asp:Label ID="lblRoyalty5Club" runat="server" Text="0.00"></asp:Label>                                                       
                                                    </h3>
                                                    <h6>Royalty Club 5 Income</h6>
                                                </div>     
                                                <div><i class="la la-money color13 font-large-2 float-right"></i></div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Distributor Club 5 -->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color11"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblDistibutor5Club" Text="0.00" runat="server"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Distributot Club 5 Income</h6>
                                                </div>
                                                <div><i class="la la-money color11 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!--Franchisee Income -->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color13">
                                                        <asp:Label ID="lblFranchiseeIncome" runat="server" Text="0.00"></asp:Label>                                                       
                                                    </h3>
                                                    <h6>Franchisee Income</h6>
                                                </div>                
                                                <div><i class="la la-money color13 font-large-2 float-right"></i></div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- S C M Income -->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color11"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblSCMIncome" Text="0.00" runat="server"></asp:HyperLink>
                                                    </h3>
                                                    <h6>S C M Income</h6>
                                                </div>
                                                <div><i class="la la-money color11 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- C C M Income -->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                    <div class="card pull-up">
                                        <div class="card-content">
                                            <div class="card-body">
                                                <div class="media d-flex">
                                                    <div class="media-body text-left">
                                                        <h3 class="color11"><%=Session["CurrencySymbol"].ToString() %>
                                                            <asp:HyperLink ID="lblCCMIncome" Text="0.00" runat="server"></asp:HyperLink>
                                                        </h3>
                                                        <h6>C C M Income</h6>
                                                    </div>
                                                    <div><i class="la la-money color11 font-large-2 float-right"></i></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            
                            <!-- Current Balance-->
                            <div class="col-xl-3 col-lg-6 col-12">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color21"><%=Session["CurrencySymbol"].ToString() %>
                                                        <asp:HyperLink ID="lblSignupIncome" CssClass="color21" Text="0.00" runat="server"  NavigateUrl="Statement.aspx?id=0&w=SignUpincome"></asp:HyperLink>
                                                    </h3>
                                                    <h6>Current Balance</h6>
                                                </div>
                                                <div><i class="la la-money color21 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- End row 2-->

                            <!-- Start row 3-->                            
                            <!-- Inbox -->
                            <div class="col-xl-3 col-lg-6 col-12 hidden">
                                <div class="card pull-up">
                                    <div class="card-content">
                                        <div class="card-body">
                                            <div class="media d-flex">
                                                <div class="media-body text-left">
                                                    <h3 class="color17"><asp:HyperLink ID="HyMailBox" Text="0" runat="server" NavigateUrl="mailbox.aspx"></asp:HyperLink></h3>
                                                    <h6>Inbox</h6>
                                                </div>
                                                <div><i class="la la-envelope color17 font-large-2 float-right"></i></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>                            
                            <!-- End row 3-->



                            <!-- End Row 3-->





                        </div>
                        <!--/ eCommerce statistic -->

                        
                        <!-- Basic Horizontal Timeline -->
                        <div class="row match-height">
                            <div class="col-xl-4 col-lg-12">
                                <div class="card carddha" style="min-height: 500px;">
                                    <div class="card-header">
                                        <h4 class="card-title"><i class="la la-info"></i> Your Details</h4>
                                    </div>
                                    <div class="card-content">
                                        <img runat="server" id="imgc_d" class="img-fluid" src="#" alt="Card image cap" />
                                    </div>
                                    <div class="card-body"  style="padding: 24px 0px 30px auto; line-height:15px; ">
                                        <table class="profiledha">
                                            <tr>
                                                <th><i class="la la-credit-card"></i> User Name / ID</th>
                                                <td><asp:Label ID="lbl_userid" runat="server" Text="Label"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th><i class="la la-user"></i> Name</th>
                                                <td><asp:Label ID="lbl_usrename" runat="server" Text="Label"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th><i class="la la-calendar-plus-o"></i> D.O.J</th>
                                                <td><asp:Label ID="lbl_doj" runat="server" Text="Label"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th><i class="la la-shield"></i>Package</th>
                                                <td><asp:Label ID="lbl_Package" runat="server" Text=""></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <th><i class="la la-credit-card"></i> Introducer</th>
                                                <td><asp:Label ID="lbl_SponsorID" runat="server" Text="Label"></asp:Label></td>
                                            </tr>

                                            <tr style="display:none">
                                                <th><i class="la la-credit-card"></i> Parent/Side</th>
                                                <td><asp:Label ID="lbl_ParentID" runat="server" Text="Label"></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <th><i class="la la-user-plus"></i> Direct Member</th>
                                                <td> <asp:Label ID="lbl_Direct" runat="server" Text="0"></asp:Label>/<asp:Label ID="lblgreen" Visible="true" runat="server" Text="0"></asp:Label></td>
                                            </tr>

                                        </table>

                                    </div>


                                </div>
                            </div>
                            
                            <div class="col-xl-8 col-lg-12">
                               
                               <div class="card carda hidden">
                                        <div class="card-header ">
                                            <h4 class="card-title"><i class="la la-shopping-cart"></i>Product Autoship</h4>
                                            <a class="heading-elements-toggle"><i class="fa fa-ellipsis-v font-medium-3"></i></a>
                                            <div class="heading-elements">
                                                <ul class="list-inline mb-0">
                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                </ul>
                                            </div>
                                        </div>

                                        <div class="reword2dha">
                                            <div class="col-sm-12">
                                                <div class="rewodline">
                                                    <div class="rewordlinecolor">
                                                        <div class="col-sm-12">
                                                            <div class="col-sm-12">
                                                                <div class="row">
                                                                
                                                                    <div class="col-sm-4">
                                                                        <div class="rewadline1">
                                                                            <div class="toplinetext">
                                                                                <div class="divr51"><i class="fas fa-check-circle"></i></div>
                                                                                <div class="divr52">
                                                                                    <p>Package : <asp:Label ID="lblPack" runat="server"></asp:Label></p>
                                                                                </div>
                                                                            </div>
                                                                            <div class="toplinetext2">
                                                                                <h4>
                                                                                <asp:Label ID="lblPMR" runat="server"></asp:Label>
                                                                                </h4>
                                                                            </div>


                                                                        </div>
                                                                    </div>
                                                                
                                                                    <div class="col-sm-4 text-center">
                                                                        <div class="rewadline1 toplinetext2">
                                                                            <div class="container">  
                                                                                 <div class="progress-bar1" id="pp" runat="server"  data-duration="1000" data-color="#ccc,#E74C3C"></div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                    <div class="col-sm-4">
                                                                        <div class="rewadline1">
                                                                            <div class="toplinetext text-center">
                                                                                Designation
                                                                            </div>
                                                                            <div class="toplinetext2 text-center">
                                                                                <asp:Label ID="lblMissedEarning" CssClass="badge green-skin" Text="Not Qualified" runat="server"></asp:Label>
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
                                <div class="card carda hidden">
                                        <div class="card-header">
                                            <h4 class="card-title"><i class="la la-shopping-cart"></i>E-WALLET</h4>
                                            <a class="heading-elements-toggle"><i class="fa fa-ellipsis-v font-medium-3"></i></a>
                                            <div class="heading-elements">
                                                <ul class="list-inline mb-0">
                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                </ul>
                                            </div>
                                        </div>
                                    <div class="reword2dha">
                                            <div class="col-sm-12">
                                                <div class="rewodline">
                                                    <div class="rewordlinecolor">
                                                        <div class="col-sm-12">
                                                            <div class="col-sm-12">
                                                                <div class="row">                                                                    
                                                                    <div class="col-sm-12">
                                                                        <div class="rewadline1">
                                                                            <div class="toplinetext text-center">
                                                                                Current Balance
                                                                            </div>
                                                                            <div class="toplinetext2 text-center">
                                                                                <%=Session["CurrencySymbol"].ToString() %><asp:Label ID="lblW1" Text="0.00" runat="server"></asp:Label>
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
                                  <div class="card carda">
                                        <div class="card-header">
                                            <h4 class="card-title"><i class="la la-shopping-cart"></i>You referred</h4>
                                            <a class="heading-elements-toggle"><i class="fa fa-ellipsis-v font-medium-3"></i></a>
                                            <div class="heading-elements">
                                                <ul class="list-inline mb-0">
                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                </ul>
                                            </div>
                                        </div>
                                    <div class="reword2dha">
                                            <div class="col-sm-12">
                                                <div class="rewodline">
                                                    <div class="rewordlinecolor">
                                                        <div class="col-sm-12">
                                                            <div class="col-sm-12">
                                                                <div class="row">                                                                    
                                                                    <div class="col-sm-12">
                                                                        <table class="table table-bordered table-hover" id="example" style="width: 100%;">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th class="hidden-xs">
                                                    #
                                                </th>
                                                <th>
                                                    User Name
                                                </th>
                                                <th class="hidden-phone hidden-xs">
                                                    Name
                                                </th>
                                                <th class="hidden-phone hidden-xs">
                                                    DOJ
                                                </th>                                                   
                                                <th class="hidden-xs">
                                                    Mobile
                                                </th>
                                                <th>
                                                    <span class="hidden-phone">My Directs</span>
                                                </th>
                                                <th>
                                                    Status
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
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                                         
                                
                          </div>  

                            <div class="col-xl-12">

                                <div class="card carda">
                                     <iframe src="News/news.aspx" width="100%" style="border:0px;min-height:216px; overflow:hidden;" ></iframe>
                                </div>
                            </div>
                    </div>
            </div>
    </div>
    <!--/ Basic Horizontal Timeline -->

     <section id="chartjs-line-charts" class="hidden">
                            <!-- Line Chart -->
                            <div class="row">
                                <div class="col-sm-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <h4 class="card-title"><i class="la la-user-plus"></i> Sponsored Members</h4>
                                            <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                            <div class="heading-elements">
                                                <ul class="list-inline mb-0">
                                                    <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                    <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                    <li><a data-action="close"><i class="ft-x"></i></a></li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="card-content collapse show">
                                            <div class="card-body chartjs">
                                                <canvas id="line-chart" height="300"></canvas>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-sm-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <h4 class="card-title"><%=Session["CurrencySymbol"].ToString() %> Member Income</h4>
                                            <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                            <div class="heading-elements">
                                                <ul class="list-inline mb-0">
                                                    <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                    <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                    <li><a data-action="close"><i class="ft-x"></i></a></li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="card-content collapse show">
                                            <div class="card-body chartjs">
                                                <canvas id="line-multi-axis" height="300"></canvas>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Line Logarithmic Chart -->


                            <!-- Line Multi Axis Chart -->


                            <!-- Line Skip Points Chart -->


                            <!-- Line Stacked Area Chart -->

                        </section>

    </div>
     <script type="text/javascript">
         $(window).on('load', function () {
             $('#myModal').modal('show');
         });
     </script>
    <asp:Literal ID="litpopup" runat="server"></asp:Literal>                
    <script src="d_newcss/js/jquery.bootstrap.newsbox.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
    <script src="js/jQuery-plugin-progressbar.js"></script>
    <script src="js/js.js"></script>

    
    <script type="text/javascript">
    $(function () {
        $(".demo1").bootstrapNews({
            newsPerPage: 5,
            autoplay: true,
            pauseOnHover: true,
            direction: 'up',
            newsTickerInterval: 4000,
            onToDo: function () {
                //console.log(this);
            }
        });

        $(".demo2").bootstrapNews({
            newsPerPage: 4,
            autoplay: true,
            pauseOnHover: true,
            navigation: false,
            direction: 'down',
            newsTickerInterval: 2500,
            onToDo: function () {
                //console.log(this);
            }
        });

        $("#demo3").bootstrapNews({
            newsPerPage: 3,
            autoplay: false,

            onToDo: function () {
                //console.log(this);
            }
        });
    });
</script>

</asp:Content>

