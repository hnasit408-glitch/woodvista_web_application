using System;
using System.IO;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class AddProduct : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblStatus.Text = string.Empty;
                lblStatus.Visible = false;
            }
        }

        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            Page.Validate("Product");

            if (!Page.IsValid)
            {
                return;
            }

            string productName = txtProductName.Text.Trim();
            string category = ddlCategory.SelectedValue;
            string rawPrice = txtPrice.Text.Trim().Replace("₹", "").Replace("$", "").Trim();
            string rawStock = txtStock.Text.Trim();
            string description = txtDescription.Text.Trim();
            string savedFileName = string.Empty;

            if (string.IsNullOrWhiteSpace(description))
            {
                ShowStatus("Description is required.", false);
                return;
            }

            // Image Upload Handling
            if (!fuProductImage.HasFile)
            {
                ShowStatus("Product image is required.", false);
                return;
            }

            string extension = Path.GetExtension(fuProductImage.FileName).ToLower();
            string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp", ".gif", ".svg" };

            if (Array.IndexOf(allowedExtensions, extension) == -1)
            {
                ShowStatus("Only SVG, PNG, JPG or GIF images are allowed.", false);
                return;
            }

            if (fuProductImage.PostedFile.ContentLength > 5 * 1024 * 1024)
            {
                ShowStatus("Uploaded image size must not exceed 5 MB.", false);
                return;
            }

            try
            {
                string targetFolder = Server.MapPath("~/Images/");
                if (!Directory.Exists(targetFolder))
                {
                    Directory.CreateDirectory(targetFolder);
                }

                string safeBaseName = Path.GetFileNameWithoutExtension(fuProductImage.FileName);
                string uniqueSuffix = DateTime.Now.ToString("yyyyMMddHHmmssfff");
                savedFileName = $"{safeBaseName}_{uniqueSuffix}{extension}";
                string fullPath = Path.Combine(targetFolder, savedFileName);

                fuProductImage.SaveAs(fullPath);
            }
            catch (Exception ex)
            {
                ShowStatus("Failed to save product image: " + ex.Message, false);
                return;
            }

            // Success feedback
            ShowStatus($"Product <strong>{Server.HtmlEncode(productName)}</strong> was added successfully! <a href=\"AdminProducts.aspx\" style=\"color:#246826; text-decoration:underline; font-weight:600; margin-left:8px;\">View Products &rarr;</a>", true);

            // Reset inputs for next addition
            txtProductName.Text = string.Empty;
            ddlCategory.SelectedIndex = 0;
            txtPrice.Text = string.Empty;
            txtStock.Text = string.Empty;
            txtDescription.Text = string.Empty;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/AdminProducts.aspx");
        }

        private void ShowStatus(string message, bool isSuccess)
        {
            lblStatus.Visible = true;
            string alertClass = isSuccess ? "ap-alert ap-alert-success" : "ap-alert ap-alert-danger";
            lblStatus.Text = $"<div class=\"{alertClass}\"><span>{message}</span></div>";
        }
    }
}
