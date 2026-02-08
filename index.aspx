<%@ Page Language="C#" AutoEventWireup="true" CodeFile="index.aspx.cs" Inherits="index" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    
    
    <link runat="server" rel="stylesheet" type="text/css" href="//fonts.googleapis.com/css?family=Open+Sans" />
    <link runat="server" href="~/Styles/styles.css" rel="stylesheet" />
    
    <title>Home | Good Gums</title>
    <%--Some inline styling as it would not respond to external styling--%>

</head>
<body class="body">
    <header class="header">
            <img class="logo" src="images/GoodGums-logo.png" alt="GoodGums logo" />
        <h2>Home</h2>
    </header>

    <%--navigation bar--%>
    <div class="navdiv" id="navhome">
        <nav>
            <asp:HyperLink CssClass="currentpage" runat="server" NavigateUrl="#" Text="Home"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/add.aspx" Text="Add Order"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/invoice.aspx" Text="Invoice"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/stocktake.aspx" Text="Stocktake"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/chart.aspx" Text="Chart"></asp:HyperLink>
        </nav>
    </div>
    <main>
        <%--GridView Control for Orders--%>
        <form id="frmIndex" runat="server">
            <div>
                <asp:GridView ID="GridViewOrders" CellPadding="4" AutoGenerateColumns="false" runat="server">
                    <Columns>
                        <asp:BoundField DataField="id" HeaderText="ID: " />
                        <asp:BoundField DataField="fullName" HeaderText="Full Name: " />
                        <asp:BoundField DataField="emailAddress" HeaderText="Email Address: " />
                        <asp:BoundField DataField="productName" HeaderText="Product Name: " />
                        <asp:BoundField DataField="unitPrice" HeaderText="Unit Price: " />
                        <asp:BoundField DataField="quantity" HeaderText="Quantity: " />
                    </Columns>
                </asp:GridView>
            </div>
            <div>
                <asp:Label ID="largeOrders" runat="server" CssClass="label" Text="Large Orders: " ></asp:Label>
            </div>
        </form>
    </main>
        <div id="indexgumdiv">
            <asp:Image runat="server" ID="indexgum" ImageUrl="~/images/Plants/Angophora%20costata/shutterstock_1415738750_1.jpg" AlternateText="Rusty Gum" />
        </div>
        <div id="indexfloweringgumdiv">
            <asp:Image runat="server" ID="indexfloweringgum" ImageUrl="~/images/Plants/Corymbia%20ficifolia/shutterstock_1308004495_1.jpg" AlternateText="Red Flowering Gum" />
        </div>
        <div id="indexpawdiv">
            <asp:Image runat="server" ID="indexpaw" ImageUrl="~/images/Plants/Anigozanthos%20flavidus/shutterstock_390107410_1.jpg" AlternateText="Tall Kangaroo Paw" />
        </div>
        

    <footer class="footer">
        <span class="copyright"> &copy; Good Gums Pty Ltd 2021</span>
    </footer>
</body>
</html>
