<%@ Page Title="Login" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Login.aspx.vb" Inherits="WebApp.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-main-wrapper">
        <!-- WoodVista Brand & Welcome Tagline -->
        <div class="wv-heading-section">
            <asp:Image ID="imgLogo" runat="server" ImageUrl="~/Images/woodvista-logo.png" AlternateText="WoodVista Logo" CssClass="wv-brand-logo" />
            <p class="wv-brand-subtitle">Welcome back to the showroom.</p>
        </div>

        <!-- Login Card -->
        <div class="wv-login-card">
            <h2 class="wv-card-title">Log in to your account</h2>

            <asp:Label ID="lblError" runat="server" CssClass="wv-validation-error" Visible="false" style="display:block; margin-bottom:12px; text-align:center; color:#b42318; font-weight:600;"></asp:Label>

            <!-- Email Address Field -->
            <div class="wv-form-group">
                <label for="<%= txtEmail.ClientID %>" class="wv-form-label">Email address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="wv-form-control" TextMode="SingleLine" placeholder="name@company.com" AutoCompleteType="None"></asp:TextBox>
                
                <!-- ASP.NET Server-Side RequiredFieldValidator for Email -->
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                    ControlToValidate="txtEmail" 
                    ErrorMessage="Email address is required." 
                    ValidationGroup="LoginGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Email address is required.
                </asp:RequiredFieldValidator>

                <!-- ASP.NET Server-Side RegularExpressionValidator for Email -->
                <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                    ControlToValidate="txtEmail" 
                    
                    ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$" 
                    ValidationGroup="LoginGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Please enter a valid email address.
                </asp:RegularExpressionValidator>
            </div>

            <!-- Password Field -->
            <div class="wv-form-group">
                <div class="wv-password-row">
                    <label for="<%= txtPassword.ClientID %>" class="wv-form-label">Password</label>
                    <a href="#" class="wv-forgot-link">Forgot password?</a>
                </div>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="wv-form-control" TextMode="Password" placeholder="enter password"></asp:TextBox>
                
                <!-- 1. ASP.NET Server-Side RequiredFieldValidator for Password -->
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                    ControlToValidate="txtPassword" 
                    
                    ValidationGroup="LoginGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Password is required.
                </asp:RequiredFieldValidator>

                <!-- 2. ASP.NET Server-Side RegularExpressionValidator for Password (Min 6 characters) -->
                <asp:RegularExpressionValidator ID="revPassword" runat="server" 
                    ControlToValidate="txtPassword" 
                    
                    ValidationExpression="^.{6,}$" 
                    ValidationGroup="LoginGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                    Password must be at least 8 characters 
                </asp:RegularExpressionValidator>

                <!-- 3. ASP.NET Server-Side CustomValidator for Password -->
                <asp:CustomValidator ID="cvPassword" runat="server" 
                    ControlToValidate="txtPassword" 
                    OnServerValidate="cvPassword_ServerValidate" 
                    ValidationGroup="LoginGroup" 
                    EnableClientScript="false" 
                    Display="Dynamic" 
                    CssClass="wv-validation-error">
                </asp:CustomValidator>
            </div>

            <!-- Remember Me Checkbox -->
            <div class="wv-checkbox-group">
                <label class="wv-checkbox-label">
                    <asp:CheckBox ID="chkRememberMe" runat="server" />
                    <span>Remember me</span>
                </label>
            </div>

            <!-- Sign In Button (Causes ASP.NET PostBack and Server Validation) -->
            <asp:Button ID="btnSignIn" runat="server" 
                Text="Sign In" 
                CssClass="wv-btn-primary" 
                OnClick="btnSignIn_Click" 
                ValidationGroup="LoginGroup" 
                CausesValidation="true" />

            <!-- Sign Up Link -->
            <div class="wv-card-footer">
                Don't have an account? <a href="Register.aspx" class="wv-create-link">Create account</a>
            </div>
        </div>
    </div>
</asp:Content>
