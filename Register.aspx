<%@ Page Title="Create an Account" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Register.aspx.vb" Inherits="WebApp.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        /* Hide Master Page Header and Footer on Register Page */
        .wv-header,
        .wv-footer {
            display: none !important;
        }
        body, html {
            background-color: #ffffff;
        }
        .wv-main-wrapper {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 40px 20px 60px;
            background-color: #ffffff;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-main-wrapper">
        <!-- WoodVista Brand Logo Header -->
        <div class="wv-heading-section">
            <a href="Default.aspx">
                <asp:Image ID="imgLogo" runat="server" ImageUrl="~/Images/woodvista-logo.png" AlternateText="WoodVista Logo" CssClass="wv-brand-logo" />
            </a>
        </div>

        <!-- Registration Card -->
        <div class="wv-login-card">
            <h2 class="wv-card-title text-center">Create an Account</h2>
            <p class="wv-card-subtitle text-center">Join WoodVista Showroom</p>

            <asp:Label ID="lblError" runat="server" CssClass="wv-validation-error" Visible="false" style="display:block; margin-bottom:12px; text-align:center; color:#b42318; font-weight:600;"></asp:Label>

            <!-- Full Name Field -->
            <div class="wv-form-group">
                <label for="<%= txtFullName.ClientID %>" class="wv-form-label">Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="wv-form-control" TextMode="SingleLine" placeholder="enter name" AutoCompleteType="None"></asp:TextBox>
                
                <!-- Pure ASP.NET Server-Side RequiredFieldValidator (EnableClientScript="false") -->
                <asp:RequiredFieldValidator ID="rfvFullName" runat="server" 
                    ControlToValidate="txtFullName" 
                    ErrorMessage="Full Name is required." 
                    ValidationGroup="RegisterGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Full Name is required.
                </asp:RequiredFieldValidator>
            </div>

            <!-- Email Address Field -->
            <div class="wv-form-group">
                <label for="<%= txtEmail.ClientID %>" class="wv-form-label">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="wv-form-control" TextMode="SingleLine" placeholder="you@example.com" AutoCompleteType="None"></asp:TextBox>
                
                <!-- Pure ASP.NET Server-Side RequiredFieldValidator for Email -->
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                    ControlToValidate="txtEmail" 
                    ErrorMessage="Email Address is required." 
                    ValidationGroup="RegisterGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Email Address is required.
                </asp:RequiredFieldValidator>

                <!-- Pure ASP.NET Server-Side RegularExpressionValidator for Email -->
                <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                    ControlToValidate="txtEmail" 
                    ErrorMessage="Please enter a valid email address." 
                    ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$" 
                    ValidationGroup="RegisterGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Please enter a valid email address.
                </asp:RegularExpressionValidator>
            </div>

            <!-- Password Field -->
            <div class="wv-form-group">
                <label for="<%= txtPassword.ClientID %>" class="wv-form-label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="wv-form-control" TextMode="Password" placeholder="enter password"></asp:TextBox>
                
                <!-- Pure ASP.NET Server-Side RequiredFieldValidator for Password -->
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                    ControlToValidate="txtPassword" 
                    ErrorMessage="Password is required." 
                    ValidationGroup="RegisterGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Password is required.
                </asp:RequiredFieldValidator>

                <!-- Pure ASP.NET Server-Side RegularExpressionValidator for Password Length (Min 6 characters) -->
                <asp:RegularExpressionValidator ID="revPassword" runat="server" 
                    ControlToValidate="txtPassword" 
                    
                    ValidationExpression="^.{6,}$" 
                    ValidationGroup="RegisterGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Password must be at least 8 characters
                </asp:RegularExpressionValidator>
            </div>

            <!-- Confirm Password Field -->
            <div class="wv-form-group">
                <label for="<%= txtConfirmPassword.ClientID %>" class="wv-form-label">Confirm Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="wv-form-control" TextMode="Password" placeholder="confirm password"></asp:TextBox>
                
                <!-- Pure ASP.NET Server-Side RequiredFieldValidator for Confirm Password -->
                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" 
                    ControlToValidate="txtConfirmPassword" 
                    ErrorMessage="Please confirm your password." 
                    ValidationGroup="RegisterGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Please confirm your password.
                </asp:RequiredFieldValidator>

                <!-- Pure ASP.NET Server-Side CompareValidator (Matches Password) -->
                <asp:CompareValidator ID="cmpPassword" runat="server" 
                    ControlToValidate="txtConfirmPassword" 
                    ControlToCompare="txtPassword" 
                    ErrorMessage="Passwords do not match." 
                    ValidationGroup="RegisterGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Passwords do not match.
                </asp:CompareValidator>
            </div>

            <!-- Register Button (Causes ASP.NET PostBack and Server Validation) -->
            <asp:Button ID="btnRegister" runat="server" 
                Text="Register" 
                CssClass="wv-btn-primary" 
                OnClick="btnRegister_Click" 
                ValidationGroup="RegisterGroup" 
                CausesValidation="true" />

            <!-- Login Link -->
            <div class="wv-card-footer">
                Already have an account? <a href="Login.aspx" class="wv-create-link">Login</a>
            </div>
        </div>
    </div>
</asp:Content>
