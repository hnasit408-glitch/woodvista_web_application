Imports System.Data

Public Class Offers
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadOffers()
        End If
    End Sub

    Private Sub LoadOffers()
        Dim sql As String = "SELECT ProductId, CategoryId, Name, Description, Specification, Price, ISNULL(DiscountPercent, 0) AS DiscountPercent, ImageUrl, Stock " &
                            "FROM Products WHERE ISNULL(DiscountPercent, 0) > 0 ORDER BY DiscountPercent DESC, ProductId ASC"
        Dim dt As DataTable = DbHelper.ExecuteQuery(sql)

        If dt IsNot Nothing AndAlso dt.Rows.Count > 0 Then
            pnlNoOffers.Visible = False
            rptOffers.Visible = True
            rptOffers.DataSource = dt
            rptOffers.DataBind()
        Else
            pnlNoOffers.Visible = True
            rptOffers.Visible = False
        End If
    End Sub

End Class
