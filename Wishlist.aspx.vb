Imports System.Data

Public Class Wishlist
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("UserId") Is Nothing Then
            Dim returnUrl As String = Request.RawUrl
            Response.Redirect("~/Login.aspx?returnUrl=" & Server.UrlEncode(returnUrl), False)
            Return
        End If

        Dim userId As Integer = Convert.ToInt32(Session("UserId"))

        ' Add to Wishlist
        Dim addId As String = Request.QueryString("add")
        If Not String.IsNullOrEmpty(addId) AndAlso IsNumeric(addId) Then
            Dim prodId As Integer = Convert.ToInt32(addId)
            Dim exists = DbHelper.ExecuteScalar("SELECT WishlistId FROM Wishlist WHERE UserId = @UserId AND ProductId = @ProductId", {
                DbHelper.Param("@UserId", userId),
                DbHelper.Param("@ProductId", prodId)
            })
            If exists Is Nothing OrElse IsDBNull(exists) Then
                DbHelper.ExecuteNonQuery("INSERT INTO Wishlist (UserId, ProductId, AddedAt) VALUES (@UserId, @ProductId, GETDATE())", {
                    DbHelper.Param("@UserId", userId),
                    DbHelper.Param("@ProductId", prodId)
                })
            End If
            Response.Redirect("~/Wishlist.aspx", False)
            Return
        End If

        ' Remove from Wishlist
        Dim removeId As String = Request.QueryString("remove")
        If Not String.IsNullOrEmpty(removeId) AndAlso IsNumeric(removeId) Then
            DbHelper.ExecuteNonQuery("DELETE FROM Wishlist WHERE WishlistId = @Id AND UserId = @UserId", {
                DbHelper.Param("@Id", Convert.ToInt32(removeId)),
                DbHelper.Param("@UserId", userId)
            })
            Response.Redirect("~/Wishlist.aspx", False)
            Return
        End If

        If Not IsPostBack Then
            LoadWishlist(userId)
        End If
    End Sub

    Private Sub LoadWishlist(userId As Integer)
        Dim sql As String = "SELECT w.WishlistId, w.ProductId, p.Name, p.Price, ISNULL(p.DiscountPercent, 0) AS DiscountPercent, p.ImageUrl " &
                            "FROM Wishlist w INNER JOIN Products p ON w.ProductId = p.ProductId " &
                            "WHERE w.UserId = @UserId ORDER BY w.WishlistId DESC"

        Dim dt As DataTable = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@UserId", userId)})

        If dt IsNot Nothing AndAlso dt.Rows.Count > 0 Then
            pnlEmptyWishlist.Visible = False
            rptWishlist.Visible = True
            rptWishlist.DataSource = dt
            rptWishlist.DataBind()
            litWishlistCount.Text = $"{dt.Rows.Count} item(s) saved for later."
        Else
            pnlEmptyWishlist.Visible = True
            rptWishlist.Visible = False
            litWishlistCount.Text = "0 items saved for later."
        End If
    End Sub

End Class
