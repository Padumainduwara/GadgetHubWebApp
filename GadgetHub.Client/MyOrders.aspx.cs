using GadgetHub.Client.OrderProcessingRef;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace GadgetHub.Client
{
    public partial class MyOrders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindOrdersGrid();
            }
        }

        private void BindOrdersGrid()
        {
            var client = new OrderProcessingServiceSoapClient();
            gvMyOrders.DataSource = client.GetMyOrders();
            gvMyOrders.DataBind();
        }

        protected void gvMyOrders_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // This event runs for each row in the grid
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Find the status label in the row
                Label lblStatus = (Label)e.Row.FindControl("lblOrderStatus");
                if (lblStatus != null)
                {
                    // Change the color based on the status text
                    switch (lblStatus.Text)
                    {
                        case "Approved":
                            lblStatus.ForeColor = Color.Green;
                            break;
                        case "Rejected":
                            lblStatus.ForeColor = Color.Red;
                            break;
                        case "Pending":
                            lblStatus.ForeColor = Color.Orange;
                            break;
                    }
                }
            }
        }
    }
}