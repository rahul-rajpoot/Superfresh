 
 
     //________________________________________________Document Ready _________________________________


jQuery(document).ready(function () {
    
         GetRequestedEvoucher('', '');
 
     });


     //_______________________________________________ Get All Requested Evouhcher  _________________________________________

     function GetRequestedEvoucher(  datefrom, dateto ) {

         $.ajax({
             type: "POST",
             url: "getData.asmx/RequestedEvoucher",
             data: "{ Datefrom:'" + datefrom + "', Dateto : '" + dateto + "' }",
             contentType: "application/json; charset=utf-8",
             dataType: "json",
             success: BindRequestedEvoucher,
             error: function (xhr, status, error) {
                 alert(xhr.statusText);
             }

         });
     }
     function BindRequestedEvoucher(msg) {
         
         var table = '';
         var jsonData = msg.d;

         for (var iCount = 0; iCount < jsonData.length; iCount++) {
             var row = '<tr>';
             row += '<td>' + (iCount + 1) + '</td>';
             row += '<td class="hidden-phone">' + jsonData[iCount].RequestedCode + ' </td>';
             row += '<td>' + jsonData[iCount].Username + '</td>';
             row += '<td>' + jsonData[iCount].Name + '</td>';
             row += '<td> <a href="SellRequestedEpin.aspx?RequestedID=' + jsonData[iCount].RequestedID + '"  >' + jsonData[iCount].Noofevoucher + '</a></td>';
             row += '<td>' + jsonData[iCount].Kittype + '</td>';
             row += '<td class="hidden-phone" >' + jsonData[iCount].Date + '</td>';
             row += '<td  class="hidden-phone"  >' + jsonData[iCount].Paymode + '</td>';
             row += '<td  class="hidden-phone"  >' + jsonData[iCount].RefNo + '</td>';
             row += '<td  class="hidden-phone"  >' + jsonData[iCount].Bank + '</td>';
             row += '<td class="hidden-phone"><a href="SellRequestedEpin.aspx?RequestedID=' + jsonData[iCount].RequestedID + '" style="text-decoration:none;"><i class="icon-exchange "></i>Transfer </a></td>';
             row += '</tr>';
             table += row;
         }
         if (jsonData.length <= 0) {
             $('html, body').animate({ scrollTop: 0 }, '0.2');
             $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> No Record Found. ");
             $('#errorDiv').addClass("alert alert-warning");
             $('#errorDiv').show();
         }
         else {
      
            $('#errorDiv').hide();
         }
         $('#repMsg').html(table);
         $('#example').dataTable().val(table);
         $('#progressdiv').html("");
     }


     //_______________________________________________ Filter On Requested Date   (Button Click) _________________________________________

     function GetRequestedEvoucherDateWise() {
         var calender = $('#form-date-range').text();
         
         $('#progressdiv').html('<img src="../img/progress_loading.GIF" alt="Please Wait.." />');
         setTimeout(function GetRequestedEvoucherDateWise() { GetRequestedEvoucher(calender, '') }, 100);
     }


     //_______________________________________________ Print _________________________________________


     function callPrint() {
         w = window.open("printwelcome.htm?name=Card Request", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
         w.moveTo(0, 0);
     }