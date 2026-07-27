<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ClassFees.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.ClassFees" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <h2 class="text-center">Annual Class Fees Page</h2>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-6">
                    <asp:Label ID="lblClassName" runat="server" Text="Select Class" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:DropDownList ID="ddlClassName" runat="server" AutoPostBack="true" CssClass="form-control" AppendDataBoundItems="true" OnSelectedIndexChanged="ddlClassName_SelectedIndexChanged" ToolTip="Please Select">
                        <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvClassFees" runat="server" ErrorMessage="Please Select Class!!!" ControlToValidate="ddlClassName" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </div>

                <div class="col-md-6">
                    <asp:Label ID="lblClassFees" runat="server" Text="Annual Class Fees" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:TextBox ID="txtClassFees" runat="server" CssClass="form-control" placeholder="Enter Class Fees" required MaxLength="7" TextMode="Number"></asp:TextBox>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-3 col-md-offset-2 mb-3">
                    <asp:Button ID="btnClass" runat="server" Text="Add Annual Class Fees" Enabled="false" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnClass_Click" />
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-8">
                    <asp:GridView ID="gvClassFees" runat="server" CssClass="table table-hover table-bordered" AllowPaging="True" PageSize="5" AutoGenerateColumns="False"
                        DataKeyNames="CLASS_FEES_ID" EmptyDataText="No Records Found!!!" OnPageIndexChanging="gvClassFees_PageIndexChanging" OnRowCancelingEdit="gvClassFees_RowCancelingEdit" 
                        OnRowDeleting="gvClassFees_RowDeleting" OnRowEditing="gvClassFees_RowEditing" OnRowUpdating="gvClassFees_RowUpdating" >
                        <Columns>
                            <asp:BoundField DataField="SR.NO" HeaderText="SR.NO" ReadOnly="True">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField DataField="CLASS NAME" HeaderText="CLASS NAME" ReadOnly="True">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:TemplateField HeaderText="CLASS FEES AMOUNT">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditClassFees" runat="server" CssClass="form-control" TextMode="Number" MaxLength="7" Text='<%# Eval("CLASS FEES AMOUNT") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditClassFees" runat="server" Text='<%# Eval("CLASS FEES AMOUNT") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:CommandField CausesValidation="False" HeaderText="ACTION" ShowEditButton="True" ShowDeleteButton="True">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:CommandField>
                        </Columns>

                        <HeaderStyle BackColor="#5558C9" ForeColor="White"/>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
