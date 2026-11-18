Imports System
Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Module DbHelper

    Public Function GetConnectionString() As String
        Dim connSettings = ConfigurationManager.ConnectionStrings("WoodVistaDB")
        If connSettings IsNot Nothing Then
            Return connSettings.ConnectionString
        End If
        Return "Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\woodvista.mdf;Integrated Security=True;Connect Timeout=30"
    End Function

    Public Function GetConnection() As SqlConnection
        Dim conn As New SqlConnection(GetConnectionString())
        If conn.State <> ConnectionState.Open Then
            conn.Open()
        End If
        Return conn
    End Function

    Public Function ExecuteQuery(query As String, Optional parameters As SqlParameter() = Nothing) As DataTable
        Dim dt As New DataTable()
        Using conn = GetConnection()
            Using cmd As New SqlCommand(query, conn)
                If parameters IsNot Nothing Then
                    cmd.Parameters.AddRange(parameters)
                End If
                Using da As New SqlDataAdapter(cmd)
                    da.Fill(dt)
                End Using
            End Using
        End Using
        Return dt
    End Function

    Public Function ExecuteNonQuery(query As String, Optional parameters As SqlParameter() = Nothing) As Integer
        Using conn = GetConnection()
            Using cmd As New SqlCommand(query, conn)
                If parameters IsNot Nothing Then
                    cmd.Parameters.AddRange(parameters)
                End If
                Return cmd.ExecuteNonQuery()
            End Using
        End Using
    End Function

    Public Function ExecuteScalar(query As String, Optional parameters As SqlParameter() = Nothing) As Object
        Using conn = GetConnection()
            Using cmd As New SqlCommand(query, conn)
                If parameters IsNot Nothing Then
                    cmd.Parameters.AddRange(parameters)
                End If
                Return cmd.ExecuteScalar()
            End Using
        End Using
    End Function

    Public Function Param(name As String, value As Object) As SqlParameter
        If value Is Nothing Then
            Return New SqlParameter(name, DBNull.Value)
        End If
        Return New SqlParameter(name, value)
    End Function

    Public Function ToDiscountPercent(discountObj As Object) As Integer
        If discountObj Is Nothing OrElse IsDBNull(discountObj) Then Return 0
        Dim pct As Integer = 0
        Integer.TryParse(Convert.ToString(discountObj), pct)
        If pct < 0 OrElse pct > 90 Then Return 0
        Return pct
    End Function

    Public Function GetDiscountedPrice(price As Decimal, discountPercent As Integer) As Decimal
        If discountPercent <= 0 OrElse discountPercent > 90 Then Return price
        Return Math.Round(price * (100D - discountPercent) / 100D, 2)
    End Function

    Public Function FormatOfferBadge(discountObj As Object) As String
        Dim pct As Integer = ToDiscountPercent(discountObj)
        If pct <= 0 Then Return String.Empty
        Return $"<span class=""wv-card-offer-tag"">{pct}% OFF</span>"
    End Function

    Public Function FormatPriceHtml(priceObj As Object, discountObj As Object, Optional inlineBadge As Boolean = False) As String
        Dim price As Decimal = If(priceObj Is Nothing OrElse IsDBNull(priceObj), 0D, Convert.ToDecimal(priceObj))
        Dim pct As Integer = ToDiscountPercent(discountObj)
        If pct <= 0 Then
            Return $"&#8377;{price:N2}"
        End If
        Dim offerPrice As Decimal = GetDiscountedPrice(price, pct)
        Dim badge As String = If(inlineBadge, $" <span class=""wv-offer-tag-inline"">{pct}% OFF</span>", String.Empty)
        Return $"<span class=""wv-offer-price"">&#8377;{offerPrice:N2}</span><span class=""wv-price-mrp"">&#8377;{price:N2}</span>{badge}"
    End Function

End Module
