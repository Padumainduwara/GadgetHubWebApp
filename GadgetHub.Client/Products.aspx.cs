using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GadgetHub.Client.ProductAdminRef;
using GadgetHubWebApp;

namespace GadgetHub.Client
{
    public partial class Products : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProducts();
            }
        }

        private void BindProducts()
        {
            var client = new ProductManagementServiceSoapClient();
            ProductsRepeater.DataSource = client.GetAllProducts();
            ProductsRepeater.DataBind();
        }

        protected void ProductsRepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            // Check if the "AddToCart" button was clicked
            if (e.CommandName == "AddToCart")
            {
                // Get the ProductID from the button's CommandArgument
                string productId = e.CommandArgument.ToString();

                // Get the current cart from the session, or create a new one if it doesn't exist
                List<CartItem> cart = Session["Cart"] as List<CartItem> ?? new List<CartItem>();

                // Create a new cart item
                cart.Add(new CartItem { ProductID = productId, Quantity = 1 });

                // Save the updated cart back to the session
                Session["Cart"] = cart;

                // Notify the user
                lblCartStatus.Text = "Product added to your cart!";
            }
        }

    }
}