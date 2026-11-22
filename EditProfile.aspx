<%@ Page Title="Edit Profile" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="EditProfile.aspx.vb" Inherits="WebApp.EditProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-edit-profile-wrapper">
        <div class="wv-edit-profile-card">
            <h1 class="wv-edit-profile-title">Edit Profile</h1>

            <asp:Label ID="lblMsg" runat="server" Visible="false" style="display:block; padding:12px; margin-bottom:18px; border-radius:6px; font-weight:600; text-align:center;"></asp:Label>

            <!-- Profile Photo Upload & Live Preview -->
            <div class="wv-edit-form-group" style="display:flex; align-items:center; gap:18px; padding-bottom:18px; border-bottom:1px solid #ece7e3; margin-bottom:20px;">
                <asp:Image ID="imgProfilePreview" runat="server" ImageUrl="~/Images/avatar-alex.jpg" AlternateText="Profile Photo"
                    style="width:76px; height:76px; border-radius:50%; object-fit:cover; border:2px solid #8b4513; flex-shrink:0;" />
                <div style="flex:1; min-width:0;">
                    <label class="wv-edit-form-label" for="<%= fuProfilePhoto.ClientID %>" style="margin-bottom:6px; display:block;">Profile Photo</label>
                    <asp:FileUpload ID="fuProfilePhoto" runat="server" accept=".jpg,.jpeg,.png,.webp,.gif" style="font-size:13px; max-width:100%;" />
                    <div style="font-size:12px; color:#7a726d; margin-top:4px;">JPG, PNG, WEBP or GIF (Max 5 MB)</div>
                </div>
            </div>

            <!-- Profile Name -->
            <div class="wv-edit-form-group">
                <label class="wv-edit-form-label" for="<%= txtProfileName.ClientID %>">Profile Name</label>
                <asp:TextBox ID="txtProfileName" runat="server" CssClass="wv-edit-form-control" placeholder="enter name" AutoCompleteType="None"></asp:TextBox>
                
                <asp:RequiredFieldValidator ID="rfvProfileName" runat="server" 
                    ControlToValidate="txtProfileName" 
                    ErrorMessage="Profile Name is required." 
                    ValidationGroup="EditProfileGroup" 
                    EnableClientScript="true" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Profile Name is required.
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator ID="revProfileName" runat="server" 
                    ControlToValidate="txtProfileName" 
                    ErrorMessage="Please enter your full name (first and last name)." 
                    ValidationExpression="^[a-zA-Z]{2,}(?:\s+[a-zA-Z]{1,})+$" 
                    ValidationGroup="EditProfileGroup" 
                    EnableClientScript="true" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Please enter your full name (first and last name).
                </asp:RegularExpressionValidator>
            </div>

            <!-- Email -->
            <div class="wv-edit-form-group">
                <label class="wv-edit-form-label" for="<%= txtEmail.ClientID %>">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="wv-edit-form-control" TextMode="SingleLine" placeholder="enter email" AutoCompleteType="None"></asp:TextBox>
                
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                    ControlToValidate="txtEmail" 
                    ErrorMessage="Email address is required." 
                    ValidationGroup="EditProfileGroup" 
                    EnableClientScript="true" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Email address is required.
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                    ControlToValidate="txtEmail" 
                    ErrorMessage="Please enter a valid email address." 
                    ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$" 
                    ValidationGroup="EditProfileGroup" 
                    EnableClientScript="true" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Please enter a valid email address.
                </asp:RegularExpressionValidator>
            </div>

            <!-- Phone -->
            <div class="wv-edit-form-group">
                <label class="wv-edit-form-label" for="<%= txtPhone.ClientID %>">Phone</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="wv-edit-form-control" TextMode="SingleLine" placeholder="enter phone number " AutoCompleteType="None"></asp:TextBox>
                
                <asp:RequiredFieldValidator ID="rfvPhone" runat="server" 
                    ControlToValidate="txtPhone" 
                    ErrorMessage="Phone number is required." 
                    ValidationGroup="EditProfileGroup" 
                    EnableClientScript="true" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Phone number is required.
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator ID="revPhone" runat="server" 
                    ControlToValidate="txtPhone" 
                    ErrorMessage="Please enter a valid phone number (at least 10 digits)." 
                    ValidationExpression="^(?:\+?\d{1,3}[-.\s]?)?(?:\(?\d{3}\)?[-.\s]?)?\d{3}[-.\s]?\d{4}$" 
                    ValidationGroup="EditProfileGroup" 
                    EnableClientScript="true" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Please enter a valid phone number (at least 10 digits).
                </asp:RegularExpressionValidator>
            </div>

            <!-- Address -->
            <div class="wv-edit-form-group" style="margin-bottom: 28px;">
                <label class="wv-edit-form-label" for="<%= txtAddress.ClientID %>">Address</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="wv-edit-form-textarea" TextMode="MultiLine" Rows="3" placeholder="enter address"></asp:TextBox>
                
                <asp:RequiredFieldValidator ID="rfvAddress" runat="server" 
                    ControlToValidate="txtAddress" 
                    ErrorMessage="Address is required." 
                    ValidationGroup="EditProfileGroup" 
                    EnableClientScript="true" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Address is required.
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator ID="revAddress" runat="server" 
                    ControlToValidate="txtAddress" 
                    ErrorMessage="Please enter a complete address including street (minimum 20 characters)." 
                    ValidationExpression="^(?=.*[0-9])(?=.*[a-zA-Z])[\s\S]{20,200}$" 
                    ValidationGroup="EditProfileGroup" 
                    EnableClientScript="true" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Please enter a complete address including street (minimum 20 characters).
                </asp:RegularExpressionValidator>
            </div>

            <!-- Action Buttons: Cancel & Update Profile -->
            <div class="wv-edit-actions-row">
                <a href="Profile.aspx" class="wv-btn-edit-cancel">Cancel</a>
                <asp:Button ID="btnUpdateProfile" runat="server" 
                    Text="Update Profile" 
                    CssClass="wv-btn-edit-submit" 
                    ValidationGroup="EditProfileGroup" 
                    CausesValidation="true" 
                    OnClick="btnUpdateProfile_Click" />
            </div>
        </div>
    </div>

    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function () {
            var fileInput = document.getElementById('<%= fuProfilePhoto.ClientID %>');
            var previewImg = document.getElementById('<%= imgProfilePreview.ClientID %>');
            if (fileInput && previewImg) {
                fileInput.addEventListener('change', function () {
                    if (fileInput.files && fileInput.files[0]) {
                        var reader = new FileReader();
                        reader.onload = function (e) {
                            previewImg.src = e.target.result;
                        };
                        reader.readAsDataURL(fileInput.files[0]);
                    }
                });
            }
        });
    </script>
</asp:Content>
