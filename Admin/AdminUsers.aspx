
<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminUsers.aspx.cs" Inherits="woodvista.Admin.AdminUsers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">

    <style>
        * {
            box-sizing: border-box;
        }

        .users-page {
            width: 100%;
            padding: 28px 36px;
            font-family: inherit;
            color: #292522;
        }

        /* Heading and Add User button */
        .users-heading-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            margin-bottom: 24px;
        }

        .users-title {
            font-size: 26px;
            font-weight: 700;
            line-height: 1.2;
            margin: 0;
            color: #60350f;
        }

        .users-subtitle {
            font-size: 13.5px;
            line-height: 1.45;
            color: #7a726d;
            margin: 6px 0 0;
        }

        .add-user-button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 40px;
            padding: 0 16px;
            flex-shrink: 0;
            border: none;
            border-radius: 6px;
            background: #713000;
            color: #fff;
            font-family: inherit;
            font-size: 13.5px;
            font-weight: 600;
            text-decoration: none;
            white-space: nowrap;
            cursor: pointer;
        }

        .add-user-button:hover {
            background: #8b4310;
            color: #fff;
        }

        .add-user-plus {
            font-size: 16px;
            font-weight: 600;
            line-height: 1;
        }

        /* Search and role filter */
        .users-toolbar {
            display: flex;
            align-items: center;
            gap: 12px;
            width: 100%;
            margin-bottom: 16px;
        }

        .users-search {
            width: 100%;
            max-width: 300px;
            height: 40px;
            padding: 0 14px;
            border: 1px solid #dcd5d1;
            border-radius: 6px;
            background: #fff;
            color: #292522;
            font-family: inherit;
            font-size: 13.5px;
            outline: none;
        }

        .users-search:focus,
        .users-role-filter:focus {
            border-color: #713000;
        }

        .users-search::placeholder {
            color: #7a726d;
            opacity: 1;
        }

        .users-role-filter {
            width: 140px;
            height: 40px;
            padding: 0 12px;
            border: 1px solid #dcd5d1;
            border-radius: 6px;
            background: #fff;
            color: #713000;
            font-family: inherit;
            font-size: 13.5px;
            font-weight: 500;
            outline: none;
        }

        /* Table */
        .users-table-container {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #e2ddd9;
            border-radius: 8px;
            background: #fff;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }

        .users-table {
            width: 100%;
            min-width: 650px;
            border-collapse: collapse;
            table-layout: fixed;
        }

        .users-table th {
            padding: 14px 16px;
            font-size: 12.5px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            text-align: left;
            color: #554e4a;
            background: #f7f4f2;
            border-bottom: 1.5px solid #e2ddd9;
            line-height: 1.4;
        }

        .users-table td {
            padding: 14px 16px;
            font-size: 13.5px;
            line-height: 1.45;
            color: #2e2824;
            border-bottom: 1px solid #eee9e6;
            vertical-align: middle;
        }

        .users-table tbody tr:last-child td {
            border-bottom: none;
        }

        .users-table tbody tr:hover {
            background: #faf7f5;
        }

        /* Column sizing */
        .users-table th:nth-child(1),
        .users-table td:nth-child(1) {
            width: 23%;
            padding-left: 16px;
        }

        .users-table th:nth-child(2),
        .users-table td:nth-child(2) {
            width: 28%;
        }

        .users-table th:nth-child(3),
        .users-table td:nth-child(3) {
            width: 13%;
        }

        .users-table th:nth-child(4),
        .users-table td:nth-child(4) {
            width: 13%;
        }

        .users-table th:nth-child(5),
        .users-table td:nth-child(5) {
            width: 11%;
        }

        .users-table th:nth-child(6),
        .users-table td:nth-child(6) {
            width: 12%;
            text-align: center;
        }

        /* Checkbox */
        .user-checkbox {
            width: 10px;
            height: 10px;
            margin: 0;
            accent-color: #8b4513;
            vertical-align: middle;
        }

        /* Avatar and name */
        .user-details {
            display: flex;
            align-items: center;
            gap: 10px;
            min-width: 0;
        }

        .user-avatar {
            width: 30px;
            height: 30px;
            min-width: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            border-radius: 50%;
            background: #eee4d9;
            color: #89501f;
            font-size: 12px;
            font-weight: 700;
        }

        .user-avatar img {
            display: block;
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .user-name {
            display: block;
            max-width: 100%;
            overflow-wrap: anywhere;
            font-size: 13.5px;
            line-height: 1.45;
            font-weight: 600;
            color: #2e2824;
        }

        .user-email {
            display: block;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
            font-size: 13px;
            color: #6e6661;
        }


        /* Role badges */
        .user-role {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            background: #e9f0f5;
            color: #49677d;
            font-size: 12px;
            line-height: 1.2;
            white-space: nowrap;
        }

        .role-manager {
            background: #ece9e5;
            color: #5d534a;
        }

        .role-staff {
            background: #eeeeee;
            color: #666;
        }

        /* Join dates */
        .user-join-date {
            display: block;
            font-size: 13px;
            line-height: 1.45;
            color: #6e6661;
        }

        /* Status badges */
        .user-status {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
            line-height: 1.2;
            white-space: nowrap;
        }

        .status-active {
            color: #fff;
            background: #0784a5;
        }

        .status-inactive {
            color: #fff;
            background: #d92732;
        }

        /* Action icons */
        .user-actions {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            font-size: 16px;
        }

        .user-action {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 2px;
            border: none;
            background: transparent;
            color: #666;
            font-size: 16px;
            line-height: 1;
            text-decoration: none;
            cursor: pointer;
        }

        .user-action:hover {
            color: #8b4513;
        }

        @media screen and (max-width: 700px) {
            .users-page {
                padding: 14px;
            }

            .users-table {
                min-width: 500px;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="users-page">

        <!-- Page heading and Add User button -->
        <div class="users-heading-row">

            <div>
                <h1 class="users-title">Users Management</h1>

                <p class="users-subtitle">
                    Manage system users and roles.
                </p>
            </div>

            <a href="AddUser.aspx" class="add-user-button">
                <span class="add-user-plus">+</span>
                Add User
            </a>

        </div>

        <!-- Users table -->
        <div class="users-table-container">

            <table class="users-table">

                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Join<br />date</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <asp:Repeater ID="rptUsers" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div class="user-details">
                                        <div class="user-avatar">
                                            <img src="../Images/profile.png" alt="User" />
                                        </div>
                                        <span class="user-name"><%# Eval("FullName") %></span>
                                    </div>
                                </td>
                                <td>
                                    <span class="user-email"><%# Eval("Email") %></span>
                                </td>
                                <td>
                                    <span class="user-role">Customer</span>
                                </td>
                                <td>
                                    <span class="user-join-date"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") %></span>
                                </td>
                                <td>
                                    <span class="user-status status-active">Active</span>
                                </td>
                                <td>
                                    <div class="user-actions">
                                        <a href='<%# "AdminUsers.aspx?action=del&id=" + Eval("UserId") %>' class="user-action" title="Delete" style="color:#b42318;">&#128465;</a>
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
