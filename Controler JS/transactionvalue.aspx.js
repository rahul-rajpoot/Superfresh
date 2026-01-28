
//________________________________________________Document Ready _________________________________
var ADID = '<%= Session["MaxReg"] %>';

jQuery(document).ready(function () {
    // Query String Values Get
    wtype = getUrlVars()["id"];
    GetDetailsRequestedMember(ADID, '', '', wtype, '');    
});

//________________________________________________Get Member Details, Kit Details and Payments Details of Requested User _________________________________


function GetDetailsRequestedMember(RequestID, fromdate, todate, wallettype, transactintype) {
    $.ajax({
        type: "POST",
        url: "../boa/getData.asmx/TransactionBalance",
        data: "{ RequestID:'" + RequestID + "' , fromdate:'" + fromdate + "', todate:'" + todate + "' ,  transactintype:'" + transactintype + "', wallettype:'" + wallettype + "'  }",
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

function getUrlVars() {
    var vars = [], hash;
    var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
    for (var i = 0; i < hashes.length; i++) {
        hash = hashes[i].split('=');
        vars.push(hash[0]);
        vars[hash[0]] = hash[1];
    }
    return vars;
}

//________________________________________________Bind Label  _________________________________

function FillData(Result) {
  
    var jsonData = Result.d;
    if (jsonData.length > 0) {
      
        for (var iCount = 0; iCount < jsonData.length; iCount++) {
            //     




            document.getElementById('lbllabel').innerHTML = jsonData[0].name;
           document.getElementById('lblcredit').innerHTML = jsonData[0].price;
           document.getElementById('lbldebit').innerHTML = jsonData[0].amount;
           document.getElementById('lblnetbalance').innerHTML = jsonData[0].noepin;

            

                       

                      

          

           

        }
    }
    else {
        $('#errorDiv').html("No Record Found.");
        $('#errorDiv').addClass("alert alert-error");
        $('#errorDiv').show();

    }

}


//  ____________________________________________Submit [SellEVoucher] _______________________________________



function SellRequestedEvoucher() {
    $.ajax({
        type: "POST",
        url: "getData.asmx/SellRequestedEpin",
        data: "{ RequestedID:'" + RequestedID + "'  }",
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
            $('#errorDiv').html("Requested Card Not Transfer Successfully ..!! ");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
            break;
        case "1":
           
            $('#errorDiv').html("Requested Card Transfer Successfully..");
            $('#errorDiv').addClass("alert alert-success");
            $('#errorDiv').show();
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
        window.location.assign("CardRequest.aspx")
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


function searchacddae() {
    var transtype='' ;
    if ($("#ddltransaction").val() == '-1') {
        transtype = '';
    }
    else {
        transtype = $("#ddltransaction").val();
    }
   

    GetDetailsRequestedMember(ADID, $("#datepicker").val(), $("#datepicker1").val(), $("#ddlwallet").val(), transtype);

     
   

}



function Cancel() {
    window.location.assign("CardRequest.aspx");
}

        