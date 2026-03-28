<%@ Page Title="" Language="C#" MasterPageFile="~/User/Site1.Master" AutoEventWireup="true" CodeBehind="Shop.aspx.cs" Inherits="miniSite.User.Shop" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
    /* Add a subtle zoom effect on hover */
    .transition-hover {
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    .transition-hover:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important;
    }
    /* Clamp text to 2 lines for uniformity */
    .text-truncate-2 {
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    /* Ensure images fill the space nicely */
    .object-fit-cover {
        object-fit: cover;
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container py-5">
    
     <div class="row mb-4 justify-content-center">
        <div class="col-md-6 col-lg-4">
           
            <div class="input-group shadow-sm">
                <span class="input-group-text bg-white border-end-0">
                    <i class="fas fa-filter text-primary"></i>
                </span>
                <asp:DropDownList ID="ddlCategory" runat="server" 
                    CssClass="form-select border-start-0" 
                    DataTextField="CategoryName" DataValueField="CategoryID">
                </asp:DropDownList>
                <asp:Button ID="btnFilter" runat="server" Text="Filter" 
                    
                    CssClass="btn btn-primary px-4 fw-bold" OnClick="btnFilter_Click" />
            </div>
        </div>
    </div>

        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 g-4">
            <asp:Repeater ID="rptProduct" runat="server">
                <ItemTemplate>
                    <div class="col">
                        <div class="card h-100 product-card shadow-sm border-0 transition-hover">
                            <!-- Image Container to maintain aspect ratio -->
                            <div class="position-relative overflow-hidden" style="height: 200px;">
                                <asp:Image ID="Image1" 
                                    ImageUrl='<%# Eval("Itmimg") %>' 
                                    class="card-img-top w-100 h-100 object-fit-cover" 
                                    runat="server" 
                                    AlternateText='<%# Eval("IName") %>' />
                            </div>
                            
                            <div class="card-body d-flex flex-column text-center">
                                <h6 class="card-title fw-bold text-dark mb-2"><%# Eval("IName") %></h6>
                                <p class="card-text text-muted small flex-grow-1 text-truncate-2">
                                    <%# Eval("Detail") %>
                                </p>
                                <div class="mt-auto">
                                    <p class="h5 text-primary fw-bold mb-3"><%# Eval("price", "{0:C}") %></p>
                                    <a href='Product.aspx?id=<%# Eval("id") %>' 
                                       class="btn btn-primary btn-sm w-100 rounded-pill shadow-sm">
                                        View Details
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <nav aria-label="Product navigation" class="mt-5">
    <ul class="pagination justify-content-center shadow-sm">
        <li class="page-item">
            <asp:LinkButton ID="btnPrev" runat="server" OnClick="btnPrev_Click" CssClass="page-link">
                <i class="fas fa-chevron-left me-1"></i> Previous
            </asp:LinkButton>
        </li>
        <li class="page-item disabled">
            <span class="page-link bg-light text-dark fw-bold">
                <asp:Label ID="lblPageInfo" runat="server" Text="Page 1 of 1"></asp:Label>
            </span>
        </li>
        <li class="page-item">
            <asp:LinkButton ID="btnNext" runat="server" OnClick="btnNext_Click" CssClass="page-link">
                Next <i class="fas fa-chevron-right ms-1"></i>
            </asp:LinkButton>
        </li>
    </ul>
</nav>

    </div>
</asp:Content>

