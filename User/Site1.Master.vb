Public Class Site1
    Inherits System.Web.UI.MasterPage

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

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
