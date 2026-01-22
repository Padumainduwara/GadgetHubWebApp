using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GadgetHub.Admin.ProductAdminRef;

namespace GadgetHub.Admin
{
    public partial class ManageProducts : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        private void BindGrid()
        {
            // Create a client to call the ProductManagementService
            var client = new ProductManagementServiceSoapClient();
            gvProducts.DataSource = client.GetAllProducts();
            gvProducts.DataBind();
        }

        private void ClearForm()
        {
            txtProductID.Text = "";
            txtProductName.Text = "";
            txtDescription.Text = "";
            lblStatus.Text = "";
            txtProductID.Enabled = true;
            gvProducts.SelectedIndex = -1;
        }

        protected void gvProducts_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Populate textboxes when a row is selected in the GridView
            txtProductID.Text = gvProducts.SelectedRow.Cells[1].Text;
            txtProductName.Text = gvProducts.SelectedRow.Cells[2].Text;
            txtDescription.Text = gvProducts.SelectedRow.Cells[3].Text;
            lblStatus.Text = "Product selected for editing.";
            txtProductID.Enabled = false; // Prevent changing the Product ID when updating
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            var client = new ProductManagementServiceSoapClient();
            var newProduct = new Product
            {
                ProductID = txtProductID.Text,
                ProductName = txtProductName.Text,
                Description = txtDescription.Text
            };
            client.CreateProduct(newProduct);
            lblStatus.Text = "New product added successfully!";
            BindGrid();
            ClearForm();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            var client = new ProductManagementServiceSoapClient();
            var updatedProduct = new Product
            {
                ProductID = txtProductID.Text,
                ProductName = txtProductName.Text,
                Description = txtDescription.Text
            };
            client.UpdateProduct(updatedProduct);
            lblStatus.Text = "Product updated successfully!";
            BindGrid();
            ClearForm();
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            var client = new ProductManagementServiceSoapClient();
            client.DeleteProduct(txtProductID.Text);
            lblStatus.Text = "Product deleted successfully!";
            BindGrid();
            ClearForm();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }
    }
}