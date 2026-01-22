<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageProducts.aspx.cs" Inherits="GadgetHub.Admin.ManageProducts" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Products</title>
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

    /* Style for TextBoxes */
    .form-control {
        width: 100%;
        padding: 10px;
        border: 1px solid #d1d5db;
        border-radius: 5px;
        font-size: 16px;
        box-sizing: border-box; /* Important for consistent sizing */
        transition: border-color 0.2s, box-shadow 0.2s;
    }

    .form-control:focus {
        border-color: #3b82f6;
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.25);
        outline: none;
    }
    
    /* --- Button Group Styling --- */
    .button-group {
        margin-top: 10px;
        margin-bottom: 15px;
    }

    .button-group input[type="submit"] {
        background-color: #3b82f6;
        color: white;
        border: none;
        padding: 10px 20px;
        font-size: 16px;
        font-weight: 500;
        border-radius: 5px;
        cursor: pointer;
        transition: background-color 0.2s;
        margin-right: 10px;
    }
    
    .button-group input[type="submit"]:hover {
        background-color: #2563eb;
    }

    /* Secondary button style for 'Clear' */
    .button-group .btn-secondary {
        background-color: #6b7280;
    }
    .button-group .btn-secondary:hover {
        background-color: #4b5563;
    }

    /* --- Status Label --- */
    .status-message {
        font-weight: bold;
        padding: 10px 0;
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
    
    /* Style for the 'Select' link button in the grid */
    .data-grid a {
        color: #3b82f6;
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
            <h3>Manage Products</h3>
            <table class="form-table">
                <tr>
                    <td>Product ID:</td>
                    <td><asp:TextBox ID="txtProductID" runat="server" CssClass="form-control"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Product Name:</td>
                    <td><asp:TextBox ID="txtProductName" runat="server" Width="300px" CssClass="form-control"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Description:</td>
                    <td><asp:TextBox ID="txtDescription" runat="server" Width="300px" CssClass="form-control"></asp:TextBox></td>
                </tr>
            </table>
            
            <div class="button-group">
                <asp:Button ID="btnAdd" runat="server" Text="Add New" OnClick="btnAdd_Click" />
                <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" />
                <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear Form" OnClick="btnClear_Click" CausesValidation="false" />
            </div>
                       
            <asp:Label ID="lblStatus" runat="server" ForeColor="Green" CssClass="status-message"></asp:Label>
            <hr />
            <asp:GridView ID="gvProducts" runat="server" OnSelectedIndexChanged="gvProducts_SelectedIndexChanged" AutoGenerateSelectButton="True" Width="100%" CssClass="data-grid">
            </asp:GridView>
        </div>
    </form>
</body>
</html>
