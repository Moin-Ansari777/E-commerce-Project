<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="miniSite.Signup" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Create Account | CB Fashion</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, intial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    <link href="https://cdn.jsdelivr.net" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net"></script>

    <style>
        body {
            background-color: #f8f9fa;
        }

        .signup-card {
            max-width: 550px;
            margin: 50px auto;
            border-radius: 15px;
        }

        .card-header {
            border-radius: 15px 15px 0 0 !important;
        }

        footer {
            background-color: #f2f2f2;
            padding: 25px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Unified Hero Header -->
        <div class="bg-primary text-white p-4 text-center shadow-sm">
            <h2 class="fw-bold mb-0 text-uppercase">CB Fashion</h2>
            <p class="small mb-0">Join our community today!</p>
        </div>

        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
            <div class="container-fluid">
                <a class="navbar-brand" href="Default.aspx">CB Fashion</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#myNavbar">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="myNavbar">
                    <ul class="navbar-nav">
                        <li class="nav-item"><a class="nav-link fw-bold text-white" href="Login.aspx">Already have an account? Login</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container">
            <div class="card signup-card shadow-lg border-0">
                <!-- Card Header (Matching Admin Style) -->
                <div class="card-header bg-primary text-white text-center py-3">
                    <h4 class="mb-0">Registration Form</h4>
                </div>

                <div class="card-body p-4">
                    <div class="row g-3">
                        <!-- Full Name -->
                        <div class="col-md-12">
                            <label class="form-label fw-bold">Full Name</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light">👤</span>
                                <asp:TextBox ID="UserTextBox" CssClass="form-control" runat="server" placeholder="Enter Full Name"></asp:TextBox>
                            </div>
                        </div>

                        <!-- Email -->
                        <div class="col-md-12">
                            <label class="form-label fw-bold">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light">✉️</span>
                                <asp:TextBox ID="EmailTextBox" CssClass="form-control" runat="server" placeholder="example@mail.com" TextMode="Email"></asp:TextBox>
                            </div>
                        </div>

                        <!-- User ID -->
                        <div class="col-md-6">
                            <label class="form-label fw-bold">User ID</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light">@</span>
                                <asp:TextBox ID="UserIDTextBox" CssClass="form-control" runat="server" placeholder="Choose Username"></asp:TextBox>
                            </div>
                        </div>

                        <!-- Password -->
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Password</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light">🔒</span>
                                <asp:TextBox ID="PassTextBox" CssClass="form-control" runat="server" TextMode="Password" placeholder="Create Password"></asp:TextBox>
                            </div>
                        </div>

                        <!-- Action Buttons -->
                        <div class="col-12 mt-4 d-grid gap-2">
                            <asp:Button ID="SignUpBtn" CssClass="btn btn-success py-2 fw-bold" runat="server" Text="CREATE ACCOUNT" OnClick="SignUpBtn_Click" />
                            <asp:Button ID="CancelBtn" CssClass="btn btn-outline-secondary py-2 fw-bold" runat="server" Text="CANCEL" PostBackUrl="~/Default.aspx" CausesValidation="false" />
                        </div>
                    </div>
                </div>

                <!-- Footer (Consistent with other cards) -->
                <div class="card-footer bg-light text-center py-3">
                    <small class="text-muted">By signing up, you agree to our <b>Terms & Conditions</b></small>
                </div>
            </div>
        </div>

        <footer class="text-center mt-5">
            <p class="text-muted small">© 2026 CB Fashion | Powered by Orhan</p>
        </footer>
    </form>
</body>
</html>
