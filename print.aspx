<%@ Page Language="C#" AutoEventWireup="true" CodeFile="print.aspx.cs" Inherits="print" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    
    <link runat="server" href="~/Styles/styles.css" rel="stylesheet" />
    <link runat="server" rel="stylesheet" type="text/css" href="//fonts.googleapis.com/css?family=Open+Sans" />
    
    <title>Your Invoice | Good Gums</title>
    <style type="text/css">
        .auto-style1 {
            height: 38px;
        }
    </style>
</head>
<body>

    <div id="divprint">
        <header>
            <div>
                <h2>Your Invoice</h2>
            </div>
            <img id="logoprint" src="images/GoodGums-logo.png" alt="GoodGums logo" />
        </header>

        <main>

            <form id="frmPrint" runat="server">
                <div>
                    <h4>GoodGums Pty Ltd</h4>
                    <address>9 Pampas St, <br />North Melbourne VIC 3051</address>
                </div>
                <div>
                    <asp:Label ID="invDate" runat="server" Text="Invoice Date: " CssClass="label"></asp:Label>
                </div>
                <div>
                    <asp:Label ID="invPoNo" runat="server" Text="PO Number: " CssClass="label"></asp:Label>
                </div>
                <div>
                    <asp:Label ID="invCusName" runat="server" Text="Bill to: " CssClass="label" Width="400px"></asp:Label>
                </div>
                <div></div>
                 <table id="tblPrint" width="60%";>
                     <thead>
                         <tr class="trprint">
                             <th class="tditem">
                                 <asp:Label ID="invLblItemName" runat="server" Text="Item:" CssClass="itemlabel"></asp:Label>
                             </th>
                             <th width="20%">
                                 <asp:Label ID="invLblUnitPrice" runat="server" Text="Unit Price:" CssClass="shrinklabel"></asp:Label>
                             </th>
                             <th width="20%">
                                 <asp:Label ID="invLblQuantity" runat="server" Text="Quantity:" CssClass="shrinklabel"></asp:Label>
                             </th>
                             <th max-width="10px">
                                 <asp:Label ID="invLblSubtotal" runat="server" Text="Subtotal:" CssClass="shrinklabel"></asp:Label>
                             </th>
                         </tr>
                     </thead>
                     <tbody>
                        <tr>
                            <td class="tditem">
                                <asp:Label ID="invItem1" runat="server" cssClass="itemlabel"></asp:Label>
                            </td>
                 
                            <td class="tdprice">
                                <asp:Label ID="invUnitPrice1" runat="server" CssClass="shrinklabel"></asp:Label>
                            </td>

                            <td class="tdprice">
                                <asp:Label ID="invQuantity1" runat="server" CssClass="shrinklabel"></asp:Label>
                            </td>

                            <td >
                                <asp:Label ID="invSubtotal1" runat="server" CssClass="shrinklabel"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td class="tditem">
                                <asp:Label ID="invItem2" runat="server" CssClass="itemlabel"></asp:Label>
                            </td>
                            <td class="tdprice">
                                <asp:Label ID="invUnitPrice2" runat="server" CssClass="shrinklabel" ></asp:Label>
                            </td>
                            <td class="tdprice">
                                <asp:Label ID="invQuantity2" runat="server" CssClass="shrinklabel"></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="invSubtotal2" runat="server" CssClass="shrinklabel" ></asp:Label>
                            </td>
                        </tr>
                         <tr>
                             <td class="tditem">
                                 <asp:Label ID="invItem3" runat="server" CssClass="itemlabel"></asp:Label>
                             </td>
                             <td class="tdprice">
                                 <asp:Label ID="invUnitPrice3" runat="server" CssClass="shrinklabel" Width="117px" ></asp:Label>
                             </td>
                             <td class="tdprice"> 
                                 <asp:Label ID="invQuantity3" runat="server" CssClass="shrinklabel"></asp:Label>
                             </td>
                             <td >
                                 <asp:Label ID="invSubtotal3" runat="server" CssClass="shrinklabel" ></asp:Label>
                             </td>
                         </tr>
                     </tbody>
                     <tfoot>
                         <tr>
                             <td colspan="3">
                                 <asp:Label ID="invLblExTotal" runat="server" Text="Total ex. GST: " CssClass="total" Width="548px"></asp:Label>
                             </td>
                             <td>
                                 <asp:Label ID="invExTotal" runat="server" CssClass="shrinklabel" ></asp:Label>
                             </td>
                         </tr>
                         <tr>
                             <td colspan="3">
                                <asp:Label ID="invLblTotal" runat="server" Text="Total incl. GST: " CssClass="total" Width="550px" ></asp:Label>
                             </td>
                             <td>
                                 <asp:Label ID="invTotal" runat="server" CssClass="shrinklabel"></asp:Label>
                             </td>
                         </tr>
                     </tfoot>
                 </table>
                <div>
                    <asp:Label ID="invTerms" runat="server" Text="Terms: </br> Please remit within 14 days of issue."></asp:Label>
                </div>
                <div>
                    <asp:Label ID="invDueDate" runat="server" Text="Due Date: " ></asp:Label>
                </div>
            </form>
        </main>
        <footer>
            
        </footer>
   </div>
    <a runat="server" id="backtohome" class="hyperlink" href="index.aspx">Back to Home</a> 
</body>
</html>
