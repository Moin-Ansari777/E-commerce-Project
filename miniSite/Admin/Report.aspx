<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="Report.aspx.cs" Inherits="miniSite.Admin.Report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Report</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, intial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%-- Added container with top margin --%>
    <div class="container mt-5"> 
        <div class="card border-primary"> <%--'card' for Bootstrap 5 compatibility --%>
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">All Product Report</h4>
            </div>
            
            <%-- Added padding to the body --%>
            <div class="card-body p-4"> 
                <div class="row mb-4 align-items-end"> <%-- Added bottom margin and aligned items --%>
                    <div class="col-sm-4">
                        <label class="form-label fw-bold">Select Category</label>
                        <asp:DropDownList ID="CategoryDdl" CssClass="form-select" runat="server"></asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <asp:Button ID="BtnSrch" runat="server" Text="Search" 
                            CssClass="btn btn-primary w-100" OnClick="BtnSrch_Click" />
                    </div>
                </div>

                <div class="row mt-4">
                    <div class="col-sm-12">
                        <%-- Added table-hover and table-striped for better look --%>
                        <asp:GridView ID="GridView1" CssClass="table table-bordered table-hover table-striped" 
                            runat="server" AutoGenerateColumns="False" EmptyDataText="No Records Found" 
                            ForeColor="Red" GridLines="None">
                            <Columns>
                                <asp:TemplateField HeaderText="Image">
                                    <ItemTemplate>
                                        <asp:Image ID="Image1" Height="60px" Width="60px" 
                                            CssClass="img-thumbnail" 
                                            ImageUrl='<%# Eval("Itmimg") %>' runat="server" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="IName" HeaderText="Item Name" />
                                <asp:BoundField DataField="price" HeaderText="Item Price" DataFormatString="{0:C}" />
                                <asp:BoundField DataField="Qnt" HeaderText="Total Qty" />
                                <asp:BoundField DataField="AQnt" HeaderText="Available Qty"/>
                                <asp:BoundField DataField="SQnt" HeaderText="Sold Qty"/>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
            <div class="card-footer text-muted small">Report Generated on <%: DateTime.Now.ToShortDateString() %></div>
        </div>
    </div>
</asp:Content>

