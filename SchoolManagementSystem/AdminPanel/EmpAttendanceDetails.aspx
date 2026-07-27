<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="EmpAttendanceDetails.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.EmpAttendanceDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>
            
            <h2 class="text-center">Teacher Attendance Details Page</h2>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-6">
                    <asp:Label ID="lblTeacher" runat="server" Text="Select Teacher" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:DropDownList ID="ddlTeacher" runat="server" AutoPostBack="true" CssClass="form-control" AppendDataBoundItems="true" OnSelectedIndexChanged="ddlTeacher_SelectedIndexChanged" ToolTip="Please Select">
                        <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvClass" runat="server" ErrorMessage="Please Select Teacher!!!" ControlToValidate="ddlTeacher" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </div>

                <div class="col-md-6">
                    <asp:Label ID="lblMonth" runat="server" Text="Select Month" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:TextBox ID="txtMonth" runat="server" CssClass="form-control" TextMode="Month" required></asp:TextBox>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-4 col-md-offset-2 mb-3">
                    <asp:Button ID="btnShow" runat="server" Text="Show Attendance Details" Enabled="false" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnShow_Click" />
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-12">
                    <asp:GridView ID="gvTeacherAttendanceDetails" runat="server" CssClass="table table-hover table-bordered" AutoGenerateColumns="False" EmptyDataText="No Records Found!!!" >
                        <Columns>
                            <asp:BoundField DataField="SR.NO" HeaderText="SR.NO" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField DataField="TEACHER_ID" HeaderText="TEACHER ID" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField DataField="TEACHER_NAME" HeaderText="TEACHER NAME" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:TemplateField HeaderText="ATTENDANCE STATUS">
                                <ItemTemplate>
                                    <asp:Label ID="lblAttendStatus" runat="server" Text='<%# Convert.ToBoolean(Eval("TEACH_ATTEND_STATUS").ToString()) ? "Present" : "Absent" %>' ></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:BoundField DataField="TEACH_ATTEND_DATE" HeaderText="ATTENDANCE DATE" DataFormatString="{0:dd MMMM yyyy}" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>
                        </Columns>

                        <HeaderStyle BackColor="#5558C9" ForeColor="White"/>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
