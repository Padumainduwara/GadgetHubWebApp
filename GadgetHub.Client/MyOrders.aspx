<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyOrders.aspx.cs" Inherits="GadgetHub.Client.MyOrders" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Orders</title>
    <style>
    /* --- General Body & Font --- */
    body {
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        background-color: #f4f7f6; /* A light, neutral background */
        margin: 0;
        padding: 20px;
        color: #333;
    }

    /* --- Main Container for the content --- */
    .container {
        max-width: 1000px;
        margin: 20px auto;
        padding: 30px;
        background-color: #ffffff;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    }

    .container h3 {
        color: #1a2533;
        font-size: 2em;
        margin-bottom: 20px;
        border-bottom: 2px solid #eee;
        padding-bottom: 10px;
    }

    /* --- GridView Styling --- */
    .order-grid {
        border-collapse: collapse; /* Removes space between borders */
        font-size: 16px;
    }

    .order-grid th {
        background-color: #007bff;
        color: white;
        font-weight: 600;
        text-align: left;
        padding: 15px;
    }

    .order-grid td {
        padding: 15px;
        border-bottom: 1px solid #ddd;
    }

    .order-grid tr:nth-child(even) {
        background-color: #f9f9f9; /* Alternating row color */
    }

    .order-grid tr:hover {
        background-color: #f1f1f1; /* Hover effect */
    }
    
    /* --- Status Label Styles (to be applied from code-behind) --- */
    .status-label {
        padding: 5px 12px;
        border-radius: 15px;
        color: white;
        font-size: 0.9em;
        font-weight: bold;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    .status-approved { background-color: #28a745; }
    .status-rejected { background-color: #dc3545; }
    .status-pending { background-color: #ffc107; color: #333; }

    /* --- Link Styling --- */
    .nav-link {
        display: inline-block;
        margin-top: 20px;
        color: #007bff;
        text-decoration: none;
        font-weight: bold;
        padding: 10px 15px;
        border: 1px solid #007bff;
        border-radius: 5px;
        transition: background-color 0.2s, color 0.2s;
    }
    .nav-link:hover { 
        background-color: #007bff;
        color: white;
        text-decoration: none; 
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h3>My Order History</h3>
            <hr />
            <asp:GridView 
                ID="gvMyOrders" 
                runat="server" 
                CssClass="order-grid"
                AutoGenerateColumns="False" 
                Width="100%"
                GridLines="None"
                CellPadding="10"
                OnRowDataBound="gvMyOrders_RowDataBound">
                <Columns>
                    <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                    <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:d}" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Total" DataFormatString="{0:c}" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label ID="lblOrderStatus" runat="server" Text='<%# Eval("OrderStatus") %>' Font-Bold="true" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            <br />

            <a href="Products.aspx" class="nav-link">Place a New Order</a>

        </div>
    </form>
</body>
</html>
