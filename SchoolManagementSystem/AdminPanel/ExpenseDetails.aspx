<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ExpenseDetails.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.ExpenseDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.8/js/jquery.dataTables.min.js"></script>
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.8/css/jquery.dataTables.min.css" />

    <script type="text/javascript">
        $(document).ready(function () {
            $('#<%= gvExpenseDetails.ClientID %>').prepend($("<thead></thead>").append($(this).find("tr:first"))).DataTable({ "paging": true, "ordering": true, "searching": true });
        });
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4 mt-3">
            <h2 class="text-center">Expenses Details Page</h2>

            <asp:GridView ID="gvExpenseDetails" runat="server" AutoGenerateColumns="False" CssClass="table table-hover table-bordered" EmptyDataText="No Records Found!!!" >
                <Columns>
                    <asp:BoundField DataField="SR.NO" HeaderText="SR.NO">
                    <ItemStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                    <asp:BoundField DataField="CLASS_NAME" HeaderText="CLASS NAME">
                    <ItemStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                    <asp:BoundField DataField="SUBJECT_NAME" HeaderText="SUBJECT NAME">
                    <ItemStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                    <asp:BoundField DataField="CLASS_LECTURE_AMT" HeaderText="EXPENSE AMT (PER LECTURE)">
                    <ItemStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                </Columns>

                <HeaderStyle BackColor="#5558C9" ForeColor="White" />
            </asp:GridView>
        </div>
    </div>
</asp:Content>
