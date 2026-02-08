<%@ Page Language="C#" AutoEventWireup="true" CodeFile="add.aspx.cs" Inherits="add" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">


    <link rel="stylesheet" type="text/css" href="//fonts.googleapis.com/css?family=Open+Sans" />
    <link runat="server" href="~/Styles/styles.css" rel="stylesheet" />

    <title>Add Customer Order | Good Gums</title>

</head>
<body class="body">
    <header class="header">
         <a href="index.aspx">
            <img class="logo" src="images/GoodGums-logo.png" alt="GoodGums logo" />
        </a>
        <h2>Add Customer Order</h2>
    </header>
    <main>
        <%--navigation bar--%>
        <div class="navdiv" id="navadd">
            <nav>
                <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/index.aspx" Text="Home"></asp:HyperLink>
                <asp:HyperLink CssClass="currentpage" runat="server" NavigateUrl="#" Text="Add Order"></asp:HyperLink>
                <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/invoice.aspx" Text="Invoice"></asp:HyperLink>
                <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/stocktake.aspx" Text="Stocktake"></asp:HyperLink>
                <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/chart.aspx" Text="Chart"></asp:HyperLink>
            </nav>
        </div>
        
        
        <form id="frmAddCustomer" runat="server">
            
            <div>
                <asp:Label ID="lblResponse" runat="server" Text=""></asp:Label>
            </div>
            <div>
                <asp:Label ID="lblFullName" runat="server" Text="Full Name: " CssClass="label"></asp:Label>
                <asp:TextBox ID="txtFullName" runat="server" placeholder="e.g. John Smith" MaxLength="50"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvFullName" runat="server" Text="*" ErrorMessage="Please enter full name." CssClass="rfv" ControlToValidate="txtFullName"></asp:RequiredFieldValidator>
            </div>
            <div>
                <asp:Label ID="lblEmail" runat="server" Text="Email Address: " CssClass="label"></asp:Label>
                <asp:TextBox ID="txtEmail" runat="server" placeholder="e.g. johnsmith@domain.com" TextMode="Email"></asp:TextBox>

            </div>
            <div>
                <asp:Label ID="lblProduct" runat="server" Text="Product Name: " CssClass="label"></asp:Label>
                <asp:DropDownList ID="ddlProduct" runat="server">
                    <asp:ListItem Selected="true">Silver Princess Gum | Eucalyptus caesia</asp:ListItem>
                    <asp:ListItem>Snow Gum | Eucalyptus pauciflora</asp:ListItem>
                    <asp:ListItem>Red Flowering Gum | Corymbia ficifolia</asp:ListItem>
                    <asp:ListItem>Crimson Bottlebrush | Callistemon citrinus</asp:ListItem>
                    <asp:ListItem>Happy Wanderer | Hardenberia violacea</asp:ListItem>
                    <asp:ListItem>Poa Grass | Poa labillardierei</asp:ListItem>
                    <asp:ListItem>Golden Wattle | Acacia pycnantha</asp:ListItem>
                    <asp:ListItem>Lilly Pilly | Syzygium smithii</asp:ListItem>
                    <asp:ListItem>Canberra Bells | Correa federation bell x mannii</asp:ListItem>
                    <asp:ListItem>Grevillia Firecracker | Grevillia alpina x rosmarinifolia</asp:ListItem>
                    <asp:ListItem>Silky Oak | Grevillia robusta</asp:ListItem>
                    <asp:ListItem>Waratah | Telopea speciosissima</asp:ListItem>
                    <asp:ListItem>Rose Boronia | Boronia serrulata</asp:ListItem>
                    <asp:ListItem>Tall Kangaroo Paw | Anigozanthos</asp:ListItem>
                    <asp:ListItem>Rusty Gum | Angophora costata</asp:ListItem>
                </asp:DropDownList>
                
            </div>
            <div>
                <asp:Label ID="lblUnitPrice" runat="server" Text="Unit Price" CssClass="label"></asp:Label>
                <asp:TextBox ID="txtUnitPrice" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvUnitPrice" runat="server" Text="*" ErrorMessage="Please enter the unit price." CssClass="rfv" ControlToValidate="txtUnitPrice"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvUnitPrice" Display="None" runat="server" Type="Double" MaximumValue="1000.00" MinimumValue="0.00" ErrorMessage="Unit price must be between $0 and $1000.00." ControlToValidate="txtUnitPrice"></asp:RangeValidator>
            </div>
            <div>
                <asp:Label ID="lblQuantity" runat="server" Text="Quantity: " CssClass="label"></asp:Label>
                <asp:TextBox ID="txtQuantity" runat="server" TextMode="Number" Max="100" Min="0"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvQuantity" runat="server" Text="*" CssClass="rfv" ErrorMessage="Please enter a quantity." ControlToValidate="txtQuantity"></asp:RequiredFieldValidator>
                
            </div>
        
            <div>
                <asp:Button ID="btnAddSubmit" runat="server" Text="Submit" OnClick="btnAddSubmit_Click" />
            </div>

            <div><asp:ValidationSummary ID="rsSummary" runat="server" HeaderText="Please see the below errors: " /></div>
        </form>
        
        
        
        <div id="addoakdiv">
            <asp:Image runat="server" ID="addoak" ImageUrl="~/images/Plants/Grevillia%20robusta/shutterstock_514124533_1.jpg" AlternateText="Tall Kangaroo Paw" />
        
            <asp:Image runat="server" ID="addprincessgum" ImageUrl="~/images/Plants/Eucalyptus%20caesia/shutterstock_144993751_1.jpg" AlternateText="Princess Gum" />
            <asp:Image runat="server" ID="addwaratah" ImageUrl="~/images/Plants/Telopea%20speciosissima/shutterstock_1268838721_1.jpg" AlternateText="Tall Kangaroo Paw" />
        </div>

    </main>
    <footer class="footer">
        <span class="copyright"> &copy; Good Gums Pty Ltd 2021</span>
            
    </footer>
</body>
</html>
