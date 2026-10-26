Public Class Checkout
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' Leave fields empty so placeholders are displayed
    End Sub

    Protected Sub btnPlaceOrder_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnPlaceOrder.Click
        Page.Validate("CheckoutGroup")
        If Not Page.IsValid Then
            Return
        End If

        ' Order placed successfully -> redirect to Order Confirmation page
        Response.Redirect("OrderConfirmation.aspx")
    End Sub

End Class
