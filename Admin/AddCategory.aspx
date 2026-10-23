<%@ Page Title="Add Category - WoodVista" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AddCategory.aspx.cs" Inherits="woodvista.Admin.AddCategory" %>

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

        .ac-container {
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

        .ac-container * {
            box-sizing: border-box;
        }

        /* PAGE TITLE */
        .ac-title {
            font-size: 20px;
            font-weight: 700;
            color: #221a15;
            margin: 0 0 12px 0;
            line-height: 24px;
            letter-spacing: -0.2px;
            flex-shrink: 0;
        }

        /* STATUS ALERTS */
        .ac-alert {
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

        .ac-alert-success {
            background-color: #f0f7f0;
            border: 1px solid #cce4cc;
            color: #246826;
        }

        .ac-alert-danger {
            background-color: #fdf2f2;
            border: 1px solid #f9d5d5;
            color: #b92c2c;
        }

        /* CARD CONTAINER */
        .ac-card {
            background: #ffffff;
            border: 1px solid #ebe5df;
            border-radius: 6px;
            padding: 16px 22px 14px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
            flex-shrink: 0;
        }

        /* FORM ROWS */
        .ac-field {
            display: flex;
            flex-direction: column;
            margin-bottom: 10px;
        }

        .ac-label-bar {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            margin-bottom: 4px;
        }

        .ac-label {
            font-size: 10.5px;
            font-weight: 600;
            color: #3b322a;
            line-height: 12px;
        }

        .ac-error-inline {
            font-size: 9.5px;
            font-weight: 600;
            color: #d32f2f;
            line-height: 12px;
            white-space: nowrap;
        }

        .ac-input {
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

        .ac-input:focus {
            border-color: #713000;
            box-shadow: 0 0 0 2px rgba(113, 48, 0, 0.1);
        }

        .ac-input::placeholder {
            color: #a49c95;
            font-size: 11px;
        }

        .ac-textarea {
            height: 60px;
            padding: 8px 10px;
            resize: none;
            line-height: 1.4;
        }

        /* DROPZONE */
        .ac-dropzone {
            border: 1.5px dashed #cfc6be;
            border-radius: 4px;
            background: #ffffff;
            min-height: 80px;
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

        .ac-dropzone:hover,
        .ac-dropzone.drag-over {
            border-color: #713000;
            background: #fdfbf9;
        }

        .ac-dropzone.has-error {
            border-color: #d32f2f;
            background: #fff8f8;
        }

        .ac-dropzone-title {
            font-size: 11px;
            font-weight: 600;
            color: #382f28;
            margin-bottom: 2px;
            line-height: 14px;
        }

        .ac-dropzone-subtitle {
            font-size: 9px;
            color: #8c827b;
            margin: 0 0 8px 0;
            line-height: 12px;
        }

        .ac-btn-browse {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            height: 25px;
            padding: 0 16px;
            border: 1px solid #713000;
            border-radius: 3px;
            background: #ffffff;
            color: #713000;
            font-size: 10.5px;
            font-weight: 600;
            font-family: inherit;
            cursor: pointer;
            transition: all 0.15s ease;
        }

        .ac-btn-browse:hover {
            background: #713000;
            color: #ffffff;
        }

        /* PREVIEW IN DROPZONE */
        .ac-preview-box {
            display: none;
            align-items: center;
            gap: 10px;
            padding: 4px 10px;
            border: 1px solid #e5dfd9;
            border-radius: 4px;
            background: #faf8f6;
            max-width: 320px;
            width: 100%;
        }

        .ac-preview-img {
            width: 36px;
            height: 36px;
            object-fit: cover;
            border-radius: 3px;
            border: 1px solid #ded6d0;
            background: #fff;
            flex-shrink: 0;
        }

        .ac-preview-details {
            flex: 1;
            text-align: left;
            min-width: 0;
        }

        .ac-preview-name {
            font-size: 10px;
            font-weight: 600;
            color: #2e2621;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .ac-preview-size {
            font-size: 9px;
            color: #8c827b;
        }

        .ac-preview-remove {
            background: none;
            border: none;
            color: #b92c2c;
            font-size: 16px;
            line-height: 1;
            cursor: pointer;
            padding: 2px 6px;
            border-radius: 3px;
        }

        .ac-preview-remove:hover {
            background: #fde8e8;
        }

        /* ACTION BUTTONS (BOTTOM RIGHT OF CARD) */
        .ac-actions {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 10px;
            margin-top: 14px;
            padding-top: 4px;
        }

        .ac-btn {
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

        .ac-btn-cancel {
            background: #ffffff;
            border: 1px solid #cec6bf;
            color: #423831;
            min-width: 80px;
        }

        .ac-btn-cancel:hover {
            background: #f5f0ec;
            border-color: #b5aba1;
        }

        .ac-btn-submit {
            background: #713000;
            border: 1px solid #713000;
            color: #ffffff;
            min-width: 110px;
        }

        .ac-btn-submit:hover {
            background: #572500;
            border-color: #572500;
        }

        /* Responsive on small screen */
        @media (max-width: 600px) {
            html, body, .main-content {
                overflow: auto !important;
                height: auto !important;
            }

            .ac-container {
                padding: 10px;
                height: auto;
                max-height: none;
            }
        }
    </style>

    <script type="text/javascript">
        function setupDropzone() {
            var dropzone = document.getElementById('acDropzone');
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
            var previewBox = document.getElementById('acPreviewBox');
            var previewImg = document.getElementById('acPreviewImg');
            var previewName = document.getElementById('acPreviewName');
            var previewSize = document.getElementById('acPreviewSize');
            var dropzoneContent = document.getElementById('acDropzoneContent');
            var dropzone = document.getElementById('acDropzone');

            if (!file) {
                resetPreview();
                return;
            }

            var extension = file.name.split('.').pop().toLowerCase();
            var allowed = ['jpg', 'jpeg', 'png', 'webp', 'gif', 'svg'];

            if (allowed.indexOf(extension) === -1) {
                alert('Only SVG, PNG, JPG or GIF images are allowed.');
                input.value = '';
                resetPreview();
                return;
            }

            if (file.size > 5 * 1024 * 1024) {
                alert('Image size exceeds 5MB limit.');
                input.value = '';
                resetPreview();
                return;
            }

            if (dropzone) dropzone.classList.remove('has-error');

            var v1 = document.getElementById('<%= rfvCategoryImage.ClientID %>');
            if (v1) v1.style.display = 'none';
            var v2 = document.getElementById('<%= cvCategoryImage.ClientID %>');
            if (v2) v2.style.display = 'none';

            previewName.innerText = file.name;
            previewSize.innerText = (file.size / (1024 * 1024)).toFixed(2) + ' MB';

            var reader = new FileReader();
            reader.onload = function (e) {
                previewImg.src = e.target.result;
                previewBox.style.display = 'flex';
                if (dropzoneContent) dropzoneContent.style.display = 'none';
            };
            reader.readAsDataURL(file);
        }

        function removeSelectedFile(e) {
            if (e) e.stopPropagation();
            var fileInput = document.getElementById('<%= fuCategoryImage.ClientID %>');
            if (fileInput) fileInput.value = '';
            resetPreview();
            return false;
        }

        function resetPreview() {
            var previewBox = document.getElementById('acPreviewBox');
            var dropzoneContent = document.getElementById('acDropzoneContent');
            var previewImg = document.getElementById('acPreviewImg');

            if (previewBox) previewBox.style.display = 'none';
            if (previewImg) previewImg.src = '';
            if (dropzoneContent) dropzoneContent.style.display = 'block';
        }

        function validateCategoryImage(source, args) {
            var fileInput = document.getElementById('<%= fuCategoryImage.ClientID %>');
            var dropzone = document.getElementById('acDropzone');

            if (!fileInput || !fileInput.value) {
                source.errormessage = 'Category image is required.';
                source.innerHTML = '* image is required';
                if (dropzone) dropzone.classList.add('has-error');
                args.IsValid = false;
                return;
            }

            var file = fileInput.files && fileInput.files[0];
            if (file) {
                var extension = file.name.split('.').pop().toLowerCase();
                var allowed = ['jpg', 'jpeg', 'png', 'webp', 'gif', 'svg'];
                if (allowed.indexOf(extension) === -1) {
                    source.errormessage = 'Allowed formats: SVG, PNG, JPG, GIF.';
                    source.innerHTML = '* invalid image format';
                    if (dropzone) dropzone.classList.add('has-error');
                    args.IsValid = false;
                    return;
                }

                if (file.size > 5 * 1024 * 1024) {
                    source.errormessage = 'Image must be under 5 MB.';
                    source.innerHTML = '* image over 5 MB';
                    if (dropzone) dropzone.classList.add('has-error');
                    args.IsValid = false;
                    return;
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
    <div class="ac-container">

        <!-- TITLE -->
        <h1 class="ac-title">Add Category</h1>

        <!-- STATUS ALERT -->
        <asp:Label ID="lblStatus" runat="server" EnableViewState="false" />

        <!-- Hidden validation summary to prevent layout breaking -->
        <asp:ValidationSummary ID="vsCategory" runat="server"
            ValidationGroup="Category"
            ShowSummary="false"
            ShowMessageBox="false" />

        <!-- MAIN CARD -->
        <div class="ac-card">

            <!-- 1. CATEGORY NAME -->
            <div class="ac-field">
                <div class="ac-label-bar">
                    <asp:Label ID="lblCategoryName" runat="server"
                        AssociatedControlID="txtCategoryName"
                        CssClass="ac-label"
                        Text="Category Name" />
                    <asp:RequiredFieldValidator ID="rfvCategoryName" runat="server"
                        ControlToValidate="txtCategoryName"
                        ValidationGroup="Category"
                        ErrorMessage="Category Name is required."
                        Text="* category name is required"
                        CssClass="ac-error-inline"
                        Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revCategoryName" runat="server"
                        ControlToValidate="txtCategoryName"
                        ValidationGroup="Category"
                        ValidationExpression="^.{2,60}$"
                        ErrorMessage="Category Name must be between 2 and 60 characters."
                        Text="* 2 to 60 characters required"
                        CssClass="ac-error-inline"
                        Display="Dynamic" />
                </div>
                <asp:TextBox ID="txtCategoryName" runat="server"
                    CssClass="ac-input"
                    MaxLength="60"
                    placeholder="e.g., Birch Plywood" />
            </div>

            <!-- 2. DESCRIPTION -->
            <div class="ac-field">
                <div class="ac-label-bar">
                    <asp:Label ID="lblDescription" runat="server"
                        AssociatedControlID="txtDescription"
                        CssClass="ac-label"
                        Text="Description" />
                    <asp:RequiredFieldValidator ID="rfvDescription" runat="server"
                        ControlToValidate="txtDescription"
                        ValidationGroup="Category"
                        ErrorMessage="Description is required."
                        Text="* description is required"
                        CssClass="ac-error-inline"
                        Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revDescription" runat="server"
                        ControlToValidate="txtDescription"
                        ValidationGroup="Category"
                        ValidationExpression="^[\s\S]{3,500}$"
                        ErrorMessage="Description must be between 3 and 500 characters."
                        Text="* minimum 3 characters"
                        CssClass="ac-error-inline"
                        Display="Dynamic" />
                </div>
                <asp:TextBox ID="txtDescription" runat="server"
                    CssClass="ac-input ac-textarea"
                    TextMode="MultiLine"
                    Rows="3"
                    MaxLength="500"
                    placeholder="Provide a brief description of this category..." />
            </div>

            <!-- 3. CATEGORY IMAGE -->
            <div class="ac-field" style="margin-bottom:0;">
                <div class="ac-label-bar">
                    <span class="ac-label">Category Image</span>
                    <asp:RequiredFieldValidator ID="rfvCategoryImage" runat="server"
                        ControlToValidate="fuCategoryImage"
                        ValidationGroup="Category"
                        ErrorMessage="Category image is required."
                        Text="* category image is required"
                        CssClass="ac-error-inline"
                        Display="Dynamic" />
                    <asp:CustomValidator ID="cvCategoryImage" runat="server"
                        ValidationGroup="Category"
                        ClientValidationFunction="validateCategoryImage"
                        ErrorMessage="Select a valid image under 5 MB."
                        Text="* valid image under 5MB required"
                        CssClass="ac-error-inline"
                        Display="Dynamic"
                        ValidateEmptyText="true" />
                </div>

                <div id="acDropzone" class="ac-dropzone" onclick="triggerBrowse()">
                    <div id="acDropzoneContent">
                        <div class="ac-dropzone-title">Drag and drop image here, or click to browse</div>
                        <p class="ac-dropzone-subtitle">High resolution PNG, JPG up to 5MB</p>
                        <button type="button" class="ac-btn-browse" onclick="triggerBrowse()">
                            Browse Files
                        </button>
                    </div>

                    <!-- Hidden file input -->
                    <asp:FileUpload ID="fuCategoryImage" runat="server"
                        accept=".jpg,.jpeg,.png,.webp,.gif,.svg"
                        style="display:none;"
                        onchange="handleFileSelect(this);" />

                    <!-- Selected file preview -->
                    <div id="acPreviewBox" class="ac-preview-box" onclick="event.stopPropagation();">
                        <img id="acPreviewImg" class="ac-preview-img" alt="Preview" />
                        <div class="ac-preview-details">
                            <div id="acPreviewName" class="ac-preview-name">image.png</div>
                            <div id="acPreviewSize" class="ac-preview-size">1.2 MB</div>
                        </div>
                        <button type="button" class="ac-preview-remove" title="Remove image" onclick="removeSelectedFile(event);">&times;</button>
                    </div>
                </div>
            </div>

            <!-- ACTION BUTTONS (BOTTOM RIGHT) -->
            <div class="ac-actions">
                <asp:Button ID="btnCancel" runat="server"
                    Text="Cancel"
                    CssClass="ac-btn ac-btn-cancel"
                    CausesValidation="false"
                    OnClick="btnCancel_Click" />

                <asp:Button ID="btnAddCategory" runat="server"
                    Text="Add Category"
                    CssClass="ac-btn ac-btn-submit"
                    ValidationGroup="Category"
                    CausesValidation="true"
                    OnClick="btnAddCategory_Click" />
            </div>

        </div>

    </div>
</asp:Content>
