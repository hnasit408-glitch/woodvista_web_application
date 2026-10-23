<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminOrders.aspx.cs" Inherits="woodvista.Admin.AdminOrders" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">



 <style>
        * {
            box-sizing: border-box;
        }

        .orders-page {
            width: 100%;
            padding: 16px 24px;
            font-family: Arial, Helvetica, sans-serif;
            color: #292929;
        }

        /* Heading */
        .orders-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 12px;
        }

        .orders-title {
            margin: 0;
            color: #60350f;
            font-size: 18px;
            font-weight: 700;
            line-height: 1.3;
        }

        /* Search */
        .orders-search {
            width: 135px;
            height: 27px;
            flex-shrink: 0;
            padding: 0 9px;
            border: 1px solid #e5e1de;
            border-radius: 3px;
            background: #fff;
            color: #444;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 8px;
            outline: none;
        }

        .orders-search:focus {
            border-color: #8b4513;
        }

        .orders-search::placeholder {
            color: #777;
            opacity: 1;
        }

        /* Table container */
        .orders-table-container {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #e8e5e2;
            border-radius: 3px;
            background: #fff;
        }

        .orders-table {
            width: 100%;
            min-width: 510px;
            table-layout: fixed;
            border-collapse: collapse;
        }

        /* Table headings */
        .orders-table thead th {
            padding: 8px 5px;
            background: #f7f5f4;
            border-bottom: 1px solid #e7e4e1;
            color: #514840;
            font-size: 9px;
            font-weight: 600;
            text-align: left;
            white-space: nowrap;
        }

        /* Table rows */
        .orders-table tbody td {
            height: 36px;
            padding: 7px 5px;
            border-bottom: 1px solid #efedeb;
            color: #484848;
            font-size: 8px;
            vertical-align: middle;
        }
        
.messages-filter {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    padding: 9px 12px;
    margin-bottom: 10px;
    background: #fff;
    border: 1px solid #e5dfdc;
    border-radius: 4px;
    box-sizing: border-box;
}

.filter-left {
    display: flex;
    align-items: center;
    gap: 8px;
}

.filter-label {
    font-size: 11px;
    color: #625b57;
}

.messages-status-filter {
    height: 28px;
    padding: 0 8px;
    border: 1px solid #e5dfdc;
    border-radius: 4px;
    background: #fff;
    font-size: 11px;
    color: #713500;
}
.order-subtitle {
    margin: 5px 0 0;
    font-size: 11px;
    color: #817873;
}
        .orders-table tbody tr:last-child td {
            border-bottom: none;
        }

        .orders-table tbody tr:hover {
            background: #fcfaf8;
        }

        /* Column widths */
        .orders-table th:nth-child(1),
        .orders-table td:nth-child(1) {
            width: 6%;
            text-align: center;
        }

        .orders-table th:nth-child(2),
        .orders-table td:nth-child(2) {
            width: 20%;
        }

        .orders-table th:nth-child(3),
        .orders-table td:nth-child(3) {
            width: 20%;
        }

        .orders-table th:nth-child(4),
        .orders-table td:nth-child(4) {
            width: 15%;
        }

        .orders-table th:nth-child(5),
        .orders-table td:nth-child(5) {
            width: 12%;
        }

        .orders-table th:nth-child(6),
        .orders-table td:nth-child(6) {
            width: 15%;
        }

        .orders-table th:nth-child(7),
        .orders-table td:nth-child(7) {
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
            font-size: 7px;
            white-space: nowrap;
            font-size: 8px;
        }

        /* Customer */
        .customer-details {
            display: flex;
            align-items: center;
            gap: 4px;
            min-width: 0;
        }

        .customer-avatar {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 18px;
            height: 18px;
            min-width: 18px;
            border-radius: 50%;
            background: #e8e5e1;
            color: #62564c;
            font-size: 7px;
            font-weight: 600;
        }

        .customer-name {
            overflow: hidden;
            color: #333;
            font-size: 7px;
            text-overflow: ellipsis;
            white-space: nowrap;
            font-size: 9px;

        }

        /* Date and total */
        .order-date {
            color: #555;
            font-size: 7px;
            white-space: nowrap;
            font-size: 8px;
        }

        .order-total {
            color: #292929;
            font-size: 7px;
            font-weight: 700;
            white-space: nowrap;
            font-size: 8px;
        }

        /* Status badges */
        .order-status {
            display: inline-block;
            padding: 3px 5px;
            border-radius: 2px;
            font-size: 9px;
            font-weight: 500;
            line-height: 1.1;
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
            gap: 5px;
        }

        .order-action {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 13px;
            height: 14px;
            padding: 0;
            border: none;
            background: transparent;
            color: #686868;
            font-size: 11px;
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
                font-size: 16px;
            }

            .orders-table {
                min-width: 510px;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="orders-page">

        <!-- Page heading and search -->
        <div class="orders-header">
            <div>
            <h1 class="orders-title">Orders Management</h1>
            <p class="order-subtitle">
Manage customer orders, track deliveries, and monitor order status.</p>             </p>
                </div>
            <asp:TextBox
                ID="txtSearchOrders"
                runat="server"
                CssClass="orders-search"
                placeholder="⌕  Search orders...">
            </asp:TextBox>

        </div>
         <!-- Filter Bar -->
 <div class="messages-filter">
     <div class="filter-left">
         <label class="filter-label" for="messageStatus">
             Filter by Status:
         </label>

         <select id="messageStatus" class="messages-status-filter">
             <option>All Orders</option>
             <option>Delivered</option>
             <option>Processing</option>
             <option>Shipped</option>
             <option>Cancelled</option>
         </select>
     </div>

    
 </div>
        <!-- Orders table -->
        <div class="orders-table-container">

            <table class="orders-table">

                <thead>
                    <tr>
                        <th>
                            <input
                                type="checkbox"
                                class="order-checkbox"
                                aria-label="Select all orders" />
                        </th>

                        <th>Order ID</th>
                        <th>Customer</th>
                        <th>Date</th>
                        <th>Total</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <!-- Order 1 -->
                    <tr>
                        <td>
                            <input
                                type="checkbox"
                                class="order-checkbox"
                                aria-label="Select order 1042" />
                        </td>

                        <td>
                            <span class="order-id">#ORD-2024-1042</span>
                        </td>

                        <td>
                            <div class="customer-details">
                                <div class="customer-avatar">JD</div>
                                <span class="customer-name">John Doe</span>
                            </div>
                        </td>

                        <td>
                            <span class="order-date">Oct 24, 2024</span>
                        </td>

                        <td>
                            <span class="order-total">₹1,245.00</span>
                        </td>

                        <td>
                            <span class="order-status status-processing">
                                Processing
                            </span>
                        </td>

                        <td>
                            <div class="order-actions">
                                <a href="#" class="order-action"
                                   title="View Details"
                                   aria-label="View order details">&#9673;</a>

                                <a href="#" class="order-action"
                                   title="Edit Order"
                                   aria-label="Edit order">&#9998;</a>
                            </div>
                        </td>
                    </tr>

                    <!-- Order 2 -->
                    <tr>
                        <td>
                            <input
                                type="checkbox"
                                class="order-checkbox"
                                aria-label="Select order 1041" />
                        </td>

                        <td>
                            <span class="order-id">#ORD-2024-1041</span>
                        </td>

                        <td>
                            <div class="customer-details">
                                <div class="customer-avatar">AS</div>
                                <span class="customer-name">Alice Smith</span>
                            </div>
                        </td>

                        <td>
                            <span class="order-date">Oct 23, 2024</span>
                        </td>

                        <td>
                            <span class="order-total">₹450.50</span>
                        </td>

                        <td>
                            <span class="order-status status-shipped">
                                Shipped
                            </span>
                        </td>

                        <td>
                            <div class="order-actions">
                                <a href="#" class="order-action"
                                   title="View Details"
                                   aria-label="View order details">&#9673;</a>

                                <a href="#" class="order-action"
                                   title="Edit Order"
                                   aria-label="Edit order">&#9998;</a>
                            </div>
                        </td>
                    </tr>

                    <!-- Order 3 -->
                    <tr>
                        <td>
                            <input
                                type="checkbox"
                                class="order-checkbox"
                                aria-label="Select order 1040" />
                        </td>

                        <td>
                            <span class="order-id">#ORD-2024-1040</span>
                        </td>

                        <td>
                            <div class="customer-details">
                                <div class="customer-avatar">BW</div>
                                <span class="customer-name">Bob Wilson</span>
                            </div>
                        </td>

                        <td>
                            <span class="order-date">Oct 22, 2024</span>
                        </td>

                        <td>
                            <span class="order-total">₹3,100.00</span>
                        </td>

                        <td>
                            <span class="order-status status-delivered">
                                Delivered
                            </span>
                        </td>

                        <td>
                            <div class="order-actions">
                                <a href="#" class="order-action"
                                   title="View Details"
                                   aria-label="View order details">&#9673;</a>

                                <a href="#" class="order-action"
                                   title="Edit Order"
                                   aria-label="Edit order">&#9998;</a>
                            </div>
                        </td>
                    </tr>

                    <!-- Order 4 -->
                    <tr>
                        <td>
                            <input
                                type="checkbox"
                                class="order-checkbox"
                                aria-label="Select order 1039" />
                        </td>

                        <td>
                            <span class="order-id">#ORD-2024-1039</span>
                        </td>

                        <td>
                            <div class="customer-details">
                                <div class="customer-avatar">CD</div>
                                <span class="customer-name">Charlie Davis</span>
                            </div>
                        </td>

                        <td>
                            <span class="order-date">Oct 20, 2024</span>
                        </td>

                        <td>
                            <span class="order-total">₹890.00</span>
                        </td>

                        <td>
                            <span class="order-status status-cancelled">
                                Cancelled
                            </span>
                        </td>

                        <td>
                            <div class="order-actions">
                                <a href="#" class="order-action"
                                   title="View Details"
                                   aria-label="View order details">&#9673;</a>

                                <a href="#" class="order-action"
                                   title="Edit Order"
                                   aria-label="Edit order">&#9998;</a>
                            </div>
                        </td>
                    </tr>

                </tbody>

            </table>

        </div>

    </div>

</asp:Content>