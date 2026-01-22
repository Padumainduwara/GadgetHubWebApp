using System;
using System.Web.UI;

namespace GadgetHub.Client
{
    public partial class ClientDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Display the user's username
                if (Session["Username"] != null)
                {
                    lblUsername.Text = Session["Username"].ToString();
                }

                // ✅ SHOW LOGIN SUCCESS MESSAGE (ADDED)
                if (Session["LoginSuccess"] != null)
                {
                    lblStatus.Text = Session["LoginSuccess"].ToString();
                    lblStatus.ForeColor = System.Drawing.Color.Green;
                    Session.Remove("LoginSuccess");
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            Response.Redirect("https://localhost:44391/Login.aspx");
        }
    }
}
