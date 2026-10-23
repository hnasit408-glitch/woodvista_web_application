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
        padding: 16px 24px;
        background: #faf8f7;
        color: #30251d;
        font-family: Arial, Helvetica, sans-serif;
        overflow-y: auto;
        overflow-x: hidden;

    }

    /* PAGE HEADER */
    .products-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        margin-bottom: 25px;
    }

    .products-title {
        margin: 0 0 5px;
        color: #60350f;
        font-size: 18px;
        line-height: 23px;
        font-weight: 700;
    }

    .products-subtitle {
        margin: 0;
        color: #77716e;
        font-size: 9px;
        line-height: 14px;
    }

    .add-button {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 6px;
        height: 32px;
        padding: 0 12px;
        border: none;
        border-radius: 2px;
        background: #713000;
        color: #fff;
        text-decoration: none;
        font-size: 9px;
        font-weight: 700;
        white-space: nowrap;
    }

    .add-button:hover {
        background: #8b4310;
    }

    /* SEARCH AND FILTERS */
    .toolbar {
        display: grid;
        grid-template-columns: minmax(130px, 1fr) 120px 110px;
        gap: 8px;
        margin-bottom: 13px;
    }

    .search-box {
        position: relative;
        min-width: 0;
    }

    .search-symbol {
        position: absolute;
        top: 8px;
        left: 10px;
        color: #77716e;
        font-size: 14px;
        pointer-events: none;
    }

    .search-input,
    .filter-select {
        display: block;
        width: 100%;
        height: 32px;
        padding: 0 9px;
        border: 1px solid #e9e4e1;
        border-radius: 4px;
        outline: none;
        background: #fff;
        color: #514943;
        font-family: Arial, Helvetica, sans-serif;
        font-size: 9px;
    }

    .search-input {
        padding-left: 29px;
    }

    .search-input:focus,
    .filter-select:focus {
        border-color: #a66a3d;
    }

    /* PRODUCTS TABLE */
    .table-container {
        width: 100%;
        border: 1px solid #eee9e6;
        background: #fff;
        overflow-x: auto;
        border-radius: 4px;
    }

    .products-table {
        width: 100%;
        min-width: 560px;
        table-layout: fixed;
        border-collapse: collapse;
        background: #fff;
        font-size: 10px;
    }

    .products-table thead {
        background: #f5f2f0;
    }

    .products-table th {
        height: 32px;
        padding: 5px;
        border-bottom: 1px solid #e7e2df;
        color: #60350f;
        text-align: left;
        font-size: 9px;
        font-weight: 700;
        white-space: nowrap;
    }

    .products-table td {
        height: 72px;
        padding: 6px 5px;
        border-bottom: 1px solid #e7e2df;
        color: #716b67;
        font-size: 10px;
        line-height: 13px;
        vertical-align: middle;
        overflow-wrap: break-word;
    }

    .products-table tbody tr:last-child td {
        border-bottom: none;
    }

    .products-table tbody tr:hover {
        background: #fdfcfb;
    }

    /* COLUMN WIDTHS */
    .check-col {
        text-align: center !important;
        width: 5px;
       
    }

    .product-col {
        width: 23%;
    }

    .description-col {
        width: 21%;
    }

    .category-col {
        width: 12%;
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
        width: 9%;
        text-align: center !important;
    }

    /* PRODUCT IMAGE AND NAME */
    .product-cell {
        display: flex;
        align-items: center;
        gap: 7px;
        min-width: 0;
    }

    .product-image {
        display: block;
        width: 29px;
        height: 29px;
        flex: 0 0 29px;
        object-fit: cover;
        border: 1px solid #eee9e6;
        background: #f5f2f0;
    }

    .product-name {
        display: block;
        min-width: 0;
        color: #30251d;
        font-size: 10px;
        line-height: 13px;
        font-weight: 700;
        overflow-wrap: break-word;
    }

    .product-checkbox {
        width: 9px;
        height: 9px;
        margin: 0;
        accent-color: #713000;
        vertical-align: middle;
    }

    /* STOCK STATUS */
    .stock-badge {
        display: inline-block;
        padding: 4px 5px;
        border-radius: 6px;
        background: #006b80;
        color: #fff;
        text-align: center;
        font-size: 9px;
        line-height: 11px;
        font-weight: 700;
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
        gap: 7px;
    }

    .action-link {
        display: inline-block;
        color: #716b67;
        text-decoration: none;
        font-size: 13px;
        line-height: 15px;
    }

    .action-link:hover {
        color: #713000;
    }

    /* RESPONSIVE LAYOUT */
    @media (max-width: 900px) {
        .products-page {
            padding: 18px 12px;
        }

        .products-table th,
        .products-table td {
            padding-left: 4px;
            padding-right: 4px;
        }

        .product-cell {
            gap: 5px;
        }

        .product-image {
            width: 25px;
            height: 25px;
            flex-basis: 25px;
        }

        .product-name {
            font-size: 9px;
            line-height: 12px;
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
            <span class="search-symbol">&#128269;</span>

            <asp:TextBox ID="txtSearch" runat="server"
                CssClass="search-input"
                placeholder="Search products by name or Categories..." />
        </div>

        <asp:DropDownList ID="ddlCategory" runat="server"
            CssClass="filter-select">
            <asp:ListItem Value="">All Categories</asp:ListItem>
            <asp:ListItem Value="Veneers">Veneers</asp:ListItem>
            <asp:ListItem Value="Laminates">Laminates</asp:ListItem>
            <asp:ListItem Value="Plywood">Plywood</asp:ListItem>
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
                <col class="check-col" />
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
                    <th class="check-col">
                        <asp:CheckBox ID="chkSelectAll" runat="server"
                            CssClass="product-checkbox" />
                    </th>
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

                <!-- PRODUCT 1 -->
                <tr>
                    <td class="check-col">
                        <asp:CheckBox ID="chkProduct1" runat="server"
                            CssClass="product-checkbox" />
                    </td>

                    <td>
                        <div class="product-cell">
                            <img src="../Images/walnut.jpg"
                                alt="Premium Walnut Veneer"
                                class="product-image" />

                            <span class="product-name">
                                Premium Walnut Veneer
                            </span>
                        </div>
                    </td>

                    <td>
                        High-quality natural walnut finish with fine grain texture.
                    </td>

                    <td>Veneers</td>
                    <td>â‚¹85.00</td>
                    <td class="stock-col">124</td>

                    <td class="status-col">
                        <span class="stock-badge">In Stock</span>
                    </td>

                    <td class="actions-col">
                        <div class="actions">
                            <a href="UpdateProduct.aspx?id=1" class="action-link" title="Edit">&#9998;</a>
                            <a href="AdminProducts.aspx"
                              class="action-link" title="Delete">&#128465;</a>
                        </div>
                    </td>
                </tr>

                <!-- PRODUCT 2 -->
                <tr>
                    <td class="check-col">
                        <asp:CheckBox ID="chkProduct2" runat="server"
                            CssClass="product-checkbox" />
                    </td>

                    <td>
                        <div class="product-cell">
                            <img src="../Images/laminate.jpg"
                                alt="Arctic White High-Gloss Laminate"
                                class="product-image" />

                            <span class="product-name">
                                Arctic White High-Gloss Laminate
                            </span>
                        </div>
                    </td>

                    <td>
                        Durable, easy-to-clean reflective surface for modern interiors.
                    </td>

                    <td>Laminates</td>
                    <td>â‚¹42.50</td>
                    <td class="stock-col">45</td>

                    <td class="status-col">
                        <span class="stock-badge">In Stock</span>
                    </td>

                    <td class="actions-col">
                        <div class="actions">
                            <a href="UpdateProduct.aspx?id=2" class="action-link" title="Edit">&#9998;</a>
                            <a href="AdminProducts.aspx"
                                class="action-link" title="Delete">&#128465;</a>
                        </div>
                    </td>
                </tr>

                <!-- PRODUCT 3 -->
                <tr>
                    <td class="check-col">
                        <asp:CheckBox ID="chkProduct3" runat="server"
                            CssClass="product-checkbox" />
                    </td>

                    <td>
                        <div class="product-cell">
                            <img src="../Images/plywood.jpg"
                                alt="Marine Grade Plywood"
                                class="product-image" />

                            <span class="product-name">
                                Marine Grade Plywood 18mm
                            </span>
                        </div>
                    </td>

                    <td>
                        Water-resistant structural grade plywood for demanding environments.
                    </td>

                    <td>Plywood</td>
                    <td>â‚¹110.00</td>
                    <td class="stock-col">0</td>

                    <td class="status-col">
                        <span class="stock-badge out-of-stock">
                            Out of Stock
                        </span>
                    </td>

                    <td class="actions-col">
                        <div class="actions">
                            <a href="UpdateProduct.aspx?id=3" class="action-link" title="Edit">&#9998;</a>
                            <a href="AdminProducts.aspx"
                                class="action-link" title="Delete">&#128465;</a>
                        </div>
                    </td>
                </tr>

            </tbody>
        </table>

    </div>

</div>

</asp:Content>
