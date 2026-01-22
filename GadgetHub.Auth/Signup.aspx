<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="GadgetHub.Auth.Signup" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sign Up</title>
   <style>
    /* --- Google Font Import (Optional but recommended for a modern look) --- */
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap');

    /* --- General Page Styles --- */
    body {
        font-family: 'Inter', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Arial, sans-serif;
        background-color: #f3f4f6; /* Light grey background */
        display: flex;
        justify-content: center; /* Center horizontally */
        align-items: center;     /* Center vertically */
        height: 100vh;           /* Full viewport height */
        margin: 0;
    }

    /* --- The Card Container --- */
    .signup-container {
        width: 100%;
        max-width: 400px;
        background-color: #ffffff;
        padding: 40px;
        border-radius: 12px; /* Softer corners */
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06); /* Subtle shadow */
        text-align: center;
    }

    /* --- Headings --- */
    .signup-container h3 {
        font-size: 1.75rem;
        font-weight: 700;
        color: #1f2937; /* Dark grey */
        margin-bottom: 1.5rem;
        margin-top: 0;
    }

    /* --- Form Layout (Table) --- */
    .form-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 15px; /* Adds space between rows */
    }

    .form-table td {
        vertical-align: middle;
    }

    /* Labels column */
    .form-table td:first-child {
        text-align: left;
        font-weight: 500;
        color: #374151;
        width: 30%; /* Fixed width for labels */
        padding-right: 10px;
    }

    /* --- Input Fields --- */
    .form-control {
        width: 100%;
        padding: 10px 12px;
        font-size: 0.95rem;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        box-sizing: border-box; /* Ensures padding doesn't break width */
        transition: all 0.2s ease-in-out;
    }

    .form-control:focus {
        border-color: #2563eb; /* Blue border on click */
        box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1); /* Blue glow */
        outline: none;
    }

    /* --- Main Action Button --- */
    .signup-button {
        width: 100%;
        background-color: #2563eb; /* Modern Blue */
        color: white;
        border: none;
        padding: 12px;
        font-size: 1rem;
        font-weight: 600;
        border-radius: 6px;
        cursor: pointer;
        transition: background-color 0.2s;
        margin-top: 10px;
    }

    .signup-button:hover {
        background-color: #1d4ed8; /* Darker blue on hover */
    }

    /* --- Status & Links --- */
    .status-message {
        display: block;
        margin-top: 15px;
        font-size: 0.9rem;
    }

    .login-link {
        margin-top: 20px;
        font-size: 0.9rem;
        color: #6b7280;
    }

    .login-link a {
        color: #2563eb;
        text-decoration: none;
        font-weight: 500;
    }

    .login-link a:hover {
        text-decoration: underline;
    }
    
    /* --- Validation Message Style (Future Proofing) --- */
    /* If you add validators later, this will style the error text red */
    .validator-text {
        color: #dc2626;
        font-size: 0.8rem;
        text-align: left;
        display: block;
        margin-top: 4px;
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="signup-container">
            <h3>Create a New Account</h3>
            <table class="form-table">
                <tr>
                    <td>Username:</td>
                    <td><asp:TextBox ID="txtUsername" runat="server" CssClass="form-control"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Password:</td>
                    <td><asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox></td>
                </tr>
                 <tr>
                    <td>Sign up as:</td>
                    <td>
                        <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                            <asp:ListItem>Customer</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
            </table>
            <br />
            <asp:Button ID="btnSignup" runat="server" Text="Sign Up" OnClick="btnSignup_Click" CssClass="signup-button"/>
            <br />
            <asp:Label ID="lblStatus" runat="server" CssClass="status-message"></asp:Label>
            <p class="login-link">Already have an account? <a href="Login.aspx">Log in here</a>.</p>
        </div>
    </form>
</body>
</html>

