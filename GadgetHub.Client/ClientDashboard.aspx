<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ClientDashboard.aspx.cs" Inherits="GadgetHub.Client.ClientDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Dashboard</title>

    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Arial;
            background-color: #f4f7f6;
            margin: 0;
            padding: 20px;
            color: #333;
        }

        .dashboard-container {
            max-width: 900px;
            margin: 40px auto;
            padding: 40px;
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .dashboard-container h2 {
            color: #1a2533;
            font-size: 2.5em;
            margin-bottom: 10px;
        }

        /* ✅ SUCCESS MESSAGE STYLE (ADDED) */
        .success-message {
            background-color: #e6f9f0;
            color: #065f46;
            padding: 12px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-weight: 500;
            border: 1px solid #a7f3d0;
        }

        .welcome-message {
            font-size: 1.2em;
            color: #555;
            margin-bottom: 30px;
        }

        .welcome-message .username-label {
            font-weight: bold;
            color: #007bff;
        }

        hr {
            border: 0;
            height: 1px;
            background-image: linear-gradient(to right, transparent, rgba(0,0,0,0.1), transparent);
            margin-bottom: 30px;
        }

        .nav-links a {
            display: inline-block;
            padding: 15px 30px;
            margin: 10px;
            background: linear-gradient(45deg, #007bff, #0056b3);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            transition: transform 0.2s, box-shadow 0.2s;
            box-shadow: 0 4px 15px rgba(0, 123, 255, 0.2);
        }

        .nav-links a:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(0, 123, 255, 0.3);
        }

        .logout-button {
            background-color: #6c757d;
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
        }

        .logout-button:hover {
            background-color: #5a6268;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <div class="dashboard-container">

        <!-- ✅ LOGIN SUCCESS MESSAGE (ADDED) -->
        <asp:Label ID="lblStatus" runat="server" CssClass="success-message" />

        <h2>Customer Dashboard</h2>

        <p class="welcome-message">
            Welcome, <asp:Label ID="lblUsername" runat="server" CssClass="username-label"></asp:Label>!
        </p>

        <hr />

        <h4>What would you like to do?</h4>

        <div class="nav-links">
            <asp:HyperLink runat="server" NavigateUrl="~/Products.aspx">Browse Products</asp:HyperLink>
            <asp:HyperLink runat="server" NavigateUrl="~/ShoppingCart.aspx">View Shopping Cart</asp:HyperLink>
            <asp:HyperLink runat="server" NavigateUrl="~/MyOrders.aspx">View My Orders</asp:HyperLink>
        </div>

        <br /><br />

        <asp:Button ID="btnLogout" runat="server"
            Text="Logout"
            OnClick="btnLogout_Click"
            CssClass="logout-button" />
    </div>
</form>
</body>
</html>
