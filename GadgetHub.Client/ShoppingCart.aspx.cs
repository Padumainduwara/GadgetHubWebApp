using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GadgetHub.Client.OrderProcessingRef; // To submit the order
using GadgetHub.Client.ProductAdminRef;   // To get product details
using GadgetHubWebApp;


namespace GadgetHub.Client
{
    public partial class ShoppingCart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCart();
            }
        }

        private void BindCart()
        {
            // Get the simple cart (ProductID, Quantity) from the session
            List<GadgetHubWebApp.CartItem> cart = Session["Cart"] as List<GadgetHubWebApp.CartItem>;

            if (cart == null || cart.Count == 0)
            {
                gvCart.DataSource = null;
                gvCart.DataBind();
                btnSubmitOrder.Visible = false;
                lblTotalPrice.Text = "$0.00";
            }
            else
            {
                // **THIS IS THE FIX:**
                // 1. Get a full list of all products from the service
                var productClient = new ProductManagementServiceSoapClient();
                var allProducts = productClient.GetAllProducts();

                // 2. Join the cart items with the product details to get the ProductName
                var cartDetails = from cartItem in cart
                                  join product in allProducts on cartItem.ProductID equals product.ProductID
                                  select new
                                  {
                                      product.ProductName,
                                      cartItem.Quantity
                                  };

                // 3. Bind this new, detailed list to the grid
                gvCart.DataSource = cartDetails.ToList();
                gvCart.DataBind();
                btnSubmitOrder.Visible = true;
                lblTotalPrice.Text = "N/A"; // Total price can be calculated next
            }
        }

        protected void btnSubmitOrder_Click(object sender, EventArgs e)
        {
            List<GadgetHubWebApp.CartItem> cart = Session["Cart"] as List<GadgetHubWebApp.CartItem>;

            if (cart != null && cart.Count > 0)
            {
                var serviceCartItems = new List<GadgetHub.Client.OrderProcessingRef.CartItem>();

                foreach (var item in cart)
                {
                    serviceCartItems.Add(new GadgetHub.Client.OrderProcessingRef.CartItem
                    {
                        ProductID = item.ProductID,
                        Quantity = item.Quantity
                    });
                }

                var client = new OrderProcessingServiceSoapClient();
                int newOrderId = client.SubmitOrderForApproval(serviceCartItems.ToArray());

                Session["Cart"] = null;
                lblStatus.Text = $"Your order has been submitted successfully! Your Order ID is {newOrderId}.";
                BindCart();
            }
        }
    }
}