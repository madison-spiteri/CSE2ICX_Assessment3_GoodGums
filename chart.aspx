<%@ Page Language="C#" AutoEventWireup="true" CodeFile="chart.aspx.cs" Inherits="chart" %>
<%@ Register Assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <link runat="server" rel="stylesheet" type="text/css" href="//fonts.googleapis.com/css?family=Open+Sans" />
    <link runat="server" href="~/Styles/styles.css" rel="stylesheet" />
    
    <title>Chart Data | Good Gums</title>

</head>

<body class="body">
    <header class="header">
        <a href="index.aspx">
            <img class="logo" src="images/GoodGums-logo.png" alt="GoodGums logo" />
        </a>
        <h2>Chart Data</h2>
    </header>
        <%--navigation bar--%>
    <div class="navdiv" id="navstocktake">
        <nav>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/index.aspx" Text="Home"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/add.aspx" Text="Add Order"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/invoice.aspx" Text="Invoice"></asp:HyperLink>
            <asp:HyperLink CssClass="hyperlink" runat="server" NavigateUrl="~/stocktake.aspx" Text="Stocktake"></asp:HyperLink>
            <asp:HyperLink CssClass="currentpage" runat="server" NavigateUrl="#" Text="Chart"></asp:HyperLink>
        </nav>
    </div>
    <main>
        <form id="frmChart" runat="server">
            <div>
                <asp:ScriptManager ID="ScriptManager1" runat="server" />
            </div>
            <%--Chart--%>
            <div id="divchart">
                <asp:Chart ID="ctTotalEarnings" runat="server" width="450px" BackColor="lightgray" AlternateText="Could not display chart" >
                    <Titles>
                        <asp:Title Text="Total Earnings: 2017-2021" Font="Open Sans"></asp:Title>
                    </Titles>
                    <Series>
                        <asp:Series Name="Series1" ChartType="Line">
                            <Points>
                                <asp:DataPoint AxisLabel="Jun-2017" YValues="125000"/>
                                <asp:DataPoint AxisLabel="Jun-2018" YValues="230500" LabelFormat="C" />
                                <asp:DataPoint AxisLabel="Jun-2019" YValues="150125" />
                                <asp:DataPoint AxisLabel="Jun-2020" YValues="190100" />
                                <asp:DataPoint AxisLabel="Jun-2021" YValues="325020" />
                            </Points>
                        </asp:Series>
                    </Series>
                    <ChartAreas>
                        <asp:ChartArea Name="ChartArea1">
                            <AxisY Title="Earnings"></AxisY>
                            <AxisX Title="Financial Years"></AxisX>
                        </asp:ChartArea>
                
                    </ChartAreas>
                </asp:Chart>
            </div>

        </form>
    </main>
    <footer class="footer">
        <span class="copyright"> &copy; Good Gums Pty Ltd 2021</span>
    </footer>
</body>
</html>

