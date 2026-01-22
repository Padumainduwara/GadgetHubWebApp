using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GadgetHub.Client.OrderRef;

namespace GadgetHub.Client
{
    public partial class OrderPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void PlaceOrderButton_Click(object sender, EventArgs e)
        {
            var orderClient = new OrderServiceSoapClient();
            Quotation bestQuote = orderClient.PlaceOrder("PROD123");
            if (bestQuote != null && bestQuote.DistributorName != null)
            {
                ResultLabel.Text = $"Best deal found! Order with {bestQuote.DistributorName} at ${bestQuote.Price}.";
            }
            else
            {
                ResultLabel.Text = "Sorry, this product is out of stock.";
            }
        }
    }
}