<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="miniSite.Admin.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

 
    <div class="admin-welcome-wrapper">
        <div class="container d-flex justify-content-center align-items-center" style="min-height: 70vh;">
            <div class="card shadow-lg border-0 text-center p-5 animate-fade-in" style="max-width: 600px; width: 100%; border-top: 5px solid #007bff !important;">
                <div class="card-body">
                    <div class="admin-icon mb-4">
                        <i class="fas fa-user-shield fa-4x text-primary"></i>
                    </div>
                    <h1 class="display-4 fw-bold text-dark">Welcome Back!</h1>
                    <p class="lead text-muted mb-4">
                        Hello, <asp:Label ID="lblAdminName" runat="server" Font-Bold="true" ForeColor="#007bff"></asp:Label>.<br /> 
                        You have full access to the Admin Dashboard.
                    </p>
                    <hr class="my-4" />
                    
                </div>
            </div>
        </div>
    </div>

    <style>
        .admin-welcome-wrapper {
            background-color: #f8f9fa; /* Light grey background to pop the white card */
        }
        .animate-fade-in {
            animation: fadeIn 0.8s ease-in-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</asp:Content>
