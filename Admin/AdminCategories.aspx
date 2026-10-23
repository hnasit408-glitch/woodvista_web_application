<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminCategories.aspx.cs" Inherits="woodvista.Admin.AdminCategories" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">

    <style>
        * {
            box-sizing: border-box;
        }

        .categories-page {
            width: 100%;
            padding: 20px 30px;
            font-family: Arial, Helvetica, sans-serif;
            color: #292929;
            padding: 16px 24px;
        }

        /* Heading: 18px */
        .products-title {
            font-size: 18px;
            font-weight: 700;
            line-height: 1.3;
            margin: 0 0 5px 0;
            color: #60350f;
        }

        /* Subtitle: 9px */
        .products-subtitle {
            font-size: 9px;
            line-height: 1.5;
            color: #777777;
            margin: 0;
        }

        .categories-header {
            margin-bottom: 18px;
        }

        /* Search bar */
        .categories-toolbar {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }
        .categories-heading-row {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 20px;
            width: 100%;
            margin-bottom: 18px;
        }

        .categories-header {
            margin-bottom: 0;
        }
        /* Search and filter text: 9px */
        .search-input,
        .filter-select {
            width: 175px;
            height: 32px;
            padding: 0 10px;
            border: 1px solid #e2e0dd;
            border-radius: 4px;
            background-color: #ffffff;
            color: #444444;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 9px;
            outline: none;
        }

        .search-input:focus,
        .filter-select:focus {
            border-color: #8b4513;
        }

        .search-input::placeholder {
            color: #777777;
            opacity: 1;
        }

        /* Table container */
        .categories-table-container {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #e9e7e4;
            border-radius: 4px;
            background-color: #ffffff;
        }

        .products-table {
            width: 100%;
            border-collapse: collapse;
            table-layout: fixed;
        }

        /* Table headings: 9px */
        .products-table th {
            padding: 10px;
            font-size: 9px;
            font-weight: 600;
            line-height: 1.4;
            text-align: left;
            color: #555555;
            background-color: #f7f5f3;
            border-bottom: 1px solid #e8e6e3;
            white-space: nowrap;
        }

        /* Table cells and descriptions: 10px */
        .products-table td {
            padding: 11px 10px;
            font-size: 10px;
            line-height: 1.4;
            color: #555555;
            border-bottom: 1px solid #eeece9;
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
            width: 26%;
        }

        .products-table th:nth-child(2),
        .products-table td:nth-child(2) {
            width: 34%;
        }

        .products-table th:nth-child(3),
        .products-table td:nth-child(3) {
            width: 10%;
            text-align: center;
        }

        .products-table th:nth-child(4),
        .products-table td:nth-child(4) {
            width: 14%;
            text-align: center;
        }

        .products-table th:nth-child(5),
        .products-table td:nth-child(5) {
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
        .category-icon {
            width: 26px;
            height: 26px;
            min-width: 26px;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #f5f0e9;
            border-radius: 3px;
            color: #89501f;
            font-size: 12px;
            font-weight: 700;
        }

        /* Category names: 10px */
        .product-name {
            display: block;
            min-width: 0;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
            font-size: 10px;
            font-weight: 600;
            color: #4b3828;
        }

        .category-description {
            display: block;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        /* Status badges: 9px */
        .stock-badge {
            display: inline-block;
            padding: 3px 6px;
            border-radius: 2px;
            font-size: 9px;
            font-weight: 500;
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
            font-size: 13px;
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

        <!-- Search box -->
        <div class="categories-toolbar">
            <asp:TextBox
                ID="txtSearchCategories"
                runat="server"
                CssClass="search-input"
                placeholder="Search categories...">
            </asp:TextBox>
        </div>

        <!-- Categories table -->
        <div class="categories-table-container">

            <table class="products-table">

                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Description</th>
                        <th>Products</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <!-- Category 1 -->
                    <tr>
                        <td>
                            <div class="category-name-cell">
                                <div class="category-icon">&#9670;</div>
                                <span class="product-name">
                                    Premium Plywood
                                </span>
                            </div>
                        </td>

                        <td>
                            <span class="category-description">
                                High-quality, durable plywood for structural and interior applications.
                            </span>
                        </td>

                        <td>142</td>

                        <td>
                            <span class="stock-badge status-active">
                                Active
                            </span>
                        </td>

                        <td>
                            <div class="category-actions">
                                <a href="UpdateCategory.aspx?id=1" class="action-icon" title="Edit">&#9998;</a>
                                <a href="#" class="action-icon" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                    <!-- Category 2 -->
                    <tr>
                        <td>
                            <div class="category-name-cell">
                                <div class="category-icon">&#9675;</div>
                                <span class="product-name">
                                    Decorative Laminates
                                </span>
                            </div>
                        </td>

                        <td>
                            <span class="category-description">
                                Aesthetic surface laminates available in various textures and finishes.
                            </span>
                        </td>

                        <td>356</td>

                        <td>
                            <span class="stock-badge status-active">
                                Active
                            </span>
                        </td>

                        <td>
                            <div class="category-actions">
                                <a href="UpdateCategory.aspx?id=2" class="action-icon" title="Edit">&#9998;</a>
                                <a href="#" class="action-icon" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                    <!-- Category 3 -->
                    <tr>
                        <td>
                            <div class="category-name-cell">
                                <div class="category-icon">&#9633;</div>
                                <span class="product-name">
                                    Flush Doors
                                </span>
                            </div>
                        </td>

                        <td>
                            <span class="category-description">
                                Solid core flush doors suitable for residential and commercial use.
                            </span>
                        </td>

                        <td>84</td>

                        <td>
                            <span class="stock-badge status-active">
                                Active
                            </span>
                        </td>

                        <td>
                            <div class="category-actions">
                                <a href="UpdateCategory.aspx?id=3" class="action-icon" title="Edit">&#9998;</a>
                                <a href="#" class="action-icon" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                    <!-- Category 4 -->
                    <tr>
                        <td>
                            <div class="category-name-cell">
                                <div class="category-icon">&#9881;</div>
                                <span class="product-name">
                                    Hardware &amp; Adhesives
                                </span>
                            </div>
                        </td>

                        <td>
                            <span class="category-description">
                                Essential hardware fittings and industrial adhesives for installation.
                            </span>
                        </td>

                        <td>210</td>

                        <td>
                            <span class="stock-badge status-archived">
                                Archived
                            </span>
                        </td>

                        <td>
                            <div class="category-actions">
                                <a href="UpdateCategory.aspx?id=4" class="action-icon" title="Edit">&#9998;</a>
                                <a href="#" class="action-icon" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                </tbody>

            </table>

        </div>

    </div>

</asp:Content>

