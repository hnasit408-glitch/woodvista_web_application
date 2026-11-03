
<%@ Page Title="Profile Settings"
    Language="C#"
    MasterPageFile="~/Admin/AdminMaster.Master"
    AutoEventWireup="true"
    CodeBehind="AdminProfile.aspx.cs"
    Inherits="woodvista.Admin.AdminProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-page {
            padding: 28px 36px;
            color: #292522;
            font-family: inherit;
        }

        .profile-page h1 {
            margin: 0 0 18px;
            font-size: 26px;
            font-weight: 700;
            color: #60350f;
        }

        .profile-card {
            max-width: 800px;
            padding: 24px 28px;
            background: #fff;
            border: 1px solid #e2ddd9;
            box-shadow: 0 1px 3px rgba(0,0,0,.04);
            border-radius: 8px;
        }

        .profile-header {
            display: flex;
            align-items: center;
            gap: 18px;
            padding-bottom: 22px;
            border-bottom: 1px solid #eee8e4;
        }

        .profile-photo {
            width: 86px;
            height: 86px;
            border: 3px solid #8a460d;
            border-radius: 50%;
            object-fit: cover;
        }

        .profile-name {
            margin: 0 0 6px;
            font-size: 20px;
            color: #30251d;
        }

        .profile-role {
            margin-bottom: 10px;
            color: #6e6661;
            font-size: 13.5px;
        }

        .profile-tag {
            display: inline-block;
            margin-right: 6px;
            padding: 5px 12px;
            border-radius: 14px;
            background: #f1eeeb;
            font-size: 12px;
        }

        .profile-tag.admin {
            background: #85400c;
            color: #fff;
        }

        .profile-fields {
            padding: 20px 0;
        }

        .profile-field {
            margin-bottom: 16px;
        }

        .profile-field label {
            display: block;
            margin-bottom: 6px;
            color: #554e4a;
            font-size: 12.5px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .profile-value {
            padding: 12px 14px;
            background: #f7f4f2;
            border-radius: 6px;
            font-size: 13.5px;
            color: #2e2824;
        }

        .profile-footer {
            display: flex;
            justify-content: flex-end;
            padding-top: 16px;
            border-top: 1px solid #eee8e4;
        }

        .profile-edit {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 11px 22px;
            border: 0;
            border-radius: 6px;
            background: #85400c;
            color: #fff;
            font-size: 13.5px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            transition: background 0.15s ease;
        }

        .profile-edit:hover {
            background: #673006;
        }

        @media (max-width: 600px) {
            .profile-page {
                padding: 16px;
            }

            .profile-card {
                padding: 16px;
            }

            .profile-header {
                align-items: flex-start;
                flex-wrap: wrap;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <main class="profile-page">
        <h1>Profile Settings</h1>

        <asp:Panel ID="pnlSuccess" runat="server" Visible="false" style="max-width:800px; padding:12px 18px; margin-bottom:16px; border-radius:6px; background:#edfbf0; border:1px solid #c3eecf; color:#186a2e; font-weight:600; font-size:13.5px;">
            Profile updated successfully!
        </asp:Panel>

        <section class="profile-card">
            <div class="profile-header">
                <asp:Image ID="imgProfile" runat="server"
                     CssClass="profile-photo"
                     ImageUrl="~/Images/profile.png"
                     AlternateText="Profile photo" />

                <div>
                    <h2 class="profile-name"><asp:Literal ID="litAdminName" runat="server">Eleanor Vance</asp:Literal></h2>
                    <div class="profile-role"><asp:Literal ID="litAdminRole" runat="server">Showroom Manager</asp:Literal></div>
                    <span class="profile-tag">◉ Austin Showroom</span>
                    <span class="profile-tag admin">★ Super Admin</span>
                </div>
            </div>

            <div class="profile-fields">
                <div class="profile-field">
                    <label>Email Address</label>
                    <div class="profile-value"><asp:Literal ID="litAdminEmail" runat="server">admin@woodvista.com</asp:Literal></div>
                </div>

                <div class="profile-field">
                    <label>Phone Number</label>
                    <div class="profile-value"><asp:Literal ID="litAdminPhone" runat="server">+91 9876543210</asp:Literal></div>
                </div>

                <div class="profile-field">
                    <label>Department</label>
                    <div class="profile-value"><asp:Literal ID="litAdminDept" runat="server">Operations &amp; Inventory Management</asp:Literal></div>
                </div>
            </div>

            <div class="profile-footer">
                <a href="AdminEditProfile.aspx" class="profile-edit">
                    &#9998; Edit Profile
                </a>
            </div>
        </section>
    </main>
</asp:Content>
