<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="AdminLogin.aspx.cs"
    Inherits="woodvista.AdminLogin"
    EnableEventValidation="true" %>


<!DOCTYPE html>
<html>
<head runat="server">
    <title>WoodVista - Admin Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <style>
        * {
            box-sizing: border-box;
        }

        html, body {
            margin: 0;
            min-height: 100%;
            font-family: Arial, Helvetica, sans-serif;
        }

        body {
            background: #f7f4f3;
            color: #60350f;
        }

        .page-container {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px 16px 35px;
        }

        .brand {
            text-align: center;
            margin-bottom: 18px;
        }

        .brand-logo {
            width: 40px;
            height: 40px;
            margin: 0 auto 7px;
            color: #99551d;
            font-size: 23px;
            font-weight: bold;
            line-height: 30px;
        }

        .brand h1 {
            font-size: 24px;
            line-height: 29px;
            color: #60350f;
            margin: 0 0 8px;
            font-weight: 700;
        }

        .brand p {
            color: #77716e;
            font-size: 12px;
            margin: 0;
        }

        .login-card {
            width: 308px;
            max-width: 100%;
            background: #ffffff;
            border: 2px solid #eee9e6;
            padding: 20px 18px 18px;
        }

        .login-title {
            font-size: 18px;
            font-weight: 700;
            margin: 0 0 20px;
            color: #30251d;
        }

        .form-group {
            margin-bottom: 16px;
        }

        .form-label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            margin-bottom: 6px;
            color: #503018;
        }

        .form-input {
            display: block;
            width: 100%;
            height: 41px;
            border: 2px solid #eee9e6;
            border-radius: 0;
            padding: 0 10px;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 12px;
            color: #40352d;
            background: #ffffff;
        }

        .form-input:focus {
            outline: none;
            border-color: #99551d;
        }

        .form-input::placeholder {
            color: #8b8581;
            opacity: 1;
        }

        .forgot-row {
            text-align: right;
            margin-top: -8px;
            margin-bottom: 22px;
        }

        .forgot-link {
            color: #8b4a16;
            text-decoration: none;
            font-size: 11px;
        }

        .forgot-link:hover {
            text-decoration: underline;
        }

        .validation-error {
            display: block;
            color: #b42318;
            font-size: 11px;
            margin-top: 4px;
        }

        .login-button {
            display: block;
            width: 100%;
            height: 39px;
            background: #91450f;
            border: 1px solid #91450f;
            color: #ffffff;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
        }

        .login-button:hover {
            background: #572500;
        }

        .message {
            display: block;
            margin-top: 12px;
            text-align: center;
            font-size: 12px;
            color: #26733a;
        }
        .register-text {
            text-align: center;
            margin-top: 19px;
            color: #77716e;
            font-size: 12px;
            line-height: 18px;
        }

        .register-text a {
            color: #60350f;
            font-weight: 700;
            text-decoration: none;
        }

        .register-text a:hover {
            text-decoration: underline;
        }

        @media (max-width: 360px) {
            .page-container {
                padding-top: 24px;
            }

            .brand {
                margin-bottom: 28px;
            }

            .login-card {
                width: 100%;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="page-container">

            <div class="brand">
                 <img src="../Images/woodvista.JPG"
                      alt="WoodVista Logo"
                      class="brand-logo" />

                 <h1>Admin Portal</h1>
                 <p>Join WoodVista today.</p>
            </div>

            <div class="login-card">

                <h2 class="login-title">Sign In</h2>

                <div class="form-group">
                    <asp:Label
                        ID="lblEmail"
                        runat="server"
                        AssociatedControlID="txtEmail"
                        CssClass="form-label"
                        Text="Email" />

                    <asp:TextBox
                        ID="txtEmail"
                        runat="server"
                        CssClass="form-input"
                        TextMode="Email"
                        MaxLength="254"
                        placeholder="Enter Email" />

                    <asp:RequiredFieldValidator
                        ID="rfvEmail"
                        runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email address is required."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="LoginGroup" />

                    <asp:RegularExpressionValidator
                        ID="revEmail"
                        runat="server"
                        ControlToValidate="txtEmail"
                        ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                        ErrorMessage="Enter a valid email address."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="LoginGroup" />
                </div>

                <div class="form-group">
                    <asp:Label
                        ID="lblPassword"
                        runat="server"
                        AssociatedControlID="txtPassword"
                        CssClass="form-label"
                        Text="Password" />

                    <asp:TextBox
                        ID="txtPassword"
                        runat="server"
                        CssClass="form-input"
                        TextMode="Password"
                        MaxLength="64"
                        placeholder="Enter your password" />

                    <asp:RequiredFieldValidator
                        ID="rfvPassword"
                        runat="server"
                        ControlToValidate="txtPassword"
                        ErrorMessage="Password is required."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="LoginGroup" />
                </div>

                <div class="forgot-row">
                    <asp:HyperLink
                        ID="lnkForgotPassword"
                        runat="server"
                        NavigateUrl="ForgotPassword.aspx"
                        CssClass="forgot-link"
                        Text="Forgot password?" />
                </div>

                <asp:Button
                    ID="btnSignIn"
                    runat="server"
                    Text="Sign In"
                    CssClass="login-button"
                    ValidationGroup="LoginGroup"
                    OnClick="btnSignIn_Click" />

                <asp:Label
                    ID="lblMessage"
                    runat="server"
                    CssClass="message"
                    EnableViewState="false" />

              
                
                <div class="register-text">
                    Don't have an account?
                    <asp:HyperLink
                        ID="lnkRegister"
                        runat="server"
                        NavigateUrl="AdminRegister.aspx"
                        Text="Register">
                    </asp:HyperLink>
                </div>


            </div>
        </div>
    </form>
</body>
</html>
