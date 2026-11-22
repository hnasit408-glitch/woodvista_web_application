Imports System.Data

Public Class Products
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadProducts()
        End If
    End Sub

    Private Sub LoadProducts()
        Dim catParam As String = Request.QueryString("cat")
        Dim dt As DataTable

        If Not String.IsNullOrEmpty(catParam) AndAlso IsNumeric(catParam) Then
            Dim catId As Integer = Convert.ToInt32(catParam)

            ' Get category name
            Dim catNameObj = DbHelper.ExecuteScalar("SELECT Name FROM Categories WHERE CategoryId = @CatId", {DbHelper.Param("@CatId", catId)})
            If catNameObj IsNot Nothing AndAlso Not IsDBNull(catNameObj) Then
                litCollectionTitle.Text = Convert.ToString(catNameObj)
                litCollectionSubtitle.Text = "Browse all materials under " & Convert.ToString(catNameObj)
            End If

            Dim sql As String = "SELECT ProductId, CategoryId, Name, Description, Specification, Price, ISNULL(DiscountPercent, 0) AS DiscountPercent, ImageUrl, Stock FROM Products WHERE CategoryId = @CatId ORDER BY ProductId ASC"
            dt = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@CatId", catId)})
        Else
            litCollectionTitle.Text = "Our Collection"
            litCollectionSubtitle.Text = "Premium plywood, veneers, laminates and solid timber for your projects."
            Dim sql As String = "SELECT ProductId, CategoryId, Name, Description, Specification, Price, ISNULL(DiscountPercent, 0) AS DiscountPercent, ImageUrl, Stock FROM Products ORDER BY ProductId ASC"
            dt = DbHelper.ExecuteQuery(sql)
        End If

        If dt IsNot Nothing AndAlso dt.Rows.Count > 0 Then
            pnlNoProducts.Visible = False
            rptProducts.Visible = True
            rptProducts.DataSource = dt
            rptProducts.DataBind()
        Else
            pnlNoProducts.Visible = True
            rptProducts.Visible = False
        End If
    End Sub

End Class
