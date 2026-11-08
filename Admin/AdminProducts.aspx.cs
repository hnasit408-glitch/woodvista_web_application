using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace woodvista.Admin
{
    public partial class AdminProducts : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string action = Request.QueryString["action"];
            string idParam = Request.QueryString["id"];

            if (!string.IsNullOrEmpty(action) && !string.IsNullOrEmpty(idParam) && int.TryParse(idParam, out int prodId))
            {
                if (action.Equals("del", StringComparison.OrdinalIgnoreCase))
                {
                    DbHelper.ExecuteNonQuery("DELETE FROM Cart WHERE ProductId = @Id", new[] { DbHelper.Param("@Id", prodId) });
                    DbHelper.ExecuteNonQuery("DELETE FROM Wishlist WHERE ProductId = @Id", new[] { DbHelper.Param("@Id", prodId) });
                    DbHelper.ExecuteNonQuery("UPDATE OrderItems SET ProductId = NULL WHERE ProductId = @Id", new[] { DbHelper.Param("@Id", prodId) });
                    DbHelper.ExecuteNonQuery("DELETE FROM Products WHERE ProductId = @Id", new[] { DbHelper.Param("@Id", prodId) });
                }
                Response.Redirect("~/Admin/AdminProducts.aspx", false);
                return;
            }

            if (!IsPostBack)
            {
                LoadCategoryFilter();
                LoadProducts();
            }
        }

        private void LoadCategoryFilter()
        {
            ddlCategory.Items.Clear();
            ddlCategory.Items.Add(new ListItem("All Categories", ""));

            DataTable dt = DbHelper.ExecuteQuery("SELECT Name FROM Categories ORDER BY Name ASC");
            foreach (DataRow row in dt.Rows)
            {
                string catName = Convert.ToString(row["Name"]);
                if (!string.IsNullOrWhiteSpace(catName))
                {
                    ddlCategory.Items.Add(new ListItem(catName, catName));
                }
            }
        }

        private void LoadProducts()
        {
            string sql = "SELECT p.ProductId, p.Name, p.Description, p.Specification, p.Price, ISNULL(p.DiscountPercent, 0) AS DiscountPercent, p.ImageUrl, p.Stock, " +
                         "ISNULL(c.Name, 'General') as CategoryName " +
                         "FROM Products p LEFT JOIN Categories c ON p.CategoryId = c.CategoryId " +
                         "ORDER BY p.ProductId DESC";

            DataTable dt = DbHelper.ExecuteQuery(sql);
            rptProducts.DataSource = dt;
            rptProducts.DataBind();
        }
    }
}
