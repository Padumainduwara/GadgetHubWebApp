<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="GadgetHub.Admin.AdminDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>
    <style>
    /* --- General Body & Font --- */
    body {
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        background-color: #f4f6f9; /* A light, cool grey background */
        color: #1f2937;
        margin: 0;
    }

    /* --- Main Dashboard Container --- */
    .dashboard-container {
        max-width: 900px;
        margin: 50px auto;
        padding: 40px;
        background-color: #ffffff;
        border-radius: 8px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    }

    .dashboard-container h2 {
        font-size: 2.2em;
        color: #111827;
        border-bottom: 1px solid #e5e7eb;
        padding-bottom: 15px;
        margin-bottom: 10px;
    }

    .welcome-message {
        font-size: 1.1em;
        color: #4b5563;
        margin-bottom: 25px;
    }
    
    .welcome-message .username-label {
        font-weight: bold;
        color: #3b82f6; /* A friendly blue */
    }

    .dashboard-container h4 {
        font-size: 1.2em;
        color: #374151;
        margin-top: 30px;
        margin-bottom: 15px;
    }

    /* --- Navigation Links as Cards --- */
    .nav-links {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px; /* Space between the cards */
    }

    .nav-links a {
        display: block;
        padding: 25px;
        background-color: #f9fafb;
        color: #1f2937;
        text-decoration: none;
        border-radius: 8px;
        border: 1px solid #e5e7eb;
        text-align: center;
        font-size: 16px;
        font-weight: 600;
        transition: all 0.2s ease-in-out;
    }

    .nav-links a:hover {
        transform: translateY(-5px);
        border-color: #3b82f6;
        color: #3b82f6;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
    }

    /* --- Logout Button --- */
    .logout-button {
        background-color: #ef4444; /* A distinct red for logout */
        color: white;
        border: none;
        padding: 10px 20px;
        font-size: 16px;
        border-radius: 5px;
        cursor: pointer;
        transition: background-color 0.2s;
        margin-top: 30px;
    }

    .logout-button:hover {
        background-color: #dc2626;
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-container">
            <h2>Admin Dashboard</h2>
            <p class="welcome-message">
                Welcome, <asp:Label ID="lblUsername" runat="server" CssClass="username-label"></asp:Label>
            </p>
            <hr />
            <h4>Management Options:</h4>
            <div class="nav-links">
                <asp:HyperLink runat="server" NavigateUrl="~/ManageProducts.aspx">Manage Products</asp:HyperLink>
                <asp:HyperLink runat="server" NavigateUrl="~/ManageInventory.aspx">Manage Inventory</asp:HyperLink>
                <asp:HyperLink runat="server" NavigateUrl="~/ManageOrders.aspx">Manage Orders</asp:HyperLink>
            </div>
             <br /><br />
            <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" style="height: 26px" CssClass="logout-button"/>
        </div>
    </form>
</body>
</html>
