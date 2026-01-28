
//________________________________________________Document Ready _________________________________

jQuery(document).ready(function () {
    
    // Query String Values Get
    params = getParams();
    RequestedID = unescape(params["RequestedID"]);
    GetDetailsRequestedMember(RequestedID);
    // Hide Query String 
    var uri = window.location.toString();
    if (uri.indexOf("?") > 0) {
        var clean_uri = uri.substring(0, uri.indexOf("?"));
        window.history.replaceState({}, document.title, clean_uri);
    }
    
    // End
});

//________________________________________________Get Member Details, Kit Details and Payments Details of Requested User _________________________________


function GetDetailsRequestedMember(RequestID) {
    $.ajax({
        type: "POST",
        url: "getData.asmx/ReqMemberDetails",
        data: "{ RequestID:'" + RequestID + "'  }",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: BindRequestedMemberDetail,
        error: function (xhr, status, error) {
            $('#errorDiv').html("There is some technical problem please try again later. !!");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
        }

    });
}

function BindRequestedMemberDetail(Result) {
    FillData(Result);
}



//________________________________________________Bind Label  _________________________________

function FillData(Result) {
    
    var jsonData = Result.d;
    if (jsonData.length > 0) {

        for (var iCount = 0; iCount < jsonData.length; iCount++) {


            var name = document.getElementById("name");
            name.value = jsonData[0].name;

            var txtLocation = document.getElementById("txtLocation");
            txtLocation.value = jsonData[0].name;

            var txtProvince = document.getElementById("txtProvince");
            txtProvince.value = jsonData[0].name;

            var txtAddress = document.getElementById("txtAddress");
            txtAddress.value = jsonData[0].txtAddress;

            var name = document.getElementById("selPayMode");
            name.value = jsonData[0].paymentmode;


            var txtDate = document.getElementById("txtDate");
            txtDate.value = jsonData[0].paydate;

            var txtRef = document.getElementById("txtRef");
            txtRef.value = jsonData[0].reference;

            var price = document.getElementById("txtPrice");
            price.value = jsonData[0].price;

            var noepin = document.getElementById("txtNoOfEpin");
            noepin.value = jsonData[0].noepin;

            var amount = document.getElementById("txtAmount");
            amount.value = jsonData[0].amount;

            var disc = document.getElementById("txtdisc");
            disc.value = jsonData[0].disc;

            var bankdetail = document.getElementById("txtBank");
            bankdetail.value = jsonData[0].bankdetail;

            var kit = document.getElementById("kit");
            kit.value = jsonData[0].kit;

            var txtUserName = document.getElementById("txtUserName");
            txtUserName.value = jsonData[0].username;

            var txtAddress = document.getElementById("txtAddress");
            txtAddress.value = jsonData[0].address;

            var txtLocation = document.getElementById("txtLocation");
            txtLocation.value = jsonData[0].city;
            var vatrate = document.getElementById("Text1");
            vatrate.value = jsonData[0].vatrate;
            var vatamount = document.getElementById("Text2");
            vatamount.value = jsonData[0].vatamt;
            var shiprate = document.getElementById("Text3");
            shiprate.value = jsonData[0].shipcharge;
            var shipamount = document.getElementById("Text4");
            shipamount.value = jsonData[0].shipamt;
            var linkto = document.getElementById("Text5");
            linkto.value = jsonData[0].linkto;
            if (jsonData[0].sponsorname == "GBP") {
                var gbp = document.getElementById("Text7");
                gbp.value = jsonData[0].sponsorname;

            }
            else {
                gbp.value = "%";
            }
            
            $('#errorDiv').hide();

        }
    }
    else {
        $('#errorDiv').html("No Record Found.");
        $('#errorDiv').addClass("alert alert-error");
        $('#errorDiv').show();

    }

}


//  ____________________________________________Submit [SellEVoucher] _______________________________________



function SellRequestedEvoucher(requestedID, noofpin, netamount, vatamt, shipamt, linkto, shiprate, vatrate, Discount) {
    $.ajax({
        type: "POST",
        url: "getData.asmx/SellRequestedEpin",
        data: "{ RequestedID:'" + RequestedID + "',noofpin:'" + noofpin + "',netamount:'" + netamount + "',vatamount:'" + vatamt + "',shipamt:'" + shipamt + "',linkto:'" + linkto + "',shiprate:'" + shiprate + "',vatrate:'" + vatrate + "', Discount: '"+Discount+"'  }",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: ResultSuccess,
        error: function (xhr, status, error) {
            $('#errorDiv').html("There is some technical problem please try again later.!!");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
        }

    });
}

function ResultSuccess(response) {
    switch (response.d) {
        case "0":
            $('#errorDiv').html("Code not transferred.");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
            break;
        case "1":
           
            $('#errorDiv').html("Code transferred successfully");
            $('#errorDiv').addClass("alert alert-success");
            $('#errorDiv').show();
            break;
        case "2":
            $('#errorDiv').html("Code outoff stock");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
            break;
        case "3":
            $('#errorDiv').html("Invalid RequestID .");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
            break;
        case "6":
            $('#errorDiv').html("Request Already Approved !!");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
            break;
        case "error":
            $('#errorDiv').html("There is some technical problem please try again later.!!");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
            break;
    }
    function TransferSubmit() {
        window.location.assign("")
    }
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
        }
    }
    else {
        window.location.assign("requested_voucher.aspx");
    }

    return params;

}

//________________________________________________Cancel   _________________________________

function validate() {

    if (jQuery('a').has("button")) {  // it return the no. of img tag within a
        var value = $('#selPayMode').val();
          var nomofepin = $('#txtNoOfEpin').val();

          if (value == '-1') {
              $('#errorDiv').html("Select Payment Mode!!");
              $('#errorDiv').addClass("alert alert-error");
              $('#errorDiv').show();
              return false;
          }
          else if (nomofepin == 0 || nomofepin == '') {
              $('#errorDiv').html(" Enter Card Number !!");
              $('#errorDiv').addClass("alert alert-error");
              $('#errorDiv').show();
              return false;

          }
          else {
              jQuery('a').has("button").prop('href', '#myModal2');
           }
    }
  }
  function getupdatedata() {
      SellRequestedEvoucher(RequestedID, $("#txtNoOfEpin").val(), $("#txtAmount").val(), $("#Text2").val(), $("#Text4").val(), $("#Text5").val(), $("#Text3").val(), $("#Text1").val());
  }
   

function Reject() {
    $.ajax({
        type: "POST",
        url: "getData.asmx/RejectRequestedEpin",
        data: "{ RequestedID:'" + RequestedID + "'}",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: ResultReject,
        error: function (xhr, status, error) {
            $('#errorDiv').html("There is some technical problem please try again later.!!");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
        }

    });
}
    function ResultReject(response) {
        switch (response.d) {
            case "1":
                 $('#errorDiv').html("Request successfully rejected.");
                $('#errorDiv').addClass("alert alert-success");
                $('#errorDiv').show();
                window.location.assign("requested_voucher.aspx");
                break;
            case "2":
                $('#errorDiv').html("Card Is Out Of Stock !!");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                break;
            case "3":
                $('#errorDiv').html("Invalid RequestID .");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                break;
            case "6":
                $('#errorDiv').html("Request Already Approved !!");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                break;
            case "error":
                $('#errorDiv').html("There is some technical problem please try again later.!!");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                break;
        }
    }
    

function Cancel() {
    window.location.assign("CardRequest.aspx");
}

        