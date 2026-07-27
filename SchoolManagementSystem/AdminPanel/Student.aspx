<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Student.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.Student" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.8/js/jquery.dataTables.min.js"></script>
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.8/css/jquery.dataTables.min.css" />

    <script type="text/javascript">
        $(document).ready(function () {
            $('#<%=gvStudent.ClientID%>').prepend($("<thead></thead>").append($(this).find("tr:first"))).DataTable({ "paging": true, "ordering": true, "searching": true });
        });
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <h2 class="text-center">Add New Student Page</h2>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-6">
                    <asp:Label ID="lblStudentName" runat="server" Text="Student Name" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:RegularExpressionValidator ID="revStudentName" runat="server" ErrorMessage="Student Name is Invalid!!!" ForeColor="Red" ControlToValidate="txtStudentName" 
                        Display="Dynamic" SetFocusOnError="true" ValidationExpression="^[A-Za-z\s]+$"></asp:RegularExpressionValidator>
                    <asp:TextBox ID="txtStudentName" runat="server" placeholder="Enter Student Name" CssClass="form-control" MaxLength="20" required></asp:TextBox>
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
                    <asp:Label ID="lblRollNo" runat="server" Text="Roll Number" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:RegularExpressionValidator ID="revRollNo" runat="server" ErrorMessage="Entered Roll Number is Invalid!!!" ForeColor="Red" ControlToValidate="txtRollNo" 
                        Display="Dynamic" SetFocusOnError="true" ValidationExpression="^[A-Za-z]{3}[0-9]+$"></asp:RegularExpressionValidator>
                    <asp:TextBox ID="txtRollNo" runat="server" placeholder="Enter Roll Number" CssClass="form-control" MaxLength="7" required></asp:TextBox>
                </div>

                <div class="col-md-6">
                    <asp:Label ID="lblClass" runat="server" Text="Select Class" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:DropDownList ID="ddlClass" runat="server" CssClass="form-control" AppendDataBoundItems="true" ToolTip="Please Select">
                        <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvClass" runat="server" ErrorMessage="Please Select Class!!!" ControlToValidate="ddlClass" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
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
                    <asp:Button ID="btnAddStudent" runat="server" Text="Add Student" Enabled="true" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnAddStudent_Click" />
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-12">
                    <asp:GridView ID="gvStudent" runat="server" CssClass="table table-hover table-bordered" AllowPaging="True" PageSize="5" AutoGenerateColumns="False"
                        DataKeyNames="STUDENT_ID" EmptyDataText="No Records Found!!!" OnPageIndexChanging="gvStudent_PageIndexChanging" OnRowCancelingEdit="gvStudent_RowCancelingEdit" 
                        OnRowEditing="gvStudent_RowEditing" OnRowUpdating="gvStudent_RowUpdating" OnRowDataBound="gvStudent_RowDataBound" >
                        <Columns>
                            <asp:BoundField DataField="SR.NO" HeaderText="SR.NO" ReadOnly="True">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:TemplateField HeaderText="STUDENT NAME">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditStudentName" runat="server" CssClass="form-control" Width="150px" MaxLength="20" Text='<%# Eval("STUDENT_NAME") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditStudentName" runat="server" Text='<%# Eval("STUDENT_NAME") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="MOBILE NUMBER">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditMobNo" runat="server" CssClass="form-control" TextMode="Number" Width="150px" MaxLength="10" Text='<%# Eval("STUDENT_MOBILE") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditMobNo" runat="server" Text='<%# Eval("STUDENT_MOBILE") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="CLASS NAME">
                                <EditItemTemplate>
                                    <asp:DropDownList ID="ddlEditClass" runat="server" CssClass="form-control" Width="170px" >
                                        <asp:ListItem Value="0">Please Select</asp:ListItem>
                                    </asp:DropDownList>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditClass" runat="server" Text='<%# Eval("CLASS_NAME") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="ROLL NUMBER">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditRollNo" runat="server" CssClass="form-control" Width="100px" MaxLength="7" Text='<%# Eval("STUDENT_ROLLNO") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditRollNo" runat="server" Text='<%# Eval("STUDENT_ROLLNO") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="ADDRESS">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Width="300px" Rows="3" MaxLength="100" Text='<%# Eval("STUDENT_ADDRESS") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditAddress" runat="server" Text='<%# Eval("STUDENT_ADDRESS") %>'></asp:Label>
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
