<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PayRequest.aspx.cs" Inherits="Payment_BillDesk_PayRequest" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
        <script type="module" src="https://pay.billdesk.com/jssdk/v1/dist/billdesksdk/billdesksdk.esm.js"></script>
        <script nomodule src="https://pay.billdesk.com/jssdk/v1/dist/billdesksdk.js"></script>
        <link href="https://pay.billdesk.com/jssdk/v1/dist/billdesksdk/billdesksdk.css" rel="stylesheet">

        <script src="//ajax.googleapis.com/ajax/libs/jquery/1.9.1/jquery.min.js"></script>

        <script>
            function hideSpinner() {
                document.getElementById('spinner').style.display = 'none';
            }

            function showSpinner() {
                document.getElementById('spinner').style.display = 'block';
            }

            $(document).ready(function () {
                var flow_config = {
                    merchantId: '<%=MerChantID%>',
                    bdOrderId: '<%=bdorderid%>',
                    authToken: '<%=authorization%>',
                    childWindow: true,
                    returnUrl: '<%=ReturnURL%>',
                    retryCount: 3,
                    prefs: { "payment_categories": ["card", "nb","upi"] }
                }
            
                var responseHandler = function (txn) {
                    console.log("callback received status:: ", txn.status)
                    console.log("callback received response:: ", txn.response)
                }

                var config = {
                    responseHandler: responseHandler,
                    merchantLogo: "data:image/png;base64,<%=imgG()%>",
                    flowConfig: flow_config,
                    flowType: "payments"
                }
                showSpinner();
                window.loadBillDeskSdk(config);
                hideSpinner();
            });
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div id="spinner" style="display: none;" class="mt-3 text-center">
			<div class="spinner-border" role="status" style="width: 5rem; height: 5rem;">
				<asp:Label ID="lbl1" runat="server" ForeColor="Red"></asp:Label>
			</div>
		</div>
    </form>
</body>
</html>
