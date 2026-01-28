<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Charge.aspx.cs" Inherits="Payment_Dikshant_Charge" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        .bg {
            background-color: #6C7BEE;
            width: 480px;
            overflow: hidden;
            margin: 0 auto;
            box-sizing: border-box;
            padding: 40px;
            font-family: 'Roboto';
            margin-top: 40px;
        }

        .card {
            background-color: white;
            width: 100%;
            float: left;
            margin-top: 40px;
            border-radius: 5px;
            box-sizing: border-box;
            padding: 80px 30px 25px 30px;
            text-align: center;
            position: relative;
            box-shadow: 0 1px 3px rgba(0,0,0,0.12), 0 1px 2px rgba(0,0,0,0.24)
        }

        .success {
            position: absolute;
            top: -50px;
            left: 145px;
            width: 100px;
            height: 100px;
            border-radius: 100%;
            background-color: #60c878;
            border: 5px solid white;
            .i

        {
            color: white;
            line-height: 100px;
            font-size: 45px;
        }

        .msg {
            text-transform: uppercase;
            color: #55585b;
            font-size: 18px;
            font-weight: 500;
            margin-bottom: 5px;
        }

        .submsg {
            color: #959a9e;
            font-size: 16px;
            font-weight: 400;
            margin-top: 0px;
        }

        .body {
            background-color: #f8f6f6;
            border-radius: 4px;
            width: 100%;
            margin-top: 30px;
            float: left;
            box-sizing: border-box;
            padding: 30px;
        }

        .avatar {
            width: 50px;
            height: 50px;
            border-radius: 100%;
            display: inline-block;
            margin-right: 10px;
            position: relative;
            top: 7px;
        }

        .recipient-info {
            display: inline-block;
        }

        .recipient {
            color: #232528;
            text-align: left;
            margin-bottom: 5px;
            font-weight: 600;
        }

        .email {
            color: #838890;
            text-align: left;
            margin-top: 0px;
        }

        .price {
            color: #232528;
            font-size: 70px;
            margin-top: 25px;
            margin-bottom: 30px;
        }

        .method {
            color: #d3cece;
            text-transform: uppercase;
            text-align: left;
            font-size: 11px;
            margin-bottom: 5px;
        }

        .payment {
            background-color: white;
            border-radius: 4px;
            width: 100%;
            height: 100px;
            box-sizing: border-box;
            display: flex;
            align-items: center;
            justify-content center;
        }

        .credit-card {
            width: 50px;
            display: inline-block;
            margin-right: 15px;
        }

        .card-details {
            display: inline-block;
            text-align: left;
        }

        .card-type {
            text-transform: uppercase;
            color: #232528;
            font-weight: 600;
            font-size: 12px;
            margin-bottom: 3px;
        }



        .tags {
            clear: both;
            padding-top: 15px;
        }

        .tag {
            text-transform: uppercase;
            background-color: #f8f6f6;
            box-sizing: border-box;
            padding: 3px 5px;
            border-radius: 3px;
            font-size: 10px;
            color: #d3cece;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="bg">

            <div class="card">

                <span class="card__success">
                    <img src="../img/paysuccess.jpg" /></span>

                <h1 class="card__msg">Payment Complete</h1>
                <h2 class="card__submsg">Thank you for your transfer</h2>

                <div class="card__body">

                    <div class="card__recipient-info">
                        <p class="card__recipient"><asp:Label ID="lblname" runat="server"></asp:Label></p>
                        <p class="card__email"><asp:Label ID="lblemail" runat="server"></asp:Label></p>
                    </div>

                    <h1 class="card__price"><span>₹ </span><asp:Label ID="lblamount" runat="server"></asp:Label></h1>


                </div>

                <div class="card__tags">
                    <span class="card__tag">Order No.</span>
                    <span class="card__tag"><asp:Label ID="lbl_paymentid" runat="server"></asp:Label></span>
                </div>
                <div class="card__tags">
                    <span class="card__tag"><a href="https://sureshchellam.com/Product.aspx">Purchase More Programs</a></span>                   
                </div>

            </div>

        </div>
    </form>
</body>
</html>
