using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GadgetHub.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           

            if (!IsPostBack)
            {
                // Display the admin's username
                if (Session["Username"] != null)
                {
                    lblUsername.Text = Session["Username"].ToString();
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Clear the session and redirect to the login page
            Session.Clear();
            Session.Abandon();
            // IMPORTANT: Update this port number to match your Auth project!
            Response.Redirect("https://localhost:44354/Login.aspx");

        }
    }
}