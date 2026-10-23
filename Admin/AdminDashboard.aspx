<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="woodvista.Admin.AdminDashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">


 <style>
        * {
            box-sizing: border-box;
        }

        html, body {
            margin: 0;
            padding: 0;
        }

        .main-content {
            height: 100%;
            min-height: 0;
            overflow: hidden !important;
        }

        .dashboard {
            width: 100%;
            height: 100%;
            padding: 16px 24px;
            overflow: hidden;
            background: #faf8f7;
            font-family: Arial, Helvetica, sans-serif;
            color: #30251d;

        }

        .dashboard-title {
            margin: 0 0 5px;
            font-size: 18px;
            line-height: 23px;
            font-weight: 700;
            color: #60350f;
        }


        .dashboard-subtitle {
            margin: 0;
            font-size: 9px;
            line-height: 14px;
            color: #77716e;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 8px;
            margin-bottom: 10px;
        }

        .stat-card {
            height: 82px;
            padding: 12px 14px;
            background: #fff;
            border: 1px solid #eee9e6;
            overflow: hidden;
            border-radius: 4px;
        }

        .stat-label {
            margin-bottom: 7px;
            font-size: 11px;
            line-height: 14px;
            font-weight: 600;
            color: #716b67;
        }

        .stat-value {
            font-size: 22px;
            line-height: 26px;
            font-weight: 700;
            color: #111;
        }

        .users-panel {
            width: 100%;
            background: #fff;
            border: 1px solid #eee9e6;
            overflow: hidden;
            border-radius: 4px;
        }

        .panel-heading {
            height: 43px;
            display: flex;
            align-items: center;
            padding: 0 13px;
            background: #f5f2f0;
            border-bottom: 1px solid #e7e2df;
            color: #60350f;
            font-size: 13px;
            font-weight: 700;
        }

        .users-table {
            width: 100%;
            border-collapse: collapse;
            table-layout: fixed;
            font-size: 11px;
        }

        .users-table thead {
            background: #faf8f7;
        }

        .users-table th {
            height: 31px;
            padding: 0 11px;
            text-align: left;
            color: #503018;
            font-weight: 700;
            border-bottom: 1px solid #e7e2df;
        }

        .users-table td {
            height: 34px;
            padding: 0 11px;
            color: #716b67;
            border-bottom: 1px solid #e7e2df;
            overflow-wrap: anywhere;
        }

        .users-table td:first-child {
            color: #30251d;
            font-weight: 700;
        }

        .users-table tbody tr:last-child td {
            border-bottom: none;
        }

        .role-badge {
            display: inline-block;
            padding: 3px 7px;
            border-radius: 3px;
            background: #e8e4df;
            color: #514943;
            font-size: 10px;
            line-height: 12px;
            font-weight: 700;
            white-space: nowrap;
        }

        .role-admin {
            background: #d9efff;
            color: #17638c;
        }

        .status-badge {
            display: inline-block;
            padding: 3px 9px;
            border-radius: 14px;
            background: #006b80;
            color: #fff;
            font-size: 10px;
            line-height: 12px;
            font-weight: 700;
            text-align: center;
            white-space: nowrap;
        }

        /* Laptop screen */
        @media (max-width: 900px) {
            .dashboard {
                padding: 14px;
            }

            .stats-grid {
                gap: 8px;
            }

            .stat-card {
                padding: 10px;
            }

            .users-table th,
            .users-table td {
                padding-left: 7px;
                padding-right: 7px;
                font-size: 10px;
            }
        }

        /* Small screen: keep content compact */
        @media (max-width: 600px) {
            .dashboard {
                padding: 10px;
            }

            .dashboard-title {
                font-size: 18px;
            }

            .stats-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 8px;
            }

            .stat-card {
                height: 74px;
            }

            .users-table th,
            .users-table td {
                padding-left: 4px;
                padding-right: 4px;
                font-size: 9px;
            }

            .role-badge,
            .status-badge {
                font-size: 9px;
                padding: 3px 4px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard">

        <h1 class="dashboard-title">Dashboard Overview</h1>

        <p class="dashboard-subtitle">
            A quick summary of your showroom's performance.
        </p>

        <div class="stats-grid">

            <div class="stat-card">
                <div class="stat-label">Products</div>
                <div class="stat-value">12</div>
            </div>

            <div class="stat-card">
                <div class="stat-label">Users</div>
                <div class="stat-value">5</div>
            </div>

            <div class="stat-card">
                <div class="stat-label">Orders</div>
                <div class="stat-value">8</div>
            </div>

            <div class="stat-card">
                <div class="stat-label">Messages</div>
                <div class="stat-value">4</div>
            </div>

        </div>

        <div class="users-panel">

            <div class="panel-heading">Admin Users</div>

            <table class="users-table">

                <colgroup>
                    <col style="width:24%;" />
                    <col style="width:34%;" />
                    <col style="width:17%;" />
                    <col style="width:25%;" />
                </colgroup>

                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>
                    <tr>
                        <td>Eleanor Vance</td>
                        <td>eleanor.v@example.com</td>
                        <td><span class="role-badge role-admin">Admin</span></td>
                        <td><span class="status-badge">Active</span></td>
                    </tr>

                    <tr>
                        <td>Marcus Thorne</td>
                        <td>marcus.t@example.com</td>
                        <td><span class="role-badge">Manager</span></td>
                        <td><span class="status-badge">Active</span></td>
                    </tr>

                    <tr>
                        <td>Sarah Jenkins</td>
                        <td>s.jenkins@example.com</td>
                        <td><span class="role-badge">Staff</span></td>
                        <td><span class="status-badge">Active</span></td>
                    </tr>
                </tbody>

            </table>

        </div>

    </div>

</asp:Content>
