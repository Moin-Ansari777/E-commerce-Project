<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="miniSite.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login | OK Fashion</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>


    <style>
        body {
            background-color: #f8f9fa;
        }

        .login-card {
            max-width: 450px;
            margin: 80px auto;
            border-radius: 15px;
        }

        .card-header {
            border-radius: 15px 15px 0 0
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Unified Hero Header -->
        <div class="bg-primary text-white p-4 text-center shadow-sm">
            <h2 class="fw-bold mb-0 text-uppercase">Ok Fashion</h2>
            <p class="small mb-0">Login Portal</p>
        </div>

        <div class="container">
            <div class="card login-card shadow-lg border-0">
                <!-- Card Header (Matching your Add Item style) -->
                <div class="card-header bg-primary text-white text-center py-3">
                    <h4 class="mb-0">Secure Login</h4>
                </div>

                <div class="card-body p-4">
                    <div class="row g-3">
                        <!-- User ID -->
                        <div class="col-12">
                            <label class="form-label fw-bold">User ID</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light"><i class="bi bi-person-fill">@</i></span>
                                <asp:TextBox ID="UserTextBox" CssClass="form-control" runat="server" placeholder="Enter Username"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*" ForeColor="Red" SetFocusOnError="true" ControlToValidate="UserTextBox"></asp:RequiredFieldValidator>
                            </div>
                        </div>

                        <!-- Password -->
                        <div class="col-12">
                            <label class="form-label fw-bold">Password</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light"><i class="bi bi-lock-fill">#</i></span>
                                <asp:TextBox ID="PassTextBox" CssClass="form-control" runat="server" TextMode="Password" placeholder="Enter Password"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*" SetFocusOnError="true" ForeColor="Red" ControlToValidate="PassTextBox"></asp:RequiredFieldValidator>
                            </div>
                            <asp:Label ID="Label1" runat="server" Visible="false" Text="Label"></asp:Label>
                        </div>

                        <!-- Action Buttons -->
                        <div class="col-12 mt-4 d-grid gap-2">
                            <asp:Button ID="loginBtn" CssClass="btn btn-success py-2 fw-bold" runat="server" Text="LOGIN" OnClick="loginBtn_Click" />
                            <asp:Button ID="CancelBtn" CssClass="btn btn-outline-danger py-2 fw-bold" runat="server" Text="CANCEL" OnClick="CancelBtn_Click" />
                        </div>
                    </div>
                </div>

                <!-- Footer style consistent with your list card footer -->
                <div class="card-footer bg-light text-center py-3">
                    <small class="text-muted">Don't have an account? <a href="Signup.aspx" class="text-primary text-decoration-none">Sign Up</a><br />
                        <a href="ForgotPassword.aspx" class="text-primary text-decoration-none">Forgot Password</a>
                    </small>
                </div>
            </div>
        </div>

        <footer class="text-center mt-5">
            <p class="text-muted small">© 2026 CB Fashion | Secure Access Only</p>
        </footer>
    </form>
</body>
</html>
