<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminOrders.aspx.cs" Inherits="woodvista.Admin.AdminOrders" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">



 <style>
        * {
            box-sizing: border-box;
        }

        .orders-page {
            width: 100%;
            padding: 28px 36px;
            font-family: inherit;
            color: #292522;
        }

        /* Heading */
        .orders-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            margin-bottom: 24px;
        }

        .orders-title {
            margin: 0;
            color: #60350f;
            font-size: 26px;
            font-weight: 700;
            line-height: 1.2;
        }

        /* Search */
        .orders-search {
            width: 280px;
            max-width: 100%;
            height: 40px;
            flex-shrink: 0;
            padding: 0 14px;
            border: 1px solid #dcd5d1;
            border-radius: 6px;
            background: #fff;
            color: #292522;
            font-family: inherit;
            font-size: 13.5px;
            outline: none;
        }

        .orders-search:focus {
            border-color: #713000;
        }

        .orders-search::placeholder {
            color: #7a726d;
            opacity: 1;
        }

        /* Table container */
        .orders-table-container {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #e2ddd9;
            border-radius: 8px;
            background: #fff;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }

        .orders-table {
            width: 100%;
            min-width: 650px;
            table-layout: fixed;
            border-collapse: collapse;
        }

        /* Table headings */
        .orders-table thead th {
            padding: 14px 16px;
            background: #f7f4f2;
            border-bottom: 1.5px solid #e2ddd9;
            color: #554e4a;
            font-size: 12.5px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            text-align: left;
            white-space: nowrap;
        }

        /* Table rows */
        .orders-table tbody td {
            padding: 14px 16px;
            border-bottom: 1px solid #eee9e6;
            color: #2e2824;
            font-size: 13.5px;
            line-height: 1.45;
            vertical-align: middle;
        }
        
.messages-filter {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    padding: 12px 18px;
    margin-bottom: 16px;
    background: #fff;
    border: 1px solid #e2ddd9;
    border-radius: 8px;
    box-sizing: border-box;
}

.filter-left {
    display: flex;
    align-items: center;
    gap: 10px;
}

.filter-label {
    font-size: 13.5px;
    font-weight: 500;
    color: #554e4a;
}

.messages-status-filter {
    height: 36px;
    padding: 0 12px;
    border: 1px solid #dcd5d1;
    border-radius: 6px;
    background: #fff;
    font-size: 13.5px;
    color: #713000;
    font-weight: 500;
}
.order-subtitle {
    margin: 6px 0 0;
    font-size: 13.5px;
    color: #7a726d;
}
        .orders-table tbody tr:last-child td {
            border-bottom: none;
        }

        .orders-table tbody tr:hover {
            background: #faf7f5;
        }

        /* Column widths */
        .orders-table th:nth-child(1),
        .orders-table td:nth-child(1) {
            width: 21%;
            padding-left: 16px;
        }

        .orders-table th:nth-child(2),
        .orders-table td:nth-child(2) {
            width: 22%;
        }

        .orders-table th:nth-child(3),
        .orders-table td:nth-child(3) {
            width: 16%;
        }

        .orders-table th:nth-child(4),
        .orders-table td:nth-child(4) {
            width: 13%;
        }

        .orders-table th:nth-child(5),
        .orders-table td:nth-child(5) {
            width: 16%;
        }

        .orders-table th:nth-child(6),
        .orders-table td:nth-child(6) {
            width: 12%;
            text-align: center;
        }

        /* Checkboxes */
        .order-checkbox {
            width: 9px;
            height: 9px;
            margin: 0;
            accent-color: #8b4513;
            vertical-align: middle;
        }

        /* Order ID */
        .order-id {
            color: #754018;
            font-size: 13.5px;
            font-weight: 600;
            white-space: nowrap;
        }

        /* Customer */
        .customer-details {
            display: flex;
            align-items: center;
            gap: 8px;
            min-width: 0;
        }

        .customer-avatar {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 28px;
            height: 28px;
            min-width: 28px;
            border-radius: 50%;
            background: #e8e5e1;
            color: #62564c;
            font-size: 12px;
            font-weight: 600;
        }

        .customer-name {
            overflow: hidden;
            color: #2e2824;
            font-size: 13.5px;
            font-weight: 600;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        /* Date and total */
        .order-date {
            color: #6e6661;
            font-size: 13px;
            white-space: nowrap;
        }

        .order-total {
            color: #2e2824;
            font-size: 13.5px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* Status badges */
        .order-status {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
            line-height: 1.2;
            white-space: nowrap;
        }

        .status-processing {
            background: #dceefb;
            border: 1px solid #c5e2f7;
            color: #245d8a;
        }

        .status-shipped {
            background: #eeeeee;
            border: 1px solid #dedede;
            color: #666;
        }

        .status-delivered {
            background: #e3f3e7;
            border: 1px solid #cce7d2;
            color: #277342;
        }

        .status-cancelled {
            background: #fde5e5;
            border: 1px solid #f5cccc;
            color: #b42323;
        }

        /* Actions */
        .order-actions {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .order-action {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 2px;
            border: none;
            background: transparent;
            color: #686868;
            font-size: 16px;
            line-height: 1;
            text-decoration: none;
            cursor: pointer;
        }

        .order-action:hover {
            color: #8b4513;
        }

        @media screen and (max-width: 700px) {
            .orders-page {
                padding: 14px;
            }

            .orders-header {
                align-items: flex-start;
            }

            .orders-title {
                font-size: 22px;
            }

            .orders-table {
                min-width: 510px;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="orders-page">

        <!-- Page heading -->
        <div class="orders-header">
            <div>
                <h1 class="orders-title">Orders Management</h1>
                <p class="order-subtitle">
                    Manage customer orders, track deliveries, and monitor order status.
                </p>
            </div>
        </div>
        <!-- Orders table -->
        <div class="orders-table-container">

            <table class="orders-table">

                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Customer</th>
                        <th>Date</th>
                        <th>Total</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <asp:Repeater ID="rptOrders" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <span class="order-id">#<%# Eval("OrderNumber") %></span>
                                </td>
                                <td>
                                    <div class="customer-details">
                                        <div class="customer-avatar"><%# Eval("FirstName").ToString().Length > 0 ? Eval("FirstName").ToString().Substring(0, 1).ToUpper() : "U" %></div>
                                        <span class="customer-name"><%# Eval("FirstName") %> <%# Eval("LastName") %></span>
                                    </div>
                                </td>
                                <td>
                                    <span class="order-date"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") %></span>
                                </td>
                                <td>
                                    <span class="order-total">&#8377;<%# String.Format("{0:N2}", Eval("TotalAmount")) %></span>
                                </td>
                                <td>
                                    <span class="order-status status-processing"><%# Eval("Status") %></span>
                                </td>
                                <td>
                                    <div class="order-actions">
                                        <a href='<%# "AdminOrders.aspx?action=del&id=" + Eval("OrderId") %>' class="order-action" title="Delete Order" style="color:#b42318;">&#128465;</a>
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