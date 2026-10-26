Public Class Contact
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' Fields remain empty on initial load so placeholders are displayed
    End Sub

    Protected Sub btnSendMessage_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnSendMessage.Click
        Page.Validate("ContactGroup")
        If Not Page.IsValid Then
            Return
        End If

        ' Message sent successfully -> redirect to Default.aspx
        Response.Redirect("Default.aspx")
    End Sub

End Class
