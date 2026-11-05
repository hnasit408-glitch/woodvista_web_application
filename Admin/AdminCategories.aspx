<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminCategories.aspx.cs" Inherits="woodvista.Admin.AdminCategories" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">

    <style>
        * {
            box-sizing: border-box;
        }

        .categories-page {
            width: 100%;
            padding: 28px 36px;
            font-family: inherit;
            color: #292522;
        }

        /* Heading: 26px */
        .products-title {
            font-size: 26px;
            font-weight: 700;
            line-height: 1.2;
            margin: 0;
            color: #60350f;
        }

        /* Subtitle: 13.5px */
        .products-subtitle {
            font-size: 13.5px;
            line-height: 1.45;
            color: #7a726d;
            margin: 6px 0 0;
        }

        .categories-header {
            margin-bottom: 24px;
        }

        /* Search bar */
        .categories-toolbar {
            display: flex;
            align-items: center;
            margin-bottom: 16px;
        }
        .categories-heading-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            width: 100%;
            margin-bottom: 24px;
        }

        .categories-header {
            margin-bottom: 0;
        }
        /* Search and filter text: 13.5px */
        .search-input,
        .filter-select {
            width: 280px;
            max-width: 100%;
            height: 40px;
            padding: 0 14px;
            border: 1px solid #dcd5d1;
            border-radius: 6px;
            background-color: #ffffff;
            color: #292522;
            font-family: inherit;
            font-size: 13.5px;
            outline: none;
        }

        .search-input:focus,
        .filter-select:focus {
            border-color: #713000;
        }

        .search-input::placeholder {
            color: #7a726d;
            opacity: 1;
        }

        /* Table container */
        .categories-table-container {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #e2ddd9;
            border-radius: 8px;
            background-color: #ffffff;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }

        .products-table {
            width: 100%;
            border-collapse: collapse;
            table-layout: fixed;
        }

        /* Table headings: 12.5px */
        .products-table th {
            padding: 14px 16px;
            font-size: 12.5px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            line-height: 1.4;
            text-align: left;
            color: #554e4a;
            background-color: #f7f4f2;
            border-bottom: 1.5px solid #e2ddd9;
            white-space: nowrap;
        }

        /* Table cells and descriptions: 13.5px */
        .products-table td {
            padding: 14px 16px;
            font-size: 13.5px;
            line-height: 1.45;
            color: #6e6661;
            border-bottom: 1px solid #eee9e6;
            vertical-align: middle;
        }

        .products-table tbody tr:last-child td {
            border-bottom: none;
        }

        .products-table tbody tr:hover {
            background-color: #fcfaf8;
        }

        /* Column widths */
        .products-table th:nth-child(1),
        .products-table td:nth-child(1) {
            width: 28%;
        }

        .products-table th:nth-child(2),
        .products-table td:nth-child(2) {
            width: 44%;
        }

        .products-table th:nth-child(3),
        .products-table td:nth-child(3) {
            width: 12%;
            text-align: center;
        }

        .products-table th:nth-child(4),
        .products-table td:nth-child(4) {
            width: 16%;
            text-align: center;
        }

        /* Category name and icon */
        .category-name-cell {
            display: flex;
            align-items: center;
            gap: 8px;
            min-width: 0;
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
        .category-thumb {
            width: 40px;
            height: 40px;
            min-width: 40px;
            object-fit: cover;
            border-radius: 6px;
            border: 1px solid #eee9e6;
            background-color: #f5f2f0;
            display: block;
        }

        /* Category names: 13.5px */
        .product-name {
            display: block;
            min-width: 0;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
            font-size: 13.5px;
            font-weight: 600;
            color: #2e2824;
        }

        .category-description {
            display: block;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        /* Status badges: 12px */
        .stock-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
            line-height: 1.2;
            white-space: nowrap;
        }

        .status-active {
            color: #397348;
            background-color: #e5f3e7;
            border: 1px solid #c9e4ce;
        }

        .status-archived {
            color: #666666;
            background-color: #eeeeee;
            border: 1px solid #e2e2e2;
        }

        /* Action icons */
        .category-actions {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        .action-icon {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 2px;
            border: none;
            background: transparent;
            color: #555555;
            font-size: 16px;
            line-height: 1;
            text-decoration: none;
            cursor: pointer;
        }

        .action-icon:hover {
            color: #8b4a13;
        }

        /* Responsive table */
        @media screen and (max-width: 700px) {
            .categories-page {
                padding: 15px;
            }

            .categories-table-container {
                overflow-x: auto;
            }

            .products-table {
                min-width: 600px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="categories-page">

        <div class="categories-heading-row">

    <div class="categories-header">
        <h1 class="products-title">Categories Management</h1>

        <p class="products-subtitle">
            Organize and manage product categories for the showroom.
        </p>
    </div>

    <a href="AddCategory.aspx" class="add-button">
        <span class="plus-icon">+</span>
        Add Category
    </a>

</div>

        <!-- Categories table -->
        <div class="categories-table-container">

            <table class="products-table">

                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Description</th>
                        <th>Products</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <asp:Repeater ID="rptCategories" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div class="category-name-cell">
                                        <img src='<%# ResolveUrl(String.IsNullOrEmpty(Convert.ToString(Eval("ImageUrl"))) ? "~/Images/cat-plywood.jpg" : "~/" + Eval("ImageUrl").ToString().TrimStart('~', '/')) %>' alt='<%# Eval("Name") %>' class="category-thumb" />
                                        <span class="product-name">
                                            <%# Eval("Name") %>
                                        </span>
                                    </div>
                                </td>
                                <td>
                                    <span class="category-description">
                                        <%# Eval("Description") %>
                                    </span>
                                </td>
                                <td><%# Eval("ProductCount") %></td>
                                <td>
                                    <div class="category-actions">
                                        <a href='<%# "UpdateCategory.aspx?id=" + Eval("CategoryId") %>' class="action-icon" title="Edit">&#9998;</a>
                                        <a href='<%# "AdminCategories.aspx?action=del&id=" + Eval("CategoryId") %>' class="action-icon" title="Delete" onclick="return confirm('Are you sure you want to delete this category?');">&#128465;</a>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>

            </table>

        </div>

    </div>

</asp:Content>

