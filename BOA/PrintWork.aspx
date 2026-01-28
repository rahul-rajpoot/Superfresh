<%@ Page Title="" Language="C#"   AutoEventWireup="true" CodeFile="PrintWork.aspx.cs" Inherits="BOA_PrintWork" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
  <style>
   h5 {
		 text-decoration: underline;
         font-size: 18px;
          margin: 0px;
		  font-family:cursive;
		  font-weight:500;
		  text-transform:uppercase;
	 }
	  body
	 {
		 background:#fff;
		 
		 color:#000;
		 font-family:Calibri;
	 }
  </style>
</head>
<body>
    <form id="form1" runat="server">
	 
    <table style="width:100%; ">

   <tr>
   <td style="width:50%; text-align:left; vertical-align:top">
   <%-- <img src="" width="250" style="border-radius:5px" alt="" />--%>
       <img src="img/logo.png" width="250" style="border-radius:5px" alt="" />
	<br>
	  <br/>
	 <h5> <asp:Label ID="Label1" runat="server"  ></asp:Label></h5>  
   </td>
   <td style="width:50%;text-align:left; border:1px solid #000; padding:10px ">
       <div>
           <p>
               <span id="com_name">
                   <asp:label id="lblname" runat="server"></asp:label>
               </span>
               <br />
               <span id="com_address">
                   <asp:label id="lbladdress" runat="server"></asp:label>
               </span><span id="InvoiceNo"></span>
               <span id="P_Landmark">
                   <asp:label id="lbllandmark" runat="server"></asp:label>
               </span>
               <br />
               <span id="P_City">
                   <asp:label id="lblcity" runat="server"></asp:label>
               </span>, <span id="P_State">
                   <asp:label id="lblstate" runat="server"></asp:label>
               </span>
               Pin- <span id="P_Pincode">
                   <asp:label id="lblpincode" runat="server"></asp:label>
               </span>
               
               <br />
               Mob: <asp:label id="P_Mobile" runat="server" text="Label"></asp:label>
               <br />
               <strong>Tel:
                   <asp:label id="com_phone" runat="server" text="Label"></asp:label>
               </strong>
           </p>
       </div>
                                </td>
   </tr>
   </table>
   
    </form>
</body>
</html>

              

 

