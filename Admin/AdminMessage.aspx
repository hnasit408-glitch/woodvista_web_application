<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminMessage.aspx.cs" Inherits="woodvista.Admin.AdminMessage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">

 <style>

.messages-page {
    font-family: Arial, sans-serif;
    color: #252222;
    width: 100%;
    max-width: 100%;
    box-sizing: border-box;
    padding: 16px 24px;
    overflow-x: hidden;

}

.messages-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 16px;
}

.messages-title {
    margin: 0;
    font-size: 22px;
    font-weight: 700;
    color: #60350f;
}

.messages-subtitle {
    margin: 5px 0 0;
    font-size: 11px;
    color: #817873;
}

.messages-search {
    width: 220px;
    max-width: 100%;
    height: 32px;
    box-sizing: border-box;
    padding: 0 10px;
    border: 1px solid #e5dfdc;
    border-radius: 4px;
    background: #fff;
    font-size: 11px;
    outline: none;
}

.messages-search:focus {
    border-color: #713500;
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

.messages-count {
    color: #817873;
    font-size: 10px;
}

.messages-table-wrap {
    width: 100%;
    max-width: 100%;
    overflow: hidden;
    border: 1px solid #e5dfdc;
    border-radius: 4px;
    background: #fff;
    box-sizing: border-box;
}

.messages-table {
    width: 100%;
    min-width: 0;
    border-collapse: collapse;
    table-layout: fixed;
    text-align: left;
}

.messages-table th {
    padding: 10px 6px;
    background: #f6f3f2;
    border-bottom: 1px solid #e5dfdc;
    color: #625b57;
    font-size: 9px;
    font-weight: 600;
    overflow-wrap: anywhere;
}

.messages-table td {
    padding: 10px 6px;
    border-bottom: 1px solid #eee9e6;
    font-size: 10px;
    line-height: 1.35;
    vertical-align: middle;
    overflow-wrap: anywhere;
    word-break: normal;
}

.messages-table tbody tr:last-child td {
    border-bottom: none;
}

.messages-table tbody tr:hover {
    background: #faf7f5;
}

.messages-table .unread-row td {
    font-weight: 600;
}

.messages-table .email-cell,
.messages-table .date-cell {
    color: #756d68;
    font-weight: 400;
}

.messages-table .sender-cell {
    font-weight: 600;
}

.messages-checkbox {
    width: 12px;
    height: 12px;
    accent-color: #713500;
    cursor: pointer;
}

.status-badge {
    display: inline-block;
    padding: 4px 6px;
    border-radius: 20px;
    font-size: 9px;
    font-weight: 600;
    white-space: nowrap;
}

.unread-badge {
    background: #ffdfdc;
    color: #b42318;
}

.read-badge {
    background: #eae8e7;
    color: #625b57;
}

.replied-badge {
    background: #dff3ff;
    color: #00658a;
}

.message-actions {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 4px;
}

.message-action {
    display: inline-flex;
    justify-content: center;
    align-items: center;
    width: 22px;
    height: 24px;
    border: 0;
    border-radius: 3px;
    background: transparent;
    color: #716964;
    font-size: 14px;
    text-decoration: none;
    cursor: pointer;
}

.message-action:hover {
    background: #f0eded;
    color: #713500;
}

.message-action.delete:hover {
    color: #b42318;
}

.messages-empty {
    padding: 20px !important;
    text-align: center;
    color: #817873;
}

@media (max-width: 900px) {
    .messages-page {
        padding: 10px;
    }

    .messages-table th,
    .messages-table td {
        padding: 8px 4px;
        font-size: 9px;
    }

    .status-badge {
        padding: 3px 5px;
        font-size: 8px;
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

    .messages-table-wrap {
        overflow-x: auto;
    }

    .messages-table {
        min-width: 650px;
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

            <div>
                <input type="text"
                    class="messages-search"
                    placeholder="⌕  Search messages..." />
            </div>
        </div>

        <!-- Filter Bar -->
        <div class="messages-filter">
            <div class="filter-left">
                <label class="filter-label" for="messageStatus">
                    Filter by Status:
                </label>

                <select id="messageStatus" class="messages-status-filter">
                    <option>All Messages</option>
                    <option>Unread</option>
                    <option>Read</option>
                    <option>Replied</option>
                </select>
            </div>

           
        </div>

        <!-- Messages Table -->
        <div class="messages-table-wrap">
            <table class="messages-table">
               <colgroup>
                    <col style="width: 4%;" />
                    <col style="width: 13%;" />
                    <col style="width: 19%;" />
                    <col style="width: 27%;" />
                    <col style="width: 12%;" />
                    <col style="width: 12%;" />
                    <col style="width: 13%;" />
                </colgroup>

                <thead>
                    <tr>
                        <th>
                            <input type="checkbox"
                                class="messages-checkbox"
                                aria-label="Select all messages" />
                        </th>
                        <th>Sender</th>
                        <th>Email</th>
                        <th>Subject</th>
                        <th>Date</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <tr class="unread-row">
                        <td>
                            <input type="checkbox" class="messages-checkbox"
                                aria-label="Select Eleanor Vance message" />
                        </td>
                        <td class="sender-cell">Eleanor Vance</td>
                        <td class="email-cell">eleanor.v@example.com</td>
                        <td>Inquiry regarding bulk order of Oak Veneer for hotel project</td>
                        <td class="date-cell">Oct 24, 2024</td>
                        <td><span class="status-badge unread-badge">Unread</span></td>
                        <td>
                            <div class="message-actions">
                                <a href="#" class="message-action" title="View">&#128065;</a>
                                <a href="#" class="message-action delete" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                    <tr>
                        <td>
                            <input type="checkbox" class="messages-checkbox"
                                aria-label="Select Marcus Thorne message" />
                        </td>
                        <td class="sender-cell">Marcus Thorne</td>
                        <td class="email-cell">m.thorne@buildcorp.com</td>
                        <td>Technical specifications for Marine Plywood 18mm</td>
                        <td class="date-cell">Oct 23, 2024</td>
                        <td><span class="status-badge read-badge">Read</span></td>
                        <td>
                            <div class="message-actions">
                                <a href="#" class="message-action" title="View">&#128065;</a>
                                <a href="#" class="message-action delete" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                    <tr>
                        <td>
                            <input type="checkbox" class="messages-checkbox"
                                aria-label="Select Sarah Jenkins message" />
                        </td>
                        <td class="sender-cell">Sarah Jenkins</td>
                        <td class="email-cell">sarah.j.design@gmail.com</td>
                        <td>Sample request: Walnut Laminate Series C</td>
                        <td class="date-cell">Oct 21, 2024</td>
                        <td><span class="status-badge replied-badge">Replied</span></td>
                        <td>
                            <div class="message-actions">
                                <a href="#" class="message-action" title="View">&#128065;</a>
                                <a href="#" class="message-action delete" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                    <tr class="unread-row">
                        <td>
                            <input type="checkbox" class="messages-checkbox"
                                aria-label="Select David Chen message" />
                        </td>
                        <td class="sender-cell">David Chen</td>
                        <td class="email-cell">david.chen@archstudio.net</td>
                        <td>Pricing query for custom dimension MDF boards</td>
                        <td class="date-cell">Oct 20, 2024</td>
                        <td><span class="status-badge unread-badge">Unread</span></td>
                        <td>
                            <div class="message-actions">
                                <a href="#" class="message-action" title="View">&#128065;</a>
                                <a href="#" class="message-action delete" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>

                    <tr>
                        <td>
                            <input type="checkbox" class="messages-checkbox"
                                aria-label="Select Olivia Rossi message" />
                        </td>
                        <td class="sender-cell">Olivia Rossi</td>
                        <td class="email-cell">orossi@interiors.co.uk</td>
                        <td>Delivery schedule for Order #WW-8923</td>
                        <td class="date-cell">Oct 19, 2024</td>
                        <td><span class="status-badge read-badge">Read</span></td>
                        <td>
                            <div class="message-actions">
                                <a href="#" class="message-action" title="View">&#128065;</a>
                                <a href="#" class="message-action delete" title="Delete">&#128465;</a>
                            </div>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

    </div>

</asp:Content>