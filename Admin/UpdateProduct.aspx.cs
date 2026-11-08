using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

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

                LoadCategories();
                string id = Request.QueryString["id"];
                LoadProductData(id);
            }
        }

        private void LoadCategories()
        {
            ddlCategory.Items.Clear();
            ddlCategory.Items.Add(new ListItem("Select category", ""));

            DataTable dt = DbHelper.ExecuteQuery("SELECT CategoryId, Name FROM Categories ORDER BY Name ASC");
            foreach (DataRow row in dt.Rows)
            {
                ddlCategory.Items.Add(new ListItem(Convert.ToString(row["Name"]), Convert.ToString(row["CategoryId"])));
            }
        }

        private void LoadProductData(string id)
        {
            if (string.IsNullOrEmpty(id) || !int.TryParse(id, out int prodId))
            {
                ShowStatus("Invalid product selected.", false);
                return;
            }

            string sql = "SELECT ProductId, CategoryId, Name, Description, Specification, Price, ISNULL(DiscountPercent, 0) AS DiscountPercent, ImageUrl, Stock " +
                         "FROM Products WHERE ProductId = @Id";

            DataTable dt = DbHelper.ExecuteQuery(sql, new[] { DbHelper.Param("@Id", prodId) });

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                txtProductName.Text = Convert.ToString(row["Name"]);
                txtPrice.Text = Convert.ToDecimal(row["Price"]).ToString("0.00");
                txtStock.Text = Convert.ToString(row["Stock"]);
                txtDiscount.Text = Convert.ToString(row["DiscountPercent"]);
                txtDescription.Text = Convert.ToString(row["Description"]);

                string imgUrl = Convert.ToString(row["ImageUrl"]);
                if (!string.IsNullOrEmpty(imgUrl))
                {
                    apPreviewImg.Src = ResolveUrl("~/" + imgUrl.TrimStart('~', '/'));
                }

                string catId = row["CategoryId"] != DBNull.Value ? Convert.ToString(row["CategoryId"]) : "";
                if (!string.IsNullOrEmpty(catId) && ddlCategory.Items.FindByValue(catId) != null)
                {
                    ddlCategory.ClearSelection();
                    ddlCategory.Items.FindByValue(catId).Selected = true;
                }
            }
            else
            {
                ShowStatus("Product not found.", false);
            }
        }

        protected void btnUpdateProduct_Click(object sender, EventArgs e)
        {
            Page.Validate("Product");

            if (!Page.IsValid)
            {
                return;
            }

            string id = Request.QueryString["id"];
            if (string.IsNullOrEmpty(id) || !int.TryParse(id, out int prodId))
            {
                ShowStatus("Invalid product ID.", false);
                return;
            }

            string productName = txtProductName.Text.Trim();
            string category = ddlCategory.SelectedValue;
            string rawPrice = txtPrice.Text.Trim().Replace("₹", "").Replace("$", "").Trim();
            string rawStock = txtStock.Text.Trim();
            string description = txtDescription.Text.Trim();
            string newImagePath = null;

            if (string.IsNullOrWhiteSpace(description))
            {
                ShowStatus("Description is required.", false);
                return;
            }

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

                    string rootImages = @"C:\Users\Dhruvi\source\repos\WebApp\Images";
                    if (Directory.Exists(rootImages))
                    {
                        File.Copy(fullPath, Path.Combine(rootImages, savedFileName), true);
                    }

                    newImagePath = "Images/" + savedFileName;
                    apPreviewImg.Src = ResolveUrl("~/" + newImagePath);
                }
                catch (Exception ex)
                {
                    ShowStatus("Failed to save product image: " + ex.Message, false);
                    return;
                }
            }

            try
            {
                decimal.TryParse(rawPrice, out decimal price);
                int.TryParse(rawStock, out int stock);
                int.TryParse(txtDiscount.Text.Trim(), out int discountPercent);
                if (discountPercent < 0 || discountPercent > 90) discountPercent = 0;

                int categoryId = 1;
                if (!int.TryParse(category, out categoryId))
                {
                    categoryId = 1;
                }

                string updateSql = "UPDATE Products SET " +
                                   "Name = @Name, " +
                                   "CategoryId = @CatId, " +
                                   "Description = @Desc, " +
                                   "Specification = @Name, " +
                                   "Price = @Price, " +
                                   "DiscountPercent = @Disc, " +
                                   "Stock = @Stock " +
                                   (newImagePath != null ? ", ImageUrl = @Img " : " ") +
                                   "WHERE ProductId = @Id";

                var parameters = new List<SqlParameter>
                {
                    DbHelper.Param("@Name", productName),
                    DbHelper.Param("@CatId", categoryId),
                    DbHelper.Param("@Desc", description),
                    DbHelper.Param("@Price", price),
                    DbHelper.Param("@Disc", discountPercent),
                    DbHelper.Param("@Stock", stock),
                    DbHelper.Param("@Id", prodId)
                };

                if (newImagePath != null)
                {
                    parameters.Add(DbHelper.Param("@Img", newImagePath));
                }

                DbHelper.ExecuteNonQuery(updateSql, parameters.ToArray());

                ShowStatus($"Product <strong>{Server.HtmlEncode(productName)}</strong> was updated successfully! <a href=\"AdminProducts.aspx\" style=\"color:#246826; text-decoration:underline; font-weight:600; margin-left:8px;\">View Products &rarr;</a>", true);
            }
            catch (Exception ex)
            {
                ShowStatus("Failed to update product in database: " + ex.Message, false);
            }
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
