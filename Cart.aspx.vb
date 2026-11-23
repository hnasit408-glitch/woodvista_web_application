Imports System.Data

Public Class Cart
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("UserId") Is Nothing Then
            Dim returnUrl As String = Request.RawUrl
            Response.Redirect("~/Login.aspx?returnUrl=" & Server.UrlEncode(returnUrl), False)
            Return
        End If

        Dim userId As Integer = Convert.ToInt32(Session("UserId"))

        Dim addId As String = Request.QueryString("add")
        Dim action As String = Request.QueryString("action")
        Dim idParam As String = Request.QueryString("id")

        If Not String.IsNullOrEmpty(addId) AndAlso IsNumeric(addId) Then
            AddToCart(userId, Convert.ToInt32(addId))
            Response.Redirect("~/Cart.aspx", False)
            Return
        End If

        If Not String.IsNullOrEmpty(action) AndAlso Not String.IsNullOrEmpty(idParam) AndAlso IsNumeric(idParam) Then
            Dim cartId As Integer = Convert.ToInt32(idParam)
            Select Case action.ToLower()
                Case "inc"
                    DbHelper.ExecuteNonQuery("UPDATE Cart SET Quantity = Quantity + 1 WHERE CartId = @Id AND UserId = @UserId", {
                        DbHelper.Param("@Id", cartId),
                        DbHelper.Param("@UserId", userId)
                    })
                Case "dec"
                    Dim currQtyObj = DbHelper.ExecuteScalar("SELECT Quantity FROM Cart WHERE CartId = @Id AND UserId = @UserId", {
                        DbHelper.Param("@Id", cartId),
                        DbHelper.Param("@UserId", userId)
                    })
                    If currQtyObj IsNot Nothing AndAlso Convert.ToInt32(currQtyObj) > 1 Then
                        DbHelper.ExecuteNonQuery("UPDATE Cart SET Quantity = Quantity - 1 WHERE CartId = @Id AND UserId = @UserId", {
                            DbHelper.Param("@Id", cartId),
                            DbHelper.Param("@UserId", userId)
                        })
                    Else
                        DbHelper.ExecuteNonQuery("DELETE FROM Cart WHERE CartId = @Id AND UserId = @UserId", {
                            DbHelper.Param("@Id", cartId),
                            DbHelper.Param("@UserId", userId)
                        })
                    End If
                Case "del"
                    DbHelper.ExecuteNonQuery("DELETE FROM Cart WHERE CartId = @Id AND UserId = @UserId", {
                        DbHelper.Param("@Id", cartId),
                        DbHelper.Param("@UserId", userId)
                    })
            End Select
            Response.Redirect("~/Cart.aspx", False)
            Return
        End If

        If Not IsPostBack Then
            LoadCart(userId)
        End If
    End Sub

    Private Sub AddToCart(userId As Integer, productId As Integer)
        Dim existingCartId = DbHelper.ExecuteScalar("SELECT CartId FROM Cart WHERE UserId = @UserId AND ProductId = @ProductId", {
            DbHelper.Param("@UserId", userId),
            DbHelper.Param("@ProductId", productId)
        })

        If existingCartId IsNot Nothing AndAlso Not IsDBNull(existingCartId) Then
            DbHelper.ExecuteNonQuery("UPDATE Cart SET Quantity = Quantity + 1 WHERE CartId = @Id", {
                DbHelper.Param("@Id", Convert.ToInt32(existingCartId))
            })
        Else
            DbHelper.ExecuteNonQuery("INSERT INTO Cart (UserId, ProductId, Quantity, AddedAt) VALUES (@UserId, @ProductId, 1, GETDATE())", {
                DbHelper.Param("@UserId", userId),
                DbHelper.Param("@ProductId", productId)
            })
        End If
    End Sub

    Private Sub LoadCart(userId As Integer)
        Dim sql As String = "SELECT c.CartId, c.ProductId, c.Quantity, p.Name, p.Price, ISNULL(p.DiscountPercent, 0) AS DiscountPercent, p.ImageUrl " &
                            "FROM Cart c INNER JOIN Products p ON c.ProductId = p.ProductId " &
                            "WHERE c.UserId = @UserId ORDER BY c.CartId DESC"

        Dim dt As DataTable = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@UserId", userId)})

        If dt IsNot Nothing AndAlso dt.Rows.Count > 0 Then
            pnlEmptyCart.Visible = False
            pnlCartContent.Visible = True

            rptCart.DataSource = dt
            rptCart.DataBind()

            Dim subtotal As Decimal = 0
            Dim totalSavings As Decimal = 0
            Dim totalItems As Integer = 0

            For Each row As DataRow In dt.Rows
                Dim qty As Integer = Convert.ToInt32(row("Quantity"))
                Dim price As Decimal = Convert.ToDecimal(row("Price"))
                Dim discPct As Integer = DbHelper.ToDiscountPercent(row("DiscountPercent"))
                Dim unitPrice As Decimal = DbHelper.GetDiscountedPrice(price, discPct)
                subtotal += (unitPrice * qty)
                totalSavings += ((price - unitPrice) * qty)
                totalItems += qty
            Next

            If totalSavings > 0 Then
                pnlOfferSavings.Visible = True
                litOfferSavings.Text = String.Format("{0:N2}", totalSavings)
            Else
                pnlOfferSavings.Visible = False
            End If

            Dim tax As Decimal = Math.Round(subtotal * 0.08D, 2)
            Dim total As Decimal = subtotal + tax

            litItemCount.Text = totalItems.ToString()
            litSubtotal.Text = String.Format("{0:N2}", subtotal)
            litTax.Text = String.Format("{0:N2}", tax)
            litTotal.Text = String.Format("{0:N2}", total)
        Else
            pnlEmptyCart.Visible = True
            pnlCartContent.Visible = False
        End If
    End Sub

End Class
