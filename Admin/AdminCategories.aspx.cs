using System;
using System.Data;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class AdminCategories : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string action = Request.QueryString["action"];
            string idParam = Request.QueryString["id"];

            if (!string.IsNullOrEmpty(action) && !string.IsNullOrEmpty(idParam) && int.TryParse(idParam, out int catId))
            {
                if (action.Equals("del", StringComparison.OrdinalIgnoreCase))
                {
                    // Update products category to null first so no FK violation
                    DbHelper.ExecuteNonQuery("UPDATE Products SET CategoryId = NULL WHERE CategoryId = @Id", new[] {
                        DbHelper.Param("@Id", catId)
                    });

                    DbHelper.ExecuteNonQuery("DELETE FROM Categories WHERE CategoryId = @Id", new[] {
                        DbHelper.Param("@Id", catId)
                    });
                }
                Response.Redirect("~/Admin/AdminCategories.aspx", false);
                return;
            }

            if (!IsPostBack)
            {
                LoadCategories();
            }
        }

        private void LoadCategories()
        {
            string sql = "SELECT c.CategoryId, c.Name, c.Description, c.ImageUrl, " +
                         "(SELECT COUNT(*) FROM Products p WHERE p.CategoryId = c.CategoryId) AS ProductCount " +
                         "FROM Categories c " +
                         "ORDER BY c.CategoryId DESC";

            DataTable dt = DbHelper.ExecuteQuery(sql);

            rptCategories.DataSource = dt;
            rptCategories.DataBind();
        }
    }
}
