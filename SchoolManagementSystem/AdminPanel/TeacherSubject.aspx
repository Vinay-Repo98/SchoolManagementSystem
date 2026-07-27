<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="TeacherSubject.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.TeacherSubject" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <h2 class="text-center">Add Teacher's Subjects Page</h2>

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

                <div class="col-md-6">
                    <asp:Label ID="lblTeacher" runat="server" Text="Select Teacher" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:DropDownList ID="ddlTeacher" runat="server" CssClass="form-control" AppendDataBoundItems="true" ToolTip="Please Select">
                        <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvTeacher" runat="server" ErrorMessage="Please Select Teacher!!!" ControlToValidate="ddlTeacher" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-3 col-md-offset-2 mb-3">
                    <asp:Button ID="btnAdd" runat="server" Text="Assign Subject" Enabled="true" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnAdd_Click" />
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-12">
                    <asp:GridView ID="gvTeacherSubject" runat="server" CssClass="table table-hover table-bordered" AllowPaging="True" PageSize="5" AutoGenerateColumns="False"
                        DataKeyNames="TEACHERS_SUBJECT_ID" EmptyDataText="No Records Found!!!" OnPageIndexChanging="gvTeacherSubject_PageIndexChanging" OnRowCancelingEdit="gvTeacherSubject_RowCancelingEdit" 
                        OnRowDeleting="gvTeacherSubject_RowDeleting" OnRowEditing="gvTeacherSubject_RowEditing" OnRowUpdating="gvTeacherSubject_RowUpdating" OnRowDataBound="gvTeacherSubject_RowDataBound" >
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

                            <asp:TemplateField HeaderText="TEACHER NAME">
                                <EditItemTemplate>
                                    <asp:DropDownList ID="ddlEditTeacher" runat="server" DataSourceID="SDSTeacher" CssClass="form-control" DataTextField="TEACHER_NAME" DataValueField="TEACHER_ID" SelectedValue='<%# Eval("TEACHER_ID") %>'>
                                    </asp:DropDownList>
                                    <asp:SqlDataSource ID="SDSTeacher" runat="server" ConnectionString="<%$ ConnectionStrings:SchoolMS %>" SelectCommand="SELECT TEACHER_ID, TEACHER_NAME FROM ADD_TEACHERS_TABLE"></asp:SqlDataSource>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditTeacher" runat="server" Text='<%# Eval("TEACHER_NAME") %>'></asp:Label>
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
