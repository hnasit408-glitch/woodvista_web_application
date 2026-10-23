
<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminUsers.aspx.cs" Inherits="woodvista.Admin.AdminUsers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">

    <style>
        * {
            box-sizing: border-box;
        }

        .users-page {
            width: 100%;
            padding: 16px 24px;
            font-family: Arial, Helvetica, sans-serif;
            color: #60350f;
        }

        /* Heading and Add User button */
        .users-heading-row {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 6px;
            margin-bottom: 12px;
        }

        .users-title {
            font-size: 18px;
            font-weight: 700;
            line-height: 1.3;
            margin: 0 0 3px;
            color: #60350f;
        }

        .users-subtitle {
            font-size: 9px;
            line-height: 1.5;
            color: #777;
            margin: 0;
        }

        .add-user-button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
            width: 82px;
            height: 32px;
            flex-shrink: 0;
            border: none;
            border-radius: 3px;
            background: #8b4513;
            color: #fff;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 9px;
            font-weight: 600;
            text-decoration: none;
            white-space: nowrap;
            cursor: pointer;
        }

        .add-user-button:hover {
            background: #71370d;
            color: #fff;
        }

        .add-user-plus {
            font-size: 15px;
            font-weight: 400;
            line-height: 1;
        }

        /* Search and role filter */
        .users-toolbar {
            display: flex;
            align-items: center;
            gap: 8px;
            width: 100%;
            margin-bottom: 12px;
        }

        .users-search {
            width: 100%;
            max-width: 270px;
            height: 27px;
            padding: 0 9px;
            border: 1px solid #e4e2df;
            border-radius: 3px;
            background: #fff;
            color: #444;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 9px;
            outline: none;
        }

        .users-search:focus,
        .users-role-filter:focus {
            border-color: #8b4513;
        }

        .users-search::placeholder {
            color: #888;
            opacity: 1;
        }

        .users-role-filter {
            width: 78px;
            height: 27px;
            padding: 0 5px;
            border: 1px solid #e4e2df;
            border-radius: 3px;
            background: #fff;
            color: #555;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 8px;
            outline: none;
        }

        /* Table */
        .users-table-container {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #e8e6e3;
            border-radius: 3px;
            background: #fff;
        }

        .users-table {
            width: 100%;
            min-width: 500px;
            border-collapse: collapse;
            table-layout: fixed;
        }

        .users-table th {
            padding: 8px 6px;
            font-size: 8px;
            font-weight: 600;
            text-align: left;
            color: #555;
            background: #f8f7f6;
            border-bottom: 1px solid #e8e6e3;
            line-height: 1.2;
        }

        .users-table td {
            padding: 4px 2px;
            height: 45px;
            font-size: 20px;
            color: #555;
            border-bottom: 1px solid #eeece9;
            vertical-align: middle;
        }

        .users-table tbody tr:last-child td {
            border-bottom: none;
        }

        .users-table tbody tr:hover {
            background: #fcfaf8;
        }

        /* Column sizing */
        .users-table th:nth-child(1),
        .users-table td:nth-child(1) {
            width: 7%;
            text-align: center;
        }

        .users-table th:nth-child(2),
        .users-table td:nth-child(2) {
            width: 20%;
        }

        .users-table th:nth-child(3),
        .users-table td:nth-child(3) {
            width: 26%;
        }

        .users-table th:nth-child(4),
        .users-table td:nth-child(4) {
            width: 12%;
        }

        .users-table th:nth-child(5),
        .users-table td:nth-child(5) {
            width: 12%;
        }

        .users-table th:nth-child(6),
        .users-table td:nth-child(6) {
            width: 11%;
        }

        .users-table th:nth-child(7),
        .users-table td:nth-child(7) {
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
            gap: 3px;
            min-width: 0;
            font-size: 15px;
        }

        .user-avatar {
            width: 23px;
            height: 23px;
            min-width: 23px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            border-radius: 50%;
            background: #eee4d9;
            color: #89501f;
            font-size: 8px;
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
            font-size: 8px;
            line-height: 1.3;
            font-weight: 600;
            color: #333;
            font-size: 8px;

        }

        .user-email {
            display: block;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
            font-size: 7px;
            color: #777;
                        font-size: 8px;

        }


        /* Role badges */
        .user-role {
            display: inline-block;
            padding: 3px 5px;
            border-radius: 2px;
            background: #e9f0f5;
            color: #49677d;
            font-size: 7px;
            line-height: 1.1;
            white-space: nowrap;
            font-size: 9px;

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
            font-size: 7px;
            line-height: 1.4;
            color: #777;
            font-size: 8px;

        }

        /* Status badges */
        .user-status {
            display: inline-block;
            padding: 3px 5px;
            border-radius: 8px;
            font-size: 7px;
            font-weight: 600;
            line-height: 1.1;
            white-space: nowrap;
            font-size: 8px;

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
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 5px;
            font-size: 10px;

        }

        .user-action {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 14px;
            height: 12px;
            padding: 0;
            border: none;
            background: transparent;
            color: #666;
            font-size: 10px;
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

        <!-- Search and role filter -->
        <div class="users-toolbar">

            <asp:TextBox
                ID="txtSearchUsers"
                runat="server"
                CssClass="users-search"
                placeholder="⌕  Search users by name or email...">
            </asp:TextBox>

            <asp:DropDownList
                ID="ddlUserRoles"
                runat="server"
                CssClass="users-role-filter">
                <asp:ListItem Text="All Roles" Value="All" />
                <asp:ListItem Text="Admin" Value="Admin" />
                <asp:ListItem Text="Manager" Value="Manager" />
                <asp:ListItem Text="Sales" Value="Sales" />
                <asp:ListItem Text="Staff" Value="Staff" />
            </asp:DropDownList>

        </div>

        <!-- Users table -->
        <div class="users-table-container">

            <table class="users-table">

                <thead>
                    <tr>
                        <th>
                            <input type="checkbox" class="user-checkbox" />
                        </th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Join<br />date</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <!-- User 1 -->
                    <tr>
                        <td>
                            <input type="checkbox" class="user-checkbox" />
                        </td>

                        <td>
                            <div class="user-details">
                                <div class="user-avatar">
                                    <img src="../Images/profile.jpg" alt="Eleanor" />
                                </div>
                                <span class="user-name">Eleanor Vance</span>
                            </div>
                        </td>

                        <td>
                            <span class="user-email">eleanor@example.com</span>
                        </td>

                        <td>
                            <span class="user-role">Admin</span>
                        </td>

                        <td>
                            <span class="user-join-date">Oct 12,<br />2023</span>
                        </td>

                        <td>
                            <span class="user-status status-active">Active</span>
                        </td>

                        <td>
                            <div class="user-actions">
                                <a href="#" class="user-action" title="View">&#9675;</a>
                                <a href="#" class="user-action" title="Edit">&#9998;</a>
                                <a href="#" class="user-action" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                    <!-- User 2 -->
                    <tr>
                        <td>
                            <input type="checkbox" class="user-checkbox" />
                        </td>

                        <td>
                            <div class="user-details">
                                <div class="user-avatar">MT</div>
                                <span class="user-name">Marcus Thorne</span>
                            </div>
                        </td>

                        <td>
                            <span class="user-email">marcus@example.com</span>
                        </td>

                        <td>
                            <span class="user-role role-manager">Manager</span>
                        </td>

                        <td>
                            <span class="user-join-date">Nov 05,<br />2023</span>
                        </td>

                        <td>
                            <span class="user-status status-active">Active</span>
                        </td>

                        <td>
                            <div class="user-actions">
                                <a href="#" class="user-action" title="View">&#9675;</a>
                                <a href="#" class="user-action" title="Edit">&#9998;</a>
                                <a href="#" class="user-action" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                    <!-- User 3 -->
                    <tr>
                        <td>
                            <input type="checkbox" class="user-checkbox" />
                        </td>

                        <td>
                            <div class="user-details">
                                <div class="user-avatar">SJ</div>
                                <span class="user-name">Sarah Jenkins</span>
                            </div>
                        </td>

                        <td>
                            <span class="user-email">s_jenkins@example.com</span>
                        </td>

                        <td>
                            <span class="user-role role-staff">Staff</span>
                        </td>

                        <td>
                            <span class="user-join-date">Jan 22,<br />2024</span>
                        </td>

                        <td>
                            <span class="user-status status-active">Active</span>
                        </td>

                        <td>
                            <div class="user-actions">
                                <a href="#" class="user-action" title="View">&#9675;</a>
                                <a href="#" class="user-action" title="Edit">&#9998;</a>
                                <a href="#" class="user-action" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                    <!-- User 4 -->
                    <tr>
                        <td>
                            <input type="checkbox" class="user-checkbox" />
                        </td>

                        <td>
                            <div class="user-details">
                                <div class="user-avatar">LC</div>
                                <span class="user-name">Liam Chen</span>
                            </div>
                        </td>

                        <td>
                            <span class="user-email">l.chen@example.com</span>
                        </td>

                        <td>
                            <span class="user-role role-staff">Staff</span>
                        </td>

                        <td>
                            <span class="user-join-date">Feb 14,<br />2024</span>
                        </td>

                        <td>
                            <span class="user-status status-inactive">Inactive</span>
                        </td>

                        <td>
                            <div class="user-actions">
                                <a href="#" class="user-action" title="View">&#9675;</a>
                                <a href="#" class="user-action" title="Edit">&#9998;</a>
                                <a href="#" class="user-action" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                </tbody>

            </table>

        </div>

    </div>

</asp:Content>
