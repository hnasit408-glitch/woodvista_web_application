<%@ Page Title="Add Product - WoodVista" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="woodvista.Admin.AddProduct" %>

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

        .ap-container {
            width: 100%;
            max-width: 680px;
            height: 100%;
            max-height: 100vh;
            margin: 0 auto;
            padding: 12px 20px 10px;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
            color: #292522;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
        }

        .ap-container * {
            box-sizing: border-box;
        }

        /* PAGE TITLE */
        .ap-title {
            font-size: 26px;
            font-weight: 700;
            color: #60350f;
            margin: 0 0 16px 0;
            line-height: 1.2;
            flex-shrink: 0;
        }

        /* STATUS ALERTS */
        .ap-alert {
            padding: 10px 14px;
            border-radius: 6px;
            margin-bottom: 12px;
            font-size: 13.5px;
            line-height: 1.4;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-shrink: 0;
        }

        .ap-alert-success {
            background-color: #f0f7f0;
            border: 1px solid #cce4cc;
            color: #246826;
        }

        .ap-alert-danger {
            background-color: #fdf2f2;
            border: 1px solid #f9d5d5;
            color: #b92c2c;
        }

        /* SINGLE MAIN CARD */
        .ap-card {
            background: #ffffff;
            border: 1px solid #ebe5df;
            border-radius: 6px;
            padding: 14px 20px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
            flex-shrink: 0;
        }

        /* FORM ROWS */
        .ap-field {
            display: flex;
            flex-direction: column;
            margin-bottom: 8px;
        }

        .ap-grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            column-gap: 14px;
            margin-bottom: 8px;
        }

        .ap-label-bar {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            margin-bottom: 4px;
        }

        .ap-label {
            font-size: 13px;
            font-weight: 600;
            color: #3b322a;
            line-height: 1.3;
        }

        .ap-error-inline {
            font-size: 12px;
            font-weight: 600;
            color: #d32f2f;
            line-height: 1.3;
            white-space: nowrap;
        }

        .ap-input {
            display: block;
            width: 100%;
            height: 38px;
            padding: 0 12px;
            border: 1px solid #dcd5cf;
            border-radius: 6px;
            background: #ffffff;
            color: #2e2621;
            font-size: 13.5px;
            font-family: inherit;
            outline: none;
            transition: border-color 0.15s ease;
        }

        .ap-input:focus {
            border-color: #b28756;
            box-shadow: 0 0 0 2px rgba(178, 135, 86, 0.12);
        }

        .ap-input::placeholder {
            color: #a49c95;
            font-size: 13px;
        }

        .ap-select {
            appearance: none;
            -webkit-appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='14' height='14' viewBox='0 0 24 24' fill='none' stroke='%237a716b' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='m6 9 6 6 6-6'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 10px center;
            background-size: 12px;
            padding-right: 28px;
            cursor: pointer;
        }

        .ap-textarea {
            height: 52px;
            padding: 6px 10px;
            resize: none;
            line-height: 1.4;
        }

        /* IMAGE ROW (SIDE-BY-SIDE) */
        .ap-image-row {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .ap-image-thumb {
            width: 78px;
            height: 78px;
            border: 1px solid #ded5cf;
            border-radius: 4px;
            background: #fbf9f8;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            position: relative;
        }

        .ap-image-thumb img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: none;
        }

        .ap-thumb-empty {
            color: #9c9188;
            font-size: 9px;
            text-align: center;
            padding: 4px;
        }

        .ap-dropzone {
            flex: 1;
            height: 78px;
            border: 1.5px dashed #ded5cf;
            border-radius: 4px;
            background: #faf8f6;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 4px 10px;
            cursor: pointer;
            transition: all 0.15s ease;
        }

        .ap-dropzone:hover,
        .ap-dropzone.drag-over {
            border-color: #b28756;
            background: #fdfaf6;
        }

        .ap-dropzone.has-error {
            border-color: #d32f2f;
            background: #fff8f8;
        }

        .ap-dropzone-icon {
            display: block;
            margin-bottom: 2px;
            color: #6e655e;
        }

        .ap-dropzone-title {
            font-size: 10.5px;
            font-weight: 600;
            color: #433932;
            margin-bottom: 1px;
            line-height: 13px;
        }

        .ap-dropzone-subtitle {
            font-size: 8.5px;
            color: #8c827b;
            margin: 0;
            line-height: 11px;
        }

        /* ACTION BUTTONS (LEFT ALIGNED) */
        .ap-actions {
            display: flex;
            justify-content: flex-start;
            align-items: center;
            gap: 8px;
            margin-top: 10px;
            padding-top: 4px;
        }

        .ap-btn {
            height: 38px;
            padding: 0 20px;
            font-size: 13.5px;
            font-weight: 600;
            font-family: inherit;
            border-radius: 6px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.15s ease;
            outline: none;
        }

        .ap-btn-submit {
            background: #b28756;
            border: none;
            color: #ffffff;
            min-width: 105px;
        }

        .ap-btn-submit:hover {
            background: #9d7244;
        }

        .ap-btn-cancel {
            background: #ffffff;
            border: 1px solid #ded5cf;
            color: #4a4039;
            min-width: 75px;
        }

        .ap-btn-cancel:hover {
            background: #f5f0ec;
            border-color: #b8ada3;
        }

        /* Responsive on small screen */
        @media (max-width: 600px) {
            html, body, .main-content {
                overflow: auto !important;
                height: auto !important;
            }

            .ap-container {
                padding: 10px;
                height: auto;
                max-height: none;
            }

            .ap-grid-2 {
                grid-template-columns: 1fr;
            }
        }
    </style>

    <script type="text/javascript">
        function setupDropzone() {
            var dropzone = document.getElementById('apDropzone');
            var fileInput = document.getElementById('<%= fuProductImage.ClientID %>');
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
            var fileInput = document.getElementById('<%= fuProductImage.ClientID %>');
            if (fileInput) fileInput.click();
        }

        function handleFileSelect(input) {
            var file = input.files && input.files[0];
            var previewImg = document.getElementById('apPreviewImg');
            var emptyNotice = document.getElementById('apThumbEmpty');
            var dropzone = document.getElementById('apDropzone');

            if (!file) {
                return;
            }

            var extension = file.name.split('.').pop().toLowerCase();
            var allowed = ['jpg', 'jpeg', 'png', 'webp', 'gif', 'svg'];

            if (allowed.indexOf(extension) === -1) {
                alert('Only SVG, PNG, JPG or GIF images are allowed.');
                input.value = '';
                return;
            }

            if (file.size > 5 * 1024 * 1024) {
                alert('Image size exceeds 5MB limit.');
                input.value = '';
                return;
            }

            if (dropzone) dropzone.classList.remove('has-error');

            var v1 = document.getElementById('<%= rfvProductImage.ClientID %>');
            if (v1) v1.style.display = 'none';
            var v2 = document.getElementById('<%= cvProductImage.ClientID %>');
            if (v2) v2.style.display = 'none';

            var reader = new FileReader();
            reader.onload = function (e) {
                previewImg.src = e.target.result;
                previewImg.style.display = 'block';
                if (emptyNotice) emptyNotice.style.display = 'none';
            };
            reader.readAsDataURL(file);
        }

        function validateProductImage(source, args) {
            var fileInput = document.getElementById('<%= fuProductImage.ClientID %>');
            var dropzone = document.getElementById('apDropzone');
            var previewImg = document.getElementById('apPreviewImg');

            var hasExistingImg = previewImg && previewImg.src && !previewImg.src.endsWith('#') && previewImg.style.display !== 'none';
            var hasFile = fileInput && fileInput.value;

            if (!hasFile && !hasExistingImg) {
                source.errormessage = 'Product image is required.';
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
    <div class="ap-container">

        <!-- TITLE -->
        <h1 class="ap-title">Add Product</h1>

        <!-- STATUS ALERT -->
        <asp:Label ID="lblStatus" runat="server" EnableViewState="false" />

        <!-- Hidden validation summary to prevent layout breaking -->
        <asp:ValidationSummary ID="vsProduct" runat="server"
            ValidationGroup="Product"
            ShowSummary="false"
            ShowMessageBox="false" />

        <!-- SINGLE CARD -->
        <div class="ap-card">

            <!-- 1. PRODUCT IMAGE -->
            <div class="ap-field">
                <div class="ap-label-bar">
                    <span class="ap-label">Product Image</span>
                    <asp:RequiredFieldValidator ID="rfvProductImage" runat="server"
                        ControlToValidate="fuProductImage"
                        ValidationGroup="Product"
                        ErrorMessage="Product image is required."
                        Text="* image is required"
                        CssClass="ap-error-inline"
                        Display="Dynamic" />
                    <asp:CustomValidator ID="cvProductImage" runat="server"
                        ValidationGroup="Product"
                        ClientValidationFunction="validateProductImage"
                        ErrorMessage="Select a valid image under 5 MB."
                        Text="* valid image under 5MB required"
                        CssClass="ap-error-inline"
                        Display="Dynamic"
                        ValidateEmptyText="true" />
                </div>

                <div class="ap-image-row">
                    <!-- Thumbnail preview on left -->
                    <div class="ap-image-thumb">
                        <img id="apPreviewImg" alt="Thumbnail" />
                        <span id="apThumbEmpty" class="ap-thumb-empty">No image selected</span>
                    </div>

                    <!-- Dashed dropzone on right -->
                    <div id="apDropzone" class="ap-dropzone" onclick="triggerBrowse()">
                        <div class="ap-dropzone-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                                <polyline points="14 2 14 8 20 8"/>
                                <line x1="12" y1="18" x2="12" y2="12"/>
                                <line x1="9" y1="15" x2="15" y2="15"/>
                            </svg>
                        </div>
                        <asp:Label ID="lblUploadTitle" runat="server" CssClass="ap-dropzone-title" Text="Click or drag file to upload new image" />
                        <p class="ap-dropzone-subtitle">SVG, PNG, JPG or GIF (max. 5MB)</p>
                    </div>

                    <!-- Hidden file input -->
                    <asp:FileUpload ID="fuProductImage" runat="server"
                        accept=".jpg,.jpeg,.png,.webp,.gif,.svg"
                        style="display:none;"
                        onchange="handleFileSelect(this);" />
                </div>
            </div>

            <!-- 2. PRODUCT NAME -->
            <div class="ap-field">
                <div class="ap-label-bar">
                    <asp:Label ID="lblProductName" runat="server"
                        AssociatedControlID="txtProductName"
                        CssClass="ap-label"
                        Text="Product Name" />
                    <asp:RequiredFieldValidator ID="rfvProductName" runat="server"
                        ControlToValidate="txtProductName"
                        ValidationGroup="Product"
                        ErrorMessage="Product Name is required."
                        Text="* product name is required"
                        CssClass="ap-error-inline"
                        Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revProductName" runat="server"
                        ControlToValidate="txtProductName"
                        ValidationGroup="Product"
                        ValidationExpression="^.{2,100}$"
                        ErrorMessage="Product Name must be between 2 and 100 characters."
                        Text="* 2 to 100 characters required"
                        CssClass="ap-error-inline"
                        Display="Dynamic" />
                </div>
                <asp:TextBox ID="txtProductName" runat="server"
                    CssClass="ap-input"
                    MaxLength="100"
                    placeholder="e.g. Premium Birch Plywood" />
            </div>

            <!-- 3. CATEGORY -->
            <div class="ap-field">
                <div class="ap-label-bar">
                    <asp:Label ID="lblCategory" runat="server"
                        AssociatedControlID="ddlCategory"
                        CssClass="ap-label"
                        Text="Category" />
                    <asp:RequiredFieldValidator ID="rfvCategory" runat="server"
                        ControlToValidate="ddlCategory"
                        InitialValue=""
                        ValidationGroup="Product"
                        ErrorMessage="Please select a category."
                        Text="* please select category"
                        CssClass="ap-error-inline"
                        Display="Dynamic" />
                </div>
                <asp:DropDownList ID="ddlCategory" runat="server"
                    CssClass="ap-input ap-select">
                    <asp:ListItem Text="Select category" Value="" />
                </asp:DropDownList>
            </div>

            <!-- 4 & 5. PRICE & STOCK (2 COLUMNS) -->
            <div class="ap-grid-2">
                <!-- Price (per sq. ft.) -->
                <div class="ap-field" style="margin-bottom:0;">
                    <div class="ap-label-bar">
                        <asp:Label ID="lblPrice" runat="server"
                            AssociatedControlID="txtPrice"
                            CssClass="ap-label"
                            Text="Price (per sq. ft.)" />
                        <asp:RequiredFieldValidator ID="rfvPrice" runat="server"
                            ControlToValidate="txtPrice"
                            ValidationGroup="Product"
                            ErrorMessage="Price is required."
                            Text="* price is required"
                            CssClass="ap-error-inline"
                            Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revPrice" runat="server"
                            ControlToValidate="txtPrice"
                            ValidationGroup="Product"
                            ValidationExpression="^[₹$]?\s*\d+(\.\d{1,2})?$"
                            ErrorMessage="Enter a valid price."
                            Text="* valid price required"
                            CssClass="ap-error-inline"
                            Display="Dynamic" />
                        <asp:RangeValidator ID="rvPrice" runat="server"
                            ControlToValidate="txtPrice"
                            Type="Double"
                            MinimumValue="0.01"
                            MaximumValue="10000000"
                            ValidationGroup="Product"
                            ErrorMessage="Price must be greater than zero."
                            Text=""
                            Display="None" />
                    </div>
                    <asp:TextBox ID="txtPrice" runat="server"
                        CssClass="ap-input"
                        MaxLength="14"
                        placeholder="₹ 0.00" />
                </div>

                <!-- Stock Quantity -->
                <div class="ap-field" style="margin-bottom:0;">
                    <div class="ap-label-bar">
                        <asp:Label ID="lblStock" runat="server"
                            AssociatedControlID="txtStock"
                            CssClass="ap-label"
                            Text="Stock Quantity" />
                        <asp:RequiredFieldValidator ID="rfvStock" runat="server"
                            ControlToValidate="txtStock"
                            ValidationGroup="Product"
                            ErrorMessage="Stock Quantity is required."
                            Text="* stock is required"
                            CssClass="ap-error-inline"
                            Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revStock" runat="server"
                            ControlToValidate="txtStock"
                            ValidationGroup="Product"
                            ValidationExpression="^\d{1,8}$"
                            ErrorMessage="Stock Quantity must be a whole number."
                            Text="* whole number required"
                            CssClass="ap-error-inline"
                            Display="Dynamic" />
                        <asp:RangeValidator ID="rvStock" runat="server"
                            ControlToValidate="txtStock"
                            Type="Integer"
                            MinimumValue="0"
                            MaximumValue="10000000"
                            ValidationGroup="Product"
                            ErrorMessage="Stock Quantity must be between 0 and 10,000,000."
                            Text=""
                            Display="None" />
                    </div>
                    <asp:TextBox ID="txtStock" runat="server"
                        CssClass="ap-input"
                        MaxLength="8"
                        placeholder="0" />
                </div>
            </div>

            <!-- 5B. OFFER DISCOUNT (%) -->
            <div class="ap-field">
                <div class="ap-label-bar">
                    <asp:Label ID="lblDiscount" runat="server"
                        AssociatedControlID="txtDiscount"
                        CssClass="ap-label"
                        Text="Offer Discount (%)" />
                    <asp:RegularExpressionValidator ID="revDiscount" runat="server"
                        ControlToValidate="txtDiscount"
                        ValidationGroup="Product"
                        ValidationExpression="^\d{1,2}$"
                        ErrorMessage="Offer Discount must be 0 to 90."
                        Text="* 0 to 90 only"
                        CssClass="ap-error-inline"
                        Display="Dynamic" />
                    <asp:RangeValidator ID="rvDiscount" runat="server"
                        ControlToValidate="txtDiscount"
                        Type="Integer"
                        MinimumValue="0"
                        MaximumValue="90"
                        ValidationGroup="Product"
                        ErrorMessage="Offer Discount must be between 0 and 90."
                        Text="* 0 to 90 only"
                        CssClass="ap-error-inline"
                        Display="Dynamic" />
                </div>
                <asp:TextBox ID="txtDiscount" runat="server"
                    CssClass="ap-input"
                    MaxLength="2"
                    Text="0"
                    placeholder="0 (no offer)" />
            </div>

            <!-- 6. DESCRIPTION -->
            <div class="ap-field">
                <div class="ap-label-bar">
                    <asp:Label ID="lblDescription" runat="server"
                        AssociatedControlID="txtDescription"
                        CssClass="ap-label"
                        Text="Description" />
                    <asp:RequiredFieldValidator ID="rfvDescription" runat="server"
                        ControlToValidate="txtDescription"
                        ValidationGroup="Product"
                        ErrorMessage="Description is required."
                        Text="* description is required"
                        CssClass="ap-error-inline"
                        Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revDescription" runat="server"
                        ControlToValidate="txtDescription"
                        ValidationGroup="Product"
                        ValidationExpression="^[\s\S]{3,1000}$"
                        ErrorMessage="Description must be between 3 and 1000 characters."
                        Text="* minimum 3 characters"
                        CssClass="ap-error-inline"
                        Display="Dynamic" />
                </div>
                <asp:TextBox ID="txtDescription" runat="server"
                    CssClass="ap-input ap-textarea"
                    TextMode="MultiLine"
                    Rows="3"
                    MaxLength="1000"
                    placeholder="Enter product details, specifications, and finish..." />
            </div>

            <!-- ACTION BUTTONS (LEFT ALIGNED) -->
            <div class="ap-actions">
                <asp:Button ID="btnAddProduct" runat="server"
                    Text="Add Product"
                    CssClass="ap-btn ap-btn-submit"
                    ValidationGroup="Product"
                    CausesValidation="true"
                    OnClick="btnAddProduct_Click" />

                <asp:Button ID="btnCancel" runat="server"
                    Text="Cancel"
                    CssClass="ap-btn ap-btn-cancel"
                    CausesValidation="false"
                    OnClick="btnCancel_Click" />
            </div>

        </div>

    </div>
</asp:Content>
