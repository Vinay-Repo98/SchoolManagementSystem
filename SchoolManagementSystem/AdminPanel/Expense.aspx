<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Expense.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.Expense" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <h2 class="text-center">Add Subject Expenses Page</h2>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-6">
                    <asp:Label ID="lblClass" runat="server" Text="Select Class" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:DropDownList ID="ddlClass" runat="server" AutoPostBack="true" CssClass="form-control" AppendDataBoundItems="true" OnSelectedIndexChanged="ddlClass_SelectedIndexChanged" ToolTip="Please Select">
                        <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvClass" runat="server" ErrorMessage="Please Select Class!!!" ControlToValidate="ddlClass" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </div>

                <div class="col-md-6">
                    <asp:Label ID="lblSubject" runat="server" Text="Select Subject" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control" AppendDataBoundItems="true" ToolTip="Please Select">
                        <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ErrorMessage="Please Select Subject!!!" ControlToValidate="ddlSubject" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </div>

                <div class="col-md-6 mt-2">
                    <asp:Label ID="lblLectureExpense" runat="server" Text="Expense Amount (Per Lecture)" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:TextBox ID="txtLectureExpense" runat="server" CssClass="form-control" MaxLength="5" TextMode="Number" placeholder="Enter Lecture Expense Amount" required></asp:TextBox>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-3 col-md-offset-2 mb-3">
                    <asp:Button ID="btnAdd" runat="server" Text="Add Expense Amount" Enabled="true" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnAdd_Click" />
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-12">
                    <asp:GridView ID="gvLectureExpense" runat="server" CssClass="table table-hover table-bordered" AllowPaging="True" PageSize="5" AutoGenerateColumns="False"
                        DataKeyNames="CLASS_LECTURE_ID" EmptyDataText="No Records Found!!!" OnPageIndexChanging="gvLectureExpense_PageIndexChanging" OnRowCancelingEdit="gvLectureExpense_RowCancelingEdit" 
                        OnRowDeleting="gvLectureExpense_RowDeleting" OnRowEditing="gvLectureExpense_RowEditing" OnRowUpdating="gvLectureExpense_RowUpdating" OnRowDataBound="gvLectureExpense_RowDataBound" >
                        <Columns>
                            <asp:BoundField DataField="SR.NO" HeaderText="SR.NO" ReadOnly="True">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:TemplateField HeaderText="CLASS NAME">
                                <EditItemTemplate>
                                    <asp:DropDownList ID="ddlEditClass" runat="server" CssClass="form-control" DataSourceID="SDSSubjects" OnSelectedIndexChanged="ddlEditClass_SelectedIndexChanged" DataTextField="CLASS_NAME" DataValueField="CLASS_ID" SelectedValue='<%# Eval("CLASS_ID") %>'>
                                    </asp:DropDownList>
                                    <asp:SqlDataSource ID="SDSSubjects" runat="server" ConnectionString="<%$ ConnectionStrings:SchoolMS %>" SelectCommand="Select * From [ADD_CLASS_TABLE]"></asp:SqlDataSource>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditClass" runat="server" Text='<%# Eval("CLASS_NAME") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="SUBJECT NAME">
                                <EditItemTemplate>
                                    <asp:DropDownList ID="ddlEditSubject" runat="server" CssClass="form-control" ></asp:DropDownList>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditSubject" runat="server" Text='<%# Eval("SUBJECT_NAME") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="EXPENSE AMOUNT (PER LECTURE)">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditLectureAmt" runat="server" CssClass="form-control" TextMode="Number" MaxLength="5" Text='<%# Eval("CLASS_LECTURE_AMT") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditLectureAmt" runat="server" Text='<%# Eval("CLASS_LECTURE_AMT") %>'></asp:Label>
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
