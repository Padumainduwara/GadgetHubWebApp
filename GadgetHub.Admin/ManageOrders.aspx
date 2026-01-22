<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageOrders.aspx.cs" Inherits="GadgetHub.Admin.ManageOrders" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Orders</title>
    <style>
    /* --- General Body & Font --- */
    body {
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        background-color: #f4f6f9;
        color: #1f2937;
        margin: 0;
        padding: 20px;
    }

    /* --- Main Container --- */
    .admin-container {
        max-width: 1000px;
        margin: 20px auto;
        padding: 30px;
        background-color: #ffffff;
        border-radius: 8px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    }

    .admin-container h3 {
        font-size: 1.8em;
        color: #111827;
        margin-bottom: 20px;
    }

    hr {
        border: 0;
        border-top: 1px solid #e5e7eb;
        margin: 20px 0;
    }

    /* --- Status Label --- */
    .status-message {
        font-weight: bold;
        padding: 10px;
        display: inline-block; /* Ensures background color doesn't span full width */
        border-radius: 5px;
    }

    /* --- GridView Styling --- */
    .data-grid {
        border-collapse: collapse;
        font-size: 16px;
    }

    .data-grid th {
        background-color: #f3f4f6;
        font-weight: 600;
        text-align: left;
        padding: 15px;
        border-bottom: 2px solid #e5e7eb;
    }

    .data-grid td {
        padding: 15px;
        border-bottom: 1px solid #e5e7eb;
        vertical-align: middle; /* Aligns buttons nicely */
    }

    /* --- Action Button Styling within the Grid --- */
    .action-buttons input[type="submit"] {
        border: none;
        padding: 8px 15px;
        font-size: 14px;
        font-weight: 500;
        border-radius: 5px;
        cursor: pointer;
        color: white;
        transition: opacity 0.2s;
        margin-right: 5px;
    }

    .action-buttons input[type="submit"]:hover {
        opacity: 0.85;
    }

    /* Specific styles for Approve/Reject buttons */
    .btn-approve {
        background-color: #10b981; /* Green */
    }

    .btn-reject {
        background-color: #ef4444; /* Red */
    }

</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="admin-container">
            <h3>Pending Orders for Approval</h3>
            <asp:Label ID="lblStatus" runat="server" ForeColor="Green" CssClass="status-message"></asp:Label>
            <hr />
            <asp:GridView 
                ID="gvPendingOrders" 
                runat="server" 
                CssClass="data-grid"
                AutoGenerateColumns="False" 
                Width="100%" 
                DataKeyNames="OrderID" 
                OnRowCommand="gvPendingOrders_RowCommand"
                EmptyDataText="There are no pending orders.">
                <Columns>
                    <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                    <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:g}" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Total" DataFormatString="{0:c}" />
                    <asp:BoundField DataField="OrderStatus" HeaderText="Status" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnApprove" runat="server" Text="Approve" CommandName="ApproveOrder" CommandArgument='<%# Eval("OrderID") %>' CssClass="btn-approve"/>
                            <asp:Button ID="btnReject" runat="server" Text="Reject" CommandName="RejectOrder" CommandArgument='<%# Eval("OrderID") %>' CssClass="btn-reject"/>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
