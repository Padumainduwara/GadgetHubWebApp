<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ShoppingCart.aspx.cs" Inherits="GadgetHub.Client.ShoppingCart" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>shopping cart</title>
    <style>
    /* --- General Body & Font --- */
    body {
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        background-color: #f8f9fa;
        color: #343a40;
    }

    /* --- Main Container --- */
    .cart-container {
        max-width: 800px;
        margin: 40px auto;
        padding: 40px;
        background-color: #ffffff;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    }

    .cart-container h2 {
        text-align: center;
        font-size: 2.2em;
        margin-bottom: 30px;
        color: #212529;
    }

    /* --- GridView Styling for Cart Items --- */
    .cart-grid {
        border-collapse: collapse;
        font-size: 16px;
        margin-bottom: 20px;
    }

    .cart-grid th {
        background-color: #f8f9fa;
        font-weight: 600;
        text-align: left;
        padding: 15px;
        border-bottom: 2px solid #dee2e6;
    }

    .cart-grid td {
        padding: 15px;
        border-bottom: 1px solid #dee2e6;
    }

    /* --- Summary Section (Total & Submit Button) --- */
    .summary-section {
        text-align: right;
        margin-top: 20px;
    }

    .total-price {
        font-size: 1.8em;
        font-weight: bold;
        color: #212529;
        margin-bottom: 20px;
    }

    .submit-order-btn {
        background: linear-gradient(45deg, #28a745, #218838);
        color: white;
        border: none;
        padding: 15px 35px;
        font-size: 18px;
        font-weight: bold;
        border-radius: 50px;
        cursor: pointer;
        transition: transform 0.2s, box-shadow 0.2s;
        box-shadow: 0 4px 15px rgba(40, 167, 69, 0.2);
    }

    .submit-order-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 7px 20px rgba(40, 167, 69, 0.3);
    }

    /* --- Status & Navigation Links --- */
    .status-message {
        text-align: center;
        font-weight: bold;
        color: #28a745;
        margin-top: 20px;
    }

    .continue-shopping-link {
        display: block;
        text-align: center;
        margin-top: 30px;
        color: #007bff;
        text-decoration: none;
        font-weight: 500;
    }
    .continue-shopping-link:hover {
        text-decoration: underline;
    }

</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="cart-container">
            <h2>Your Shopping Cart</h2>
            <asp:GridView 
                ID="gvCart" 
                runat="server" 
                CssClass="cart-grid"
                AutoGenerateColumns="False" 
                Width="100%"
                EmptyDataText="Your shopping cart is empty.">
                <Columns>
                    <asp:BoundField DataField="ProductName" HeaderText="Product" />
                    <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                </Columns>
            </asp:GridView>
            <hr />
            <p class="total-price">
                Total: <asp:Label ID="lblTotalPrice" runat="server"></asp:Label>
            </p>
            <br />
            <asp:Button ID="btnSubmitOrder" runat="server" Text="Submit Order for Approval" OnClick="btnSubmitOrder_Click" Font-Size="Large" CssClass="submit-order-btn"/>
            <br /><br />
            <asp:Label ID="lblStatus" runat="server" ForeColor="Green" Font-Bold="true" CssClass="status-message"></asp:Label>
            <br /><br />
            <a href="Products.aspx" class="continue-shopping-link">Continue Shopping</a>
        </div>
    </form>
</body>
</html>
