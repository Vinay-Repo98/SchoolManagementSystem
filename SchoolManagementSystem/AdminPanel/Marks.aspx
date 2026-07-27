<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Marks.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.Marks" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <h2 class="text-center">Add Student Marks Page</h2>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-6">
                    <asp:Label ID="lblClassName" runat="server" Text="Select Class" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:DropDownList ID="ddlClassName" runat="server" AutoPostBack="true" CssClass="form-control" AppendDataBoundItems="true" OnSelectedIndexChanged="ddlClassName_SelectedIndexChanged" ToolTip="Please Select">
                        <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvClassName" runat="server" ErrorMessage="Please Select Class!!!" ControlToValidate="ddlClassName" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </div>

                <div class="col-md-6">
                    <asp:Label ID="lblSubject" runat="server" Text="Select Subject" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control" AppendDataBoundItems="true" ToolTip="Please Select">
                        <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ErrorMessage="Please Select Subject!!!" ControlToValidate="ddlSubject" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </div>

                <div class="col-md-12 mt-2">
                    <asp:Label ID="lblRollNo" runat="server" Text="Student Roll Number" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:TextBox ID="txtRollNo" runat="server" CssClass="form-control" placeholder="Enter Student Roll Number" required MaxLength="7" ></asp:TextBox>
                </div>

                <div class="col-md-6 mt-2">
                    <asp:Label ID="lblTotalMarks" runat="server" Text="Obtained Marks" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:TextBox ID="txtTotalMarks" runat="server" CssClass="form-control" placeholder="Enter Obtained Marks" required MaxLength="3" TextMode="Number"></asp:TextBox>
                </div>

                <div class="col-md-6 mt-2">
                    <asp:Label ID="lblOutOfMarks" runat="server" Text="Total Marks" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:TextBox ID="txtOutOfMarks" runat="server" CssClass="form-control" placeholder="Enter Total Marks" required MaxLength="3" TextMode="Number"></asp:TextBox>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-3 col-md-offset-2 mb-3">
                    <asp:Button ID="btnAdd" runat="server" Text="Add Marks" Enabled="true" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnAdd_Click" />
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-12">
                    <asp:GridView ID="gvStudentMarks" runat="server" CssClass="table table-hover table-bordered" AllowPaging="True" PageSize="5" AutoGenerateColumns="False"
                        DataKeyNames="EXAM_ID" EmptyDataText="No Records Found!!!" OnPageIndexChanging="gvStudentMarks_PageIndexChanging" OnRowCancelingEdit="gvStudentMarks_RowCancelingEdit"
                        OnRowEditing="gvStudentMarks_RowEditing" OnRowUpdating="gvStudentMarks_RowUpdating" OnRowDataBound="gvStudentMarks_RowDataBound" >
                        <Columns>
                            <asp:BoundField DataField="SR.NO" HeaderText="SR.NO" ReadOnly="true" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:TemplateField HeaderText="CLASS NAME">
                                <EditItemTemplate>
                                    <asp:DropDownList ID="ddlEditClass" runat="server" CssClass="form-control" Width="200" DataSourceID="SDSSubjects" OnSelectedIndexChanged="ddlEditClass_SelectedIndexChanged" DataTextField="CLASS_NAME" DataValueField="CLASS_ID" SelectedValue='<%# Eval("CLASS_ID") %>'>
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
                                    <asp:DropDownList ID="ddlEditSubject" runat="server" Width="200" CssClass="form-control" ></asp:DropDownList>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditSubject" runat="server" Text='<%# Eval("SUBJECT_NAME") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="STUDENT ROLL NUMBER">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditRollNo" runat="server" CssClass="form-control" Width="150px" MaxLength="7" Text='<%# Eval("STU_ROLLNO") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditRollNo" runat="server" Text='<%# Eval("STU_ROLLNO") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="OBTAINED MARKS">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditTotalMarks" runat="server" CssClass="form-control" Width="100px" MaxLength="3" Text='<%# Eval("TOTAL_MARKS") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditTotalMarks" runat="server" Text='<%# Eval("TOTAL_MARKS") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="TOTAL MARKS">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditOutOfMarks" runat="server" CssClass="form-control" Width="100px" MaxLength="3" Text='<%# Eval("OUT_OF_MARKS") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditOutOfMarks" runat="server" Text='<%# Eval("OUT_OF_MARKS") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:CommandField CausesValidation="False" HeaderText="ACTION" ShowEditButton="True" >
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
