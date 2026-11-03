
<%@ Page Title="Edit Profile" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminEditProfile.aspx.cs" Inherits="woodvista.Admin.AdminEditProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .edit-page, .edit-page * {
            box-sizing: border-box;
        }

        .edit-page {
            font-family: Arial, Helvetica, sans-serif;
            color: #282522;
            background: #faf9f7;
            width: 100%;
            min-height: calc(100vh - 70px);
            padding: 18px 26px;
            overflow-x: hidden;
        }

        .edit-heading {
            max-width: 900px;
            margin: 0 auto 18px;
        }

        .edit-heading h1 {
            font-size: 27px;
            font-weight: 700;
            margin: 0 0 6px;
        }

        .edit-heading p {
            font-size: 13px;
            color: #77716c;
            margin: 0;
        }

        .edit-card {
            width: 100%;
            max-width: 900px;
            margin: 0 auto;
            padding: 24px 30px;
            background: #fff;
            border: 1px solid #e7e4e0;
            box-shadow: 0 2px 8px rgba(0,0,0,.035);
        }

        .edit-identity {
            padding-bottom: 17px;
            border-bottom: 1px solid #e9e5e1;
        }

        .profile-header {
            display: flex;
            align-items: center;
            gap: 17px;
        }

        .profile-photo {
            width: 65px;
            height: 65px;
            flex: 0 0 65px;
            object-fit: cover;
            border: 1px solid #e7d7c8;
            border-radius: 50%;
            background: #f4e9df;
        }

        .profile-details h2 {
            font-size: 19px;
            font-weight: 700;
            margin: 0 0 5px;
        }

        .profile-details p {
            font-size: 12px;
            color: #77716c;
            margin: 0 0 5px;
        }

        .photo-label {
            display: inline-block;
            font-size: 12.5px;
            font-weight: 700;
            color: #85400d;
            margin-bottom: 6px;
        }

        .photo-file {
            display: block;
            max-width: 100%;
            font-size: 12.5px;
        }

        .edit-form {
            padding-top: 17px;
        }

        .edit-field {
            min-width: 0;
            margin-bottom: 14px;
        }

        .edit-field label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            color: #36322e;
            margin-bottom: 7px;
        }

        .edit-input {
            display: block;
            width: 100%;
            height: 40px;
            padding: 0 12px;
            border: 1px solid #dcd8d4;
            border-radius: 6px;
            background: #fff;
            color: #38332f;
            font-family: inherit;
            font-size: 13.5px;
            outline: none;
        }

        .edit-input:focus {
            border-color: #98551f;
        }

        .edit-columns {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .edit-security {
            margin-top: 2px;
            padding-top: 14px;
            border-top: 1px solid #e9e5e1;
        }

        .edit-security h2 {
            font-size: 16px;
            margin: 0 0 12px;
        }

        .edit-help {
            display: block;
            color: #89837e;
            font-size: 10px;
            margin-top: 6px;
        }

        .edit-error {
            display: block;
            color: #bd2929;
            font-size: 11px;
            font-weight: normal;
            margin-top: 5px;
        }

        .edit-summary {
            color: #bd2929;
            font-size: 12px;
            margin-top: 12px;
        }

        .edit-actions {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-top: 14px;
            padding-top: 14px;
            border-top: 1px solid #e9e5e1;
        }

        .edit-btn {
            min-width: 105px;
            height: 37px;
            padding: 0 16px;
            border-radius: 2px;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
        }

        .edit-cancel {
            border: 1px solid #c9a68b;
            color: #85400d;
            background: #fff;
        }

        .edit-update {
            border: 1px solid #85400d;
            color: #fff;
            background: #85400d;
        }

        .edit-cancel:hover {
            background: #faf3ed;
        }

        .edit-update:hover {
            background: #673006;
        }

        @media screen and (max-height: 800px) and (min-width: 701px) {
            .edit-page {
                padding-top: 12px;
                padding-bottom: 10px;
            }

            .edit-heading {
                margin-bottom: 12px;
            }

            .edit-card {
                padding-top: 16px;
                padding-bottom: 14px;
            }

            .edit-identity {
                padding-bottom: 11px;
            }

            .edit-form {
                padding-top: 11px;
            }

            .edit-field {
                margin-bottom: 8px;
            }

            .edit-security {
                padding-top: 9px;
            }

            .edit-security h2 {
                margin-bottom: 8px;
            }

            .edit-actions {
                margin-top: 9px;
                padding-top: 9px;
            }
        }

        @media screen and (max-width: 700px) {
            .edit-page {
                padding: 15px 12px;
                overflow: visible;
            }

            .edit-card {
                padding: 20px 15px;
            }

            .edit-columns {
                grid-template-columns: 1fr;
                gap: 0;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <main class="edit-page">

        <header class="edit-heading">
            <h1>Edit Profile</h1>
            <p>Update personal information and security settings.</p>
        </header>

        <section class="edit-card">

            <!-- Profile picture and information -->
            <div class="edit-identity">
                <div class="profile-header">

                    <asp:Image ID="imgProfile" runat="server"
                        CssClass="profile-photo"
                        ImageUrl="~/Images/profile.png"
                        AlternateText="Profile photo" />

                    <div class="profile-details">
                        <h2><asp:Literal ID="litHeaderName" runat="server">Admin</asp:Literal></h2>
                        <p><asp:Literal ID="litHeaderRole" runat="server">Showroom Manager</asp:Literal></p>

                        <asp:Label ID="lblPhoto" runat="server"
                            AssociatedControlID="fuProfilePhoto"
                            Text="Change Photo"
                            CssClass="photo-label" />

                        <asp:FileUpload ID="fuProfilePhoto" runat="server"
                            CssClass="photo-file" accept=".jpg,.jpeg,.png,.webp,.gif" />
                    </div>

                </div>
            </div>

            <div class="edit-form">
                <asp:Label ID="lblStatus" runat="server" Visible="false" style="display:block; padding:12px 16px; margin-bottom:16px; border-radius:4px; font-weight:600; font-size:13px;"></asp:Label>

               

                <!-- Full Name -->
                <div class="edit-field">

                    <asp:Label ID="lblFullName" runat="server"
                        AssociatedControlID="txtFullName"
                        Text="Full Name" />

                    <asp:TextBox ID="txtFullName" runat="server"
                        CssClass="edit-input"
                        MaxLength="80"
                        placeholder=" enter your full name" />

                    <asp:RequiredFieldValidator ID="rfvFullName"
                        runat="server"
                        ControlToValidate="txtFullName"
                        ValidationGroup="EditProfileGroup"
                        EnableClientScript="false"
                        Display="Dynamic"
                        CssClass="edit-error"
                        ErrorMessage="Full name is required."
                        Text="Please enter your full name." />

                </div>

                <!-- Email and Phone -->
                <div class="edit-columns">

                    <div class="edit-field">

                        <asp:Label ID="lblEmail" runat="server"
                            AssociatedControlID="txtEmail"
                            Text="Email Address" />

                        <asp:TextBox ID="txtEmail" runat="server"
                            CssClass="edit-input"
                             placeholder=" enter your email"
                            TextMode="Email"
                            MaxLength="120" />

                        <asp:RequiredFieldValidator ID="rfvEmail"
                            runat="server"
                            ControlToValidate="txtEmail"
                            ValidationGroup="EditProfileGroup"
                            EnableClientScript="false"
                            Display="Dynamic"
                            CssClass="edit-error"
                            ErrorMessage="Email address is required."
                            Text="Please enter your email address." />

                        <asp:RegularExpressionValidator ID="revEmail"
                            runat="server"
                            ControlToValidate="txtEmail"
                            ValidationGroup="EditProfileGroup"
                            EnableClientScript="false"
                            Display="Dynamic"
                            CssClass="edit-error"
                            ValidationExpression="^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"
                            ErrorMessage="Enter a valid email address."
                            Text="Please enter a valid email address." />

                    </div>

                    <div class="edit-field">

                        <asp:Label ID="lblPhone" runat="server"
                            AssociatedControlID="txtPhone"
                            Text="Phone Number" />

                        <asp:TextBox ID="txtPhone" runat="server"
                            CssClass="edit-input"
                             placeholder=" enter your Phone Number "
                            MaxLength="20" />

                        <asp:RequiredFieldValidator ID="rfvPhone"
                            runat="server"
                            ControlToValidate="txtPhone"
                            ValidationGroup="EditProfileGroup"
                            EnableClientScript="false"
                            Display="Dynamic"
                            CssClass="edit-error"
                            ErrorMessage="Phone number is required."
                            Text="Please enter your phone number." />

                        <asp:RegularExpressionValidator ID="revPhone"
                            runat="server"
                            ControlToValidate="txtPhone"
                            ValidationGroup="EditProfileGroup"
                            EnableClientScript="false"
                            Display="Dynamic"
                            CssClass="edit-error"
                            ValidationExpression="^\+?[0-9\s().-]{7,20}$"
                            ErrorMessage="Enter a valid phone number."
                            Text="Please enter a valid phone number." />

                    </div>

                </div>

                <!-- Department -->
                <div class="edit-field">
                    <asp:Label ID="lblDepartment" runat="server"
                        AssociatedControlID="txtDepartment"
                        Text="Department" />

                    <asp:TextBox ID="txtDepartment" runat="server"
                        CssClass="edit-input"
                        MaxLength="100"
                        placeholder="Operations & Inventory Management" />
                </div>

                <!-- Security -->
                <div class="edit-security">

                    <h2>Security</h2>

                    <div class="edit-field">

                        <asp:Label ID="lblPassword" runat="server"
                            AssociatedControlID="txtPassword"
                            Text="New Password (Optional)" />

                        <asp:TextBox ID="txtPassword" runat="server"
                            CssClass="edit-input"
                            TextMode="Password"
                            MaxLength="64"
                            placeholder="Enter new password" />

                        <asp:RegularExpressionValidator ID="revPassword"
                            runat="server"
                            ControlToValidate="txtPassword"
                            ValidationGroup="EditProfileGroup"
                            EnableClientScript="false"
                            Display="Dynamic"
                            CssClass="edit-error"
                            ValidationExpression="^$|^.{8,64}$"
                            ErrorMessage="Password must contain 8 to 64 characters."
                            Text="Password must be 8–64 characters if provided." />

                        <span class="edit-help">
                            Leave blank to keep the current password.
                        </span>

                    </div>

                </div>

                <!-- Design-only buttons -->
                <div class="edit-actions">

                    <asp:Button ID="btnCancel" runat="server"
                        Text="Cancel"
                        CssClass="edit-btn edit-cancel"
                        CausesValidation="false"
                        OnClick="btnCancel_Click" />

                    <asp:Button ID="btnUpdateProfile" runat="server"
                        Text="Update Profile"
                        CssClass="edit-btn edit-update"
                        CausesValidation="true"
                        ValidationGroup="EditProfileGroup"
                        OnClick="btnUpdateProfile_Click" />

                </div>

            </div>

        </section>

    </main>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var fileInput = document.getElementById('<%= fuProfilePhoto.ClientID %>');
            var imgPreview = document.getElementById('<%= imgProfile.ClientID %>');
            if (fileInput && imgPreview) {
                fileInput.addEventListener('change', function () {
                    if (fileInput.files && fileInput.files[0]) {
                        var reader = new FileReader();
                        reader.onload = function (e) {
                            imgPreview.src = e.target.result;
                        };
                        reader.readAsDataURL(fileInput.files[0]);
                    }
                });
            }
        });
    </script>

</asp:Content>
