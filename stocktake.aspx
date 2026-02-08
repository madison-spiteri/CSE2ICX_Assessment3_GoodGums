<%@ Page Language="C#" AutoEventWireup="true" CodeFile="stocktake.aspx.cs" Inherits="stocktake" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    
    <link runat="server" rel="stylesheet" type="text/css" href="//fonts.googleapis.com/css?family=Open+Sans" />
    <link runat="server" href="~/Styles/styles.css" rel="stylesheet" />
 

    <title>Stocktake | Good Gums</title>
</head>

<body class="body">
    <header class="header">
        <a href="index.aspx">
            <img class="logo" src="images/GoodGums-logo.png" alt="GoodGums logo" />
        </a>
        
        <h2>Stocktake</h2>
    </header>
    <%--navigation bar--%>
    <div class="navdiv" id="navstocktake">
        <nav>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/index.aspx" Text="Home"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/add.aspx" Text="Add Order"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/invoice.aspx" Text="Invoice"></asp:HyperLink>
            <asp:HyperLink CssClass="currentpage" runat="server" NavigateUrl="#" Text="Stocktake"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/chart.aspx" Text="Chart"></asp:HyperLink>
        </nav>
    </div>
    <main>
        <%--Stocktake Form--%>
        <form id="frmStocktake" runat="server">
            <table id="tblStocktake">
                <thead>
                    <tr>
                        <th colspan="5">
                            <asp:Label ID="lblReorderLevel" runat="server" Text="Reorder level: " CssClass="label"></asp:Label>
                            <asp:Button ID="btnPrevReorderNo" runat="server" Text="-" OnClick="btnPrevReorderNo_Click" />
                            <asp:TextBox ID="txtReorderLevel" runat="server" Text="10" ReadOnly="true" TextMode="Number" min="0" max="1000"></asp:TextBox>
                            <asp:Button ID="btnNextReorderNo" runat="server" Text="+" OnClick="btnNextReorderNo_Click"/>
                        </th>
                    </tr>
                     <tr class="trlabel">
                        <td>
                            <asp:Label ID="lblStockItemName" runat="server" Text="Item Name: " CssClass="label"></asp:Label>
                        </td>
                        <td>
                            <asp:Label ID="lblStockUnitPrice" runat="server" Text="Unit Price: " CssClass="label"></asp:Label>
                        </td>
                        <td>
                            <asp:Label ID="lblStockQuantity" runat="server" Text="Stock Quantity: " CssClass="label"></asp:Label>
                        </td>
                         <td>
                             <asp:Label ID="lblReorderQty" runat="server" Text="Reorder Quantity: " CssClass="label"></asp:Label>
                         </td>
                        <td>
                            <asp:Label ID="lblStockSubtotal" runat="server" Text="Subtotal: " CssClass="label"></asp:Label>  
                        </td>
                    </tr>
                 </thead>
                 <tbody>

                    <tr>
                        <td>
                           <asp:Label runat="server" CssClass="lblhidden" Text="Item Name:"></asp:Label>
                           <asp:DropDownList ID="ddlStockItem" runat="server" CssClass="ddlStock">
                                <asp:ListItem>Silver Princess Gum | Eucalyptus caesia</asp:ListItem>
                                <asp:ListItem>Snow Gum | Eucalyptus pauciflora</asp:ListItem>
                                <asp:ListItem>Red Flowering Gum | Corymbia ficifolia</asp:ListItem>
                                <asp:ListItem selected="True">Crimson Bottlebrush | Callistemon citrinus</asp:ListItem>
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
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Unit Price:"></asp:Label>
                            <asp:TextBox ID="txtStockUnitPrice" runat="server" CssClass="txtPrice" Type="Double" Text="18.50"></asp:TextBox>
                            
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Quantity:"></asp:Label>
                            <asp:TextBox ID="txtStockQty" runat="server" CssClass="txtQty" TextMode="Number" min="0" max="100" Text="10"></asp:TextBox>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Reorder Qty:"></asp:Label>
                            <asp:Label ID="txtReorder" runat="server" CssClass="label"></asp:Label>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Subtotal:"></asp:Label>
                            <asp:Label ID="txtSubtotal" runat="server" CssClass="label" ></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Item Name:"></asp:Label>
                            <asp:DropDownList ID="ddlStockItem2" runat="server" CssClass="ddlStock">
                                <asp:ListItem>Silver Princess Gum | Eucalyptus caesia</asp:ListItem>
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
                                <asp:ListItem selected="True">Waratah | Telopea speciosissima</asp:ListItem>
                                <asp:ListItem>Rose Boronia | Boronia serrulata</asp:ListItem>
                                <asp:ListItem>Tall Kangaroo Paw | Anigozanthos</asp:ListItem>
                                <asp:ListItem>Rusty Gum | Angophora costata</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Unit Price:"></asp:Label>
                            <asp:TextBox ID="txtStockUnitPrice2" runat="server" CssClass="txtPrice" Type="Double" Text="23.00"></asp:TextBox>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Quantity:"></asp:Label>
                            <asp:TextBox ID="txtStockQty2" runat="server" CssClass="txtQty" TextMode="Number" min="0" max="100" Text="5"></asp:TextBox>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Reorder Qty:"></asp:Label>
                            <asp:Label ID="txtReorder2" runat="server" CssClass="label"></asp:Label>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Subtotal:"></asp:Label>
                            <asp:Label ID="txtSubtotal2" runat="server" CssClass="label"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Item Name:"></asp:Label>
                             <asp:DropDownList ID="ddlStockItem3" runat="server" CssClass="ddlStock">
                                <asp:ListItem>Silver Princess Gum | Eucalyptus caesia</asp:ListItem>
                                <asp:ListItem>Snow Gum | Eucalyptus pauciflora</asp:ListItem>
                                <asp:ListItem>Red Flowering Gum | Corymbia ficifolia</asp:ListItem>
                                <asp:ListItem>Crimson Bottlebrush | Callistemon citrinus</asp:ListItem>
                                <asp:ListItem>Happy Wanderer | Hardenberia violacea</asp:ListItem>
                                <asp:ListItem>Poa Grass | Poa labillardierei</asp:ListItem>
                                <asp:ListItem selected="True">Golden Wattle | Acacia pycnantha</asp:ListItem>
                                <asp:ListItem>Lilly Pilly | Syzygium smithii</asp:ListItem>
                                <asp:ListItem>Canberra Bells | Correa federation bell x mannii</asp:ListItem>
                                <asp:ListItem>Grevillia Firecracker | Grevillia alpina x rosmarinifolia</asp:ListItem>
                                <asp:ListItem>Silky Oak | Grevillia robusta</asp:ListItem>
                                <asp:ListItem>Waratah | Telopea speciosissima</asp:ListItem>
                                <asp:ListItem>Rose Boronia | Boronia serrulata</asp:ListItem>
                                <asp:ListItem>Tall Kangaroo Paw | Anigozanthos</asp:ListItem>
                                <asp:ListItem>Rusty Gum | Angophora costata</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Unit Price:"></asp:Label>
                            <asp:TextBox ID="txtStockUnitPrice3" runat="server" CssClass="txtPrice" Type="Double" Text="12.00"></asp:TextBox>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Quantity:"></asp:Label>
                            <asp:TextBox ID="txtStockQty3" runat="server" CssClass="txtQty" TextMode="Number" min="0" max="100" Text="0"></asp:TextBox>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Reorder Qty:"></asp:Label>
                            <asp:Label ID="txtReorder3" runat="server" CssClass="label"></asp:Label>
                        </td>
                        <td>
                            <asp:Label runat="server" CssClass="lblhidden" Text="Subtotal:"></asp:Label>
                            <asp:Label ID="txtSubtotal3" runat="server" CssClass="label"></asp:Label>
                        </td>
                    </tr>
                </tbody>
                <tfoot>
                    <tr>
                         <td colspan="4">
                             <asp:Label ID="stockLblExTotal" runat="server" Text="Total ex. GST: " CssClass="total" Width="558px"></asp:Label>
                         </td>
                         <td>
                             <asp:Label ID="stockExTotal" runat="server" CssClass="label" ></asp:Label>
                         </td>
                     </tr>
                     <tr>
                         <td colspan="4">
                            <asp:Label ID="stockLblTotal" runat="server" Text="Total incl. GST: " CssClass="total" Width="560px" ></asp:Label>
                         </td>
                         <td>
                             <asp:Label ID="stockTotal" runat="server" CssClass="label"></asp:Label>
                         </td>
                     </tr>
                </tfoot>
            </table>
            <div>
                <asp:Button ID="btnCalculate" runat="server" Text="Calculate" OnClick="btnCalculate_Click"/>
            </div>
            <div><asp:ValidationSummary ID="stockrsSummary" runat="server" HeaderText="Please see the below errors: " /></div>
        </form>
    </main>
    <footer class="footer">
        <span class="copyright"> &copy; Good Gums Pty Ltd 2021</span>
    </footer>
</body>
</html>
