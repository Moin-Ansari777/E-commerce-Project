<%@ Page Title="Add Category" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="AddCategory.aspx.cs" Inherits="miniSite.Admin.AddCategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Manage Categories</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5">
        <!-- Input Card -->
        <div class="card border-primary mb-5 shadow-sm">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">Add New Category</h4>
            </div>
            <div class="card-body p-4">
                <div class="row align-items-end">
                    <div class="col-md-8">
                        <label class="form-label fw-bold">Category Name</label>
                        <asp:TextBox ID="txtCategory" CssClass="form-control" runat="server" placeholder="e.g. Electronics, Clothing" MaxLength="30"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCat" runat="server" ControlToValidate="txtCategory"
                            ErrorMessage="Category name is required" ForeColor="Red" Display="Dynamic" CssClass="small"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col-md-4">
                        <asp:Button ID="btnAdd" CssClass="btn btn-success w-100" runat="server" Text="Add Category" OnClick="btnAdd_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- List Card -->
        <div class="card border-secondary shadow-sm">
            <div class="card-header bg-secondary text-white">
                <h5 class="mb-0">Available Categories</h5>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <asp:GridView ID="GridView1" CssClass="table table-hover table-striped mb-0" runat="server" 
                        AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="Cid" DataSourceID="SqlDataSource1" 
                        GridLines="None" BorderStyle="None">
                        <Columns>
                            <%-- Restored original CommandField for functionality with Bootstrap styling --%>
                            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" 
                                ButtonType="Link" 
                                ControlStyle-CssClass="btn btn-sm btn-outline-primary me-2" />
                            
                            <asp:BoundField DataField="Cid" HeaderText="Category ID" InsertVisible="False" ReadOnly="True" SortExpression="Cid" />
                            <asp:BoundField DataField="CategoryName" HeaderText="Category Name" SortExpression="CategoryName" />
                        </Columns>
                        <PagerStyle CssClass="p-3" />
                    </asp:GridView>
                </div>
            </div>
            <div class="card-footer text-muted small">
                Manage your product categories above.
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:productCs %>" 
        DeleteCommand="DELETE FROM [CategoryMst] WHERE [Cid] = @Cid" 
        InsertCommand="INSERT INTO [CategoryMst] ([CategoryName]) VALUES (@CategoryName)" 
        SelectCommand="SELECT * FROM [CategoryMst]" 
        UpdateCommand="UPDATE [CategoryMst] SET [CategoryName] = @CategoryName WHERE [Cid] = @Cid">
        <DeleteParameters>
            <asp:Parameter Name="Cid" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="CategoryName" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="CategoryName" Type="String" />
            <asp:Parameter Name="Cid" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
