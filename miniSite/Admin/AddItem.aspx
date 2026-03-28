<%@ Page Title="Add Item" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="AddItem.aspx.cs" Inherits="miniSite.Admin.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Add New Item</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5">
        <!-- Input Card -->
        <div class="card border-primary mb-5">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">Add New Product</h4>
            </div>
            <div class="card-body p-4">
                <div class="row g-3">
                    <!-- Item Name -->
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Item Name</label>
                        <asp:TextBox ID="txtItemName" CssClass="form-control" runat="server" placeholder="Enter product name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtItemName"
                            ErrorMessage="Item name is required" ForeColor="Red" Display="Dynamic" CssClass="small"></asp:RequiredFieldValidator>
                    </div>

                    <!-- Category DropDown -->
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Category</label>
                        <asp:DropDownList ID="itemDdlCatgry" CssClass="form-select" runat="server"></asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvCat" runat="server" ControlToValidate="itemDdlCatgry"
                            InitialValue="0" ErrorMessage="Please select a category" ForeColor="Red" Display="Dynamic" CssClass="small"></asp:RequiredFieldValidator>
                    </div>

                    <!-- Price -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Price</label>
                        <div class="input-group">
                            <span class="input-group-text">₹</span>
                            <asp:TextBox ID="itemPrice" CssClass="form-control" runat="server" placeholder="0.00"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="itemPrice"
                            ErrorMessage="Price is required" ForeColor="Red" Display="Dynamic" CssClass="small"></asp:RequiredFieldValidator>
                    </div>

                    <!-- Quantity -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Quantity</label>
                        <asp:TextBox ID="itemQntyt" CssClass="form-control" runat="server" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvQty" runat="server" ControlToValidate="itemQntyt"
                            ErrorMessage="Quantity is required" ForeColor="Red" Display="Dynamic" CssClass="small"></asp:RequiredFieldValidator>
                    </div>

                    <!-- Main Image -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Product Image</label>
                        <asp:FileUpload ID="FileUpload1" CssClass="form-control" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvImg" runat="server" ControlToValidate="FileUpload1"
                            ErrorMessage="Upload image" ForeColor="Red" Display="Dynamic" CssClass="small"></asp:RequiredFieldValidator>
                    </div>

                    <!-- Description -->
                    <div class="col-12">
                        <label class="form-label fw-bold">Description</label>
                        <asp:TextBox ID="desciptItem" CssClass="form-control" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDesc" runat="server" ControlToValidate="desciptItem"
                            ErrorMessage="Description is required" ForeColor="Red" Display="Dynamic" CssClass="small"></asp:RequiredFieldValidator>
                    </div>

                    <div class="col-12 mt-4">
                        <asp:Button ID="addItem" CssClass="btn btn-success px-5" runat="server" Text="Save Product" OnClick="addItem_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- List Card -->
        <div class="card border-secondary shadow-sm">
            <div class="card-header bg-secondary text-white">
                <h5 class="mb-0">Existing Inventory</h5>
            </div>
            <div class="card-body p-0">
                <%-- Remove padding for full-width table --%>
                <div class="table-responsive">
                    <asp:GridView ID="GridView1" CssClass="table table-hover table-striped mb-0" runat="server"
                        AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="Id" DataSourceID="SqlDataSource1"
                        GridLines="None" BorderStyle="None">
                        <Columns>
                            <%-- Use CommandField to keep original functionality --%>
                            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True"
                                ControlStyle-CssClass="btn btn-sm btn-outline-primary me-1" />

                            <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="True" />

                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="imgItem" runat="server" ImageUrl='<%# Eval("Itmimg") %>'
                                        Height="50px" Width="50px" CssClass="img-thumbnail" />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="IName" HeaderText="Item Name" />
                            <asp:BoundField DataField="price" HeaderText="Price" DataFormatString="{0:C}" />
                            <asp:BoundField DataField="Qnt" HeaderText="Qty" />
                            <asp:BoundField DataField="CName" HeaderText="Category" />
                        </Columns>
                        <PagerStyle CssClass="pagination-container p-3" />
                    </asp:GridView>

                </div>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:productCs %>"
        DeleteCommand="DELETE FROM [ItmMst] WHERE [Id] = @Id"
        SelectCommand="SELECT [Id], [IName], [Detail], [price], [Itmimg], [Qnt], [CName] FROM [ItmMst]"
        UpdateCommand="UPDATE [ItmMst] SET [IName] = @IName, [Detail] = @Detail, [price] = @price, [Itmimg] = @Itmimg, [Qnt] = @Qnt, [CName] = @CName WHERE [Id] = @Id">
        <DeleteParameters>
            <asp:Parameter Name="Id" Type="Int32" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="IName" Type="String" />
            <asp:Parameter Name="Detail" Type="String" />
            <asp:Parameter Name="price" Type="Double" />
            <asp:Parameter Name="Itmimg" Type="String" />
            <asp:Parameter Name="Qnt" Type="Int32" />
            <asp:Parameter Name="CName" Type="String" />
            <asp:Parameter Name="Id" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
