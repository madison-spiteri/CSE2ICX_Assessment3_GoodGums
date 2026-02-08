<%@ Page Language="C#" AutoEventWireup="true" CodeFile="invoice.aspx.cs" Inherits="invoice" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <link runat="server" href="~/Styles/styles.css" rel="stylesheet" />
    <link runat="server" rel="stylesheet" href="//fonts.googleapis.com/css?family=Open+Sans" />
    
    <title>Invoice | Good Gums</title>
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100%;
            height: 100%;
            width: 100%;
            margin: 0px;
            background: linear-gradient(to top left, #ebebeb 50%, #fff 50%) no-repeat; 
            background-size: cover; 
        }
    </style>
</head>
<body>
    <header class="header">
        <a href="index.aspx">
            <img class="logo" src="images/GoodGums-logo.png" alt="GoodGums logo" />
        </a>
        
        <h2>Prepare a Customer Invoice</h2>
    </header>
    <%--navigation bar--%>
    <div class="navdiv" id="navinvoice">
        <nav>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/index.aspx" Text="Home"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/add.aspx" Text="Add Order"></asp:HyperLink>
            <asp:HyperLink CssClass="currentpage" runat="server" NavigateUrl="#" Text="Invoice"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/stocktake.aspx" Text="Stocktake"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/chart.aspx" Text="Chart"></asp:HyperLink>
        </nav>
    </div>
    <main> 
       
        <div id="invwandererdiv">
            <asp:Image ID="invwanderer" runat="server" ImageUrl="~/images/Plants/Hardenbergia%20violacea/shutterstock_1791808445_1.jpg" />
        </div>

        <form id="frmInvoice" runat="server">
        
            <table id="tblInvoice">
                <thead>
                    <tr>
                        <th >
                            <asp:Label ID="lblFullName" runat="server" Text="Full name of customer: " CssClass="label"></asp:Label><br />    
                        </th>
                        <th colspan="2">
                            <asp:TextBox ID="txtFullName" runat="server" MaxLength="50" placeholder="e.g. John Smith"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvInvName" runat="server" Text="*" ErrorMessage="Please enter full name." CssClass="rfv" ControlToValidate="txtFullName"></asp:RequiredFieldValidator>
                        </th>
                    </tr>
                </thead>
                <tbody>
                    <tr class="trlabel">
                        <td >
                            
                            <asp:Label ID="lblItemName" runat="server" Text="Item Name: " CssClass="label"></asp:Label>
                        </td>
                        <td >
                            <asp:Label ID="lblQuantity" runat="server" Text="Quantity: " CssClass="label"></asp:Label>
                        </td>
                        <td >
                            <asp:Label ID="lblUnitPrice" runat="server" Text="Unit Price: " CssClass="label"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Item Name:"></asp:Label>
                            
                            <asp:TextBox ID="txtItem1" runat="server" CssClass="txtInvItem" MaxLength="100" placeholder="e.g. Rusty Gum"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvInvItemName1" runat="server" Text="*" ErrorMessage="Please select an item name for Item 1." CssClass="rfv" ControlToValidate="txtItem1"></asp:RequiredFieldValidator>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Quantity:"></asp:Label>
                            
                            <asp:TextBox ID="txtQuantity1" runat="server" CssClass="txtQty"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvQty" runat="server" Text="*" ErrorMessage="Please enter a valid quantity for minimum Item 1." CssClass="rfv" ControlToValidate="txtQuantity1"></asp:RequiredFieldValidator>

                            <asp:RangeValidator ID="rvQty1" runat="server" Display="None" MaximumValue="100" MinimumValue="0" Type="Integer" ControlToValidate="txtQuantity1" ErrorMessage="Quantities must be between 0 and 100."></asp:RangeValidator>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Unit Price:"></asp:Label>

                            <asp:TextBox ID="txtUnitPrice1" runat="server" CssClass="txtUnitPrice" textmode="Number" max="1000.00" min="0.00"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" Text="*" ErrorMessage="Please enter a valid unit price for minimum Item 1." CssClass="rfv" ControlToValidate="txtUnitPrice1"></asp:RequiredFieldValidator>
                            <asp:RangeValidator ID="rvUnitPrice1" runat="server" Display="None" MaximumValue="1000.00" MinimumValue="0.00" Type="Double" ControlToValidate="txtUnitPrice1" ErrorMessage="All unit prices must be between $0 and $1000."></asp:RangeValidator>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Item Name:"></asp:Label>
                            
                            <asp:TextBox ID="txtItem2" runat="server" CssClass="txtInvItem" MaxLength="100"></asp:TextBox>
                        
                        </td>
                        <td class="tdqty">

                            <asp:Label runat="server" CssClass="lblhidden" Text="Quantity:"></asp:Label>

                            <asp:TextBox ID="txtQuantity2" runat="server" CssClass="txtQty" TextMode="Number" min="0" max="100"></asp:TextBox>
                            <asp:RangeValidator ID="rvQty2" runat="server" Display="None" MaximumValue="1000" MinimumValue="0" Type="Integer" ControlToValidate="txtQuantity2" ErrorMessage="Quantities must be between 0 and 100."></asp:RangeValidator>
                        </td>
                        <td >
                            <asp:Label runat="server" CssClass="lblhidden" Text="Unit Price:"></asp:Label>

                            <asp:TextBox ID="txtUnitPrice2" runat="server" CssClass="txtUnitPrice"></asp:TextBox>
                
                            <asp:RangeValidator ID="rvInvUnitPrice2" runat="server" Display="None" MaximumValue="1000.00" MinimumValue="0.00" Type="Double" ControlToValidate="txtUnitPrice2" ErrorMessage="All unit prices must be between $0 and $1000."></asp:RangeValidator>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Item:"></asp:Label>

                            <asp:TextBox ID="txtItem3" runat="server" CssClass="txtInvItem" MaxLength="100"></asp:TextBox>
                        </td>
                        <td >
                            <asp:Label runat="server" CssClass="lblhidden" Text="Quantity:"></asp:Label>

                            <asp:TextBox ID="txtQuantity3" runat="server" CssClass="txtQty" TextMode="Number" min="0" max="100"></asp:TextBox>
                            <asp:RangeValidator ID="rvQty3" runat="server" Display="None" MaximumValue="1000" MinimumValue="0" Type="Integer" ControlToValidate="txtQuantity3" ErrorMessage="Quantities must be between 0 and 100."></asp:RangeValidator>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Unit Price:"></asp:Label>

                            <asp:TextBox ID="txtUnitPrice3" runat="server" CssClass="txtUnitPrice"></asp:TextBox>
                            <asp:RangeValidator ID="rvUnitPrice3" runat="server" Display="None" MaximumValue="1000.00" MinimumValue="0.00" Type="Double" ControlToValidate="txtUnitPrice3" ErrorMessage="All unit prices must be between $0 and $1000."></asp:RangeValidator>
                        </td>
                    </tr>
                </tbody>
            </table>


            <div>
                <asp:Button ID="btnInvSubmit" runat="server" Text="Submit" OnClick="btnInvSubmit_Click" />
            </div>
            <div>
                <asp:ValidationSummary ID="vsInvSummary" runat="server" HeaderText="Please see the below errors:" />
            </div>

        </form>
        
 
    </main>
    <footer class="footer">
        <span class="copyright"> &copy; Good Gums Pty Ltd 2021</span>
    </footer>
</body>
</html>
