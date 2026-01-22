using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GadgetHub.Admin.OrderProcessingRef;


namespace GadgetHub.Admin
{
    public partial class ManageOrders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindPendingOrdersGrid();
            }
        }

        private void BindPendingOrdersGrid()
        {
            var client = new OrderProcessingServiceSoapClient();
            gvPendingOrders.DataSource = client.GetPendingOrders();
            gvPendingOrders.DataBind();
        }

        protected void gvPendingOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            // Get the OrderID from the button's CommandArgument
            int orderId = Convert.ToInt32(e.CommandArgument);
            var client = new OrderProcessingServiceSoapClient();

            // Check which button was clicked
            if (e.CommandName == "ApproveOrder")
            {
                client.ApproveOrder(orderId);
                lblStatus.Text = $"Order #{orderId} has been approved.";
            }
            else if (e.CommandName == "RejectOrder")
            {
                client.RejectOrder(orderId);
                lblStatus.Text = $"Order #{orderId} has been rejected.";
            }

            // Refresh the grid to show the updated list of pending orders
            BindPendingOrdersGrid();
        }
    }
}