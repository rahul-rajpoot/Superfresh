<%@ Control Language="C#" AutoEventWireup="true" CodeFile="TransactionDetail.ascx.cs"
    Inherits="BOM_UserControl_TransactionDetail" %>
<%--<script type="text/javascript">
    function Isnumeric(txt) {
        var validcahr = /^[0-9]+$/;
        if (txt.match(validcahr)) {
            return true;
        }
        else {
            return false;
        }
    }
    function validate() {
        if (document.getElementById("<%=txtvalue.ClientID %>").value == "") {
            alert("Enter Topup Value");
            document.getElementById("<%=txtvalue.ClientID %>").focus();
            return false;
        }
        if (!Isnumeric(document.getElementById("<%=txtvalue.ClientID %>").value)) {
            alert("Enter Correct Topup Value");
            document.getElementById("<%=txtvalue.ClientID %>").focus();
            return false;
        }
        if (document.getElementById("<%=txtvalue.ClientID %>").value == 0) {
            alert("Enter Topup Value ");
            document.getElementById("<%=txtvalue.ClientID %>").focus();
            return false;
        }
        return true;
    }
</script>--%>
<style>
    .form-horizontal .control-label
    {
    }
    .form-horizontal .controls
    {
    }
</style>
<div id="TbBoard" runat="server">
    <div class="row-fluid">
        <div class="span12">
            <div class="widget">
                <div class="widget-body" style="max-height: 20px; padding:0px!important">
                    <div class="row-fluid">
                        <table style="font-size: 9pt; width: 100%;" cellpadding="0" cellspacing="0">
                            <tr>
                                <td style="text-align: left; width: 7%; border-right: 1px solid black; background:#dfdfdf; padding-left:10px ">
                                    <strong style="color: #C33B34;"><i class="fa fa-flag"></i> Status</strong>
                                </td>
                                <td style="text-align: center;">
                                    <strong>C/F:</strong>
                                    <label id="lbllabel" style="width: 20px; display: inline; font-size: 9pt;">
                                        0.00</label>
                                </td>
                                <td style="text-align: center;">
                                    <strong>Credit:</strong>
                                    <label style="width: 40px; display: inline; font-size: 9pt;" id="lblcredit">
                                        0.00</label>
                                </td>
                                <td style="text-align: center;">
                                    <strong>Debit:</strong>
                                    <label id="lbldebit" style="width: 40px; display: inline; font-size: 9pt;">
                                    </label>
                                </td>
                                <td style="text-align: center;">
                                    <strong>Net Balance: </strong>
                                    <label id="lblnetbalance" style="width: 40px; display: inline; font-size: 9pt;">
                                    </label>
                                </td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
