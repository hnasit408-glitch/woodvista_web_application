
<%@ Page Title="Profile Settings"
    Language="C#"
    MasterPageFile="~/Admin/AdminMaster.Master"
    AutoEventWireup="true"
    CodeBehind="AdminProfile.aspx.cs"
    Inherits="woodvista.Admin.AdminProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-page {
            padding: 24px 30px;
            color: #252525;
            font-family: Arial, sans-serif;
        }

        .profile-page h1 {
            margin: -10px 0 5px;
            font-size: 24px;
        }

        .profile-card {
            max-width: 800px;
            height:450px;
            padding: 22px;
            background: #fff;
            border: 1px solid #e8e3df;
            box-shadow: 0 1px 4px rgba(0,0,0,.05);
            border-radius:4px;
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
            margin: 0 0 7px;
            font-size: 9px;
            color:#30251d;
        }

        .profile-role {
            margin-bottom: 12px;
            color: #777;
            font-size: 8px;
        }

        .profile-tag {
            display: inline-block;
            margin-right: 6px;
            padding: 5px 10px;
            border-radius: 14px;
            background: #f1eeeb;
            font-size: 11px;
        }

        .profile-tag.admin {
            background: #85400c;
            color: #fff;
        }

        .profile-fields {
            padding: 20px 0;
        }

        .profile-field {
            margin-bottom: 14px;
        }

        .profile-field label {
            display: block;
            margin-bottom: 6px;
            color: #756d68;
            font-size: 11px;
            font-weight: bold;
            text-transform: uppercase;
        }

        .profile-value {
            padding: 10px;
            background: #f5f2f0;
            border-radius: 3px;
            font-size: 13px;
        }

        .profile-footer {
            display: flex;
            justify-content: flex-end;
            padding-top: 16px;
            border-top: 1px solid #eee8e4;
        }

        .profile-edit {
            padding: 12px 24px;
            border: 0;
            border-radius: 3px;
            background: #85400c;
            color: #fff;
            font-weight: bold;
            cursor: pointer;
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

        <section class="profile-card">
            <div class="profile-header">
                <img class="profile-photo"
                     src="../Images/profile.png"
                     alt="Profile photo" />

                <div>
                    <h2 class="profile-name" style="font-size: 18px;">Eleanor Vance</h2>
                    <div class="profile-role"style="font-size: 12px;">Showroom Manager</div>
                    <span class="profile-tag">◉ Austin Showroom</span>
                    <span class="profile-tag admin">★ Super Admin</span>
                </div>
            </div>

            <div class="profile-fields">
                <div class="profile-field">
                    <label>Email Address</label>
                    <div class="profile-value">eleanor.vance@woodvista.com</div>
                </div>

                <div class="profile-field">
                    <label>Phone Number</label>
                    <div class="profile-value">+1 (555) 019-2837</div>
                </div>

                <div class="profile-field">
                    <label>Department</label>
                    <div class="profile-value">Operations &amp; Inventory Management</div>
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
