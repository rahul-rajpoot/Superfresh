<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Payment.aspx.cs" Inherits="Payment_Dikshant_Payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.9.1/jquery.min.js"></script>
    <script type="module" src="https://uat.billdesk.com/jssdk/v1/dist/billdesksdk/billdesksdk.esm.js"></script>
    <script nomodule="" src="https://uat.billdesk.com/jssdk/v1/dist/billdesksdk.js"></script>
    <link href="https://uat.billdesk.com/jssdk/v1/dist/billdesksdk/billdesksdk.css" rel="stylesheet" />
	
</head>
<body>
     <form method="post" id="ffff">
<script
    src="https://checkout.razorpay.com/v1/checkout.js"
    data-key="rzp_live_dGoJVL2M3Qph4V"
    data-amount="<%=amt%>"
    data-name="Razorpay"
    data-description="Fund"
    data-order_id="<%=orderId%>"
    data-image="https://sureshchellam.com/image/logo.png"
    data-prefill.name="<%=name%>"
    data-prefill.email="<%=email%>"
    data-prefill.contact="<%=mobileno%>"
    data-theme.color="#F37254"
></script>
         <a class="btn btn-success" href="https://shisu.co.in/BOM/Default.aspx">Cancel</a>
 </form>



    <style>
        a.btn.btn-success {
    background: #ff0000;
    padding: 16px 25px;
    border-radius: 5px;
    text-decoration: none;
    color: #fff;
    font-size: 16px;
    text-transform: uppercase;
    font-family: sans-serif;
    font-weight: bold;
}
        input.razorpay-payment-button {
            background: blueviolet;
            color: #fff;
            border: navajowhite;
            padding: 14px 29px;
            width: 10%;
            margin: 14rem 0rem 0px 33rem;
            text-align: center;
            border-radius: 5px;
            font-size: 18px;
            text-transform: uppercase;
            font-weight: lighter;
        }

    </style>
</body>
</html>
