Imports System.Data

Public Class OrderHistory
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("UserId") Is Nothing Then
            Response.Redirect("~/Login.aspx", False)
            Return
        End If

        If Not IsPostBack Then
            LoadUserData()
            LoadUserOrders()
        End If
    End Sub

    Private Sub LoadUserData()
        Dim userId As Integer = Convert.ToInt32(Session("UserId"))
        Dim dt As DataTable = DbHelper.ExecuteQuery("SELECT FullName, ImageUrl FROM Users WHERE UserId = @UserId", {
            DbHelper.Param("@UserId", userId)
        })

        If dt.Rows.Count > 0 Then
            litSidebarName.Text = Server.HtmlEncode(Convert.ToString(dt.Rows(0)("FullName")))
            Dim img As String = If(IsDBNull(dt.Rows(0)("ImageUrl")), "Images/avatar-alex.jpg", Convert.ToString(dt.Rows(0)("ImageUrl")))
            If String.IsNullOrWhiteSpace(img) Then img = "Images/avatar-alex.jpg"
            imgSidebarAvatar.ImageUrl = ResolveUrl("~/" & img.TrimStart("~"c, "/"c))
        ElseIf Session("UserName") IsNot Nothing Then
            litSidebarName.Text = Server.HtmlEncode(Convert.ToString(Session("UserName")))
        End If
    End Sub

    Private Sub LoadUserOrders()
        Dim userId As Integer = Convert.ToInt32(Session("UserId"))
        Dim sql As String = "SELECT OrderId, OrderNumber, FirstName, LastName, ShippingAddress, City, ZipCode, PaymentMethod, TotalAmount, Status, CreatedAt " &
                            "FROM Orders WHERE UserId = @UserId ORDER BY OrderId DESC"
        Dim dt As DataTable = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@UserId", userId)})

        If dt.Rows.Count > 0 Then
            pnlNoOrders.Visible = False
            rptOrders.Visible = True
            rptOrders.DataSource = dt
            rptOrders.DataBind()
        Else
            pnlNoOrders.Visible = True
            rptOrders.Visible = False
        End If
    End Sub

    Protected Sub rptOrders_ItemDataBound(ByVal sender As Object, ByVal e As RepeaterItemEventArgs)
        If e.Item.ItemType = ListItemType.Item OrElse e.Item.ItemType = ListItemType.AlternatingItem Then
            Dim hfOrderId As HiddenField = CType(e.Item.FindControl("hfOrderId"), HiddenField)
            Dim rptOrderItems As Repeater = CType(e.Item.FindControl("rptOrderItems"), Repeater)

            If hfOrderId IsNot Nothing AndAlso rptOrderItems IsNot Nothing Then
                Dim orderId As Integer = Convert.ToInt32(hfOrderId.Value)
                Dim itemsSql As String = "SELECT oi.ProductName, oi.Quantity, oi.UnitPrice, oi.TotalPrice, p.ImageUrl " &
                                         "FROM OrderItems oi LEFT JOIN Products p ON oi.ProductId = p.ProductId " &
                                         "WHERE oi.OrderId = @OrderId"
                Dim itemsDt As DataTable = DbHelper.ExecuteQuery(itemsSql, {DbHelper.Param("@OrderId", orderId)})
                rptOrderItems.DataSource = itemsDt
                rptOrderItems.DataBind()
            End If
        End If
    End Sub

    Public Function GetStatusClass(ByVal status As String) As String
        If String.IsNullOrEmpty(status) Then Return "wv-status-pill status-pending"
        Dim s As String = status.ToLower().Trim()
        Select Case s
            Case "completed", "delivered"
                Return "wv-status-pill status-delivered"
            Case "shipped", "processing"
                Return "wv-status-pill status-processing"
            Case "cancelled"
                Return "wv-status-pill status-cancelled"
            Case Else
                Return "wv-status-pill status-pending"
        End Select
    End Function

    Protected Sub btnSignOut_Click(ByVal sender As Object, ByVal e As EventArgs)
        Session.Clear()
        Session.Abandon()

        If Request.Cookies("WoodVistaUser") IsNot Nothing Then
            Dim c As New HttpCookie("WoodVistaUser")
            c.Expires = DateTime.Now.AddDays(-1)
            Response.Cookies.Add(c)
        End If

        Response.Redirect("~/Login.aspx", False)
    End Sub

End Class
