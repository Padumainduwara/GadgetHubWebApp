<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="GadgetHub.Client.Products" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Products</title>
    <style>
    /* --- General Body & Font --- */
    body {
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        background-color: #f8f9fa;
        color: #333;
    }

    /* --- Main Container --- */
    .container {
        max-width: 960px;
        margin: 20px auto;
        padding: 20px;
    }

    .container h2 {
        font-size: 2.5em;
        color: #212529;
        text-align: center;
        margin-bottom: 20px;
    }

    /* --- Top Bar with Status and Cart Link --- */
    .top-bar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 10px 0;
        border-bottom: 1px solid #e9ecef;
        margin-bottom: 30px;
    }

    .cart-status {
        font-weight: bold;
        color: #28a745;
    }

    .cart-link {
        font-weight: bold;
        color: #007bff;
        text-decoration: none;
        padding: 8px 15px;
        border: 1px solid #007bff;
        border-radius: 5px;
        transition: all 0.2s ease-in-out;
    }

    .cart-link:hover {
        background-color: #007bff;
        color: white;
    }

    /* --- Product Box Styling (Card Layout) --- */
    .product-box {
        background-color: #ffffff;
        border: 1px solid #e9ecef;
        border-radius: 8px;
        padding: 25px;
        margin-bottom: 25px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.05);
        transition: transform 0.2s, box-shadow 0.2s;
    }

    .product-box:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 16px rgba(0,0,0,0.1);
    }

    .product-box h3 {
        margin-top: 0;
        font-size: 1.5em;
        color: #343a40;
    }

    .product-box p {
        color: #6c757d;
        font-size: 1.1em;
        line-height: 1.6;
    }

    /* --- Add to Cart Button --- */
    .add-to-cart-btn {
        background-color: #28a745;
        color: white;
        border: none;
        padding: 12px 25px;
        font-size: 16px;
        font-weight: bold;
        border-radius: 5px;
        cursor: pointer;
        transition: background-color 0.2s;
    }

    .add-to-cart-btn:hover {
        background-color: #218838;
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Our Products</h2>

            <div class="top-bar">
               <asp:Label ID="lblCartStatus" runat="server" ForeColor="Green" Font-Bold="true" CssClass="cart-status"></asp:Label>
               <a href="ShoppingCart.aspx" class="cart-link">View Your Cart</a>
            </div>

            <asp:Repeater ID="ProductsRepeater" runat="server" OnItemCommand="ProductsRepeater_ItemCommand">
                <ItemTemplate>
                    <div class="product-box">
                        <h3><%# Eval("ProductName") %></h3>
                        <p><%# Eval("Description") %></p>
                        <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CommandName="AddToCart" CommandArgument='<%# Eval("ProductID") %>' CssClass="add-to-cart-btn"/>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </form>
</body>
</html>
