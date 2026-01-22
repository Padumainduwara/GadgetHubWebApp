using System;
using GadgetHub.Auth.AuthRef;

namespace GadgetHub.Auth
{
    public partial class Signup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSignup_Click(object sender, EventArgs e)
        {
            // Clear previous message
            lblStatus.Text = "";

            // ✅ SERVER-SIDE VALIDATIONS (NO unobtrusive validation)
            if (string.IsNullOrWhiteSpace(txtUsername.Text))
            {
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Text = "Username is required.";
                return;
            }

            if (string.IsNullOrWhiteSpace(txtPassword.Text))
            {
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Text = "Password is required.";
                return;
            }

            if (txtPassword.Text.Length < 6)
            {
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Text = "Password must be at least 6 characters long.";
                return;
            }

            // ✅ EXISTING LOGIC (UNCHANGED)
            var client = new AuthenticationServiceSoapClient();
            bool isSuccess = client.RegisterUser(
                txtUsername.Text.Trim(),
                txtPassword.Text.Trim(),
                ddlRole.SelectedValue
            );

            if (isSuccess)
            {
                lblStatus.ForeColor = System.Drawing.Color.Green;
                lblStatus.Text = "Signup successful! You can now log in.";

                // optional cleanup
                txtUsername.Text = "";
                txtPassword.Text = "";
            }
            else
            {
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Text = "Registration failed. Username may already exist.";
            }
        }
    }
}
