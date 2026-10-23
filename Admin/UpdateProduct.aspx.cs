using System;
using System.IO;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class UpdateProduct : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblStatus.Text = string.Empty;
                lblStatus.Visible = false;

                string id = Request.QueryString["id"];
                LoadProductData(id);
            }
        }

        private void LoadProductData(string id)
        {
            if (id == "2")
            {
                txtProductName.Text = "Arctic White High-Gloss Laminate";
                ddlCategory.SelectedValue = "Laminates";
                txtPrice.Text = "42.50";
                txtStock.Text = "45";
                txtDescription.Text = "Durable, easy-to-clean reflective surface for modern interiors.";
                apPreviewImg.Src = "../Images/laminate.jpg";
            }
            else if (id == "3")
            {
                txtProductName.Text = "Marine Grade Plywood 18mm";
                ddlCategory.SelectedValue = "Plywood";
                txtPrice.Text = "110.00";
                txtStock.Text = "0";
                txtDescription.Text = "Water-resistant structural grade plywood for demanding environments.";
                apPreviewImg.Src = "../Images/plywood.jpg";
            }
            else
            {
                // Default product (Product 1 - Premium Walnut Laminate)
                txtProductName.Text = "Premium Walnut Laminate";
                ddlCategory.SelectedValue = "Laminates";
                txtPrice.Text = "12.50";
                txtStock.Text = "450";
                txtDescription.Text = "High-grade decorative laminate with a realistic walnut wood grain texture. Scratch-resistant and suitable for both residential and commercial interior applications. Available in standard 8×4 feet sheets.";
                apPreviewImg.Src = "../Images/walnut.JPG";
            }
        }

        protected void btnUpdateProduct_Click(object sender, EventArgs e)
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

            if (string.IsNullOrWhiteSpace(description))
            {
                ShowStatus("Description is required.", false);
                return;
            }

            // Image Upload Handling (if new image is selected)
            if (fuProductImage.HasFile)
            {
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
                    string savedFileName = $"{safeBaseName}_{uniqueSuffix}{extension}";
                    string fullPath = Path.Combine(targetFolder, savedFileName);

                    fuProductImage.SaveAs(fullPath);
                    apPreviewImg.Src = "../Images/" + savedFileName;
                }
                catch (Exception ex)
                {
                    ShowStatus("Failed to save product image: " + ex.Message, false);
                    return;
                }
            }

            // Success feedback
            ShowStatus($"Product <strong>{Server.HtmlEncode(productName)}</strong> was updated successfully! <a href=\"AdminProducts.aspx\" style=\"color:#246826; text-decoration:underline; font-weight:600; margin-left:8px;\">View Products &rarr;</a>", true);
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
