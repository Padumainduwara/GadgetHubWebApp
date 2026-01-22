using System;
using GadgetHub.Auth.AuthRef;

namespace GadgetHub.Auth
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Clear previous message
            lblStatus.Text = "";

            // ✅ SERVER-SIDE VALIDATIONS
            if (string.IsNullOrWhiteSpace(txtUsername.Text))
            {
                lblStatus.Text = "Username is required.";
                return;
            }

            if (string.IsNullOrWhiteSpace(txtPassword.Text))
            {
                lblStatus.Text = "Password is required.";
                return;
            }

            // ✅ EXISTING LOGIN LOGIC (UNCHANGED)
            var client = new AuthenticationServiceSoapClient();
            User loggedInUser = client.LoginUser(
                txtUsername.Text.Trim(),
                txtPassword.Text.Trim()
            );

            if (loggedInUser != null)
            {
                // Save session data
                Session["UserID"] = loggedInUser.UserID;
                Session["Username"] = loggedInUser.Username;
                Session["UserRole"] = loggedInUser.UserRole;

                // Optional success message (usually redirect is instant)
                lblStatus.ForeColor = System.Drawing.Color.Green;
                lblStatus.Text = "Login successful! Redirecting...";

                // Redirect based on role
                if (loggedInUser.UserRole == "Admin")
                {
                    Response.Redirect("https://localhost:44389/AdminDashboard.aspx");
                }
                else
                {
                    Response.Redirect("https://localhost:44327/ClientDashboard.aspx");
                }
            }
            else
            {
                // Login failed
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Text = "Invalid username or password.";
            }
        }
    }
}
