<%@ Page Title="Offers Management" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminOffers.aspx.cs" Inherits="woodvista.Admin.AdminOffers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .offers-page {
            width: 100%;
            height: 100%;
            padding: 28px 36px;
            overflow-y: auto;
            background: #faf8f7;
            color: #292522;
        }
        .offers-header {
            margin-bottom: 20px;
        }
        .offers-title {
            margin: 0;
            font-size: 26px;
            font-weight: 700;
            color: #60350f;
        }
        .offers-subtitle {
            margin: 6px 0 0;
            font-size: 13.5px;
            color: #7a726d;
        }
        .offer-form-card {
            background: #fff;
            border: 1px solid #e2ddd9;
            border-radius: 8px;
            padding: 18px 20px;
            margin-bottom: 20px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }
        .offer-form-title {
            margin: 0 0 12px;
            font-size: 15px;
            font-weight: 700;
            color: #60350f;
        }
        .offer-form-row {
            display: flex;
            flex-wrap: wrap;
            align-items: flex-start;
            gap: 14px;
        }
        .offer-field {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }
        .offer-field label {
            font-size: 12.5px;
            font-weight: 600;
            color: #554e4a;
        }
        .offer-control {
            height: 38px;
            padding: 0 12px;
            border: 1px solid #d5ceca;
            border-radius: 6px;
            font-size: 13.5px;
            background: #fff;
            color: #292522;
        }
        .offer-btn {
            height: 38px;
            margin-top: 21px;
            padding: 0 20px;
            background: #713000;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
        }
        .offer-btn:hover {
            background: #582500;
        }
        .offer-err {
            color: #b42318;
            font-size: 12px;
            font-weight: 600;
        }
        .offer-alert {
            padding: 10px 14px;
            border-radius: 6px;
            margin-bottom: 14px;
            font-size: 13px;
            font-weight: 600;
        }
        .offer-alert-ok {
            background: #ecfdf3;
            border: 1px solid #abefc6;
            color: #067647;
        }
        .offer-alert-err {
            background: #fef3f2;
            border: 1px solid #fecdca;
            color: #b42318;
        }
        .offers-filters {
            display: flex;
            gap: 12px;
            margin-bottom: 16px;
            flex-wrap: wrap;
        }
        .offers-search {
            flex: 1 1 280px;
            height: 38px;
            padding: 0 12px;
            border: 1px solid #d5ceca;
            border-radius: 6px;
            font-size: 13.5px;
            background: #fff;
        }
        .offers-table-wrap {
            background: #fff;
            border: 1px solid #e2ddd9;
            border-radius: 8px;
            overflow-x: auto;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }
        .offers-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 720px;
            font-size: 13.5px;
        }
        .offers-table thead {
            background: #f7f4f2;
        }
        .offers-table th {
            padding: 13px 16px;
            text-align: left;
            color: #554e4a;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            border-bottom: 1.5px solid #e2ddd9;
        }
        .offers-table td {
            padding: 13px 16px;
            border-bottom: 1px solid #eee9e6;
            color: #554e4a;
            vertical-align: middle;
        }
        .offers-table tbody tr:last-child td {
            border-bottom: none;
        }
        .prod-cell {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .prod-thumb {
            width: 40px;
            height: 40px;
            border-radius: 6px;
            object-fit: cover;
            border: 1px solid #eee9e6;
        }
        .badge-offer-red {
            display: inline-block;
            background: #dc2626;
            color: #ffffff;
            font-size: 11.5px;
            font-weight: 700;
            padding: 3px 9px;
            border-radius: 4px;
        }
        .badge-no-offer {
            display: inline-block;
            background: #f3f0ee;
            color: #7a726d;
            font-size: 11.5px;
            font-weight: 600;
            padding: 3px 9px;
            border-radius: 4px;
        }
        .remove-offer-link {
            color: #b42318;
            font-weight: 600;
            font-size: 12.5px;
            text-decoration: none;
            padding: 4px 10px;
            border: 1px solid #fecdca;
            border-radius: 5px;
            background: #fef3f2;
        }
        .remove-offer-link:hover {
            background: #fee4e2;
        }
        .edit-link {
            color: #60350f;
            font-weight: 600;
            font-size: 12.5px;
            text-decoration: none;
            margin-left: 8px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="offers-page">
        <div class="offers-header">
            <h1 class="offers-title">Offers Management</h1>
            <p class="offers-subtitle">Set or remove direct percentage offers displayed on products across the store.</p>
        </div>

        <asp:Label ID="lblOfferStatus" runat="server" Visible="false" />

        <div class="offer-form-card">
            <h2 class="offer-form-title">Set Product Offer</h2>
            <div class="offer-form-row">
                <div class="offer-field" style="flex: 1 1 280px;">
                    <label for="<%= ddlOfferProduct.ClientID %>">Select Product</label>
                    <asp:DropDownList ID="ddlOfferProduct" runat="server" CssClass="offer-control" />
                    <asp:RequiredFieldValidator ID="rfvOfferProduct" runat="server"
                        ControlToValidate="ddlOfferProduct"
                        InitialValue=""
                        ValidationGroup="OfferGroup"
                        ErrorMessage="Please select a product."
                        CssClass="offer-err"
                        Display="Dynamic" />
                </div>

                <div class="offer-field" style="width: 170px;">
                    <label for="<%= txtDiscountPercent.ClientID %>">Discount (%)</label>
                    <asp:TextBox ID="txtDiscountPercent" runat="server" CssClass="offer-control" MaxLength="2" placeholder="e.g. 10 (0 = none)" />
                    <asp:RequiredFieldValidator ID="rfvDiscountPercent" runat="server"
                        ControlToValidate="txtDiscountPercent"
                        ValidationGroup="OfferGroup"
                        ErrorMessage="Discount % is required."
                        CssClass="offer-err"
                        Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revDiscountPercent" runat="server"
                        ControlToValidate="txtDiscountPercent"
                        ValidationGroup="OfferGroup"
                        ValidationExpression="^\d{1,2}$"
                        ErrorMessage="Enter 0 to 90 only."
                        CssClass="offer-err"
                        Display="Dynamic" />
                    <asp:RangeValidator ID="rvDiscountPercent" runat="server"
                        ControlToValidate="txtDiscountPercent"
                        Type="Integer"
                        MinimumValue="0"
                        MaximumValue="90"
                        ValidationGroup="OfferGroup"
                        ErrorMessage="Must be between 0 and 90."
                        CssClass="offer-err"
                        Display="Dynamic" />
                </div>

                <asp:Button ID="btnSaveOffer" runat="server"
                    Text="Apply Offer"
                    CssClass="offer-btn"
                    ValidationGroup="OfferGroup"
                    CausesValidation="true"
                    OnClick="btnSaveOffer_Click" />
            </div>
        </div>

        <div class="offers-filters">
            <input type="text" id="txtSearchOffers" class="offers-search" placeholder="Search product by name..." onkeyup="filterOfferRows()" />
            <select id="ddlOfferFilter" class="offer-control" onchange="filterOfferRows()">
                <option value="all">All Products</option>
                <option value="active">On Offer Only</option>
                <option value="regular">No Offer</option>
            </select>
        </div>

        <div class="offers-table-wrap">
            <table class="offers-table" id="tblAdminOffers">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Category</th>
                        <th>Regular Price</th>
                        <th>Offer</th>
                        <th>Offer Price</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptOffers" runat="server">
                        <ItemTemplate>
                            <tr data-name='<%# Convert.ToString(Eval("Name")).ToLower() %>'
                                data-has-offer='<%# Convert.ToInt32(Eval("DiscountPercent")) > 0 ? "1" : "0" %>'>
                                <td>
                                    <div class="prod-cell">
                                        <img src='<%# ResolveUrl(string.IsNullOrEmpty(Convert.ToString(Eval("ImageUrl"))) ? "~/Images/cart-oak-veneer.jpg" : "~/" + Convert.ToString(Eval("ImageUrl")).TrimStart('~', '/')) %>'
                                             alt='<%# Eval("Name") %>' class="prod-thumb" />
                                        <strong style="color:#292522;"><%# Eval("Name") %></strong>
                                    </div>
                                </td>
                                <td><%# Eval("CategoryName") %></td>
                                <td>&#8377;<%# string.Format("{0:N2}", Eval("Price")) %></td>
                                <td>
                                    <%# Convert.ToInt32(Eval("DiscountPercent")) > 0
                                        ? "<span class='badge-offer-red'>" + Eval("DiscountPercent") + "% OFF</span>"
                                        : "<span class='badge-no-offer'>No Offer</span>" %>
                                </td>
                                <td style="font-weight:700; color:#292522;">&#8377;<%# string.Format("{0:N2}", Eval("OfferPrice")) %></td>
                                <td>
                                    <asp:PlaceHolder ID="phRemoveOffer" runat="server" Visible='<%# Convert.ToInt32(Eval("DiscountPercent")) > 0 %>'>
                                        <a href='<%# "AdminOffers.aspx?action=clear&id=" + Eval("ProductId") %>'
                                           class="remove-offer-link"
                                           onclick="return confirm('Remove offer from this product?');">Remove Offer</a>
                                    </asp:PlaceHolder>
                                    <a href='<%# "UpdateProduct.aspx?id=" + Eval("ProductId") %>' class="edit-link">Edit</a>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>

    <script type="text/javascript">
        function filterOfferRows() {
            var q = (document.getElementById('txtSearchOffers').value || '').toLowerCase().trim();
            var mode = document.getElementById('ddlOfferFilter').value;
            var rows = document.querySelectorAll('#tblAdminOffers tbody tr');
            rows.forEach(function (tr) {
                var name = tr.getAttribute('data-name') || '';
                var hasOffer = tr.getAttribute('data-has-offer') === '1';
                var matchText = !q || name.indexOf(q) !== -1;
                var matchMode = mode === 'all' || (mode === 'active' && hasOffer) || (mode === 'regular' && !hasOffer);
                tr.style.display = (matchText && matchMode) ? '' : 'none';
            });
        }
    </script>
</asp:Content>
