
<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="AdminRegister.aspx.cs"
    Inherits="woodvista.AdminRegister"
    EnableEventValidation="true" %>


<!DOCTYPE html>
<html>
<head runat="server">
    <title>WoodVista - Admin Register</title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0" />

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
            background-color: #f7f4f3;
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

        .register-card {
            width: 266px;
            max-width: 100%;
            background-color: #ffffff;
            border: 2px solid #eee1db;
            padding: 16px 17px 18px;
        }

        .form-group {
            margin-bottom: 11px;
        }

        .form-label {
            display: block;
            color: #503018;
            font-size: 11px;
            font-weight: 700;
            margin-bottom: 3px;
        }

        .form-input {
            display: block;
            width: 100%;
            height: 39px;
            padding: 0 9px;
            border: 2px solid #eee2dc;
            border-radius: 0;
            background-color: #fff;
            color: #42372f;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 12px;
            outline: none;
        }

        .form-input:focus {
            border-color: #a15a22;
        }

        .form-input::placeholder {
            color: #8b8581;
            opacity: 1;
        }

        .validation-error {
            display: block;
            color: #b42318;
            font-size: 10px;
            margin-top: 3px;
        }

        .summary-error {
            color: #b42318;
            font-size: 11px;
            margin-bottom: 10px;
        }

        .register-button {
            display: block;
            width: 100%;
            height: 37px;
            margin-top: 17px;
            background-color: #91450f;
            border: 1px solid #91450f;
            color: #ffffff;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
        }

        .register-button:hover {
            background-color: #78390c;
        }

        .login-text {
            text-align: center;
            margin-top: 19px;
            color: #77716e;
            font-size: 12px;
            line-height: 18px;
        }

        .login-text a {
            color: #60350f;
            font-weight: 700;
            text-decoration: none;
        }

        .login-text a:hover {
            text-decoration: underline;
        }

        .success-message {
            display: block;
            color: #26733a;
            text-align: center;
            font-size: 12px;
            margin-top: 12px;
        }

        @media (max-width: 360px) {
            .page-container {
                padding-top: 28px;
            }

            .register-card {
                width: 100%;
                max-width: 266px;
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

            <div class="register-card">

                <%--
                <asp:ValidationSummary
                    ID="ValidationSummary1"
                    runat="server"
                    CssClass="summary-error"
                    HeaderText="Please correct the following:"
                    DisplayMode="BulletList"
                    EnableClientScript="false"
                    ValidationGroup="RegisterGroup" />
                --%>

                <div class="form-group">
                    <asp:Label
                        ID="lblName"
                        runat="server"
                        AssociatedControlID="txtName"
                        CssClass="form-label"
                        Text="Name" />

                    <asp:TextBox
                        ID="txtName"
                        runat="server"
                        CssClass="form-input"
                        MaxLength="60"
                        placeholder="Your full name" />

                    <asp:RequiredFieldValidator
                        ID="rfvName"
                        runat="server"
                        ControlToValidate="txtName"
                        ErrorMessage="Name is required."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="RegisterGroup" />
                </div>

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
                        placeholder="Enter Email " />

                    <asp:RequiredFieldValidator
                        ID="rfvEmail"
                        runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email is required."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="RegisterGroup" />

                    <asp:RegularExpressionValidator
                        ID="revEmail"
                        runat="server"
                        ControlToValidate="txtEmail"
                        ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                        ErrorMessage="Enter a valid email address."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="RegisterGroup" />
                </div>

                <div class="form-group">
                    <asp:Label
                        ID="lblPhone"
                        runat="server"
                        AssociatedControlID="txtPhone"
                        CssClass="form-label"
                        Text="Phone" />

                    <asp:TextBox
                        ID="txtPhone"
                        runat="server"
                        CssClass="form-input"
                        TextMode="Phone"
                        MaxLength="10"
                        placeholder="Enter Phone No." />

                    <asp:RequiredFieldValidator
                        ID="rfvPhone"
                        runat="server"
                        ControlToValidate="txtPhone"
                        ErrorMessage="Phone number is required."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="RegisterGroup" />

                    <asp:RegularExpressionValidator
                        ID="revPhone"
                        runat="server"
                        ControlToValidate="txtPhone"
                        ValidationExpression="^[0-9]{10}$"
                        ErrorMessage="Enter a 10-digit phone number."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="RegisterGroup" />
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
                        placeholder="Create a password" />

                    <asp:RequiredFieldValidator
                        ID="rfvPassword"
                        runat="server"
                        ControlToValidate="txtPassword"
                        ErrorMessage="Password is required."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="RegisterGroup" />

                    <asp:RegularExpressionValidator
                        ID="revPassword"
                        runat="server"
                        ControlToValidate="txtPassword"
                        ValidationExpression="^(?=.*[A-Za-z])(?=.*[0-9]).{8,64}$"
                        ErrorMessage="Password must be 8 characters and contain a letter and a number."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="RegisterGroup" />
                </div>

                <div class="form-group">
                    <asp:Label
                        ID="lblConfirmPassword"
                        runat="server"
                        AssociatedControlID="txtConfirmPassword"
                        CssClass="form-label"
                        Text="Confirm Password" />

                    <asp:TextBox
                        ID="txtConfirmPassword"
                        runat="server"
                        CssClass="form-input"
                        TextMode="Password"
                        MaxLength="64"
                        placeholder="Confirm your password" />

                    <asp:RequiredFieldValidator
                        ID="rfvConfirmPassword"
                        runat="server"
                        ControlToValidate="txtConfirmPassword"
                        ErrorMessage="Please confirm your password."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="RegisterGroup" />

                    <asp:CompareValidator
                        ID="cvPassword"
                        runat="server"
                        ControlToValidate="txtConfirmPassword"
                        ControlToCompare="txtPassword"
                        Operator="Equal"
                        Type="String"
                        ErrorMessage="Passwords do not match."
                        CssClass="validation-error"
                        Display="Dynamic"
                        EnableClientScript="false"
                        ValidationGroup="RegisterGroup" />
                </div>

                <asp:Button
                    ID="btnRegister"
                    runat="server"
                    Text="Register"
                    CssClass="register-button"
                    ValidationGroup="RegisterGroup"
                    OnClick="btnRegister_Click" />

                <asp:Label
                    ID="lblMessage"
                    runat="server"
                    CssClass="success-message"
                    EnableViewState="false" />

               
                <div class="login-text">
                    Already have an account?
                    <asp:HyperLink
                        ID="lnkLogin"
                        runat="server"
                        NavigateUrl="AdminLogin.aspx"
                        Text="Login" />
                </div>


            </div>
        </div>
    </form>
</body>
</html>
