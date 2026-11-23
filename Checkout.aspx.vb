Imports System.Data

Public Class Checkout
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("UserId") Is Nothing Then
            Response.Redirect("~/Login.aspx?returnUrl=" & Server.UrlEncode(Request.RawUrl), False)
            Return
        End If

        Dim userId As Integer = Convert.ToInt32(Session("UserId"))

        If Not IsPostBack Then
            PreFillUserData(userId)
            LoadOrderSummary(userId)
        End If
    End Sub

    Private Sub PreFillUserData(userId As Integer)
        Dim dt As DataTable = DbHelper.ExecuteQuery("SELECT FullName, Address FROM Users WHERE UserId = @Id", {DbHelper.Param("@Id", userId)})
        If dt.Rows.Count > 0 Then
            Dim name As String = Convert.ToString(dt.Rows(0)("FullName"))
            Dim parts = name.Split(" "c)
            If parts.Length > 0 AndAlso String.IsNullOrEmpty(txtFirstName.Text) Then
                txtFirstName.Text = parts(0)
            End If
            If parts.Length > 1 AndAlso String.IsNullOrEmpty(txtLastName.Text) Then
                txtLastName.Text = String.Join(" ", parts.Skip(1))
            End If

            Dim address As String = If(IsDBNull(dt.Rows(0)("Address")), "", Convert.ToString(dt.Rows(0)("Address")))
            If Not String.IsNullOrEmpty(address) AndAlso String.IsNullOrEmpty(txtAddress.Text) Then
                txtAddress.Text = address
            End If
        End If
    End Sub

    Private Sub LoadOrderSummary(userId As Integer)
        Dim sql As String = "SELECT c.CartId, c.Quantity, p.ProductId, p.Name, p.Price, ISNULL(p.DiscountPercent, 0) AS DiscountPercent, p.ImageUrl " &
                            "FROM Cart c INNER JOIN Products p ON c.ProductId = p.ProductId " &
                            "WHERE c.UserId = @UserId"
        Dim dt As DataTable = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@UserId", userId)})

        If dt.Rows.Count = 0 Then
            Response.Redirect("~/Cart.aspx", False)
            Return
        End If

        rptCheckoutItems.DataSource = dt
        rptCheckoutItems.DataBind()

        Dim subtotal As Decimal = 0
        For Each row As DataRow In dt.Rows
            Dim unitPrice As Decimal = DbHelper.GetDiscountedPrice(Convert.ToDecimal(row("Price")), DbHelper.ToDiscountPercent(row("DiscountPercent")))
            subtotal += unitPrice * Convert.ToInt32(row("Quantity"))
        Next

        Dim tax As Decimal = Math.Round(subtotal * 0.08D, 2)
        Dim shipping As Decimal = 0.0D
        Dim total As Decimal = subtotal + tax + shipping

        litSubtotal.Text = String.Format("{0:N2}", subtotal)
        litTax.Text = String.Format("{0:N2}", tax)
        litShipping.Text = If(shipping = 0, "Free", String.Format("&#8377;{0:N2}", shipping))
        litTotal.Text = String.Format("{0:N2}", total)
    End Sub

    Protected Sub btnPlaceOrder_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnPlaceOrder.Click
        Page.Validate("CheckoutGroup")
        If Not Page.IsValid Then
            Return
        End If

        Dim userId As Integer = Convert.ToInt32(Session("UserId"))

        Dim sql As String = "SELECT c.Quantity, p.ProductId, p.Name, p.Price, ISNULL(p.DiscountPercent, 0) AS DiscountPercent " &
                            "FROM Cart c INNER JOIN Products p ON c.ProductId = p.ProductId " &
                            "WHERE c.UserId = @UserId"
        Dim dt As DataTable = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@UserId", userId)})

        If dt.Rows.Count = 0 Then
            Response.Redirect("~/Cart.aspx", False)
            Return
        End If

        Dim subtotal As Decimal = 0
        For Each row As DataRow In dt.Rows
            Dim unitPrice As Decimal = DbHelper.GetDiscountedPrice(Convert.ToDecimal(row("Price")), DbHelper.ToDiscountPercent(row("DiscountPercent")))
            subtotal += unitPrice * Convert.ToInt32(row("Quantity"))
        Next

        Dim tax As Decimal = Math.Round(subtotal * 0.08D, 2)
        Dim shipping As Decimal = 0.0D
        Dim totalAmount As Decimal = subtotal + tax + shipping

        Dim orderNumber As String = "WV-" & DateTime.Now.ToString("yyyyMMdd") & "-" & New Random().Next(1000, 9999).ToString()

        Dim insertOrderSql As String = "INSERT INTO Orders (UserId, OrderNumber, FirstName, LastName, ShippingAddress, City, ZipCode, PaymentMethod, Subtotal, ShippingCharge, Tax, PromoCode, DiscountAmount, TotalAmount, Status, CreatedAt) " &
                                       "VALUES (@UserId, @OrderNumber, @FirstName, @LastName, @ShippingAddress, @City, @ZipCode, @PaymentMethod, @Subtotal, @ShippingCharge, @Tax, @PromoCode, @DiscountAmount, @TotalAmount, 'Processing', GETDATE()); " &
                                       "SELECT SCOPE_IDENTITY();"

        Dim orderIdObj = DbHelper.ExecuteScalar(insertOrderSql, {
            DbHelper.Param("@UserId", userId),
            DbHelper.Param("@OrderNumber", orderNumber),
            DbHelper.Param("@FirstName", txtFirstName.Text.Trim()),
            DbHelper.Param("@LastName", txtLastName.Text.Trim()),
            DbHelper.Param("@ShippingAddress", txtAddress.Text.Trim()),
            DbHelper.Param("@City", txtCity.Text.Trim()),
            DbHelper.Param("@ZipCode", txtZipCode.Text.Trim()),
            DbHelper.Param("@PaymentMethod", "Cash on Delivery"),
            DbHelper.Param("@Subtotal", subtotal),
            DbHelper.Param("@ShippingCharge", shipping),
            DbHelper.Param("@Tax", tax),
            DbHelper.Param("@PromoCode", DBNull.Value),
            DbHelper.Param("@DiscountAmount", 0D),
            DbHelper.Param("@TotalAmount", totalAmount)
        })

        Dim orderId As Integer = Convert.ToInt32(orderIdObj)

        For Each row As DataRow In dt.Rows
            Dim prodId As Integer = Convert.ToInt32(row("ProductId"))
            Dim prodName As String = Convert.ToString(row("Name"))
            Dim qty As Integer = Convert.ToInt32(row("Quantity"))
            Dim price As Decimal = DbHelper.GetDiscountedPrice(Convert.ToDecimal(row("Price")), DbHelper.ToDiscountPercent(row("DiscountPercent")))
            Dim itemTotal As Decimal = price * qty

            Dim insertItemSql As String = "INSERT INTO OrderItems (OrderId, ProductId, ProductName, Quantity, UnitPrice, TotalPrice) " &
                                          "VALUES (@OrderId, @ProductId, @ProductName, @Quantity, @UnitPrice, @TotalPrice)"
            DbHelper.ExecuteNonQuery(insertItemSql, {
                DbHelper.Param("@OrderId", orderId),
                DbHelper.Param("@ProductId", prodId),
                DbHelper.Param("@ProductName", prodName),
                DbHelper.Param("@Quantity", qty),
                DbHelper.Param("@UnitPrice", price),
                DbHelper.Param("@TotalPrice", itemTotal)
            })

            DbHelper.ExecuteNonQuery("UPDATE Products SET Stock = CASE WHEN Stock >= @Q THEN Stock - @Q ELSE 0 END WHERE ProductId = @PId", {
                DbHelper.Param("@Q", qty),
                DbHelper.Param("@PId", prodId)
            })
        Next

        DbHelper.ExecuteNonQuery("DELETE FROM Cart WHERE UserId = @UserId", {DbHelper.Param("@UserId", userId)})
        Session.Remove("AppliedPromoCode")

        Response.Redirect("~/OrderConfirmation.aspx?id=" & orderId, False)
    End Sub

End Class
