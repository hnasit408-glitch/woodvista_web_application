Imports System.Data

Public Class OrderConfirmation
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadOrderDetails()
        End If
    End Sub

    Private Sub LoadOrderDetails()
        Dim idParam As String = Request.QueryString("id")
        If String.IsNullOrEmpty(idParam) OrElse Not IsNumeric(idParam) Then
            Return
        End If

        Dim orderId As Integer = Convert.ToInt32(idParam)

        ' Load order header
        Dim orderDt As DataTable = DbHelper.ExecuteQuery("SELECT OrderNumber, PaymentMethod, TotalAmount FROM Orders WHERE OrderId = @Id", {
            DbHelper.Param("@Id", orderId)
        })

        If orderDt.Rows.Count > 0 Then
            Dim row As DataRow = orderDt.Rows(0)
            litOrderNumber.Text = "#" & Convert.ToString(row("OrderNumber"))
            litPaymentMethod.Text = Convert.ToString(row("PaymentMethod"))
            litOrderTotal.Text = String.Format("{0:N2}", Convert.ToDecimal(row("TotalAmount")))

            ' Load order items
            Dim itemsSql As String = "SELECT oi.ProductName, oi.Quantity, oi.TotalPrice, p.ImageUrl " &
                                     "FROM OrderItems oi LEFT JOIN Products p ON oi.ProductId = p.ProductId " &
                                     "WHERE oi.OrderId = @OrderId"
            Dim itemsDt As DataTable = DbHelper.ExecuteQuery(itemsSql, {DbHelper.Param("@OrderId", orderId)})
            rptOrderedItems.DataSource = itemsDt
            rptOrderedItems.DataBind()
        End If
    End Sub

End Class
