using System;
using System.Data;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class AdminUsers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string action = Request.QueryString["action"];
            string idParam = Request.QueryString["id"];

            if (!string.IsNullOrEmpty(action) && !string.IsNullOrEmpty(idParam) && int.TryParse(idParam, out int uid))
            {
                if (action.Equals("del", StringComparison.OrdinalIgnoreCase))
                {
                    DbHelper.ExecuteNonQuery("DELETE FROM Cart WHERE UserId = @Id", new[] { DbHelper.Param("@Id", uid) });
                    DbHelper.ExecuteNonQuery("DELETE FROM Wishlist WHERE UserId = @Id", new[] { DbHelper.Param("@Id", uid) });
                    DbHelper.ExecuteNonQuery("UPDATE Orders SET UserId = NULL WHERE UserId = @Id", new[] { DbHelper.Param("@Id", uid) });
                    DbHelper.ExecuteNonQuery("DELETE FROM Users WHERE UserId = @Id", new[] { DbHelper.Param("@Id", uid) });
                }
                Response.Redirect("~/Admin/AdminUsers.aspx", false);
                return;
            }

            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            string sql = "SELECT UserId, FullName, Email, CreatedAt FROM Users ORDER BY UserId DESC";
            DataTable dt = DbHelper.ExecuteQuery(sql);

            if (dt.Rows.Count == 0)
            {
                DbHelper.ExecuteNonQuery("INSERT INTO Users (FullName, Email, Password, CreatedAt) VALUES (N'Demo Customer', 'demo@woodvista.com', 'demo123', GETDATE())");
                dt = DbHelper.ExecuteQuery(sql);
            }

            rptUsers.DataSource = dt;
            rptUsers.DataBind();
        }
    }
}
