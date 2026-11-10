<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminMessage.aspx.cs" Inherits="woodvista.Admin.AdminMessage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .messages-page {
            font-family: inherit;
            color: #292522;
            width: 100%;
            max-width: 100%;
            box-sizing: border-box;
            padding: 28px 36px;
        }

        .messages-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            margin-bottom: 24px;
        }

        .messages-title {
            margin: 0;
            font-size: 26px;
            font-weight: 700;
            color: #60350f;
            line-height: 1.2;
        }

        .messages-subtitle {
            margin: 6px 0 0;
            font-size: 13.5px;
            color: #7a726d;
        }

        .messages-search {
            width: 280px;
            max-width: 100%;
            height: 40px;
            box-sizing: border-box;
            padding: 0 14px;
            border: 1px solid #dcd5d1;
            border-radius: 6px;
            background: #fff;
            font-size: 13.5px;
            outline: none;
            transition: border-color 0.15s ease, box-shadow 0.15s ease;
        }

        .messages-search:focus {
            border-color: #713000;
            box-shadow: 0 0 0 3px rgba(113, 48, 0, 0.1);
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
            outline: none;
            cursor: pointer;
        }

        .messages-status-filter:focus {
            border-color: #713000;
        }

        .messages-table-wrap {
            width: 100%;
            max-width: 100%;
            overflow-x: auto;
            border: 1px solid #e2ddd9;
            border-radius: 8px;
            background: #fff;
            box-sizing: border-box;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }

        .messages-table {
            width: 100%;
            border-collapse: collapse;
            table-layout: fixed;
            text-align: left;
        }

        .messages-table th {
            padding: 14px 16px;
            background: #f7f4f2;
            border-bottom: 1.5px solid #e2ddd9;
            color: #554e4a;
            font-size: 12.5px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .messages-table td {
            padding: 14px 16px;
            border-bottom: 1px solid #eee9e6;
            font-size: 13.5px;
            line-height: 1.45;
            vertical-align: middle;
            color: #2e2824;
            overflow-wrap: break-word;
        }

        .messages-table tbody tr:last-child td {
            border-bottom: none;
        }

        .messages-table tbody tr:hover {
            background: #faf7f5;
        }

        .messages-table .unread-row {
            background: #fffdfb;
        }

        .messages-table .unread-row td {
            font-weight: 600;
            color: #1a1614;
        }

        .messages-table .email-cell,
        .messages-table .date-cell {
            color: #6e6661;
            font-weight: 400;
            font-size: 13px;
        }

        .messages-table .sender-cell {
            font-weight: 600;
            color: #60350f;
        }

        .messages-checkbox {
            width: 16px;
            height: 16px;
            accent-color: #713000;
            cursor: pointer;
        }

        .status-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 11.5px;
            font-weight: 600;
            white-space: nowrap;
        }

        .unread-badge {
            background: #fee4e2;
            color: #b42318;
        }

        .read-badge {
            background: #f0eded;
            color: #554e4a;
        }

        .replied-badge {
            background: #e0f2fe;
            color: #026aa2;
        }

        .message-actions {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 6px;
        }

        .message-action {
            display: inline-flex;
            justify-content: center;
            align-items: center;
            width: 30px;
            height: 30px;
            border: 0;
            border-radius: 6px;
            background: transparent;
            color: #6c635e;
            font-size: 16px;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.15s ease;
        }

        .message-action:hover {
            background: #ede7e3;
            color: #713000;
        }

        .message-action.delete:hover {
            background: #fee4e2;
            color: #b42318;
        }

        @media (max-width: 900px) {
            .messages-page {
                padding: 16px;
            }

            .messages-table {
                min-width: 720px;
            }
        }

        @media (max-width: 600px) {
            .messages-header {
                align-items: stretch;
                flex-direction: column;
            }

            .messages-search {
                width: 100%;
            }

            .messages-filter {
                align-items: flex-start;
                flex-direction: column;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="messages-page">

        <!-- Page Header -->
        <div class="messages-header">
            <div>
                <h1 class="messages-title">Messages</h1>
                <p class="messages-subtitle">
                    Manage customer inquiries and contact requests.
                </p>
            </div>
        </div>

        <!-- Messages Table -->
        <div class="messages-table-wrap">
            <table class="messages-table">
                <colgroup>
                    <col style="width: 18%;" />
                    <col style="width: 24%;" />
                    <col style="width: 44%;" />
                    <col style="width: 14%;" />
                    <col style="width: 80px;" />
                </colgroup>

                <thead>
                    <tr>
                        <th>Sender</th>
                        <th>Email</th>
                        <th>Subject</th>
                        <th>Date</th>
                        <th style="text-align: center;">Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <asp:Repeater ID="rptMessages" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td class="sender-cell"><%# Eval("FullName") %></td>
                                <td class="email-cell"><%# Eval("Email") %></td>
                                <td><%# Eval("Message") %></td>
                                <td class="date-cell"><%# Convert.ToDateTime(Eval("SubmittedAt")).ToString("MMM dd, yyyy") %></td>
                                <td>
                                    <div class="message-actions">
                                        <a href='<%# "AdminMessage.aspx?action=del&id=" + Eval("MessageId") %>' class="message-action delete" title="Delete">&#128465;</a>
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