<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" EnableEventValidation="false"
    CodeFile="KYCForm2.aspx.cs" Inherits="BOA_DownLine_Detail" %>

<%@ Register Src="~/BOA/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script src="../js/PDFExport/basic.js" type="text/javascript"></script>
    <script src="../js/PDFExport/jquery-ui-1.8.17.custom.min.js" type="text/javascript"></script>
    <script src="../js/PDFExport/jspdf.debug.js" type="text/javascript"></script>
    <style type="text/css">
        .photos > div
        {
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
        .photos > div img
        {
            width: 100%;
        }
        .photos > div:hover
        {
            z-index: 10;
            -webkit-transform: scale(5.0);
            -moz-transform: scale(5.0);
            -ms-transform: scale(5.0);
            -o-transform: scale(5.0);
            transform: scale(5.0);
        }
        .photos > div div
        {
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
        .photos > div:nth-child(1):hover div
        {
            height: 0%;
        }
        
        .photos > div:nth-child(2):hover div
        {
            height: 0%;
            margin-top: 100px;
        }
        .photos > div:nth-child(3):hover div
        {
            width: 0%;
        }
        .photos > div:nth-child(4):hover div
        {
            margin-left: 300px;
            width: 0%;
        }
        .photos > div:nth-child(5):hover div
        {
            height: 0%;
            margin-left: 150px;
            margin-top: 50px;
            width: 0%;
        }
        .photos > div:nth-child(6):hover div
        {
            margin-left: 150px;
            width: 0%;
        }
        .photos > div:nth-child(7):hover div
        {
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
        .photos > div:nth-child(8):hover div
        {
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
        .photos > div.pair div
        {
            width: 50%;
        }
        .photos > div.pair div:nth-child(odd)
        {
            margin-left: 150px;
        }
        .photos > div.pair:hover div
        {
            width: 0%;
        }
        .photos > div.pair:hover div:nth-child(odd)
        {
            margin-left: 300px;
        }
        
        a[bubbletooltip1]:before
        {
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
        
        a[bubbletooltip1]:after
        {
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
        
        a[bubbletooltip1]:hover:before, a[bubbletooltip1]:hover:after
        {
            visibility: visible;
            -moz-transition: visibility 100s linear .3s;
        }
        .rbWidth label
        {
            margin-right: 40px;
        }
    </style>
   <script>
       function checkifsccodedetail() {
           debugger;
           // alert('ok');
           var ifsccode = $("#<%= txtifsccode.ClientID%>").val();
           $.ajax({
               type: "POST",
               url: "../Get_IFSC.asmx/getifsccode",
               data: "{IFSCcode:'" + ifsccode + "'}",
               contentType: "application/json; charset=utf-8",
               dataType: "json",
               success: bindifsccode,
               error: function (xhr, status, error) {
                   // alert("Invalid IFSC code");
               }
           });
       }

       function bindifsccode(msg) {
           var jsonData = msg.d;
           if (jsonData != "") {

               $("#<%=txtbankname.ClientID %>").val(jsonData[0].BANK);
                $("#<%=hdfbank.ClientID%>").val(jsonData[0].BANK);
                $("#<%=txtbranchname.ClientID %>").val(jsonData[0].BRANCH);
                $("#<%=hdfbranch.ClientID %>").val(jsonData[0].BRANCH);
           }
           else {

           }


       }
    </script>
     <script>
         jQuery(document).ready(function () {
             var uri = window.location.toString();
             if (uri.indexOf("?") > 0) {
                 var clean_uri = uri.substring(0, uri.indexOf("?"));
                 window.history.replaceState({}, document.title, clean_uri);
             }
         });


         function pancardimage() {

             var pancard = $("#<%=txtpan.ClientID %>").val();

            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/updatepancard",
                data: "{pancard:'" + pancard + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindcards,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }
            });

         }

         function bindcards(msg) {

             var jsonData = msg.d;
             $("#<%=txtcountpan.ClientID %>").val(jsonData[0].bankID)
            document.getElementById("ctl00_ContentPlaceHolder1_lblused").innerHTML = (jsonData[0].bank_id);

            $("#<%=Image5.ClientID%>").attr('src', jsonData[0].bankname);
            $("#<%=hf_value.ClientID%>").val(jsonData[0].bankname);



         }
         //_______________________________________________ Print _________________________________________

         function callPrint() {
             w = window.open("printwelcome.htm?name=KYC Documents Details", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
             w.moveTo(0, 0);
         }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    
    <%--<asp:UpdatePanel ID="upd1" runat="server">
        <ContentTemplate>--%>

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
                        <h2>Verify KYC Form</h2>
                        <span>Verify KYC Form Of Members</span>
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
            <div id="main-content">                
                    <!-- BEGIN PAGE HEADER-->
            <div id="errorDiv" runat="server" visible="false" class="alert alert-error">
                <button data-dismiss="alert" class="close">
                    ×</button>
                <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
            </div>
            <div id="successDiv" runat="server" visible="false" class="alert alert-success">
                <button data-dismiss="alert" class="close">
                    ×</button>
                <asp:Label ID="lblSuccessText" runat="server" EnableViewState="false"></asp:Label>
            </div>           
        
            <div class="row">
                <div class="col-md-12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4><i class="icon-credit-card"></i> KYC Request</h4>
                                <span class="tools">
                                    <a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a>
                                    <a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a>
                                    <a href="javascript:;" class="icon-chevron-down"></a>                                
                                </span>
                        </div>
                        <div class="widget-body">
                            <div>
                                <UserControl:Distributor ID="Distributroid1" runat="server" />
                            </div>
                            <div class="row">
                                <div class="col-md-12">
                                    <h4>
                                        <asp:Label ID="lbl_headername" runat="server">Verify/Received Documents</asp:Label><span
                                            style="padding-left: 650px;">
                                            <asp:Button ID="btnback" Text="Back" runat="server" class="btn btn-danger" OnClick="btnback_Click" /></span>
                                    </h4>
                                    <asp:Repeater ID="DocRepeater1" runat="server" OnItemDataBound="DocRepeater1_ItemDataBound">
                                        <HeaderTemplate>
                                            <table class="table table-borderless table table-striped table-bordered table-advance table-hover">
                                                <thead>
                                                    <tr>
                                                        <th style="text-align: center; width: 15%;">
                                                            Document Name
                                                        </th>
                                                        <th style="text-align: center; width: 15%;">
                                                            Verify/Receive
                                                        </th>
                                                        <th style="text-align: center; width: 15%; ">
                                                            Document Unique No.
                                                        </th>
                                                        <th style="text-align: center; width: 15%;">
                                                            Document Preview
                                                        </th>
                                                        <th style="text-align: center; width: 15%;">
                                                            Self Approved
                                                        </th>
                                                        <th style="text-align: center; width: 15%;">
                                                            Verified
                                                        </th>
                                                        <th style="text-align: center; width: 10%; display:none;">
                                                            Received H/C
                                                        </th>
                                                    </tr>
                                                </thead>
                                            </table>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <table class="table table-borderless table table-striped table-bordered table-advance table-hover">
                                                <tr>
                                                    <td style="text-align: center; width: 15%;">
                                                        <strong>
                                                            <asp:Label ID="lblDocname" runat="server" Text='<%# Eval("partname") %>'></asp:Label>
                                                            : </strong>
                                                        <asp:HiddenField ID="hfdocid" runat="server" Value='<%# Eval("partid") %>' />
                                                    </td>
                                                    <td style="text-align: center; width: 15%;">
                                                        <a runat="server" id="hrf" role="button" data-toggle="modal" class="btn-link">Update</a>
                                                    </td>
                                                    <td style="text-align: center; width: 15%;">
                                                        <a id="AnchorImage1" target="_blank" download runat="server">
                                                            <asp:Label ID="lblrefrenceno" Text='<%#Eval("refrence") %>' runat="server">N/A</asp:Label></a>
                                                    </td>
                                                    <td style="text-align: center; width: 15%;">
                                                        <div class="photos">
                                                            <div>
                                                              <a id="achdic" runat="server" target="_blank">
                                                                  <asp:Image ID="docimage" Visible="false" Height="100px" Width="250px" runat="server" />
                                                              </a>
                                                                <div></div>
                                                            </div>
                                                        </div>
                                                        <asp:Label ID="imagestaus" Visible="false" runat="server"></asp:Label>
                                                    </td>
                                                    <td style="text-align: center; width: 15%;">
                                                        <asp:Image ID="selfattest" Width="32" runat="server" />
                                                    </td>
                                                    <td style="text-align: center; width: 15%;">
                                                        <asp:Image ID="verify" Width="32" runat="server" />
                                                    </td>
                                                    <td style="text-align: center; width: 10%; display:none;">
                                                        <asp:Image ID="received" Width="32" runat="server" />
                                                    </td>
                                                </tr>
                                            </table>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                                <p class="hidden"></p>
                                <div id="myModal1"  class="modal fade bs-example-modal-sm"  style="display: none;" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                                    aria-hidden="true">
                                    <div class="modal-content">      
                                    <div class="modal-header">
                                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                            ×</button>
                                        <h4 id="H2">
                                            Verify Scan Welcome Letter(Self Attested)<asp:Image ID="imgclose" runat="server" Height="30px" Width="30px"
                                                ToolTip="Download filled KYC form and signed it properly the scan the form and upload here"
                                                ImageUrl="~/img/1425501129_questionmark.png" /></h4>
                                    </div>
                                    <div class="modal-body">
                                        <div id="Div2">
                                        </div>
                                        <div class="form-horizontal">
                                            <div id="div36" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Grahak Name</label>
                                                <div class="controls input-icon">
                                                    <asp:TextBox ID="txtkycname" runat="server" Enabled="false"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div id="div46" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Upload Passport Size Photo<span style="color: Red">*</span></label>
                                                <div class="controls input-icon">
                                                    <asp:FileUpload ID="fuphoto" runat="server" />
                                                </div>
                                            </div>
                                            <div id="div49" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Image</label>
                                                <div class="controls input-icon">
                                                    <div class="photos">
                                                        <div>
                                                            <asp:Image ID="Image8" runat="server" Height="110px" Width="250px" ToolTip="Scan Copy Of profile Image" />
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div id="div26" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Download</label>
                                                <div class="controls input-icon">
                                                    <a id="AnchorImage" target="_blank" runat="server" class="btn btn-success">Download
                                                    </a>
                                                </div>
                                            </div>
                                            <div id="div4" class="control-group hidden">
                                                <!--Border Color-->
                                                <label class="control-label hidden">
                                                    Document Unique No.<span style="color: Red">*</span></label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:TextBox ID="txtkycrefrenceno" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                        data-original-title="Refrence No."></asp:TextBox>
                                                    <span id="span2" data-original-title="please write a valid New Password">
                                                        <!--Tooltip-->
                                                        <i id="i2"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>
                                            <div id="div28" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Verify Document</label>
                                                <div class="controls input-icon">
                                                    <asp:CheckBox ID="chkkycverify" runat="server" />
                                                </div>
                                            </div>
                                            <div id="div27" class="control-group hidden">
                                                <!--Border Color-->
                                                <label class="control-label hidden">
                                                    Received Hard Copy</label>
                                                <div class="controls input-icon">
                                                    <asp:CheckBox ID="chkkycreceive" runat="server" />
                                                </div>
                                            </div>
                                            <div id="div41" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Reject</label>
                                                <div class="controls input-icon">
                                                    <asp:CheckBox ID="RejectCheckBox1" runat="server" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <asp:Button ID="btnupdatekyc" class="btn btn-success" runat="server" Text="Update"
                                            OnClick="btnupdatekyc_Click" />
                                        <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                            id="Button6">
                                            <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                    </div>
                                        </div>
                                </div>
                                <div id="myModal2" class="modal fade bs-example-modal-sm"  style="display: none;" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true">
                                    <div class="modal-dialog">
                                        <div class="modal-content">                                                                                        
                                                <div class="modal-header">
                                                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                        ×</button>
                                                    <h4 id="H5">
                                                        Verify PAN Card Details<asp:Image ID="Image1" runat="server" Height="30px" Width="30px"
                                                            ToolTip="Verify scan copy of pancard here" ImageUrl="~/img/1425501129_questionmark.png" /></h4>
                                                </div>
                                                <div class="modal-body">
                                                    <div id="Div16">
                                                    </div>
                                                    <div class="form-horizontal">
                                                        <div id="div37" class="control-group">
                                                            <!--Border Color-->
                                                            <label class="control-label">
                                                                Customer Name</label>
                                                            <div class="controls input-icon">
                                                                <asp:TextBox ID="txtpanname" runat="server" CssClass="form-control" Enabled="false"></asp:TextBox>
                                                            </div>
                                                        </div>
                                                        <div id="div15" class="control-group">
                                                            <!--Border Color-->
                                                            <label class="control-label">
                                                                PAN Card No.</label>
                                                            <div class="controls input-icon">
                                                                <asp:TextBox ID="txtpan"  CssClass="form-control" runat="server" onchange="return pancardimage();" data-placement="right"
                                                                    data-original-title="Enter Pancard No."></asp:TextBox>&nbsp;&nbsp;
                                                            </div>
                                                        </div>
                                                        <div id="div47" class="control-group">
                                                            <!--Border Color-->
                                                            <label class="control-label">
                                                                Upload Scan Copy<span style="color: Red">*</span></label>
                                                            <div class="controls input-icon">
                                                                <asp:FileUpload ID="fupan" runat="server" CssClass="form-control" />
                                                            </div>
                                                        </div>
                                                        <div id="div34" class="control-group">
                                                            <!--Border Color-->
                                                            <label class="control-label">
                                                                Multiple PAN</label>
                                                            <div class="controls input-icon">
                                                                <asp:CheckBox ID="ckhmultiplepan" Text="" runat="server" />&nbsp;&nbsp;<asp:TextBox
                                                                    ID="txtcountpan" Width="40px" placeholder="Max." runat="server"></asp:TextBox>&nbsp;/&nbsp;<asp:Label
                                                                        ID="lblused" Font-Size="11pt" runat="server">0</asp:Label>
                                                            </div>
                                                        </div>
                                                        <div id="div3" class="control-group">
                                                            <!--Border Color-->
                                                            <label class="control-label">
                                                                Image</label>
                                                            <div class="controls input-icon">
                                                                <div class="photos">
                                                                    <div>
                                                                        <asp:Image ID="Image5" runat="server" Height="110px" Width="250px" ToolTip="Scan Copy Of Pancard" />
                                                                        <asp:HiddenField ID="hf_value" runat="server" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div id="div18" class="control-group">
                                                            <!--Border Color-->
                                                            <label class="control-label">
                                                                Verify Document
                                                            </label>
                                                            <div class="controls input-icon">
                                                                <asp:CheckBox ID="chkpanverify" runat="server" />
                                                            </div>
                                                        </div>
                                                        <div id="div17" runat="server" class="control-group hidden">
                                                            <!--Border Color-->
                                                            <label class="control-label">
                                                                Received Hard Copy</label>
                                                            <div class="controls input-icon">
                                                                <asp:CheckBox ID="chkpanreceived" runat="server" />
                                                            </div>
                                                        </div>
                                                        <div id="div42" runat="server" class="control-group">
                                                            <!--Border Color-->
                                                            <label class="control-label">
                                                                Reject</label>
                                                            <div class="controls input-icon">
                                                                <asp:CheckBox ID="RejectCheckBox2" runat="server" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="modal-footer">
                                                    <asp:Button ID="Button3" class="btn btn-success" runat="server" Text="Update" OnClick="btnupdatepan_Click" />
                                                    <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                                        id="Button5">
                                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                                </div>
                                        </div>
                                    </div>
                                </div>
                                <div id="myModal3" class="modal fade bs-example-modal-sm"  style="display: none;"  tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                                    <div class="modal-dialog">
                                        <div class="modal-content">
                                            <div class="modal-header">
                                                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                    ×</button>
                                                <h4 id="H1">
                                                    Verify Address Details<asp:Image ID="Image2" runat="server" Height="30px" Width="30px"
                                                        ToolTip="Verify address details & Received scan copy of address proof here" ImageUrl="~/img/1425501129_questionmark.png" /></h4>
                                            </div>
                                            <div class="modal-body">
                                                <div id="ErrorDiv_Popup2">
                                                </div>
                                                <div class="form-horizontal">
                                                    <div id="div38" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Customer Name</label>
                                                        <div class="controls input-icon">
                                                            <asp:TextBox ID="txtaddname"  CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                    <div id="div1_old2" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Update Address<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtaddress" TextMode="MultiLine"  CssClass="form-control" Height="80px"
                                                                runat="server" data-placement="right" data-original-title="Enter address !!"></asp:TextBox>
                                                            <span id="span1_old2" data-original-title="please enter Address">
                                                                <!--Tooltip-->
                                                                <i id="i1_old2"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div1" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            State<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtstate"  CssClass="form-control" runat="server" data-placement="right"
                                                                data-original-title="Enter state !!"></asp:TextBox>
                                                            <span id="span1" data-original-title="please enter Address">
                                                                <!--Tooltip-->
                                                                <i id="i1"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div5" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            District<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtdistrict"  CssClass="form-control" runat="server" data-placement="right"
                                                                data-original-title="Enter district !!"></asp:TextBox>
                                                            <span id="span3" data-original-title="please enter Address">
                                                                <!--Tooltip-->
                                                                <i id="i3"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div25" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            City<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtcity"  CssClass="form-control" runat="server" data-placement="right"
                                                                data-original-title="Enter City !!"></asp:TextBox>
                                                            <span id="span11" data-original-title="please enter city">
                                                                <!--Tooltip-->
                                                                <i id="i11"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div14" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Pincode<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtpincode"  CssClass="form-control" runat="server" data-placement="right"
                                                                data-original-title="Enter pincode !!"></asp:TextBox>
                                                            <span id="span10" data-original-title="please enter Pincode">
                                                                <!--Tooltip-->
                                                                <i id="i10"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div21" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Document Attach<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:DropDownList ID="ddlAdddocument" runat="server"  CssClass="form-control">
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>
                                                    <div id="div1_new2" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Upload Scan Copy<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:FileUpload ID="fuaddress" runat="server"  CssClass="form-control"/>
                                                        </div>
                                                    </div>
                                                    <div id="div32" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Image</label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <div class="photos">
                                                                <div>
                                                                    <asp:Image ID="Image7" runat="server" Height="150px" Width="250px" ToolTip="Scan Copy Of Address Proof" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div id="div19" class="control-group hidden">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Document Unique No.<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtaddref" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter Unique No. Of Attached Documnet"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                    <div id="div24" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Verify Document</label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:CheckBox ID="chkaddverify" runat="server" />
                                                        </div>
                                                    </div>
                                                    <div id="div29" class="control-group hidden">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Received Hard Copy</label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:CheckBox ID="chkaddreceived" runat="server" />
                                                        </div>
                                                    </div>
                                                    <div id="div43" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Reject</label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:CheckBox ID="RejectCheckBox3" runat="server" />
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <asp:Button ID="Button11" class="btn btn-success" runat="server" Text="Update" OnClick="btnupdateadd_Click" />
                                                <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                                    id="Button4">
                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div id="myModal4" class="modal fade bs-example-modal-sm"  style="display: none;"  tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                                    aria-hidden="true">
                                    <div class="modal-dialog">
                                        <div class="modal-content">
                                            <div class="modal-header">
                                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                            ×</button>
                                        <h4 id="H3">
                                            Verify Identity Card<asp:Image ID="Image3" runat="server" Height="30px" Width="30px"
                                                ToolTip="Verify scan copy of Identity proof here" ImageUrl="~/img/1425501129_questionmark.png" /></h4>
                                    </div>
                                            <div class="modal-body">
                                        <div id="Div6">
                                        </div>
                                        <div class="form-horizontal">
                                            <div id="div39" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Customer Name</label>
                                                <div class="controls input-icon">
                                                    <asp:TextBox ID="txtidname"  CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div id="div22" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Document Attach</label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:DropDownList ID="ddlidentity" runat="server"  CssClass="form-control">
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                            <div id="div48" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Upload Scan Copy<span style="color: Red">*</span></label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" />
                                                </div>
                                            </div>
                                            <div id="div7" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Image</label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <div class="photos">
                                                        <div>
                                                            <asp:Image ID="Image6" runat="server" Height="110px" Width="250px" ToolTip="Scan Copy Of Identity Proof" />
                                                            <div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div id="div8" class="control-group hidden">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Document Unique No.<span style="color: Red">*</span></label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:TextBox ID="txtIrefrenceno" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                        data-original-title="Enter Unique No. Of Attached Documnet"></asp:TextBox>
                                                    <span id="span5" data-original-title="Enter Unique No. Of Attached Documnet">
                                                        <!--Tooltip-->
                                                        <i id="i5"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>
                                            <div id="div30" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Verify Document</label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:CheckBox ID="ckhidverify" runat="server" />
                                                </div>
                                            </div>
                                            <div id="div31" class="control-group hidden">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Received Hard Copy</label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:CheckBox ID="chkidreceived" runat="server" />
                                                </div>
                                            </div>
                                            <div id="div44" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Reject</label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:CheckBox ID="RejectCheckBox4" runat="server" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                            <div class="modal-footer">
                                        <asp:Button ID="Button7" class="btn btn-success" runat="server" Text="Update" OnClick="btnIdentitycard_Click" />
                                        <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                            id="Button8">
                                            <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                    </div>
                                        </div>
                                    </div>        
                                </div>
                                <div id="myModal5" class="modal fade bs-example-modal-sm"  style="display: none;"  tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                                    <div class="modal-dialog">
                                         <div class="modal-content">
                                                <div class="modal-header">
                                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                            ×</button>
                                        <h4 id="H4">
                                            Verify Account Details<asp:Image ID="Image4" runat="server" Height="30px" Width="30px"
                                                ToolTip="Update bank details & upload scan copy of passpook if available here"
                                                ImageUrl="~/img/1425501129_questionmark.png" /></h4>
                                    </div>
                                                <div class="modal-body">
                                        <div id="Div10">
                                        </div>
                                        <div class="form-horizontal">
                                            <div id="div40" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Customer Name</label>
                                                <div class="controls input-icon">
                                                    <asp:TextBox ID="txtbname" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div id="div23" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Account Holder Name
                                                </label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:TextBox ID="txtaccname"  CssClass="form-control" runat="server" data-placement="right"
                                                        data-original-title="Enter Account Holder Name !!"></asp:TextBox>
                                                    <span id="span4" data-original-title="please write a valid Previous Password">
                                                        <!--Tooltip-->
                                                        <i id="i4"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>
                                             <div id="div13" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    IFSC Code</label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:TextBox ID="txtifsccode"  CssClass="form-control" runat="server" data-placement="right" onchange=" checkifsccodedetail();" onkeyup="checkifsccodedetail();" onkeydown="checkifsccodedetail();"
                                                        data-original-title="Enter IFSC Code !!"></asp:TextBox>
                                                    <span id="span9" data-original-title="please write a valid Re-Password">
                                                        <!--Tooltip-->
                                                        <i id="i9"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>
                                            <div id="div11" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Bank Name
                                                </label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                      <asp:HiddenField ID="hdfbank" runat="server" />
                                                    <asp:TextBox ID="txtbankname"  CssClass="form-control" runat="server" data-placement="right" Enabled="false"
                                                        data-original-title="Enter bank name !!"></asp:TextBox>
                                                    <span id="span7" data-original-title="please write a valid Previous Password">
                                                        <!--Tooltip-->
                                                        <i id="i7"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>
                                             <div id="divd11" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Branch Name
                                                </label>
                                                <div class="controls input-icon">
                                                      <asp:HiddenField ID="hdfbranch" runat="server" />
                                                    <!--Icon put within Textbox-->
                                                    <asp:TextBox ID="txtbranchname"  CssClass="form-control" runat="server" data-placement="right" Enabled="false"
                                                        data-original-title="Enter Branch name !!"></asp:TextBox>
                                                    <span id="span7" data-original-title="please write a valid Previous Password">
                                                        <!--Tooltip-->
                                                        <i id="i7"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>
                                           <%-- <div id="divd121" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Branch City
                                                </label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:TextBox ID="txtbranchcity" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                        data-original-title="Enter Branch city !!"></asp:TextBox>
                                                    <span id="span7" data-original-title="please write a valid Previous Password">
                                                        <!--Tooltip-->
                                                        <i id="i7"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>--%>
                                            <div id="div12" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Account No.</label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:TextBox ID="txtaccountno"  CssClass="form-control" runat="server" data-placement="right"
                                                        data-original-title="Enter account no !!"></asp:TextBox>
                                                    <span id="span8" data-original-title="please write a valid New Password">
                                                        <!--Tooltip-->
                                                        <i id="i8"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>
                                           
                                            <div id="div20" class="control-group hidden">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Document Unique No. <span style="color: Red">*</span></label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:TextBox ID="txtPassRefno"  CssClass="form-control" runat="server" data-placement="right"
                                                        data-original-title="Enter refrence no !!"></asp:TextBox>
                                                    <span id="span6" data-original-title="please write a valid Re-Password">
                                                        <!--Tooltip-->
                                                        <i id="i6"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>
                                            <div id="div35" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Passbook/Cheque leaf Scan Copy
                                                </label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <div class="photos">
                                                        <div>
                                                            <asp:Image ID="Image9" runat="server" Height="110px" Width="250px" ToolTip="Scan Copy Of Passbook/Cheque leaf" />
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div id="div9" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Verify Document</label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:CheckBox ID="chkbankverify" runat="server" />
                                                </div>
                                            </div>
                                            <div id="div33" class="control-group hidden">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Received Hard Copy</label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:CheckBox ID="chkbankreceived" runat="server" />
                                                </div>
                                            </div>
                                            <div id="div45" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Reject</label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <asp:CheckBox ID="RejectCheckBox5" runat="server" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                                <div class="modal-footer">
                                        <asp:Button ID="Button9" class="btn btn-success" runat="server" Text="Update" OnClick="btnaccountdetails_Click" />
                                        <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                            id="Button10">
                                            <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                    </div>
                                             </div>
                                    </div>
                                </div>
                            <asp:Literal runat="server" ID="litError" Mode="PassThrough" Visible="false"></asp:Literal>
                        </div>
                    </div>
                </div>
            </div>

          </div>
    </div>
     </div>

    <%--  </ContentTemplate>
    </asp:UpdatePanel>--%>
    
  
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
</asp:Content>
