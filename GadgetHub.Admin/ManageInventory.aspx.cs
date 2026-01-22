using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GadgetHub.Admin.InventoryAdminRef;

namespace GadgetHub.Admin
{
    public partial class ManageInventory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PopulateProductsDropdown();
                PopulateDistributorsDropdown();
                BindInventoryGrid();
            }
        }

        private void PopulateProductsDropdown()
        {
            var client = new InventoryManagementServiceSoapClient();
            ddlProducts.DataSource = client.GetProductList();
            ddlProducts.DataTextField = "ProductName";
            ddlProducts.DataValueField = "ProductID";
            ddlProducts.DataBind();
        }

        private void PopulateDistributorsDropdown()
        {
            var client = new InventoryManagementServiceSoapClient();
            ddlDistributors.DataSource = client.GetDistributorList();
            ddlDistributors.DataTextField = "DistributorName";
            ddlDistributors.DataValueField = "DistributorID";
            ddlDistributors.DataBind();
        }

        private void BindInventoryGrid()
        {
            var client = new InventoryManagementServiceSoapClient();
            gvInventory.DataSource = client.GetAllInventory();
            gvInventory.DataBind();
        }

        protected void btnAddInventory_Click(object sender, EventArgs e)
        {
            var client = new InventoryManagementServiceSoapClient();
            string productId = ddlProducts.SelectedValue;
            int distributorId = Convert.ToInt32(ddlDistributors.SelectedValue);
            decimal price = Convert.ToDecimal(txtPrice.Text);
            int stock = Convert.ToInt32(txtStock.Text);

            client.CreateInventoryItem(productId, distributorId, price, stock);

            lblStatus.Text = "Inventory item added successfully!";
            BindInventoryGrid();
        }

        protected void gvInventory_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int inventoryId = Convert.ToInt32(gvInventory.DataKeys[e.RowIndex].Value);

            var client = new InventoryManagementServiceSoapClient();
            client.DeleteInventoryItem(inventoryId);

            lblStatus.Text = "Inventory item deleted successfully!";
            BindInventoryGrid();
        }
    }
}