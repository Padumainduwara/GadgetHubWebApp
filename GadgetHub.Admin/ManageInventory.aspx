<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageInventory.aspx.cs" Inherits="GadgetHub.Admin.ManageInventory" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Inventory</title>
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
        margin-bottom: 5px;
    }

    .admin-container p {
        font-size: 1.1em;
        color: #6b7280;
        margin-bottom: 25px;
    }
    
    hr {
        border: 0;
        border-top: 1px solid #e5e7eb;
        margin: 30px 0;
    }

    /* --- Form Styling --- */
    .form-table {
        width: 100%;
        max-width: 500px;
        border-collapse: collapse;
        margin-bottom: 20px;
    }

    .form-table td {
        padding: 8px;
    }
    
    .form-table td:first-child {
        font-weight: 600;
        text-align: right;
        padding-right: 15px;
        width: 150px;
    }

    /* Style for TextBoxes and DropDownLists */
    .form-control {
        width: 100%;
        padding: 10px;
        border: 1px solid #d1d5db;
        border-radius: 5px;
        font-size: 16px;
        transition: border-color 0.2s, box-shadow 0.2s;
    }

    .form-control:focus {
        border-color: #3b82f6;
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.25);
        outline: none;
    }
    
    /* --- Button Styling --- */
    .action-button {
        background-color: #3b82f6;
        color: white;
        border: none;
        padding: 12px 25px;
        font-size: 16px;
        font-weight: 500;
        border-radius: 5px;
        cursor: pointer;
        transition: background-color 0.2s;
    }
    
    .action-button:hover {
        background-color: #2563eb;
    }
    
    /* --- Status Label --- */
    .status-message {
        font-weight: bold;
        padding: 10px;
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
    }
    
    /* Style for the 'Delete' link button in the grid */
    .data-grid a {
        color: #ef4444;
        text-decoration: none;
        font-weight: 500;
    }
    
    .data-grid a:hover {
        text-decoration: underline;
    }

</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="admin-container">
            <h3>Manage Inventory</h3>
            <p>Use this page to assign products to distributors and set their price and stock.</p>
            <table class="form-table">
                <tr>
                    <td>Select Product:</td>
                    <td><asp:DropDownList ID="ddlProducts" runat="server" CssClass="form-control"></asp:DropDownList></td>
                </tr>
                <tr>
                    <td>Select Distributor:</td>
                    <td><asp:DropDownList ID="ddlDistributors" runat="server" CssClass="form-control"></asp:DropDownList></td>
                </tr>
                <tr>
                    <td>Price:</td>
                    <td><asp:TextBox ID="txtPrice" runat="server" CssClass="form-control"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Stock:</td>
                    <td><asp:TextBox ID="txtStock" runat="server" CssClass="form-control"></asp:TextBox></td>
                </tr>
            </table>
            <br />
            <asp:Button ID="btnAddInventory" runat="server" Text="Add Inventory Item" OnClick="btnAddInventory_Click" CssClass="action-button"/>
            <br />
            <asp:Label ID="lblStatus" runat="server" ForeColor="Green" CssClass="status-message"></asp:Label>
            <hr />
            <asp:GridView 
                ID="gvInventory" 
                runat="server" 
                CssClass="data-grid"
                Width="100%" 
                AutoGenerateColumns="False" 
                DataKeyNames="InventoryID" 
                OnRowDeleting="gvInventory_RowDeleting">
                <Columns>
                    <asp:BoundField DataField="ProductName" HeaderText="Product" />
                    <asp:BoundField DataField="DistributorName" HeaderText="Distributor" />
                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:c}" />
                    <asp:BoundField DataField="Stock" HeaderText="Stock" />
                    <asp:CommandField ShowDeleteButton="True" />
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
