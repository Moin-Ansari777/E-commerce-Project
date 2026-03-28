<%@ Page Title="" Language="C#" MasterPageFile="~/User/Site1.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="miniSite.User.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .product-image-container {
            max-width: 100px; /* Small size for cart list */
            margin: 0 auto;
        }

        .zoom-effect {
            transition: transform 0.3s ease;
            object-fit: contain;
            height: 80px; /* Fixed height for consistency */
        }

        /* Subtle lift on the whole row when hovering in cart */
        .product-card {
            transition: all 0.3s ease;
        }

            .product-card:hover {
                transform: translateX(5px);
                border-left: 4px solid #000 !important;
            }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Label ID="lblMainMessage" runat="server" visible="false"></asp:Label>
    <asp:Repeater ID="rptCart" runat="server">
        <HeaderTemplate>
            <div class="container my-5">
                <h2 class="fw-bold mb-4">Your Shopping Cart</h2>
                <div class="row d-none d-md-flex border-bottom pb-2 mb-3 fw-bold text-muted small">
                    <div class="col-md-6">PRODUCT</div>
                    <div class="col-md-2 text-center">PRICE</div>
                    <div class="col-md-2 text-center">QUANTITY</div>
                    <div class="col-md-2 text-end">TOTAL</div>
                </div>
        </HeaderTemplate>
        <ItemTemplate>
            <!-- Horizontal Cart Item -->
            <div class="row align-items-center mb-4 p-3 border rounded shadow-sm bg-white mx-0 product-card">
                <!-- Product Image (Smaller for list) -->
                <div class="col-md-2 col-4">
                    <div class="product-image-container rounded overflow-hidden">
                        <asp:Image ID="imgCart" runat="server" ImageUrl='<%# Eval("itmimg") %>' CssClass="img-fluid zoom-effect" />
                    </div>
                </div>

                <!-- Product Details -->
                <div class="col-md-4 col-8">
                    <h6 class="fw-bold mb-1"><%# Eval("IName") %></h6>

                    <asp:LinkButton ID="btnRemove" OnClick="btnRemove_Click" runat="server" CssClass="text-danger small text-decoration-none"
                        CommandArgument='<%# Eval("CartID") %>'>
                    <i class="fas fa-trash-alt me-1"></i> Remove
                    </asp:LinkButton>
                </div>

                <!-- Price -->
                <div class="col-md-2 col-4 text-md-center mt-3 mt-md-0">
                    <span class="d-md-none small text-muted">Price: </span>
                    <span class="fw-bold">₹<%# Eval("price", "{0:N2}") %></span>
                </div>

                <!-- Quantity Controls -->
                <div class="col-md-2 col-4 mt-3 mt-md-0">
                    <div class="input-group input-group-sm mx-auto" style="max-width: 100px;">
                        <button class="btn btn-outline-secondary">-</button>
                        <input type="text" class="form-control text-center border-secondary" value='<%# Eval("Quantity") %>'>
                        <button class="btn btn-outline-secondary">+</button>
                    </div>
                </div>

                <!-- Total for this Item -->
                <div class="col-md-2 col-4 text-end mt-3 mt-md-0">
                    <span class="d-md-none small text-muted">Total: </span>
                    <span class="text-primary fw-bold">₹<%# Convert.ToDecimal(Eval("price")) * Convert.ToInt32(Eval("Quantity")) %></span>
                </div>
            </div>
        </ItemTemplate>
        <FooterTemplate>

            <div class="row border-top pt-4 mt-3">
                <div class="col-md-8 text-md-end">
                    <h4 class="fw-bold">Grand Total:</h4>
                </div>
                <div class="col-md-4 text-end">
                    <h4 class="text-primary fw-bold">
                        <asp:Label ID="lblGrandTotal" runat="server" Text="Label"></asp:Label>
                    </h4>
                </div>
            </div>

            <!-- Checkout Buttons -->
            <div class="d-flex justify-content-between mt-4">
                <a href="Default.aspx" class="btn btn-outline-dark rounded-pill px-4">
                    <i class="fas fa-arrow-left me-2"></i>Continue Shopping
                </a>
                <asp:LinkButton ID="btnCheckout" runat="server"
                    CssClass="btn btn-black btn-lg px-5 rounded-pill shadow text-decoration-none"
                    OnClick="btnCheckout_Click">
    Checkout Now <i class="fas fa-chevron-right ms-2"></i>
</asp:LinkButton>

            </div>
        </FooterTemplate>

    </asp:Repeater>

</asp:Content>
