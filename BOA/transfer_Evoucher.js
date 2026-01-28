

//________________________________________________Document Ready _________________________________

jQuery(document).ready(function () {
  // Query String Values Get
    params = getParams();
    RequestedID = unescape(params["RequestedID"]);
    // Call Get Details Funcation
    GetDetailsRequestedMember(RequestedID);
    // Hide Query String 
    var uri = window.location.toString();
    if (uri.indexOf("?") > 0) {
        var clean_uri = uri.substring(0, uri.indexOf("?"));
        //window.history.replaceState({}, document.title, clean_uri);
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
            $('#errorDiv').html("there is some technical problem please try again later. !!");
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
   
    var username = document.getElementById("username");
    var name = document.getElementById("name");
    var designation = document.getElementById("designation");
    var dateofjoining = document.getElementById("dateofjoining");
    var susername = document.getElementById("susername");
    var sname = document.getElementById("sname");
    var kit = document.getElementById("kit");
    var noofevoucher = document.getElementById("noofevoucher");
    var price = document.getElementById("price");
    var amount = document.getElementById("amount");
    var paymentmode = document.getElementById("paymentmode");
    var reference = document.getElementById("reference");
    var paydate = document.getElementById("paydate");
    var bankdetail = document.getElementById("bankdetail");
    if (jsonData.length > 0) {
        $('#errorDiv').hide();
        for (var iCount = 0; iCount < jsonData.length; iCount++) {
            username.innerHTML = (jsonData[0].username);
            name.innerHTML = (jsonData[0].name);
            designation.innerHTML = (jsonData[0].designation);
            dateofjoining.innerHTML = (jsonData[0].doj);
            susername.innerHTML = (jsonData[0].sponsorusername);
            sname.innerHTML = (jsonData[0].sponsorname);
            kit.innerHTML = (jsonData[0].kit);
            noofevoucher.innerHTML = (jsonData[0].noepin);
            price.innerHTML = (jsonData[0].price);
            amount.innerHTML = (jsonData[0].amount);
            paymentmode.innerHTML = (jsonData[0].paymentmode);
            reference.innerHTML = (jsonData[0].reference);
            paydate.innerHTML = (jsonData[0].paydate);
            bankdetail.innerHTML = (jsonData[0].bankdetail);
        }
    }
    else {
        $('#errorDiv').html("No Record Found.");
        $('#errorDiv').addClass("alert alert-error");
        $('#errorDiv').show();
        username.innerHTML = "";
        name.innerHTML = "";
        designation.innerHTML = "";
        dateofjoining.innerHTML = "";
        susername.innerHTML = "";
        sname.innerHTML = "";
        kit.innerHTML = "";
        noofevoucher.innerHTML = "";
        price.innerHTML = "";
        amount.innerHTML = "";
        paymentmode.innerHTML = "";
        reference.innerHTML = "";
        paydate.innerHTML = "";
        bankdetail.innerHTML = "";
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
        window.location.assign("requested_voucher.aspx")
    }
    
    return params;
}
//________________________________________________Query String  _________________________________

function TransferSubmit() {
    window.location.assign("SellRequestedEpin.aspx?RequestedID=" + RequestedID)
}


