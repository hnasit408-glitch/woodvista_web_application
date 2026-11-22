Public Class Site1
    Inherits System.Web.UI.MasterPage

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            If Session("UserId") IsNot Nothing Then
                phAnonymous.Visible = False
                phLoggedIn.Visible = True

                Dim userName As String = Convert.ToString(Session("UserName"))
                If String.IsNullOrEmpty(userName) Then userName = "My Account"
                ' Shorten if too long
                If userName.Length > 12 Then
                    userName = userName.Substring(0, 10) & ".."
                End If
                litNavUserName.Text = Server.HtmlEncode(userName)
            Else
                phAnonymous.Visible = True
                phLoggedIn.Visible = False
            End If
        End If
    End Sub

    Public Function GetNavLinkClass(ByVal pageName As String) As String
        Dim currentPath As String = Request.AppRelativeCurrentExecutionFilePath
        Dim currentPage As String = System.IO.Path.GetFileName(currentPath)
        If String.IsNullOrEmpty(currentPage) OrElse currentPage.Equals("~", StringComparison.OrdinalIgnoreCase) Then
            currentPage = "Default.aspx"
        End If
        If String.Equals(currentPage, pageName, StringComparison.OrdinalIgnoreCase) Then
            Return "wv-nav-link active"
        End If
        Return "wv-nav-link"
    End Function

End Class
