<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrderPage.aspx.cs" Inherits="GadgetHub.Client.OrderPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Order Page</title>
    <style>
    /* --- General Body & Font --- */
    body {
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        background-color: #f8f9fa; /* A very light grey background */
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    /* --- Main Container for the form --- */
    .order-container {
        width: 100%;
        max-width: 500px;
        padding: 40px;
        background-color: #ffffff;
        border-radius: 12px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        text-align: center;
    }

    .order-container h2 {
        color: #343a40;
        font-size: 1.8em;
        margin-bottom: 30px;
    }

    /* --- Primary Button Styling --- */
    .action-button {
        background: linear-gradient(45deg, #007bff, #0056b3);
        color: white;
        border: none;
        padding: 15px 35px;
        font-size: 18px;
        font-weight: bold;
        border-radius: 50px; /* Makes it a pill-shaped button */
        cursor: pointer;
        transition: transform 0.2s, box-shadow 0.2s;
        box-shadow: 0 4px 15px rgba(0, 123, 255, 0.2);
    }

    .action-button:hover {
        transform: translateY(-3px);
        box-shadow: 0 7px 20px rgba(0, 123, 255, 0.3);
    }

    /* --- Result Label Styling --- */
    .result-label {
        display: block; /* Ensures it takes its own line */
        margin-top: 30px;
        font-size: 1.2em;
        font-weight: 500;
        color: #28a745; /* Green for success */
    }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="order-container">
            <h2>Buy a Smart Watch (PROD123)</h2>
            <asp:Button ID="PlaceOrderButton" runat="server" Text="Find Best Price" OnClick="PlaceOrderButton_Click" CssClass="action-button"/>
            <br /><br />
            <asp:Label ID="ResultLabel" runat="server" Font-Size="Large" CssClass="result-label"></asp:Label>
        </div>
    </form>
</body>
</html>
