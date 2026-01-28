<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="OfferImg.aspx.cs" Inherits="BOA_OfferImg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <script src="d_newdhr/js/bootstrap.min.js"></script>

    <script type="text/javascript">
        jQuery(document).ready(function () {

            bindofferimage();

        });
        function actionfunction(P) {
            debugger;
            $.ajax({
                type: "POST",
                url: "OfferImage.aspx/updatestatus",
                data: "{idd:'" + P + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Imgbindaction,
                error: function (xhr, status, error) {
                }
            });
        }
        function Imgbindaction(msg) {
            debugger;
            var table = '';
            var jsonData = msg.d;
            if (jsonData == 1) {

            }
        }

        function actiondelete(Q) {
            $.ajax({
                type: "POST",
                url: "OfferImage.aspx/actiondelete",
                data: "{idd:'" + Q + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Imgbindaction,
                error: function (xhr, status, error) {
                }
            });
        }

        function bindofferimage() {
            $.ajax({
                type: "POST",
                url: "OfferImage.aspx/bindimg",
                data: "{}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductImg,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindProductImg(msg) {
            debugger;
            var table = '';
            var jsonData = msg.d;
            var DisabledText = ''
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Imgname + '</td>';
                row += '<td class="hidden-phone"><span> <img src=' + jsonData[iCount].Imgurl + ' style="Height:40px; width:40px;" /> </span></td>';
                row += '<td>' + jsonData[iCount].Types + '</td>';
                row += '<td>' + jsonData[iCount].Active + '</td>';
                row += '<td class="hidden-phone"><button class="btn btn-success"id="txtbal' + jsonData[iCount].Imgid + '" onclick="actionfunction(' + jsonData[iCount].Imgid + ');">' + jsonData[iCount].btnActive + '</button></td>';
                row += '<td class="hidden-phone"><button class="btn btn-danger" id="txtbal' + jsonData[iCount].Imgid + '" onclick="actiondelete(' + jsonData[iCount].Imgid + ');">Delete</button></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html('');
            // $('#example').DataTable().val(table);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

        <div class="main-content">
         <div class="breadcrumbs">
    <ul>
      <li><a href="Default.aspx" title="">Dashboard</a></li>
        <li><a href="#" title="">Masters</a></li>
      <li><a href="#" title="">Offer Popup</a></li>
    </ul>
  </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Pop-up</h2>
                        <span>Manage your popup image</span>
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
          <div class="row">
		<div class="col-md-12">
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                    <!-- BEGIN PAGE HEADER-->
                    
                 
                                <div class="inbox-action mainheading">
                                    <h4>
                                        <i class="fa fa-filter"></i> Manage Pop-up</h4>
                                </div>



                                <div class="mesages-lists" id="ManageProductBox">
                                    <asp:Label ID="lblmsg" runat="server" Style="padding-left: 14px;"></asp:Label>
                                    <div id="searchDir" class="stepsForm sf-theme-red">

                                    <div class="ng-pristine ng-valid">
                                        <div class="row">
                                        <div class="col-sm-6">
                                            <label class="">
                                                Image Name :</label>
                                            <div class="sf_columns">
                                                <div class="input-prepend input-append">
                                                    <asp:TextBox ID="txtimgname" runat="server"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-sm-6">
                                            <label class="">
                                                Image Upload :</label>
                                            <div class="sf_columns">
                                                <div class="input-prepend input-append">
                                                    <asp:FileUpload ID="FileUpload1" runat="server" />

                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-sm-4">
                                            <label class="">Select :</label>
                                            <div class="sf-radio">

                                               <label> <asp:RadioButton ID="rbthome" runat="server" GroupName="i" Checked="true" /><span></span>
                                                <asp:Label ID="lbln" runat="server" Text="Home"></asp:Label> </label>
                                                <label><asp:RadioButton ID="rbtmember" runat="server" GroupName="i" /><span></span>
                                                <asp:Label ID="Label1" runat="server" Text="Member"></asp:Label> </label>
                                                <label><asp:RadioButton ID="rblBoth" runat="server" GroupName="i" /><span></span>
                                                <asp:Label ID="Label2" runat="server" Text="Both"></asp:Label> </label>
                                                <p></p>

                                            </div>
                                        </div>




                                        
                                            </div>

                                        <div class="col-sm-12  textbuttondiv text-center">
                                                    <asp:Button ID="btnUpload" Text="Upload" runat="server" OnClick="btnUpload_Click" CssClass="btn btn-success" />
                                               
                                        </div>
                                    </div>
                                    
                                    </div>
                                </div>
                         





  </div>
                        </div>


                    </div>
  </div>

            <style>
               .textbuttondiv input {
    width: auto;
    line-height: 0;
    padding: 15px 30px !important;
    height: auto;
    border-radius: 5px;
        margin: 0px;
}
            </style>










             <div class="row">
		<div class="col-md-12">
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                <div class="inbox-action mainheading">
                                    <h4>
                                        <i class="fa fa-list"></i> Image List
                                    </h4>

                                </div>
                            <div class="mesages-lists">
								
								
                            
                            <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                            <div class="table-responsive"  id="printT">

                                    <table class="table table-bordered table-hover" style="width: 100%" id="example">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th style="width: 5%">#
                                                </th>
                                                <th style="width: 10%">Image Name
                                                </th>
                                                <th style="width: 10%">Image
                                                </th>
                                                <th style="width: 10%">Side
                                                </th>
                                                <th style="width: 10%">Status
                                                </th>
                                                <th style="width: 10%">Action 
                                                </th>
                                                <th style="width: 10%">Delete 
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="repMsg">
                                        </tbody>
                                    </table>

                                </div>


                            </div>
                       
                    </div>



                </div> </div>  </div>
                        </div>
                    </div>



                </div> </div>
                        </div>
                    </div>



                </div>
           
        </div>    </div>
           
        </div>


    </div>

</asp:Content>

