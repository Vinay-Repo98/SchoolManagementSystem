<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Teacher.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.Teacher" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <h2 class="text-center">Add New Teacher Page</h2>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-6">
                    <asp:Label ID="lblTeaherName" runat="server" Text="Teacher Name" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:RegularExpressionValidator ID="revTeacherName" runat="server" ErrorMessage="Teacher Name is Invalid!!!" ForeColor="Red" ControlToValidate="txtTeacherName" 
                        Display="Dynamic" SetFocusOnError="true" ValidationExpression="^[A-Za-z\s]+$"></asp:RegularExpressionValidator>
                    <asp:TextBox ID="txtTeacherName" runat="server" placeholder="Enter Teacher Name" CssClass="form-control" MaxLength="20" required></asp:TextBox>
                </div>

                <div class="col-md-6">
                    <asp:Label ID="lblDOB" runat="server" Text="Date of Birth" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvDOB" runat="server" ErrorMessage="Date of Birth is Required!!!" ControlToValidate="txtDOB" Display="Dynamic" 
                        SetFocusOnError="true" ForeColor="Red"></asp:RequiredFieldValidator>
                    <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" required TextMode="Date"></asp:TextBox>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-6">
                    <asp:Label ID="lblGender" runat="server" Text="Gender" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvGender" runat="server" ErrorMessage="Please Select Gender" ControlToValidate="ddlGender" 
                        Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="true"></asp:RequiredFieldValidator>
                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control" AutoPostBack="true" AppendDataBoundItems="true" >
                        <asp:ListItem Value="0">Select Gender</asp:ListItem>
                        <asp:ListItem>Male</asp:ListItem>
                        <asp:ListItem>Female</asp:ListItem>
                        <asp:ListItem>Others</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="col-md-6">
                    <asp:Label ID="lblMobileNo" runat="server" Text="Mobile Number" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:RegularExpressionValidator ID="revMobileNo" runat="server" ErrorMessage="Mobile Number is Invalid!!!" ControlToValidate="txtMobileNo"
                        Display="Dynamic" ForeColor="Red" SetFocusOnError="true" ValidationExpression="[0-9]{10}"></asp:RegularExpressionValidator>
                    <asp:TextBox ID="txtMobileNo" runat="server" CssClass="form-control" required placeholder="Enter 10 Digits Number" MaxLength="10" TextMode="Number"></asp:TextBox>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-6">
                    <asp:Label ID="lblEmail" runat="server" Text="Email Id" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ErrorMessage="Entered Email is Invalid!!!" ForeColor="Red" ControlToValidate="txtEmail" 
                        Display="Dynamic" SetFocusOnError="true" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                    <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter Email Id" CssClass="form-control" MaxLength="50" TextMode="Email" required></asp:TextBox>
                </div>

                <div class="col-md-6">
                    <asp:Label ID="lblPassword" runat="server" Text="Password" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ErrorMessage="Password is Required!!!" ControlToValidate="txtPassword" Display="Dynamic" 
                        SetFocusOnError="true" ForeColor="Red" ></asp:RequiredFieldValidator>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="Enter Password" MaxLength="30" required TextMode="Password"></asp:TextBox>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-12">
                    <asp:Label ID="lblAddress" runat="server" Text="Address" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ErrorMessage="Address is Required!!!" ControlToValidate="txtAddress" Display="Dynamic" 
                        SetFocusOnError="true" ForeColor="Red" ></asp:RequiredFieldValidator>
                    <asp:TextBox ID="txtAddress" runat="server" placeholder="Enter Address" CssClass="form-control" MaxLength="100" TextMode="MultiLine" required></asp:TextBox>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-3 col-md-offset-2 mb-3">
                    <asp:Button ID="btnAddTeacher" runat="server" Text="Add Teacher" Enabled="true" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnAddTeacher_Click" />
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-12">
                    <asp:GridView ID="gvTeacher" runat="server" CssClass="table table-hover table-bordered" AllowPaging="True" PageSize="5" AutoGenerateColumns="False"
                        DataKeyNames="TEACHER_ID" EmptyDataText="No Records Found!!!" OnPageIndexChanging="gvTeacher_PageIndexChanging" OnRowCancelingEdit="gvTeacher_RowCancelingEdit" 
                        OnRowDeleting="gvTeacher_RowDeleting" OnRowEditing="gvTeacher_RowEditing" OnRowUpdating="gvTeacher_RowUpdating" >
                        <Columns>
                            <asp:BoundField DataField="SR.NO" HeaderText="SR.NO" ReadOnly="True">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:TemplateField HeaderText="TEACHER NAME">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditTeacherName" runat="server" CssClass="form-control" Width="150px" MaxLength="20" Text='<%# Eval("TEACHER_NAME") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditTeacherName" runat="server" Text='<%# Eval("TEACHER_NAME") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="MOBILE NUMBER">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditMobNo" runat="server" CssClass="form-control" TextMode="Number" Width="150px" MaxLength="10" Text='<%# Eval("TEACHER_MOBILE") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditMobNo" runat="server" Text='<%# Eval("TEACHER_MOBILE") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:BoundField DataField="TEACHER_EMAILID" HeaderText="EMAIL ID" ReadOnly="True">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:TemplateField HeaderText="PASSWORD">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditPass" runat="server" CssClass="form-control" Width="150px" MaxLength="20" Text='<%# Eval("TEACHER_LOGIN_PASSWORD") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditPass" runat="server" Text='<%# Eval("TEACHER_LOGIN_PASSWORD") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="ADDRESS">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Width="300px" Rows="3" MaxLength="100" Text='<%# Eval("TEACHER_ADDRESS") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditAddress" runat="server" Text='<%# Eval("TEACHER_ADDRESS") %>'></asp:Label>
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
