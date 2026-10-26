Imports System
Imports System.Web.UI

Public Class Search
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        ' Search is handled entirely client-side via JavaScript.
        ' The query string ?q= is read by JS on the page.
    End Sub

End Class
