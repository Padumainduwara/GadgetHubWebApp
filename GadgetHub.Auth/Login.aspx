<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="GadgetHub.Auth.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <style>
    /* --- General Body & Font --- */
    body {
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        background-color: #f4f6f9; /* Light, neutral background */
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    /* --- Main Login Container --- */
    .login-container {
        width: 100%;
        max-width: 400px;
        padding: 40px;
        background-color: #ffffff;
        border-radius: 8px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        text-align: center;
    }

    .login-container h3 {
        font-size: 2em;
        color: #111827;
        margin-bottom: 30px;
    }

    /* --- Form Table Styling --- */
    .form-table {
        width: 100%;
        margin-bottom: 20px;
    }
    .form-table td {
        padding: 8px 0;
    }
    .form-table td:first-child {
        text-align: left;
        font-weight: 500;
    }

    /* --- Input Field Styling --- */
    .form-control {
        width: 100%;
        padding: 12px;
        border: 1px solid #d1d5db;
        border-radius: 5px;
        font-size: 16px;
        box-sizing: border-box;
        transition: border-color 0.2s, box-shadow 0.2s;
    }
    .form-control:focus {
        border-color: #3b82f6;
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.25);
        outline: none;
    }

    /* --- Login Button --- */
    .login-button {
        width: 100%;
        background-color: #3b82f6;
        color: white;
        border: none;
        padding: 12px;
        font-size: 16px;
        font-weight: bold;
        border-radius: 5px;
        cursor: pointer;
        transition: background-color 0.2s;
    }
    .login-button:hover {
        background-color: #2563eb;
    }

    /* --- Error Status Label --- */
    .error-message {
        display: block;
        margin-top: 15px;
        color: #ef4444; /* A clear red for errors */
        font-weight: 500;
    }

    /* --- Signup Link --- */
    .signup-link {
        margin-top: 25px;
        color: #6b7280;
    }
    .signup-link a {
        color: #3b82f6;
        text-decoration: none;
        font-weight: 500;
    }
    .signup-link a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h3>Login</h3>
             <table class="form-table">
                <tr>
                    <td>Username:</td>
                    <td><asp:TextBox ID="txtUsername" runat="server" CssClass="form-control"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Password:</td>
                    <td><asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox></td>
                </tr>
            </table>
            <br />
            <asp:Button ID="btnLogin" runat="server" Text="Log In" OnClick="btnLogin_Click" CssClass="login-button"/>
             <br />
            <asp:Label ID="lblStatus" runat="server" CssClass="error-message"></asp:Label>
            <p class="signup-link">Don't have an account? <a href="Signup.aspx">Sign up here</a>.</p>
        </div>
    </form>
</body>
</html>
