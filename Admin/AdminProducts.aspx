<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminProducts.aspx.cs" Inherits="woodvista.Admin.AdminProducts" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">

<style>
    .products-page,
    .products-page * {
        box-sizing: border-box;
    }

    .products-page {
        width: 100%;
        height: 100%;
        padding: 28px 36px;
        background: #faf8f7;
        color: #292522;
        font-family: inherit;
        overflow-y: auto;
        overflow-x: hidden;
    }

    /* PAGE HEADER */
    .products-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 16px;
        margin-bottom: 24px;
    }

    .products-title {
        margin: 0;
        color: #60350f;
        font-size: 26px;
        line-height: 1.2;
        font-weight: 700;
    }

    .products-subtitle {
        margin: 6px 0 0;
        color: #7a726d;
        font-size: 13.5px;
        line-height: 1.45;
    }

    .add-button {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 6px;
        height: 40px;
        padding: 0 16px;
        border: none;
        border-radius: 6px;
        background: #713000;
        color: #fff;
        text-decoration: none;
        font-size: 13.5px;
        font-weight: 600;
        white-space: nowrap;
    }

    .add-button:hover {
        background: #8b4310;
    }

    /* SEARCH AND FILTERS */
    .toolbar {
        display: grid;
        grid-template-columns: minmax(220px, 1fr) 210px 160px;
        gap: 12px;
        margin-bottom: 16px;
    }

    .search-box {
        position: relative;
        min-width: 0;
    }

    .search-symbol {
        position: absolute;
        top: 11px;
        left: 12px;
        color: #77716e;
        font-size: 14px;
        pointer-events: none;
    }

    .search-input,
    .filter-select {
        display: block;
        width: 100%;
        height: 40px;
        padding: 0 14px;
        border: 1px solid #dcd5d1;
        border-radius: 6px;
        outline: none;
        background: #fff;
        color: #292522;
        font-family: inherit;
        font-size: 13.5px;
    }

    .search-input {
        padding-left: 14px;
    }

    .search-input:focus,
    .filter-select:focus {
        border-color: #713000;
    }

    /* PRODUCTS TABLE */
    .table-container {
        width: 100%;
        border: 1px solid #e2ddd9;
        background: #fff;
        overflow-x: auto;
        border-radius: 8px;
        box-shadow: 0 1px 3px rgba(0,0,0,0.03);
    }

    .products-table {
        width: 100%;
        min-width: 680px;
        table-layout: fixed;
        border-collapse: collapse;
        background: #fff;
        font-size: 13.5px;
    }

    .products-table thead {
        background: #f7f4f2;
    }

    .products-table th {
        padding: 14px 16px;
        border-bottom: 1.5px solid #e2ddd9;
        color: #554e4a;
        text-align: left;
        font-size: 12.5px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        white-space: nowrap;
    }

    .products-table td {
        padding: 14px 16px;
        border-bottom: 1px solid #eee9e6;
        color: #6e6661;
        font-size: 13.5px;
        line-height: 1.45;
        vertical-align: middle;
        overflow-wrap: break-word;
    }

    .products-table tbody tr:last-child td {
        border-bottom: none;
    }

    .products-table tbody tr:hover {
        background: #faf7f5;
    }

    /* COLUMN WIDTHS */
    .product-col {
        width: 24%;
    }

    .description-col {
        width: 23%;
    }

    .category-col {
        width: 13%;
    }

    .price-col {
        width: 10%;
    }

    .stock-col {
        width: 8%;
        text-align: center !important;
    }

    .status-col {
        width: 12%;
        text-align: center !important;
    }

    .actions-col {
        width: 10%;
        text-align: center !important;
    }

    /* PRODUCT IMAGE AND NAME */
    .product-cell {
        display: flex;
        align-items: center;
        gap: 10px;
        min-width: 0;
    }

    .product-image {
        display: block;
        width: 40px;
        height: 40px;
        flex: 0 0 40px;
        object-fit: cover;
        border-radius: 4px;
        border: 1px solid #eee9e6;
        background: #f5f2f0;
    }

    .product-name {
        display: block;
        min-width: 0;
        color: #2e2824;
        font-size: 13.5px;
        line-height: 1.45;
        font-weight: 600;
        overflow-wrap: break-word;
    }

    .product-checkbox {
        width: 14px;
        height: 14px;
        margin: 0;
        accent-color: #713000;
        vertical-align: middle;
    }

    /* STOCK STATUS */
    .stock-badge {
        display: inline-block;
        padding: 4px 10px;
        border-radius: 12px;
        background: #006b80;
        color: #fff;
        text-align: center;
        font-size: 12px;
        line-height: 1.2;
        font-weight: 600;
        white-space: nowrap;
    }

    .out-of-stock {
        background: #b51f27;
        white-space: normal;
    }

    /* ACTION ICONS */
    .actions {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 12px;
    }

    .action-link {
        display: inline-block;
        color: #716b67;
        text-decoration: none;
        font-size: 16px;
        line-height: 1;
    }

    .action-link:hover {
        color: #713000;
    }

    /* RESPONSIVE LAYOUT */
    @media (max-width: 900px) {
        .products-page {
            padding: 18px 16px;
        }

        .products-table th,
        .products-table td {
            padding-left: 10px;
            padding-right: 10px;
        }

        .product-cell {
            gap: 8px;
        }

        .product-image {
            width: 34px;
            height: 34px;
            flex-basis: 34px;
        }

        .product-name {
            font-size: 13px;
            line-height: 1.35;
        }
    }

    @media (max-width: 600px) {
        .products-page {
            height: auto;
            min-height: 100%;
            overflow: auto;
            padding: 15px 10px;
        }

        .products-header {
            align-items: flex-start;
            flex-direction: column;
            margin-bottom: 18px;
        }

        .toolbar {
            grid-template-columns: 1fr;
        }

        .products-table {
            min-width: 560px;
        }
    }
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<div class="products-page">

    <!-- PAGE HEADER -->
    <div class="products-header">
        <div>
            <h1 class="products-title">Products Management</h1>
            <p class="products-subtitle">
                Manage showroom inventory, pricing, and availability.
            </p>
        </div>

        <a href="AddProduct.aspx" class="add-button">
            <span style="font-size:14px;">+</span>
            Add Product
        </a>
    </div>

    <!-- SEARCH AND FILTERS -->
    <div class="toolbar">

        <div class="search-box">
            <span class="search-symbol"></span>

            <asp:TextBox ID="txtSearch" runat="server"
                CssClass="search-input"
                placeholder="Search products by name or Categories..." />
        </div>

        <asp:DropDownList ID="ddlCategory" runat="server"
            CssClass="filter-select">
            <asp:ListItem Value="">All Categories</asp:ListItem>
        </asp:DropDownList>

        <asp:DropDownList ID="ddlStatus" runat="server"
            CssClass="filter-select">
            <asp:ListItem Value="">All Status</asp:ListItem>
            <asp:ListItem Value="In Stock">In Stock</asp:ListItem>
            <asp:ListItem Value="Out of Stock">Out of Stock</asp:ListItem>
        </asp:DropDownList>

    </div>

    <!-- PRODUCTS TABLE -->
    <div class="table-container">

        <table class="products-table">

            <colgroup>
                <col class="product-col" />
                <col class="description-col" />
                <col class="category-col" />
                <col class="price-col" />
                <col class="stock-col" />
                <col class="status-col" />
                <col class="actions-col" />
            </colgroup>

            <thead>
                <tr>
                    <th>Product</th>
                    <th>Description</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th class="stock-col">Stock</th>
                    <th class="status-col">Status</th>
                    <th class="actions-col">Actions</th>
                </tr>
            </thead>

            <tbody>
                <asp:Repeater ID="rptProducts" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td>
                                <div class="product-cell">
                                    <img src='<%# ResolveUrl(String.IsNullOrEmpty(Convert.ToString(Eval("ImageUrl"))) ? "~/Images/cart-oak-veneer.jpg" : "~/" + Eval("ImageUrl").ToString().TrimStart('~', '/')) %>'
                                        alt='<%# Eval("Name") %>'
                                        class="product-image" />
                                    <span class="product-name">
                                        <%# Eval("Name") %>
                                    </span>
                                </div>
                            </td>
                            <td>
                                <%# Eval("Description") %>
                            </td>
                            <td class="category-cell"><%# Eval("CategoryName") %></td>
                            <td>
                                &#8377;<%# String.Format("{0:N2}", Eval("Price")) %>
                                <%# Convert.ToInt32(Eval("DiscountPercent")) > 0
                                    ? "<div><span style='display:inline-block; margin-top:3px; padding:2px 6px; border-radius:4px; background:#dc2626; color:#fff; font-size:11px; font-weight:700;'>" + Eval("DiscountPercent") + "% OFF</span></div>"
                                    : "" %>
                            </td>
                            <td class="stock-col"><%# Eval("Stock") %></td>
                            <td class="status-col">
                                <span class='<%# Convert.ToInt32(Eval("Stock")) > 0 ? "stock-badge" : "stock-badge out-of-stock" %>'>
                                    <%# Convert.ToInt32(Eval("Stock")) > 0 ? "In Stock" : "Out of Stock" %>
                                </span>
                            </td>
                            <td class="actions-col">
                                <div class="actions">
                                    <a href='<%# "UpdateProduct.aspx?id=" + Eval("ProductId") %>' class="action-link" title="Edit">&#9998;</a>
                                    <a href='<%# "AdminProducts.aspx?action=del&id=" + Eval("ProductId") %>' class="action-link" title="Delete" style="color:#b42318;" onclick="return confirm('Are you sure you want to delete this product?');">&#128465;</a>
                                </div>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
                <tr id="noProductsRow" style="display:none;">
                    <td colspan="7" style="text-align:center; padding:32px; color:#7a726d; font-size:14px;">
                        No products match your search or selected filters.
                    </td>
                </tr>
            </tbody>
        </table>

    </div>

</div>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const searchInput = document.getElementById('<%= txtSearch.ClientID %>') || document.querySelector('.search-input');
        const categorySelect = document.getElementById('<%= ddlCategory.ClientID %>');
        const statusSelect = document.getElementById('<%= ddlStatus.ClientID %>');
        const rows = document.querySelectorAll('.products-table tbody tr:not(#noProductsRow)');
        const emptyRow = document.getElementById('noProductsRow');

        function filterProducts() {
            const query = (searchInput ? searchInput.value : '').toLowerCase().trim();
            const cat = (categorySelect ? categorySelect.value : '').toLowerCase().trim();
            const status = (statusSelect ? statusSelect.value : '').toLowerCase().trim();
            let visibleCount = 0;

            rows.forEach(row => {
                const nameEl = row.querySelector('.product-name');
                const catEl = row.querySelector('.category-cell');
                const statusEl = row.querySelector('.stock-badge');

                const fullText = row.innerText.toLowerCase();
                const rowCat = (catEl ? catEl.innerText : '').toLowerCase().trim();
                const rowStatus = (statusEl ? statusEl.innerText : '').toLowerCase().trim();

                const matchesSearch = !query || fullText.includes(query);
                const matchesCat = !cat || rowCat === cat;
                const matchesStatus = !status || rowStatus === status;

                if (matchesSearch && matchesCat && matchesStatus) {
                    row.style.display = '';
                    visibleCount++;
                } else {
                    row.style.display = 'none';
                }
            });

            if (emptyRow) {
                emptyRow.style.display = visibleCount === 0 ? '' : 'none';
            }
        }

        if (searchInput) searchInput.addEventListener('input', filterProducts);
        if (categorySelect) categorySelect.addEventListener('change', filterProducts);
        if (statusSelect) statusSelect.addEventListener('change', filterProducts);
        filterProducts();
    });
</script>

</asp:Content>
