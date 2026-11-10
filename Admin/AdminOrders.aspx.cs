using System;
using System.Data;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class AdminOrders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string action = Request.QueryString["action"];
            string idParam = Request.QueryString["id"];

            if (!string.IsNullOrEmpty(action) && !string.IsNullOrEmpty(idParam) && int.TryParse(idParam, out int orderId))
            {
                if (action.Equals("del", StringComparison.OrdinalIgnoreCase))
                {
                    DbHelper.ExecuteNonQuery("DELETE FROM OrderItems WHERE OrderId = @Id", new[] { DbHelper.Param("@Id", orderId) });
                    DbHelper.ExecuteNonQuery("DELETE FROM Orders WHERE OrderId = @Id", new[] { DbHelper.Param("@Id", orderId) });
                }
                Response.Redirect("~/Admin/AdminOrders.aspx", false);
                return;
            }

            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            string sql = "SELECT OrderId, OrderNumber, FirstName, LastName, PaymentMethod, TotalAmount, Status, CreatedAt FROM Orders ORDER BY OrderId DESC";
            DataTable dt = DbHelper.ExecuteQuery(sql);

            if (dt.Rows.Count == 0)
            {
                // Seed an initial demo order if none exists
                DbHelper.ExecuteNonQuery("INSERT INTO Orders (UserId, OrderNumber, FirstName, LastName, ShippingAddress, City, ZipCode, PaymentMethod, Subtotal, ShippingCharge, Tax, TotalAmount, Status, CreatedAt) " +
                                         "VALUES (NULL, 'WV-20241042', 'John', 'Doe', '42 Timberland Blvd', 'Ahmedabad', '380015', 'Cash on Delivery', 3450.00, 0.00, 276.00, 3726.00, 'Processing', GETDATE())");
                dt = DbHelper.ExecuteQuery(sql);
            }

            rptOrders.DataSource = dt;
            rptOrders.DataBind();
        }
    }
}
