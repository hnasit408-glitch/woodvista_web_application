Imports System.Data

Public Class _Default
    Inherits Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadFeaturedProducts()
        End If
    End Sub

    Private Sub LoadFeaturedProducts()
        Dim sql As String = "SELECT TOP 4 ProductId, Name, Specification, Price, ISNULL(DiscountPercent, 0) AS DiscountPercent, ImageUrl FROM Products ORDER BY ProductId ASC"
        Dim dt As DataTable = DbHelper.ExecuteQuery(sql)
        rptFeatured.DataSource = dt
        rptFeatured.DataBind()
    End Sub

End Class
