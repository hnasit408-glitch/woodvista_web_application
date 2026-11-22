Imports System.Data

Public Class Categories
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadCategories()
        End If
    End Sub

    Private Sub LoadCategories()
        Dim sql As String = "SELECT CategoryId, Name, Description, ImageUrl FROM Categories ORDER BY CategoryId ASC"
        Dim dt As DataTable = DbHelper.ExecuteQuery(sql)
        rptCategories.DataSource = dt
        rptCategories.DataBind()
    End Sub

End Class
