<%@ Page Title="Update Category - WoodVista" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="UpdateCategory.aspx.cs" Inherits="woodvista.Admin.UpdateCategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        html, body, form {
            overflow: hidden !important;
            height: 100% !important;
        }

        .main-content {
            overflow: hidden !important;
            height: 100% !important;
            min-height: 0 !important;
            display: flex;
            flex-direction: column;
            background: #faf8f7;
        }

        .uc-container {
            width: 100%;
            max-width: 640px;
            height: 100%;
            max-height: 100vh;
            margin: 0 auto;
            padding: 16px 20px 12px;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
            color: #292522;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
        }

        .uc-container * {
            box-sizing: border-box;
        }

        /* PAGE TITLE */
        .uc-title {
            font-size: 20px;
            font-weight: 700;
            color: #221a15;
            margin: 0 0 12px 0;
            line-height: 24px;
            letter-spacing: -0.2px;
            flex-shrink: 0;
        }

        /* STATUS ALERTS */
        .uc-alert {
            padding: 6px 12px;
            border-radius: 4px;
            margin-bottom: 8px;
            font-size: 10.5px;
            line-height: 1.4;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-shrink: 0;
        }

        .uc-alert-success {
            background-color: #f0f7f0;
            border: 1px solid #cce4cc;
            color: #246826;
        }

        .uc-alert-danger {
            background-color: #fdf2f2;
            border: 1px solid #f9d5d5;
            color: #b92c2c;
        }

        /* CARD CONTAINER */
        .uc-card {
            background: #ffffff;
            border: 1px solid #ebe5df;
            border-radius: 6px;
            padding: 16px 22px 14px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
            flex-shrink: 0;
        }

        /* FORM ROWS */
        .uc-field {
            display: flex;
            flex-direction: column;
            margin-bottom: 10px;
        }

        .uc-label-bar {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            margin-bottom: 4px;
        }

        .uc-label {
            font-size: 10.5px;
            font-weight: 600;
            color: #3b322a;
            line-height: 12px;
        }

        .uc-error-inline {
            font-size: 9.5px;
            font-weight: 600;
            color: #d32f2f;
            line-height: 12px;
            white-space: nowrap;
        }

        .uc-input {
            display: block;
            width: 100%;
            height: 32px;
            padding: 0 10px;
            border: 1px solid #dcd5cf;
            border-radius: 4px;
            background: #ffffff;
            color: #2e2621;
            font-size: 11px;
            font-family: inherit;
            outline: none;
            transition: border-color 0.15s ease, box-shadow 0.15s ease;
        }

        .uc-input:focus {
            border-color: #713000;
            box-shadow: 0 0 0 2px rgba(113, 48, 0, 0.1);
        }

        .uc-input::placeholder {
            color: #a49c95;
            font-size: 11px;
        }

        .uc-textarea {
            height: 60px;
            padding: 8px 10px;
            resize: none;
            line-height: 1.4;
        }

        /* IMAGE DROPZONE */
        .uc-dropzone {
            border: 1.5px dashed #cfc6be;
            border-radius: 4px;
            background: #ffffff;
            min-height: 95px;
            padding: 10px 14px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            cursor: pointer;
            transition: border-color 0.2s ease, background-color 0.2s ease;
            position: relative;
        }

        .uc-dropzone:hover,
        .uc-dropzone.drag-over {
            border-color: #713000;
            background: #fdfbf9;
        }

        .uc-dropzone.has-error {
            border-color: #d32f2f;
            background: #fff8f8;
        }

        /* PREVIEW THUMBNAIL IN DROPZONE */
        .uc-swatch-box {
            position: relative;
            display: inline-block;
            margin-bottom: 6px;
        }

        .uc-swatch-img {
            width: 92px;
            height: 48px;
            object-fit: cover;
            border-radius: 3px;
            border: 1px solid #ded6d0;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.08);
            display: block;
            background: #f5f0ec;
        }

        .uc-swatch-remove {
            position: absolute;
            top: -5px;
            right: -5px;
            width: 14px;
            height: 14px;
            background: #d32f2f;
            color: #ffffff;
            border-radius: 50%;
            border: 1px solid #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 9px;
            line-height: 1;
            cursor: pointer;
            box-shadow: 0 1px 2px rgba(0,0,0,0.2);
        }

        .uc-dropzone-prompt {
            font-size: 10.5px;
            color: #554a42;
            margin-bottom: 2px;
            line-height: 14px;
        }

        .uc-dropzone-link {
            color: #713000;
            font-weight: 600;
            text-decoration: underline;
            cursor: pointer;
        }

        .uc-dropzone-subtitle {
            font-size: 8.5px;
            color: #8c827b;
            margin: 0;
            line-height: 12px;
        }

        /* ACTION BUTTONS (BOTTOM RIGHT) */
        .uc-actions {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 10px;
            margin-top: 14px;
            padding-top: 4px;
        }

        .uc-btn {
            height: 31px;
            padding: 0 18px;
            font-size: 11px;
            font-weight: 700;
            font-family: inherit;
            border-radius: 3px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.15s ease;
            outline: none;
        }

        .uc-btn-cancel {
            background: #ffffff;
            border: 1px solid #cec6bf;
            color: #423831;
            min-width: 80px;
        }

        .uc-btn-cancel:hover {
            background: #f5f0ec;
            border-color: #b5aba1;
        }

        .uc-btn-submit {
            background: #713000;
            border: 1px solid #713000;
            color: #ffffff;
            min-width: 110px;
        }

        .uc-btn-submit:hover {
            background: #572500;
            border-color: #572500;
        }

        /* Responsive */
        @media (max-width: 600px) {
            html, body, .main-content {
                overflow: auto !important;
                height: auto !important;
            }

            .uc-container {
                padding: 10px;
                height: auto;
                max-height: none;
            }
        }
    </style>

    <script type="text/javascript">
        function setupDropzone() {
            var dropzone = document.getElementById('ucDropzone');
            var fileInput = document.getElementById('<%= fuCategoryImage.ClientID %>');
            if (!dropzone || !fileInput) return;

            ['dragenter', 'dragover'].forEach(function (eventName) {
                dropzone.addEventListener(eventName, function (e) {
                    e.preventDefault();
                    e.stopPropagation();
                    dropzone.classList.add('drag-over');
                }, false);
            });

            ['dragleave', 'drop'].forEach(function (eventName) {
                dropzone.addEventListener(eventName, function (e) {
                    e.preventDefault();
                    e.stopPropagation();
                    dropzone.classList.remove('drag-over');
                }, false);
            });

            dropzone.addEventListener('drop', function (e) {
                var dt = e.dataTransfer;
                var files = dt.files;
                if (files && files.length > 0) {
                    fileInput.files = files;
                    handleFileSelect(fileInput);
                }
            }, false);
        }

        function triggerBrowse() {
            var fileInput = document.getElementById('<%= fuCategoryImage.ClientID %>');
            if (fileInput) fileInput.click();
        }

        function handleFileSelect(input) {
            var file = input.files && input.files[0];
            var previewImg = document.getElementById('ucPreviewImg');
            var swatchBox = document.getElementById('ucSwatchBox');
            var dropzone = document.getElementById('ucDropzone');

            if (!file) {
                return;
            }

            var extension = file.name.split('.').pop().toLowerCase();
            var allowed = ['jpg', 'jpeg', 'png', 'webp', 'gif', 'svg'];

            if (allowed.indexOf(extension) === -1) {
                alert('Only PNG, JPG or GIF images are allowed.');
                input.value = '';
                return;
            }

            if (file.size > 10 * 1024 * 1024) {
                alert('Image size exceeds 10MB limit.');
                input.value = '';
                return;
            }

            if (dropzone) dropzone.classList.remove('has-error');

            var v1 = document.getElementById('<%= cvCategoryImage.ClientID %>');
            if (v1) v1.style.display = 'none';

            var reader = new FileReader();
            reader.onload = function (e) {
                previewImg.src = e.target.result;
                if (swatchBox) swatchBox.style.display = 'inline-block';
            };
            reader.readAsDataURL(file);
        }

        function removeSelectedFile(e) {
            if (e) e.stopPropagation();
            var fileInput = document.getElementById('<%= fuCategoryImage.ClientID %>');
            if (fileInput) fileInput.value = '';
            var previewImg = document.getElementById('ucPreviewImg');
            if (previewImg) previewImg.src = '';
            var swatchBox = document.getElementById('ucSwatchBox');
            if (swatchBox) swatchBox.style.display = 'none';
            return false;
        }

        function validateCategoryImage(source, args) {
            var fileInput = document.getElementById('<%= fuCategoryImage.ClientID %>');
            var dropzone = document.getElementById('ucDropzone');
            var previewImg = document.getElementById('ucPreviewImg');

            var hasExistingImg = previewImg && previewImg.src && !previewImg.src.endsWith('#') && previewImg.style.display !== 'none';
            var hasFile = fileInput && fileInput.value;

            if (!hasFile && !hasExistingImg) {
                source.errormessage = 'Category image is required.';
                source.innerHTML = '* image is required';
                if (dropzone) dropzone.classList.add('has-error');
                args.IsValid = false;
                return;
            }

            if (hasFile) {
                var file = fileInput.files && fileInput.files[0];
                if (file) {
                    var extension = file.name.split('.').pop().toLowerCase();
                    var allowed = ['jpg', 'jpeg', 'png', 'webp', 'gif', 'svg'];
                    if (allowed.indexOf(extension) === -1) {
                        source.errormessage = 'Allowed formats: PNG, JPG, GIF.';
                        source.innerHTML = '* invalid image format';
                        if (dropzone) dropzone.classList.add('has-error');
                        args.IsValid = false;
                        return;
                    }

                    if (file.size > 10 * 1024 * 1024) {
                        source.errormessage = 'Image must be under 10 MB.';
                        source.innerHTML = '* image over 10 MB';
                        if (dropzone) dropzone.classList.add('has-error');
                        args.IsValid = false;
                        return;
                    }
                }
            }

            if (dropzone) dropzone.classList.remove('has-error');
            args.IsValid = true;
        }

        document.addEventListener('DOMContentLoaded', function () {
            setupDropzone();
        });
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="uc-container">

        <!-- TITLE -->
        <h1 class="uc-title">Update Category</h1>

        <!-- STATUS ALERT -->
        <asp:Label ID="lblStatus" runat="server" EnableViewState="false" />

        <!-- Hidden validation summary to prevent layout breaking -->
        <asp:ValidationSummary ID="vsCategory" runat="server"
            ValidationGroup="Category"
            ShowSummary="false"
            ShowMessageBox="false" />

        <!-- MAIN CARD -->
        <div class="uc-card">

            <!-- 1. CATEGORY NAME -->
            <div class="uc-field">
                <div class="uc-label-bar">
                    <asp:Label ID="lblCategoryName" runat="server"
                        AssociatedControlID="txtCategoryName"
                        CssClass="uc-label"
                        Text="Category Name" />
                    <asp:RequiredFieldValidator ID="rfvCategoryName" runat="server"
                        ControlToValidate="txtCategoryName"
                        ValidationGroup="Category"
                        ErrorMessage="Category Name is required."
                        Text="* category name is required"
                        CssClass="uc-error-inline"
                        Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revCategoryName" runat="server"
                        ControlToValidate="txtCategoryName"
                        ValidationGroup="Category"
                        ValidationExpression="^.{2,60}$"
                        ErrorMessage="Category Name must be between 2 and 60 characters."
                        Text="* 2 to 60 characters required"
                        CssClass="uc-error-inline"
                        Display="Dynamic" />
                </div>
                <asp:TextBox ID="txtCategoryName" runat="server"
                    CssClass="uc-input"
                    MaxLength="60" />
            </div>

            <!-- 2. DESCRIPTION -->
            <div class="uc-field">
                <div class="uc-label-bar">
                    <asp:Label ID="lblDescription" runat="server"
                        AssociatedControlID="txtDescription"
                        CssClass="uc-label"
                        Text="Description" />
                    <asp:RequiredFieldValidator ID="rfvDescription" runat="server"
                        ControlToValidate="txtDescription"
                        ValidationGroup="Category"
                        ErrorMessage="Description is required."
                        Text="* description is required"
                        CssClass="uc-error-inline"
                        Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revDescription" runat="server"
                        ControlToValidate="txtDescription"
                        ValidationGroup="Category"
                        ValidationExpression="^[\s\S]{3,500}$"
                        ErrorMessage="Description must be between 3 and 500 characters."
                        Text="* minimum 3 characters"
                        CssClass="uc-error-inline"
                        Display="Dynamic" />
                </div>
                <asp:TextBox ID="txtDescription" runat="server"
                    CssClass="uc-input uc-textarea"
                    TextMode="MultiLine"
                    Rows="3"
                    MaxLength="500" />
            </div>

            <!-- 3. CATEGORY IMAGE -->
            <div class="uc-field" style="margin-bottom:0;">
                <div class="uc-label-bar">
                    <span class="uc-label">Category Image</span>
                    <asp:CustomValidator ID="cvCategoryImage" runat="server"
                        ValidationGroup="Category"
                        ClientValidationFunction="validateCategoryImage"
                        ErrorMessage="Valid image under 10 MB required."
                        Text="* valid image under 10MB required"
                        CssClass="uc-error-inline"
                        Display="Dynamic"
                        ValidateEmptyText="true" />
                </div>

                <div id="ucDropzone" class="uc-dropzone" onclick="triggerBrowse()">

                    <!-- Image swatch with remove badge -->
                    <div id="ucSwatchBox" class="uc-swatch-box" onclick="event.stopPropagation();">
                        <img id="ucPreviewImg" runat="server" src="../Images/laminate.jpg" class="uc-swatch-img" alt="Category Swatch" />
                        <span class="uc-swatch-remove" title="Remove image" onclick="removeSelectedFile(event);">&times;</span>
                    </div>

                    <div class="uc-dropzone-prompt">
                        <span class="uc-dropzone-link">Upload a new image</span> or drag and drop
                    </div>
                    <p class="uc-dropzone-subtitle">PNG, JPG, GIF up to 10MB</p>

                    <!-- Hidden file input -->
                    <asp:FileUpload ID="fuCategoryImage" runat="server"
                        accept=".jpg,.jpeg,.png,.webp,.gif,.svg"
                        style="display:none;"
                        onchange="handleFileSelect(this);" />
                </div>
            </div>

            <!-- ACTION BUTTONS (BOTTOM RIGHT) -->
            <div class="uc-actions">
                <asp:Button ID="btnCancel" runat="server"
                    Text="Cancel"
                    CssClass="uc-btn uc-btn-cancel"
                    CausesValidation="false"
                    OnClick="btnCancel_Click" />

                <asp:Button ID="btnUpdateCategory" runat="server"
                    Text="Update Category"
                    CssClass="uc-btn uc-btn-submit"
                    ValidationGroup="Category"
                    CausesValidation="true"
                    OnClick="btnUpdateCategory_Click" />
            </div>

        </div>

    </div>
</asp:Content>
